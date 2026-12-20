# SC12. Offline comparison only. No application connection, credentials or database writes.
[CmdletBinding()]
param([switch]$WriteEvidence)
$ErrorActionPreference='Stop'
$dir12=Join-Path $PSScriptRoot '../Z4-20261219-12'
$dir13=Join-Path $PSScriptRoot '../Z4-20261219-13'
$rows=@(Import-Csv -LiteralPath (Join-Path $dir12 'history.csv'))
$summary=@(Import-Csv -LiteralPath (Join-Path $dir12 'summary.csv'))
$years=@(Import-Csv -LiteralPath (Join-Path $dir13 'periods.csv'))
$months=@(Import-Csv -LiteralPath (Join-Path $dir13 'months.csv'))
$links=@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'links.csv'))
$pair=Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'pair.csv')
function Assert-InventoryFact([bool]$passed,[string]$reason) { if(!$passed){ throw $reason } }
function Get-StockStamp([string]$value){
    [datetime]::ParseExact($value, [string[]]@('yyyy-MM-ddTHH:mm:ss','yyyy-MM-ddTHH:mm:ss.FFFFFFF'),
        [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None)
}
function Get-StockPeriod([datetime]$at){
    $year=@($years | Where-Object { $at.Date -ge [datetime]$_.starts -and $at.Date -le [datetime]$_.ends })
    $month=@($months | Where-Object { [int]$_.Year -eq $at.Year -and [int]$_.Month -eq $at.Month })
    Assert-InventoryFact ($year.Count -eq 1 -and $month.Count -eq 1) 'Unresolved period'
    if ($year[0].Status -eq 'Closed'){return 'ClosedYear'}
    if ($month[0].Status -eq 'Closed'){return 'ClosedMonth'}
    Assert-InventoryFact ($year[0].Status -eq 'Open' -and $month[0].Status -eq 'Open') 'Unknown period'
    'Open'
}
function Test-StockEvidence([object[]]$data,[string]$file){
    $path=Join-Path $PSScriptRoot $file
    $csv=@($data | ConvertTo-Csv -UseQuotes Always)
    if ($WriteEvidence) { [IO.File]::WriteAllLines($path,[string[]]$csv,[Text.UTF8Encoding]::new($false)) }
    Assert-InventoryFact (([IO.File]::ReadAllLines($path) -join "`n") -ceq ($csv -join "`n")) "Output drift in $file"
}
Assert-InventoryFact ($rows.Count -eq 20 -and $summary.Count -eq 6) 'Re-scope the source snapshot'
$seen=@{}
foreach($r in $rows){
    $key="$($r.kind)/$($r.doc)/$($r.line)"
    Assert-InventoryFact (!$seen.ContainsKey($key)) "Duplicate source $key"
    $seen[$key]=$true
    $r | Add-Member -NotePropertyName time -NotePropertyValue (Get-StockStamp $r.effectiveAt)
    $r | Add-Member -NotePropertyName period -NotePropertyValue (Get-StockPeriod $r.time)
}
$points=@(foreach($item in ($rows | Group-Object item | Sort-Object { [int]$_.Name })){
    $total=0L
    $byBranch=@{}
    $simulated=0L
    $live=$item.Group[0].itemState -eq 'live'
    foreach($group in ($item.Group | Group-Object { $_.time.Ticks } | Sort-Object { [long]$_.Name })){
        $first=$group.Group[0]
        $docs=@($group.Group | ForEach-Object { "$($_.kind)/$($_.doc)" } | Sort-Object -Unique)
        $branches=@($group.Group | ForEach-Object { if($_.branch){$_.branch}else{'unassigned'} } | Sort-Object -Unique)
        Assert-InventoryFact ($branches.Count -eq 1) 'Split the branch projection for a multi-branch tie'
        $branch=$branches[0]
        $delta=0L
        foreach($row in $group.Group){
            $delta+=[long]$row.delta
            if($row.branch -eq '2' -or (!$row.branch -and $row.period -eq 'Open' -and $row.jobBranch -eq '2')){
                $simulated+=[long]$row.delta
            }
        }
        $total+=$delta
        $byBranch[$branch]=[long]$byBranch[$branch]+$delta
        $last=$group.Group[-1]
        $expected=if($branch -eq 'unassigned'){$last.unattributedBalance}else{$last.branchBalance}
        Assert-InventoryFact ($total -eq [long]$last.companyRaw -and $byBranch[$branch] -eq [long]$expected) 'Running balance differs from SQL'
        [pscustomobject][ordered]@{item=$item.Name;state=$first.itemState;at=$first.effectiveAt;period=$first.period
            documents=$docs -join '+';lines=$group.Count;branch=$branch;delta=$delta;companyRaw=$total
            branchOrUnassigned=$byBranch[$branch];simulatedBranch2=$simulated;crossDocumentTie=($docs.Count -gt 1)}
    }
    $compare=@($summary | Where-Object item -eq $item.Name)
    if ($live){
        $known=$total-[long]$byBranch['unassigned']
        Assert-InventoryFact ($compare.Count -eq 1 -and $total -eq [long]$compare[0].company -and
            $known -eq [long]$compare[0].attributed) "Reconciliation failed for item $($item.Name)"
    } else {Assert-InventoryFact ($compare.Count -eq 0) 'Unavailable item entered live summary'}
})
$returns=@(foreach ($r in ($rows | Where-Object kind -eq 'RETURN')){
    $issues=@($rows | Where-Object { $_.kind -eq 'ISSUE' -and $_.item -eq $r.item })
    $prior=@($issues | Where-Object { $_.time -le $r.time -and $_.job -eq $r.job })
    $later=$issues | Where-Object { $_.time -gt $r.time } | Sort-Object time | Select-Object -First 1
    [pscustomobject][ordered]@{item=$r.item;returnDoc=$r.doc;line=$r.line;job=$r.job;qty=$r.delta
        priorIssueLinesSameJob=$prior.Count;nextIssueJob=$later.job
        secondsToNextIssue=if($later){($later.time-$r.time).TotalSeconds}else{$null}}
})
function Find-HiddenInventoryLoss([object[]]$events) {
    $events | Group-Object { "$($_.item)/$($_.at.Substring(0,10))" } | Where-Object {
        $ordered=@($_.Group | Sort-Object at)
        $ordered[-1].companyRaw -ge 0 -and @($ordered | Where-Object companyRaw -lt 0).Count -gt 0
    }
}
$hidden=@(Find-HiddenInventoryLoss $points)
# Isolated control: negative in the morning, positive at close. An unrelated item
# and a next-day receipt must not hide the second item's negative closing balance.
$control=@(
    [pscustomobject]@{item=61;at='2026-12-05T16:00:00';companyRaw=5}
    [pscustomobject]@{item=61;at='2026-12-05T09:00:00';companyRaw=-1}
    [pscustomobject]@{item=62;at='2026-12-05T09:00:00';companyRaw=-2}
    [pscustomobject]@{item=62;at='2026-12-06T09:00:00';companyRaw=2}
)
$found=@(Find-HiddenInventoryLoss $control)
Assert-InventoryFact ($found.Count -eq 1 -and $found[0].Name -eq '61/2026-12-05') 'Daily deficit detection failed'
$ties=@($points | Where-Object lines -gt 1)
$loss=@($points | Where-Object { $_.state -eq 'live' -and $_.companyRaw -lt 0 })
Assert-InventoryFact ($points.Count -eq 15 -and $ties.Count -eq 3 -and !($points | Where-Object crossDocumentTie)) 'Unexpected time clusters'
Assert-InventoryFact (@($rows | Where-Object { !$_.branch }).Count -eq 18 -and
    @($rows | Where-Object { !$_.branch -and $_.period -eq 'Open' }).Count -eq 3 -and
    !($loss | Where-Object period -eq 'Open')) 'Check posting periods and branch coverage'
Assert-InventoryFact ($loss.Count -eq 5 -and $loss[0].delta -eq -700 -and $loss[-1].companyRaw -eq -8400 -and
    $loss[0].item -eq '28' -and $hidden.Count -eq 0) 'Unexpected negative balances'
Assert-InventoryFact ($returns.Count -eq 5 -and !($returns | Where-Object priorIssueLinesSameJob -gt 0) -and
    ($returns | Where-Object item -eq '2').secondsToNextIssue -eq 968) 'Review workshop source chronology'
Assert-InventoryFact (($points | Where-Object item -eq '5')[-1].simulatedBranch2 -eq -2) 'Unexpected attribution simulation'
Assert-InventoryFact ($links.Count -eq 2 -and $pair.sameNonemptyBillNo -eq '1' -and $pair.billDayDifference -eq '-7' -and
    $pair.elapsedUs -eq '20852164' -and !($links | Where-Object { $_.orderLine -or [int]$_.linkedLines -or
        [int]$_.linkedIssues -or [int]$_.matchingLpoLines -or [int]$_.sameSupplierUnitPriceLines -or
        [decimal]$_.net -ne 500 -or [decimal]$_.tax -ne 25 -or [int]$_.qty -ne 5 })) 'Receipt evidence changed'
Test-StockEvidence $points 'checkpoints.csv'
Test-StockEvidence $returns 'returns.csv'
'Checked 20 lines, 15 item timestamps, 3 multi-line single-document groups, 0 cross-document ties.'
'Synthetic control found only the intended masked deficit, independently of input order.'
'All 6 live summaries agree. Item 28 first -700 and last -8400. No negative intraday company balance hidden at day close.'
'Five unmatched returns. Item 2 return preceded the next issue by 968 seconds. Simulated branch 2 for item 5 ends at -2.'
'Receipts 6 and 7: no verified duplicate. Keeping both gives 10 units and net 1000. A one-receipt scenario gives 5 units and net 500.'
