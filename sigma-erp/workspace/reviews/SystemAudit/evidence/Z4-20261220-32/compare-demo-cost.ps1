# D26 comparison only. No connection to ERP or to SQL.
[CmdletBinding()]
param([switch]$WriteEvidence)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

function Get-SigmaDemoAverage([decimal]$Value,[decimal]$Quantity) {
    if ($Quantity -le 0) { throw 'Non-positive denominator' }
    [decimal]::Round($Value / $Quantity,6,[MidpointRounding]::AwayFromZero)
}

function Get-SigmaDemoScenario([bool]$OriginalCost) {
    $basis=if($OriginalCost){'Issue'}else{'Current'}
    [decimal]$qty=0
    [decimal]$value=0
    [decimal]$otherQty=0
    [decimal]$otherValue=0
    [decimal]$consumed=0
    [decimal]$billed=0
    [decimal]$issueCost=0
    [decimal]$returnable=0
    $day=0
    foreach($step in 'Receipt1','Receipt2','Issue','Receipt3','Transfer','Return','RejectedRetry'){
        if($step -ne 'RejectedRetry'){ $day++ }
        $openingValue=$value
        $openingQty=$qty
        switch($step){
            'Receipt1' { $qty+=10; $value+=10*100; $billed+=1000 }
            'Receipt2' { $qty+=10; $value+=10*150; $billed+=1500 }
            'Issue' {
                $issueCost=Get-SigmaDemoAverage $value $qty
                $returnable=5
                $consumed=5*$issueCost
                $qty-=5; $value-=$consumed
            }
            'Receipt3' { $qty+=5; $value+=5*165; $billed+=825 }
            'Transfer' {
                $otherQty=3
                $otherValue=$otherQty*(Get-SigmaDemoAverage $value $qty)
                $qty-=$otherQty; $value-=$otherValue
            }
            'Return' {
                if($returnable -lt 1){throw 'Uncovered return'}
                $cost=if($OriginalCost){ $issueCost }else{ Get-SigmaDemoAverage $value $qty }
                $returnable--; $qty++; $value+=$cost; $consumed-=$cost
            }
            'RejectedRetry' { if($returnable -ne 4){throw 'Unexpected allocation'} }
        }
        $totalQty=$qty+$otherQty
        $totalValue=$value+$otherValue
        if($totalValue+$consumed -ne $billed -or $qty -lt 0 -or $value -lt 0){throw "Unbalanced $basis $step"}
        if($step -eq 'Issue' -and ($issueCost -ne 125 -or $value -ne 1875)){throw 'SC06 issue'}
        if($step -eq 'Transfer' -and ($totalQty -ne 20 -or $totalValue -ne 2700 -or $otherValue -ne 405)){throw 'SC09 transfer'}
        if($step -in 'Return','RejectedRetry'){
            if($qty -ne 18 -or $otherQty -ne 3 -or $billed -ne 3325){throw 'SC08 quantities or bills'}
            if($OriginalCost -and ($totalValue -ne 2825 -or $consumed -ne 500)){throw 'Original issue basis'}
            if(!$OriginalCost -and ($totalValue -ne 2835 -or $consumed -ne 490)){throw 'Current basis'}
        }
        [pscustomobject][ordered]@{
            basis=$basis; documentDay=$day; event=$step; deltaQty10=$qty-$openingQty; deltaValue10=$value-$openingValue
            qty10=$qty; value10=$value; average10=Get-SigmaDemoAverage $value $qty
            qty11=$otherQty; value11=$otherValue; companyQty=$totalQty; companyValue=$totalValue
            companyAverage=Get-SigmaDemoAverage $totalValue $totalQty
            netConsumption=$consumed; billed=$billed; remainingIssueQty=$returnable
        }
    }
}

$rows=@(Get-SigmaDemoScenario $true; Get-SigmaDemoScenario $false)
if($rows.Count -ne 14 -or $rows[13].companyValue-$rows[6].companyValue -ne 10){throw 'Unexpected D26 delta'}
foreach($row in $rows){
    foreach($field in $row.PSObject.Properties){
        if($field.Value -is [decimal]){
            $field.Value=$field.Value.ToString('0.######',[Globalization.CultureInfo]::InvariantCulture)
        }
    }
}
$out=Join-Path $PSScriptRoot 'demo-cost.csv'
$csv=@($rows | ConvertTo-Csv -UseQuotes AsNeeded)
if($WriteEvidence){[IO.File]::WriteAllLines($out,[string[]]$csv,[Text.UTF8Encoding]::new($false))}
if(($csv -join "`n") -cne ([IO.File]::ReadAllLines($out) -join "`n")){throw 'Evidence mismatch'}
$csv
