-- Customer contact fixtures for the verified Sigma development subscription 1007.
-- Run with sqlcmd variable Commit=0 to rehearse or Commit=1 to retain the update.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

DECLARE @Commit int = TRY_CONVERT(int, '$(Commit)');
IF @Commit IS NULL OR @Commit NOT IN (0, 1)
    THROW 51000, 'Commit must be 0 or 1.', 1;
IF DB_NAME() <> N'db_a82a9c_sigmaoperations1'
    OR LOWER(CONVERT(nvarchar(128), SERVERPROPERTY('ServerName'))) NOT IN (N'sql5106', N'sql5106.site4now.net')
    THROW 51001, 'Unexpected database target.', 1;

DECLARE @Tenant int = 1007;
BEGIN TRY
    BEGIN TRANSACTION;

    SELECT p.Id, CONVERT(varchar(12), 'Individual') AS Kind, m.MobileNo AS Mobile,
           m.PhoneHome AS Phone, m.PhoneWork AS Alternate, p.Email,
           CONVERT(nvarchar(100), NULL) AS Website
    INTO #Profiles
    FROM dbo.Partner p
    JOIN dbo.IndividualPartner i ON i.Id = p.Id
    JOIN dbo.MemberPartner m ON m.Id = i.Id
    WHERE p.SubscriptionId = @Tenant AND p.PartnerType = 0 AND ISNULL(p.IsDeleted, 0) = 0;

    -- Widen telephone columns to support the existing Contact columns.
    ALTER TABLE #Profiles ALTER COLUMN Mobile nvarchar(100) NULL;
    ALTER TABLE #Profiles ALTER COLUMN Phone nvarchar(100) NULL;
    ALTER TABLE #Profiles ALTER COLUMN Alternate nvarchar(100) NULL;

    INSERT #Profiles (Id, Kind, Mobile, Phone, Alternate, Email, Website)
    SELECT p.Id, 'Company', NULL, c.Phone1, c.Phone2, p.Email, c.Website
    FROM dbo.Partner p
    JOIN dbo.Company c ON c.Id = p.Id
    WHERE p.SubscriptionId = @Tenant AND p.PartnerType = 1 AND ISNULL(p.IsDeleted, 0) = 0;

    INSERT #Profiles (Id, Kind, Mobile, Phone, Alternate, Email, Website)
    SELECT p.Id, 'Contact', ct.MobileNo, ct.ContactNo, NULL, p.Email, NULL
    FROM dbo.Contact ct
    JOIN dbo.Partner p ON p.Id = ct.Id
    JOIN dbo.Company c ON c.Id = ct.CompanyId
    JOIN dbo.Partner company ON company.Id = c.Id
    WHERE p.SubscriptionId = @Tenant AND company.SubscriptionId = @Tenant
      AND company.PartnerType = 1 AND ISNULL(p.IsDeleted, 0) = 0 AND ISNULL(company.IsDeleted, 0) = 0;

    IF NOT EXISTS (SELECT 1 FROM #Profiles WHERE Kind = 'Individual')
        OR NOT EXISTS (SELECT 1 FROM #Profiles WHERE Kind = 'Company')
        THROW 51002, 'Expected experimental customer records are missing.', 1;

    SELECT p.Id, p.Kind, field.Name, v.Value, parsed.Digits,
           CONVERT(bit, CASE WHEN LEN(parsed.Digits) BETWEEN 7 AND 15
             AND parsed.Digits COLLATE Latin1_General_100_BIN2 NOT LIKE '%[^0-9]%'
             AND parsed.Digits <> REPLICATE(LEFT(parsed.Digits, 1), LEN(parsed.Digits))
             THEN 1 ELSE 0 END) AS Valid
    INTO #Phones
    FROM #Profiles p
    CROSS APPLY (VALUES ('Mobile',p.Mobile),('Contact',p.Phone),('Alternate',p.Alternate)) field(Name, Raw)
    CROSS APPLY (VALUES (NULLIF(TRIM(field.Raw), ''))) v(Value)
    CROSS APPLY (VALUES (REPLACE(TRANSLATE(v.Value,N'٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹ +()-.'+NCHAR(160),
                        N'01234567890123456789       '),' ',''))) parsed(Digits)
    WHERE (field.Name = 'Mobile' AND p.Kind IN ('Individual','Contact'))
       OR field.Name = 'Contact'
       OR (field.Name = 'Alternate' AND p.Kind IN ('Individual','Company'));

    SELECT Id, ROW_NUMBER() OVER (PARTITION BY Digits ORDER BY Id) AS Position
    INTO #MobileDuplicates
    FROM #Phones
    WHERE Kind = 'Individual' AND Name = 'Mobile' AND Valid = 1;

    CREATE TABLE #Repair (
        Id int NOT NULL, Kind varchar(12) NOT NULL, Field varchar(10) NOT NULL, Value nvarchar(254) NOT NULL,
        PRIMARY KEY (Id, Field)
    );

    SELECT f.Id, f.Kind, f.Name, ROW_NUMBER() OVER (ORDER BY f.Id, f.Name) AS Slot
    INTO #RequiredPhones
    FROM #Phones f
    LEFT JOIN #MobileDuplicates d ON d.Id = f.Id AND f.Name = 'Mobile'
    WHERE d.Position > 1 OR (f.Valid = 0 AND
       (f.Name = 'Mobile' OR f.Value IS NOT NULL OR
        (f.Name = 'Contact' AND NOT EXISTS (
            SELECT 1 FROM #Phones a WHERE a.Id = f.Id AND a.Name = 'Alternate' AND a.Valid = 1))));

    ;WITH Digits AS (
        SELECT d FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9)) n(d)
    ),
    Numbers AS (
        -- NANP 555-0100 through 555-0199 are reserved for fictional use.
        SELECT CONCAT('1', area.Code, '55501', tens.d, units.d) AS Digits
        FROM (VALUES ('202'),('212'),('213'),('305'),('312'),('415'),('617'),('702'),('713'),('718')) area(Code)
        CROSS JOIN Digits tens
        CROSS JOIN Digits units
    ),
    Available AS (
        SELECT n.Digits, ROW_NUMBER() OVER (ORDER BY n.Digits) AS Slot
        FROM Numbers n
        WHERE NOT EXISTS (SELECT 1 FROM #Phones f WHERE f.Digits IN (n.Digits, SUBSTRING(n.Digits, 2, 10)))
    )
    INSERT #Repair (Id, Kind, Field, Value)
    SELECT f.Id, f.Kind, f.Name, CONCAT('+', n.Digits)
    FROM #RequiredPhones f
    JOIN Available n ON n.Slot = f.Slot;

    IF (SELECT COUNT(*) FROM #Repair) <> (SELECT COUNT(*) FROM #RequiredPhones)
        THROW 51003, 'Fictional phone range exhausted.', 1;

    ;WITH EmailShape AS (
        SELECT p.Id, p.Kind, LOWER(TRIM(p.Email)) AS Email, CONVERT(bit, CASE
          WHEN LEN(v.Email) <= CASE WHEN p.Kind = 'Contact' THEN 100 ELSE 254 END
            AND x.AtPos BETWEEN 2 AND 65 AND x.AtPos < LEN(v.Email)
            AND CHARINDEX('@', v.Email, x.AtPos + 1) = 0
            AND REPLACE(v.Email, '-', '') COLLATE Latin1_General_100_BIN2 NOT LIKE '%[^a-zA-Z0-9_+.%@]%'
            AND v.Email NOT LIKE '%..%' AND v.Email NOT LIKE '%.@%' AND v.Email NOT LIKE '.%'
            AND REPLACE(h.DomainName, '-', '') COLLATE Latin1_General_100_BIN2 NOT LIKE '%[^a-zA-Z0-9.]%'
            AND LEFT(h.DomainName, 1) NOT IN ('.', '-') AND h.DomainName NOT LIKE '%-.%' AND h.DomainName NOT LIKE '%.-%'
            AND PATINDEX('%.[a-zA-Z][a-zA-Z]%', h.DomainName COLLATE Latin1_General_100_BIN2) > 1
            AND h.DomainName COLLATE Latin1_General_100_BIN2 LIKE '%[a-zA-Z]'
          THEN 1 ELSE 0 END) AS Valid
        FROM #Profiles p
        CROSS APPLY (VALUES (COALESCE(TRIM(p.Email), ''))) v(Email)
        CROSS APPLY (VALUES (CHARINDEX('@',v.Email))) x(AtPos)
        CROSS APPLY (VALUES (SUBSTRING(v.Email, x.AtPos + 1, 254))) h(DomainName)
    ),
    RankedEmails AS (
        SELECT *, ROW_NUMBER() OVER (PARTITION BY Kind, Email ORDER BY Valid DESC, Id) AS Position
        FROM EmailShape
    )
    INSERT #Repair (Id, Kind, Field, Value)
    SELECT Id, Kind, 'Email', CONCAT('sigma-demo-', LOWER(Kind), '-', Id, '@example.com')
    FROM RankedEmails WHERE Valid = 0 OR (Kind = 'Individual' AND Position > 1);

    ;WITH Websites AS (
        SELECT p.Id, p.Kind, s.Url, u.HostPath, CASE WHEN s.Url LIKE 'http://%' OR s.Url LIKE 'https://%' THEN 1 ELSE 0 END AS HasScheme,
               LEFT(u.HostPath, CHARINDEX('/', CONCAT(u.HostPath, '/')) - 1) AS HostName
        FROM #Profiles p
        CROSS APPLY (VALUES (COALESCE(TRIM(p.Website), ''))) s(Url)
        CROSS APPLY (VALUES (CASE WHEN s.Url LIKE 'https://%' THEN SUBSTRING(s.Url, 9, 100)
                                  WHEN s.Url LIKE 'http://%' THEN SUBSTRING(s.Url, 8, 100)
                                  ELSE s.Url END)) u(HostPath)
        WHERE p.Kind = 'Company'
    ),
    WebsiteShape AS (
        SELECT *, CASE WHEN REPLACE(HostName, '-', '') COLLATE Latin1_General_100_BIN2 NOT LIKE '%[^a-zA-Z0-9.]%'
            AND LEFT(HostName, 1) NOT IN ('.', '-') AND HostName NOT LIKE '%..%'
            AND HostName NOT LIKE '%-.%' AND HostName NOT LIKE '%.-%'
            AND Url NOT LIKE '% %' AND CHARINDEX(CHAR(9), Url) = 0
            AND PATINDEX('%.[a-zA-Z][a-zA-Z]%', HostName COLLATE Latin1_General_100_BIN2) > 1
            AND HostName COLLATE Latin1_General_100_BIN2 LIKE '%[a-zA-Z]'
          THEN 1 ELSE 0 END AS Valid
        FROM Websites
    )
    INSERT #Repair (Id, Kind, Field, Value)
    SELECT Id, Kind, 'Website',
           CASE WHEN Valid = 1 AND LEN(Url) <= 92 THEN CONCAT('https://', Url)
                ELSE CONCAT('https://company-', Id, '.example.com') END
    FROM WebsiteShape WHERE Valid = 0 OR HasScheme = 0;

    IF EXISTS (SELECT 1 FROM #Repair r JOIN dbo.Partner p ON TRIM(p.Email) = r.Value AND p.Id <> r.Id
               WHERE r.Field = 'Email' AND p.SubscriptionId = @Tenant AND ISNULL(p.IsDeleted, 0) = 0)
        THROW 51004, 'Generated email is already used by another partner.', 1;

    UPDATE m SET MobileNo = COALESCE(mobile.Value, m.MobileNo),
                 PhoneHome = COALESCE(phone.Value, m.PhoneHome),
                 PhoneWork = COALESCE(alt.Value, m.PhoneWork)
    FROM dbo.MemberPartner m
    JOIN #Profiles p ON p.Id = m.Id AND p.Kind = 'Individual'
    LEFT JOIN #Repair mobile ON mobile.Id = p.Id AND mobile.Field = 'Mobile'
    LEFT JOIN #Repair phone ON phone.Id = p.Id AND phone.Field = 'Contact'
    LEFT JOIN #Repair alt ON alt.Id = p.Id AND alt.Field = 'Alternate'
    WHERE COALESCE(mobile.Value, phone.Value, alt.Value) IS NOT NULL;

    UPDATE c SET Phone1 = COALESCE(phone.Value, c.Phone1),
                 Phone2 = COALESCE(alt.Value, c.Phone2),
                 Website = COALESCE(site.Value, c.Website)
    FROM dbo.Company c
    JOIN #Profiles p ON p.Id = c.Id AND p.Kind = 'Company'
    LEFT JOIN #Repair phone ON phone.Id = p.Id AND phone.Field = 'Contact'
    LEFT JOIN #Repair alt ON alt.Id = p.Id AND alt.Field = 'Alternate'
    LEFT JOIN #Repair site ON site.Id = p.Id AND site.Field = 'Website'
    WHERE COALESCE(phone.Value, alt.Value, site.Value) IS NOT NULL;

    UPDATE c SET MobileNo = COALESCE(mobile.Value, c.MobileNo),
                 ContactNo = COALESCE(phone.Value, c.ContactNo)
    FROM dbo.Contact c
    JOIN #Profiles p ON p.Id = c.Id AND p.Kind = 'Contact'
    LEFT JOIN #Repair mobile ON mobile.Id = p.Id AND mobile.Field = 'Mobile'
    LEFT JOIN #Repair phone ON phone.Id = p.Id AND phone.Field = 'Contact'
    WHERE COALESCE(mobile.Value, phone.Value) IS NOT NULL;

    UPDATE p SET Email = r.Value
    FROM dbo.Partner p
    JOIN #Repair r ON r.Id = p.Id AND r.Field = 'Email'
    WHERE p.SubscriptionId = @Tenant AND ISNULL(p.IsDeleted, 0) = 0;

    -- Verify stored values against every planned field in the same transaction.
    IF EXISTS (
        SELECT 1 FROM #Repair r
        JOIN dbo.Partner p ON p.Id = r.Id
        LEFT JOIN dbo.MemberPartner m ON m.Id = r.Id AND r.Kind = 'Individual'
        LEFT JOIN dbo.Company c ON c.Id = r.Id AND r.Kind = 'Company'
        LEFT JOIN dbo.Contact ct ON ct.Id = r.Id AND r.Kind = 'Contact'
        CROSS APPLY (VALUES (CASE r.Field
            WHEN 'Email' THEN p.Email WHEN 'Website' THEN c.Website
            WHEN 'Mobile' THEN COALESCE(m.MobileNo, ct.MobileNo)
            WHEN 'Contact' THEN COALESCE(m.PhoneHome, c.Phone1, ct.ContactNo)
            WHEN 'Alternate' THEN COALESCE(m.PhoneWork, c.Phone2)
        END)) result(Value)
        WHERE result.Value IS NULL OR result.Value <> r.Value OR p.SubscriptionId <> @Tenant
    ) THROW 51005, 'Stored contact data did not match the repair plan.', 1;

    SELECT Kind, COUNT(*) AS ProfileCount FROM #Profiles GROUP BY Kind ORDER BY Kind;
    SELECT Kind, Field, COUNT(*) AS ChangedFields FROM #Repair GROUP BY Kind, Field ORDER BY Kind, Field;
    SELECT Kind, COUNT(DISTINCT Id) AS ChangedProfiles FROM #Repair GROUP BY Kind ORDER BY Kind;
    SELECT COUNT(*) AS PlannedFields,
           COUNT(CASE WHEN r.Field = 'Website' AND r.Value = CONCAT('https://', TRIM(p.Website)) THEN 1 END)
             AS WebsitesWithSchemeAdded,
           COUNT(CASE WHEN r.Field = 'Website' AND r.Value <> COALESCE(CONCAT('https://', TRIM(p.Website)), '') THEN 1 END)
             AS FictionalWebsites
    FROM #Repair r JOIN #Profiles p ON p.Id = r.Id;
    IF @Commit = 1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT @Commit AS Committed;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
