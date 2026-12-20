-- Read-only recheck of trial vehicle display values. Counts only.
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
WITH fleet AS (
 SELECT v.Id,v.PlateNo,v.FleetNo,v.No,v.Year,v.IsActive,v.CustomFiled1,
   m.Name make,d.Name model,t.Name vehicleType,b.Id liveBranch,
   CASE WHEN v.Id IN (5,6,7,13,14,16,17,18) THEN 0 ELSE 1 END changed
 FROM dbo.Vehicle v
 LEFT JOIN dbo.CarMake m ON m.SubscriptionId=v.SubscriptionId AND m.Id=v.CarMakeId AND m.IsDeleted=0
 LEFT JOIN dbo.CarModel d ON d.SubscriptionId=v.SubscriptionId AND d.Id=v.CarModelId AND d.MakeId=m.Id AND d.IsDeleted=0
 LEFT JOIN dbo.VehicleType t ON t.SubscriptionId=v.SubscriptionId AND t.Id=v.VehicleTypeId AND t.IsDeleted=0
 LEFT JOIN dbo.Branch b ON b.SubscriptionId=v.SubscriptionId AND b.Id=v.BranchId AND b.IsDeleted=0 AND b.IsActive=1
 WHERE v.SubscriptionId=@tenant AND v.IsDeleted=0
)
SELECT COUNT(*) AS cards,SUM(CAST(IsActive AS int)) AS active,COUNT(DISTINCT PlateNo) AS plates,
 COUNT(DISTINCT FleetNo) AS fleetNumbers,COUNT(DISTINCT CONCAT(PlateNo,' (',make,' ',model,')')) AS displays,
 SUM(CASE WHEN NULLIF(make,'') IS NOT NULL AND NULLIF(model,'') IS NOT NULL AND NULLIF(vehicleType,'') IS NOT NULL THEN 1 ELSE 0 END) AS validModels,
 SUM(CASE WHEN changed=1 AND FleetNo=CONCAT('FL-',1000+Id) THEN 1 ELSE 0 END) AS fleetFormatted,
 SUM(CASE WHEN changed=1 AND Id<>282 AND PlateNo LIKE 'DXB-[A-Z]-[0-9][0-9][0-9][0-9][0-9]' THEN 1 ELSE 0 END) AS plateFormatted,
 SUM(CASE WHEN No=CONCAT('VEH-',RIGHT(CONCAT('0000',Id),4)) THEN 1 ELSE 0 END) AS cardCodes,
 SUM(CASE WHEN Id IN (3,4,8,10,284) AND CustomFiled1 IS NULL THEN 1 ELSE 0 END) AS cleared,
 SUM(CASE WHEN PlateNo LIKE '%TEST%' OR PlateNo LIKE '%DEMO%' OR PlateNo LIKE '%string%' OR FleetNo LIKE '%SIGMA%' OR No LIKE '%DEMO%' THEN 1 ELSE 0 END) AS markers,
 COUNT(*)-COUNT(Year) AS missingYear,COUNT(*)-COUNT(liveBranch) AS branchReview
FROM fleet;
SELECT COUNT(*) AS rentalLines,COUNT(v.Id) AS matchingPlate,COUNT(i.Id) AS matchingInvoice
FROM dbo.RentalInvoiceItem r
LEFT JOIN dbo.Vehicle v ON v.SubscriptionId=r.SubscriptionId AND v.IsDeleted=0 AND v.Id=r.VehicleId AND v.PlateNo=r.PlateNo
LEFT JOIN dbo.InvoiceBase b ON b.SubscriptionId=r.SubscriptionId AND b.IsDeleted=0 AND b.Id=r.InvoiceId
LEFT JOIN dbo.Invoice i ON i.Id=b.Id AND i.PlateNo=r.PlateNo
WHERE r.SubscriptionId=@tenant AND r.IsDeleted=0;
SELECT COUNT(*) AS labels,COUNT(v.Id) AS matched,COUNT(CASE WHEN v.BranchId=q.BranchId THEN 1 END) AS sameBranch
FROM dbo.VehicleQRLabel q
LEFT JOIN dbo.Vehicle v ON v.SubscriptionId=q.SubscriptionId AND v.IsDeleted=0 AND v.PlateNo=q.PlateNo
 AND q.ModelYear=CONVERT(nvarchar(10),v.Year)
 AND EXISTS(SELECT 1 FROM dbo.CarMake m JOIN dbo.CarModel d ON d.MakeId=m.Id AND d.SubscriptionId=m.SubscriptionId
 WHERE m.Id=v.CarMakeId AND d.Id=v.CarModelId AND m.SubscriptionId=v.SubscriptionId AND q.MakeAndModel=CONCAT(m.Name,' ',d.Name))
WHERE q.SubscriptionId=@tenant AND q.IsDeleted=0;
