-- Customers demo readiness for the reviewed hosted development fixture.
-- Default execution rehearses the exact changes and rolls back.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

DECLARE @Commit bit = 0, @Tenant int = 1007, @Actor nvarchar(50) = N'demo-customers-2026-12-02';
DECLARE @Now datetime2 = SYSUTCDATETIME();
DECLARE @LocalNow datetime2 = CONVERT(datetime2, @Now AT TIME ZONE 'UTC' AT TIME ZONE 'Egypt Standard Time');
DECLARE @Result table (Change nvarchar(80), Affected int);
DECLARE @ReviewedCompanies table (Id int PRIMARY KEY);
INSERT @ReviewedCompanies VALUES (121),(124),(133),(139),(145),(150),(156),(160),(163),(164),
    (165),(166),(169),(172),(175),(177),(182),(185),(188),(202),(212),(217),(222),(229),(369),(405),(408);

IF DB_NAME() <> N'db_a82a9c_sigmaoperations1'
    OR LOWER(CONVERT(nvarchar(128), SERVERPROPERTY('ServerName'))) NOT IN (N'sql5106', N'sql5106.site4now.net')
    THROW 51500, 'Unexpected Sigma experimental target.', 1;

BEGIN TRY
    BEGIN TRANSACTION;
    DECLARE @LockResult int;
    EXEC @LockResult = sys.sp_getapplock
        @Resource = N'Unique:SiGma.Helpers.Models.Companies.Company:1007', @LockMode = 'Exclusive',
        @LockOwner = 'Transaction', @LockTimeout = 10000;
    IF @LockResult < 0 THROW 51501, 'Could not acquire the Company writer lock.', 1;

    IF (SELECT COUNT(*) FROM @ReviewedCompanies ids JOIN dbo.Company c ON c.Id = ids.Id
        JOIN dbo.Partner p ON p.Id = c.Id AND p.SubscriptionId = @Tenant
        WHERE p.PartnerType = 1 AND ISNULL(p.IsDeleted, 0) = 0) <> 27
        THROW 51502, 'The reviewed company fixture changed.', 1;

    DECLARE @BlankCodes int = (SELECT COUNT(*) FROM @ReviewedCompanies ids JOIN dbo.Partner p ON p.Id = ids.Id
        WHERE p.SubscriptionId = @Tenant AND NULLIF(LTRIM(RTRIM(p.No)), N'') IS NULL);
    IF @BlankCodes NOT IN (0, 27) THROW 51503, 'The reviewed company code set changed.', 1;

    IF @BlankCodes > 0
    BEGIN
        DECLARE @SettingsId int = (SELECT TOP (1) Id FROM dbo.SettingsDocumentNumberModel
            WHERE SubscriptionId = @Tenant AND ISNULL(IsDeleted, 0) = 0 ORDER BY Id DESC);
        IF NOT EXISTS (SELECT 1 FROM dbo.SettingsDocumentNumberModel WHERE Id = @SettingsId AND SubscriptionId = @Tenant
            AND CustomersIsManual = 0 AND CustomersCompanyCodePrefix = N'COMP'
            AND CustomersIncludeBranchCode = 0 AND CustomersNumericPartLength = 0)
            THROW 51504, 'The reviewed Company numbering policy changed.', 1;

        -- DocumentType.Company is 39. Use the existing sequence or the same trailing-digit seed as CodeCreateService.
        DECLARE @CounterId int, @Previous bigint;
        SELECT @CounterId = Id, @Previous = CurrentValue FROM dbo.DocumentNumberCounter WITH (UPDLOCK, HOLDLOCK)
            WHERE SubscriptionId = @Tenant AND DocumentType = 39;
        IF @CounterId IS NULL
        BEGIN
            SELECT @Previous = COALESCE(MAX(COALESCE(TRY_CONVERT(bigint, NULLIF(RIGHT(p.No,
                PATINDEX(N'%[^0-9]%', REVERSE(p.No COLLATE Latin1_General_100_BIN2) + N'X') - 1), N'')), 0)), 0)
            FROM dbo.Partner p JOIN dbo.Company c ON c.Id = p.Id
            WHERE p.SubscriptionId = @Tenant AND p.No IS NOT NULL;
        END;

        DECLARE @Codes table (Id int PRIMARY KEY, NewNo nvarchar(50) NOT NULL UNIQUE);
        INSERT @Codes (Id, NewNo)
        SELECT Id, CONCAT(N'COMP-', @Previous + ROW_NUMBER() OVER (ORDER BY Id)) FROM @ReviewedCompanies;
        IF EXISTS (SELECT 1 FROM @Codes codes JOIN dbo.Partner p ON p.No = codes.NewNo WHERE p.SubscriptionId = @Tenant)
            THROW 51505, 'A reserved number is already in use.', 1;

        IF @CounterId IS NULL
            INSERT dbo.DocumentNumberCounter (DocumentType, CurrentValue, SubscriptionId, IsDeleted, GUID,
                IsActive, IsValid, IsChanged, CreatedAt, CreatedBy)
            VALUES (39, @Previous + @BlankCodes, @Tenant, 0, NEWID(), 1, 1, 1, @Now, @Actor);
        ELSE
            UPDATE dbo.DocumentNumberCounter SET CurrentValue = @Previous + @BlankCodes, IsChanged = 1
            WHERE Id = @CounterId AND SubscriptionId = @Tenant AND DocumentType = 39;

        UPDATE p SET No = codes.NewNo, IsChanged = 1
        FROM dbo.Partner p JOIN @Codes codes ON codes.Id = p.Id
        WHERE p.SubscriptionId = @Tenant AND NULLIF(LTRIM(RTRIM(p.No)), N'') IS NULL;
        IF @@ROWCOUNT <> @BlankCodes THROW 51506, 'The reservation and backfill sizes differ.', 1;
        INSERT @Result VALUES (N'Company codes backfilled', @BlankCodes);
    END;

    IF NOT EXISTS (SELECT 1 FROM dbo.FollowUps WHERE SubscriptionId = @Tenant AND Id = 4 AND CustomerId = 9
        AND ISNULL(IsDeleted, 0) = 0 AND [DateTime] = CONVERT(datetime2(3), N'2026-03-09T23:07:22.958')
        AND (NextFollowup IS NULL OR NextFollowup = CONVERT(datetime2(3), N'2026-03-08T23:09:05')))
        THROW 51507, 'The historical follow-up no longer matches the review.', 1;

    UPDATE dbo.FollowUps SET NextFollowup = NULL, IsChanged = 1
    WHERE SubscriptionId = @Tenant AND Id = 4 AND CustomerId = 9 AND NextFollowup IS NOT NULL;
    INSERT @Result VALUES (N'Invalid optional next date cleared', @@ROWCOUNT);

    IF EXISTS (SELECT 1 FROM dbo.FollowUps WHERE SubscriptionId = @Tenant AND No = N'DEMO-CUST-FOLLOWUP-01'
        AND (CustomerId <> 610 OR ISNULL(IsDeleted, 0) <> 0 OR CreatedBy <> @Actor))
        THROW 51508, 'The demo appointment identifier is already reserved.', 1;

    IF NOT EXISTS (SELECT 1 FROM dbo.FollowUps WHERE SubscriptionId = @Tenant AND No = N'DEMO-CUST-FOLLOWUP-01')
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM dbo.Partner p JOIN dbo.Company c ON c.Id = p.Id
            JOIN dbo.Branch b ON b.Id = p.BranchId AND b.SubscriptionId = @Tenant AND ISNULL(b.IsDeleted, 0) = 0 AND b.IsActive = 1
            WHERE p.Id = 610 AND p.SubscriptionId = @Tenant AND p.PartnerType = 1 AND p.BranchId = 20
                AND p.IsActive = 1 AND p.IsInactive = 0 AND ISNULL(p.IsDeleted, 0) = 0
                AND CONVERT(date, p.CreatedAt) = '2026-12-01')
            THROW 51509, 'The fictional company fixture no longer matches the review.', 1;

        INSERT dbo.FollowUps (CustomerId, [DateTime], Notes, NextFollowup, SubscriptionId,
            No, IsDeleted, GUID, IsActive, IsValid, IsChanged, CreatedAt, CreatedBy, IsPromised)
        VALUES (610, @LocalNow, N'Demo appointment for the Customers follow-up history and report.',
            DATEADD(day, 1, CONVERT(date, @LocalNow)), @Tenant, N'DEMO-CUST-FOLLOWUP-01', 0, NEWID(), 1, 1, 1,
            @Now, @Actor, 0);
        INSERT @Result VALUES (N'Upcoming demo appointment added', @@ROWCOUNT);
    END;

    IF EXISTS (SELECT 1 FROM @ReviewedCompanies ids JOIN dbo.Partner p ON p.Id = ids.Id
        WHERE p.SubscriptionId = @Tenant AND NULLIF(LTRIM(RTRIM(p.No)), N'') IS NULL)
        OR NOT EXISTS (SELECT 1 FROM dbo.FollowUps WHERE SubscriptionId = @Tenant
            AND No = N'DEMO-CUST-FOLLOWUP-01' AND CustomerId = 610 AND NextFollowup >= CONVERT(date, [DateTime]))
        THROW 51510, 'The code or appointment result did not verify.', 1;

    IF @Commit = 1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN N'Committed' ELSE N'Rolled back' END AS Outcome;
    SELECT Change, Affected FROM @Result WHERE Affected <> 0 ORDER BY Change;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
