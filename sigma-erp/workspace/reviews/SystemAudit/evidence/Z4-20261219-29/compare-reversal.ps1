# D26 sensitivity check. Read-only arithmetic on the Z4-14 sample, no ERP access.
$ErrorActionPreference = 'Stop'
$rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '../Z4-20261219-14/movements.csv') |
    Where-Object { $_.scenario -eq 'SC10-void-issue' })
if ($rows.Count -ne 2 -or ($rows.day -join '/') -ne '1/3' -or ($rows.leg -join '/') -ne 'receipt/receipt') {
    throw 'The reference replay changed. Review the two receipts before comparing.'
}
function Read-SigmaAuditAmount([string]$text) {
    [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture)
}
$firstQty = Read-SigmaAuditAmount $rows[0].deltaQty
$firstValue = Read-SigmaAuditAmount $rows[0].deltaValue
$nextQty = Read-SigmaAuditAmount $rows[1].deltaQty
$nextValue = Read-SigmaAuditAmount $rows[1].deltaValue
$total = $firstValue + $nextValue
$units = $firstQty + $nextQty
# The original Z4-14 event on day 2 issued five units, voided on day 4.
$originalQty = 5
$originalCost = $firstValue * $originalQty / $firstQty
if ($firstQty - $originalQty -ne 5 -or $originalCost -ne 500 -or $total -ne 2000 -or $units -ne 15) {
    throw 'Unexpected source quantities or cost'
}
foreach ($extra in 0, 3) {
    # Additional consumption on day 3 takes place AFTER receipt 2 and BEFORE the day 4 void.
    $priorQty = $units - $originalQty
    $priorValue = $total - $originalCost
    $datedUsage = $priorValue * $extra / $priorQty
    $datedValue = $priorValue - $datedUsage + $originalCost
    $replayedUsage = $total * $extra / $units
    $replayedValue = $total - $replayedUsage
    $closingQty = $priorQty - $extra + $originalQty
    if ($closingQty -ne $units - $extra -or $datedValue + $datedUsage -ne $total -or
        $replayedValue + $replayedUsage -ne $total) { throw 'Movement totals do not reconcile' }
    if ($extra -eq 0 -and ($datedValue -ne (Read-SigmaAuditAmount $rows[1].value) -or
        $replayedValue -ne $datedValue -or $closingQty -ne 15)) { throw 'Baseline mismatch' }
    if ($extra -eq 3 -and ($datedUsage -ne 450 -or $replayedUsage -ne 400 -or
        $datedValue -ne 1550 -or $replayedValue -ne 1600 -or $closingQty -ne 12)) { throw 'Sensitivity mismatch' }
    "Extra issue $extra | ending units $closingQty | dated reversal usage $datedUsage stock $datedValue | retrospective usage $replayedUsage stock $replayedValue | stock difference $($replayedValue - $datedValue)"
}
