SET NOCOUNT ON;
DECLARE @tenant int=1007;
SELECT 'Asset' AS sourceTable,BranchId AS branch,COUNT(*) AS live FROM dbo.Asset WHERE SubscriptionId=@tenant AND IsDeleted=0 GROUP BY BranchId
UNION ALL SELECT 'AssetType',NULL,COUNT(*) FROM dbo.AssetType WHERE SubscriptionId=@tenant AND IsDeleted=0
UNION ALL SELECT 'DepreciationEntry',NULL,COUNT(*) FROM dbo.DepreciationEntry WHERE SubscriptionId=@tenant AND IsDeleted=0
UNION ALL SELECT 'TimeSheet',NULL,COUNT(*) FROM dbo.TimeSheet WHERE SubscriptionId=@tenant AND IsDeleted=0
UNION ALL SELECT 'DeliveryNote',BranchId,COUNT(*) FROM dbo.DeliveryNote WHERE SubscriptionId=@tenant AND IsDeleted=0 GROUP BY BranchId
UNION ALL SELECT 'EquipmentMasterAgreement',NULL,COUNT(*) FROM dbo.EquipmentMasterAgreement WHERE SubscriptionId=@tenant AND IsDeleted=0
UNION ALL SELECT 'TransportationAgreement',BillingBranchId,COUNT(*) FROM dbo.TransportationAgreement WHERE SubscriptionId=@tenant AND IsDeleted=0 GROUP BY BillingBranchId
UNION ALL SELECT 'TripBooking',BranchId,COUNT(*) FROM dbo.TripBooking WHERE SubscriptionId=@tenant AND IsDeleted=0 GROUP BY BranchId;
SELECT Id,Name,No,Category,ResidualValue,DepreciationMethod,AssetLifeYears,AnnualDepreciationRate,
       AssetAccountId,AccumulatedDepreciationAccountId,DepreciationExpenseAccountId
FROM dbo.AssetType WHERE SubscriptionId=@tenant AND IsDeleted=0;
SELECT a.Id,a.IsDeleted,a.IsActive,a.AssetLifeYears,a.BranchId,a.OriginalPrice,a.ResidualValue,
       a.InServiceDate,a.HeldForSaleDate
FROM dbo.Asset a WHERE a.SubscriptionId=@tenant AND a.AssetTypeId=12;
SELECT d.Id,d.PurchaseOrderId,d.IsDeleted,h.IsDeleted AS headerDeleted,h.BranchId,h.Date,h.ApprovedStatus
FROM dbo.PurchaseOrderDetail d
JOIN dbo.PurchaseOrder h ON h.Id=d.PurchaseOrderId AND h.SubscriptionId=d.SubscriptionId
WHERE d.SubscriptionId=@tenant AND d.AssetTypeId=12;
