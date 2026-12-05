-- Customer list fixtures, verified Sigma development subscription 1007.
-- sqlcmd variable Commit must be 0 for rehearsal or 1 for an authorized write.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Tenant int=1007, @Branch int=20, @Group int=9, @Commit bit=CONVERT(bit,'$(Commit)');
IF DB_NAME() <> N'db_a82a9c_sigmaoperations1'
    OR LOWER(CONVERT(nvarchar(128), SERVERPROPERTY('ServerName'))) NOT IN (N'sql5106',N'sql5106.site4now.net')
    THROW 51600,'Unexpected Sigma experimental target.',1;

BEGIN TRY
    BEGIN TRANSACTION;
    DECLARE @Lock int;
    EXEC @Lock=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Companies.Company:1007',
        @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @Lock < 0 THROW 51601,'Company writer lock unavailable.',1;
    EXEC @Lock=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Customers.IndividualPartner:1007',
        @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @Lock < 0 THROW 51602,'Individual writer lock unavailable.',1;

    IF NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE Id=@Branch AND SubscriptionId=@Tenant AND IsActive=1 AND ISNULL(IsDeleted,0)=0)
        THROW 51603,'Demo branch unavailable.',1;
    IF (SELECT COUNT(*) FROM dbo.ContactGroup WHERE SubscriptionId=@Tenant AND [Type]=2
            AND IsDefault=1 AND IsActive=1 AND ISNULL(IsDeleted,0)=0) <> 1
        OR NOT EXISTS (SELECT 1 FROM dbo.ContactGroup g JOIN dbo.LinkAccounts l
                ON l.SubscriptionId=g.SubscriptionId AND l.Value=g.Id
            JOIN dbo.Account a ON a.SubscriptionId=g.SubscriptionId AND a.Id=l.AccountId
            WHERE g.Id=@Group AND g.SubscriptionId=@Tenant AND g.[Type]=2 AND g.IsDefault=1
                AND g.IsActive=1 AND ISNULL(g.IsDeleted,0)=0 AND l.[Type]=3 AND l.SubType=2
                AND ISNULL(l.JobType,0)=0 AND l.LinkSection=0 AND ISNULL(l.IsDeleted,0)=0
                AND a.Id=193 AND a.AllowChildren=0 AND a.IsActive=1 AND ISNULL(a.IsDeleted,0)=0)
        THROW 51604,'Default customer group or receivables account changed.',1;

    DECLARE @Legacy table (Id int PRIMARY KEY);
    INSERT @Legacy VALUES (99),(117),(126),(312),(314),(315),(316),(317);

    IF (SELECT COUNT(*) FROM @Legacy target JOIN dbo.Partner p ON p.Id=target.Id
        JOIN dbo.Customer c ON c.Id=p.Id JOIN dbo.PersonBase pb ON pb.Id=p.Id
        LEFT JOIN dbo.Driver d ON d.Id=p.Id LEFT JOIN dbo.Staff s ON s.Id=p.Id
        WHERE p.SubscriptionId=@Tenant AND p.PartnerType=0 AND ISNULL(p.IsDeleted,0)=0
            AND d.Id IS NULL AND s.Id IS NULL AND pb.DateOfBirth <= CONVERT(date,GETDATE())
            AND CHARINDEX(N' ',LTRIM(RTRIM(p.Name))) BETWEEN 2 AND 101
            AND LEN(SUBSTRING(LTRIM(RTRIM(p.Name)),CHARINDEX(N' ',LTRIM(RTRIM(p.Name)))+1,4000)) BETWEEN 1 AND 100) <> 8
        THROW 51605,'The reviewed legacy identity set or its source values changed.',1;

    INSERT dbo.MemberPartner (Id,FirstName,LastName)
    SELECT p.Id,LEFT(n.DisplayName,sep.Position-1),LTRIM(SUBSTRING(n.DisplayName,sep.Position+1,4000))
    FROM @Legacy target JOIN dbo.Partner p ON p.Id=target.Id
    CROSS APPLY (VALUES (LTRIM(RTRIM(p.Name)))) n(DisplayName)
    CROSS APPLY (VALUES (CHARINDEX(N' ',n.DisplayName))) sep(Position)
    WHERE NOT EXISTS (SELECT 1 FROM dbo.MemberPartner m WHERE m.Id=p.Id);
    DECLARE @Members int=@@ROWCOUNT;

    -- ResidenceStatus.Resident is the current editor's starting value.
    INSERT dbo.IndividualPartner (Id,ResidenceStatus,BirthDate)
    SELECT pb.Id,0,pb.DateOfBirth FROM @Legacy target JOIN dbo.PersonBase pb ON pb.Id=target.Id
    WHERE NOT EXISTS (SELECT 1 FROM dbo.IndividualPartner i WHERE i.Id=pb.Id);
    DECLARE @Individuals int=@@ROWCOUNT;

    IF NOT EXISTS (SELECT 1 FROM dbo.SettingsDocumentNumberModel WHERE Id=(
            SELECT TOP (1) Id FROM dbo.SettingsDocumentNumberModel
            WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0 ORDER BY Id DESC)
        AND CustomersIsManual=0 AND CustomersIndividualCodePrefix=N'IND'
        AND CustomersIncludeBranchCode=0 AND CustomersNumericPartLength=0)
        THROW 51606,'Individual numbering policy changed.',1;
    DECLARE @Counter bigint;
    SELECT @Counter=CurrentValue FROM dbo.DocumentNumberCounter WITH (UPDLOCK,HOLDLOCK)
    WHERE SubscriptionId=@Tenant AND DocumentType=40;
    IF @Counter IS NULL THROW 51607,'Individual numbering counter unavailable.',1;
    DECLARE @Codes table (Id int PRIMARY KEY, Code nvarchar(50) UNIQUE);
    INSERT @Codes
    SELECT p.Id,CONCAT(N'IND-',@Counter+ROW_NUMBER() OVER (ORDER BY p.Id))
    FROM @Legacy target JOIN dbo.Partner p ON p.Id=target.Id
    WHERE NULLIF(LTRIM(RTRIM(p.No)),N'') IS NULL;
    IF EXISTS(SELECT 1 FROM @Codes c JOIN dbo.Partner p ON p.No=c.Code WHERE p.SubscriptionId=@Tenant)
        THROW 51608,'Proposed customer code already exists.',1;
    UPDATE p SET No=c.Code,IsChanged=1 FROM dbo.Partner p JOIN @Codes c ON c.Id=p.Id
    WHERE p.SubscriptionId=@Tenant AND NULLIF(LTRIM(RTRIM(p.No)),N'') IS NULL;
    DECLARE @Numbered int=@@ROWCOUNT;
    IF @Numbered<>(SELECT COUNT(*) FROM @Codes) THROW 51609,'Code update count mismatch.',1;
    IF @Numbered>0 UPDATE dbo.DocumentNumberCounter SET CurrentValue=@Counter+@Numbered,IsChanged=1
    WHERE SubscriptionId=@Tenant AND DocumentType=40;

    SELECT p.Id,p.PartnerType,IIF(b.Id IS NULL,1,0) NeedsBranch,
        IIF(g.Id IS NULL,1,0) NeedsGroup,IIF(bi.Id IS NULL,1,0) NeedsBilling
    INTO #Candidates
    FROM dbo.Partner p
    LEFT JOIN dbo.IndividualPartner i ON i.Id=p.Id AND p.PartnerType=0
    LEFT JOIN dbo.Company c ON c.Id=p.Id AND p.PartnerType=1
    LEFT JOIN dbo.Branch b ON b.Id=p.BranchId AND b.SubscriptionId=@Tenant AND b.IsActive=1 AND ISNULL(b.IsDeleted,0)=0
    LEFT JOIN dbo.ContactGroup g ON g.Id=COALESCE(i.ContactGroupId,c.ContactGroupId)
        AND g.SubscriptionId=@Tenant AND g.[Type]=2 AND g.IsActive=1 AND ISNULL(g.IsDeleted,0)=0
    LEFT JOIN dbo.PartnerBillingInfo bi ON bi.Id=p.BillingInfoId AND bi.SubscriptionId=@Tenant AND ISNULL(bi.IsDeleted,0)=0
    WHERE p.SubscriptionId=@Tenant AND p.IsActive=1 AND p.IsInactive=0 AND ISNULL(p.IsDeleted,0)=0
        AND (i.Id IS NOT NULL OR c.Id IS NOT NULL) AND (b.Id IS NULL OR g.Id IS NULL OR bi.Id IS NULL);

    -- Protect all references, including historical ones, except identity rows and owned profile data.
    CREATE TABLE #Protected (Id int PRIMARY KEY);
    DECLARE @Scan nvarchar(max);
    SELECT @Scan=STRING_AGG(CONVERT(nvarchar(max),
        N'INSERT #Protected SELECT c.Id FROM #Candidates c WHERE NOT EXISTS (SELECT 1 FROM #Protected p WHERE p.Id=c.Id) AND EXISTS (SELECT 1 FROM '
        +QUOTENAME(OBJECT_SCHEMA_NAME(f.parent_object_id))+N'.'+QUOTENAME(OBJECT_NAME(f.parent_object_id))
        +N' owner WHERE owner.'+QUOTENAME(COL_NAME(f.parent_object_id,f.parent_column_id))+N'=c.Id);'),NCHAR(10))
    FROM sys.foreign_key_columns f
    WHERE f.referenced_object_id IN (OBJECT_ID(N'dbo.Partner'),OBJECT_ID(N'dbo.MemberPartner'),
        OBJECT_ID(N'dbo.IndividualPartner'),OBJECT_ID(N'dbo.Company'),OBJECT_ID(N'dbo.PersonBase'),OBJECT_ID(N'dbo.Customer'))
      AND OBJECT_NAME(f.parent_object_id) NOT IN (N'IndividualPartner',N'MemberPartner',N'PersonBase',N'Customer',N'CustomerDocument',N'CreditCardInfo')
      AND NOT (OBJECT_NAME(f.parent_object_id) IN (N'Company',N'Contact',N'Staff',N'Supplier',N'Driver')
        AND COL_NAME(f.parent_object_id,f.parent_column_id)=N'Id');
    IF @Scan IS NULL THROW 51610,'Dependent reference scan unavailable.',1;
    EXEC sys.sp_executesql @Scan;

    IF EXISTS (SELECT 1 FROM #Candidates c JOIN dbo.PartnerBillingInfo bi
            ON bi.SubscriptionId=@Tenant AND bi.No=CONCAT(N'DEMO-CUST-BILL-',c.Id)
        WHERE c.NeedsBilling=1 AND NOT EXISTS(SELECT 1 FROM #Protected p WHERE p.Id=c.Id))
        THROW 51611,'The proposed billing fixture code is in use.',1;

    UPDATE p SET BranchId=@Branch,IsChanged=1 FROM dbo.Partner p JOIN #Candidates c ON c.Id=p.Id
    WHERE p.SubscriptionId=@Tenant AND c.NeedsBranch=1 AND NOT EXISTS(SELECT 1 FROM #Protected x WHERE x.Id=c.Id);
    DECLARE @Branches int=@@ROWCOUNT;
    UPDATE i SET ContactGroupId=@Group FROM dbo.IndividualPartner i JOIN #Candidates c ON c.Id=i.Id
    WHERE c.PartnerType=0 AND c.NeedsGroup=1 AND NOT EXISTS(SELECT 1 FROM #Protected x WHERE x.Id=c.Id);
    DECLARE @IndividualGroups int=@@ROWCOUNT;
    UPDATE i SET ContactGroupId=@Group FROM dbo.Company i JOIN #Candidates c ON c.Id=i.Id
    WHERE c.PartnerType=1 AND c.NeedsGroup=1 AND NOT EXISTS(SELECT 1 FROM #Protected x WHERE x.Id=c.Id);
    DECLARE @CompanyGroups int=@@ROWCOUNT;

    DECLARE @Billing table (Id int, No nvarchar(50));
    INSERT dbo.PartnerBillingInfo (CreditPeriod,CreditLimit,IsDefault,SubscriptionId,IsDeleted,GUID,
        IsActive,IsValid,IsChanged,CreatedAt,CreatedBy,No,InvoicingRule,InvoicingType,EmailInvoices)
    OUTPUT inserted.Id,inserted.No INTO @Billing
    SELECT 0,0,0,@Tenant,0,NEWID(),1,1,1,SYSUTCDATETIME(),N'demo-customers-list-2026-12-02',
        CONCAT(N'DEMO-CUST-BILL-',Id),0,1,0
    FROM #Candidates c WHERE c.NeedsBilling=1 AND NOT EXISTS(SELECT 1 FROM #Protected x WHERE x.Id=c.Id);
    UPDATE p SET BillingInfoId=b.Id,IsChanged=1 FROM dbo.Partner p JOIN @Billing b ON b.No=CONCAT(N'DEMO-CUST-BILL-',p.Id)
    WHERE p.SubscriptionId=@Tenant;
    DECLARE @BillingLinked int=@@ROWCOUNT;
    IF @BillingLinked<>(SELECT COUNT(*) FROM @Billing) THROW 51612,'Billing link count mismatch.',1;

    IF EXISTS (SELECT 1 FROM @Legacy target JOIN dbo.Partner p ON p.Id=target.Id
        LEFT JOIN dbo.MemberPartner m ON m.Id=p.Id LEFT JOIN dbo.IndividualPartner i ON i.Id=p.Id
        WHERE i.Id IS NULL OR NULLIF(LTRIM(RTRIM(m.FirstName)),N'') IS NULL
            OR NULLIF(LTRIM(RTRIM(m.LastName)),N'') IS NULL OR NULLIF(LTRIM(RTRIM(p.No)),N'') IS NULL)
        THROW 51613,'Individual profile reconciliation failed.',1;

    IF @Commit=1 AND (@Members<>8 OR @Individuals<>8 OR @Numbered<>8 OR @Branches<>19
        OR @IndividualGroups<>6 OR @CompanyGroups<>0 OR @BillingLinked<>7)
        THROW 51614,'The write no longer matches the rehearsed counts.',1;

    SELECT @Members AS RestoredMembers,@Individuals AS RestoredIndividuals,@Numbered AS Codes,
        @Branches AS Branches,@IndividualGroups AS IndividualGroups,@CompanyGroups AS CompanyGroups,
        @BillingLinked AS BillingProfiles;
    SELECT c.PartnerType,COUNT(*) ProtectedProfiles,SUM(c.NeedsBranch) ProtectedBranches,
        SUM(c.NeedsGroup) ProtectedGroups,SUM(c.NeedsBilling) ProtectedBilling
    FROM #Protected x JOIN #Candidates c ON c.Id=x.Id GROUP BY c.PartnerType;
    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT IIF(@Commit=1,N'Committed',N'Rolled back') AS Outcome;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
