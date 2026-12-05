-- Experimental vehicle and branch fixture refinement. Preview with @Commit = 0.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0, @Tenant int=1007;
DECLARE @Actor nvarchar(50)=N'fleet-demo-refinement-2026-12-01', @Now datetime2=SYSUTCDATETIME();
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1'
   OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106',N'SQL5106.site4now.net')
    THROW 51110,'Unexpected Sigma experimental target.',1;

CREATE TABLE #Profile (Sequence int PRIMARY KEY, KM int NOT NULL, Exterior nvarchar(20) NOT NULL,
    Interior nvarchar(20) NOT NULL, FleetType int NOT NULL, Status int NOT NULL);
INSERT #Profile VALUES
    (1,1200,N'White',N'Black',0,10),
    (2,4800,N'Silver',N'Black',0,10),
    (3,7650,N'Grey',N'Black',0,10),
    (4,4200,N'White',N'Beige',0,10),
    (5,6800,N'Black',N'Beige',0,0),
    (6,5400,N'Silver',N'Black',0,0),
    (7,3150,N'White',N'Black',0,0),
    (8,8700,N'Grey',N'Beige',0,0),
    (9,9250,N'Blue',N'Black',1,0),
    (10,11200,N'White',N'Black',1,0),
    (11,14700,N'Silver',N'Black',1,0),
    (12,15600,N'White',N'Beige',1,0),
    (13,17250,N'White',N'Grey',0,0),
    (14,650,N'White',N'Black',0,0),
    (15,42800,N'Silver',N'Grey',0,0),
    (16,16200,N'Grey',N'Black',0,0),
    (17,12400,N'Blue',N'Black',2,0),
    (18,18200,N'Grey',N'Black',2,0),
    (19,9150,N'White',N'Black',2,0),
    (20,16750,N'Silver',N'Beige',2,0),
    (21,2300,N'Red',N'Black',0,10),
    (22,3050,N'White',N'Grey',0,10),
    (23,4150,N'Grey',N'Black',0,10),
    (24,5300,N'Blue',N'Black',0,10);

DECLARE @Counts table (Operation nvarchar(70),Affected int);
BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @LockResult int;
    EXEC @LockResult=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Vehicles.Vehicle:1007',
        @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @LockResult<0 THROW 51111,'Could not acquire the Sigma vehicle write lock.',1;

    SELECT v.Id,p.Sequence,p.KM,p.Exterior,p.Interior,p.FleetType,p.Status
      INTO #Demo
      FROM #Profile p JOIN dbo.Vehicle v ON v.SubscriptionId=@Tenant AND ISNULL(v.IsDeleted,0)=0
        AND v.FleetNo=CONCAT(N'SIGMA-DEMO-26-',RIGHT(CONCAT(N'000000',p.Sequence),6))
        AND v.CreatedBy=N'fleet-catalog-refresh-2026-12-01' AND v.IsActive=1;
    IF (SELECT COUNT(*) FROM #Demo)<>24
        THROW 51112,'The expected 24 demo vehicles were not found.',1;

    -- Do not overwrite an existing movement, document or operational workflow for a demo unit.
    DECLARE @DependentQueries nvarchar(max),@References int=0;
    SELECT @DependentQueries=STRING_AGG(CONVERT(nvarchar(max),
        N'SELECT COUNT(*) AS C FROM dbo.'+QUOTENAME(r.name)+N' x INNER JOIN #Demo v ON v.Id=x.'+QUOTENAME(c.name)),N' UNION ALL ')
      FROM sys.foreign_key_columns fc
      JOIN sys.tables r ON r.object_id=fc.parent_object_id AND r.schema_id=SCHEMA_ID(N'dbo')
      JOIN sys.columns c ON c.object_id=r.object_id AND c.column_id=fc.parent_column_id
      WHERE fc.referenced_object_id=OBJECT_ID(N'dbo.Vehicle') AND r.name<>N'VehicleStatuses';
    SET @DependentQueries=N'SELECT @References=SUM(C) FROM ('+@DependentQueries+N') RefCounts;';
    EXEC sys.sp_executesql @DependentQueries,N'@References int OUTPUT',@References=@References OUTPUT;
    IF @References>0 OR EXISTS (
        SELECT 1 FROM dbo.VehicleStatuses s JOIN #Demo v ON v.Id=s.VehicleId
        WHERE s.CreatedBy<>@Actor OR s.Status<>v.Status OR ISNULL(s.IsDeleted,0)<>0
    )
        THROW 51113,'A demo vehicle has been used by an operational workflow.',1;

    UPDATE v SET KMs=d.KM,ExteriorColor=d.Exterior,InteriorColor=d.Interior,FleetType=d.FleetType,
                 Notes=N'Experimental fleet example. Official model information and synthetic unit identifiers, odometer, colors and usage.',
                 IsChanged=1
      FROM dbo.Vehicle v JOIN #Demo d ON d.Id=v.Id
      WHERE v.SubscriptionId=@Tenant AND (v.KMs IS NULL OR v.KMs<>d.KM OR ISNULL(v.ExteriorColor,N'')<>d.Exterior
           OR ISNULL(v.InteriorColor,N'')<>d.Interior OR v.FleetType<>d.FleetType);
    INSERT @Counts VALUES(N'Demo vehicle profiles completed',@@ROWCOUNT);

    INSERT dbo.VehicleStatuses (VehicleId,Status,SubscriptionId,No,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT d.Id,d.Status,@Tenant,CONCAT(N'SIGMA-DEMO-STATUS-',RIGHT(CONCAT(N'000000',d.Sequence),6)),0,NEWID(),1,1,0,@Now,@Actor
      FROM #Demo d WHERE NOT EXISTS (SELECT 1 FROM dbo.VehicleStatuses s WHERE s.VehicleId=d.Id AND s.SubscriptionId=@Tenant);
    INSERT @Counts VALUES(N'Initial demo vehicle statuses added',@@ROWCOUNT);

    -- Reassign current test units. Keep vehicle 4 with its open agreements under their existing branch evidence.
    IF (SELECT COUNT(*) FROM dbo.Branch WHERE SubscriptionId=@Tenant AND IsActive=1 AND ISNULL(IsDeleted,0)=0 AND Id IN (2,20))<>2
       OR NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE Id=1 AND SubscriptionId=@Tenant AND IsDeleted=1)
       OR EXISTS (SELECT 1 FROM dbo.Agreement WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0 AND IsClosed=0 AND VehicleId IN (8,9,10))
       OR NOT EXISTS (SELECT 1 FROM dbo.WorkshopMovement WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0 AND VehicleId=8 AND BranchId=2)
       OR NOT EXISTS (SELECT 1 FROM dbo.Job WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0 AND VehicleId=9 AND BranchId=2)
        THROW 51114,'Legacy branch assignment prerequisites changed.',1;

    UPDATE v SET BranchId=b.TargetBranch,IsChanged=1
      FROM dbo.Vehicle v JOIN (VALUES(8,2),(9,2),(10,20)) b(VehicleId,TargetBranch) ON b.VehicleId=v.Id
      WHERE v.BranchId=1 AND v.SubscriptionId=@Tenant AND ISNULL(v.IsDeleted,0)=0;
    INSERT @Counts VALUES(N'Legacy demo vehicles moved to active branches',@@ROWCOUNT);

    -- All 35 single-character tags matched one known test value. The other duplicate groups keep one original token.
    ;WITH RankedTags AS (
        SELECT v.Id, LEN(TRIM(v.eTag)) AS TagLength,
            ROW_NUMBER() OVER (PARTITION BY TRIM(v.eTag) ORDER BY v.Id) AS Occurrence
        FROM dbo.Vehicle v WHERE v.SubscriptionId=@Tenant AND ISNULL(v.IsDeleted,0)=0 AND v.eTag IS NOT NULL
    )
    UPDATE v SET eTag=CONCAT(N'SIGMA-TEST-TAG-LEGACY-',v.Id),IsChanged=1
      FROM dbo.Vehicle v JOIN RankedTags r ON r.Id=v.Id WHERE v.SubscriptionId=@Tenant
        AND (r.TagLength=1 OR r.Occurrence>1) AND v.Id IN (3,4,6,14,16,17,18,62,65,81,93,94,95,96,97,98,99,100,101,102,105,106,107,108,109,110,111,112,113,114,139,140,268,269,270,271,274,275,279,280,281,282);
    INSERT @Counts VALUES(N'Legacy vehicle test tags corrected',@@ROWCOUNT);

    IF EXISTS (
        SELECT 1 FROM #Demo d WHERE (SELECT COUNT(*) FROM dbo.VehicleStatuses s WHERE s.VehicleId=d.Id
            AND s.SubscriptionId=@Tenant AND s.CreatedBy=@Actor AND s.Status=d.Status AND ISNULL(s.IsDeleted,0)=0)<>1
    ) OR EXISTS (SELECT 1 FROM dbo.Vehicle WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0 AND LEN(TRIM(eTag))=1)
      OR EXISTS (SELECT TRIM(eTag) FROM dbo.Vehicle WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0
            AND eTag IS NOT NULL GROUP BY TRIM(eTag) HAVING COUNT(*)>1)
      OR (SELECT COUNT(*) FROM dbo.Vehicle WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0
            AND ((BranchId=2 AND Id IN (8,9)) OR (BranchId=20 AND Id=10)))<>3
        THROW 51115,'Demo fleet integrity checks failed.',1;

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END AS Result;
    SELECT Operation,Affected FROM @Counts;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
