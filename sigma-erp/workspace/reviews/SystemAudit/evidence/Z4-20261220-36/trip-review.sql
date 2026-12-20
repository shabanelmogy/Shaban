SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
SELECT YEAR(t.PickUpDateAndTime) AS yr,t.Status,COUNT(*) AS missingBranch,COUNT(t.VehicleId) AS vehicleLinks,COUNT(t.DriverId) AS drivers,COUNT(CASE WHEN t.ExternalVehicle=1 THEN 1 END) AS externalVehicles,
 COUNT(CASE WHEN t.Charges+t.Tax-t.Discount<=0 THEN 1 END) AS nonPositive, COUNT(CASE WHEN t.DropOffDateAndTime<t.PickUpDateAndTime THEN 1 END) AS reversedTime,
 COUNT(CASE WHEN t.CustomerId IS NULL THEN 1 END) AS missingCustomer,COUNT(CASE WHEN t.Invoiced=1 THEN 1 END) AS markedBilled
FROM dbo.TripBooking t WHERE t.SubscriptionId=@tenant AND t.IsDeleted=0 AND t.BranchId IS NULL
 AND NOT EXISTS(SELECT 1 FROM dbo.LimousineInvoice i JOIN dbo.InvoiceBase b ON b.Id=i.Id WHERE b.SubscriptionId=t.SubscriptionId AND b.IsDeleted=0 AND i.TripNo=t.No)
 AND NOT EXISTS(SELECT 1 FROM dbo.LimousineInvoiceTrip l WHERE l.SubscriptionId=t.SubscriptionId AND l.IsDeleted=0 AND l.TripBookingId=t.Id)
GROUP BY YEAR(t.PickUpDateAndTime),t.Status;
SELECT StartDate,EndDate,Status FROM dbo.FiscalYear WHERE SubscriptionId=@tenant AND IsDeleted=0 ORDER BY StartDate;
SELECT OBJECT_NAME(parent_object_id) AS entity,COL_NAME(parent_object_id,parent_column_id) AS fieldName FROM sys.foreign_key_columns WHERE referenced_object_id=OBJECT_ID('dbo.TripBooking') ORDER BY 1;
