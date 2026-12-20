# Snapshot-specific sensitivity check, never a posting instruction. No SQL or network access.
[CmdletBinding()]
param([switch]$WriteEvidence)
$ErrorActionPreference='Stop'
$invariant=[Globalization.CultureInfo]::InvariantCulture
function Read-Amount([string]$value) { [decimal]::Parse($value,$invariant) }
function Confirm-Value($condition,[string]$reason) { if (!$condition) {throw $reason} }
$receipts=@(Import-Csv "$PSScriptRoot/receipts.csv")
$bills=@(Import-Csv "$PSScriptRoot/bills.csv")
$stock=@(Import-Csv "$PSScriptRoot/stock-account.csv")
$events=@(Import-Csv "$PSScriptRoot/history.csv")
$base=Join-Path $PSScriptRoot '../Z4-20261220-48'
Confirm-Value ((Get-FileHash "$base/history.csv").Hash -eq (Get-FileHash "$PSScriptRoot/history.csv").Hash) 'History changed since UI exports'
Confirm-Value ($stock.Count -eq 1 -and $stock[0].accountId -eq '111' -and $stock[0].postedLines -eq '0') 'Stock account changed'
Confirm-Value (($receipts.receipt -join ',') -eq '6,7' -and $bills.Count -eq 1) 'Source set changed'
$bill=$bills[0]
Confirm-Value ($bill.bill -eq '7' -and $bill.billType -eq '0' -and $bill.journal -eq '23' -and !$bill.receipt -and !$bill.receiptLine) 'General bill linkage changed'
$lines=@(Import-Csv "$base/journals.csv" | Where-Object Id -eq '23')
Confirm-Value ($lines.Count -eq 3 -and '111' -notin $lines.AccountId) 'General bill journal changed'
[decimal]$net=0; [decimal]$tax=0; [decimal]$received=0
foreach($r in $receipts){
    Confirm-Value ($r.supplier -eq '15' -and $r.supplier -ne $bill.supplier -and $r.billReferences -eq '0') 'Invoice or supplier changed'
    Confirm-Value ($r.item -eq '4' -and $r.branch -eq '2' -and $r.unit -eq '22' -and !$r.currency -and !$r.rateRef) 'Scope or currency changed'
    $quantity=Read-Amount $r.qty
    Confirm-Value ($quantity -gt 0 -and (Read-Amount $r.net) -eq $quantity*(Read-Amount $r.price)) 'Receipt extension'
    Confirm-Value ((Read-Amount $r.gross) -eq (Read-Amount $r.net)+(Read-Amount $r.tax)) 'Receipt tax'
    $movement=@($events | Where-Object { $_.kind -eq 'GRN' -and $_.doc -eq $r.receipt })
    Confirm-Value ($movement.Count -eq 1 -and (Read-Amount $movement[0].qty) -eq $quantity) 'Receipt quantity'
    $received+=$quantity; $net+=Read-Amount $r.net; $tax+=Read-Amount $r.tax
}
Confirm-Value ($received -eq 10 -and $net -eq 1000 -and $tax -eq 50) 'Revisit expected amounts'
# Both receipts have identical net and gross rates. No FIFO or moving-average choice is required for this sample.
foreach($r in $receipts){
    Confirm-Value ((Read-Amount $r.price) -eq $net/$received -and (Read-Amount $r.gross)/(Read-Amount $r.qty) -eq ($net+$tax)/$received) 'Mixed prices or taxes'
}
$positions=@{}; $out=@()
foreach($event in $events){
    $branch=$event.branch
    Confirm-Value ($event.item -eq '4' -and $branch -in '2','3') 'Unexpected stock key'
    $delta=Read-Amount $event.qty
    $positions[$branch]=[decimal]$positions[$branch]+$delta
    $qty=$positions[$branch]
    Confirm-Value ($qty -ge 0 -and $qty -eq (Read-Amount $event.branchBalance)) 'Running quantity'
    $out+=[pscustomobject][ordered]@{
        at=$event.effectiveAt; kind=$event.kind; doc=$event.doc; branch=$branch; change=$delta; branchQty=$qty
        netChange=$delta*$net/$received; netBalance=$qty*$net/$received
        grossChange=$delta*($net+$tax)/$received; grossBalance=$qty*($net+$tax)/$received
    }
}
foreach($name in 'Transfer','TransferVoid','ReturnPair'){
    $pair=if($name -eq 'ReturnPair') { @($out | Where-Object { $_.doc -eq '6' -and $_.kind -in 'Return','ReturnVoid' }) } else { @($out | Where-Object kind -eq $name) }
    Confirm-Value ($pair.Count -eq 2 -and $pair[0].netChange+$pair[1].netChange -eq 0 -and $pair[0].grossChange+$pair[1].grossChange -eq 0) "Mismatch $name"
}
Confirm-Value ($positions['2'] -eq 9 -and $positions['3'] -eq 0 -and $out[-1].netBalance -eq 900 -and $out[-1].grossBalance -eq 945) 'Closing balances'
$target=Join-Path $PSScriptRoot 'comparison.csv'
if($WriteEvidence){$out | Export-Csv -LiteralPath $target -Encoding utf8}
else { Confirm-Value ((($out | ConvertTo-Csv) -join '|') -ceq ((Get-Content -LiteralPath $target) -join '|')) 'Evidence drift' }
'Verified 11 events. Branches 2/3 close at 9/0. Net scenario 900, gross scenario 945. No currency inferred, no accounting entry.'
