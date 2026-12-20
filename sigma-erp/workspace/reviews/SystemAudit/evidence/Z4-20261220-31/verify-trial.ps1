# Read-only hosted comparison. Supply the local ServerAPI settings path, never a password on the command line.
[CmdletBinding()]
param([Parameter(Mandatory)][string]$ServerApiSettings)
$ErrorActionPreference='Stop'
$cfg=(Resolve-Path -LiteralPath $ServerApiSettings).Path
$reg=Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '../../DATA_CORRECTION_REGISTER.md')
$b=[System.Data.SqlClient.SqlConnectionStringBuilder]::new((Get-Content -LiteralPath $cfg -Raw | ConvertFrom-Json).ConnectionStrings.ConnStr)
if (!$b.DataSource -or !$b.InitialCatalog -or !$reg.Contains($b.DataSource+' / '+$b.InitialCatalog,[StringComparison]::OrdinalIgnoreCase) -or $b.InitialCatalog -notmatch '_sigmaoperations1$'){
    throw 'Unverified trial target'
}
$b['Encrypt']=$true
$b['TrustServerCertificate']=$false
$b['Connect Timeout']=12
$b['Pooling']=$false
$b['Application Name']='Sigma-SC12-ReadOnly'
$b['ApplicationIntent']=[System.Data.SqlClient.ApplicationIntent]::ReadOnly
$conn=[System.Data.SqlClient.SqlConnection]::new($b.ConnectionString)
function Read-SigmaTrialInventory([string]$sql){
 if(($sql -replace '(?m)--.*', '') -match '(?im)\b(DELETE|DROP|ALTER|UPDATE|MERGE|INSERT|EXEC|EXECUTE|TRUNCATE|CREATE|INTO|GRANT|REVOKE)\b'){throw 'Not a read-only statement'}
 $cmd=$conn.CreateCommand()
 $cmd.CommandTimeout=30
 $cmd.CommandText=$sql
 $da=[System.Data.SqlClient.SqlDataAdapter]::new($cmd)
 $ds=[System.Data.DataSet]::new()
 try {[void]$da.Fill($ds); return ,$ds} finally {$cmd.Dispose();$da.Dispose()}
}
try {
 $conn.Open()
 if ($conn.Database -ne $b.InitialCatalog -or $conn.DataSource -ne $b.DataSource) {throw 'Wrong target'}
$root=Split-Path -Parent $PSScriptRoot
$dir12=Join-Path $root 'Z4-20261219-12'
$dir13=Join-Path $root 'Z4-20261219-13'
$src=Read-SigmaTrialInventory ([IO.File]::ReadAllText((Join-Path $dir12 'rebuild.sql')))
$refs=Read-SigmaTrialInventory ([IO.File]::ReadAllText((Join-Path $dir13 'sources.sql')))
"Read counts: $($src.Tables[0].Rows.Count) movements / $($src.Tables[1].Rows.Count) balances / $($refs.Tables[0].Rows.Count) unit references / $($refs.Tables[1].Rows.Count) fiscal years / $($refs.Tables[2].Rows.Count) months"

$dir=Join-Path $root 'Z4-20261220-31'
function Compare-SigmaInventoryRows($table,[string]$file) {
 $old=@(Import-Csv -LiteralPath $file)
 if ($old.Count -ne $table.Rows.Count){throw "Row count changed $file"}
 $keys=@($old[0].PSObject.Properties.Name)
 if (($keys -join '|') -cne ($table.Columns.ColumnName -join '|')) {throw "Column mismatch $file"}
 for ($i=0; $i -lt $old.Count; $i++) {
  foreach ($key in $keys) {
   $value=$table.Rows[$i][$key]
   if ($value -is [DBNull]) {$value=''}
   if ([string]$value -cne [string]$old[$i].$key){throw "Data changed $file row $i column $key"}
  }
 }
 "Exact ordered comparison: $(Split-Path $file -Leaf) / $($old.Count) rows / $($keys.Count) fields"
}
Compare-SigmaInventoryRows $src.Tables[0] (Join-Path $dir12 'history.csv')
Compare-SigmaInventoryRows $src.Tables[1] (Join-Path $dir12 'summary.csv')
Compare-SigmaInventoryRows $refs.Tables[0] (Join-Path $dir13 'unit-sources.csv')
Compare-SigmaInventoryRows $refs.Tables[1] (Join-Path $dir13 'periods.csv')
Compare-SigmaInventoryRows $refs.Tables[2] (Join-Path $dir13 'months.csv')
$docs=Read-SigmaTrialInventory ([IO.File]::ReadAllText((Join-Path $dir 'receipt-links.sql')))
if($docs.Tables[0].Rows.Count -ne 1 -or $docs.Tables[1].Rows.Count -ne 2){throw 'Receipt shape changed'}
Compare-SigmaInventoryRows $docs.Tables[0] (Join-Path $dir 'pair.csv')
Compare-SigmaInventoryRows $docs.Tables[1] (Join-Path $dir 'links.csv')
} catch {
    $cause=$_.Exception.GetBaseException()
    if($cause -is [System.Data.SqlClient.SqlException]) {throw "SQL comparison failed, code $($cause.Number)"}
    throw
} finally { $conn.Dispose() }
