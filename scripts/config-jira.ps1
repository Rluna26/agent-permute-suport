[CmdletBinding()]
param(
    [string]$Url,
    [string]$Username,
    [string]$ApiToken,
    [string]$SecretsDir,
    [switch]$Show,
    [switch]$NoValidate
)

$ErrorActionPreference = "Stop"
try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}

$root = Split-Path -Parent $PSScriptRoot
if (-not $SecretsDir) { $SecretsDir = Join-Path $root '.opencode\secrets' }
$secretsDirResolved = $SecretsDir

$urlFile = Join-Path $secretsDirResolved 'jira-url'
$userFile = Join-Path $secretsDirResolved 'jira-username'
$tokenFile = Join-Path $secretsDirResolved 'jira-token'

function Get-DefaultJiraUrl {
    $cfgPath = Join-Path $root 'config\jira.json'
    if (Test-Path -LiteralPath $cfgPath) {
        try {
            $cfg = Get-Content -LiteralPath $cfgPath -Raw -Encoding UTF8 | ConvertFrom-Json
            if ($cfg.connection -and $cfg.connection.url) { return $cfg.connection.url }
        }
        catch { }
    }
    return "https://rodrigo-luna.atlassian.net"
}

function Read-Secret([string]$path) {
    if (-not (Test-Path -LiteralPath $path)) { return $null }
    $raw = Get-Content -LiteralPath $path -Raw -Encoding UTF8
    if ($null -eq $raw) { return '' }
    return $raw.Trim()
}

function Write-Secret([string]$path, [string]$value) {
    $dir = Split-Path -Parent $path
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    [System.IO.File]::WriteAllText($path, $value, (New-Object System.Text.UTF8Encoding($false)))
}

function ConvertTo-PlainText([securestring]$secure) {
    if ($null -eq $secure) { return $null }
    $bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
    try { return [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr) }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }
}

function Mask-Value([string]$value) {
    if ([string]::IsNullOrEmpty($value)) { return "<nao definido>" }
    return "******** (definido)"
}

if ($Show) {
    $sUrl = Read-Secret $urlFile
    $sUser = Read-Secret $userFile
    $sToken = Read-Secret $tokenFile
    Write-Host "Configuracao do Jira (deste projeto)" -ForegroundColor Cyan
    Write-Host ("  Arquivos:  {0}" -f $secretsDirResolved)
    Write-Host ("  URL:       {0}" -f $(if ($sUrl) { $sUrl } else { "<nao definido>" }))
    Write-Host ("  Usuario:   {0}" -f $(if ($sUser) { $sUser } else { "<nao definido>" }))
    Write-Host ("  API token: {0}" -f (Mask-Value $sToken))
    if (-not ($sUrl -and $sUser -and $sToken)) {
        Write-Host ""
        Write-Host "Nao configurado. Rode: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\config-jira.ps1" -ForegroundColor Yellow
    }
    return
}

if (-not $Url) {
    $defaultUrl = Get-DefaultJiraUrl
    $typed = Read-Host ("URL do Jira [{0}]" -f $defaultUrl)
    if ([string]::IsNullOrWhiteSpace($typed)) { $Url = $defaultUrl } else { $Url = $typed }
}
if (-not $Username) { $Username = Read-Host "E-mail do Jira (o mesmo da conta que vai abrir os cards)" }
if (-not $ApiToken) {
    Write-Host "Crie/obtenha seu API Token em: https://id.atlassian.com/manage-profile/security/api-tokens" -ForegroundColor Cyan
    $secure = Read-Host "API Token do Jira (nao sera exibido)" -AsSecureString
    $ApiToken = ConvertTo-PlainText $secure
}

$Url = $Url.Trim().TrimEnd('/')
$Username = $Username.Trim()

if (-not $Url) { throw "URL do Jira vazia." }
if ($Url -notmatch '^https?://') { throw "URL invalida: '$Url'. Deve comecar com http:// ou https://." }
if (-not $Username) { throw "Usuario do Jira vazio." }
if (-not $ApiToken) { throw "API Token vazio." }

if (-not $NoValidate) {
    Write-Host "Validando credenciais..."
    $b64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(("{0}:{1}" -f $Username, $ApiToken)))
    try {
        $me = Invoke-RestMethod -Uri ("{0}/rest/api/3/myself" -f $Url) -Method Get -TimeoutSec 30 -Headers @{ Authorization = "Basic $b64"; Accept = 'application/json' }
        Write-Host ("OK: autenticado como {0} <{1}>" -f $me.displayName, $me.emailAddress) -ForegroundColor Green
    }
    catch {
        throw ("Falha ao autenticar no Jira em {0}. Verifique URL, e-mail e token. Detalhe: {1}" -f $Url, $_.Exception.Message)
    }
}

Write-Secret $urlFile $Url
Write-Secret $userFile $Username
Write-Secret $tokenFile $ApiToken

Write-Host ("Credenciais gravadas em {0}" -f $secretsDirResolved) -ForegroundColor Green
Write-Host "Pasta ignorada pelo git (.opencode/secrets/). Nada de token vai para o repositorio."
Write-Host ""
Write-Host "Feche e reabra o opencode para o MCP recarregar." -ForegroundColor Cyan
Write-Host "Confira com: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\config-jira.ps1 -Show"
