# plan-snapshot.ps1 — штатный расчёт сумм плана OpenSpec
# PowerShell 5.1. Рецепт живёт здесь; шаблон report-header.md хранит перечень узлов и snapshot_recipe: 1.
# Отпечаток события заказчика и отпечаток опровержения предпосылки скрипт не считает.

[CmdletBinding(PositionalBinding = $false)]
param(
	[Parameter(Mandatory = $true)]
	[string]$ChangeDir,

	[ValidateSet("Compare", "Compute", "WriteFull", "WriteNodes", "WritePromise", "WriteProposal", "DecisionsHash")]
	[string]$Mode = "Compare",

	[string]$ReportPath,
	[string[]]$Files,
	[string]$SubstituteOld,
	[string]$SubstituteNew,
	[string]$OutFile
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

$script:EmptySha256 = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
$script:RuleFiles = @(
	".cursor/skills/openspec-verify-change/SKILL.md",
	".cursor/rules/vertical-slices.mdc",
	".cursor/rules/openspec-specs-gate.mdc",
	".cursor/rules/code-truth-gate.mdc",
	".cursor/rules/precedent-regression-gate.mdc",
	".cursor/rules/architect-gate.mdc"
)

function Get-RepoRoot([string]$startDir) {
	$dir = (Resolve-Path -LiteralPath $startDir).Path
	while ($dir) {
		if (Test-Path -LiteralPath (Join-Path $dir ".cursor")) { return $dir }
		$parent = Split-Path -Parent $dir
		if (-not $parent -or $parent -eq $dir) { break }
		$dir = $parent
	}
	return (Get-Location).Path
}

function Read-Utf8Text([string]$path) {
	if (-not (Test-Path -LiteralPath $path)) { return $null }
	$raw = [System.IO.File]::ReadAllText($path)
	if ($raw.Length -gt 0 -and [int][char]$raw[0] -eq 0xFEFF) {
		$raw = $raw.Substring(1)
	}
	return $raw
}

function Get-NormalizedText([string]$text) {
	if ($null -eq $text) { return "" }
	$text = $text -replace "`r`n", "`n" -replace "`r", "`n"
	$lines = $text -split "`n", -1
	$trimmed = foreach ($ln in $lines) { $ln.TrimEnd() }
	return ($trimmed -join "`n")
}

function Get-Sha256Text([string]$text) {
	$norm = Get-NormalizedText $text
	$sha = [System.Security.Cryptography.SHA256]::Create()
	try {
		$bytes = [System.Text.Encoding]::UTF8.GetBytes($norm)
		$hash = $sha.ComputeHash($bytes)
		return (([BitConverter]::ToString($hash) -replace "-", "").ToLowerInvariant())
	}
	finally {
		$sha.Dispose()
	}
}

function Get-Sha256Section([string]$text) {
	if ($null -eq $text) { return $null }
	return (Get-Sha256Text ($text + "`n"))
}

function Get-FileLines([string]$text) {
	if ($null -eq $text) { return , ([string[]]@()) }
	$norm = ($text -replace "`r`n", "`n" -replace "`r", "`n")
	return , ([string[]]($norm -split "`n", -1))
}

function ConvertTo-LineArray($lines) {
	if ($null -eq $lines) { return , ([string[]]@()) }
	if ($lines -is [string]) { return , (Get-FileLines $lines) }
	return , ([string[]]@($lines))
}

function Get-HeadingLevel([string]$line) {
	if ($line -match '^(#{1,6}) ') { return $Matches[1].Length }
	return 0
}

function Get-SectionText($lines, [string]$headingPrefix) {
	$lines = ConvertTo-LineArray $lines
	$start = -1
	$level = 0
	for ($i = 0; $i -lt $lines.Count; $i++) {
		if ($lines[$i].StartsWith($headingPrefix)) {
			$start = $i
			$level = Get-HeadingLevel $lines[$i]
			break
		}
	}
	if ($start -lt 0) { return $null }
	$end = $lines.Count
	for ($j = $start + 1; $j -lt $lines.Count; $j++) {
		$lv = Get-HeadingLevel $lines[$j]
		if ($lv -gt 0 -and $lv -le $level) { $end = $j; break }
	}
	if ($end -le $start) { return $lines[$start] }
	return ($lines[$start..($end - 1)] -join "`n")
}

function Test-DuplicateHeading($lines, [string]$headingPrefix) {
	$lines = ConvertTo-LineArray $lines
	$count = 0
	foreach ($ln in $lines) {
		if ($ln.StartsWith($headingPrefix)) { $count++ }
	}
	return ($count -gt 1)
}

function Get-MaskedTasks([string]$text) {
	$norm = Get-NormalizedText $text
	return [regex]::Replace($norm, '(?m)^- \[[xX ]\]', '- [ ]')
}

function Get-DebugWithoutSliceGate([string]$text) {
	$lines = Get-FileLines $text
	$start = -1
	for ($i = 0; $i -lt $lines.Count; $i++) {
		if ($lines[$i] -eq "## Slice Gate Decisions" -or $lines[$i].StartsWith("## Slice Gate Decisions")) {
			$start = $i
			break
		}
	}
	if ($start -lt 0) { return ($lines -join "`n") }
	$end = $lines.Count
	for ($j = $start + 1; $j -lt $lines.Count; $j++) {
		if ((Get-HeadingLevel $lines[$j]) -eq 2) { $end = $j; break }
	}
	$kept = New-Object System.Collections.Generic.List[string]
	for ($k = 0; $k -lt $start; $k++) { [void]$kept.Add($lines[$k]) }
	for ($k = $end; $k -lt $lines.Count; $k++) { [void]$kept.Add($lines[$k]) }
	return ($kept -join "`n")
}

function Get-SliceNodeText([string[]]$lines, [string]$sliceId) {
	$start = -1
	for ($i = 0; $i -lt $lines.Count; $i++) {
		if ($lines[$i].StartsWith("# Срез ${sliceId}:") -or $lines[$i].StartsWith("# Срез ${sliceId} ")) {
			$start = $i
			break
		}
	}
	if ($start -lt 0) { return $null }
	$end = $lines.Count
	for ($j = $start + 1; $j -lt $lines.Count; $j++) {
		if ($lines[$j].StartsWith("# Срез ")) { $end = $j; break }
	}
	$keep = New-Object System.Collections.Generic.List[string]
	for ($i = $start; $i -lt $end; $i++) {
		$ln = $lines[$i]
		if (
			$ln.StartsWith("# Срез") -or
			$ln.StartsWith("**Сценарий:**") -or
			$ln.StartsWith("**Primary acceptance:**") -or
			$ln.StartsWith("**Приёмка:**") -or
			$ln.StartsWith("**Связь со spec:**") -or
			$ln.StartsWith("**Зависимости:**")
		) {
			[void]$keep.Add($ln)
		}
	}
	if ($keep.Count -eq 0) { return $null }
	return ($keep -join "`n")
}

function Get-ChosenVariantText([string[]]$lines) {
	$inOptions = $false
	foreach ($ln in $lines) {
		if ($ln.StartsWith("## Implementation Options")) { $inOptions = $true; continue }
		if ($inOptions -and (Get-HeadingLevel $ln) -eq 2) { break }
		if ($inOptions -and $ln -match '\|\s*Выбран\s*\|') { return $ln }
		if ($ln -match 'Выбран \*\*Option') { return $ln }
	}
	foreach ($ln in $lines) {
		if ($ln -match '\|\s*Выбран\s*\|') { return $ln }
	}
	return $null
}

function Get-ChosenLevelText([string[]]$lines) {
	$section = Get-SectionText $lines "### Выбранный уровень"
	if ($null -ne $section) { return $section }
	foreach ($ln in $lines) {
		if ($ln -match 'Уровень:') { return $ln }
	}
	return $null
}

function Get-OpenQuestionNodes([string[]]$lines) {
	$result = @{}
	$section = Get-SectionText $lines "## Open Questions"
	if ($null -eq $section) { return $result }
	$secLines = Get-FileLines $section
	foreach ($ln in $secLines) {
		if ($ln -match 'продуктов' -or $ln -match 'развилк') {
			$keyPart = ($ln.Trim() -replace '^[-*]\s+', '')
			if ($keyPart -and $keyPart -ne "Нет." -and $keyPart -ne "Нет") {
				$result["design.md#open-question:$keyPart"] = $ln
			}
		}
	}
	return $result
}

function Get-RequirementNodes([string]$specRel, [string]$text) {
	$nodes = @{}
	$dup = @{}
	$lines = Get-FileLines $text
	for ($i = 0; $i -lt $lines.Count; $i++) {
		if ($lines[$i].StartsWith("### Requirement:")) {
			$title = $lines[$i].Substring("### Requirement:".Length).Trim()
			$key = "${specRel}#requirement:$title"
			if ($nodes.ContainsKey($key)) { $dup[$key] = $true }
			$end = $lines.Count
			for ($j = $i + 1; $j -lt $lines.Count; $j++) {
				$lv = Get-HeadingLevel $lines[$j]
				if ($lv -gt 0 -and $lv -le 3) { $end = $j; break }
			}
			$nodes[$key] = ($lines[$i..($end - 1)] -join "`n")
		}
	}
	return @{ Nodes = $nodes; Duplicates = $dup }
}

function Get-ExtendSections([string]$debugText) {
	$result = New-Object System.Collections.Generic.List[object]
	$lines = Get-FileLines $debugText
	$n = 0
	$i = 0
	while ($i -lt $lines.Count) {
		if ($lines[$i].StartsWith("## Extend —") -or $lines[$i] -eq "## Extend") {
			$n++
			$end = $lines.Count
			for ($j = $i + 1; $j -lt $lines.Count; $j++) {
				if ((Get-HeadingLevel $lines[$j]) -eq 2) { $end = $j; break }
			}
			$body = ($lines[$i..($end - 1)] -join "`n")
			while ($body.EndsWith("`n")) { $body = $body.Substring(0, $body.Length - 1) }
			$result.Add([pscustomobject]@{ Key = "extend-$n"; Text = $body; Heading = $lines[$i] })
			$i = $end
		}
		else { $i++ }
	}
	return $result
}

function Get-ExternalContractDigest([string]$debugText) {
	$lines = Get-FileLines $debugText
	$section = Get-SectionText $lines "## External Contract Ledger"
	if ($null -eq $section) { return (Get-Sha256Text "") }
	$bodyLines = Get-FileLines $section
	$payload = New-Object System.Collections.Generic.List[string]
	foreach ($ln in $bodyLines) {
		if ($ln -match 'EC-') { [void]$payload.Add($ln.Trim()) }
	}
	if ($payload.Count -eq 0) { return (Get-Sha256Text "") }
	$ordered = $payload | Sort-Object
	return (Get-Sha256Text (($ordered -join "`n")))
}

function Get-DecisionFingerprints([string]$debugText) {
	$map = [ordered]@{}
	if ([string]::IsNullOrEmpty($debugText)) { return $map }
	$lines = Get-FileLines $debugText
	$id = $null
	$closed = $null
	$source = $null
	foreach ($ln in $lines) {
		if ($ln -match '^\s*-\s*id:\s*(.+)$') {
			if ($id -and $closed -and $source) {
				$map[$id] = Get-Sha256Text ($id + $closed + $source)
			}
			$id = $Matches[1].Trim().Trim('"')
			$closed = $null
			$source = $null
		}
		elseif ($ln -match '^\s*closed_at:\s*(.+)$') { $closed = $Matches[1].Trim().Trim('"') }
		elseif ($ln -match '^\s*source:\s*(.+)$') { $source = $Matches[1].Trim().Trim('"') }
	}
	if ($id -and $closed -and $source) {
		$map[$id] = Get-Sha256Text ($id + $closed + $source)
	}
	return $map
}

function Find-LatestReport([string]$reportsDir) {
	if (-not (Test-Path -LiteralPath $reportsDir)) { return $null }
	$items = @()
	Get-ChildItem -LiteralPath $reportsDir -File -Filter "verification-*.md" | ForEach-Object {
		if ($_.Name -match '^verification-(\d{4}-\d{2}-\d{2})(?:-(\d+))?\.md$') {
			$suffix = 0
			if ($Matches[2]) { $suffix = [int]$Matches[2] }
			$items += [pscustomobject]@{ Path = $_.FullName; Date = $Matches[1]; Suffix = $suffix; Name = $_.Name }
		}
	}
	if ($items.Count -eq 0) { return $null }
	$sorted = $items | Sort-Object Date, Suffix
	return $sorted[-1].Path
}

function Read-SnapshotMaps([string]$reportPath) {
	$result = @{
		Hashes = @{}
		Extend = @{}
		Recipe = $null
		HasNodeHashes = $false
	}
	if (-not $reportPath -or -not (Test-Path -LiteralPath $reportPath)) { return $result }
	$text = Read-Utf8Text $reportPath
	$lines = Get-FileLines $text
	$block = ""
	foreach ($ln in $lines) {
		if ($ln -match '^\s*snapshot_recipe:\s*(\d+)\s*$') { $result.Recipe = [int]$Matches[1] }
		if ($ln -match '^  artifact_hashes:\s*$') { $block = "hashes"; continue }
		if ($ln -match '^  extend_fingerprints:\s*$') { $block = "extend"; continue }
		if ($ln -match '^  [A-Za-z0-9_]+:' -and $ln -notmatch '^    ') { $block = ""; continue }
		if ($block -eq "hashes" -and $ln -match '^    (.+):\s*([0-9a-fA-F]{64}|absent)\s*$') {
			$result.Hashes[$Matches[1]] = $Matches[2].ToLowerInvariant()
			if ($Matches[1] -match '#') { $result.HasNodeHashes = $true }
		}
		if ($block -eq "extend" -and $ln -match '^    (.+):\s*([0-9a-fA-F]{64})\s*$') {
			$result.Extend[$Matches[1]] = $Matches[2].ToLowerInvariant()
		}
	}
	return $result
}

function Add-Node($nodes, $absent, $unclear, [string]$key, $text, [bool]$duplicate) {
	if ($duplicate) {
		$unclear[$key] = "заголовок раздвоился"
		$absent[$key] = $true
		return
	}
	if ($null -eq $text -or [string]::IsNullOrEmpty([string]$text)) {
		$absent[$key] = $true
		return
	}
	$nodes[$key] = Get-Sha256Text $text
}

function Add-SectionNode($nodes, $absent, $unclear, [string]$key, $text, [bool]$duplicate) {
	if ($duplicate) {
		$unclear[$key] = "заголовок раздвоился"
		$absent[$key] = $true
		return
	}
	if ($null -eq $text -or [string]::IsNullOrEmpty([string]$text)) {
		$absent[$key] = $true
		return
	}
	$nodes[$key] = Get-Sha256Section $text
}

function Get-PlanSnapshot([string]$changeDir, [string]$repoRoot, $axisOverride) {
	$proposalPath = Join-Path $changeDir "proposal.md"
	$designPath = Join-Path $changeDir "design.md"
	$tasksPath = Join-Path $changeDir "tasks.md"
	$debugPath = Join-Path $changeDir "debug.md"
	$specsDir = Join-Path $changeDir "specs"

	$proposal = Read-Utf8Text $proposalPath
	$design = Read-Utf8Text $designPath
	$tasks = Read-Utf8Text $tasksPath
	$debug = Read-Utf8Text $debugPath

	$raw = [ordered]@{}
	$nodes = [ordered]@{}
	$absent = [ordered]@{}
	$unclear = [ordered]@{}
	$mtimes = [ordered]@{}

	function Add-RawFile([string]$rel, [string]$path, $text) {
		if ($null -eq $text) { return }
		$raw[$rel] = Get-Sha256Text $text
		$mtimes[$rel] = (Get-Item -LiteralPath $path).LastWriteTime.ToString("yyyy-MM-ddTHH:mm:ss")
	}

	Add-RawFile "proposal.md" $proposalPath $proposal
	Add-RawFile "design.md" $designPath $design
	Add-RawFile "tasks.md" $tasksPath $tasks
	if ($null -ne $debug) {
		$raw["debug.md"] = Get-Sha256Text $debug
		$mtimes["debug.md"] = (Get-Item -LiteralPath $debugPath).LastWriteTime.ToString("yyyy-MM-ddTHH:mm:ss")
		$raw["debug.md#without-slice-gate"] = Get-Sha256Section (Get-DebugWithoutSliceGate $debug)
	}

	if ($null -ne $tasks) {
		$raw["tasks.md#normalized"] = Get-Sha256Text (Get-MaskedTasks $tasks)
	}

	$specFiles = @()
	if (Test-Path -LiteralPath $specsDir) {
		$specFiles = @(Get-ChildItem -LiteralPath $specsDir -Recurse -File -Filter "spec.md" | Sort-Object FullName)
	}
	foreach ($sf in $specFiles) {
		$rel = "specs/" + $sf.Directory.Name + "/spec.md"
		$txt = Read-Utf8Text $sf.FullName
		Add-RawFile $rel $sf.FullName $txt
		$req = Get-RequirementNodes $rel $txt
		foreach ($k in @($req.Nodes.Keys)) {
			$dup = $req.Duplicates.ContainsKey($k)
			Add-SectionNode $nodes $absent $unclear $k $req.Nodes[$k] $dup
		}
	}

	if ($null -ne $proposal) {
		$pLines = Get-FileLines $proposal
		$why = Get-SectionText $pLines "## Why"
		$dupWhy = Test-DuplicateHeading $pLines "## Why"
		Add-SectionNode $nodes $absent $unclear "proposal.md#why" $why $dupWhy
	}
	else {
		$absent["proposal.md#why"] = $true
	}

	if ($null -ne $design) {
		$dLines = Get-FileLines $design
		$dec = Get-SectionText $dLines "## Decisions"
		$bc = Get-SectionText $dLines "## Behavior Contract"
		$dupAxis = (Test-DuplicateHeading $dLines "## Decisions") -or (Test-DuplicateHeading $dLines "## Behavior Contract")
		if (-not [string]::IsNullOrEmpty([string]$axisOverride)) {
			Add-SectionNode $nodes $absent $unclear "design.md#axis" $axisOverride $dupAxis
		}
		elseif ($null -eq $dec -and $null -eq $bc) {
			Add-Node $nodes $absent $unclear "design.md#axis" $design $dupAxis
		}
		else {
			$axisParts = @()
			if ($null -ne $dec) { $axisParts += $dec }
			if ($null -ne $bc) { $axisParts += $bc }
			Add-SectionNode $nodes $absent $unclear "design.md#axis" ($axisParts -join "`n") $dupAxis
		}

		$chosen = Get-ChosenVariantText $dLines
		Add-Node $nodes $absent $unclear "design.md#chosen-variant" $chosen $false

		$level = Get-ChosenLevelText $dLines
		Add-Node $nodes $absent $unclear "design.md#chosen-level" $level $false

		$vd = Get-SectionText $dLines "## Решения verify (зафиксировано)"
		$dupVd = Test-DuplicateHeading $dLines "## Решения verify (зафиксировано)"
		Add-SectionNode $nodes $absent $unclear "design.md#verify-decisions" $vd $dupVd

		$oq = Get-OpenQuestionNodes $dLines
		foreach ($k in @($oq.Keys)) {
			Add-Node $nodes $absent $unclear $k $oq[$k] $false
		}
	}
	else {
		$absent["design.md#axis"] = $true
		$absent["design.md#chosen-variant"] = $true
		$absent["design.md#chosen-level"] = $true
		$absent["design.md#verify-decisions"] = $true
	}

	if ($null -ne $tasks) {
		$tLines = Get-FileLines $tasks
		$sliceIds = New-Object System.Collections.Generic.List[string]
		foreach ($ln in $tLines) {
			if ($ln -match '^# Срез (S\d+)') { [void]$sliceIds.Add($Matches[1]) }
		}
		foreach ($sid in $sliceIds) {
			$nodeText = Get-SliceNodeText $tLines $sid
			Add-SectionNode $nodes $absent $unclear "tasks.md#slice:$sid" $nodeText $false
		}
		Add-Node $nodes $absent $unclear "tasks.md#normalized" (Get-MaskedTasks $tasks) $false
	}

	$extend = [ordered]@{}
	if ($null -ne $debug) {
		foreach ($sec in (Get-ExtendSections $debug)) {
			$extend[$sec.Key] = Get-Sha256Text $sec.Text
		}
	}

	$rules = [ordered]@{}
	foreach ($rel in $script:RuleFiles) {
		$path = Join-Path $repoRoot ($rel -replace '/', '\')
		$txt = Read-Utf8Text $path
		if ($null -ne $txt) { $rules[$rel] = Get-Sha256Text $txt }
	}

	$digest = Get-Sha256Text ""
	$decisions = [ordered]@{}
	if ($null -ne $debug) {
		$digest = Get-ExternalContractDigest $debug
		$decisions = Get-DecisionFingerprints $debug
	}

	return @{
		Raw = $raw
		Nodes = $nodes
		Absent = $absent
		Unclear = $unclear
		Extend = $extend
		Rules = $rules
		Digest = $digest
		Decisions = $decisions
		Mtimes = $mtimes
	}
}

function Compare-PlanSnapshot($current, $snapshot) {
	$nodeResults = New-Object System.Collections.Generic.List[object]
	$changed = New-Object System.Collections.Generic.List[string]
	$gone = New-Object System.Collections.Generic.List[string]
	$newNodes = New-Object System.Collections.Generic.List[string]
	$absentNow = New-Object System.Collections.Generic.List[string]
	$unclear = New-Object System.Collections.Generic.List[string]

	$snapHashes = $snapshot.Hashes
	$oldRecipe = ($null -eq $snapshot.Recipe)

	if ($oldRecipe) {
		$rawChangedOld = New-Object System.Collections.Generic.List[string]
		foreach ($k in @($current.Raw.Keys)) {
			if ($k -match '#') { continue }
			if ($snapHashes.ContainsKey($k) -and $snapHashes[$k] -ne $current.Raw[$k]) {
				[void]$rawChangedOld.Add($k)
			}
		}
		$obligationFiles = New-Object System.Collections.Generic.List[string]
		foreach ($k in @($current.Raw.Keys)) {
			if ($k -eq "debug.md") { continue }
			if ($k -match '#') { continue }
			if (-not $snapHashes.ContainsKey($k)) { continue }
			if ($k -eq "tasks.md") {
				$normNow = $current.Raw["tasks.md#normalized"]
				$normSnap = $null
				if ($snapHashes.ContainsKey("tasks.md#normalized")) { $normSnap = $snapHashes["tasks.md#normalized"] }
				if ($normSnap -and $normNow -eq $normSnap) { continue }
				if ($snapHashes[$k] -ne $current.Raw[$k]) { [void]$obligationFiles.Add($k) }
				continue
			}
			if ($snapHashes[$k] -ne $current.Raw[$k]) { [void]$obligationFiles.Add($k) }
		}
		$boundaryOld = "ok"
		if ($obligationFiles.Count -gt 0) { $boundaryOld = "unclear" }
		foreach ($k in @($current.Absent.Keys)) { [void]$absentNow.Add($k) }
		foreach ($k in @($current.Nodes.Keys | Sort-Object)) {
			$nodeResults.Add([pscustomobject]@{ key = $k; status = "computed"; hash = $current.Nodes[$k] })
		}
		foreach ($k in @($current.Absent.Keys | Sort-Object)) {
			$nodeResults.Add([pscustomobject]@{ key = $k; status = "absent"; hash = $null; note = "узла нет" })
		}
		return @{
			NodesMatch = ($obligationFiles.Count -eq 0)
			Boundary = $boundaryOld
			Changed = @($obligationFiles)
			Gone = @()
			New = @()
			Absent = @($absentNow)
			Unclear = @()
			RawChanged = @($rawChangedOld)
			ExtendChanged = @()
			NodeResults = $nodeResults
			OldRecipe = $true
		}
	}
	$currentKeys = New-Object 'System.Collections.Generic.HashSet[string]'
	foreach ($k in @($current.Nodes.Keys)) { [void]$currentKeys.Add($k) }
	foreach ($k in @($current.Absent.Keys)) { [void]$currentKeys.Add($k) }
	foreach ($k in @($current.Raw.Keys)) {
		if ($k -match '#') { [void]$currentKeys.Add($k) }
	}

	$obligationSnap = @()
	foreach ($k in @($snapHashes.Keys)) {
		if ($k -match '#' -or $k -eq "tasks.md#normalized") { $obligationSnap += $k }
	}

	foreach ($k in ($currentKeys | Sort-Object)) {
		$status = "matched"
		$hash = $null
		if ($current.Unclear.Contains($k)) {
			$status = "unclear"
			[void]$unclear.Add($k)
		}
		elseif ($current.Absent.Contains($k)) {
			$status = "absent"
			[void]$absentNow.Add($k)
			if ($snapHashes.ContainsKey($k) -and $snapHashes[$k] -ne "absent") {
				[void]$gone.Add($k)
			}
		}
		elseif ($current.Raw.Contains($k) -and -not $current.Nodes.Contains($k)) {
			$hash = $current.Raw[$k]
			if (-not $snapHashes.ContainsKey($k)) {
				$status = "new"
				[void]$newNodes.Add($k)
				[void]$changed.Add($k)
			}
			elseif ($snapHashes[$k] -ne $hash) {
				$status = "changed"
				[void]$changed.Add($k)
			}
		}
		else {
			$hash = $current.Nodes[$k]
			if (-not $snapHashes.ContainsKey($k)) {
				$status = "new"
				[void]$newNodes.Add($k)
				[void]$changed.Add($k)
			}
			elseif ($snapHashes[$k] -eq "absent") {
				$status = "new"
				[void]$newNodes.Add($k)
				[void]$changed.Add($k)
			}
			elseif ($snapHashes[$k] -ne $hash) {
				$status = "changed"
				[void]$changed.Add($k)
			}
		}
		$note = $null
		if ($status -eq "absent") { $note = "узла нет" }
		$nodeResults.Add([pscustomobject]@{ key = $k; status = $status; hash = $hash; note = $note })
	}

	foreach ($k in $obligationSnap) {
		if (-not $currentKeys.Contains($k)) {
			[void]$gone.Add($k)
			[void]$changed.Add($k)
			$nodeResults.Add([pscustomobject]@{ key = $k; status = "gone"; hash = $null })
		}
	}

	$rawChanged = New-Object System.Collections.Generic.List[string]
	foreach ($k in @($current.Raw.Keys)) {
		if ($k -match '#') { continue }
		if ($snapHashes.ContainsKey($k) -and $snapHashes[$k] -ne $current.Raw[$k]) {
			[void]$rawChanged.Add($k)
		}
	}

	$extendChanged = New-Object System.Collections.Generic.List[string]
	foreach ($k in @($current.Extend.Keys)) {
		if (-not $snapshot.Extend.ContainsKey($k) -or $snapshot.Extend[$k] -ne $current.Extend[$k]) {
			[void]$extendChanged.Add($k)
		}
	}

	$boundary = "ok"
	if ($unclear.Count -gt 0) { $boundary = "unclear" }
	elseif ($gone.Count -gt 0) {
		# исчезнувший узел при живом файле — граница может быть неясной, если заголовок не находится
		foreach ($k in $gone) {
			if ($current.Absent.Contains($k)) { $boundary = "unclear"; [void]$unclear.Add($k) }
		}
	}

	$nodesMatch = ($changed.Count -eq 0 -and $unclear.Count -eq 0)
	return @{
		NodesMatch = $nodesMatch
		Boundary = $boundary
		Changed = @($changed)
		Gone = @($gone)
		New = @($newNodes)
		Absent = @($absentNow)
		Unclear = @($unclear)
		RawChanged = @($rawChanged)
		ExtendChanged = @($extendChanged)
		NodeResults = $nodeResults
		OldRecipe = $false
	}
}

function Get-YamlScalar([string]$value) {
	if ($null -eq $value) { return "null" }
	if ($value -match '[:#]' -or $value -match '[^\x20-\x7E]') { return '"' + ($value -replace '"', '\"') + '"' }
	return $value
}

function Set-SnapshotBlock([string]$reportText, $current, [string]$writeKind, [string[]]$promiseFiles) {
	$nl = "`n"
	if ($reportText -match "`r`n") { $nl = "`r`n" }
	$lines = $reportText -split "`r?`n", -1
	$out = New-Object System.Collections.Generic.List[string]
	$i = 0
	$inSnapshot = $false
	$skipUntilNextSnapKey = $false
	$wroteRecipe = $false

	function Add-MapBlock($list, [string]$title, $map, [hashtable]$absent) {
		[void]$list.Add("  ${title}:")
		$keys = @()
		if ($map) { $keys += @($map.Keys) }
		if ($absent) { $keys += @($absent.Keys) }
		$keys = $keys | Select-Object -Unique | Sort-Object
		if ($keys.Count -eq 0) {
			$list[$list.Count - 1] = "  ${title}: {}"
			return
		}
		foreach ($k in $keys) {
			if ($absent -and $absent.Contains($k) -and -not ($map -and $map.Contains($k))) {
				[void]$list.Add("    ${k}: absent")
			}
			elseif ($map.Contains($k)) {
				[void]$list.Add("    ${k}: $($map[$k])")
			}
		}
	}

	while ($i -lt $lines.Count) {
		$ln = $lines[$i]
		if ($ln -eq "snapshot:") { $inSnapshot = $true }

		if ($inSnapshot -and $ln -match '^  snapshot_recipe:') {
			if ($writeKind -eq "full" -or $writeKind -eq "nodes") {
				[void]$out.Add("  snapshot_recipe: 1")
				$wroteRecipe = $true
			}
			else { [void]$out.Add($ln) }
			$i++
			continue
		}

		if ($inSnapshot -and $ln -match '^  artifact_hashes:\s*(\{\})?\s*$') {
			if ($writeKind -eq "proposal") {
				[void]$out.Add($ln)
				$i++
				while ($i -lt $lines.Count -and $lines[$i] -match '^    ') {
					if ($lines[$i] -match '^    proposal\.md:') {
						[void]$out.Add("    proposal.md: $($current.Raw['proposal.md'])")
					}
					else { [void]$out.Add($lines[$i]) }
					$i++
				}
				continue
			}
			if ($writeKind -eq "nodes") {
				# keep raw keys, replace node keys
				[void]$out.Add("  artifact_hashes:")
				$i++
				$keptRaw = [ordered]@{}
				while ($i -lt $lines.Count -and $lines[$i] -match '^    ') {
					if ($lines[$i] -match '^    (.+):\s*(.+)\s*$') {
						$key = $Matches[1]
						if ($key -notmatch '#' -and $key -ne "tasks.md#normalized" -and $key -ne "debug.md#without-slice-gate") {
							$keptRaw[$key] = $Matches[2]
						}
					}
					$i++
				}
				foreach ($k in @($keptRaw.Keys)) { [void]$out.Add("    ${k}: $($keptRaw[$k])") }
				if ($current.Raw.Contains("tasks.md#normalized")) { [void]$out.Add("    tasks.md#normalized: $($current.Raw['tasks.md#normalized'])") }
				if ($current.Raw.Contains("debug.md#without-slice-gate")) { [void]$out.Add("    debug.md#without-slice-gate: $($current.Raw['debug.md#without-slice-gate'])") }
				foreach ($k in @($current.Nodes.Keys | Sort-Object)) { [void]$out.Add("    ${k}: $($current.Nodes[$k])") }
				foreach ($k in @($current.Absent.Keys | Sort-Object)) {
					if (-not $current.Nodes.Contains($k)) { [void]$out.Add("    ${k}: absent") }
				}
				continue
			}
			if ($writeKind -eq "promise") {
				[void]$out.Add($ln)
				$i++
				while ($i -lt $lines.Count -and $lines[$i] -match '^    ') {
					[void]$out.Add($lines[$i])
					$i++
				}
				continue
			}
			# full
			[void]$out.Add("  artifact_hashes:")
			$i++
			while ($i -lt $lines.Count -and $lines[$i] -match '^    ') { $i++ }
			foreach ($k in @($current.Raw.Keys)) { [void]$out.Add("    ${k}: $($current.Raw[$k])") }
			foreach ($k in @($current.Nodes.Keys | Sort-Object)) {
				if (-not $current.Raw.Contains($k)) { [void]$out.Add("    ${k}: $($current.Nodes[$k])") }
			}
			foreach ($k in @($current.Absent.Keys | Sort-Object)) {
				if (-not $current.Nodes.Contains($k)) { [void]$out.Add("    ${k}: absent") }
			}
			continue
		}

		if ($inSnapshot -and $ln -match '^  extend_fingerprints:\s*(\{\})?\s*$' -and ($writeKind -eq "full" -or $writeKind -eq "nodes")) {
			$i++
			while ($i -lt $lines.Count -and $lines[$i] -match '^    ') { $i++ }
			if ($current.Extend.Count -eq 0) { [void]$out.Add("  extend_fingerprints: {}") }
			else {
				[void]$out.Add("  extend_fingerprints:")
				foreach ($k in @($current.Extend.Keys)) { [void]$out.Add("    ${k}: $($current.Extend[$k])") }
			}
			continue
		}

		if ($inSnapshot -and $ln -match '^  artifacts_mtime:\s*$' -and ($writeKind -eq "full" -or $writeKind -eq "proposal")) {
			[void]$out.Add("  artifacts_mtime:")
			$i++
			$keptMtimes = New-Object System.Collections.Generic.List[string]
			while ($i -lt $lines.Count -and $lines[$i] -match '^    ') {
				[void]$keptMtimes.Add($lines[$i])
				$i++
			}
			if ($writeKind -eq "proposal") {
				$wroteProposalMtime = $false
				foreach ($old in $keptMtimes) {
					if ($old -match '^    proposal\.md:') {
						[void]$out.Add("    proposal.md: `"$($current.Mtimes['proposal.md'])`"")
						$wroteProposalMtime = $true
					}
					else { [void]$out.Add($old) }
				}
				if (-not $wroteProposalMtime -and $current.Mtimes.Contains("proposal.md")) {
					[void]$out.Add("    proposal.md: `"$($current.Mtimes['proposal.md'])`"")
				}
			}
			else {
				foreach ($k in @($current.Mtimes.Keys)) {
					[void]$out.Add("    ${k}: `"$($current.Mtimes[$k])`"")
				}
			}
			continue
		}

		if ($inSnapshot -and $ln -match '^  rules_versions:\s*(\{\})?\s*$' -and $writeKind -eq "full") {
			$i++
			while ($i -lt $lines.Count -and $lines[$i] -match '^    ') { $i++ }
			[void]$out.Add("  rules_versions:")
			foreach ($k in @($current.Rules.Keys)) { [void]$out.Add("    ${k}: $($current.Rules[$k])") }
			continue
		}

		if ($inSnapshot -and $ln -match '^  decision_fingerprints:\s*(\{\})?\s*$' -and $writeKind -eq "full") {
			$i++
			while ($i -lt $lines.Count -and ($lines[$i] -match '^    ' -or $lines[$i] -match '^  decision_fingerprints:')) { if ($lines[$i] -match '^  decision_fingerprints:') { $i++; continue } else { $i++ } }
			if ($current.Decisions.Count -eq 0) { [void]$out.Add("  decision_fingerprints: {}") }
			else {
				[void]$out.Add("  decision_fingerprints:")
				foreach ($k in @($current.Decisions.Keys)) { [void]$out.Add("    ${k}: $($current.Decisions[$k])") }
			}
			continue
		}

		if ($inSnapshot -and $ln -match '^  external_contract_digest:') {
			if ($writeKind -eq "full") { [void]$out.Add("  external_contract_digest: $($current.Digest)") }
			else { [void]$out.Add($ln) }
			$i++
			continue
		}

		if ($ln -eq "---" -and $inSnapshot) { $inSnapshot = $false }
		[void]$out.Add($ln)
		$i++
	}

	$text = ($out -join $nl)
	if (-not $wroteRecipe -and ($writeKind -eq "full" -or $writeKind -eq "nodes")) {
		$text = $text -replace '(?m)^snapshot:\s*$', "snapshot:$nl  snapshot_recipe: 1"
	}
	return $text
}

function Write-ReportUtf8([string]$path, [string]$text) {
	$utf8 = New-Object System.Text.UTF8Encoding $false
	[System.IO.File]::WriteAllText($path, $text, $utf8)
}

function Encode-JsonString([string]$text) {
	if ($null -eq $text) { return "null" }
	$sb = New-Object System.Text.StringBuilder
	[void]$sb.Append('"')
	foreach ($ch in $text.ToCharArray()) {
		switch ($ch) {
			'"' { [void]$sb.Append('\"') }
			'\' { [void]$sb.Append('\\') }
			"`n" { [void]$sb.Append('\n') }
			"`r" { [void]$sb.Append('\r') }
			"`t" { [void]$sb.Append('\t') }
			default {
				$code = [int]$ch
				if ($code -lt 32) { [void]$sb.AppendFormat('\u{0:x4}', $code) }
				else { [void]$sb.Append($ch) }
			}
		}
	}
	[void]$sb.Append('"')
	return $sb.ToString()
}

function Encode-Json($value) {
	if ($null -eq $value) { return "null" }
	if ($value -is [bool]) {
		if ($value) { return "true" } else { return "false" }
	}
	if ($value -is [byte] -or $value -is [int16] -or $value -is [int] -or $value -is [long] -or $value -is [double] -or $value -is [decimal] -or $value -is [single]) {
		return ([string]$value)
	}
	if ($value -is [string]) { return (Encode-JsonString $value) }
	if ($value -is [System.Collections.IDictionary]) {
		$parts = New-Object System.Collections.Generic.List[string]
		foreach ($k in @($value.Keys)) {
			[void]$parts.Add((Encode-JsonString ([string]$k)) + ":" + (Encode-Json $value[$k]))
		}
		return ("{" + ($parts -join ",") + "}")
	}
	if ($value -is [System.Array] -or $value -is [System.Collections.IList]) {
		$parts = New-Object System.Collections.Generic.List[string]
		foreach ($item in @($value)) { [void]$parts.Add((Encode-Json $item)) }
		return ("[" + ($parts -join ",") + "]")
	}
	if ($value -is [pscustomobject]) {
		$parts = New-Object System.Collections.Generic.List[string]
		foreach ($p in $value.PSObject.Properties) {
			if ($p.MemberType -ne 'NoteProperty') { continue }
			[void]$parts.Add((Encode-JsonString $p.Name) + ":" + (Encode-Json $p.Value))
		}
		return ("{" + ($parts -join ",") + "}")
	}
	return (Encode-JsonString ([string]$value))
}

function As-JsonList($items) {
	$list = New-Object System.Collections.ArrayList
	if ($null -ne $items) {
		foreach ($x in @($items)) {
			if ($null -ne $x -and -not ($x -is [System.Management.Automation.PSCustomObject] -and @($x.PSObject.Properties).Count -eq 0)) {
				[void]$list.Add($x)
			}
			elseif ($x -is [System.Management.Automation.PSCustomObject]) {
				[void]$list.Add($x)
			}
		}
	}
	return ,$list
}

function ConvertTo-JsonSafe($obj) {
	return (Encode-Json $obj)
}

# --- main ---

$changeDir = (Resolve-Path -LiteralPath $ChangeDir).Path
$repoRoot = Get-RepoRoot $changeDir
$reportsDir = Join-Path $changeDir "reports"

$axisOverride = $null
if ($Mode -eq "DecisionsHash" -and $SubstituteOld -and $SubstituteNew) {
	$designText = Read-Utf8Text (Join-Path $changeDir "design.md")
	if ($null -eq $designText) { throw "design.md не найден" }
	$dLines = Get-FileLines $designText
	$dec = Get-SectionText $dLines "## Decisions"
	$bc = Get-SectionText $dLines "## Behavior Contract"
	$axisParts = @()
	if ($null -ne $dec) { $axisParts += $dec }
	if ($null -ne $bc) { $axisParts += $bc }
	$axisText = if ($axisParts.Count -eq 0) { $designText } else { $axisParts -join "`n" }
	$axisOverride = $axisText.Replace($SubstituteNew, $SubstituteOld)
}

$current = Get-PlanSnapshot $changeDir $repoRoot $axisOverride

if (-not $ReportPath) {
	$ReportPath = Find-LatestReport $reportsDir
}

$snapshot = Read-SnapshotMaps $ReportPath
$compare = $null
if ($ReportPath) { $compare = Compare-PlanSnapshot $current $snapshot }

$result = [ordered]@{
	mode = $Mode
	change_dir = $changeDir
	report = $ReportPath
	snapshot_recipe_current = 1
	snapshot_recipe_report = $snapshot.Recipe
	old_snapshot_without_recipe = ($null -ne $ReportPath -and $null -eq $snapshot.Recipe)
	old_snapshot_without_nodes = ($null -ne $ReportPath -and -not $snapshot.HasNodeHashes)
	nodes_match = $(if ($compare) { $compare.NodesMatch } else { $null })
	boundary = $(if ($compare) { $compare.Boundary } else { $null })
	changed_before_verify = (As-JsonList $(if ($compare) { $compare.Changed } else { @() }))
	absent = (As-JsonList @($current.Absent.Keys))
	absent_says = $(
		$says = $null
		foreach ($k in @($current.Absent.Keys)) {
			$required = ($k -eq "proposal.md#why" -or $k -eq "design.md#axis" -or $k -eq "design.md#chosen-variant" -or $k -eq "tasks.md#normalized" -or $k -like "tasks.md#slice:*" -or $k -like "*#requirement:*")
			$snapHash = $null
			if ($null -ne $snapshot.Hashes -and $snapshot.Hashes.ContainsKey($k)) { $snapHash = $snapshot.Hashes[$k] }
			if ($required -or ($snapHash -and $snapHash -ne "absent")) { $says = "узла нет"; break }
		}
		$says
	)
	unclear = (As-JsonList $(if ($compare) { $compare.Unclear } else { @() }))
	raw_changed = (As-JsonList $(if ($compare) { $compare.RawChanged } else { @() }))
	extend_changed = (As-JsonList $(if ($compare) { $compare.ExtendChanged } else { @() }))
	old_recipe_rule = $(if ($compare) { [bool]$compare.OldRecipe } else { $false })
	artifact_hashes = $current.Raw
	node_hashes = $current.Nodes
	extend_fingerprints = $current.Extend
	decision_fingerprints = $current.Decisions
	rules_versions = $current.Rules
	external_contract_digest = $current.Digest
	nodes = (As-JsonList $(if ($compare) { $compare.NodeResults } else { @() }))
}

if ($Mode -eq "DecisionsHash") {
	$result["axis_hash"] = $current.Nodes["design.md#axis"]
	$result["substituted"] = [bool]($SubstituteOld -and $SubstituteNew)
}

if ($Mode -eq "WriteFull") {
	if (-not $ReportPath) { throw "Нет файла отчёта для записи полного блока сумм" }
	$reportText = Read-Utf8Text $ReportPath
	$newText = Set-SnapshotBlock $reportText $current "full" @()
	Write-ReportUtf8 $ReportPath $newText
	$result["written"] = $ReportPath
}
elseif ($Mode -eq "WriteNodes") {
	if (-not $ReportPath) { throw "Нет файла отчёта для дописи сумм узлов" }
	$reportText = Read-Utf8Text $ReportPath
	$newText = Set-SnapshotBlock $reportText $current "nodes" @()
	Write-ReportUtf8 $ReportPath $newText
	$result["written"] = $ReportPath
}
elseif ($Mode -eq "WriteProposal") {
	if (-not $ReportPath) { throw "Нет файла отчёта для записи суммы proposal.md" }
	$reportText = Read-Utf8Text $ReportPath
	$newText = Set-SnapshotBlock $reportText $current "proposal" @()
	Write-ReportUtf8 $ReportPath $newText
	$result["written"] = $ReportPath
}
elseif ($Mode -eq "WritePromise") {
	if (-not $ReportPath) { throw "Нет файла отчёта для записи ответа «обещание не меняется»" }
	$reportText = Read-Utf8Text $ReportPath
	$promise = [ordered]@{
		files = @{}
		nodes = @{}
	}
	$fileList = @()
	if ($Files) { $fileList = $Files }
	elseif ($compare) { $fileList = $compare.RawChanged }
	foreach ($f in $fileList) {
		if ($current.Raw.Contains($f)) { $promise.files[$f] = $current.Raw[$f] }
	}
	foreach ($k in @($current.Nodes.Keys)) { $promise.nodes[$k] = $current.Nodes[$k] }
	$nl = "`n"
	if ($reportText -match "`r`n") { $nl = "`r`n" }
	$entry = "  - files: " + (($promise.files.Keys | ForEach-Object { "$_=$($promise.files[$_])" }) -join "; ") + "; nodes: " + (($promise.nodes.Keys | ForEach-Object { "$_=$($promise.nodes[$_])" }) -join "; ")
	if ($reportText -match '(?m)^  promise_unchanged:\s*\[\]\s*$') {
		$reportText = [regex]::Replace($reportText, '(?m)^  promise_unchanged:\s*\[\]\s*$', "  promise_unchanged:$nl$entry")
	}
	elseif ($reportText -match '(?m)^  promise_unchanged:\s*$') {
		$reportText = [regex]::Replace($reportText, '(?m)^  promise_unchanged:\s*$', "  promise_unchanged:$nl$entry")
	}
	else {
		$reportText = $reportText -replace '(?m)^  extend_fingerprints:', "  promise_unchanged:$nl$entry$nl  extend_fingerprints:"
	}
	Write-ReportUtf8 $ReportPath $reportText
	$result["written"] = $ReportPath
	$result["promise_unchanged"] = $promise
}

$json = ConvertTo-JsonSafe $result
if ($OutFile) {
	$utf8 = New-Object System.Text.UTF8Encoding $false
	[System.IO.File]::WriteAllText($OutFile, $json, $utf8)
}
Write-Output $json
