-- Rental data repair for hosted experimental subscription 1007.
-- Default mode rehearses the complete transaction and rolls back.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0,@Tenant int=1007;
DECLARE @Actor nvarchar(50)=N'rental-demo-data-2026-12-02', @Now datetime2=SYSUTCDATETIME();
DECLARE @Counts table (Area nvarchar(100),Affected int);
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1' OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106',N'SQL5106.site4now.net')
    THROW 51300,'Unexpected Sigma experimental target.',1;
BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @LockResult int;
    EXEC @LockResult=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Agreements.Agreement:1007',
       @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @LockResult<0 THROW 51301,'Could not acquire the agreement writer lock.',1;
    EXEC @LockResult=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Agreements.Rentals.RentalAgreement:1007',
       @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @LockResult<0 THROW 51302,'Could not acquire the rental agreement writer lock.',1;
    EXEC @LockResult=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Agreements.Rentals.Booking:1007',
       @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @LockResult<0 THROW 51303,'Could not acquire the booking writer lock.',1;

    -- Booking 3 is a legacy inactive unsold fixture: archived branches, no registered deposit or agreement, and contradictory draft charges.
    IF EXISTS(SELECT 1 FROM dbo.Booking WHERE SubscriptionId=@Tenant AND Id=3 AND ISNULL(IsDeleted,0)=0)
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM dbo.Booking WHERE SubscriptionId=@Tenant AND Id=3
            AND Inactive=1 AND Status=0 AND No IS NULL AND PickUpLocationId=1 AND DropOffLocationId=1 AND TotalCharges=0)
           OR NOT EXISTS(SELECT 1 FROM dbo.Branch WHERE SubscriptionId=@Tenant AND Id=1 AND IsDeleted=1)
           OR EXISTS(SELECT 1 FROM dbo.CustomerDeposit WHERE SubscriptionId=@Tenant AND BookingId=3 AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.RentalAgreement r JOIN dbo.Agreement a ON a.Id=r.Id WHERE a.SubscriptionId=@Tenant
                     AND r.SourceBookingId=3 AND ISNULL(a.IsDeleted,0)=0)
            THROW 51304,'An unlinked legacy booking premise changed.',1;
        UPDATE dbo.Booking SET IsDeleted=1,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor WHERE SubscriptionId=@Tenant AND Id=3;
        INSERT @Counts VALUES(N'Incomplete legacy booking archived',@@ROWCOUNT);
    END;

    -- The approved invoice/accrual owners retain any charge used by a live accrual line.
    UPDATE c SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
    FROM dbo.BookingCharge c LEFT JOIN dbo.Booking b ON b.Id=c.BookingId AND b.SubscriptionId=c.SubscriptionId
    WHERE c.SubscriptionId=@Tenant AND ISNULL(c.IsDeleted,0)=0 AND c.AgreementId IS NULL
      AND ((b.Id IN (3,10) AND b.IsDeleted=1) OR (c.BookingId IS NULL AND c.Id IN (7,62,63,129)))
      AND NOT EXISTS (SELECT 1 FROM dbo.AccrualRunLine a WHERE a.SubscriptionId=@Tenant AND a.BookingChargeId=c.Id AND ISNULL(a.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Unowned or archived-booking charge rows archived',@@ROWCOUNT);

    -- Only New reservations without actual deposits or downstream agreements. Keep the requested type and pricing.
    UPDATE b SET TotalDays=CASE WHEN dt.Delta<86400000 THEN 1 ELSE CONVERT(int,dt.Delta/86400000) END,
                 Hours=CONVERT(int,(dt.Delta%86400000)/3600000),
                 VehicleId=CASE WHEN v.Id IS NOT NULL AND (v.BranchId<>b.PickUpLocationId OR v.VehicleTypeId<>b.VehicleTypeId
                    OR (b.MakeAndModelId IS NOT NULL AND v.CarModelId<>b.MakeAndModelId)) THEN NULL ELSE b.VehicleId END,
                 No=COALESCE(NULLIF(TRIM(b.No),N''),CONCAT(N'DEMO-RNT-LEGACY-',RIGHT(CONCAT(N'000',b.Id),3))),IsChanged=1
      FROM dbo.Booking b LEFT JOIN dbo.Vehicle v ON v.Id=b.VehicleId AND v.SubscriptionId=b.SubscriptionId
      CROSS APPLY (SELECT DATEDIFF_BIG(millisecond,b.PickUp,b.DropOff) Delta) dt
      WHERE b.SubscriptionId=@Tenant AND ISNULL(b.IsDeleted,0)=0 AND b.Id IN (1,2,6,12) AND b.Status=0 AND dt.Delta>0
       AND NOT EXISTS(SELECT 1 FROM dbo.CustomerDeposit d WHERE d.SubscriptionId=@Tenant AND d.BookingId=b.Id AND ISNULL(d.IsDeleted,0)=0)
       AND NOT EXISTS(SELECT 1 FROM dbo.RentalAgreement r JOIN dbo.Agreement a ON a.Id=r.Id WHERE a.SubscriptionId=@Tenant
                      AND r.SourceBookingId=b.Id AND ISNULL(a.IsDeleted,0)=0)
       AND (b.TotalDays<>CASE WHEN dt.Delta<86400000 THEN 1 ELSE CONVERT(int,dt.Delta/86400000) END
          OR b.Hours<>CONVERT(int,(dt.Delta%86400000)/3600000) OR NULLIF(TRIM(b.No),N'') IS NULL
          OR (v.Id IS NOT NULL AND (v.BranchId<>b.PickUpLocationId OR v.VehicleTypeId<>b.VehicleTypeId
                    OR (b.MakeAndModelId IS NOT NULL AND v.CarModelId<>b.MakeAndModelId))));
    INSERT @Counts VALUES(N'New legacy bookings with duration or invalid vehicle corrected',@@ROWCOUNT);

    -- Match the native quotation aggregate's archived child policy. No financial records are deleted.
    UPDATE i SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
      FROM dbo.RentalQuotationItem i JOIN dbo.RentalQuotation q ON q.Id=i.RentalQuotationId AND q.SubscriptionId=i.SubscriptionId
      WHERE i.SubscriptionId=@Tenant AND ISNULL(i.IsDeleted,0)=0 AND q.IsDeleted=1;
    INSERT @Counts VALUES(N'Archived quotation children reconciled',@@ROWCOUNT);

    UPDATE q SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
      FROM dbo.RentalQuotation q JOIN dbo.Branch b ON b.Id=q.BranchId AND b.SubscriptionId=q.SubscriptionId AND b.IsDeleted=1
      WHERE q.SubscriptionId=@Tenant AND q.Id=12 AND ISNULL(q.IsDeleted,0)=0
        AND q.InternalApproval=0 AND q.CustomerApproval=0 AND q.Total=0 AND q.GrandTotal=0
        AND NOT EXISTS(SELECT 1 FROM dbo.RentalQuotationItem i WHERE i.RentalQuotationId=q.Id AND i.SubscriptionId=@Tenant AND ISNULL(i.IsDeleted,0)=0)
        AND NOT EXISTS(SELECT 1 FROM dbo.RentalMasterAgreement m WHERE m.QuotationId=q.Id AND m.SubscriptionId=@Tenant AND ISNULL(m.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Empty pending quotation on archived branch archived',@@ROWCOUNT);

    -- Existing draft 5 is independent. Derive totals from stored lines and the domain's documented legacy VAT default.
    UPDATE q SET Total=c.Total,GrandTotal=ROUND(c.Total-ROUND(c.Total*q.Discount/100.0,2),2),IsChanged=1
      FROM dbo.RentalQuotation q
      CROSS APPLY (SELECT COUNT_BIG(*) Qty,SUM(x.Subtotal+ROUND(x.Subtotal*COALESCE(i.TaxPercent,5.0)/100.0,2)) Total
        FROM dbo.RentalQuotationItem i CROSS APPLY (SELECT ROUND(i.RatePerMonth*i.Units*i.PeriodInMonths,2) Subtotal) x
        WHERE i.SubscriptionId=@Tenant AND i.RentalQuotationId=q.Id AND ISNULL(i.IsDeleted,0)=0) c
      WHERE q.SubscriptionId=@Tenant AND q.Id=5 AND ISNULL(q.IsDeleted,0)=0 AND q.InternalApproval=0 AND q.CustomerApproval=0
        AND c.Qty>0 AND NOT EXISTS(SELECT 1 FROM dbo.RentalMasterAgreement m WHERE m.QuotationId=q.Id AND m.SubscriptionId=@Tenant AND ISNULL(m.IsDeleted,0)=0)
        AND (q.Total<>c.Total OR q.GrandTotal<>ROUND(c.Total-ROUND(c.Total*q.Discount/100.0,2),2));
    INSERT @Counts VALUES(N'Independent draft quotation totals corrected',@@ROWCOUNT);

    -- Check the same protective boundaries as the void operation, including textual invoice links.
    IF EXISTS(SELECT 1 FROM dbo.RentalAgreement WHERE Id=117 AND IsVoided=0)
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM dbo.Agreement a JOIN dbo.RentalAgreement r ON r.Id=a.Id
           JOIN dbo.Agreement kept ON kept.Id=116 AND kept.SubscriptionId=a.SubscriptionId
           JOIN dbo.RentalAgreement kr ON kr.Id=kept.Id
           WHERE a.SubscriptionId=@Tenant AND a.Id=117 AND ISNULL(a.IsDeleted,0)=0 AND ISNULL(kept.IsDeleted,0)=0
             AND a.IsClosed=0 AND a.Invoiced=0 AND kept.IsClosed=0 AND kept.Invoiced=0 AND kr.IsVoided=0
             AND r.SourceBookingId IS NULL AND kr.SourceBookingId IS NULL AND a.Deposit=0 AND a.Advance=0
             AND NOT EXISTS (SELECT a.VehicleId,a.CustomerId,a.CustomerType,a.BranchId,a.DateAndTime,a.MakeAndModelId,
                   a.DriverId,a.TotalCharges,a.Discount,a.TaxPercent,r.Type,r.ReturnDateAndTime,r.RentalMasterAgreementId,r.SelectedVehicleTypeId,r.SettlementStatus,r.SettlementVersion
                EXCEPT SELECT kept.VehicleId,kept.CustomerId,kept.CustomerType,kept.BranchId,kept.DateAndTime,kept.MakeAndModelId,
                   kept.DriverId,kept.TotalCharges,kept.Discount,kept.TaxPercent,kr.Type,kr.ReturnDateAndTime,kr.RentalMasterAgreementId,kr.SelectedVehicleTypeId,kr.SettlementStatus,kr.SettlementVersion))
            THROW 51305,'The duplicate rental agreement no longer matches the retained row.',1;

        IF (SELECT COUNT(*) FROM dbo.BookingCharge WHERE SubscriptionId=@Tenant AND AgreementId=116 AND ISNULL(IsDeleted,0)=0)<>8
           OR (SELECT COUNT(*) FROM dbo.BookingCharge WHERE SubscriptionId=@Tenant AND AgreementId=117 AND ISNULL(IsDeleted,0)=0)<>8
           OR EXISTS (SELECT ChargeType,Rate,RateUnit,TotalCharge,IsSelected,AllowedPerDay,Excess,ExcessRate,Included,InvoiceToDriver
              FROM dbo.BookingCharge WHERE SubscriptionId=@Tenant AND AgreementId=117 AND ISNULL(IsDeleted,0)=0
              EXCEPT
              SELECT ChargeType,Rate,RateUnit,TotalCharge,IsSelected,AllowedPerDay,Excess,ExcessRate,Included,InvoiceToDriver
              FROM dbo.BookingCharge WHERE SubscriptionId=@Tenant AND AgreementId=116 AND ISNULL(IsDeleted,0)=0)
            THROW 51306,'The duplicate agreement charges no longer match.',1;

        DECLARE @DependencyChecks nvarchar(max),@Dependencies bigint=0;
        SELECT @DependencyChecks=STRING_AGG(CONVERT(nvarchar(max),N'SELECT COUNT_BIG(*) C FROM dbo.'+QUOTENAME(t.name)
          +N' d WHERE d.SubscriptionId=@Tenant AND d.'+QUOTENAME(c.name)+N'=117'
          +CASE WHEN COL_LENGTH(N'dbo.'+QUOTENAME(t.name),N'IsDeleted') IS NOT NULL THEN N' AND ISNULL(d.IsDeleted,0)=0' ELSE N'' END),N' UNION ALL ')
        FROM sys.tables t JOIN sys.columns c ON c.object_id=t.object_id WHERE t.schema_id=SCHEMA_ID(N'dbo')
          AND COL_LENGTH(N'dbo.'+QUOTENAME(t.name),N'SubscriptionId') IS NOT NULL
          AND c.name IN (N'AgreementId',N'RentalAgreementId') AND t.name NOT IN (N'BookingCharge',N'RentalAgreementLog');
        SET @DependencyChecks=N'SELECT @Dependencies=COALESCE(SUM(C),0) FROM ('+@DependencyChecks+N') Checks;';
        EXEC sys.sp_executesql @DependencyChecks,N'@Tenant int,@Dependencies bigint OUTPUT',@Tenant,@Dependencies OUTPUT;
        DECLARE @DuplicateNumber nvarchar(max)=(SELECT No FROM dbo.Agreement WHERE SubscriptionId=@Tenant AND Id=117);
        IF @Dependencies>0
           OR EXISTS(SELECT 1 FROM dbo.InvoiceBase WHERE SubscriptionId=@Tenant AND AgreementNo=@DuplicateNumber AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.OpeningBalanceDeposit WHERE SubscriptionId=@Tenant AND AgreementNo=@DuplicateNumber AND ISNULL(IsDeleted,0)=0)
           OR EXISTS(SELECT 1 FROM dbo.OpeningBalanceCustomer WHERE SubscriptionId=@Tenant AND AgreementNo=@DuplicateNumber AND ISNULL(IsDeleted,0)=0)
            THROW 51307,'The duplicate candidate has a financial or operational dependency.',1;

        UPDATE dbo.RentalAgreement SET IsVoided=1,VoidReason=N'Duplicate experimental agreement. Original retained as record 116.',
               VoidedDate=@Now,VoidedBy=@Actor WHERE Id=117 AND IsVoided=0;
        INSERT @Counts VALUES(N'Unposted duplicate rental agreement voided',@@ROWCOUNT);
        INSERT dbo.RentalAgreementLog (RentalAgreementId,Detail,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
          VALUES (117,N'Duplicate test agreement voided. Agreement 116 retained.',@Tenant,0,NEWID(),1,1,0,@Now,@Actor);
    END;

    -- These entries are outside the underlying contract dates and had no approving or invoice evidence.
    UPDATE d SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
      FROM dbo.DriverTimeSheet d JOIN dbo.Agreement a ON a.Id=d.AgreementId AND a.SubscriptionId=d.SubscriptionId
      JOIN dbo.RentalAgreement r ON r.Id=a.Id
      WHERE d.SubscriptionId=@Tenant AND d.Id IN(1,4,5,6,7) AND ISNULL(d.IsDeleted,0)=0 AND a.Invoiced=0 AND a.IsClosed=0
        AND (CONVERT(date,d.WorkDay)<CONVERT(date,a.DateAndTime) OR CONVERT(date,d.WorkDay)>CONVERT(date,r.ReturnDateAndTime))
        AND NOT EXISTS(SELECT 1 FROM dbo.DocumentApprovalRun u WHERE u.SubscriptionId=@Tenant AND u.DocumentType=N'DriverTimeSheet'
                       AND u.RecordId=d.Id AND ISNULL(u.IsDeleted,0)=0 AND u.Status IN(0,1))
        AND NOT EXISTS(SELECT 1 FROM dbo.RentalInvoiceItem f WHERE f.SubscriptionId=@Tenant AND f.RentalAgreementId=a.Id AND ISNULL(f.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Unapproved timesheets outside contract dates archived',@@ROWCOUNT);

    -- Only labels on named legacy card fixtures. Keep their discounts, validity, assignments and status.
    UPDATE c SET Name=CONCAT(N'Legacy Demo Tariff Card ',RIGHT(CONCAT(N'00',c.Id),2)),IsChanged=1
      FROM dbo.TariffCard c JOIN (VALUES
        (1,N'AhmedTestBeforeDeploy2025/11/07'),(2,N'Card 2'),(3,N'string'),(15,N'test'),(16,N'qw'),
        (17,N'fgzdfvzxcvzxcv'),(18,N'AhmedTest/2025/11/058'),(21,N'ASD')
      ) old(Id,PreviousName) ON old.Id=c.Id AND old.PreviousName=c.Name
      WHERE c.SubscriptionId=@Tenant AND ISNULL(c.IsDeleted,0)=0;
    INSERT @Counts VALUES(N'Tariff card placeholder titles corrected',@@ROWCOUNT);

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END Result;
    SELECT Area,Affected FROM @Counts WHERE Affected<>0 ORDER BY Area;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO

-- Add explicit training identifiers to unnumbered and independent legacy quotation drafts.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0,@Tenant int=1007,@Changed int;
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1' OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106',N'SQL5106.site4now.net')
    THROW 51330,'Unexpected Sigma experimental target.',1;
BEGIN TRY
    BEGIN TRANSACTION;
    UPDATE d SET No=p.DemoNo,IsChanged=1
    FROM dbo.RentalQuotation d JOIN (VALUES(5,N'DEMO-RNT-QUOTE-LEGACY-005'),(31,N'DEMO-RNT-QUOTE-LEGACY-031')) p(Id,DemoNo) ON p.Id=d.Id
    WHERE d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0 AND d.InternalApproval=0 AND d.CustomerApproval=0
      AND NULLIF(TRIM(d.No),N'') IS NULL
      AND NOT EXISTS(SELECT 1 FROM dbo.RentalMasterAgreement m WHERE m.SubscriptionId=@Tenant AND m.QuotationId=d.Id AND ISNULL(m.IsDeleted,0)=0)
      AND NOT EXISTS(SELECT 1 FROM dbo.RentalQuotation existing WHERE existing.SubscriptionId=@Tenant AND existing.No=p.DemoNo AND existing.Id<>d.Id);
    SET @Changed=@@ROWCOUNT;
    IF (SELECT COUNT(*) FROM dbo.RentalQuotation WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0
         AND ((Id=5 AND No=N'DEMO-RNT-QUOTE-LEGACY-005') OR (Id=31 AND No=N'DEMO-RNT-QUOTE-LEGACY-031')))<>2
      THROW 51331,'Legacy draft documentation identifiers did not resolve.',1;
    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END Result,@Changed AS NumberedDrafts;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
