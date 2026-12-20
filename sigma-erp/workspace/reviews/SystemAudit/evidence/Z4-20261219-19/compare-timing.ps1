# Independent D26 examples. Read-only, no application, network or database connection.
$ErrorActionPreference = 'Stop'
$rows = Import-Csv (Join-Path $PSScriptRoot '../Z4-20261219-14/movements.csv')
function Read-AuditMovement([string]$scenario, [int]$eventId, [string]$leg) {
    $matchesForEvent = @($rows | Where-Object {
        $_.scenario -eq $scenario -and [int]$_.event -eq $eventId -and $_.leg -eq $leg
    })
    if ($matchesForEvent.Count -ne 1) { throw "Ambiguous or missing $scenario/$eventId/$leg" }
    return $matchesForEvent[0]
}
function Read-AuditAmount([string]$value) {
    return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}
function Test-CostSplit([string]$caseName, [decimal]$inbound, [decimal]$onHand, [decimal]$inProcess,
    [decimal]$costOfSales, [decimal]$netSales, [decimal]$expectedResult) {
    if ($onHand -lt 0 -or $inProcess -lt 0 -or $costOfSales -lt 0 -or
        $onHand + $inProcess + $costOfSales -ne $inbound -or
        $netSales - $costOfSales -ne $expectedResult) { throw "Unreconciled $caseName" }
    [pscustomobject]@{ Case = $caseName; Inbound = $inbound; Stock = $onHand; WorkInProgress = $inProcess
        CostOfSales = $costOfSales; NetSales = $netSales; Result = $expectedResult }
}
# Use the two-unit issue in the independent moving-average replay. Revenue is net of VAT.
$receipt = Read-AuditMovement 'SC11-job' 1 'receipt'
$issue = Read-AuditMovement 'SC11-job' 2 'issue'
$return = Read-AuditMovement 'SC11-job' 3 'job-return'
$inbound = Read-AuditAmount $receipt.value
$cost = -(Read-AuditAmount $issue.deltaValue)
$restored = Read-AuditAmount $return.deltaValue
if ($inbound -ne 250 -or $cost -ne 250 -or $restored -ne 125 -or
    $return.origin -ne $issue.event -or $issue.quantity -ne '0') { throw 'Unexpected movement basis' }
# These are alternative snapshots, never cumulative postings.
Test-CostSplit 'Observed after sale' $inbound 250 0 0 300 300
Test-CostSplit 'Immediate expense before sale' $inbound 0 0 $cost 0 -250
Test-CostSplit 'Open job before sale' $inbound 0 $cost 0 0 0
Test-CostSplit 'Closed job, invoice still draft' $inbound 0 $cost 0 0 0
Test-CostSplit 'Invoice posted' $inbound 0 0 $cost 300 50
Test-CostSplit 'Invoice reversed, parts still in job' $inbound 0 $cost 0 0 0
Test-CostSplit 'One part returned before billing' $inbound $restored ($cost - $restored) 0 0 0
Test-CostSplit 'One part billed after return' $inbound $restored 0 ($cost - $restored) 150 25
# The original late-bill replay assigns two units to branch 10 and one to branch 11.
# For this timing example only, assume that the first job remains open and the second is invoiced.
function Read-AuditSplit([string]$scenario) {
    $source = Read-AuditMovement $scenario 3 'transfer-out'
    $target = Read-AuditMovement $scenario 4 'issue'
    $open = Read-AuditMovement $scenario 2 'issue'
    if ($source.'company/branch/item' -ne '1007/10/61' -or $target.'company/branch/item' -ne '1007/11/61') {
        throw 'Unexpected branch'
    }
    return @{ Stock = (Read-AuditAmount $source.value) + (Read-AuditAmount $target.value)
        Open = -(Read-AuditAmount $open.deltaValue); Sold = -(Read-AuditAmount $target.deltaValue) }
}
$early = Read-AuditSplit 'SC06-provisional'
$late = Read-AuditSplit 'SC06-late-bill'
Test-CostSplit 'Provisional across branches' 1000 $early.Stock $early.Open $early.Sold 150 50
Test-CostSplit 'Final bill across branches' 1100 $late.Stock $late.Open $late.Sold 150 40
Test-CostSplit 'Difference only' 100 ($late.Stock - $early.Stock) ($late.Open - $early.Open) ($late.Sold - $early.Sold) 0 -10
