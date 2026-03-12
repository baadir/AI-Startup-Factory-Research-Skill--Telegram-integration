param(
    [string]$BotToken = $env:TELEGRAM_BOT_TOKEN,
    [string]$ChatId = $env:TELEGRAM_CHAT_ID,
    [string]$Text,
    [string]$TextFile,
    [string]$Title = "Pain to MVP report",
    [int]$ChunkSize = 3500,
    [string]$ServiceHost = "127.0.0.1",
    [int]$ServicePort = 8765,
    [int]$ServiceStartTimeoutSeconds = 10
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Import-DotEnvIfPresent {
    param(
        [string]$Path
    )

    if (-not (Test-Path -LiteralPath $Path)) {
        return
    }

    $lines = Get-Content -LiteralPath $Path -Encoding UTF8
    foreach ($line in $lines) {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        if ($line.TrimStart().StartsWith("#")) { continue }

        $parts = $line -split "=", 2
        if ($parts.Count -ne 2) { continue }

        $key = $parts[0].Trim()
        $value = $parts[1].Trim().Trim('"').Trim("'")
        if ([string]::IsNullOrWhiteSpace($key)) { continue }
        [Environment]::SetEnvironmentVariable($key, $value, "Process")
    }
}

$scriptRoot = Split-Path -Parent $PSCommandPath
$dotEnvPath = Join-Path $scriptRoot "..\\.env"
Import-DotEnvIfPresent -Path $dotEnvPath

if ([string]::IsNullOrWhiteSpace($BotToken)) {
    $BotToken = $env:TELEGRAM_BOT_TOKEN
}

if ([string]::IsNullOrWhiteSpace($ChatId)) {
    $ChatId = $env:TELEGRAM_CHAT_ID
}

if ([string]::IsNullOrWhiteSpace($ChatId)) {
    $ChatId = $env:TELEGRAM_USER_ID
}

$bodyText = $Text
if (-not [string]::IsNullOrWhiteSpace($TextFile)) {
    if (-not (Test-Path -LiteralPath $TextFile)) {
        throw "Text file not found: $TextFile"
    }

    $bodyText = Get-Content -Raw -LiteralPath $TextFile
}

if ([string]::IsNullOrWhiteSpace($bodyText)) {
    throw "Nothing to send. Pass -Text or -TextFile."
}

function Send-TelegramMessage {
    param(
        [string]$MessageTitle,
        [string]$MessageText
    )

    $uri = "http://$ServiceHost`:$ServicePort/send"
    $payload = @{
        title = $MessageTitle
        text = $MessageText
    }

    if (-not [string]::IsNullOrWhiteSpace($BotToken)) {
        $payload.bot_token = $BotToken
    }

    if (-not [string]::IsNullOrWhiteSpace($ChatId)) {
        $payload.chat_id = $ChatId
    }

    $json = $payload | ConvertTo-Json -Compress
    $utf8Body = [System.Text.Encoding]::UTF8.GetBytes($json)
    $result = Invoke-RestMethod -Method Post -Uri $uri -ContentType "application/json; charset=utf-8" -Body $utf8Body
    if (-not $result.ok) {
        throw "Telegram send service returned failure."
    }
}

function Test-TelegramService {
    try {
        $healthUri = "http://$ServiceHost`:$ServicePort/health"
        $null = Invoke-RestMethod -Method Get -Uri $healthUri -TimeoutSec 2
        return $true
    } catch {
        return $false
    }
}

function Ensure-TelegramService {
    if (Test-TelegramService) {
        return
    }

    $serviceScript = Join-Path $scriptRoot "telegram-send-service.ps1"
    if (-not (Test-Path -LiteralPath $serviceScript)) {
        throw "Telegram service script not found: $serviceScript"
    }

    $skillRoot = (Resolve-Path (Join-Path $scriptRoot "..")).Path
    $args = @(
        "-NoProfile"
        "-ExecutionPolicy", "Bypass"
        "-File", "`"$serviceScript`""
        "-Port", "$ServicePort"
        "-SkillRoot", "`"$skillRoot`""
    )

    Start-Process -FilePath "powershell" -ArgumentList $args -WindowStyle Hidden | Out-Null

    $deadline = (Get-Date).AddSeconds($ServiceStartTimeoutSeconds)
    while ((Get-Date) -lt $deadline) {
        Start-Sleep -Milliseconds 500
        if (Test-TelegramService) {
            return
        }
    }

    throw "Telegram send service could not be started on $ServiceHost`:$ServicePort."
}

function Split-TextForTelegram {
    param(
        [string]$Content,
        [int]$MaxLength
    )

    $normalized = $Content -replace "`r`n", "`n"
    $lines = $normalized -split "`n"
    $chunks = New-Object System.Collections.Generic.List[string]
    $current = ""

    foreach ($line in $lines) {
        $candidate = if ([string]::IsNullOrWhiteSpace($current)) { $line } else { $current + "`n" + $line }
        if ($candidate.Length -le $MaxLength) {
            $current = $candidate
            continue
        }

        if (-not [string]::IsNullOrWhiteSpace($current)) {
            $chunks.Add($current.Trim())
            $current = ""
        }

        if ($line.Length -le $MaxLength) {
            $current = $line
            continue
        }

        for ($offset = 0; $offset -lt $line.Length; $offset += $MaxLength) {
            $length = [Math]::Min($MaxLength, $line.Length - $offset)
            $chunks.Add($line.Substring($offset, $length).Trim())
        }
    }

    if (-not [string]::IsNullOrWhiteSpace($current)) {
        $chunks.Add($current.Trim())
    }

    return $chunks
}

function Get-TelegramIdeaCards {
    param(
        [string]$Content
    )

    $normalized = $Content -replace "`r`n", "`n"
    $sectionPattern = '(?s)##\s*0\.\s*Telegram karar kartlari\s*(.*?)(?=\n##\s+\d+\.|\z)'
    $sectionMatch = [regex]::Match($normalized, $sectionPattern)
    if (-not $sectionMatch.Success) {
        return @()
    }

    $sectionBody = $sectionMatch.Groups[1].Value.Trim()
    if ([string]::IsNullOrWhiteSpace($sectionBody)) {
        return @()
    }

    $cardMatches = [regex]::Matches($sectionBody, '(?sm)^###\s+(.+?)\n(.*?)(?=^###\s+|\z)')
    $cards = New-Object System.Collections.Generic.List[string]

    foreach ($match in $cardMatches) {
        $heading = $match.Groups[1].Value.Trim()
        $body = $match.Groups[2].Value.Trim()
        if ([string]::IsNullOrWhiteSpace($body)) {
            continue
        }

        $cards.Add("[$Title - $heading]`n`n$body")
    }

    return @($cards)
}

$content = $bodyText.Trim()
Ensure-TelegramService
$ideaCards = @(Get-TelegramIdeaCards -Content $content)

if ($ideaCards.Count -gt 0) {
    for ($cardIndex = 0; $cardIndex -lt $ideaCards.Count; $cardIndex++) {
        $cardChunks = @(Split-TextForTelegram -Content $ideaCards[$cardIndex] -MaxLength $ChunkSize)
        foreach ($cardChunk in $cardChunks) {
            Send-TelegramMessage -MessageTitle "" -MessageText $cardChunk
            Start-Sleep -Milliseconds 350
        }
    }

    Write-Output "Sent Telegram idea cards in $($ideaCards.Count) message group(s)."
    return
}

$chunks = @(Split-TextForTelegram -Content $content -MaxLength ($ChunkSize - 64))
$total = $chunks.Count

for ($index = 0; $index -lt $total; $index++) {
    $header = if ($total -gt 1) {
        "$Title ($($index + 1)/$total)"
    } else {
        $Title
    }

    Send-TelegramMessage -MessageTitle $header -MessageText $chunks[$index]
    Start-Sleep -Milliseconds 350
}

Write-Output "Sent Telegram report in $total message(s)."
