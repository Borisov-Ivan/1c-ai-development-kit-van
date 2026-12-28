# meta-props-edit — change one named existing property of a 1C metadata object.
# Windows PowerShell 5.1. Orchestrator must not raw-write the object XML.

[CmdletBinding(PositionalBinding = $false)]
param(
	[Parameter(Mandatory = $true)]
	[Alias("FilePath")]
	[string]$Path,

	[Parameter(Mandatory = $true)]
	[string]$Property,

	[Parameter(Mandatory = $true)]
	[string]$Value,

	[string]$Lang
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

function Fail([string]$message) {
	[Console]::Error.WriteLine($message)
	exit 1
}

function Get-FileEncodingInfo([byte[]]$bytes) {
	if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
		return @{ Encoding = New-Object System.Text.UTF8Encoding $true; BomLength = 3 }
	}
	if ($bytes.Length -ge 2 -and $bytes[0] -eq 0xFF -and $bytes[1] -eq 0xFE) {
		return @{ Encoding = [System.Text.Encoding]::Unicode; BomLength = 2 }
	}
	if ($bytes.Length -ge 2 -and $bytes[0] -eq 0xFE -and $bytes[1] -eq 0xFF) {
		return @{ Encoding = [System.Text.Encoding]::BigEndianUnicode; BomLength = 2 }
	}
	return @{ Encoding = New-Object System.Text.UTF8Encoding $false; BomLength = 0 }
}

function Escape-XmlText([string]$text) {
	if ($null -eq $text) { return "" }
	return ($text.Replace("&", "&amp;").Replace("<", "&lt;").Replace(">", "&gt;"))
}

function Get-LocalName([System.Xml.XmlNode]$node) {
	if ($null -eq $node) { return $null }
	return $node.LocalName
}

function Get-ChildElements([System.Xml.XmlNode]$node) {
	$list = New-Object System.Collections.Generic.List[System.Xml.XmlElement]
	if ($null -eq $node) { return $list }
	foreach ($child in $node.ChildNodes) {
		if ($child.NodeType -eq [System.Xml.XmlNodeType]::Element) {
			[void]$list.Add([System.Xml.XmlElement]$child)
		}
	}
	return $list
}

function Test-UuidText([string]$text) {
	return [regex]::IsMatch($text, '^[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}$')
}

function Test-MetadataPathText([string]$text) {
	if ($text -match '\s') { return $false }
	$parts = $text.Split(".")
	if ($parts.Length -lt 2) { return $false }
	foreach ($part in $parts) {
		if (-not [regex]::IsMatch($part, '^[\p{L}_][\p{L}\p{Nd}_]*$')) { return $false }
	}
	return $true
}

function Test-VersionText([string]$text) {
	return [regex]::IsMatch($text, '^\d+(\.\d+){2,}$')
}

function Test-LatinIdentifier([string]$text) {
	return [regex]::IsMatch($text, '^[A-Za-z_][A-Za-z0-9_]*$')
}

function Test-IntegerText([string]$text) {
	return [regex]::IsMatch($text, '^-?\d+$')
}

function Test-DecimalText([string]$text) {
	return [regex]::IsMatch($text, '^-?\d+[.,]\d+$')
}

function Test-NumberValue([string]$text) {
	return (Test-IntegerText $text) -or (Test-DecimalText $text)
}

function Get-SimpleKind([string]$text, [string]$propertyLocalName) {
	if ([string]::IsNullOrEmpty($text)) {
		if ($propertyLocalName -eq "Comment") { return "free" }
		return "unknown"
	}
	if ($text -ceq "true" -or $text -ceq "false") { return "bool" }
	if ((Test-IntegerText $text) -or (Test-DecimalText $text)) { return "number" }
	if (Test-UuidText $text) { return "unknown" }
	if (Test-MetadataPathText $text) { return "unknown" }
	if (Test-VersionText $text) { return "unknown" }
	if (Test-LatinIdentifier $text) { return "unknown" }
	return "free"
}

function Test-NewValueForKind([string]$kind, [string]$newValue) {
	switch ($kind) {
		"bool" { return ($newValue -ceq "true" -or $newValue -ceq "false") }
		"number" { return (Test-NumberValue $newValue) }
		"free" { return $true }
		default { return $false }
	}
}

function Find-RootProperties([System.Xml.XmlDocument]$doc) {
	$root = $doc.DocumentElement
	if ($null -eq $root) { return $null }
	$objectNode = $null
	foreach ($child in (Get-ChildElements $root)) {
		$objectNode = $child
		break
	}
	if ($null -eq $objectNode) {
		if ((Get-LocalName $root) -ne "MetaDataObject") { $objectNode = $root }
	}
	if ($null -eq $objectNode) { return $null }
	$found = @()
	foreach ($child in (Get-ChildElements $objectNode)) {
		if ((Get-LocalName $child) -eq "Properties") { $found += $child }
	}
	if ($found.Count -ne 1) { return $null }
	return $found[0]
}

function Get-DirectPropertyNodes([System.Xml.XmlElement]$properties, [string]$localName) {
	$found = @()
	foreach ($child in (Get-ChildElements $properties)) {
		if ((Get-LocalName $child) -eq $localName) { $found += $child }
	}
	return $found
}

function Test-MultilingualNode([System.Xml.XmlElement]$node) {
	$items = @()
	foreach ($child in (Get-ChildElements $node)) {
		if ((Get-LocalName $child) -eq "item") { $items += $child }
	}
	if ($items.Count -eq 0) { return $false }
	foreach ($item in $items) {
		$hasLang = $false
		$hasContent = $false
		foreach ($part in (Get-ChildElements $item)) {
			if ((Get-LocalName $part) -eq "lang") { $hasLang = $true }
			if ((Get-LocalName $part) -eq "content") { $hasContent = $true }
		}
		if (-not ($hasLang -and $hasContent)) { return $false }
	}
	return $true
}

function Get-ItemLang([System.Xml.XmlElement]$item) {
	foreach ($part in (Get-ChildElements $item)) {
		if ((Get-LocalName $part) -eq "lang") { return $part.InnerText }
	}
	return $null
}

function Get-ItemContentNode([System.Xml.XmlElement]$item) {
	foreach ($part in (Get-ChildElements $item)) {
		if ((Get-LocalName $part) -eq "content") { return $part }
	}
	return $null
}

function Replace-Once([string]$text, [string]$old, [string]$new) {
	$idx = $text.IndexOf($old)
	if ($idx -lt 0) { return $null }
	$idx2 = $text.IndexOf($old, $idx + $old.Length)
	if ($idx2 -ge 0) { return $null }
	return $text.Substring(0, $idx) + $new + $text.Substring($idx + $old.Length)
}

function Get-NodeOuterCandidates([System.Xml.XmlElement]$node) {
	$candidates = New-Object System.Collections.Generic.List[string]
	[void]$candidates.Add($node.OuterXml)
	$compact = $node.OuterXml -replace ' />', '/>'
	if ($compact -ne $node.OuterXml) { [void]$candidates.Add($compact) }
	return $candidates
}

if (-not (Test-Path -LiteralPath $Path)) {
	Fail "Объекта нет: файл не найден. Файл не создаётся."
}

$resolved = (Resolve-Path -LiteralPath $Path).ProviderPath
$bytes = [System.IO.File]::ReadAllBytes($resolved)
$encInfo = Get-FileEncodingInfo $bytes
$payload = $bytes
$offset = [int]$encInfo.BomLength
$text = $encInfo.Encoding.GetString($payload, $offset, $payload.Length - $offset)

$xml = New-Object System.Xml.XmlDocument
$xml.PreserveWhitespace = $true
try {
	$xml.LoadXml($text)
} catch {
	Fail "XML не читается. Файл не меняется."
}

$properties = Find-RootProperties $xml
if ($null -eq $properties) {
	Fail "Корневой Properties объекта не найден. Файл не меняется."
}

$requested = $Property.Trim()
if ($requested -eq "синоним" -or $requested -eq "Синоним" -or $requested -eq "СИНОНИМ") {
	$localName = "Synonym"
} else {
	$localName = $requested
}

if ($localName -eq "Name") {
	Fail "Узел Name не меняется. Файл не меняется."
}

if ($localName -ne "Synonym" -and [regex]::IsMatch($localName, '[А-Яа-яЁё]')) {
	$known = @()
	foreach ($child in (Get-ChildElements $properties)) {
		$known += (Get-LocalName $child)
	}
	$hint = if ($known.Count -gt 0) { ($known -join ", ") } else { "имя узла как в файле" }
	Fail ("Бытовое имя свойства с узлом не сопоставляется. Нужно имя узла как в файле: " + $hint + ". Файл не меняется.")
}

$nodes = @(Get-DirectPropertyNodes $properties $localName)
if ($nodes.Count -eq 0) {
	Fail "Свойства нет в корневом Properties. Свойство не создаётся. Файл не меняется."
}
if ($nodes.Count -gt 1) {
	Fail "Несколько одноимённых узлов в корневом Properties. Файл не меняется."
}

$target = [System.Xml.XmlElement]$nodes[0]
$childElements = @(Get-ChildElements $target)
$newText = $text
$patched = $false

if (Test-MultilingualNode $target) {
	$items = @()
	foreach ($child in $childElements) {
		if ((Get-LocalName $child) -eq "item") { $items += $child }
	}
	$langs = @()
	foreach ($item in $items) { $langs += (Get-ItemLang $item) }
	$useLang = $Lang
	if ([string]::IsNullOrWhiteSpace($useLang)) {
		if ($langs.Count -gt 1) {
			Fail ("Несколько языков: " + ($langs -join ", ") + ". Назовите язык. Файл не меняется.")
		}
		$useLang = $langs[0]
	}
	$matchItem = $null
	foreach ($item in $items) {
		if ((Get-ItemLang $item) -eq $useLang) { $matchItem = $item; break }
	}
	if ($null -eq $matchItem) {
		Fail "Названного языка нет среди существующих пунктов. Пункт языка не добавляется. Файл не меняется."
	}
	$contentNode = Get-ItemContentNode $matchItem
	if ($null -eq $contentNode) {
		Fail "Форма узла не из каталога. Файл не меняется."
	}
	$oldOuter = $null
	foreach ($cand in (Get-NodeOuterCandidates $contentNode)) {
		if ($text.Contains($cand)) { $oldOuter = $cand; break }
	}
	if ($null -eq $oldOuter) {
		$oldInner = $contentNode.InnerText
		$escapedOld = Escape-XmlText $oldInner
		$open = "<" + $contentNode.Name + ">"
		$close = "</" + $contentNode.Name + ">"
		$oldOuter = $open + $escapedOld + $close
		if (-not $text.Contains($oldOuter) -and $oldInner -eq "") {
			$emptyCompact = "<" + $contentNode.Name + "/>"
			$emptySpaced = "<" + $contentNode.Name + " />"
			if ($text.Contains($emptyCompact)) { $oldOuter = $emptyCompact }
			elseif ($text.Contains($emptySpaced)) { $oldOuter = $emptySpaced }
		}
	}
	$newOuter = "<" + $contentNode.Name + ">" + (Escape-XmlText $Value) + "</" + $contentNode.Name + ">"
	$replaced = Replace-Once $text $oldOuter $newOuter
	if ($null -eq $replaced) {
		Fail "Не удалось точечно заменить текст языка. Файл не меняется."
	}
	$newText = $replaced
	$patched = $true
} elseif ($childElements.Count -eq 0) {
	$current = $target.InnerText
	$kind = Get-SimpleKind $current $localName
	if ($kind -eq "unknown") {
		Fail "Способ записи неизвестен. Файл не меняется. Эту правку делает человек."
	}
	if (-not (Test-NewValueForKind $kind $Value)) {
		Fail "Новое значение не подходит к роду уже записанного узла. Файл не меняется."
	}
	$oldOuter = $null
	foreach ($cand in (Get-NodeOuterCandidates $target)) {
		if ($text.Contains($cand)) { $oldOuter = $cand; break }
	}
	if ($null -eq $oldOuter) {
		$escapedOld = Escape-XmlText $current
		$open = "<" + $target.Name + ">"
		$close = "</" + $target.Name + ">"
		$oldOuter = $open + $escapedOld + $close
		if (-not $text.Contains($oldOuter) -and [string]::IsNullOrEmpty($current)) {
			$emptyCompact = "<" + $target.Name + "/>"
			$emptySpaced = "<" + $target.Name + " />"
			if ($text.Contains($emptyCompact)) { $oldOuter = $emptyCompact }
			elseif ($text.Contains($emptySpaced)) { $oldOuter = $emptySpaced }
		}
	}
	$newOuter = "<" + $target.Name + ">" + (Escape-XmlText $Value) + "</" + $target.Name + ">"
	$replaced = Replace-Once $text $oldOuter $newOuter
	if ($null -eq $replaced) {
		Fail "Не удалось точечно заменить текст свойства. Файл не меняется."
	}
	$newText = $replaced
	$patched = $true
} else {
	Fail "Форма узла не из каталога. Файл не меняется."
}

if (-not $patched) {
	Fail "Файл не меняется."
}

$check = New-Object System.Xml.XmlDocument
$check.PreserveWhitespace = $true
try {
	$check.LoadXml($newText)
} catch {
	Fail "После правки XML не читается. Файл не меняется."
}

$outBytes = $encInfo.Encoding.GetBytes($newText)
if ($encInfo.BomLength -gt 0) {
	$preamble = $encInfo.Encoding.GetPreamble()
	$final = New-Object byte[] ($preamble.Length + $outBytes.Length)
	[Array]::Copy($preamble, 0, $final, 0, $preamble.Length)
	[Array]::Copy($outBytes, 0, $final, $preamble.Length, $outBytes.Length)
	[System.IO.File]::WriteAllBytes($resolved, $final)
} else {
	[System.IO.File]::WriteAllBytes($resolved, $outBytes)
}

Write-Host ("[OK] " + $localName)
