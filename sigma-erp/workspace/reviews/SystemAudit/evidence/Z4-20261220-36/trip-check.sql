SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
SELECT COUNT(*) AS activeTrips, COUNT(CASE WHEN BranchId IS NULL THEN 1 END) AS missingBranch,
 COUNT(CASE WHEN BranchId IS NULL AND YEAR(PickUpDateAndTime)=2025 THEN 1 END) AS missingInClosedYear,
 COUNT(CASE WHEN BranchId IS NULL AND YEAR(PickUpDateAndTime)=2026 THEN 1 END) AS missingInOpenYear
FROM dbo.TripBooking WHERE SubscriptionId=@tenant AND IsDeleted=0;
SELECT COUNT(*) AS trips,COUNT(DISTINCT t.VehicleId) AS vehicles,COUNT(v.Id) AS matchingCars,
 COUNT(CASE WHEN t.BranchId=2 AND t.Status=0 AND t.Invoiced=0 AND t.ExternalVehicle=0 AND t.DriverId IS NULL THEN 1 END) AS unbilledNew,
 COUNT(CASE WHEN t.PickUpDateAndTime<t.DropOffDateAndTime AND t.CreatedAt<t.PickUpDateAndTime AND DATEPART(month,t.PickUpDateAndTime)=7 AND YEAR(t.PickUpDateAndTime)=2026 THEN 1 END) AS validDates,
 SUM(t.Charges) AS charges,SUM(t.Tax) AS tax,SUM(t.Charges-t.Discount+t.Tax) AS gross,
 COUNT(CASE WHEN t.Tax=ROUND(t.Charges*0.05,2) THEN 1 END) AS taxMatched
FROM dbo.TripBooking t LEFT JOIN dbo.Vehicle v ON v.SubscriptionId=t.SubscriptionId AND v.Id=t.VehicleId AND v.VehicleTypeId=t.VehicleTypeId AND v.BranchId=t.BranchId AND v.IsActive=1 AND v.IsDeleted=0
WHERE t.SubscriptionId=@tenant AND t.Id BETWEEN 51 AND 54 AND t.IsDeleted=0;
SELECT COUNT(*) AS overlappingVehicles FROM dbo.TripBooking t JOIN dbo.TripBooking x ON x.VehicleId=t.VehicleId AND x.Id<>t.Id AND x.IsDeleted=0 AND x.PickUpDateAndTime<t.DropOffDateAndTime AND x.DropOffDateAndTime>t.PickUpDateAndTime WHERE t.SubscriptionId=@tenant AND t.Id BETWEEN 51 AND 54;
SELECT COUNT(*) AS linkedTrips FROM dbo.TripBooking t WHERE t.SubscriptionId=@tenant AND t.Id BETWEEN 51 AND 54
 AND (EXISTS (SELECT 1 FROM dbo.LimousineInvoiceTrip l WHERE l.TripBookingId=t.Id OR (l.SubscriptionId=@tenant AND l.TripNo=t.No))
 OR EXISTS (SELECT 1 FROM dbo.LimousineInvoice i JOIN dbo.InvoiceBase b ON b.Id=i.Id WHERE i.TripNo=t.No AND b.SubscriptionId=@tenant)
 OR EXISTS (SELECT 1 FROM dbo.TripBookingHistory h WHERE h.TripBookingId=t.Id) OR EXISTS(SELECT 1 FROM dbo.CustomerDocument d WHERE d.TripBookingId=t.Id));
