[CmdletBinding()]
param(
    [string]$Repo = 'C:\Users\rluna\develop\permute.front'
)

$ErrorActionPreference = 'Stop'

$supportRoot = Split-Path -Parent $PSScriptRoot
$configOut = Join-Path $supportRoot 'config\front-map.json'
$docsDir = Join-Path $supportRoot 'docs'
$docsOut = Join-Path $docsDir 'front-map.md'

$app = Join-Path $Repo 'WebFront.Permute'
$controllersDir = Join-Path $app 'Controllers'
$viewsDir = Join-Path $app 'Views'
$sharedDir = Join-Path $viewsDir 'Shared'

if (-not (Test-Path -LiteralPath $controllersDir)) {
    throw "Nao encontrei os controllers em '$controllersDir'. Passe -Repo com o caminho do permute.front."
}

function Write-Utf8NoBom([string]$path, [string]$content) {
    $dir = Split-Path -Parent $path
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    [System.IO.File]::WriteAllText($path, $content, (New-Object System.Text.UTF8Encoding($false)))
}

function Strip-Html([string]$s) {
    if ($null -eq $s) { return '' }
    $t = [regex]::Replace($s, '(?s)<[^>]+>', ' ')
    $t = [System.Net.WebUtility]::HtmlDecode($t)
    $t = [regex]::Replace($t, '\s+', ' ').Trim()
    return $t
}

function Get-RouteRegex([string]$template) {
    $clean = $template.TrimEnd('/')
    $parts = [regex]::Split($clean, '\{[^}]+\}')
    $pattern = ($parts | ForEach-Object { [regex]::Escape($_) }) -join '[^/]+'
    return '^' + $pattern + '/?$'
}

# ---------- controllers ----------
$controllers = [ordered]@{}
$routeTable = New-Object System.Collections.Generic.List[object]

Get-ChildItem $controllersDir -File -Filter '*Controller.cs' | ForEach-Object {
    $file = $_
    $name = $file.Name -replace 'Controller\.cs$',''
    $raw = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
    $lines = $raw -split "`r?`n"

    $classRoute = $null
    $classIdx = $raw.IndexOf('public class')
    if ($classIdx -gt 0) {
        $before = $raw.Substring(0, $classIdx)
        $cr = [regex]::Matches($before, '\[Route\(\s*(?:template\s*:\s*)?"([^"]+)"')
        if ($cr.Count -gt 0) { $classRoute = $cr[$cr.Count-1].Groups[1].Value }
    }
    $baseRoute = if ($classRoute) { $classRoute -replace '\[controller\]', $name } else { $name }
    $baseRoute = $baseRoute.Trim('/')

    $pendingAttrs = New-Object System.Collections.Generic.List[string]
    $actions = New-Object System.Collections.Generic.List[object]
    $methodRe = [regex]'^\s*public\s+(?:async\s+)?(?<ret>[\w<>,\[\]\.\s]+?)\s+(?<name>[A-Za-z_]\w*)\s*\('

    $processMethod = {
        param($attrText, $methodLine)
        $m = $methodRe.Match($methodLine)
        if (-not $m.Success) { return }
        $ret = $m.Groups['ret'].Value.Trim()
        $mname = $m.Groups['name'].Value
        if ($ret -notmatch 'Result' -or $mname -eq $name) { return }
        if ($attrText -match 'NonAction') { return }
        $verbs = @()
        foreach ($v in @('HttpGet','HttpPost','HttpPut','HttpDelete','HttpPatch')) {
            if ($attrText -match $v) { $verbs += $v.Replace('Http','').ToUpper() }
        }
        if ($verbs.Count -eq 0) { $verbs = @('GET') }
        $actions.Add([pscustomobject]@{ name = $mname; verbs = $verbs; attrs = $attrText }) | Out-Null
    }

    foreach ($line in $lines) {
        $trim = $line.Trim()
        if ($trim -eq '') { $pendingAttrs.Clear(); continue }
        if ($trim.StartsWith('[')) {
            if ($trim -match '\bpublic\b') {
                $idx = $trim.IndexOf('public')
                $pendingAttrs.Add($trim.Substring(0, $idx)) | Out-Null
                & $processMethod ($pendingAttrs -join ' ') $trim.Substring($idx)
                $pendingAttrs.Clear()
                continue
            }
            $pendingAttrs.Add($trim) | Out-Null
            continue
        }
        if ($trim -match '^public\b') {
            & $processMethod ($pendingAttrs -join ' ') $line
            $pendingAttrs.Clear()
            continue
        }
        if ($trim.StartsWith('}')) { $pendingAttrs.Clear() }
    }

    $ctrlViews = @()
    $vdir = Join-Path $viewsDir $name
    if (Test-Path -LiteralPath $vdir) {
        $ctrlViews = Get-ChildItem $vdir -Recurse -File -Filter '*.cshtml' | ForEach-Object {
            $_.FullName.Substring($vdir.Length + 1) -replace '\\','/' -replace '\.cshtml$',''
        }
    }

    $actionObjs = @()
    foreach ($a in $actions) {
        $rm = [regex]::Match($a.attrs, 'Route\(\s*(?:template\s*:\s*)?"([^"]+)"')
        $actionRoute = if ($rm.Success) { $rm.Groups[1].Value } else { $null }
        if ($actionRoute) {
            $tmpl = ($actionRoute -replace '\[action\]', $a.name) -replace '\[controller\]', $baseRoute
            if ($tmpl.StartsWith('~/') -or $tmpl.StartsWith('/')) {
                $full = '/' + $tmpl.TrimStart('~','/')
            } else {
                $full = '/' + $baseRoute + '/' + $tmpl.TrimStart('/')
            }
        } else {
            $full = '/' + $baseRoute + '/' + $a.name
        }
        $full = [regex]::Replace($full, '/+', '/')
        $viewMatch = $ctrlViews | Where-Object { $_ -ieq $a.name } | Select-Object -First 1
        $act = [pscustomobject]@{
            name = $a.name
            verbs = $a.verbs
            route = $full
            view = $(if ($viewMatch) { $a.name } else { $null })
        }
        $actionObjs += $act
        $routeTable.Add([pscustomobject]@{
            controller = $name
            action = $a.name
            template = $full
            regex = (Get-RouteRegex $full)
            wildcards = ([regex]::Matches($full, '\{[^}]+\}')).Count
            literalLen = ($full -replace '\{[^}]+\}', '').Length
            view = $act.view
            verbs = $a.verbs
        }) | Out-Null
    }

    $controllers[$name] = [pscustomobject]@{
        baseRoute = $baseRoute
        actions = $actionObjs
        views = $ctrlViews
    }
}

$controllerNames = @($controllers.Keys)

function Resolve-Url([string]$url) {
    if (-not $url) { return $null }
    $u = $url.Split('?')[0]
    if (-not $u.StartsWith('/')) { $u = '/' + $u }
    $u = $u.TrimEnd('/')
    if ($u -eq '') { $u = '/' }

    $matches = @($routeTable | Where-Object { [regex]::IsMatch($u, $_.regex, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase) })
    if ($matches.Count -gt 0) {
        $best = $matches |
            Sort-Object -Property @{ Expression = 'wildcards'; Ascending = $true }, @{ Expression = 'literalLen'; Descending = $true } |
            Select-Object -First 1
        return [pscustomobject]@{ controller = $best.controller; action = $best.action; params = @(); matchedRoute = $best.template }
    }

    $segs = @($u.Split('/') | Where-Object { $_ -ne '' })
    if ($segs.Count -eq 0) { return $null }
    for ($i = 0; $i -lt $segs.Count; $i++) {
        $cname = $controllerNames | Where-Object { $_ -ieq $segs[$i] } | Select-Object -First 1
        if ($cname) {
            $action = if ($segs.Count -gt $i + 1) { $segs[$i + 1] } else { 'Index' }
            $params = @()
            if ($segs.Count -gt $i + 2) { $params = $segs[($i + 2)..($segs.Count - 1)] }
            return [pscustomobject]@{ controller = $cname; action = $action; params = $params; matchedRoute = $null }
        }
    }
    return $null
}

# ---------- menus ----------
$profileDefs = @(
    @{ profile = 'Admin';          id = 1; partial = '_NavBar.cshtml';          slug = 'admin';          sourceFile = 'WebFront.Permute/Views/Shared/_NavBar.cshtml' },
    @{ profile = 'Master';         id = 2; partial = 'nav/_master.cshtml';      slug = 'master';         sourceFile = 'WebFront.Permute/Views/Shared/nav/_master.cshtml' },
    @{ profile = 'Franqueado';     id = 3; partial = 'nav/_franchese.cshtml';   slug = 'franqueado';     sourceFile = 'WebFront.Permute/Views/Shared/nav/_franchese.cshtml' },
    @{ profile = 'Executivo';      id = 4; partial = 'nav/_executive.cshtml';   slug = 'executivo';      sourceFile = 'WebFront.Permute/Views/Shared/nav/_executive.cshtml' },
    @{ profile = 'Administrativo'; id = 7; partial = 'nav/_administrator.cshtml'; slug = 'administrativo'; sourceFile = 'WebFront.Permute/Views/Shared/nav/_administrator.cshtml' },
    @{ profile = 'Marketing';      id = 8; partial = 'nav/_marketing.cshtml';   slug = 'marketing';      sourceFile = 'WebFront.Permute/Views/Shared/nav/_marketing.cshtml' },
    @{ profile = 'ADM Franqueado'; id = 9; partial = 'nav/_franchese.cshtml';   slug = 'adm-franqueado'; sourceFile = 'WebFront.Permute/Views/Shared/nav/_franchese.cshtml (compartilhado com Franqueado)' }
)

$profiles = [ordered]@{}
$menuByScreen = @{}
$tokenRe = [regex]'(?s)<a\b[^>]*>.*?</a>|<ul\b[^>]*>|</ul>'

foreach ($pd in $profileDefs) {
    $path = Join-Path $sharedDir $pd.partial
    if (-not (Test-Path -LiteralPath $path)) { continue }
    $raw = Get-Content -LiteralPath $path -Raw -Encoding UTF8
    $stack = New-Object System.Collections.Generic.List[string]
    $pending = $null
    $items = New-Object System.Collections.Generic.List[object]

    foreach ($m in $tokenRe.Matches($raw)) {
        $tok = $m.Value
        if ($tok -match '^<ul\b') {
            if ($pending) { $stack.Add($pending) | Out-Null } else { $stack.Add($null) | Out-Null }
            $pending = $null
            continue
        }
        if ($tok -match '^</ul>') {
            if ($stack.Count -gt 0) { $stack.RemoveAt($stack.Count - 1) }
            continue
        }
        $isCollapse = $tok -match 'data-bs-toggle\s*=\s*"collapse"'
        $inner = [regex]::Match($tok, '(?s)^<a\b[^>]*>(.*)</a>$').Groups[1].Value
        $label = Strip-Html $inner
        if ($isCollapse) {
            if ($label) { $pending = $label }
            continue
        }
        $hr = [regex]::Match($tok, '@Url\.Content\("(?<url>/[^"]+)"\)')
        if (-not $hr.Success) { continue }
        $url = $hr.Groups['url'].Value
        $disabled = $tok -match 'nav-link\s+disabled'
        $resolved = Resolve-Url $url
        $secPath = @($stack | Where-Object { $_ })
        $fullPath = (@($secPath) + $label) -join ' > '
        $entry = [pscustomobject]@{
            label = $label
            fullPath = $fullPath
            path = $secPath
            url = $url
            controller = $(if ($resolved) { $resolved.controller } else { $null })
            action = $(if ($resolved) { $resolved.action } else { $null })
            matchedRoute = $(if ($resolved) { $resolved.matchedRoute } else { $null })
            disabled = [bool]$disabled
        }
        $items.Add($entry) | Out-Null
        if ($resolved) {
            $key = ("{0}/{1}" -f $resolved.controller.ToLower(), $resolved.action.ToLower())
            if (-not $menuByScreen.ContainsKey($key)) { $menuByScreen[$key] = New-Object System.Collections.Generic.List[object] }
            $menuByScreen[$key].Add([pscustomobject]@{
                profile = $pd.profile
                label = $label
                path = $fullPath
                url = $url
            }) | Out-Null
        }
    }
    $profiles[$pd.profile] = [pscustomobject]@{
        hierarchieId = $pd.id
        partial = $pd.partial
        sourceFile = $pd.sourceFile
        docFile = "docs/front-map/$($pd.slug).md"
        menu = $items.ToArray()
    }
}

# ---------- screens ----------
$screens = New-Object System.Collections.Generic.List[object]
foreach ($cname in $controllers.Keys) {
    $c = $controllers[$cname]
    foreach ($a in $c.actions) {
        $key = ("{0}/{1}" -f $cname.ToLower(), $a.name.ToLower())
        $menus = if ($menuByScreen.ContainsKey($key)) { $menuByScreen[$key].ToArray() } else { @() }
        if ($a.view -or $menus.Count -gt 0) {
            $screens.Add([pscustomobject]@{
                controller = $cname
                action = $a.name
                view = $a.view
                route = $a.route
                verbs = $a.verbs
                menus = $menus
            }) | Out-Null
        }
    }
}

$counts = [pscustomobject]@{
    controllers = $controllers.Count
    actions = ($controllers.Values | ForEach-Object { $_.actions.Count } | Measure-Object -Sum).Sum
    views = ($controllers.Values | ForEach-Object { $_.views.Count } | Measure-Object -Sum).Sum
    menuItems = ($profiles.Values | ForEach-Object { $_.menu.Count } | Measure-Object -Sum).Sum
    uniqueMenuScreens = $menuByScreen.Count
    screens = $screens.Count
}

$map = [pscustomobject]@{
    generatedAt = (Get-Date).ToString('yyyy-MM-ddTHH:mm:ss')
    source = $Repo
    note = 'Mapa de telas/menus do permute.front. Use para rotear e perguntar o caminho/tela exata. Nao implica acesso ao codigo na maquina do suporte.'
    counts = $counts
    profiles = $profiles
    controllers = $controllers
    screens = $screens.ToArray()
}

Write-Utf8NoBom $configOut ($map | ConvertTo-Json -Depth 12)

# ---------- markdown ----------
function Esc([string]$s) { return ($s -replace '\|', '\|') }

$docsMapDir = Join-Path $docsDir 'front-map'
if (-not (Test-Path -LiteralPath $docsMapDir)) { New-Item -ItemType Directory -Force -Path $docsMapDir | Out-Null }

foreach ($pd in $profileDefs) {
    if (-not ($profiles.Keys -contains $pd.profile)) { continue }
    $p = $profiles[$pd.profile]
    $ps = New-Object System.Text.StringBuilder
    [void]$ps.AppendLine("# Menu - $($pd.profile) (hierarchieId $($pd.id))")
    [void]$ps.AppendLine()
    [void]$ps.AppendLine("Fonte: ``$($pd.sourceFile)``")
    [void]$ps.AppendLine()
    [void]$ps.AppendLine("Total de itens: **$($p.menu.Count)**")
    [void]$ps.AppendLine()
    [void]$ps.AppendLine('> Busque pelo nome do menu ou pela URL. Confirme o caminho completo com o usuário.')
    [void]$ps.AppendLine()
    [void]$ps.AppendLine('| Caminho completo | URL | Controller/Action | Estado |')
    [void]$ps.AppendLine('|---|---|---|---|')
    foreach ($mi in $p.menu) {
        $state = if ($mi.disabled) { 'desabilitado' } else { '' }
        $ca = if ($mi.controller) { "$($mi.controller)/$($mi.action)" } else { '' }
        [void]$ps.AppendLine("| $(Esc $mi.fullPath) | ``$($mi.url)`` | $ca | $state |")
    }
    [void]$ps.AppendLine()
    [void]$ps.AppendLine('## Telas deste perfil')
    [void]$ps.AppendLine()
    [void]$ps.AppendLine('| Controller | Action | Rota | Menu |')
    [void]$ps.AppendLine('|---|---|---|---|')
    foreach ($s in $screens) {
        $menusFor = @($s.menus | Where-Object { $_.profile -eq $pd.profile })
        if ($menusFor.Count -gt 0) {
            $menuTxt = ($menusFor | ForEach-Object { $_.path }) -join '<br>'
            [void]$ps.AppendLine("| $($s.controller) | $($s.action) | ``$($s.route)`` | $(Esc $menuTxt) |")
        }
    }
    [void]$ps.AppendLine()
    Write-Utf8NoBom (Join-Path $docsMapDir "$($pd.slug).md") ($ps.ToString())
}

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('# Mapa do Permute Front (WebERP)')
[void]$sb.AppendLine()
[void]$sb.AppendLine("Gerado em **$($map.generatedAt)** a partir de ``$Repo``.")
[void]$sb.AppendLine()
[void]$sb.AppendLine('Fonte machine-readable: `config/front-map.json`. Este documento é a visão legível para humanos.')
[void]$sb.AppendLine()
[void]$sb.AppendLine('## Como usar (agente de suporte)')
[void]$sb.AppendLine()
[void]$sb.AppendLine('1. Identifique o **perfil** de acesso do usuário.')
[void]$sb.AppendLine('2. Abra o arquivo do perfil em `docs/front-map/<perfil>.md` e busque pelo **menu** (nome ou URL).')
[void]$sb.AppendLine('3. Confirme o **caminho completo** e a tela (controller/action) com o usuário.')
[void]$sb.AppendLine('4. Se não achar, use este documento (visão geral) ou confirme perfil/menu com o usuário.')
[void]$sb.AppendLine()
[void]$sb.AppendLine('- Isto **não** é acesso ao código: é uma referência local; não tente ler repositórios.')
[void]$sb.AppendLine()
[void]$sb.AppendLine('## Resumo')
[void]$sb.AppendLine()
[void]$sb.AppendLine("| Métrica | Total |")
[void]$sb.AppendLine('|---|---|')
[void]$sb.AppendLine("| Controllers | $($counts.controllers) |")
[void]$sb.AppendLine("| Ações (endpoints) | $($counts.actions) |")
[void]$sb.AppendLine("| Views (.cshtml) | $($counts.views) |")
[void]$sb.AppendLine("| Itens de menu | $($counts.menuItems) |")
[void]$sb.AppendLine("| Telas únicas em menus | $($counts.uniqueMenuScreens) |")
[void]$sb.AppendLine()
[void]$sb.AppendLine('## Índice de perfis')
[void]$sb.AppendLine()
[void]$sb.AppendLine('| Perfil | `hierarchieId` | Menu (partial) | Consulta | Itens |')
[void]$sb.AppendLine('|---|---|---|---|---|')
foreach ($pname in $profiles.Keys) {
    $p = $profiles[$pname]
    [void]$sb.AppendLine("| $pname | $($p.hierarchieId) | ``$($p.partial)`` | ``$($p.docFile)`` | $($p.menu.Count) |")
}
[void]$sb.AppendLine()
[void]$sb.AppendLine('## Menus por perfil')
[void]$sb.AppendLine()
foreach ($pname in $profiles.Keys) {
    $p = $profiles[$pname]
    [void]$sb.AppendLine("### $pname (hierarchieId $($p.hierarchieId))")
    [void]$sb.AppendLine()
    [void]$sb.AppendLine("Fonte: ``$($p.sourceFile)``. Consulta rápida: ``$($p.docFile)``.")
    [void]$sb.AppendLine()
    [void]$sb.AppendLine('| Caminho completo | URL | Controller/Action | Estado |')
    [void]$sb.AppendLine('|---|---|---|---|')
    foreach ($mi in $p.menu) {
        $state = if ($mi.disabled) { 'desabilitado' } else { '' }
        $ca = if ($mi.controller) { "$($mi.controller)/$($mi.action)" } else { '' }
        [void]$sb.AppendLine("| $(Esc $mi.fullPath) | ``$($mi.url)`` | $ca | $state |")
    }
    [void]$sb.AppendLine()
}
[void]$sb.AppendLine()
[void]$sb.AppendLine('## Telas (ações com view e/ou menu)')
[void]$sb.AppendLine()
[void]$sb.AppendLine('| Controller | Action | View | Rota | Menus |')
[void]$sb.AppendLine('|---|---|---|---|---|')
foreach ($s in $screens) {
    $menusTxt = (@($s.menus) | ForEach-Object { "$($_.profile):$($_.path)" }) -join '<br>'
    $viewTxt = if ($s.view) { $s.view } else { '' }
    [void]$sb.AppendLine("| $($s.controller) | $($s.action) | $viewTxt | ``$($s.route)`` | $(Esc $menusTxt) |")
}
[void]$sb.AppendLine()
[void]$sb.AppendLine('## Inventário de controllers')
[void]$sb.AppendLine()
[void]$sb.AppendLine('| Controller | BaseRoute | Ações | Views |')
[void]$sb.AppendLine('|---|---|---|---|')
foreach ($cname in $controllers.Keys) {
    $c = $controllers[$cname]
    [void]$sb.AppendLine("| $cname | ``$($c.baseRoute)`` | $($c.actions.Count) | $($c.views.Count) |")
}
[void]$sb.AppendLine()
[void]$sb.AppendLine('## Ações por controller')
[void]$sb.AppendLine()
foreach ($cname in $controllers.Keys) {
    $c = $controllers[$cname]
    [void]$sb.AppendLine("### $cname")
    [void]$sb.AppendLine()
    foreach ($a in $c.actions) {
        $v = if ($a.view) { "view ``$($a.view)``" } else { 'sem view direta' }
        [void]$sb.AppendLine("- ``$($a.name)`` — ``$($a.route)`` — $v")
    }
    [void]$sb.AppendLine()
}

Write-Utf8NoBom $docsOut ($sb.ToString())

Write-Output "JSON: $configOut"
Write-Output "DOC:  $docsOut"
$counts | ConvertTo-Json
