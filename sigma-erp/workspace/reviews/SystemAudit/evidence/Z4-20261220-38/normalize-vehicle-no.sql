-- Z4-20261220-38: normalize trial vehicle internal display numbers.
-- Scope: subscription 1007, non-deleted Vehicle rows only. No financial or relationship rows are changed.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
BEGIN TRANSACTION;

DECLARE @tenant int = 1007;
DECLARE @before int = (SELECT COUNT(*) FROM dbo.Vehicle WHERE SubscriptionId=@tenant AND IsDeleted=0);
IF @before <> 78 THROW 51001, 'Vehicle scope changed: expected 78 non-deleted trial vehicles.', 1;

DECLARE @changed TABLE (Id int PRIMARY KEY, OldNo nvarchar(100), NewNo nvarchar(100));
UPDATE v
SET No = CONCAT(N'VEH-', RIGHT(CONCAT(N'0000', CONVERT(varchar(10), v.Id)), 4))
OUTPUT inserted.Id, deleted.No, inserted.No INTO @changed(Id, OldNo, NewNo)
FROM dbo.Vehicle v
WHERE v.SubscriptionId=@tenant AND v.IsDeleted=0
  AND ISNULL(v.No,N'') <> CONCAT(N'VEH-', RIGHT(CONCAT(N'0000', CONVERT(varchar(10), v.Id)), 4));

IF (SELECT COUNT(*) FROM @changed) <> 52 THROW 51002, 'Unexpected vehicle change count.', 1;
IF EXISTS (SELECT 1 FROM @changed WHERE NewNo <> CONCAT(N'VEH-', RIGHT(CONCAT(N'0000', CONVERT(varchar(10), Id)), 4))) THROW 51003, 'Unexpected normalized value.', 1;
IF EXISTS (
    SELECT 1 FROM dbo.Vehicle v
    WHERE v.SubscriptionId=@tenant AND v.IsDeleted=0
      AND v.No <> CONCAT(N'VEH-', RIGHT(CONCAT(N'0000', CONVERT(varchar(10), v.Id)), 4))
) THROW 51004, 'Post-update vehicle values are not normalized.', 1;
IF EXISTS (
    SELECT No FROM dbo.Vehicle
    WHERE SubscriptionId=@tenant AND IsDeleted=0
    GROUP BY No HAVING COUNT(*) > 1
) THROW 51005, 'Duplicate normalized vehicle numbers.', 1;

SELECT Id,OldNo,NewNo FROM @changed ORDER BY Id;
COMMIT TRANSACTION;
SELECT 'COMMITTED' AS Result, @before AS Vehicles, 52 AS Changed;
