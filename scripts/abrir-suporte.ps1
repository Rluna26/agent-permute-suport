[CmdletBinding()]
param(
    [string]$Agent,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Rest
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $root

function Read-Secret([string]$path) {
    if (-not (Test-Path -LiteralPath $path)) { return $null }
    $raw = Get-Content -LiteralPath $path -Raw -Encoding UTF8
    if ($null -eq $raw) { return '' }
    return $raw.Trim()
}

$opencode = Get-Command opencode -ErrorAction SilentlyContinue
if (-not $opencode) {
    Write-Host "[ERRO] opencode (CLI) nao encontrado no PATH." -ForegroundColor Red
    Write-Host "Se voce usa o OpenCode Desktop, abra a pasta do projeto pelo proprio app."
    Read-Host "Pressione Enter para sair"
    exit 1
}

$secrets = Join-Path $root '.opencode\secrets'
$urlFile = Join-Path $secrets 'jira-url'
$userFile = Join-Path $secrets 'jira-username'
$tokenFile = Join-Path $secrets 'jira-token'

if (-not (Read-Secret $urlFile) -or -not (Read-Secret $userFile) -or -not (Read-Secret $tokenFile)) {
    Write-Host ""
    Write-Host "Primeira execucao: configure o acesso ao Jira." -ForegroundColor Cyan
    Write-Host "Serao pedidos a URL, o e-mail e o API Token da sua conta."
    Write-Host ""
    try {
        & (Join-Path $PSScriptRoot 'config-jira.ps1')
    }
    catch {
        Write-Host ("[ERRO] " + $_.Exception.Message) -ForegroundColor Red
        Read-Host "Pressione Enter para sair"
        exit 1
    }
    if (-not (Read-Secret $tokenFile)) {
        Write-Host "[ERRO] Configuracao do Jira nao concluida." -ForegroundColor Red
        Read-Host "Pressione Enter para sair"
        exit 1
    }
}

if (-not (Get-Command uvx -ErrorAction SilentlyContinue)) {
    Write-Host "[AVISO] uvx nao encontrado no PATH. O MCP do Jira pode nao iniciar." -ForegroundColor Yellow
    Write-Host "Instale o uv/uvx: https://docs.astral.sh/uv/"
    Write-Host ""
}

$launchArgs = @()
if ($Agent) { $launchArgs += @('--agent', $Agent) }
if ($Rest) { $launchArgs += $Rest }

Push-Location -LiteralPath $root
try {
    & $opencode.Source @launchArgs
    $code = $LASTEXITCODE
}
finally {
    Pop-Location
}
exit $code
