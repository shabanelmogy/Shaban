SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
SELECT t.Name AS className,t.Detail AS classDetail,r.Name AS tariffName,
 (SELECT COUNT(*) FROM dbo.Vehicle v WHERE v.VehicleTypeId=t.Id AND v.SubscriptionId=@tenant AND v.IsDeleted=0) AS activeCards,
 (SELECT COUNT(*) FROM dbo.Booking b WHERE b.VehicleTypeId=t.Id AND b.SubscriptionId=@tenant AND b.IsDeleted=0) AS bookings,
 (SELECT COUNT(*) FROM dbo.TariffRentalRate rt WHERE rt.TariffId=r.Id AND rt.SubscriptionId=@tenant AND rt.IsDeleted=0) AS rates
FROM dbo.VehicleType t JOIN dbo.Tariff r ON r.SubscriptionId=t.SubscriptionId AND r.VehicleTypeId=t.Id
WHERE t.SubscriptionId=@tenant AND t.Id=42 AND r.Id=12 AND t.IsDeleted=0 AND r.IsDeleted=0;
SELECT COUNT(*) AS remainingClassMarkers FROM dbo.VehicleType WHERE SubscriptionId=@tenant AND IsDeleted=0
 AND (Name LIKE '%Demo%' OR Detail LIKE '%demonstration%' OR Name LIKE '%TEST%' OR Name LIKE '%string%');
