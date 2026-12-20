# Rehearse the recorded trial snapshot only. No application settings or shared database.
$ErrorActionPreference = 'Stop'
$source = Join-Path $PSScriptRoot '../Z4-20261219-12/history.csv'
$inputs = [ordered]@{
    movement = $source
    units = Join-Path $PSScriptRoot 'unit-sources.csv'
    fiscal = Join-Path $PSScriptRoot 'periods.csv'
    closing = Join-Path $PSScriptRoot 'months.csv'
}
$connection = [System.Data.SqlClient.SqlConnection]::new('Server=.\SQLEXPRESS;Database=tempdb;Integrated Security=True;Pooling=False;Application Name=Sigma-local-SC12')
try {
    $connection.Open()
    if ($connection.Database -ne 'tempdb' -or $connection.DataSource -ne '.\SQLEXPRESS') { throw 'Unexpected target' }
    $command = $connection.CreateCommand()
    foreach ($pair in $inputs.GetEnumerator()) {
        $data = @(Import-Csv -LiteralPath $pair.Value)
        $parameter = $command.Parameters.Add('@'+$pair.Key, [System.Data.SqlDbType]::NVarChar, -1)
        $parameter.Value = ConvertTo-Json -InputObject $data -Compress
    }
    $command.CommandText = @'
SET XACT_ABORT ON;
SET NOCOUNT ON;
IF DB_NAME() <> 'tempdb' THROW 50001, 'Unexpected database', 1;
SELECT item, kind, doc, line, NULLIF(branch,'') originalBranch, TRY_CONVERT(int,NULLIF(branch,'')) branch,
       job, jobBranch, delta, CAST(effectiveAt AS date) as dayOf
INTO #moves
FROM OPENJSON(@movement) WITH
 (item int, kind varchar(10), doc int, line int, branch varchar(12), job int, jobBranch int,
  delta bigint, effectiveAt datetime2);
SELECT m.*, CASE WHEN f.status='Closed' THEN 'ClosedYear'
                 WHEN c.status='Closed' THEN 'ClosedMonth'
                 WHEN f.status='Open' AND c.status='Open' THEN 'Open' ELSE 'Unverified' END AS period
INTO #history
FROM #moves m
LEFT JOIN OPENJSON(@fiscal) WITH (starts date, ends date, status varchar(12) '$.Status') f
  ON m.dayOf BETWEEN f.starts AND f.ends
LEFT JOIN OPENJSON(@closing) WITH (yr int '$.Year', mo int '$.Month', status varchar(12) '$.Status') c
  ON c.yr=YEAR(m.dayOf) AND c.mo=MONTH(m.dayOf);
SELECT item, COUNT(kind) AS refs, COUNT(DISTINCT unitId) AS unitsSeen, MIN(unitId) AS onlyUnit,
       SUM(CASE WHEN kind='GoodsReceivedNote' AND (approval=0 OR approval IS NULL) AND voided=0 THEN 1 ELSE 0 END) receipts,
       SUM(CASE WHEN kind IS NOT NULL AND (unitId IS NULL OR ISNULL(activeUnit,0)=0 OR voided=1) THEN 1 ELSE 0 END) incomplete,
       CAST(NULL AS int) AS trialUnit
INTO #items
FROM (
  SELECT item, NULLIF(kind,'') kind, TRY_CONVERT(int,NULLIF(unitId,'')) unitId,
         TRY_CONVERT(bit,NULLIF(activeUnit,'')) activeUnit, TRY_CONVERT(int,NULLIF(approval,'')) approval,
         TRY_CONVERT(bit,NULLIF(voided,'')) voided
  FROM OPENJSON(@units) WITH (item int, kind varchar(30), unitId varchar(10), activeUnit varchar(10),
                              approval varchar(10), voided varchar(10))
) rawData
GROUP BY item;
IF (SELECT COUNT(*) FROM #history)<>20 OR (SELECT COUNT(*) FROM #items)<>17
    OR (SELECT COUNT(*) FROM #history WHERE branch IS NULL)<>18
    OR EXISTS(SELECT 1 FROM #history WHERE period='Unverified')
    THROW 50002, 'Unexpected snapshot or period coverage', 1;

SELECT period, COUNT(*) AS missingBranchLines, COUNT(DISTINCT item) AS items
FROM #history WHERE branch IS NULL GROUP BY period ORDER BY period;
SELECT item, refs, unitsSeen, CASE WHEN unitsSeen=1 THEN onlyUnit END AS observedUnit,
       CASE WHEN refs=0 THEN 'NoSource' WHEN unitsSeen>1 THEN 'Conflicting'
            WHEN incomplete>0 THEN 'Incomplete' WHEN receipts=0 THEN 'NoEffectiveReceipt'
            ELSE 'RehearsalOnly' END AS disposition FROM #items ORDER BY item;

BEGIN TRANSACTION;
-- The only unit rehearsal is a unique, active unit with an effective receipt.
UPDATE #items SET trialUnit=onlyUnit WHERE unitsSeen=1 AND receipts>0 AND incomplete=0;
IF @@ROWCOUNT<>1 OR NOT EXISTS (SELECT 1 FROM #items WHERE item=4 AND trialUnit=1)
    THROW 50003, 'Unexpected unit candidates', 1;
-- Diagnostic only. Never use this as an application repair query.
UPDATE #history SET branch=2 WHERE branch IS NULL AND period='Open' AND jobBranch=2;
IF @@ROWCOUNT<>3 THROW 50004, 'Unexpected open movements', 1;
SELECT m.item, MAX(i.trialUnit) AS simulatedUnit, SUM(m.delta) AS companyRaw,
       SUM(CASE WHEN m.originalBranch='2' THEN m.delta ELSE 0 END) AS beforeBranch2,
       SUM(CASE WHEN m.branch=2 THEN m.delta ELSE 0 END) AS simulatedBranch2,
       SUM(CASE WHEN m.branch IS NULL THEN m.delta ELSE 0 END) AS unresolved,
       SUM(CASE WHEN m.originalBranch IS NULL AND m.branch=2 THEN 1 ELSE 0 END) AS simulatedLines
FROM #history m LEFT JOIN #items i ON m.item=i.item GROUP BY m.item ORDER BY m.item;
ROLLBACK TRANSACTION;
IF EXISTS (SELECT 1 FROM #items WHERE trialUnit IS NOT NULL)
    OR EXISTS (SELECT 1 FROM #history WHERE ISNULL(branch,-1)<>ISNULL(TRY_CONVERT(int,originalBranch),-1))
    OR @@TRANCOUNT<>0 THROW 50005, 'Rollback mismatch', 1;
SELECT COUNT(*) AS restoredLines, SUM(CASE WHEN branch IS NULL THEN 1 ELSE 0 END) AS missingBranches,
       (SELECT COUNT(*) FROM #items WHERE trialUnit IS NULL) AS missingUnits, @@TRANCOUNT AS openTransactions
FROM #history;
'@
    $result = [System.Data.DataSet]::new()
    $adapter = [System.Data.SqlClient.SqlDataAdapter]::new($command)
    [void]$adapter.Fill($result)
    if ($result.Tables.Count -ne 4) { throw 'Missing result sets' }
    foreach ($table in $result.Tables) { $table | ConvertTo-Csv -UseQuotes AsNeeded }
}
finally { $connection.Dispose() }
