param(
    [Parameter(Mandatory = $true)]
    [string]$SkillRoot,

    [Parameter(Mandatory = $true)]
    [string]$Subreddit,

    [Parameter(Mandatory = $true)]
    [ValidateSet("candidate", "liked", "disliked")]
    [string]$State,

    [string]$Notes = "",

    [string]$Source = ""
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Ensure-Directory {
    param([string]$Path)

    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path | Out-Null
    }
}

function Read-JsonFile {
    param([string]$Path)

    if (-not (Test-Path -LiteralPath $Path)) {
        return $null
    }

    $raw = Get-Content -Raw -LiteralPath $Path
    if ([string]::IsNullOrWhiteSpace($raw)) {
        return $null
    }

    return $raw | ConvertFrom-Json
}

function Write-JsonFile {
    param(
        [string]$Path,
        [object]$Value
    )

    $Value | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $Path
}

$normalized = $Subreddit.Trim().ToLowerInvariant()
$normalized = $normalized -replace '^/r/', ''
$normalized = $normalized -replace '^r/', ''
$normalized = $normalized -replace '[^a-z0-9_]', ''

if ([string]::IsNullOrWhiteSpace($normalized)) {
    throw "Subreddit name is empty after normalization."
}

$subredditsRoot = Join-Path $SkillRoot "assets\\subreddits"
$indexPath = Join-Path $subredditsRoot "index.json"

Ensure-Directory -Path $subredditsRoot
foreach ($folder in @("candidate", "liked", "disliked")) {
    Ensure-Directory -Path (Join-Path $subredditsRoot $folder)
}

$index = Read-JsonFile -Path $indexPath
if ($null -eq $index) {
    $index = [ordered]@{
        updatedAt = $null
        entries = @{}
    }
}

$existingEntry = $null
if ($index.entries.PSObject.Properties.Name -contains $normalized) {
    $existingEntry = $index.entries.$normalized
}

$timestamp = (Get-Date).ToString("o")
$entry = [ordered]@{
    subreddit = $normalized
    state = $State
    notes = if ($Notes) { $Notes } elseif ($existingEntry) { $existingEntry.notes } else { "" }
    source = if ($Source) { $Source } elseif ($existingEntry) { $existingEntry.source } else { "" }
    updatedAt = $timestamp
}

foreach ($folder in @("candidate", "liked", "disliked")) {
    $filePath = Join-Path (Join-Path $subredditsRoot $folder) ($normalized + ".json")
    if ($folder -eq $State) {
        Write-JsonFile -Path $filePath -Value $entry
    } elseif (Test-Path -LiteralPath $filePath) {
        Remove-Item -LiteralPath $filePath
    }
}

$index.updatedAt = $timestamp
$index.entries | Add-Member -NotePropertyName $normalized -NotePropertyValue $entry -Force
Write-JsonFile -Path $indexPath -Value $index

Write-Output "Updated $normalized -> $State"
