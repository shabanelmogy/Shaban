-- Rental demo follow-up for hosted Sigma experimental subscription 1007.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0,@Tenant int=1007;
DECLARE @Actor nvarchar(50)=N'rental-demo-followup-2026-12-02',@Now datetime2=SYSUTCDATETIME();
DECLARE @Counts table (Area nvarchar(100),Affected int);
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1' OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN(N'SQL5106',N'SQL5106.site4now.net')
    THROW 51340,'Unexpected Sigma experimental target.',1;
BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE t SET IsInactive=1,IsChanged=1
    FROM dbo.Tariff t JOIN dbo.VehicleType v ON v.Id=t.VehicleTypeId AND v.SubscriptionId=t.SubscriptionId
    WHERE t.SubscriptionId=@Tenant AND t.Id IN(3,8,9) AND ISNULL(t.IsDeleted,0)=0
      AND t.IsInactive=0 AND t.Type=0 AND t.TariffCardId IS NULL AND v.IsInactive=1 AND ISNULL(v.IsDeleted,0)=0
      AND NOT EXISTS (SELECT 1 FROM dbo.TariffRentalRate r WHERE r.SubscriptionId=@Tenant AND r.TariffId=t.Id);
    INSERT @Counts VALUES(N'Unpriced defaults for inactive classes deactivated',@@ROWCOUNT);

    IF (SELECT COUNT(*) FROM dbo.Tariff t JOIN dbo.VehicleType v ON v.Id=t.VehicleTypeId AND v.SubscriptionId=t.SubscriptionId
        WHERE t.SubscriptionId=@Tenant AND t.Id IN(3,8,9) AND ISNULL(t.IsDeleted,0)=0 AND t.IsInactive=1 AND v.IsInactive=1)<>3
        THROW 51341,'The reviewed legacy tariff scope changed.',1;

    -- Keep the old approved row and its original customer and quote.
    UPDATE m SET IsActive=0,IsChanged=1
    FROM dbo.RentalMasterAgreement m JOIN dbo.RentalQuotation q ON q.Id=m.QuotationId AND q.SubscriptionId=m.SubscriptionId
    WHERE m.SubscriptionId=@Tenant AND m.Id=2 AND m.QuotationId=32 AND m.ApprovalStatus=0
      AND ISNULL(m.IsDeleted,0)=0 AND m.IsActive=1 AND CONVERT(date,m.EndDate)<CONVERT(date,@Now)
      AND m.CustomerId<>q.CustomerId AND (q.InternalApproval<>1 OR q.CustomerApproval<>1)
      AND NOT EXISTS(SELECT 1 FROM dbo.RentalAgreement r JOIN dbo.Agreement a ON a.Id=r.Id
           WHERE a.SubscriptionId=@Tenant AND r.RentalMasterAgreementId=m.Id AND ISNULL(a.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Expired incompatible approved master deactivated',@@ROWCOUNT);

    -- The unapproved draft is removable under the current service and has no live agreement.
    UPDATE m SET IsDeleted=1,IsActive=0,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
    FROM dbo.RentalMasterAgreement m JOIN dbo.RentalQuotation q ON q.Id=m.QuotationId AND q.SubscriptionId=m.SubscriptionId
    WHERE m.SubscriptionId=@Tenant AND m.Id=3 AND m.QuotationId=32 AND m.ApprovalStatus=1
      AND ISNULL(m.IsDeleted,0)=0 AND ISNULL(q.IsDeleted,0)=0 AND m.CustomerId<>q.CustomerId
      AND NOT EXISTS(SELECT 1 FROM dbo.RentalAgreement r JOIN dbo.Agreement a ON a.Id=r.Id
           WHERE a.SubscriptionId=@Tenant AND r.RentalMasterAgreementId=m.Id AND ISNULL(a.IsDeleted,0)=0)
      AND NOT EXISTS(SELECT 1 FROM dbo.DocumentApprovalRun a WHERE a.SubscriptionId=@Tenant AND a.RecordId=m.Id
           AND a.DocumentType IN(N'RentalMasterAgreement',N'MasterAgreement') AND a.IsDeleted=0 AND a.Status IN(0,1));
    INSERT @Counts VALUES(N'Unapproved incompatible master draft archived',@@ROWCOUNT);

    IF NOT EXISTS(SELECT 1 FROM dbo.RentalMasterAgreement WHERE SubscriptionId=@Tenant AND Id=2 AND ApprovalStatus=0 AND IsActive=0 AND IsDeleted=0)
       OR NOT EXISTS(SELECT 1 FROM dbo.RentalMasterAgreement WHERE SubscriptionId=@Tenant AND Id=3 AND ApprovalStatus=1 AND IsDeleted=1)
       THROW 51342,'An intended master disposition did not resolve.',1;

    -- Separate training records preserve the pending approval exercise on the original demonstration quote.
    DECLARE @SourceQuote int=(SELECT q.Id FROM dbo.RentalQuotation q JOIN dbo.Partner p ON p.Id=q.CustomerId AND p.SubscriptionId=q.SubscriptionId
       WHERE q.SubscriptionId=@Tenant AND q.No=N'DEMO-RENTAL-QUOTE-01' AND q.CreatedBy=N'rental-demo-data-2026-12-02'
         AND q.IsDeleted=0 AND p.No=N'DEMO-CUST-01' AND p.IsDeleted=0 AND p.IsActive=1 AND p.IsInactive=0);
    IF @SourceQuote IS NULL OR (SELECT COUNT(*) FROM dbo.RentalQuotationItem i WHERE i.SubscriptionId=@Tenant AND i.RentalQuotationId=@SourceQuote AND i.IsDeleted=0)<>1
       THROW 51343,'The approved demo fixture source could not be verified.',1;

    DECLARE @Quote int=(SELECT Id FROM dbo.RentalQuotation WHERE SubscriptionId=@Tenant AND IsDeleted=0 AND No=N'DEMO-RENTAL-QUOTE-MASTER-01');
    IF @Quote IS NULL
    BEGIN
        INSERT dbo.RentalQuotation ([Date],Type,CustomerId,BranchId,Total,Discount,GrandTotal,Notes,SubscriptionId,No,IsDeleted,
          GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy,CustomerApproval,InternalApproval)
        SELECT CONVERT(date,@Now),Type,CustomerId,BranchId,Total,Discount,GrandTotal,
          N'Fictional, pre-approved training quotation for the master agreement exercise.',@Tenant,N'DEMO-RENTAL-QUOTE-MASTER-01',
          0,NEWID(),1,1,0,@Now,@Actor,1,1 FROM dbo.RentalQuotation WHERE Id=@SourceQuote AND SubscriptionId=@Tenant;
        SET @Quote=CONVERT(int,SCOPE_IDENTITY());
        INSERT dbo.RentalQuotationItem (CarModelId,VehicleTypeId,Description,Units,PeriodInMonths,RatePerMonth,RentalQuotationId,
           SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy,TaxPercent)
        SELECT CarModelId,VehicleTypeId,Description,Units,PeriodInMonths,RatePerMonth,@Quote,
           @Tenant,0,NEWID(),1,1,0,@Now,@Actor,TaxPercent
        FROM dbo.RentalQuotationItem WHERE SubscriptionId=@Tenant AND RentalQuotationId=@SourceQuote AND IsDeleted=0;
        INSERT @Counts VALUES(N'Approved training quotation created with matching line',@@ROWCOUNT);
    END;

    IF NOT EXISTS (SELECT 1 FROM dbo.RentalQuotation WHERE SubscriptionId=@Tenant AND Id=@Quote
       AND CreatedBy=@Actor AND IsActive=1 AND IsDeleted=0 AND CustomerApproval=1 AND InternalApproval=1)
       THROW 51344,'The reviewed training quotation no longer matches.',1;
    IF NOT EXISTS (SELECT 1 FROM dbo.RentalMasterAgreement WHERE SubscriptionId=@Tenant AND QuotationId=@Quote AND ISNULL(IsDeleted,0)=0)
    BEGIN
        INSERT dbo.RentalMasterAgreement (StartDate,EndDate,ApprovalStatus,CustomerId,QuotationId,Notes,SubscriptionId,No,IsDeleted,
          GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
        SELECT '2026-12-03T00:00:00','2027-01-02T00:00:00',1,CustomerId,Id,
          N'Fictional pending agreement for the internal approval exercise.',@Tenant,N'DEMO-RENTAL-MASTER-01',
          0,NEWID(),1,1,0,@Now,@Actor FROM dbo.RentalQuotation WHERE Id=@Quote AND SubscriptionId=@Tenant;
        INSERT @Counts VALUES(N'Pending training master agreement added',@@ROWCOUNT);
    END;
    IF NOT EXISTS (SELECT 1 FROM dbo.RentalMasterAgreement m JOIN dbo.RentalQuotation q ON q.Id=m.QuotationId AND q.SubscriptionId=m.SubscriptionId
       WHERE m.SubscriptionId=@Tenant AND q.Id=@Quote AND m.No=N'DEMO-RENTAL-MASTER-01' AND m.CreatedBy=@Actor
         AND m.IsDeleted=0 AND m.IsActive=1 AND m.CustomerId=q.CustomerId)
        THROW 51345,'The training master does not match its quotation customer.',1;

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END Result;
    SELECT Area,Affected FROM @Counts WHERE Affected<>0 ORDER BY Area;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
