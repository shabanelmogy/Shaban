-- Read-only verification for Z4-20261220-38.
SET NOCOUNT ON;
DECLARE @tenant int=1007;
SELECT COUNT(*) AS total,
 SUM(CASE WHEN No=CONCAT(N'VEH-',RIGHT(CONCAT(N'0000',CONVERT(varchar(10),Id)),4)) THEN 1 ELSE 0 END) AS normalized,
 SUM(CASE WHEN No LIKE N'VEHICLE-%' THEN 1 ELSE 0 END) AS random,
 SUM(CASE WHEN NULLIF(LTRIM(RTRIM(No)),N'') IS NULL THEN 1 ELSE 0 END) AS missing,
 COUNT(DISTINCT No) AS distinctNos
FROM dbo.Vehicle WHERE SubscriptionId=@tenant AND IsDeleted=0;
SELECT COUNT(*) AS qrLabels FROM dbo.VehicleQRLabel WHERE SubscriptionId=@tenant AND IsDeleted=0;
SELECT Id,No,PlateNo,FleetNo,BranchId,CarMakeId,CarModelId,VehicleTypeId,Year
FROM dbo.Vehicle WHERE SubscriptionId=@tenant AND IsDeleted=0 ORDER BY Id;
