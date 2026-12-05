-- Verified experimental ERP subscription 1007. Default is a rolled-back rehearsal.
SET NOCOUNT ON;
SET XACT_ABORT ON;
DECLARE @Apply bit = 0;
DECLARE @Tenant int = 1007, @DefaultGroup int = 10, @PayableAccount int = 194;

IF DB_NAME() <> N'db_a82a9c_sigmaoperations1'
    THROW 51000, 'Unexpected ERP database.', 1;

BEGIN TRANSACTION;

IF NOT EXISTS (
    SELECT 1
    FROM dbo.ContactGroup g WITH (UPDLOCK, HOLDLOCK)
    JOIN dbo.LinkAccounts l ON l.SubscriptionId = @Tenant AND l.Value = g.Id AND l.Type = 3
         AND l.SubType = 3 AND ISNULL(l.JobType, 0) = 0 AND l.LinkSection = 0
         AND ISNULL(l.IsDeleted, 0) = 0
    JOIN dbo.Account a ON a.Id = l.AccountId AND a.SubscriptionId = @Tenant
    JOIN dbo.AccountTypeDefinition t ON t.Id = a.AccountTypeId
    WHERE g.Id = @DefaultGroup AND g.SubscriptionId = @Tenant AND g.Type = 3
          AND g.IsDefault = 1 AND ISNULL(g.IsDeleted, 0) = 0
          AND a.Id = @PayableAccount AND ISNULL(a.IsDeleted, 0) = 0
          AND a.IsActive = 1 AND a.AllowChildren = 0 AND t.Kind = N'Payable'
)
    THROW 51001, 'The verified default Supplier group/account is no longer eligible.', 1;

DECLARE @Expected TABLE (Id int PRIMARY KEY);
INSERT @Expected VALUES (311),(325),(326),(340),(426),(440),(449),(453),(454),(465),(467),(468),(469),(470),(486);

DECLARE @Before TABLE (Id int PRIMARY KEY, PreviousGroup int NULL);
INSERT @Before
SELECT s.Id, s.ContactGroupId
FROM dbo.Supplier s WITH (UPDLOCK, HOLDLOCK)
JOIN dbo.Partner p ON p.Id = s.Id AND p.SubscriptionId = @Tenant AND ISNULL(p.IsDeleted, 0) = 0
JOIN @Expected e ON e.Id = s.Id
LEFT JOIN dbo.ContactGroup g ON g.Id = s.ContactGroupId AND g.SubscriptionId = @Tenant AND ISNULL(g.IsDeleted, 0) = 0
WHERE g.Id IS NULL OR g.Type <> 3;

IF (SELECT COUNT(*) FROM @Before) <> (SELECT COUNT(*) FROM @Expected)
    THROW 51002, 'The invalid reviewed scope changed. Recheck before applying.', 1;

IF EXISTS (
    SELECT 1
    FROM @Before b
    JOIN dbo.JournalVoucherDetail d WITH (HOLDLOCK) ON d.PartnerId = b.Id AND d.SubscriptionId = @Tenant
    JOIN dbo.JournalVoucher j WITH (HOLDLOCK) ON j.Id = d.JournalVoucherId AND j.SubscriptionId = @Tenant
    WHERE ISNULL(d.IsDeleted, 0) = 0 AND ISNULL(j.IsDeleted, 0) = 0 AND j.IsPosted = 1 AND j.IsVoided = 0
)
    THROW 51003, 'A reviewed supplier now has effective posted movements.', 1;

UPDATE s SET ContactGroupId = @DefaultGroup
FROM dbo.Supplier s
JOIN @Before b ON b.Id = s.Id;
DECLARE @Updated int = @@ROWCOUNT;

IF @Updated <> (SELECT COUNT(*) FROM @Expected)
    THROW 51004, 'Unexpected update count.', 1;

DECLARE @InvalidAfter int = (
    SELECT COUNT(*)
    FROM dbo.Supplier s
    JOIN dbo.Partner p ON p.Id = s.Id AND p.SubscriptionId = @Tenant AND ISNULL(p.IsDeleted, 0) = 0
    LEFT JOIN dbo.ContactGroup g ON g.Id = s.ContactGroupId AND g.SubscriptionId = @Tenant AND ISNULL(g.IsDeleted, 0) = 0
    WHERE g.Id IS NULL OR g.Type <> 3
);

IF @InvalidAfter <> 0
    THROW 51005, 'Invalid Supplier groups remain in the verified tenant.', 1;

SELECT b.Id AS SupplierId, b.PreviousGroup, s.ContactGroupId AS CorrectedGroup
FROM @Before b JOIN dbo.Supplier s ON s.Id = b.Id ORDER BY b.Id;

IF @Apply = 1 COMMIT TRANSACTION;
ELSE ROLLBACK TRANSACTION;

SELECT @Tenant AS SubscriptionId, @Apply AS Committed, @Updated AS SuppliersUpdated,
       @InvalidAfter AS InvalidGroupsAfter, @PayableAccount AS VerifiedDefaultAccount;
