-- Authorized cleanup of legacy overlapping Rental agreements 14, 21 and 22 in the experimental tenant.
-- Rehearse in rollback mode. The shared cash deposit keeps its surviving receipt and balanced journal.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0,@Tenant int=1007,@Now datetime2=SYSUTCDATETIME();
DECLARE @Actor nvarchar(50)=N'rental-legacy-cleanup-2026-12-02';
DECLARE @Counts table (Area nvarchar(100),Affected int);
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1' OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN(N'SQL5106',N'SQL5106.site4now.net')
    THROW 51400,'Unexpected Sigma experimental target.',1;
BEGIN TRY
    BEGIN TRANSACTION;
    DECLARE @LockResult int;
    EXEC @LockResult=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Agreements.Agreement:1007',
        @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @LockResult<0 THROW 51401,'Could not acquire the agreement writer lock.',1;
    EXEC @LockResult=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Agreements.Rentals.RentalAgreement:1007',
        @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @LockResult<0 THROW 51402,'Could not acquire the Rental writer lock.',1;

    DECLARE @Live int=(SELECT COUNT(*) FROM dbo.Agreement WHERE SubscriptionId=@Tenant AND Id IN(14,21,22) AND ISNULL(IsDeleted,0)=0);
    IF @Live NOT IN(0,3) THROW 51403,'The scoped contract fixture changed.',1;
    IF @Live=3
    BEGIN
        IF (SELECT COUNT(*) FROM dbo.Agreement a JOIN dbo.RentalAgreement r ON r.Id=a.Id WHERE a.SubscriptionId=@Tenant
            AND a.Id IN(14,21,22) AND ISNULL(a.IsDeleted,0)=0 AND a.VehicleId=2 AND a.IsClosed=0 AND a.Invoiced=0
            AND r.IsVoided=0 AND r.SourceBookingId IS NULL AND r.RentalMasterAgreementId IS NULL)<>3
            THROW 51404,'The three legacy contracts no longer match the reviewed fixture.',1;

        DECLARE @Checks nvarchar(max),@Unknown bigint=0;
        SELECT @Checks=STRING_AGG(CONVERT(nvarchar(max),N'SELECT COUNT_BIG(*) C FROM dbo.'+QUOTENAME(t.name)+N' x WHERE x.SubscriptionId=@Tenant AND x.'+QUOTENAME(c.name)+N' IN(14,21,22)'
            +CASE WHEN COL_LENGTH(N'dbo.'+QUOTENAME(t.name),N'IsDeleted') IS NOT NULL THEN N' AND ISNULL(x.IsDeleted,0)=0' ELSE N'' END),N' UNION ALL ')
         FROM sys.tables t JOIN sys.columns c ON c.object_id=t.object_id
         WHERE t.schema_id=SCHEMA_ID(N'dbo') AND COL_LENGTH(N'dbo.'+QUOTENAME(t.name),N'SubscriptionId') IS NOT NULL
             AND c.name IN(N'AgreementId',N'RentalAgreementId')
             AND t.name NOT IN(N'BookingCharge',N'Receipt',N'DebitNote',N'DeliveryMovement',N'CollectionMovement');
        SET @Checks=N'SELECT @Unknown=COALESCE(SUM(C),0) FROM ('+@Checks+N') Counts;';
        EXEC sys.sp_executesql @Checks,N'@Tenant int,@Unknown bigint OUTPUT',@Tenant,@Unknown OUTPUT;
        IF @Unknown<>0 OR EXISTS (SELECT 1 FROM dbo.InvoiceBase i JOIN dbo.Agreement a
             ON a.SubscriptionId=i.SubscriptionId AND a.No=i.AgreementNo
             WHERE i.SubscriptionId=@Tenant AND a.Id IN(14,21,22) AND NULLIF(TRIM(a.No),N'') IS NOT NULL AND ISNULL(i.IsDeleted,0)=0)
          THROW 51405,'An additional live operating or invoice dependency was discovered.',1;

        IF (SELECT COUNT(*) FROM dbo.Receipt WHERE SubscriptionId=@Tenant AND AgreementId=14 AND Id IN(2,3)
           AND ISNULL(IsDeleted,0)=0 AND JournalVoucherId IS NULL AND IsVoided=0
           AND ((Id=2 AND Amount=3) OR (Id=3 AND Amount=123)))<>2
           OR (SELECT COUNT(*) FROM dbo.Receipt WHERE SubscriptionId=@Tenant AND AgreementId IN(14,21,22) AND ISNULL(IsDeleted,0)=0)<>2
           OR (SELECT COUNT(*) FROM dbo.DebitNote WHERE SubscriptionId=@Tenant AND Id IN(6,7,8,10,11,12,17)
               AND AgreementId IN(21,22) AND ISNULL(IsDeleted,0)=0 AND JournalVoucherId IS NULL)<>7
           OR (SELECT COUNT(*) FROM dbo.DebitNote WHERE SubscriptionId=@Tenant AND AgreementId IN(14,21,22) AND ISNULL(IsDeleted,0)=0)<>7
           OR EXISTS(SELECT 1 FROM dbo.DebitNoteDetail WHERE SubscriptionId=@Tenant AND DebitNoteId IN(6,7,8,10,11,12,17) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.DebitNoteAllocationDetail WHERE SubscriptionId=@Tenant AND DebitNoteId IN(6,7,8,10,11,12,17) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.CustomerDocument WHERE SubscriptionId=@Tenant AND DebitNoteId IN(6,7,8,10,11,12,17) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.JournalVoucherAllocation WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0
                         AND (DebitNoteId IN(6,7,8,10,11,12,17) OR ReceiptId IN(2,3)))
           OR EXISTS(SELECT 1 FROM dbo.CustomerDeposit WHERE SubscriptionId=@Tenant AND ReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.CustomerDepositUsage WHERE SubscriptionId=@Tenant AND ReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.PDCReceivable WHERE SubscriptionId=@Tenant AND ReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.DDA WHERE SubscriptionId=@Tenant AND ReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.CardTransactionBankTransferDetail WHERE SubscriptionId=@Tenant AND SourceReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.ReceiptApprovalLog WHERE SubscriptionId=@Tenant AND ReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)
           OR (SELECT COUNT(*) FROM dbo.ReceiptAllocationDetail WHERE SubscriptionId=@Tenant AND ReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)<>1
           OR NOT EXISTS(SELECT 1 FROM dbo.ReceiptAllocationDetail WHERE SubscriptionId=@Tenant AND Id=1 AND ReceiptId=2 AND ISNULL(IsDeleted,0)=0
                AND TargetJournalVoucherDetailId IS NULL AND CreditNoteAllocationDetailId IS NULL)
           OR EXISTS(SELECT 1 FROM dbo.DocumentApprovalRun WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0 AND
             ((DocumentType IN(N'Receipt',N'Receipts') AND RecordId IN(2,3)) OR (DocumentType IN(N'CashDeposit',N'CashDeposits') AND RecordId=11)
               OR (DocumentType IN(N'DebitNote',N'DebitNotes') AND RecordId IN(6,7,8,10,11,12,17))))
            THROW 51406,'The legacy financial references no longer match the reviewed fixture.',1;

        -- Only one part of the posted deposit belongs to the removed contracts.
        IF NOT EXISTS(SELECT 1 FROM dbo.CashDeposit WHERE SubscriptionId=@Tenant AND Id=11 AND JournalVoucherId=56
           AND Amount=203 AND IsPosted=1 AND IsVoided=0 AND IsDeleted=0)
           OR (SELECT COUNT(*) FROM dbo.CashDepositDetail WHERE SubscriptionId=@Tenant AND CashDepositId=11 AND ISNULL(IsDeleted,0)=0)<>2
           OR NOT EXISTS(SELECT 1 FROM dbo.CashDepositDetail WHERE SubscriptionId=@Tenant AND Id=3 AND CashDepositId=11 AND SourceReceiptId=2
                              AND DepositedNow=3 AND ISNULL(IsDeleted,0)=0)
           OR NOT EXISTS(SELECT 1 FROM dbo.CashDepositDetail WHERE SubscriptionId=@Tenant AND Id=4 AND CashDepositId=11 AND SourceReceiptId=5
                              AND DepositedNow=200 AND ISNULL(IsDeleted,0)=0)
           OR (SELECT COUNT(*) FROM dbo.CashDepositDetail WHERE SubscriptionId=@Tenant AND SourceReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)<>1
           OR NOT EXISTS(SELECT 1 FROM dbo.Receipt WHERE SubscriptionId=@Tenant AND Id=5 AND AgreementId=100 AND Amount=200 AND IsDeleted=0)
           OR NOT EXISTS(SELECT 1 FROM dbo.JournalVoucher WHERE SubscriptionId=@Tenant AND Id=56 AND IsPosted=1 AND IsVoided=0 AND IsDeleted=0 AND CurrencyId IS NULL)
           OR (SELECT COUNT(*) FROM dbo.JournalVoucherDetail WHERE SubscriptionId=@Tenant AND JournalVoucherId=56 AND ISNULL(IsDeleted,0)=0)<>2
           OR (SELECT COUNT(*) FROM dbo.JournalVoucherDetail WHERE SubscriptionId=@Tenant AND JournalVoucherId=56 AND ISNULL(IsDeleted,0)=0
             AND CurrencyDebit IS NULL AND CurrencyCredit IS NULL
             AND ((Id=157 AND AccountId=110 AND Debit=203 AND Credit=0) OR (Id=158 AND AccountId=39 AND Debit=0 AND Credit=203)))<>2
           OR EXISTS(SELECT 1 FROM dbo.BankReconciliationLine WHERE SubscriptionId=@Tenant AND JournalVoucherDetailId IN(157,158) AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.JournalVoucherAllocation WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0
               AND (JournalVoucherId=56 OR AllocatedJournalVoucherId=56 OR JournalVoucherDetailId IN(157,158)))
           OR EXISTS(SELECT 1 FROM dbo.ReceiptAllocationDetail WHERE SubscriptionId=@Tenant AND TargetJournalVoucherDetailId IN(157,158) AND ISNULL(IsDeleted,0)=0)
           THROW 51407,'The shared deposit was changed or reconciled after review.',1;

        SELECT @Checks=STRING_AGG(CONVERT(nvarchar(max),N'SELECT COUNT_BIG(*) C FROM dbo.'+QUOTENAME(t.name)+N' x WHERE x.SubscriptionId=@Tenant AND x.'+QUOTENAME(c.name)+N'=56'
             +CASE WHEN COL_LENGTH(N'dbo.'+QUOTENAME(t.name),N'IsDeleted') IS NOT NULL THEN N' AND ISNULL(x.IsDeleted,0)=0' ELSE N'' END),N' UNION ALL ')
          FROM sys.foreign_key_columns f JOIN sys.tables t ON t.object_id=f.parent_object_id
          JOIN sys.columns c ON c.object_id=t.object_id AND c.column_id=f.parent_column_id
          WHERE f.referenced_object_id=OBJECT_ID(N'dbo.JournalVoucher') AND t.schema_id=SCHEMA_ID(N'dbo')
            AND COL_LENGTH(N'dbo.'+QUOTENAME(t.name),N'SubscriptionId') IS NOT NULL AND t.name NOT IN(N'CashDeposit',N'JournalVoucherDetail');
        SET @Checks=N'SELECT @Unknown=COALESCE(SUM(C),0) FROM ('+@Checks+N') Counts;';
        EXEC sys.sp_executesql @Checks,N'@Tenant int,@Unknown bigint OUTPUT',@Tenant,@Unknown OUTPUT;
        IF @Unknown<>0 OR EXISTS(SELECT 1 FROM dbo.CashDeposit WHERE SubscriptionId=@Tenant AND JournalVoucherId=56 AND Id<>11 AND ISNULL(IsDeleted,0)=0)
          THROW 51408,'The deposit journal is shared by another document.',1;

        UPDATE dbo.CashDepositDetail SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor WHERE SubscriptionId=@Tenant AND Id=3;
        INSERT @Counts VALUES(N'Removed cash deposit contribution',@@ROWCOUNT);

        UPDATE dbo.CashDeposit SET Amount=200,IsChanged=1 WHERE SubscriptionId=@Tenant AND Id=11;
        UPDATE dbo.JournalVoucherDetail SET Debit=CASE WHEN Id=157 THEN 200 ELSE 0 END,
               Credit=CASE WHEN Id=158 THEN 200 ELSE 0 END,IsChanged=1 WHERE SubscriptionId=@Tenant AND JournalVoucherId=56 AND Id IN(157,158);
        INSERT @Counts VALUES(N'Balanced shared deposit journal lines corrected',@@ROWCOUNT);

        UPDATE dbo.ReceiptAllocationDetail SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor WHERE SubscriptionId=@Tenant AND Id=1 AND ReceiptId=2;
        INSERT @Counts VALUES(N'Unlinked receipt allocation removed',@@ROWCOUNT);

        UPDATE dbo.Receipt SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor WHERE SubscriptionId=@Tenant AND Id IN(2,3);
        INSERT @Counts VALUES(N'Receipts removed',@@ROWCOUNT);
        UPDATE dbo.DebitNote SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
          WHERE SubscriptionId=@Tenant AND AgreementId IN(21,22) AND Id IN(6,7,8,10,11,12,17);
        INSERT @Counts VALUES(N'Debit notes removed',@@ROWCOUNT);

        UPDATE dbo.BookingCharge SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
          WHERE SubscriptionId=@Tenant AND AgreementId IN(14,21,22) AND ISNULL(IsDeleted,0)=0;
        INSERT @Counts VALUES(N'Agreement charge rows removed',@@ROWCOUNT);
        UPDATE dbo.CollectionMovement SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
          WHERE SubscriptionId=@Tenant AND AgreementId IN(14,21,22) AND ISNULL(IsDeleted,0)=0;
        INSERT @Counts VALUES(N'Collection movements removed',@@ROWCOUNT);
        UPDATE dbo.DeliveryMovement SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
          WHERE SubscriptionId=@Tenant AND AgreementId IN(14,21,22) AND ISNULL(IsDeleted,0)=0;
        INSERT @Counts VALUES(N'Delivery movements removed',@@ROWCOUNT);

        UPDATE dbo.Agreement SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
          WHERE SubscriptionId=@Tenant AND Id IN(14,21,22) AND ISNULL(IsDeleted,0)=0;
        INSERT @Counts VALUES(N'Overlapping Rental agreements removed',@@ROWCOUNT);
    END;

    IF EXISTS(SELECT 1 FROM dbo.Agreement WHERE SubscriptionId=@Tenant AND Id IN(14,21,22) AND ISNULL(IsDeleted,0)=0)
       OR EXISTS(SELECT 1 FROM dbo.CashDepositDetail WHERE SubscriptionId=@Tenant AND SourceReceiptId IN(2,3) AND ISNULL(IsDeleted,0)=0)
       OR (SELECT SUM(DepositedNow) FROM dbo.CashDepositDetail WHERE SubscriptionId=@Tenant AND CashDepositId=11 AND ISNULL(IsDeleted,0)=0)<>200
       OR NOT EXISTS(SELECT 1 FROM dbo.CashDeposit WHERE SubscriptionId=@Tenant AND Id=11 AND IsDeleted=0 AND Amount=200)
       OR NOT EXISTS(SELECT 1 FROM dbo.JournalVoucherDetail WHERE SubscriptionId=@Tenant AND Id=157 AND JournalVoucherId=56 AND IsDeleted=0 AND Debit=200 AND Credit=0)
       OR NOT EXISTS(SELECT 1 FROM dbo.JournalVoucherDetail WHERE SubscriptionId=@Tenant AND Id=158 AND JournalVoucherId=56 AND IsDeleted=0 AND Debit=0 AND Credit=200)
        THROW 51409,'The agreement removal or retained journal balance did not verify.',1;

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END Result;
    SELECT Area,Affected FROM @Counts WHERE Affected<>0 ORDER BY Area;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
