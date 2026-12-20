-- Execute only in the previously verified operations trial. No writes.
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
-- SC12, isolated operations trial, 2026-12-19. Read only.
-- Company 1007 only. Stop if the movement mix changes.
IF @tenant <> 1007 OR @tenant IS NULL THROW 50001, 'Unexpected tenant', 1;
IF EXISTS (SELECT 1 FROM dbo.OpeningBalanceStock WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0)
 OR EXISTS (SELECT 1 FROM dbo.PurchaseReturnGoodsLine WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0)
 OR EXISTS (SELECT 1 FROM dbo.StockTransfer WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0 AND ApprovalStatus=0)
 OR EXISTS (SELECT 1 FROM dbo.GoodsReceivedNote WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0 AND IsVoided=1)
 OR EXISTS (SELECT 1 FROM dbo.ItemIssue WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0 AND IsVoided=1)
 OR EXISTS (SELECT 1 FROM dbo.ItemReturn WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0 AND IsVoided=1)
 THROW 50002, 'Rebuild the scope for opening, supplier return, approved transfer or dated reversal effects', 1;

;WITH movements AS (
 SELECT 'GRN' AS kind,h.Id AS doc,d.Id AS line,d.ItemId AS item,h.BranchId AS branch,h.JobId AS job,
        CASE WHEN h.ApprovalStatus IS NULL THEN h.CreatedAt ELSE h.ApprovedAt END AS stamp,
        CAST(d.QuantityReceived AS bigint) AS delta
 FROM dbo.GoodsReceivedNote h JOIN dbo.GoodsReceivedNoteDetail d
   ON d.GoodsReceivedNoteId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE h.SubscriptionId=@tenant AND ISNULL(h.IsDeleted,0)=0 AND ISNULL(d.IsDeleted,0)=0
   AND d.ItemId IS NOT NULL AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0)
 UNION ALL
 SELECT 'ISSUE',h.Id,d.Id,d.ItemId,h.BranchId,h.JobId,
        CASE WHEN h.ApprovalStatus IS NULL THEN h.DateAndTime ELSE h.ApprovedAt END,-CAST(d.Quantity AS bigint)
 FROM dbo.ItemIssue h JOIN dbo.ItemIssueItem d
   ON d.ItemIssueId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE h.SubscriptionId=@tenant AND ISNULL(h.IsDeleted,0)=0 AND ISNULL(d.IsDeleted,0)=0
   AND d.ItemId IS NOT NULL AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0)
 UNION ALL
 SELECT 'RETURN',h.Id,d.Id,d.ItemId,h.BranchId,h.JobId,
        CASE WHEN h.ApprovalStatus IS NULL THEN h.DateAndTime ELSE h.ApprovedAt END,CAST(d.Quantity AS bigint)
 FROM dbo.ItemReturn h JOIN dbo.ItemReturnItem d
   ON d.ItemReturnId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE h.SubscriptionId=@tenant AND ISNULL(h.IsDeleted,0)=0 AND ISNULL(d.IsDeleted,0)=0
   AND d.ItemId IS NOT NULL AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0)
)
SELECT m.item, CASE WHEN i.Id IS NULL THEN 'unavailable' ELSE 'live' END AS itemState,
 i.UnitsOfMeasuresId AS baseUnit,CONVERT(varchar(27),m.stamp,126) AS effectiveAt,
 m.kind,m.doc,m.line,m.branch,m.job,j.BranchId AS jobBranch,m.delta,
 SUM(m.delta) OVER (PARTITION BY m.item ORDER BY m.stamp,m.kind,m.doc,m.line ROWS UNBOUNDED PRECEDING) AS companyRaw,
 CASE WHEN m.branch IS NOT NULL THEN SUM(m.delta) OVER
   (PARTITION BY m.item,m.branch ORDER BY m.stamp,m.kind,m.doc,m.line ROWS UNBOUNDED PRECEDING) END AS branchBalance,
 CASE WHEN m.branch IS NULL THEN SUM(m.delta) OVER
   (PARTITION BY m.item,m.branch ORDER BY m.stamp,m.kind,m.doc,m.line ROWS UNBOUNDED PRECEDING) END AS unattributedBalance
FROM movements m
LEFT JOIN dbo.Item i ON i.SubscriptionId=@tenant AND i.Id=m.item AND ISNULL(i.IsDeleted,0)=0
LEFT JOIN dbo.Job j ON j.SubscriptionId=@tenant AND j.Id=m.job AND ISNULL(j.IsDeleted,0)=0
ORDER BY m.item,m.stamp,m.kind,m.doc,m.line;

-- Separate reconciliation for live items with effective movement rows.
SELECT i.Id AS item,ISNULL(r.qty,0) AS received,ISNULL(a.qty,0) AS issued,ISNULL(b.qty,0) AS returned,
 ISNULL(r.qty,0)+ISNULL(b.qty,0)-ISNULL(a.qty,0) AS company,
 ISNULL(r.known,0)+ISNULL(b.known,0)-ISNULL(a.known,0) AS attributed
FROM dbo.Item i
OUTER APPLY (
 SELECT SUM(CAST(d.QuantityReceived AS bigint)) AS qty,
        SUM(CASE WHEN h.BranchId IS NOT NULL THEN CAST(d.QuantityReceived AS bigint) ELSE 0 END) AS known
 FROM dbo.GoodsReceivedNote h JOIN dbo.GoodsReceivedNoteDetail d ON d.GoodsReceivedNoteId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE h.SubscriptionId=i.SubscriptionId AND d.ItemId=i.Id AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0
   AND h.IsVoided=0 AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0)
) r
OUTER APPLY (
 SELECT SUM(CAST(d.Quantity AS bigint)) AS qty,
        SUM(CASE WHEN h.BranchId IS NOT NULL THEN CAST(d.Quantity AS bigint) ELSE 0 END) AS known
 FROM dbo.ItemIssue h JOIN dbo.ItemIssueItem d ON d.ItemIssueId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE h.SubscriptionId=i.SubscriptionId AND d.ItemId=i.Id AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0
   AND h.IsVoided=0 AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0)
) a
OUTER APPLY (
 SELECT SUM(CAST(d.Quantity AS bigint)) AS qty,
        SUM(CASE WHEN h.BranchId IS NOT NULL THEN CAST(d.Quantity AS bigint) ELSE 0 END) AS known
 FROM dbo.ItemReturn h JOIN dbo.ItemReturnItem d ON d.ItemReturnId=h.Id AND d.SubscriptionId=h.SubscriptionId
 WHERE h.SubscriptionId=i.SubscriptionId AND d.ItemId=i.Id AND ISNULL(d.IsDeleted,0)=0 AND ISNULL(h.IsDeleted,0)=0
   AND h.IsVoided=0 AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0)
) b
WHERE i.SubscriptionId=@tenant AND ISNULL(i.IsDeleted,0)=0 AND COALESCE(r.qty,a.qty,b.qty) IS NOT NULL
ORDER BY i.Id;
