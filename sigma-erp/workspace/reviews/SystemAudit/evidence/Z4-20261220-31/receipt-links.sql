-- SC12: read only, after validating the operations trial. Compare references without exporting their text.
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
IF @tenant<>1007 OR @tenant IS NULL THROW 50001,'Trial tenant mismatch',1;
WITH receipts AS (
 SELECT h.Id doc, d.Id line, h.SupplierId, h.BranchId, h.JobId, h.CurrencyId,
        h.SupplierBillNo, h.SupplierBillDate, h.LPONo, h.Date, h.CreatedAt, h.GRNType,
        d.ItemId, d.AssetTypeId, d.PurchaseOrderId, d.PurchaseOrderDetailId,
        d.UnitsOfMeasuresId, d.QuantityReceived, d.UnitPrice, d.Amount, d.Tax
 FROM dbo.GoodsReceivedNote h JOIN dbo.GoodsReceivedNoteDetail d
   ON d.SubscriptionId=h.SubscriptionId AND d.GoodsReceivedNoteId=h.Id
 WHERE h.SubscriptionId=@tenant AND h.Id IN (6,7) AND d.ItemId=4 AND h.IsVoided=0
   AND ISNULL(h.IsDeleted,0)=0 AND ISNULL(d.IsDeleted,0)=0
   AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0)
)
SELECT a.doc firstDoc,b.doc secondDoc,DATEDIFF_BIG(microsecond,a.CreatedAt,b.CreatedAt) elapsedUs,
 CASE WHEN a.SupplierId=b.SupplierId THEN 1 ELSE 0 END sameSupplier,
 CASE WHEN a.BranchId=b.BranchId THEN 1 ELSE 0 END sameBranch,
 CASE WHEN a.JobId=b.JobId THEN 1 ELSE 0 END sameJob,
 CASE WHEN a.CurrencyId=b.CurrencyId THEN 1 WHEN a.CurrencyId IS NULL OR b.CurrencyId IS NULL THEN NULL ELSE 0 END sameCurrency,
 CASE WHEN a.GRNType=b.GRNType THEN 1 ELSE 0 END sameType,
 CASE WHEN a.Date=b.Date THEN 1 WHEN a.Date IS NULL OR b.Date IS NULL THEN NULL ELSE 0 END sameDocumentTime,
 CASE WHEN NULLIF(LTRIM(RTRIM(a.SupplierBillNo)),'')=LTRIM(RTRIM(b.SupplierBillNo)) THEN 1 ELSE 0 END sameNonemptyBillNo,
 DATEDIFF(day,a.SupplierBillDate,b.SupplierBillDate) billDayDifference,
 CASE WHEN NULLIF(LTRIM(RTRIM(a.LPONo)),'')=LTRIM(RTRIM(b.LPONo)) THEN 1 ELSE 0 END sameNonemptyLpo,
 CASE WHEN a.QuantityReceived=b.QuantityReceived AND a.UnitPrice=b.UnitPrice AND a.Amount=b.Amount
   AND a.Tax=b.Tax AND a.UnitsOfMeasuresId=b.UnitsOfMeasuresId THEN 1 ELSE 0 END sameLineEconomics
FROM receipts a CROSS JOIN receipts b WHERE a.doc=6 AND b.doc=7;

SELECT h.Id doc,d.Id line,d.PurchaseOrderId orderId,d.PurchaseOrderDetailId orderLine,
 d.QuantityReceived qty,d.UnitsOfMeasuresId unitId,d.UnitPrice price,d.Amount net,d.Tax tax,
 CASE WHEN NULLIF(LTRIM(RTRIM(h.LPONo)),'') IS NULL THEN 0 ELSE 1 END hasLpo,
 po.candidateLines,po.matchingSupplierLines,po.matchingLpoLines,po.sameSupplierUnitPriceLines,
 bills.linkedLines,bills.sameSupplierBillLines,issues.linkedIssues
FROM dbo.GoodsReceivedNote h JOIN dbo.GoodsReceivedNoteDetail d
 ON d.SubscriptionId=h.SubscriptionId AND d.GoodsReceivedNoteId=h.Id
OUTER APPLY (
 SELECT COUNT(*) candidateLines,COUNT(matches.supplierMatch) matchingSupplierLines,
 COUNT(matches.lpoMatch) matchingLpoLines,COUNT(matches.economicMatch) sameSupplierUnitPriceLines
 FROM dbo.PurchaseOrder p JOIN dbo.PurchaseOrderDetail l ON p.Id=l.PurchaseOrderId AND p.SubscriptionId=l.SubscriptionId
 CROSS APPLY (SELECT CASE WHEN p.SupplierId=h.SupplierId THEN 1 END supplierMatch,
   CASE WHEN p.SupplierId=h.SupplierId AND p.No=h.LPONo AND NULLIF(LTRIM(RTRIM(h.LPONo)),'') IS NOT NULL
     AND (l.AssetTypeId=d.AssetTypeId OR l.AssetTypeId IS NULL AND d.AssetTypeId IS NULL) THEN 1 END lpoMatch,
   CASE WHEN p.SupplierId=h.SupplierId AND l.UnitsOfMeasuresId=d.UnitsOfMeasuresId AND l.UnitPrice=d.UnitPrice THEN 1 END economicMatch
 ) matches
 WHERE p.SubscriptionId=@tenant AND ISNULL(p.IsDeleted,0)=0 AND ISNULL(l.IsDeleted,0)=0 AND l.ItemId=d.ItemId
) po
OUTER APPLY (
 SELECT COUNT(matches.sourceMatch) linkedLines,COUNT(matches.billMatch) sameSupplierBillLines
 FROM dbo.Bill b JOIN dbo.BillDetail bl ON b.SubscriptionId=bl.SubscriptionId AND b.Id=bl.BillId
 CROSS APPLY (SELECT CASE WHEN bl.GoodsReceivedNoteId=h.Id OR bl.GoodsReceivedNoteDetailId=d.Id THEN 1 END sourceMatch,
   CASE WHEN bl.ItemId=d.ItemId AND b.SupplierId=h.SupplierId AND b.SupplierBillNo=h.SupplierBillNo
   AND NULLIF(LTRIM(RTRIM(h.SupplierBillNo)),'') IS NOT NULL THEN 1 END billMatch
 ) matches
 WHERE b.SubscriptionId=@tenant AND b.IsVoided=0 AND ISNULL(b.IsDeleted,0)=0 AND ISNULL(bl.IsDeleted,0)=0
) bills
OUTER APPLY (
 SELECT COUNT(*) linkedIssues FROM dbo.ItemIssue i JOIN dbo.ItemIssueItem l ON i.Id=l.ItemIssueId AND i.SubscriptionId=l.SubscriptionId
 WHERE i.SubscriptionId=@tenant AND ISNULL(i.IsDeleted,0)=0 AND ISNULL(l.IsDeleted,0)=0 AND i.IsVoided=0
 AND (l.GoodsReceivedNoteId=h.Id OR l.GoodsReceivedNoteDetailId=d.Id)
) issues
WHERE h.SubscriptionId=@tenant AND h.Id IN (6,7) AND d.ItemId=4 AND h.IsVoided=0
 AND ISNULL(h.IsDeleted,0)=0 AND ISNULL(d.IsDeleted,0)=0 AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0)
ORDER BY h.Id,d.Id;
