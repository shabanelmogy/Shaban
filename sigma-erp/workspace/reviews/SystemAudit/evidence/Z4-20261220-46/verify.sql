SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
WITH refs AS (
SELECT 'PurchaseRequest' kind,h.Id doc,d.Id line,d.ItemId AS itemId,h.BranchId branch,CONVERT(date,h.Date) dt,h.ApprovalStatus approval,d.UnitsOfMeasuresId unit,NULL journal
FROM dbo.PurchaseRequestDetail d JOIN dbo.PurchaseRequest h ON h.Id=d.PurchaseRequestId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IN(1,2,4)
UNION ALL
SELECT 'PurchaseOrder' kind,h.Id doc,d.Id line,d.ItemId AS itemId,h.BranchId branch,CONVERT(date,h.Date) dt,h.ApprovedStatus approval,d.UnitsOfMeasuresId unit,NULL journal
FROM dbo.PurchaseOrderDetail d JOIN dbo.PurchaseOrder h ON h.Id=d.PurchaseOrderId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IN(1,2,4)
UNION ALL
SELECT 'GoodsReceivedNote' kind,h.Id doc,d.Id line,d.ItemId AS itemId,h.BranchId branch,CONVERT(date,h.Date) dt,h.ApprovalStatus approval,d.UnitsOfMeasuresId unit,NULL journal
FROM dbo.GoodsReceivedNoteDetail d JOIN dbo.GoodsReceivedNote h ON h.Id=d.GoodsReceivedNoteId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IN(1,2,4)
UNION ALL
SELECT 'Bill' kind,h.Id doc,d.Id line,d.ItemId AS itemId,h.BranchId branch,CONVERT(date,h.Date) dt,h.ApprovalStatus approval,d.UnitOfMeasuresId unit,h.JournalVoucherId journal
FROM dbo.BillDetail d JOIN dbo.Bill h ON h.Id=d.BillId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IN(1,2,4)
)
SELECT r.itemId, i.Name AS itemName, i.UnitsOfMeasuresId AS baseUnit, r.unit, u.Name AS sourceUnit,
       r.kind, r.doc, r.line, r.branch, CONVERT(char(10),r.dt,23) AS docDate, r.approval, m.Status AS monthStatus,
       r.journal, j.IsPosted, j.IsVoided
FROM refs r
JOIN dbo.Item i ON i.Id=r.itemId AND i.SubscriptionId=@tenant AND i.IsDeleted=0
LEFT JOIN dbo.UnitsOfMeasures u ON u.Id=r.unit AND u.SubscriptionId=@tenant AND u.IsDeleted=0
LEFT JOIN dbo.MonthClose m ON m.Year=YEAR(r.dt) AND m.Month=MONTH(r.dt) AND m.SubscriptionId=@tenant AND m.IsDeleted=0
LEFT JOIN dbo.JournalVoucher j ON j.Id=r.journal AND j.SubscriptionId=@tenant AND j.IsDeleted=0
ORDER BY r.itemId,r.kind,r.doc;

SELECT h.Id AS issueId, h.BranchId AS issueBranch, h.JobId, j.BranchId AS jobBranch,
       CONVERT(char(10),h.DateAndTime,23) AS issueDate, f.Status AS fiscalStatus, m.Status AS monthStatus,
       h.ApprovalStatus, h.IsVoided, d.Quantity
FROM dbo.ItemIssue h
JOIN dbo.ItemIssueItem d ON d.ItemIssueId=h.Id AND d.SubscriptionId=h.SubscriptionId AND d.IsDeleted=0
LEFT JOIN dbo.Job j ON j.Id=h.JobId AND j.SubscriptionId=h.SubscriptionId AND j.IsDeleted=0
LEFT JOIN dbo.FiscalYear f ON f.SubscriptionId=h.SubscriptionId AND f.IsDeleted=0
   AND CONVERT(date,h.DateAndTime) BETWEEN f.StartDate AND f.EndDate
LEFT JOIN dbo.MonthClose m ON m.Year=YEAR(h.DateAndTime) AND m.Month=MONTH(h.DateAndTime)
   AND m.SubscriptionId=h.SubscriptionId AND m.IsDeleted=0
WHERE h.SubscriptionId=@tenant AND h.IsDeleted=0 AND d.ItemId=28
ORDER BY h.Id;
