-- Read-only companion for the 2026-12-19 SC12 trial evidence.
-- Run only after independently verifying the operations trial target.
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
WITH refs AS (
 SELECT 'PurchaseRequest' AS kind,h.Id AS doc,d.Id AS line,d.ItemId AS item,d.UnitsOfMeasuresId AS unitId,
        h.ApprovalStatus AS approval,CAST(0 AS bit) AS voided
 FROM dbo.PurchaseRequestDetail d JOIN dbo.PurchaseRequest h ON d.PurchaseRequestId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IS NOT NULL
 UNION ALL
 SELECT 'PurchaseOrder' AS kind,h.Id AS doc,d.Id AS line,d.ItemId AS item,d.UnitsOfMeasuresId AS unitId,
        h.ApprovedStatus AS approval,CAST(0 AS bit) AS voided
 FROM dbo.PurchaseOrderDetail d JOIN dbo.PurchaseOrder h ON d.PurchaseOrderId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IS NOT NULL
 UNION ALL
 SELECT 'GoodsReceivedNote' AS kind,h.Id AS doc,d.Id AS line,d.ItemId AS item,d.UnitsOfMeasuresId AS unitId,
        h.ApprovalStatus AS approval,h.IsVoided AS voided
 FROM dbo.GoodsReceivedNoteDetail d JOIN dbo.GoodsReceivedNote h ON d.GoodsReceivedNoteId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IS NOT NULL
 UNION ALL
 SELECT 'Bill' AS kind,h.Id AS doc,d.Id AS line,d.ItemId AS item,d.UnitOfMeasuresId AS unitId,
        h.ApprovalStatus AS approval,h.IsVoided AS voided
 FROM dbo.BillDetail d JOIN dbo.Bill h ON d.BillId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IS NOT NULL
)
SELECT i.Id AS item, i.IsActive AS activeItem,refs.kind,refs.doc,refs.line,refs.unitId,u.IsActive AS activeUnit,refs.approval,refs.voided
FROM dbo.Item i LEFT JOIN refs ON i.Id=refs.item
LEFT JOIN dbo.UnitsOfMeasures u ON u.Id=refs.unitId AND u.SubscriptionId=i.SubscriptionId AND ISNULL(u.IsDeleted,0)=0
WHERE i.SubscriptionId=@tenant AND ISNULL(i.IsDeleted,0)=0 AND i.UnitsOfMeasuresId IS NULL
ORDER BY i.Id,refs.kind,refs.doc,refs.line;
SELECT Id,Status,CONVERT(varchar(10),StartDate,23) starts,CONVERT(varchar(10),EndDate,23) ends FROM dbo.FiscalYear WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0 ORDER BY StartDate;
SELECT m.Year,m.Month,m.Status FROM dbo.MonthClose m WHERE m.SubscriptionId=@tenant AND ISNULL(m.IsDeleted,0)=0 AND m.Year IN (2025,2026) ORDER BY m.Year,m.Month;
