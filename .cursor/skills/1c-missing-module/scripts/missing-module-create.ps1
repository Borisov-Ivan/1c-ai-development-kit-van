# missing-module-create — write an empty canonical 1C module file if it is missing.
# Windows PowerShell 5.1. Does not write object XML or ConfigDumpInfo. Does not overwrite.

[CmdletBinding(PositionalBinding = $false)]
param(
	[Parameter(Mandatory = $true)]
	[string]$DumpRoot,

	[string]$ModuleKind,

	[string]$OwnerName,

	[string]$ModulePath
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

function Fail([string]$message) {
	[Console]::Error.WriteLine($message)
	exit 1
}

function Write-Result([string]$status, [string]$path, [string]$reason) {
	Write-Output ("status=" + $status)
	Write-Output ("path=" + $path)
	if ($reason) { Write-Output ("reason=" + $reason) }
}

function Get-FullPathSafe([string]$path) {
	if ([string]::IsNullOrWhiteSpace($path)) { return $null }
	return [System.IO.Path]::GetFullPath($path)
}

function Test-IsUnderRoot([string]$rootFull, [string]$candidateFull) {
	$rootNorm = $rootFull.TrimEnd('\', '/')
	$candNorm = $candidateFull.TrimEnd('\', '/')
	if ($candNorm.Equals($rootNorm, [System.StringComparison]::OrdinalIgnoreCase)) { return $true }
	$prefix = $rootNorm + [System.IO.Path]::DirectorySeparatorChar
	return $candNorm.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)
}

function Get-RelativeUnix([string]$rootFull, [string]$full) {
	$rootNorm = $rootFull.TrimEnd('\', '/')
	if ([string]::IsNullOrEmpty($full) -or $full.Length -lt $rootNorm.Length) {
		Fail "Path is outside DumpRoot."
	}
	if (-not $full.StartsWith($rootNorm, [System.StringComparison]::OrdinalIgnoreCase)) {
		Fail "Path is outside DumpRoot."
	}
	$rel = $full.Substring($rootNorm.Length).TrimStart('\', '/')
	return ($rel -replace '\\', '/')
}

function Get-CandidateList($raw) {
	$list = New-Object System.Collections.Generic.List[string]
	if ($null -eq $raw) { return ,$list }
	foreach ($item in @($raw)) {
		if ($item -is [System.Collections.IEnumerable] -and -not ($item -is [string])) {
			foreach ($inner in $item) {
				if (-not [string]::IsNullOrWhiteSpace([string]$inner)) { [void]$list.Add([string]$inner) }
			}
		}
		elseif (-not [string]::IsNullOrWhiteSpace([string]$item)) {
			[void]$list.Add([string]$item)
		}
	}
	return ,$list
}

$script:KindAliases = @{
	"ManagerModule" = "ManagerModule"
	"ObjectModule" = "ObjectModule"
	"FormModule" = "FormModule"
	"CommandModule" = "CommandModule"
	"RecordSetModule" = "RecordSetModule"
	"ValueManagerModule" = "ValueManagerModule"
	"Module" = "Module"
	"ManagedApplicationModule" = "ManagedApplicationModule"
	"SessionModule" = "SessionModule"
	"ExternalConnectionModule" = "ExternalConnectionModule"
}

$script:ManagerOwners = @(
	"Catalogs", "Documents", "DocumentJournals", "Enums", "Reports", "DataProcessors",
	"InformationRegisters", "AccumulationRegisters", "AccountingRegisters", "CalculationRegisters",
	"ChartsOfCharacteristicTypes", "ChartsOfAccounts", "ChartsOfCalculationTypes",
	"BusinessProcesses", "Tasks", "ExchangePlans"
)
$script:ObjectOwners = @(
	"Catalogs", "Documents", "Reports", "DataProcessors",
	"ChartsOfCharacteristicTypes", "ChartsOfAccounts", "ChartsOfCalculationTypes",
	"BusinessProcesses", "Tasks", "ExchangePlans"
)
$script:RecordSetOwners = @(
	"InformationRegisters", "AccumulationRegisters", "AccountingRegisters", "CalculationRegisters"
)
$script:CommonModuleOwners = @("CommonModules", "HTTPServices", "WebServices")
$script:TopFolders = @(
	"Catalogs", "Documents", "DocumentJournals", "Enums", "Reports", "DataProcessors",
	"InformationRegisters", "AccumulationRegisters", "AccountingRegisters", "CalculationRegisters",
	"ChartsOfCharacteristicTypes", "ChartsOfAccounts", "ChartsOfCalculationTypes",
	"BusinessProcesses", "Tasks", "ExchangePlans", "Constants", "CommonModules",
	"HTTPServices", "WebServices"
)

function Resolve-ModuleKind([string]$kind) {
	if ([string]::IsNullOrWhiteSpace($kind)) { return $null }
	if ($script:KindAliases.ContainsKey($kind)) { return $script:KindAliases[$kind] }
	foreach ($key in $script:KindAliases.Keys) {
		if ($key.Equals($kind, [System.StringComparison]::OrdinalIgnoreCase)) {
			return $script:KindAliases[$key]
		}
	}
	return $null
}

function Get-OwnerFolderKind([string]$relativeUnix) {
	$parts = $relativeUnix -split '/'
	if ($parts.Length -eq 0) { return $null }
	if ($relativeUnix -eq "Configuration.xml") { return "Configuration" }
	if ($parts -contains "Forms") { return "Form" }
	if ($parts -contains "Commands") { return "Command" }
	if ($script:TopFolders -contains $parts[0]) { return $parts[0] }
	return $null
}

function Test-KindAllowed([string]$kind, [string]$ownerFolderKind) {
	switch ($kind) {
		"ManagerModule" { return ($script:ManagerOwners -contains $ownerFolderKind) }
		"ObjectModule" { return ($script:ObjectOwners -contains $ownerFolderKind) }
		"RecordSetModule" { return ($script:RecordSetOwners -contains $ownerFolderKind) }
		"ValueManagerModule" { return ($ownerFolderKind -eq "Constants") }
		"Module" { return ($script:CommonModuleOwners -contains $ownerFolderKind) }
		"FormModule" { return ($ownerFolderKind -eq "Form") }
		"CommandModule" { return ($ownerFolderKind -eq "Command") }
		"ManagedApplicationModule" { return ($ownerFolderKind -eq "Configuration") }
		"SessionModule" { return ($ownerFolderKind -eq "Configuration") }
		"ExternalConnectionModule" { return ($ownerFolderKind -eq "Configuration") }
		default { return $false }
	}
}

function Get-CanonicalRelative([string]$kind, [string]$ownerRelativeUnix) {
	if ($kind -eq "ManagedApplicationModule") { return "Ext/ManagedApplicationModule.bsl" }
	if ($kind -eq "SessionModule") { return "Ext/SessionModule.bsl" }
	if ($kind -eq "ExternalConnectionModule") { return "Ext/ExternalConnectionModule.bsl" }

	$ownerNoExt = $ownerRelativeUnix
	if ($ownerNoExt.EndsWith(".xml", [System.StringComparison]::OrdinalIgnoreCase)) {
		$ownerNoExt = $ownerNoExt.Substring(0, $ownerNoExt.Length - 4)
	}

	switch ($kind) {
		"ManagerModule" { return ($ownerNoExt + "/Ext/ManagerModule.bsl") }
		"ObjectModule" { return ($ownerNoExt + "/Ext/ObjectModule.bsl") }
		"FormModule" { return ($ownerNoExt + "/Ext/Form/Module.bsl") }
		"CommandModule" { return ($ownerNoExt + "/Ext/CommandModule.bsl") }
		"RecordSetModule" { return ($ownerNoExt + "/Ext/RecordSetModule.bsl") }
		"ValueManagerModule" { return ($ownerNoExt + "/Ext/ValueManagerModule.bsl") }
		"Module" { return ($ownerNoExt + "/Ext/Module.bsl") }
		default { return $null }
	}
}

function Get-OwnerXmlFromModuleRelative([string]$moduleRelativeUnix) {
	if ($moduleRelativeUnix -eq "Ext/ManagedApplicationModule.bsl") { return "Configuration.xml" }
	if ($moduleRelativeUnix -eq "Ext/SessionModule.bsl") { return "Configuration.xml" }
	if ($moduleRelativeUnix -eq "Ext/ExternalConnectionModule.bsl") { return "Configuration.xml" }

	if ($moduleRelativeUnix -match '^(.*)/Ext/Form/Module\.bsl$') {
		return ($Matches[1] + ".xml")
	}
	if ($moduleRelativeUnix -match '^(.*)/Ext/(ManagerModule|ObjectModule|CommandModule|RecordSetModule|ValueManagerModule|Module)\.bsl$') {
		return ($Matches[1] + ".xml")
	}
	return $null
}

function Get-KindFromModuleRelative([string]$moduleRelativeUnix) {
	if ($moduleRelativeUnix -eq "Ext/ManagedApplicationModule.bsl") { return "ManagedApplicationModule" }
	if ($moduleRelativeUnix -eq "Ext/SessionModule.bsl") { return "SessionModule" }
	if ($moduleRelativeUnix -eq "Ext/ExternalConnectionModule.bsl") { return "ExternalConnectionModule" }
	if ($moduleRelativeUnix -match '/Ext/Form/Module\.bsl$') { return "FormModule" }
	if ($moduleRelativeUnix -match '/Ext/ManagerModule\.bsl$') { return "ManagerModule" }
	if ($moduleRelativeUnix -match '/Ext/ObjectModule\.bsl$') { return "ObjectModule" }
	if ($moduleRelativeUnix -match '/Ext/CommandModule\.bsl$') { return "CommandModule" }
	if ($moduleRelativeUnix -match '/Ext/RecordSetModule\.bsl$') { return "RecordSetModule" }
	if ($moduleRelativeUnix -match '/Ext/ValueManagerModule\.bsl$') { return "ValueManagerModule" }
	if ($moduleRelativeUnix -match '/Ext/Module\.bsl$') { return "Module" }
	return $null
}

function Find-OwnerXmlCandidates([string]$rootFull, [string]$kind, [string]$ownerName) {
	$found = New-Object System.Collections.Generic.List[string]
	$name = $ownerName.Trim() -replace '\\', '/'
	if ($name.EndsWith(".xml", [System.StringComparison]::OrdinalIgnoreCase)) {
		$name = $name.Substring(0, $name.Length - 4)
	}

	if ($kind -in @("ManagedApplicationModule", "SessionModule", "ExternalConnectionModule")) {
		$cfg = Join-Path $rootFull "Configuration.xml"
		if (Test-Path -LiteralPath $cfg) { [void]$found.Add((Get-FullPathSafe $cfg)) }
		return $found
	}

	if ($name.Contains("/")) {
		$direct = Join-Path $rootFull (($name -replace '/', '\') + ".xml")
		if (Test-Path -LiteralPath $direct) { [void]$found.Add((Get-FullPathSafe $direct)) }
		return $found
	}

	$leaf = $name + ".xml"
	$all = Get-ChildItem -LiteralPath $rootFull -Recurse -File -Filter $leaf -ErrorAction SilentlyContinue
	foreach ($item in $all) {
		if ($item.Name -eq "ConfigDumpInfo.xml") { continue }
		$rel = Get-RelativeUnix $rootFull $item.FullName
		$folderKind = Get-OwnerFolderKind $rel
		if (-not (Test-KindAllowed $kind $folderKind)) { continue }
		[void]$found.Add($item.FullName)
	}
	return $found
}

$rootFull = Get-FullPathSafe $DumpRoot
if (-not (Test-Path -LiteralPath $rootFull -PathType Container)) {
	Fail "DumpRoot is not an existing directory."
}

$configXml = Join-Path $rootFull "Configuration.xml"
$hasXmlDump = Test-Path -LiteralPath $configXml
if (-not $hasXmlDump) {
	$anyXml = Get-ChildItem -LiteralPath $rootFull -Recurse -File -Filter "*.xml" -ErrorAction SilentlyContinue | Select-Object -First 1
	if ($null -eq $anyXml) {
		Fail "XML dump is missing. EDT is not supported."
	}
}

$resolvedKind = $null
$ownerXmlFull = $null
$moduleFull = $null

if (-not [string]::IsNullOrWhiteSpace($ModulePath)) {
	$moduleCandidate = $ModulePath
	if (-not [System.IO.Path]::IsPathRooted($moduleCandidate)) {
		$moduleCandidate = Join-Path $rootFull $ModulePath
	}
	$moduleFull = Get-FullPathSafe $moduleCandidate
	if (-not (Test-IsUnderRoot $rootFull $moduleFull)) {
		Fail "ModulePath is outside DumpRoot."
	}
	$relModule = Get-RelativeUnix $rootFull $moduleFull
	$resolvedKind = Get-KindFromModuleRelative $relModule
	if (-not $resolvedKind) {
		Fail "ModulePath is not a canonical XML-dump module path."
	}
	if ($ModuleKind) {
		$asked = Resolve-ModuleKind $ModuleKind
		if (-not $asked) { Fail "Unknown module kind." }
		if ($asked -ne $resolvedKind) { Fail "ModuleKind does not match ModulePath." }
	}
	$ownerRel = Get-OwnerXmlFromModuleRelative $relModule
	if (-not $ownerRel) { Fail "Cannot resolve owner XML from ModulePath." }
	$ownerXmlFull = Get-FullPathSafe (Join-Path $rootFull ($ownerRel -replace '/', '\'))
}
else {
	$resolvedKind = Resolve-ModuleKind $ModuleKind
	if (-not $resolvedKind) { Fail "Unknown module kind." }
	if ($resolvedKind -notin @("ManagedApplicationModule", "SessionModule", "ExternalConnectionModule")) {
		if ([string]::IsNullOrWhiteSpace($OwnerName)) { Fail "OwnerName is required." }
	}
	$candidates = Get-CandidateList (Find-OwnerXmlCandidates $rootFull $resolvedKind $OwnerName)
	if ($candidates.Count -eq 0) {
		Fail "Owner XML is missing. New object directory is not created."
	}
	if ($candidates.Count -gt 1) {
		Fail ("Several owner candidates: " + (($candidates | ForEach-Object { Get-RelativeUnix $rootFull $_ }) -join "; "))
	}
	$ownerXmlFull = [string]$candidates[0]
	$ownerRel = Get-RelativeUnix $rootFull $ownerXmlFull
	$folderKind = Get-OwnerFolderKind $ownerRel
	if (-not (Test-KindAllowed $resolvedKind $folderKind)) {
		Fail "Owner does not have this module kind."
	}
	$canonRel = Get-CanonicalRelative $resolvedKind $ownerRel
	if (-not $canonRel) { Fail "Unknown module kind." }
	$moduleFull = Get-FullPathSafe (Join-Path $rootFull ($canonRel -replace '/', '\'))
}

if (-not (Test-Path -LiteralPath $ownerXmlFull -PathType Leaf)) {
	Fail "Owner XML is missing. New object directory is not created."
}

$ownerRelCheck = Get-RelativeUnix $rootFull $ownerXmlFull
$folderKindCheck = Get-OwnerFolderKind $ownerRelCheck
if (-not (Test-KindAllowed $resolvedKind $folderKindCheck)) {
	Fail "Owner does not have this module kind."
}

$expectedRel = Get-CanonicalRelative $resolvedKind $ownerRelCheck
$expectedFull = Get-FullPathSafe (Join-Path $rootFull ($expectedRel -replace '/', '\'))
if (-not $expectedFull.Equals($moduleFull, [System.StringComparison]::OrdinalIgnoreCase)) {
	Fail "Module path is not the canonical path for this owner and kind."
}

if (-not (Test-IsUnderRoot $rootFull $moduleFull)) {
	Fail "Canonical module path is outside DumpRoot."
}

if (Test-Path -LiteralPath $moduleFull -PathType Leaf) {
	Write-Result "exists" $moduleFull "existing module is not overwritten"
	exit 0
}

$parent = [System.IO.Path]::GetDirectoryName($moduleFull)
if (-not (Test-IsUnderRoot $rootFull $parent)) {
	Fail "Refusing to create a directory outside DumpRoot."
}

$ownerDir = [System.IO.Path]::GetDirectoryName($ownerXmlFull)
$ownerLeaf = [System.IO.Path]::GetFileNameWithoutExtension($ownerXmlFull)
$allowedOwnerDir = $ownerDir
if ($folderKindCheck -ne "Configuration") {
	$allowedOwnerDir = Join-Path $ownerDir $ownerLeaf
}

if ($folderKindCheck -eq "Configuration") {
	$extDir = Join-Path $rootFull "Ext"
	if (-not (Test-IsUnderRoot $rootFull $parent)) { Fail "Refusing to create a new object directory." }
}
else {
	if (-not (Test-IsUnderRoot $allowedOwnerDir $parent) -and -not $parent.Equals($allowedOwnerDir, [System.StringComparison]::OrdinalIgnoreCase)) {
		Fail "Refusing to create a new object directory."
	}
}

if (-not (Test-Path -LiteralPath $parent -PathType Container)) {
	[void][System.IO.Directory]::CreateDirectory($parent)
}

[System.IO.File]::WriteAllBytes($moduleFull, [byte[]]@())
Write-Result "created" $moduleFull "empty file without encoding mark"
exit 0
