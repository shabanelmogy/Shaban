# SC12. Exhaust the open-period branch choices only in local SQL Express temporary tables.
[CmdletBinding()]
param([switch]$WriteEvidence)
$ErrorActionPreference='Stop'
$path12=Join-Path $PSScriptRoot '../Z4-20261219-12'
$path13=Join-Path $PSScriptRoot '../Z4-20261219-13'
$files=@{}
foreach($line in Get-Content (Join-Path $path13 'inputs.sha256')){
    $digest,$name=$line -split '\s+',2
    $path=Join-Path $(if($name -eq 'history.csv'){$path12}else{$path13}) $name
    if((Get-FileHash -LiteralPath $path).Hash -ne $digest){throw "Changed input $name"}
    $files[$name]=$path
}
if($files.Count -ne 4){throw 'Unexpected input set'}
$connection=[System.Data.SqlClient.SqlConnection]::new('Server=.\SQLEXPRESS;Database=tempdb;Integrated Security=True;Pooling=False;Application Name=Sigma-SC12-Subset')
try {
    $connection.Open()
    if($connection.Database -ne 'tempdb' -or $connection.DataSource -ne '.\SQLEXPRESS'){throw 'Wrong local target'}
    $cmd=$connection.CreateCommand()
    foreach($name in 'history','periods','months'){
        $inputRows=@(Import-Csv -LiteralPath $files["$name.csv"])
        $p=$cmd.Parameters.Add('@'+$name,[System.Data.SqlDbType]::NVarChar,-1)
        $p.Value=ConvertTo-Json -InputObject $inputRows -Compress
    }
    $cmd.CommandText=@'
SET XACT_ABORT ON;
SET NOCOUNT ON;
IF DB_NAME()<>'tempdb' THROW 50000,'Unexpected database',1;
SELECT h.item,h.kind,h.doc,h.line,h.effectiveAt,h.delta,h.job,
    TRY_CONVERT(int,NULLIF(h.branch,'')) AS branch,TRY_CONVERT(int,NULLIF(h.jobBranch,'')) AS jobBranch,
    CASE WHEN f.Status='Open' AND m.Status='Open' THEN 1 ELSE 0 END AS editable
INTO #history
FROM OPENJSON(@history) WITH (item int,kind varchar(10),doc int,line int,effectiveAt datetime2(7),
    delta bigint,job int,branch varchar(10),jobBranch varchar(10)) h
JOIN OPENJSON(@periods) WITH (Status varchar(10),starts date,ends date) f ON CAST(h.effectiveAt AS date) BETWEEN f.starts AND f.ends
JOIN OPENJSON(@months) WITH ([Year] int,[Month] int,Status varchar(10)) m ON YEAR(h.effectiveAt)=m.[Year] AND MONTH(h.effectiveAt)=m.[Month];
IF (SELECT COUNT(*) FROM #history)<>20 OR (SELECT COUNT(*) FROM #history WHERE branch IS NULL AND editable=0)<>15
    THROW 50001,'Mismatch in captured scope',1;
SELECT *,CASE WHEN kind='ISSUE' AND doc=7 AND line=13 AND item=5 THEN 1
              WHEN kind='RETURN' AND doc=3 AND line=10 AND item=2 THEN 2
              WHEN kind='ISSUE' AND doc=8 AND line=14 AND item=2 THEN 4 END flag
INTO #candidate FROM #history WHERE branch IS NULL AND editable=1;
IF (SELECT COUNT(DISTINCT flag) FROM #candidate)<>3 OR (SELECT COUNT(*) FROM #candidate)<>3
    OR EXISTS(SELECT 1 FROM #candidate WHERE ISNULL(jobBranch,-1)<>2)
    THROW 50002,'Unexpected candidate set',1;
SELECT * INTO #original FROM #history;
CREATE TABLE #outcomes (mask int, targetLines int, branch2Item2 bigint, branch2Item5 bigint,
  minimumItem2 bigint, minimumItem5 bigint, unmatchedReturnLines int, eligible bit);
DECLARE @mask int=1;
WHILE @mask<=7
BEGIN
    BEGIN TRANSACTION;
    UPDATE h SET branch=2 FROM #history h JOIN #candidate c
      ON c.kind=h.kind AND c.doc=h.doc AND c.line=h.line
    WHERE h.branch IS NULL AND h.editable=1 AND (@mask & c.flag)<>0;
    DECLARE @targets int=@@ROWCOUNT;
    IF @targets<>(SELECT COUNT(*) FROM #candidate WHERE (@mask & flag)<>0)
       OR EXISTS(SELECT * FROM #original WHERE editable=0 OR branch IS NOT NULL EXCEPT SELECT * FROM #history)
       THROW 50003,'Changed rows outside open trial selection',1;
    DECLARE @unmatched int=(SELECT COUNT(*) FROM #history r
        WHERE r.kind='RETURN' AND r.branch=2 AND r.item IN (2,5)
        AND NOT EXISTS(SELECT 1 FROM #history i WHERE i.kind='ISSUE' AND i.item=r.item
           AND i.job=r.job AND i.branch=r.branch AND i.effectiveAt<=r.effectiveAt));
    DECLARE @min2 bigint,@min5 bigint,@end2 bigint,@end5 bigint;
    ;WITH effects AS (
        SELECT item,effectiveAt,SUM(delta) delta FROM #history WHERE branch=2 AND item IN (2,5) GROUP BY item,effectiveAt
    ), runs AS (
        SELECT item,delta,SUM(delta) OVER(PARTITION BY item ORDER BY effectiveAt ROWS UNBOUNDED PRECEDING) balance FROM effects
    )
    SELECT @min2=COALESCE(MIN(CASE WHEN item=2 THEN balance END),0),
           @min5=COALESCE(MIN(CASE WHEN item=5 THEN balance END),0),
           @end2=COALESCE(SUM(CASE WHEN item=2 THEN delta END),0),
           @end5=COALESCE(SUM(CASE WHEN item=5 THEN delta END),0) FROM runs;
    ROLLBACK TRANSACTION;
    IF EXISTS(SELECT * FROM #history EXCEPT SELECT * FROM #original)
       OR EXISTS(SELECT * FROM #original EXCEPT SELECT * FROM #history)
       OR (SELECT COUNT(*) FROM #history)<>20 OR @@TRANCOUNT<>0 THROW 50004,'Rollback mismatch',1;
    INSERT #outcomes VALUES(@mask,@targets,@end2,@end5,@min2,@min5,@unmatched,
        CASE WHEN @min2>=0 AND @min5>=0 AND @unmatched=0 THEN 1 ELSE 0 END);
    SET @mask+=1;
END;
IF EXISTS(SELECT 1 FROM #outcomes WHERE eligible=1) OR (SELECT COUNT(*) FROM #outcomes)<>7
    THROW 50005,'Recheck eligibility before any correction',1;
SELECT * FROM #outcomes ORDER BY mask;
SELECT COUNT(*) AS originalLines,COUNT(CASE WHEN branch IS NULL THEN 1 END) AS stillUnassigned,@@TRANCOUNT AS openTransactions FROM #history;
'@
    $ds=[System.Data.DataSet]::new()
    $adapter=[System.Data.SqlClient.SqlDataAdapter]::new($cmd)
    [void]$adapter.Fill($ds)
    $out=Join-Path $PSScriptRoot 'branch-subsets.csv'
    $csv=@($ds.Tables[0] | ConvertTo-Csv -UseQuotes AsNeeded)
    if($WriteEvidence){[IO.File]::WriteAllLines($out,[string[]]$csv,[Text.UTF8Encoding]::new($false))}
    if(($csv -join "`n") -cne ([IO.File]::ReadAllLines($out) -join "`n")){throw 'Evidence mismatch'}
    $csv
    $ds.Tables[1] | ConvertTo-Csv -UseQuotes AsNeeded
} finally { $connection.Dispose() }
