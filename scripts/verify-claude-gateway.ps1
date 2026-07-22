$ErrorActionPreference = "Stop"

$envPath = Join-Path (Split-Path -Parent $PSScriptRoot) ".env"
if (-not (Test-Path -LiteralPath $envPath)) {
    throw "Missing .env. Copy .env.example to .env first."
}

Get-Content -LiteralPath $envPath | ForEach-Object {
    $line = $_.Trim()
    if ($line.Length -eq 0 -or $line.StartsWith("#")) {
        return
    }
    $pair = $line -split "=", 2
    if ($pair.Count -eq 2) {
        Set-Item -Path "Env:$($pair[0].Trim())" -Value $pair[1].Trim()
    }
}

if ([string]::IsNullOrWhiteSpace($env:ANTHROPIC_BASE_URL)) {
    throw "ANTHROPIC_BASE_URL is empty."
}
if ([string]::IsNullOrWhiteSpace($env:ANTHROPIC_AUTH_TOKEN)) {
    throw "ANTHROPIC_AUTH_TOKEN is empty."
}

Write-Host "ANTHROPIC_BASE_URL is set."
Write-Host "ANTHROPIC_AUTH_TOKEN is set."
Write-Host "Run Claude Code from this same terminal session."
