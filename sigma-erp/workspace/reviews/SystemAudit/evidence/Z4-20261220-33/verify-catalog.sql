-- Hosted operations trial only. Read-only post-repair verification.
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
IF (SELECT COUNT(*) FROM dbo.Item WHERE SubscriptionId=@tenant AND IsDeleted=0)<>29
 OR (SELECT COUNT(*) FROM dbo.Item WHERE SubscriptionId=@tenant AND IsDeleted=0 AND UnitsOfMeasuresId IS NULL)<>7
 THROW 50001,'Recheck live scope',1;
IF (SELECT COUNT(*) FROM dbo.UnitsOfMeasures WHERE SubscriptionId=@tenant AND IsActive=1 AND IsDeleted=0
    AND ((Id=1 AND Name='Meter') OR (Id=2 AND Name='KM') OR (Id=4 AND Name='Liter')))<>3
 THROW 50003,'Recheck historical unit names',1;
IF EXISTS(SELECT 1 FROM sys.columns c JOIN sys.tables t ON c.object_id=t.object_id WHERE c.name='ItemId' AND (SCHEMA_NAME(t.schema_id)<>'dbo' OR t.name NOT IN ('BillDetail','GoodsReceivedNoteDetail','ItemIssueItem','ItemRequisitionItem','ItemReturnItem','JobEstimationItem','JobItem','OpeningBalanceStock','PaymentPostingLine','PurchaseOrderDetail','PurchaseRequestDetail','ServicePart','StockTransferItem')))
 OR EXISTS(SELECT 1 FROM sys.foreign_key_columns c WHERE c.referenced_object_id=OBJECT_ID('dbo.Item') AND COL_NAME(c.parent_object_id,c.parent_column_id)<>'ItemId')
 THROW 50002,'Review new relationships',1;
SELECT i.Id,i.Name,i.Type,i.UnitsOfMeasuresId,i.Price,i.MaximumQuantity,i.SupplierItemCode,i.Note
FROM dbo.Item i
JOIN dbo.Branch b ON b.Id=i.StockBranchId AND b.SubscriptionId=i.SubscriptionId AND b.IsActive=1 AND b.IsDeleted=0
JOIN dbo.UnitsOfMeasures u ON u.Id=i.UnitsOfMeasuresId AND u.SubscriptionId=i.SubscriptionId AND u.IsActive=1 AND u.IsDeleted=0
WHERE i.SubscriptionId=@tenant AND i.IsActive=1 AND i.IsDeleted=0
 AND i.Id IN (12,38,39,40,42,43,44,45,46,47,48,49,50,51)
 AND ((u.Id=22 AND u.Name='Each') OR (u.Id=26 AND u.Name='Set'))
 AND NULLIF(LTRIM(RTRIM(i.No)),'') IS NOT NULL AND i.No<>'string'
 AND i.Price>0 AND i.MaximumQuantity>0
 AND NOT EXISTS(SELECT 1 FROM dbo.Item j WHERE j.SubscriptionId=@tenant AND j.Id<>i.Id
   AND (i.No=j.No OR i.Name=j.Name OR i.SupplierItemCode=j.SupplierItemCode OR i.BarCode=j.BarCode))
ORDER BY i.Id;
WITH refs AS (
 SELECT ItemId FROM dbo.[BillDetail]
 UNION ALL
 SELECT ItemId FROM dbo.[GoodsReceivedNoteDetail]
 UNION ALL
 SELECT ItemId FROM dbo.[ItemIssueItem]
 UNION ALL
 SELECT ItemId FROM dbo.[ItemRequisitionItem]
 UNION ALL
 SELECT ItemId FROM dbo.[ItemReturnItem]
 UNION ALL
 SELECT ItemId FROM dbo.[JobEstimationItem]
 UNION ALL
 SELECT ItemId FROM dbo.[JobItem]
 UNION ALL
 SELECT ItemId FROM dbo.[OpeningBalanceStock]
 UNION ALL
 SELECT ItemId FROM dbo.[PaymentPostingLine]
 UNION ALL
 SELECT ItemId FROM dbo.[PurchaseOrderDetail]
 UNION ALL
 SELECT ItemId FROM dbo.[PurchaseRequestDetail]
 UNION ALL
 SELECT ItemId FROM dbo.[ServicePart]
 UNION ALL
 SELECT ItemId FROM dbo.[StockTransferItem]
)
SELECT COUNT_BIG(*) AS linked FROM refs WHERE ItemId IN (12,38,39,40,42,43,44,45,46,47,48,49,50,51);
SELECT i.Id,i.StockBranchId,CAST(CASE WHEN b.Id IS NULL THEN 0 ELSE 1 END AS int) AS activeBranch
FROM dbo.Item i LEFT JOIN dbo.Branch b ON b.Id=i.StockBranchId AND b.SubscriptionId=i.SubscriptionId AND b.IsActive=1 AND b.IsDeleted=0
WHERE i.SubscriptionId=@tenant AND i.IsDeleted=0 AND i.UnitsOfMeasuresId IS NULL ORDER BY i.Id;
