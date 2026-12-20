-- Read only. Verified hosted trial 1007. Reject other event types before using this reconstruction.
SET NOCOUNT ON;
DECLARE @s int=1007;
IF EXISTS(SELECT 1 FROM OpeningBalanceStock WHERE SubscriptionId=@s AND IsDeleted=0)
 OR EXISTS(SELECT 1 FROM PurchaseReturnGoodsLine WHERE SubscriptionId=@s AND IsDeleted=0)
 OR EXISTS(SELECT 1 FROM GoodsReceivedNote WHERE SubscriptionId=@s AND IsDeleted=0 AND IsVoided=1)
 OR EXISTS(SELECT 1 FROM ItemIssue WHERE SubscriptionId=@s AND IsDeleted=0 AND IsVoided=1)
 THROW 51002,'Scope changed. Include new movement types before comparing.',1;
WITH m AS (
 SELECT d.ItemId item,h.BranchId branch,'GRN' kind,h.Id doc,ISNULL(h.ApprovedAt,h.CreatedAt) t,d.QuantityReceived qty,CAST(NULL AS datetime2) undo
 FROM GoodsReceivedNote h JOIN GoodsReceivedNoteDetail d ON h.Id=d.GoodsReceivedNoteId AND h.SubscriptionId=d.SubscriptionId
 WHERE h.SubscriptionId=@s AND h.IsDeleted=0 AND d.IsDeleted=0 AND ISNULL(h.ApprovalStatus,0)=0 AND d.ItemId IS NOT NULL
 UNION ALL SELECT d.ItemId,h.BranchId,'Issue',h.Id,ISNULL(h.ApprovedAt,h.DateAndTime),-d.Quantity,NULL
 FROM ItemIssue h JOIN ItemIssueItem d ON h.Id=d.ItemIssueId AND h.SubscriptionId=d.SubscriptionId
 WHERE h.SubscriptionId=@s AND h.IsDeleted=0 AND d.IsDeleted=0 AND ISNULL(h.ApprovalStatus,0)=0
 UNION ALL SELECT d.ItemId,h.BranchId,'Return',h.Id,ISNULL(h.ApprovedAt,h.DateAndTime),d.Quantity,CASE WHEN h.IsVoided=1 THEN h.VoidedAt END
 FROM ItemReturn h JOIN ItemReturnItem d ON h.Id=d.ItemReturnId AND h.SubscriptionId=d.SubscriptionId
 WHERE h.SubscriptionId=@s AND h.IsDeleted=0 AND d.IsDeleted=0 AND ISNULL(h.ApprovalStatus,0)=0
 UNION ALL SELECT d.ItemId,x.b,'Transfer',h.Id,h.ApprovedAt,x.q,CASE WHEN h.IsVoided=1 THEN h.VoidedAt END
 FROM StockTransfer h JOIN StockTransferItem d ON h.Id=d.StockTransferId AND h.SubscriptionId=d.SubscriptionId
 CROSS APPLY (VALUES(h.BranchId,d.Quantity),(d.BranchId,-d.Quantity)) x(b,q)
 WHERE h.SubscriptionId=@s AND h.IsDeleted=0 AND d.IsDeleted=0 AND h.ApprovalStatus=0
), ev AS (
 SELECT item,branch,kind,doc,t,qty FROM m UNION ALL SELECT item,branch,CONCAT(kind,'Void'),doc,undo,-qty FROM m WHERE undo IS NOT NULL
)
SELECT item,branch,kind,doc,CONVERT(varchar(27),t,126) effectiveAt,qty,
 SUM(qty) OVER(PARTITION BY item,branch ORDER BY t) branchBalance,SUM(qty) OVER(PARTITION BY item ORDER BY t) companyBalance
FROM ev ORDER BY t,branch;
SELECT COUNT(*) live,COUNT(u.Id) activeUnits,COUNT(b.Id) activeBranches FROM Item i
LEFT JOIN UnitsOfMeasures u ON u.Id=i.UnitsOfMeasuresId AND u.SubscriptionId=i.SubscriptionId AND u.IsDeleted=0 AND u.IsActive=1
LEFT JOIN Branch b ON b.Id=i.StockBranchId AND b.SubscriptionId=i.SubscriptionId AND b.IsDeleted=0 AND b.IsActive=1
WHERE i.SubscriptionId=@s AND i.IsDeleted=0;
SELECT h.Id returnId,d.ItemId,d.Quantity,s.Quantity linked,a.Id issueId,a.BranchId,h.JobId
FROM ItemReturn h JOIN ItemReturnItem d ON d.ItemReturnId=h.Id AND d.SubscriptionId=h.SubscriptionId AND d.IsDeleted=0
LEFT JOIN ItemReturnSource s ON s.ItemReturnItemId=d.Id
LEFT JOIN ItemIssueItem l ON l.Id=s.ItemIssueItemId AND l.SubscriptionId=d.SubscriptionId AND l.ItemId=d.ItemId AND l.IsDeleted=0 AND l.Quantity>=s.Quantity
LEFT JOIN ItemIssue a ON a.Id=l.ItemIssueId AND a.SubscriptionId=h.SubscriptionId AND a.JobId=h.JobId AND a.BranchId=h.BranchId AND a.ApprovedAt<=h.ApprovedAt AND a.DateAndTime<=h.DateAndTime AND a.IsVoided=0 AND a.IsDeleted=0 AND a.ApprovalStatus=0
WHERE h.SubscriptionId=@s AND h.IsDeleted=0 AND h.IsVoided=0 AND ISNULL(h.ApprovalStatus,0)=0;
SELECT a.Id,a.AssetTypeId,a.BranchId,a.TotalCost,d.Id depreciation,d.CurrentDepreciation,d.BookValue,d.JournalVoucherId
FROM Asset a JOIN DepreciationEntry d ON a.Id=d.AssetId AND a.SubscriptionId=d.SubscriptionId AND d.IsDeleted=0
WHERE a.SubscriptionId=@s AND a.IsDeleted=0;
SELECT j.Id,j.ApprovalStatus,j.IsPosted,j.AssetId,j.BranchId,CONVERT(char(10),j.Date,23) dt,d.AccountId,d.Debit,d.Credit
FROM JournalVoucher j JOIN JournalVoucherDetail d ON j.Id=d.JournalVoucherId AND j.SubscriptionId=d.SubscriptionId AND d.IsDeleted=0
WHERE j.SubscriptionId=@s AND j.IsDeleted=0 AND j.IsPosted=1 AND j.IsVoided=0 AND j.Id IN (259,260,23) ORDER BY j.Id,d.Id;
SELECT Id,AssetAccountId,AccumulatedDepreciationAccountId,DepreciationExpenseAccountId,AssetLifeYears,ResidualValue,AnnualDepreciationRate FROM AssetType WHERE SubscriptionId=@s AND IsDeleted=0 ORDER BY Id;
SELECT 'ItemIssue' AS entity, COUNT(*) AS archived FROM dbo.ItemIssue WHERE SubscriptionId=@s AND IsDeleted=1 AND DeletedBy='demo-data-cleanup-z4-48'
UNION ALL SELECT 'ItemIssueItem' AS entity, COUNT(*) AS archived FROM dbo.ItemIssueItem WHERE SubscriptionId=@s AND IsDeleted=1 AND DeletedBy='demo-data-cleanup-z4-48'
UNION ALL SELECT 'ItemReturn' AS entity, COUNT(*) AS archived FROM dbo.ItemReturn WHERE SubscriptionId=@s AND IsDeleted=1 AND DeletedBy='demo-data-cleanup-z4-48'
UNION ALL SELECT 'ItemReturnItem' AS entity, COUNT(*) AS archived FROM dbo.ItemReturnItem WHERE SubscriptionId=@s AND IsDeleted=1 AND DeletedBy='demo-data-cleanup-z4-48'
UNION ALL SELECT 'StockTransfer' AS entity, COUNT(*) AS archived FROM dbo.StockTransfer WHERE SubscriptionId=@s AND IsDeleted=1 AND DeletedBy='demo-data-cleanup-z4-48'
UNION ALL SELECT 'StockTransferItem' AS entity, COUNT(*) AS archived FROM dbo.StockTransferItem WHERE SubscriptionId=@s AND IsDeleted=1 AND DeletedBy='demo-data-cleanup-z4-48';
SELECT Id,Name AS itemName,StockBranchId,UnitsOfMeasuresId,MaximumQuantity FROM Item WHERE SubscriptionId=@s AND IsDeleted=0 ORDER BY Id;
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
WITH refs AS (
SELECT 'PurchaseRequest' kind,h.Id doc,d.Id line,d.ItemId AS itemId,h.BranchId branch,CONVERT(date,h.Date) dt,h.ApprovalStatus approval,d.UnitsOfMeasuresId unit,NULL journal
FROM dbo.PurchaseRequestDetail d JOIN dbo.PurchaseRequest h ON h.Id=d.PurchaseRequestId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IS NOT NULL
UNION ALL
SELECT 'PurchaseOrder' kind,h.Id doc,d.Id line,d.ItemId AS itemId,h.BranchId branch,CONVERT(date,h.Date) dt,h.ApprovedStatus approval,d.UnitsOfMeasuresId unit,NULL journal
FROM dbo.PurchaseOrderDetail d JOIN dbo.PurchaseOrder h ON h.Id=d.PurchaseOrderId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IS NOT NULL
UNION ALL
SELECT 'GoodsReceivedNote' kind,h.Id doc,d.Id line,d.ItemId AS itemId,h.BranchId branch,CONVERT(date,h.Date) dt,h.ApprovalStatus approval,d.UnitsOfMeasuresId unit,NULL journal
FROM dbo.GoodsReceivedNoteDetail d JOIN dbo.GoodsReceivedNote h ON h.Id=d.GoodsReceivedNoteId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IS NOT NULL
UNION ALL
SELECT 'Bill' kind,h.Id doc,d.Id line,d.ItemId AS itemId,h.BranchId branch,CONVERT(date,h.Date) dt,h.ApprovalStatus approval,d.UnitOfMeasuresId unit,h.JournalVoucherId journal
FROM dbo.BillDetail d JOIN dbo.Bill h ON h.Id=d.BillId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0 AND d.ItemId IS NOT NULL
)
SELECT r.itemId, i.Name AS itemName, i.UnitsOfMeasuresId AS baseUnit, r.unit, u.Name AS sourceUnit, u.IsActive AS unitActive,
       r.kind, r.doc, r.line, r.branch, CONVERT(char(10),r.dt,23) AS docDate, r.approval, m.Status AS monthStatus,
       r.journal, j.IsPosted, j.IsVoided
FROM refs r
LEFT JOIN dbo.Item i ON i.Id=r.itemId AND i.SubscriptionId=@tenant AND i.IsDeleted=0
LEFT JOIN dbo.UnitsOfMeasures u ON u.Id=r.unit AND u.SubscriptionId=@tenant AND u.IsDeleted=0
LEFT JOIN dbo.MonthClose m ON m.Year=YEAR(r.dt) AND m.Month=MONTH(r.dt) AND m.SubscriptionId=@tenant AND m.IsDeleted=0
LEFT JOIN dbo.JournalVoucher j ON j.Id=r.journal AND j.SubscriptionId=@tenant AND j.IsDeleted=0
ORDER BY r.itemId,r.kind,r.doc;
