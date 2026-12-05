-- Rehearses and rolls back by default. Uses the same default customer group as the application.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Tenant int = 1007, @Commit bit = 0, @DefaultGroupId int = 9;
DECLARE @Reviewed table (Id int PRIMARY KEY, PartnerType int NOT NULL);
INSERT @Reviewed VALUES (351,0),(353,0),(356,0),(358,0),(359,0),(473,0),(489,0),
    (589,0),(590,0),(591,0),(592,0),(379,1),(385,1),(390,1),(392,1),(394,1),(395,1),(399,1),
    (400,1),(402,1),(403,1),(405,1),(408,1),(413,1),(475,1);

IF DB_NAME() <> N'db_a82a9c_sigmaoperations1'
    OR LOWER(CONVERT(nvarchar(128), SERVERPROPERTY('ServerName'))) NOT IN (N'sql5106', N'sql5106.site4now.net')
    THROW 51520, 'Unexpected Sigma experimental target.', 1;

BEGIN TRY
    BEGIN TRANSACTION;
    DECLARE @LockResult int;
    EXEC @LockResult = sys.sp_getapplock
        @Resource = N'Unique:SiGma.Helpers.Models.Companies.Company:1007', @LockMode = 'Exclusive',
        @LockOwner = 'Transaction', @LockTimeout = 10000;
    IF @LockResult < 0 THROW 51521, 'Could not acquire the Company writer lock.', 1;
    EXEC @LockResult = sys.sp_getapplock
        @Resource = N'Unique:SiGma.Helpers.Models.Customers.IndividualPartner:1007', @LockMode = 'Exclusive',
        @LockOwner = 'Transaction', @LockTimeout = 10000;
    IF @LockResult < 0 THROW 51522, 'Could not acquire the IndividualPartner writer lock.', 1;

    IF (SELECT COUNT(*) FROM dbo.ContactGroup WHERE SubscriptionId = @Tenant AND [Type] = 2
            AND IsDefault = 1 AND IsActive = 1 AND ISNULL(IsDeleted, 0) = 0) <> 1
        OR NOT EXISTS (
            SELECT 1 FROM dbo.ContactGroup g JOIN dbo.LinkAccounts l
                ON l.SubscriptionId = g.SubscriptionId AND l.Value = g.Id
            JOIN dbo.Account a ON a.SubscriptionId = g.SubscriptionId AND a.Id = l.AccountId
            WHERE g.Id = @DefaultGroupId AND g.SubscriptionId = @Tenant AND g.[Type] = 2
                AND g.IsDefault = 1 AND g.IsActive = 1 AND ISNULL(g.IsDeleted, 0) = 0
                AND l.[Type] = 3 AND l.SubType = 2 AND ISNULL(l.JobType, 0) = 0 AND l.LinkSection = 0
                AND ISNULL(l.IsDeleted, 0) = 0 AND a.Id = 193 AND a.AllowChildren = 0
                AND a.IsActive = 1 AND ISNULL(a.IsDeleted, 0) = 0)
        THROW 51523, 'The canonical default group or its posting account changed.', 1;

    DECLARE @Eligible table (Id int PRIMARY KEY, PartnerType int NOT NULL);
    INSERT @Eligible
    SELECT p.Id, p.PartnerType
    FROM @Reviewed r JOIN dbo.Partner p ON p.Id = r.Id AND p.PartnerType = r.PartnerType
    JOIN dbo.Branch b ON b.Id = p.BranchId AND b.SubscriptionId = @Tenant AND b.IsActive = 1 AND ISNULL(b.IsDeleted, 0) = 0
    LEFT JOIN dbo.IndividualPartner i ON i.Id = p.Id
    LEFT JOIN dbo.Company c ON c.Id = p.Id
    WHERE p.SubscriptionId = @Tenant AND p.IsActive = 1 AND p.IsInactive = 0 AND ISNULL(p.IsDeleted, 0) = 0
        AND ((p.PartnerType = 0 AND i.Id IS NOT NULL AND i.ContactGroupId IS NULL)
          OR (p.PartnerType = 1 AND c.Id IS NOT NULL AND c.ContactGroupId IS NULL))
        AND NOT EXISTS (SELECT 1 FROM dbo.Agreement d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.Booking d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.CollectionMovement d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.CreditNote d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.CustomerDepositRefund d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.DebitNote d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.DeliveryMovement d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.InvoiceBase d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.JournalVoucherDetail d WHERE d.SubscriptionId = @Tenant AND d.PartnerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.LeaseMasterAgreement d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.LeaseQuotation d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.OpeningBalanceCustomer d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.OpeningBalanceDeposit d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.Payment d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.PDCReceivable d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.Receipt d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.RentalMasterAgreement d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.RentalQuotation d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.SalesAgreement d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0)
        AND NOT EXISTS (SELECT 1 FROM dbo.SalesQuotation d WHERE d.SubscriptionId = @Tenant AND d.CustomerId = p.Id AND ISNULL(d.IsDeleted, 0) = 0);

    UPDATE i SET ContactGroupId = @DefaultGroupId
    FROM dbo.IndividualPartner i JOIN @Eligible e ON e.Id = i.Id
    WHERE e.PartnerType = 0 AND i.ContactGroupId IS NULL;
    DECLARE @Individuals int = @@ROWCOUNT;
    UPDATE c SET ContactGroupId = @DefaultGroupId
    FROM dbo.Company c JOIN @Eligible e ON e.Id = c.Id
    WHERE e.PartnerType = 1 AND c.ContactGroupId IS NULL;
    DECLARE @Companies int = @@ROWCOUNT;
    IF @Individuals + @Companies <> (SELECT COUNT(*) FROM @Eligible) THROW 51524, 'Group repair count mismatch.', 1;

    IF @Commit = 1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN N'Committed' ELSE N'Rolled back' END AS Outcome,
        @Individuals AS Individuals, @Companies AS Companies;
    SELECT Id, PartnerType FROM @Eligible ORDER BY PartnerType, Id;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
