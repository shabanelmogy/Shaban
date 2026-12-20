-- Trial 1007 only. Count records independently of the API, without user access assumptions.
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
WITH visits AS (
 SELECT w.VehicleId,w.Id,w.DateOf,v.BranchId,w.BranchId AS movementBranch,
        ROW_NUMBER() OVER(PARTITION BY w.VehicleId ORDER BY w.DateOf DESC,w.Id DESC) AS rn
 FROM dbo.WorkshopMovement w
 JOIN dbo.Vehicle v ON v.Id=w.VehicleId AND v.SubscriptionId=w.SubscriptionId AND v.IsDeleted=0
 WHERE w.SubscriptionId=@tenant AND w.IsDeleted=0 AND v.BranchId=2
)
SELECT COUNT(*) AS movements,COUNT(DISTINCT VehicleId) AS vehicles,
       COUNT(CASE WHEN rn=1 THEN 1 END) AS latestRows,
       COUNT(CASE WHEN movementBranch<>BranchId THEN 1 END) AS differentBranch
FROM visits;
SELECT COUNT(*) AS completeYears, COUNT(DISTINCT v.PlateNo) AS distinctPlates
FROM dbo.Vehicle v
WHERE v.SubscriptionId=@tenant AND v.IsDeleted=0 AND v.[Year] BETWEEN 2000 AND 2027;
SELECT q.Id AS label,v.Id AS vehicle,q.BranchId AS labelBranch,v.BranchId AS vehicleBranch,
 CASE WHEN q.MakeAndModel=CONCAT(m.Name,' ',d.Name) AND q.ModelYear=CONVERT(nvarchar(10),v.Year)
 THEN 1 ELSE 0 END AS matches,CASE WHEN b.Id IS NULL THEN 0 ELSE 1 END AS activeLabelBranch
FROM dbo.VehicleQRLabel q
LEFT JOIN dbo.Vehicle v ON v.SubscriptionId=q.SubscriptionId AND v.PlateNo=q.PlateNo AND v.IsDeleted=0
LEFT JOIN dbo.CarMake m ON m.Id=v.CarMakeId AND m.SubscriptionId=v.SubscriptionId AND m.IsDeleted=0
LEFT JOIN dbo.CarModel d ON d.Id=v.CarModelId AND d.SubscriptionId=v.SubscriptionId AND d.MakeId=m.Id AND d.IsDeleted=0
LEFT JOIN dbo.Branch b ON b.Id=q.BranchId AND b.SubscriptionId=q.SubscriptionId AND b.IsActive=1 AND b.IsDeleted=0
WHERE q.SubscriptionId=@tenant AND q.IsDeleted=0 ORDER BY q.Id;
