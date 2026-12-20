SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
SELECT COUNT(*) AS agreements,COUNT(CASE WHEN BillingBranchId IS NULL AND BillingVerifiedFrom IS NULL THEN 1 END) AS bothMissing,
 COUNT(CASE WHEN BillingBranchId IS NULL AND BillingVerifiedFrom IS NULL AND IsClosed=1 THEN 1 END) AS missingClosed,
 COUNT(CASE WHEN (BillingBranchId IS NULL AND BillingVerifiedFrom IS NOT NULL) OR (BillingBranchId IS NOT NULL AND BillingVerifiedFrom IS NULL) THEN 1 END) AS onlyOneMissing,
 COUNT(CASE WHEN BillingVerifiedFrom<CONVERT(date,StartDate) OR BillingEndDate<BillingVerifiedFrom THEN 1 END) AS dateExceptions
FROM dbo.TransportationAgreement WHERE SubscriptionId=@tenant AND IsDeleted=0;
WITH equipment AS (
SELECT b.Id,b.BranchId,b.FromDate,b.ToDate,b.Amount,b.Tax,b.TotalAmount,b.CustomerId,e.BillingUnit,e.BilledQuantity,e.ContractRate,e.DeliveryNoteId,
 d.CustomerId AS deliveryCustomer,d.BranchId AS deliveryBranch,d.InvoicingStartDate,d.ReturnDate,
 MAX(b.ToDate) OVER(PARTITION BY e.DeliveryNoteId ORDER BY b.FromDate,b.Id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS priorEnd
FROM dbo.EquipmentRentalInvoice e JOIN dbo.InvoiceBase b ON b.Id=e.Id JOIN dbo.DeliveryNote d ON d.Id=e.DeliveryNoteId AND d.SubscriptionId=b.SubscriptionId AND d.IsDeleted=0
WHERE b.SubscriptionId=@tenant AND b.IsDeleted=0)
SELECT BillingUnit,COUNT(*) AS drafts,COUNT(CASE WHEN priorEnd>=FromDate THEN 1 END) AS overlappingPeriods,
 COUNT(CASE WHEN FromDate>ToDate OR FromDate<InvoicingStartDate OR ToDate>ReturnDate THEN 1 END) AS dateExceptions,
 COUNT(CASE WHEN CustomerId<>deliveryCustomer OR BranchId<>deliveryBranch THEN 1 END) AS sourceMismatch,
 COUNT(CASE WHEN Amount+Tax<>TotalAmount OR TotalAmount<=0 THEN 1 END) AS amountExceptions
FROM equipment GROUP BY BillingUnit;
WITH billed AS (
 SELECT b.Id,b.CustomerId,b.BranchId,b.TotalAmount,COALESCE(l.TotalAmount,b.TotalAmount) AS part,t.Id AS tripId,t.Status,t.Charges+t.Tax-t.Discount AS fare,
 t.BranchId AS tripBranch,t.CustomerId AS tripCustomer,t.Invoiced
 FROM dbo.LimousineInvoice i JOIN dbo.InvoiceBase b ON b.Id=i.Id
 LEFT JOIN dbo.LimousineInvoiceTrip l ON l.InvoiceId=b.Id AND l.SubscriptionId=@tenant AND l.IsDeleted=0
 LEFT JOIN dbo.TripBooking t ON t.SubscriptionId=@tenant AND t.IsDeleted=0 AND (l.TripBookingId=t.Id OR (l.Id IS NULL AND t.No=i.TripNo))
 WHERE b.SubscriptionId=@tenant AND b.IsDeleted=0
), byTrip AS (
 SELECT tripId,Status,tripBranch,fare,Invoiced,COUNT(*) AS parts,SUM(part) AS total,
 MAX(CASE WHEN BranchId<>tripBranch OR CustomerId<>tripCustomer THEN 1 ELSE 0 END) AS sourceMismatch FROM billed GROUP BY tripId,Status,tripBranch,fare,Invoiced
)
SELECT Status,COUNT(*) AS trips,SUM(parts) AS billedParts,COUNT(CASE WHEN tripBranch IS NULL THEN 1 END) AS branchMissing,
 SUM(sourceMismatch) AS sourceMismatches,COUNT(CASE WHEN total>fare THEN 1 END) AS aboveFare,
 COUNT(CASE WHEN total=fare AND total>0 THEN 1 END) AS positiveFullyBilled,COUNT(CASE WHEN fare=0 AND total=0 THEN 1 END) AS zeroPairs,COUNT(CASE WHEN total<fare THEN 1 END) AS partialBills,
 COUNT(CASE WHEN fare>0 AND ((total>=fare AND Invoiced=0) OR (total<fare AND Invoiced=1)) THEN 1 END) AS positiveFlagMismatch
FROM byTrip GROUP BY Status;
SELECT COUNT(*) AS links,COUNT(b.Id) AS liveInvoices,COUNT(a.Id) AS liveAgreements,
 COUNT(CASE WHEN i.NetAmount+i.Tax<>i.TotalAmount OR i.TotalAmount<>b.TotalAmount THEN 1 END) AS totalDifferences,
 COUNT(CASE WHEN a.CustomerId<>b.CustomerId THEN 1 END) AS differentCustomers
FROM dbo.SalesAgreementInvoice i
LEFT JOIN dbo.SalesAgreement a ON a.Id=i.SalesAgreementId AND a.SubscriptionId=@tenant AND a.IsDeleted=0
LEFT JOIN dbo.InvoiceBase b ON b.Id=i.MiscellaneousInvoiceId AND b.SubscriptionId=@tenant AND b.IsDeleted=0
WHERE i.SubscriptionId=@tenant AND i.IsDeleted=0;
