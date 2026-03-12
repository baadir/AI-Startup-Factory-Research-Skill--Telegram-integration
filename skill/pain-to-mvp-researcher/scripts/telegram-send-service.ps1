param(
    [int]$Port = 8765,
    [string]$SkillRoot = ""
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($SkillRoot)) {
    $scriptRoot = Split-Path -Parent $PSCommandPath
    $SkillRoot = (Resolve-Path (Join-Path $scriptRoot "..")).Path
}

$dotEnvPath = Join-Path $SkillRoot ".env"

function Import-DotEnvIfPresent {
    param([string]$Path)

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

function Read-RequestBody {
    param([System.Net.HttpListenerRequest]$Request)
    $reader = New-Object System.IO.StreamReader($Request.InputStream, $Request.ContentEncoding)
    try {
        return $reader.ReadToEnd()
    } finally {
        $reader.Dispose()
    }
}

function Write-JsonResponse {
    param(
        [System.Net.HttpListenerResponse]$Response,
        [int]$StatusCode,
        [hashtable]$Payload
    )

    $Response.StatusCode = $StatusCode
    $Response.ContentType = "application/json; charset=utf-8"
    $json = $Payload | ConvertTo-Json -Depth 6 -Compress
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($json)
    $Response.OutputStream.Write($bytes, 0, $bytes.Length)
    $Response.Close()
}

function Send-TelegramMessage {
    param(
        [string]$Token,
        [string]$ChatId,
        [string]$Message
    )

    $uri = "https://api.telegram.org/bot$Token/sendMessage"
    $payload = @{
        chat_id = $ChatId
        text = $Message
        disable_web_page_preview = $true
    } | ConvertTo-Json -Compress

    $utf8Body = [System.Text.Encoding]::UTF8.GetBytes($payload)
    Invoke-RestMethod -Method Post -Uri $uri -ContentType "application/json; charset=utf-8" -Body $utf8Body | Out-Null
}

$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add("http://127.0.0.1:$Port/")
$listener.Start()

Write-Output "telegram-send-service started on http://127.0.0.1:$Port/"

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        $path = $request.Url.AbsolutePath.ToLowerInvariant()

        if ($request.HttpMethod -eq "GET" -and $path -eq "/health") {
            Write-JsonResponse -Response $response -StatusCode 200 -Payload @{
                ok = $true
                service = "telegram-send-service"
                port = $Port
            }
            continue
        }

        if ($request.HttpMethod -eq "POST" -and $path -eq "/send") {
            try {
                Import-DotEnvIfPresent -Path $dotEnvPath
                $raw = Read-RequestBody -Request $request
                if ([string]::IsNullOrWhiteSpace($raw)) {
                    throw "Request body is required."
                }

                $data = $raw | ConvertFrom-Json
                $text = [string]$data.text
                $title = [string]$data.title
                $chatId = [string]$data.chat_id
                $botToken = [string]$data.bot_token

                if ([string]::IsNullOrWhiteSpace($text)) {
                    throw "Field 'text' is required."
                }

                if ([string]::IsNullOrWhiteSpace($botToken)) {
                    $botToken = $env:TELEGRAM_BOT_TOKEN
                }

                if ([string]::IsNullOrWhiteSpace($chatId)) {
                    $chatId = $env:TELEGRAM_CHAT_ID
                }

                if ([string]::IsNullOrWhiteSpace($chatId)) {
                    $chatId = $env:TELEGRAM_USER_ID
                }

                if ([string]::IsNullOrWhiteSpace($botToken)) {
                    throw "TELEGRAM_BOT_TOKEN is missing."
                }

                if ([string]::IsNullOrWhiteSpace($chatId)) {
                    throw "TELEGRAM_CHAT_ID or TELEGRAM_USER_ID is missing."
                }

                $message = if ([string]::IsNullOrWhiteSpace($title)) { $text } else { "[$title]`n`n$text" }
                Send-TelegramMessage -Token $botToken -ChatId $chatId -Message $message

                Write-JsonResponse -Response $response -StatusCode 200 -Payload @{
                    ok = $true
                    sent = $true
                    titleUsed = (-not [string]::IsNullOrWhiteSpace($title))
                }
            } catch {
                Write-JsonResponse -Response $response -StatusCode 400 -Payload @{
                    ok = $false
                    error = $_.Exception.Message
                }
            }
            continue
        }

        Write-JsonResponse -Response $response -StatusCode 404 -Payload @{
            ok = $false
            error = "Not found"
        }
    }
} finally {
    if ($listener.IsListening) {
        $listener.Stop()
    }
    $listener.Close()
}
