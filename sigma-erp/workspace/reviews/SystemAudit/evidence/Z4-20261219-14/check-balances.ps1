# Recompute the exported balances with .NET Decimal, independently of Node.
$ErrorActionPreference = 'Stop'
function Read-ExactDecimal([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

$rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'movements.csv')
$states = @{}
$transfers = @{}
foreach ($row in $rows) {
    $id = $row.scenario + '|' + $row.'company/branch/item'
    if (!$states.ContainsKey($id)) {
        $states[$id] = @{ q = [decimal]0; v = [decimal]0 }
    }
    $balance = $states[$id]
    $balance.q += Read-ExactDecimal $row.deltaQty
    $balance.v += Read-ExactDecimal $row.deltaValue
    if ($balance.q -ne (Read-ExactDecimal $row.quantity) -or
        $balance.v -ne (Read-ExactDecimal $row.value) -or
        $balance.q -lt 0 -or $balance.v -lt 0 -or
        ($balance.q -eq 0 -and ($balance.v -ne 0 -or $row.average -ne ''))) {
        throw "Balance mismatch $id"
    }
    if ($balance.q -gt 0 -and
        [Math]::Round(($balance.v / $balance.q), 6, [MidpointRounding]::AwayFromZero) -ne (Read-ExactDecimal $row.average)) {
        throw "Average mismatch $id"
    }
    if ((Read-ExactDecimal $row.billStockNet) + (Read-ExactDecimal $row.inputTaxNet) -ne (Read-ExactDecimal $row.payableNet)) {
        throw "Bill or credit mismatch $id"
    }
    if ($row.leg -like 'transfer-*') {
        $pair = $row.scenario + '|' + $row.event
        if (!$transfers.ContainsKey($pair)) {
            $transfers[$pair] = @{ q = [decimal]0; v = [decimal]0; legs = @(); scopes = @() }
        }
        $tr = $transfers[$pair]
        $tr.q += Read-ExactDecimal $row.deltaQty
        $tr.v += Read-ExactDecimal $row.deltaValue
        $tr.legs += $row.leg
        $tr.scopes += $row.'company/branch/item'
    }
}
foreach ($tr in $transfers.Values) {
    if ($tr.q -ne 0 -or $tr.v -ne 0 -or ($tr.legs -join '/') -ne 'transfer-out/transfer-in' -or
        $tr.scopes[0] -eq $tr.scopes[1]) {
        throw 'Transfer mismatch'
    }
}
if ($rows.Count -ne 143 -or $transfers.Count -eq 0) { throw 'Incomplete evidence' }
"Decimal cross-check verified $($rows.Count) rows, $($states.Count) balance keys and $($transfers.Count) transfer pairs"
