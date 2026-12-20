SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant int=1007;
IF (SELECT COUNT(*) FROM dbo.LinkAccounts WHERE SubscriptionId=@tenant AND IsDeleted=0 AND IsActive=1 AND Type=1 AND Value=19 AND LinkSection=0)<>1
 OR NOT EXISTS(SELECT 1 FROM dbo.LinkAccounts l JOIN dbo.Account a ON a.Id=l.AccountId AND a.SubscriptionId=l.SubscriptionId AND a.IsDeleted=0 AND a.IsActive=1 WHERE l.SubscriptionId=@tenant AND l.IsDeleted=0 AND l.IsActive=1 AND l.Type=1 AND l.Value=19 AND l.LinkSection=0 AND l.AccountId=111)
 THROW 50001,'Stock link changed',1;
SELECT count(*) lineCount,COUNT(DISTINCT j.Id) vouchers, COALESCE(SUM(d.Debit),0) debit,COALESCE(SUM(d.Credit),0) credit FROM dbo.JournalVoucherDetail d JOIN dbo.JournalVoucher j ON j.Id=d.JournalVoucherId AND j.SubscriptionId=d.SubscriptionId WHERE j.SubscriptionId=@tenant AND d.AccountId=111 AND j.IsDeleted=0 AND d.IsDeleted=0 AND j.IsPosted=1 AND j.IsVoided=0;
SELECT COUNT(*) liveItems, COUNT(UnitsOfMeasuresId) withUnit, COUNT(DISTINCT BarCode) reportCodes, COUNT(DISTINCT SupplierItemCode) supplierCodes,COUNT(CASE WHEN Price>0 THEN 1 END) priced FROM dbo.Item WHERE SubscriptionId=@tenant AND IsDeleted=0;
SELECT COUNT(*) AS openings FROM dbo.OpeningBalanceStock WHERE SubscriptionId=@tenant AND IsDeleted=0;
SELECT v.Id, v.ApprovalStatus,v.IsVoided, v.BranchId, SUM(d.Quantity) qty, MIN(v.DateAndTime) issuedAt FROM dbo.ItemIssue v JOIN dbo.ItemIssueItem d ON d.SubscriptionId=v.SubscriptionId AND d.ItemIssueId=v.Id AND d.IsDeleted=0 WHERE v.SubscriptionId=@tenant AND v.IsDeleted=0 AND d.ItemId=28 GROUP BY v.Id,v.ApprovalStatus,v.IsVoided,v.BranchId ORDER BY v.Id;
SELECT COUNT(*) live, COUNT(DISTINCT v.No) uniqueNos,COUNT(DISTINCT v.PlateNo) plates, COUNT(DISTINCT v.FleetNo) fleetNumbers, COUNT(CASE WHEN v.No=CONCAT('VEH-',RIGHT(CONCAT('0000',v.Id),4)) THEN 1 END) expectedNos,COUNT(m.Id) validMakes,COUNT(d.Id) validModels FROM dbo.Vehicle v LEFT JOIN dbo.CarMake m ON m.Id=v.CarMakeId AND m.SubscriptionId=v.SubscriptionId AND m.IsDeleted=0 LEFT JOIN dbo.CarModel d ON d.Id=v.CarModelId AND d.MakeId=m.Id AND d.SubscriptionId=v.SubscriptionId AND d.IsDeleted=0 WHERE v.SubscriptionId=@tenant AND v.IsDeleted=0;
SELECT d.ItemId, d.UnitPrice, d.Quantity, d.Amount, d.UnitsOfMeasuresId
FROM dbo.PaymentPostingLine d WHERE d.SubscriptionId=@tenant AND d.ItemId IN(68,72) AND d.IsDeleted=0 ORDER BY d.ItemId;
SELECT COUNT(*) AS noBaseUnit FROM dbo.Item WHERE SubscriptionId=@tenant AND IsDeleted=0 AND UnitsOfMeasuresId IS NULL AND Id IN(1,2,4);
