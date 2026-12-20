# Compare the frozen Phase 4 intake with the route inventory. This is not a runtime acceptance test.
[CmdletBinding()]
param([switch]$WriteEvidence)
$ErrorActionPreference='Stop'
$root=Join-Path $PSScriptRoot '../..'
$routes=Get-Content (Join-Path $root 'ROUTE_AND_MENU_INVENTORY.md') -Encoding UTF8
$areas=@{}
$area=$null
foreach($line in $routes){
    if($line -match '^<a id="area-([^"]+)"></a>'){
        $area=$Matches[1]
        if($areas.ContainsKey($area)){throw "Duplicate route group $area"}
        $areas[$area]=[Collections.Generic.List[string]]::new()
    }elseif($line -match '^<a id="platform">'){
        $area=$null
    }elseif($area -and $line -match '^\| [^|]+ \| (واجهة|مكوّن أب|تحويل) \|'){
        $areas[$area].Add($Matches[1])
    }
}
$module=''
$rows=foreach($line in Get-Content (Join-Path $root 'SYSTEM_SCREEN_REVIEW_TRACKER.md') -Encoding UTF8){
    if($line -match '^## (.+)$'){$module=$Matches[1]}
    if($line -notmatch '^\| <a id="ui-([^"]+)"></a>\[(/[^\]]+)\]\(ROUTE_AND_MENU_INVENTORY.md#area-([^)]+)\)[^|]+\| 4 \|'){continue}
    $id,$entry,$area=$Matches[1],$Matches[2],$Matches[3]
    $cells=$line.Split('|')
    $menus,$components,$redirects=[int[]]($cells[3].Trim() -split ' / ')
    if(!$areas.ContainsKey($area)){throw "Missing group $area"}
    $actualComponents=@($areas[$area] | Where-Object {$_ -in 'واجهة','مكوّن أب'}).Count
    $actualRedirects=@($areas[$area] | Where-Object {$_ -eq 'تحويل'}).Count
    if($components -ne $actualComponents -or $redirects -ne $actualRedirects){
        throw "Check $entry expected $components/$redirects, found $actualComponents/$actualRedirects"
    }
    [pscustomobject][ordered]@{
        module=$module;entry=$entry;screen="ui-$id";area="area-$area";menuLinks=$menus
        components=$components;redirects=$redirects
        settings=([regex]::Matches($cells[4],'#set-([^)]+)') | ForEach-Object {$_.Groups[1].Value}) -join ' '
        accessBaseline=$cells[7].Trim()
        status=($cells[9].Trim() -split ' · ')[0]
    }
}
if($rows.Count -ne 78 -or @($rows.entry | Sort-Object -Unique).Count -ne 78){throw "Unexpected phase scope $($rows.Count)"}
$out=Join-Path $PSScriptRoot 'phase4-roots.csv'
$csv=@($rows | ConvertTo-Csv -UseQuotes AsNeeded)
if($WriteEvidence){[IO.File]::WriteAllLines($out,[string[]]$csv,[Text.UTF8Encoding]::new($false))}
if(($csv -join "`n") -cne ([IO.File]::ReadAllLines($out) -join "`n")){throw 'Inventory changed'}
$rows | Group-Object module | ForEach-Object {
    "$($_.Name) | $($_.Count) roots | $(($_.Group | Measure-Object components -Sum).Sum) components | $(($_.Group | Measure-Object redirects -Sum).Sum) redirects"
}
"Total $($rows.Count) roots | $(($rows | Measure-Object components -Sum).Sum) components | $(($rows | Measure-Object redirects -Sum).Sum) redirects"
