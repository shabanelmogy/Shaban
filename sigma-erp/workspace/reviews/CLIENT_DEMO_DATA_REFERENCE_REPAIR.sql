-- Experimental ERP tenant 1007. Default mode rehearses and rolls back.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0,@Tenant int=1007;
DECLARE @Actor nvarchar(50)=N'client-demo-masters-2026-12-01',@Now datetime2=SYSUTCDATETIME();
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1' OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106',N'SQL5106.site4now.net')
    THROW 51210,'Unexpected Sigma experimental target.',1;

CREATE TABLE #Rename (T sysname COLLATE DATABASE_DEFAULT, Id int, OldName nvarchar(200) COLLATE DATABASE_DEFAULT,
    NewName nvarchar(200) COLLATE DATABASE_DEFAULT, PRIMARY KEY (T,Id));
INSERT #Rename VALUES
    (N'Branch', 2, N'Br2', N'Demo Branch 02'),
    (N'Branch', 3, N'Br3', N'Demo Branch 03'),
    (N'Branch', 4, N'Br4', N'Demo Branch 04'),
    (N'Branch', 6, N'Br6', N'Demo Branch 06'),
    (N'Branch', 7, N'Br7', N'Demo Branch 07'),
    (N'Branch', 8, N'Br8', N'Demo Branch 08'),
    (N'Branch', 21, N'string', N'Demo Branch 21'),
    (N'Branch', 49, N'createdByAi5927', N'Demo Branch 49'),
    (N'Branch', 50, N'createdByAi6858', N'Demo Branch 50'),
    (N'Branch', 54, N'createdByAi2977', N'Demo Branch 54'),
    (N'Branch', 57, N'createdByAi2675', N'Demo Branch 57'),
    (N'Branch', 58, N'createdByAi8522', N'Demo Branch 58'),
    (N'Branch', 59, N'createdByAi7286', N'Demo Branch 59'),
    (N'Branch', 60, N'createdByAi5173', N'Demo Branch 60'),
    (N'Country', 1, N'Dubai', N'United Arab Emirates'),
    (N'Country', 2, N'stringss', N'Unverified country (legacy demo 02)'),
    (N'Country', 4, N'tesst', N'Unverified country (legacy demo 04)'),
    (N'Department', 3, N'شركة المرعبين المحدوده', N'Demo Field Operations'),
    (N'Department', 4, N'شركة عبدالغافور البرعي للنقل المرتاح ', N'Demo Fleet Operations'),
    (N'Department', 5, N'فكاهني المستقبل ', N'Demo Customer Service'),
    (N'Department', 6, N'bizza', N'Demo Workshop'),
    (N'Department', 7, N'Test1', N'Demo Administration'),
    (N'Industry', 1, N'First', N'Transport and Logistics'),
    (N'Industry', 2, N'Test 2', N'Automotive Services'),
    (N'Industry', 3, N'Test ', N'Equipment Rental'),
    (N'Industry', 4, N'stringme', N'Hospitality'),
    (N'JobCategory', 2, N'category39', N'General Vehicle Inspection'),
    (N'JobCategory', 3, N'cattt', N'Engine and Cooling'),
    (N'JobCategory', 4, N'aaaaaa', N'Brakes and Suspension'),
    (N'JobCategory', 5, N'rrrrrrrrrrrrr', N'Tyres and Wheels'),
    (N'JobCategory', 6, N'tttttttttttttttt', N'Electrical Diagnostics'),
    (N'JobCategory', 7, N'ttttttttttt', N'Air Conditioning'),
    (N'JobCategory', 8, N'yyyyyyyyyyyyyyy', N'Bodywork and Paint'),
    (N'JobCategory', 9, N'ttttttttttttttttt', N'Transmission and Drivetrain'),
    (N'JobCategory', 10, N'ttttttttttttt', N'Preventive Maintenance'),
    (N'JobCategory', 11, N'ttttttttttttttttttttt', N'Lubrication'),
    (N'JobCategory', 12, N'ttttttttttttttttt', N'Roadside Repairs'),
    (N'JobCategory', 13, N'rrrrrrrrrrrrrrr', N'Final Quality Check'),
    (N'JobCategory', 15, N'Synthetic Job Category', N'Vehicle Preparation'),
    (N'TripType', 1, N'222222', N'Demo Base Transfer'),
    (N'TripType', 2, N'Create Trip Type', N'Demo Base and Corporate Transfer'),
    (N'TripType', 3, N'Create Trip Type 3', N'Demo Unpriced Trip 03'),
    (N'TripType', 5, N'Create Trip Type 1997 c', N'Demo Unpriced Trip 05'),
    (N'TripType', 7, N'test Trip Typeff', N'Demo Unpriced Trip 07'),
    (N'TripType', 9, N'AAAA', N'Demo Unpriced Trip 09'),
    (N'TripType', 10, N'ffff', N'Demo Unpriced Trip 10'),
    (N'TripType', 11, N'ttttttttttt', N'Demo Unpriced Trip 11'),
    (N'TripType', 12, N'ttttttttt', N'Demo Unpriced Trip 12'),
    (N'TripType', 13, N'tttttttttttttttttttt', N'Demo Unpriced Trip 13'),
    (N'TripType', 14, N'ttttttttttttttt', N'Demo Unpriced Trip 14'),
    (N'TripType', 15, N'ewrrrrrrrrrrr', N'Demo Unpriced Trip 15'),
    (N'TripType', 16, N'trewqaaaaa', N'Demo Unpriced Trip 16'),
    (N'TripType', 17, N'rtyrrrrrrrrrrrrrrrrr', N'Demo Unpriced Trip 17'),
    (N'TripType', 18, N'fffffff', N'Demo Unpriced Trip 18'),
    (N'TripType', 19, N'Jordan Ellery Vance', N'Demo Base Chauffeur Trip'),
    (N'TariffGroup', 1, N'Tarrif 1', N'Tariff Group 1'),
    (N'TariffGroup', 2, N'Tarrif 2', N'Tariff Group 2'),
    (N'TariffGroup', 3, N'Tarrif 3', N'Tariff Group 3'),
    (N'TariffGroup', 4, N'Tarrif 4', N'Tariff Group 4'),
    (N'TariffGroup', 5, N'Tarrif 5', N'Tariff Group 5'),
    (N'TariffGroup', 6, N'Tarrif 6', N'Tariff Group 6'),
    (N'StaffDesignation', 9, N'Employess', N'Employees'),
    (N'CostCenterGroup', 1, N'newGroup', N'General Operations'),
    (N'LabourActivities', 1, N'test', N'Demo Labour Activity 01'),
    (N'LabourActivities', 2, N'test2', N'Demo Labour Activity 02'),
    (N'LabourActivities', 3, N'string', N'Demo Labour Activity 03'),
    (N'LabourActivities', 4, N'test', N'Demo Labour Activity 04'),
    (N'LabourActivities', 5, N'test NEW', N'Demo Labour Activity 05'),
    (N'LabourActivities', 7, N'test31', N'Demo Labour Activity 07'),
    (N'LabourActivities', 8, N'test4', N'Demo Labour Activity 08'),
    (N'LabourActivities', 11, N'activ', N'Demo Labour Activity 11');
CREATE TABLE #NewName (T sysname COLLATE DATABASE_DEFAULT, Name nvarchar(200) COLLATE DATABASE_DEFAULT, PRIMARY KEY(T,Name));
INSERT #NewName VALUES
    (N'Country', N'Bahrain'),
    (N'Country', N'Egypt'),
    (N'Country', N'India'),
    (N'Country', N'Jordan'),
    (N'Country', N'Kuwait'),
    (N'Country', N'Oman'),
    (N'Country', N'Pakistan'),
    (N'Country', N'Philippines'),
    (N'Country', N'Qatar'),
    (N'Country', N'Saudi Arabia'),
    (N'Country', N'United Kingdom'),
    (N'Country', N'United States of America'),
    (N'Department', N'Finance'),
    (N'Department', N'Human Resources'),
    (N'Department', N'Procurement'),
    (N'Department', N'Warehouse and Inventory'),
    (N'Department', N'Information Technology'),
    (N'Industry', N'Construction'),
    (N'Industry', N'Retail and Wholesale'),
    (N'Industry', N'Manufacturing'),
    (N'Industry', N'Professional Services'),
    (N'Industry', N'Travel and Tourism'),
    (N'JobCategory', N'Vehicle Electronics'),
    (N'JobCategory', N'Glass and Windscreen'),
    (N'JobCategory', N'Vehicle Detailing'),
    (N'UnitsOfMeasures', N'Each'),
    (N'UnitsOfMeasures', N'Kilogram'),
    (N'UnitsOfMeasures', N'Hour'),
    (N'UnitsOfMeasures', N'Day'),
    (N'UnitsOfMeasures', N'Box'),
    (N'UnitsOfMeasures', N'Set'),
    (N'UnitsOfMeasures', N'Pair'),
    (N'ExpenseType', N'Fuel'),
    (N'ExpenseType', N'Vehicle Maintenance'),
    (N'ExpenseType', N'Spare Parts'),
    (N'ExpenseType', N'Tolls'),
    (N'ExpenseType', N'Parking'),
    (N'ExpenseType', N'Cleaning and Detailing'),
    (N'ExpenseType', N'Tyres'),
    (N'ExpenseType', N'Roadside Assistance');
CREATE TABLE #Locations (ShortName nvarchar(100) COLLATE DATABASE_DEFAULT PRIMARY KEY, SearchText nvarchar(300) COLLATE DATABASE_DEFAULT);
INSERT #Locations VALUES
    (N'Dubai International Airport (DXB)', N'Dubai International Airport, Dubai, United Arab Emirates'),
    (N'Zayed International Airport (AUH)', N'Zayed International Airport, Abu Dhabi, United Arab Emirates'),
    (N'Cairo International Airport (CAI)', N'Cairo International Airport, Cairo, Egypt');
CREATE TABLE #Partners (Code nvarchar(30) COLLATE DATABASE_DEFAULT PRIMARY KEY, Name nvarchar(200) COLLATE DATABASE_DEFAULT,
    PartnerType int, Email nvarchar(254) COLLATE DATABASE_DEFAULT UNIQUE, City nvarchar(100), Country nvarchar(100) COLLATE DATABASE_DEFAULT);
INSERT #Partners VALUES
    (N'DEMO-CUST-01', N'Demo Corporate Fleet Customer', 1, N'corporate-fleet@demo.sigma.invalid', N'Dubai', N'United Arab Emirates'),
    (N'DEMO-CUST-02', N'Demo Airport Transfer Customer', 1, N'airport-transfer@demo.sigma.invalid', N'Abu Dhabi', N'United Arab Emirates'),
    (N'DEMO-CUST-03', N'Demo Equipment Hire Customer', 1, N'equipment-hire@demo.sigma.invalid', N'Cairo', N'Egypt'),
    (N'DEMO-SUP-01', N'Demo Workshop Parts Supplier', 3, N'workshop-parts@demo.sigma.invalid', N'Dubai', N'United Arab Emirates'),
    (N'DEMO-SUP-02', N'Demo Tyres and Batteries Supplier', 3, N'tyres-batteries@demo.sigma.invalid', N'Abu Dhabi', N'United Arab Emirates'),
    (N'DEMO-SUP-03', N'Demo Fleet Consumables Supplier', 3, N'fleet-consumables@demo.sigma.invalid', N'Cairo', N'Egypt');
CREATE TABLE #Stock (Code nvarchar(30) COLLATE DATABASE_DEFAULT PRIMARY KEY, Name nvarchar(200) COLLATE DATABASE_DEFAULT,
    Type int, Unit nvarchar(100) COLLATE DATABASE_DEFAULT);
INSERT #Stock VALUES
    (N'DEMO-ITEM-01', N'Demo Engine Oil Filter', 4, N'Each'),
    (N'DEMO-ITEM-02', N'Demo Engine Air Filter', 4, N'Each'),
    (N'DEMO-ITEM-03', N'Demo Starter Battery', 0, N'Each'),
    (N'DEMO-ITEM-04', N'Demo Passenger Vehicle Tyre', 1, N'Each'),
    (N'DEMO-ITEM-05', N'Demo Wiper Blade Set', 2, N'Set'),
    (N'DEMO-ITEM-06', N'Demo Brake Fluid', 5, N'Liter'),
    (N'DEMO-ITEM-07', N'Demo Blade Fuse Pack', 3, N'Box'),
    (N'DEMO-ITEM-08', N'Demo Workshop Cleaning Fluid', 5, N'Liter');
CREATE TABLE #Counts (Area nvarchar(100), Affected int);

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @Table sysname,@Sql nvarchar(max);
    DECLARE reference_tables CURSOR LOCAL FAST_FORWARD FOR
        SELECT T FROM #Rename UNION SELECT T FROM #NewName;
    OPEN reference_tables;
    FETCH NEXT FROM reference_tables INTO @Table;
    WHILE @@FETCH_STATUS=0
    BEGIN
        -- The staging tables contain only the hardcoded master-table allowlist above.
        SET @Sql=N'
            IF EXISTS (SELECT 1 FROM #Rename p WHERE p.T=@T AND NOT EXISTS (
                SELECT 1 FROM dbo.'+QUOTENAME(@Table)+N' x WHERE x.Id=p.Id AND x.SubscriptionId=@Tenant
                   AND ISNULL(x.IsDeleted,0)=0 AND x.Name IN (p.OldName,p.NewName)))
                THROW 51211,''A reviewed lookup changed after inventory.'',1;
            UPDATE d SET Name=p.NewName,IsChanged=1 FROM dbo.'+QUOTENAME(@Table)+N' d
            JOIN #Rename p ON p.Id=d.Id AND p.T=@T AND d.Name=p.OldName
            WHERE d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0 AND d.Name<>p.NewName;
            INSERT #Counts VALUES(CONCAT(@T,N'' labels corrected''),@@ROWCOUNT);

            INSERT dbo.'+QUOTENAME(@Table)+N' (Name,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy'
            +CASE WHEN @Table=N'ExpenseType' THEN N',IsInactive' ELSE N'' END+N')
                SELECT p.Name,@Tenant,0,NEWID(),1,1,0,@Now,@Actor'+
            CASE WHEN @Table=N'ExpenseType' THEN N',0' ELSE N'' END+N'
                FROM #NewName p WHERE p.T=@T AND NOT EXISTS
                    (SELECT 1 FROM dbo.'+QUOTENAME(@Table)+N' d WHERE d.Name=p.Name AND d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0);
            INSERT #Counts VALUES(CONCAT(@T,N'' definitions added''),@@ROWCOUNT);
            IF EXISTS (SELECT 1 FROM #NewName p WHERE p.T=@T AND (SELECT COUNT(*) FROM dbo.'+QUOTENAME(@Table)+N' d
                 WHERE d.Name=p.Name AND d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0 AND d.IsActive=1)<>1)
                 THROW 51212,''A demo reference definition did not resolve uniquely.'',1;';
        EXEC sys.sp_executesql @Sql,N'@Tenant int,@Now datetime2,@Actor nvarchar(50),@T sysname',@Tenant,@Now,@Actor,@Table;
        FETCH NEXT FROM reference_tables INTO @Table;
    END
    CLOSE reference_tables;
    DEALLOCATE reference_tables;

    -- The country of historic members and addresses is unknown. Keep the IDs and disable the unresolved values.
    UPDATE dbo.Country SET IsActive=0,IsChanged=1 WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0
      AND ((Id=2 AND Name=N'Unverified country (legacy demo 02)') OR (Id=4 AND Name=N'Unverified country (legacy demo 04)')) AND COALESCE(IsActive,1)=1;
    INSERT #Counts VALUES(N'Unverified legacy country choices marked inactive',@@ROWCOUNT);

    INSERT dbo.Location (ShortName,SearchGoogleLocations,Detail,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT p.ShortName,p.SearchText,p.SearchText,@Tenant,0,NEWID(),1,1,0,@Now,@Actor FROM #Locations p WHERE NOT EXISTS
          (SELECT 1 FROM dbo.Location d WHERE d.ShortName=p.ShortName AND d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0);
    INSERT #Counts VALUES(N'Public airport location references added',@@ROWCOUNT);

    DECLARE @CustomerGroup int=(SELECT Id FROM dbo.ContactGroup WHERE SubscriptionId=@Tenant AND Id=9 AND Type=2 AND IsDefault=1 AND IsActive=1 AND ISNULL(IsDeleted,0)=0);
    DECLARE @SupplierGroup int=(SELECT Id FROM dbo.ContactGroup WHERE SubscriptionId=@Tenant AND Id=10 AND Type=3 AND IsDefault=1 AND IsActive=1 AND ISNULL(IsDeleted,0)=0);
    DECLARE @Currency int=(SELECT Id FROM dbo.Currency WHERE SubscriptionId=@Tenant AND Code=N'AED' AND IsActive=1 AND ISNULL(IsDeleted,0)=0);
    IF @CustomerGroup IS NULL OR @SupplierGroup IS NULL OR @Currency IS NULL OR NOT EXISTS
        (SELECT 1 FROM dbo.Branch WHERE Id=20 AND SubscriptionId=@Tenant AND IsActive=1 AND ISNULL(IsDeleted,0)=0)
        THROW 51213,'The current demo branch, currency or contact-group defaults were unavailable.',1;

    DECLARE @NewPartners table (Id int,Code nvarchar(30));
    INSERT dbo.Partner (No,Name,PartnerType,Email,BranchId,IsInactive,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      OUTPUT inserted.Id,inserted.No INTO @NewPartners
      SELECT p.Code,p.Name,p.PartnerType,p.Email,20,0,@Tenant,0,NEWID(),1,1,0,@Now,@Actor FROM #Partners p
      WHERE NOT EXISTS (SELECT 1 FROM dbo.Partner x WHERE x.SubscriptionId=@Tenant
          AND ISNULL(x.IsDeleted,0)=0 AND (x.No=p.Code OR x.Email=p.Email OR x.Name=p.Name));
    INSERT #Counts VALUES(N'Demo customer and supplier partners added',@@ROWCOUNT);

    INSERT dbo.Company (Id,CompanyName,ContactGroupId,IsBroker,OtherDetail)
      SELECT n.Id,p.Name,@CustomerGroup,0,N'Fictional training customer. No external communication or billing is configured.'
      FROM @NewPartners n JOIN #Partners p ON p.Code=n.Code AND p.PartnerType=1;
    INSERT dbo.Supplier (Id,ContactGroupId,CurrencyId,TaxExempted,OtherDetail)
      SELECT n.Id,@SupplierGroup,@Currency,0,N'Fictional training supplier. Catalog and document entry examples only.'
      FROM @NewPartners n JOIN #Partners p ON p.Code=n.Code AND p.PartnerType=3;

    DECLARE @Addresses TABLE (Id int, AddressLabel nvarchar(120));
    INSERT dbo.PartnerAddress (Label,CountryId,City,IsPrimary,InPrivacy,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      OUTPUT inserted.Id,inserted.Label INTO @Addresses
      SELECT CONCAT(p.Code,N' billing locality'),c.Id,p.City,1,0,@Tenant,0,NEWID(),1,1,0,@Now,@Actor
      FROM @NewPartners n JOIN #Partners p ON p.Code=n.Code
      JOIN dbo.Country c ON c.Name=p.Country AND c.SubscriptionId=@Tenant AND c.IsActive=1 AND ISNULL(c.IsDeleted,0)=0;
    UPDATE p SET PartnerAddressId=a.Id FROM dbo.Partner p JOIN @NewPartners n ON n.Id=p.Id
      JOIN @Addresses a ON a.AddressLabel=CONCAT(n.Code,N' billing locality')
      WHERE p.SubscriptionId=@Tenant;
    INSERT #Counts VALUES(N'Demo partner locality records linked',@@ROWCOUNT);

    INSERT dbo.Item (No,Name,Type,StockBranchId,UnitsOfMeasuresId,Note,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT p.Code,p.Name,p.Type,20,u.Id,N'Experimental catalog entry without an opening stock balance or unit price.',
             @Tenant,0,NEWID(),1,1,0,@Now,@Actor
      FROM #Stock p JOIN dbo.UnitsOfMeasures u ON u.Name=p.Unit AND u.SubscriptionId=@Tenant AND u.IsActive=1 AND ISNULL(u.IsDeleted,0)=0
      WHERE NOT EXISTS (SELECT 1 FROM dbo.Item d WHERE d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0 AND (d.No=p.Code OR d.Name=p.Name));
    INSERT #Counts VALUES(N'Demo stock catalog items added',@@ROWCOUNT);

    -- This configuration detail has no downstream foreign-key owner. Keep it with its archived parent.
    IF EXISTS (SELECT 1 FROM sys.foreign_key_columns WHERE referenced_object_id=OBJECT_ID(N'dbo.SettingsDocumentNumberInvoiceTypes'))
        THROW 51214,'The numbering detail now has a downstream owner.',1;
    UPDATE c SET IsDeleted=1,IsChanged=1,DeletedAt=@Now,DeletedBy=@Actor
      FROM dbo.SettingsDocumentNumberInvoiceTypes c JOIN dbo.SettingsDocumentNumberModel p
        ON p.Id=c.SettingsDocumentNumberModelId AND p.SubscriptionId=c.SubscriptionId
      WHERE c.SubscriptionId=@Tenant AND ISNULL(c.IsDeleted,0)=0 AND p.Id=4 AND p.IsDeleted=1;
    INSERT #Counts VALUES(N'Archived numbering profile details reconciled',@@ROWCOUNT);

    IF EXISTS (
        SELECT 1 FROM #Partners x WHERE (SELECT COUNT(*) FROM dbo.Partner p
              LEFT JOIN dbo.Company c ON c.Id=p.Id LEFT JOIN dbo.Supplier s ON s.Id=p.Id
              JOIN dbo.PartnerAddress a ON a.Id=p.PartnerAddressId AND a.SubscriptionId=@Tenant AND ISNULL(a.IsDeleted,0)=0
              JOIN dbo.Country n ON n.Id=a.CountryId AND n.SubscriptionId=@Tenant AND n.Name=x.Country AND n.IsActive=1 AND ISNULL(n.IsDeleted,0)=0
              WHERE p.No=x.Code AND p.Email=x.Email AND p.PartnerType=x.PartnerType AND p.SubscriptionId=@Tenant
                AND p.BranchId=20 AND ISNULL(p.IsDeleted,0)=0 AND p.IsActive=1 AND a.City=x.City
                AND ((x.PartnerType=1 AND c.ContactGroupId=@CustomerGroup) OR (x.PartnerType=3 AND s.ContactGroupId=@SupplierGroup AND s.CurrencyId=@Currency)))<>1
    ) OR EXISTS (
        SELECT 1 FROM #Stock x WHERE (SELECT COUNT(*) FROM dbo.Item p JOIN dbo.UnitsOfMeasures u ON u.Id=p.UnitsOfMeasuresId
              AND u.SubscriptionId=@Tenant AND ISNULL(u.IsDeleted,0)=0 AND u.Name=x.Unit
              WHERE p.No=x.Code AND p.Name=x.Name AND p.Type=x.Type AND p.StockBranchId=20
                AND p.SubscriptionId=@Tenant AND ISNULL(p.IsDeleted,0)=0 AND p.IsActive=1)<>1
    ) OR EXISTS (
        SELECT 1 FROM dbo.SettingsDocumentNumberInvoiceTypes WHERE SubscriptionId=@Tenant
          AND SettingsDocumentNumberModelId=4 AND ISNULL(IsDeleted,0)=0
    )
        THROW 51215,'A customer, supplier, stock or numbering link failed validation.',1;

    SELECT Area,Affected FROM #Counts WHERE Affected<>0 ORDER BY Area;
    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END Result;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO

-- Restore a current catalog branch only for reference-only experimental stock items.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0,@Tenant int=1007,@Changes int;
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1' OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106',N'SQL5106.site4now.net')
    THROW 51220,'Unexpected Sigma experimental target.',1;
BEGIN TRY
    BEGIN TRANSACTION;
    IF NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE Id=20 AND SubscriptionId=@Tenant AND IsDeleted=0 AND IsActive=1)
       OR NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE Id=1 AND SubscriptionId=@Tenant AND IsDeleted=1)
        THROW 51221,'Demo stock branches changed after inventory.',1;
    SELECT Id INTO #Move FROM dbo.Item WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0
        AND StockBranchId=1 AND Id IN (39,40,42,43,44,45);

    -- Check both declared item owners and logical ItemId/StockItemId references.
    DECLARE @Checks nvarchar(max),@Existing bigint=0;
    SELECT @Checks=STRING_AGG(CONVERT(nvarchar(max),N'SELECT COUNT_BIG(*) C FROM dbo.'+QUOTENAME(t.name)
          +N' d INNER JOIN #Move m ON m.Id=d.'+QUOTENAME(c.name)+N' WHERE d.SubscriptionId=@Tenant'
          +CASE WHEN COL_LENGTH(N'dbo.'+QUOTENAME(t.name),N'IsDeleted') IS NOT NULL THEN N' AND ISNULL(d.IsDeleted,0)=0' ELSE N'' END),N' UNION ALL ')
    FROM sys.tables t JOIN sys.columns c ON t.object_id=c.object_id
    WHERE t.schema_id=SCHEMA_ID(N'dbo') AND COL_LENGTH(N'dbo.'+QUOTENAME(t.name),N'SubscriptionId') IS NOT NULL
      AND (c.name IN (N'ItemId',N'StockItemId') OR EXISTS (
          SELECT 1 FROM sys.foreign_key_columns f WHERE f.parent_object_id=t.object_id AND f.parent_column_id=c.column_id
            AND f.referenced_object_id=OBJECT_ID(N'dbo.Item')
      ));
    SET @Checks=N'SELECT @Existing=COALESCE(SUM(C),0) FROM ('+@Checks+N') CheckCounts;';
    EXEC sys.sp_executesql @Checks,N'@Tenant int,@Existing bigint OUTPUT',@Tenant,@Existing OUTPUT;
    IF @Existing<>0 THROW 51222,'A scoped stock item has a new live operational reference.',1;

    UPDATE i SET StockBranchId=20,IsChanged=1 FROM dbo.Item i JOIN #Move m ON m.Id=i.Id
    WHERE i.SubscriptionId=@Tenant AND i.StockBranchId=1 AND ISNULL(i.IsDeleted,0)=0;
    SET @Changes=@@ROWCOUNT;
    IF (SELECT COUNT(*) FROM dbo.Item WHERE SubscriptionId=@Tenant AND StockBranchId=20 AND ISNULL(IsDeleted,0)=0 AND Id IN (39,40,42,43,44,45))<>6
        THROW 51223,'The intended six current catalog assignments did not resolve.',1;

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END Result,@Changes AS ItemsReassigned;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
