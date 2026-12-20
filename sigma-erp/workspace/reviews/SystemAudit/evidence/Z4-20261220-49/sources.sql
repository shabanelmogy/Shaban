-- Trial 1007 only. Run together with the Z4-48 event reconstruction.
SET NOCOUNT ON;
SET LOCK_TIMEOUT 5000;
DECLARE @tenant49 int=1007;
SELECT h.Id receipt,d.Id receiptLine,h.SupplierId supplier,h.BranchId branch,d.ItemId item,
       d.UnitsOfMeasuresId unit,h.CurrencyId currency,h.CurrencyRateUsageId rateRef,
       d.QuantityReceived qty,d.UnitPrice price,d.Amount net,d.Tax tax,d.AmountPlusTax gross,
       (SELECT COUNT(*) FROM dbo.BillDetail l JOIN dbo.Bill b ON b.Id=l.BillId AND b.SubscriptionId=l.SubscriptionId
        WHERE b.SubscriptionId=h.SubscriptionId AND b.IsDeleted=0 AND b.IsVoided=0 AND l.IsDeleted=0
        AND (l.GoodsReceivedNoteId=h.Id OR l.GoodsReceivedNoteDetailId=d.Id)) billReferences
FROM dbo.GoodsReceivedNote h JOIN dbo.GoodsReceivedNoteDetail d ON d.GoodsReceivedNoteId=h.Id AND d.SubscriptionId=h.SubscriptionId
WHERE h.SubscriptionId=@tenant49 AND h.IsDeleted=0 AND h.IsVoided=0 AND d.IsDeleted=0
  AND (h.ApprovalStatus IS NULL OR h.ApprovalStatus=0) AND d.ItemId=4
ORDER BY h.Id,d.Id;
SELECT h.Id bill,h.BillType billType,h.SupplierId supplier,h.BranchId branch,h.CurrencyId currency,
       d.Id billLine,d.ItemId item,d.Quantity qty,d.UnitPrice price,d.Amount net,d.Tax tax,d.AmountPlusTax gross,
       d.GoodsReceivedNoteId receipt,d.GoodsReceivedNoteDetailId receiptLine,h.JournalVoucherId journal
FROM dbo.Bill h JOIN dbo.BillDetail d ON d.BillId=h.Id AND d.SubscriptionId=h.SubscriptionId
WHERE h.SubscriptionId=@tenant49 AND h.IsDeleted=0 AND h.IsVoided=0 AND d.IsDeleted=0 AND d.ItemId=4
ORDER BY h.Id,d.Id;
SELECT a.Id accountId,a.Name accountName,COUNT(j.Id) postedLines,
       COALESCE(SUM(CASE WHEN j.Id IS NOT NULL THEN l.Debit END),0) dr,
       COALESCE(SUM(CASE WHEN j.Id IS NOT NULL THEN l.Credit END),0) cr
FROM dbo.Account a LEFT JOIN dbo.JournalVoucherDetail l ON l.AccountId=a.Id AND l.SubscriptionId=a.SubscriptionId AND l.IsDeleted=0
LEFT JOIN dbo.JournalVoucher j ON j.Id=l.JournalVoucherId AND j.SubscriptionId=l.SubscriptionId AND j.IsDeleted=0 AND j.IsPosted=1 AND j.IsVoided=0
WHERE a.SubscriptionId=@tenant49 AND a.IsDeleted=0 AND a.Id=111
GROUP BY a.Id,a.Name;
