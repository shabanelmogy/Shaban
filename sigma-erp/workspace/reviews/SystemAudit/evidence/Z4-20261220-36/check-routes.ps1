[CmdletBinding()]
param([Parameter(Mandatory)][string]$FrontendRoot,[switch]$WriteEvidence)
$ErrorActionPreference='Stop'
$roots=Import-Csv (Join-Path $PSScriptRoot '../Z4-20261220-35/phase4-roots.csv')
if($roots.Count -ne 78 -or @($roots.entry | Sort-Object -Unique).Count -ne 78){throw 'Invalid input'}
$front=(Resolve-Path -LiteralPath $FrontendRoot).Path
$spec='src/phase-four-route-audit.spec.ts'
$file=Join-Path $front $spec
$log=Join-Path ([IO.Path]::GetTempPath()) ("sigma-phase-four-"+[guid]::NewGuid().ToString('N')+'.log')
if((Test-Path -LiteralPath $file) -or !(Test-Path -LiteralPath (Join-Path $front 'src/app/modules/shared/authorization/route-access-policy.ts'))){throw 'Check frontend or temporary file'}
$body=[IO.File]::ReadAllText((Join-Path $PSScriptRoot 'route-check.ts.txt')).Replace('__ROOT_PATHS__',($roots.entry|ConvertTo-Json -Compress))
$original=$env:NG_BUILD_MAX_WORKERS
Push-Location $front
try{
  $env:NG_BUILD_MAX_WORKERS='2'
  [IO.File]::WriteAllText($file,$body)
  npm run test -- --watch=false --browsers=ChromeHeadless --progress=false "--include=$spec" *> $log
  $exit=$LASTEXITCODE
  $seen=@{}
  foreach($line in Get-Content -LiteralPath $log){
    if($line -match "P4ROW=([A-Za-z0-9%_.~-]+)"){
      $r=[Uri]::UnescapeDataString($Matches[1])|ConvertFrom-Json
      if($seen.ContainsKey($r.entry) -and (($seen[$r.entry]|ConvertTo-Json -Compress) -ne ($r|ConvertTo-Json -Compress))){throw 'Conflicting results'}
      $seen[$r.entry]=$r
    }
  }
  if($exit -ne 0 -or $seen.Count -ne 78 -or (Select-String -LiteralPath $log -Pattern 'ERROR: ')){
    Get-Content -LiteralPath $log -Tail 5
    throw "Check log $log. Results $($seen.Count), exit $exit"
  }
  $rows=foreach($root in $roots){
    $row=$seen[$root.entry]
    if(!$row){throw "Missing $($root.entry)"}
    [pscustomobject]@{entry=$root.entry;module=$root.module;baseline=$root.accessBaseline;policy=$row.policy;resolvedKeys=$row.keys;anonymous=$row.anonymous;emptyRole=$row.empty;allResolvedKeys=$row.granted;tenantAdmin=$row.admin}
  }
  $csv=@($rows | ConvertTo-Csv -UseQuotes AsNeeded)
  $out=Join-Path $PSScriptRoot 'route-results.csv'
  if($WriteEvidence){[IO.File]::WriteAllLines($out,[string[]]$csv,[Text.UTF8Encoding]::new($false))}
  if(($csv -join "`n") -cne ([IO.File]::ReadAllLines($out) -join "`n")){throw 'Evidence changed'}
  "78 checked, $(@($rows|Where-Object policy).Count) policies, $(@($rows|Where-Object allResolvedKeys).Count) allowed with collected keys"
  "Log $log"
}finally{
  if((Test-Path -LiteralPath $file) -and [IO.File]::ReadAllText($file) -ceq $body){Remove-Item -LiteralPath $file}
  $env:NG_BUILD_MAX_WORKERS=$original
  Pop-Location
}
