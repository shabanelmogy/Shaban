-- Trial operations only. Aggregates and anomalies, no document or actor data.
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
WITH counts AS (
 SELECT 'TripBooking' AS entity, COUNT_BIG(*) AS records FROM dbo.[TripBooking] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'LimousineInvoiceTrip' AS entity, COUNT_BIG(*) AS records FROM dbo.[LimousineInvoiceTrip] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'TransportationAgreement' AS entity, COUNT_BIG(*) AS records FROM dbo.[TransportationAgreement] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'TransportationAgreementItem' AS entity, COUNT_BIG(*) AS records FROM dbo.[TransportationAgreementItem] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'EquipmentMasterAgreement' AS entity, COUNT_BIG(*) AS records FROM dbo.[EquipmentMasterAgreement] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'DeliveryNote' AS entity, COUNT_BIG(*) AS records FROM dbo.[DeliveryNote] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'TimeSheet' AS entity, COUNT_BIG(*) AS records FROM dbo.[TimeSheet] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'Asset' AS entity, COUNT_BIG(*) AS records FROM dbo.[Asset] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'DepreciationEntry' AS entity, COUNT_BIG(*) AS records FROM dbo.[DepreciationEntry] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'SalesAgreement' AS entity, COUNT_BIG(*) AS records FROM dbo.[SalesAgreement] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'SalesAgreementInvoice' AS entity, COUNT_BIG(*) AS records FROM dbo.[SalesAgreementInvoice] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'SalesAgreementInvoiceAllocation' AS entity, COUNT_BIG(*) AS records FROM dbo.[SalesAgreementInvoiceAllocation] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 UNION ALL
 SELECT 'LimousineInvoice',COUNT_BIG(*) FROM dbo.[LimousineInvoice] i JOIN dbo.InvoiceBase b ON b.Id=i.Id WHERE b.SubscriptionId=@tenant AND ISNULL(b.IsDeleted,0)=0
 UNION ALL
 SELECT 'TransportationInvoice',COUNT_BIG(*) FROM dbo.[TransportationInvoice] i JOIN dbo.InvoiceBase b ON b.Id=i.Id WHERE b.SubscriptionId=@tenant AND ISNULL(b.IsDeleted,0)=0
 UNION ALL
 SELECT 'EquipmentRentalInvoice',COUNT_BIG(*) FROM dbo.[EquipmentRentalInvoice] i JOIN dbo.InvoiceBase b ON b.Id=i.Id WHERE b.SubscriptionId=@tenant AND ISNULL(b.IsDeleted,0)=0
)
SELECT entity,records FROM counts ORDER BY entity;
SELECT t.Status AS tripState,COUNT(*) AS trips,COUNT(CASE WHEN t.BranchId IS NULL THEN 1 END) AS missingBranch,
 COUNT(CASE WHEN t.Charges+t.Tax-t.Discount>0 THEN 1 END) AS positiveGross
FROM dbo.TripBooking t WHERE t.SubscriptionId=@tenant AND ISNULL(t.IsDeleted,0)=0 GROUP BY t.Status ORDER BY t.Status;
SELECT COUNT(*) AS agreements,
 COUNT(CASE WHEN BillingBranchId IS NULL THEN 1 END) AS missingBillingBranch,
 COUNT(CASE WHEN BillingVerifiedFrom IS NULL THEN 1 END) AS missingVerifiedStart,
 COUNT(CASE WHEN RatePerMonth<=0 THEN 1 END) AS nonpositiveMonthlyRate
FROM dbo.TransportationAgreement WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0;
SELECT COUNT(*) AS sheets,COUNT(CASE WHEN ApprovalStatus=0 THEN 1 END) AS approved,
 COUNT(CASE WHEN EquipmentRentalInvoiceId IS NOT NULL AND ApprovalStatus<>0 THEN 1 END) AS linkedWithoutApproval,
 COUNT(CASE WHEN HoursToInvoice<0 THEN 1 END) AS negativeHours
FROM dbo.TimeSheet WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0;
SELECT COUNT(*) AS installments,COUNT(CASE WHEN a.Id IS NULL THEN 1 END) AS missingAsset,
 COUNT(CASE WHEN j.Id IS NULL OR j.IsPosted<>1 OR j.IsVoided=1 OR j.ApprovalStatus<>0 THEN 1 END) AS checkJournal,
 COUNT(CASE WHEN e.CurrentDepreciation<0 OR e.BookValue<0 THEN 1 END) AS negativeValues
FROM dbo.DepreciationEntry e
LEFT JOIN dbo.Asset a ON a.Id=e.AssetId AND a.SubscriptionId=e.SubscriptionId AND ISNULL(a.IsDeleted,0)=0
LEFT JOIN dbo.JournalVoucher j ON j.Id=e.JournalVoucherId AND j.SubscriptionId=e.SubscriptionId AND ISNULL(j.IsDeleted,0)=0
WHERE e.SubscriptionId=@tenant AND ISNULL(e.IsDeleted,0)=0;
SELECT COUNT(*) AS duplicatePeriods FROM (
 SELECT AssetId,Period FROM dbo.DepreciationEntry WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0
 GROUP BY AssetId,Period HAVING COUNT(*)>1
) duplicates;
SELECT COUNT(*) AS equipmentInvoices,COUNT(d.Id) AS deliveryMatches,
 COUNT(CASE WHEN e.DeliveryNoteId IS NULL THEN 1 END) AS noDeliveryId,
 COUNT(CASE WHEN e.BilledQuantity IS NULL OR e.BilledQuantity<=0 THEN 1 END) AS noPositiveQuantity,
 COUNT(CASE WHEN b.JournalVoucherId IS NOT NULL THEN 1 END) AS withJournal
FROM dbo.EquipmentRentalInvoice e JOIN dbo.InvoiceBase b ON b.Id=e.Id
LEFT JOIN dbo.DeliveryNote d ON d.Id=e.DeliveryNoteId AND d.SubscriptionId=b.SubscriptionId AND ISNULL(d.IsDeleted,0)=0
WHERE b.SubscriptionId=@tenant AND ISNULL(b.IsDeleted,0)=0;
WITH links AS (
 SELECT i.Id, b.BranchId, b.JournalVoucherId, i.TripNo, COUNT(l.Id) AS lineCount
 FROM dbo.LimousineInvoice i JOIN dbo.InvoiceBase b ON b.Id=i.Id
 LEFT JOIN dbo.LimousineInvoiceTrip l ON l.InvoiceId=i.Id AND l.SubscriptionId=b.SubscriptionId AND ISNULL(l.IsDeleted,0)=0
 WHERE b.SubscriptionId=@tenant AND ISNULL(b.IsDeleted,0)=0 GROUP BY i.Id,b.BranchId,b.JournalVoucherId,i.TripNo
)
SELECT COUNT(*) AS limoInvoices,COUNT(CASE WHEN lineCount>0 THEN 1 END) AS withLines,
 COUNT(CASE WHEN lineCount=0 AND matches.n=1 THEN 1 END) AS singleHeaderMatch,
 COUNT(CASE WHEN lineCount=0 AND matches.n<>1 THEN 1 END) AS unresolvedHeader,
 COUNT(JournalVoucherId) AS withJournal
FROM links l OUTER APPLY(SELECT COUNT(*) AS n FROM dbo.TripBooking t WHERE t.SubscriptionId=@tenant AND ISNULL(t.IsDeleted,0)=0
 AND t.No=l.TripNo AND NULLIF(LTRIM(RTRIM(t.No)),'') IS NOT NULL) matches;
SELECT COUNT(*) AS salesLinks,COUNT(CASE WHEN x.n=0 THEN 1 END) AS noAllocationRows,
 COUNT(CASE WHEN x.n>0 AND x.total<>i.TotalAmount THEN 1 END) AS checkAllocatedTotal
FROM dbo.SalesAgreementInvoice i OUTER APPLY(SELECT COUNT(*) AS n,SUM(a.TotalAmount) AS total
 FROM dbo.SalesAgreementInvoiceAllocation a WHERE a.SalesAgreementInvoiceId=i.Id AND a.SubscriptionId=i.SubscriptionId AND ISNULL(a.IsDeleted,0)=0) x
WHERE i.SubscriptionId=@tenant AND ISNULL(i.IsDeleted,0)=0;
