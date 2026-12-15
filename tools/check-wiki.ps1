$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$wiki = Join-Path $root 'wiki'
$pages = @(Get-ChildItem $wiki -File -Filter '*.md')
$index = Get-Content (Join-Path $wiki 'index.md') -Raw -Encoding UTF8
$links = 0
foreach ($page in ($pages + (Get-Item (Join-Path $root 'AGENTS.md')))) {
    if ($page.DirectoryName -eq $wiki -and $page.Name -ne 'index.md' -and !$index.Contains("]($($page.Name))")) {
        throw "Not indexed: $($page.Name)"
    }
    $body = Get-Content $page.FullName -Raw -Encoding UTF8
    foreach ($link in [regex]::Matches($body, '\]\(([^)]+)\)')) {
        $target = $link.Groups[1].Value.Split('#')[0]
        if (!$target -or $target -match '^https?://') { continue }
        if (!(Test-Path -LiteralPath (Join-Path $page.DirectoryName $target))) {
            throw "$($page.Name): broken link to $target"
        }
        $links++
    }
}
$source = Get-Content (Join-Path $root 'src/java/MobileStockServiceApi/MobileStockServiceAPI.java') -Raw -Encoding UTF8
$doc = Get-Content (Join-Path $wiki 'api.md') -Raw -Encoding UTF8
$handlers = [regex]::Matches($source, '(?m)^\s*@(GET|POST|PUT|PATCH|DELETE|HEAD|OPTIONS)\s+@Path\("([^"]+)"\)\s*(?:@\w+\([^\r\n]*\)\s*)*public\s+\w+\s+(\w+)\s*\(')
$rows = [regex]::Matches($doc, '(?m)^\| ([A-Z]+) \| \x60([^\x60]+)\x60 \| \x60(\w+)\x60 \|')
$paths = [regex]::Matches($source, '(?m)^\s*@Path\("/').Count
if (!$paths -or $paths -ne $handlers.Count) { throw 'Review unmatched Java annotations' }
function Get-Signatures($items) {
    foreach ($item in $items) {
        '{0} {1} {2}' -f $item.Groups[1].Value, $item.Groups[2].Value, $item.Groups[3].Value
    }
}
$diff = Compare-Object -CaseSensitive -ReferenceObject @(Get-Signatures $handlers) -DifferenceObject @(Get-Signatures $rows)
if ($diff) {
    $diff | Format-Table | Out-Host
    throw 'API mismatch: <= Java only, => wiki only'
}
"OK: $($pages.Count) pages, $links local links, $paths API handlers"
