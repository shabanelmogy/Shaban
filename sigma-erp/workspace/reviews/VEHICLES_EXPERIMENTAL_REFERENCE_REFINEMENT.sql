-- Bounded reference-data refresh for the verified Sigma experimental tenant.
-- Preview with @Commit = 0. The transaction is safe to repeat after a committed run.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

DECLARE @Commit bit=0, @Tenant int=1007;
DECLARE @Actor nvarchar(50)=N'fleet-reference-refresh-2026-12-01';
DECLARE @Now datetime2=SYSUTCDATETIME();
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1'
   OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106',N'SQL5106.site4now.net')
    THROW 51100,'Unexpected Sigma experimental target.',1;

CREATE TABLE #Reason (Id int NULL, Previous nvarchar(100) COLLATE DATABASE_DEFAULT,
    Reason nvarchar(100) COLLATE DATABASE_DEFAULT PRIMARY KEY);
INSERT #Reason VALUES
    (5, N'testing', N'Scheduled maintenance in progress'),
    (7, N'ccccc', N'Mechanical diagnosis pending'),
    (8, N'RANIA2', N'Bodywork repair in progress'),
    (12, N'rania', N'Registration renewal pending'),
    (14, N'sd', N'Insurance renewal pending'),
    (16, N'raniaa testing', N'Safety inspection pending'),
    (17, N'new', N'Cleaning and handover preparation'),
    (18, N'testiing', N'Replacement parts pending'),
    (19, N'sigma', N'Recovery or towing pending'),
    (NULL, NULL, N'Tyre replacement in progress'),
    (NULL, NULL, N'Brake inspection pending'),
    (NULL, NULL, N'Battery replacement pending'),
    (NULL, NULL, N'Manufacturer recall service pending'),
    (NULL, NULL, N'Vehicle return inspection pending'),
    (NULL, NULL, N'Roadworthiness reinspection pending');

CREATE TABLE #Variant (Make nvarchar(100) COLLATE DATABASE_DEFAULT, Model nvarchar(100) COLLATE DATABASE_DEFAULT,
    ProductionYear int, BodyStyle nvarchar(50) COLLATE DATABASE_DEFAULT, PRIMARY KEY(Make,Model,ProductionYear,BodyStyle));
INSERT #Variant VALUES
    (N'Toyota', N'Yaris', 2026, N'Sedan'),
    (N'Toyota', N'Corolla', 2026, N'Sedan'),
    (N'Toyota', N'Corolla Hybrid', 2026, N'Sedan'),
    (N'Toyota', N'Camry', 2026, N'Sedan'),
    (N'Toyota', N'Camry Hybrid', 2026, N'Sedan'),
    (N'Toyota', N'Corolla Cross', 2026, N'Crossover'),
    (N'Toyota', N'Corolla Cross Hybrid', 2026, N'Crossover'),
    (N'Toyota', N'Raize', 2026, N'Crossover'),
    (N'Toyota', N'RAV4 Hybrid', 2026, N'SUV'),
    (N'Toyota', N'Fortuner', 2026, N'SUV'),
    (N'Toyota', N'Land Cruiser', 2026, N'SUV'),
    (N'Toyota', N'Land Cruiser Prado', 2027, N'SUV'),
    (N'Toyota', N'Hilux', 2027, N'Double-cab pickup'),
    (N'Toyota', N'Hiace', 2026, N'Passenger van'),
    (N'Toyota', N'Innova Hybrid', 2026, N'MPV'),
    (N'Nissan', N'Sunny', 2024, N'Sedan');

CREATE TABLE #Item (Id int PRIMARY KEY, Name nvarchar(100) COLLATE DATABASE_DEFAULT UNIQUE);
INSERT #Item VALUES
    (1, N'Inspect tyres and check pressure'),
    (2, N'Inspect brake pads and discs'),
    (3, N'Check exterior lights and signals'),
    (4, N'Check fluid levels and leaks'),
    (5, N'Check wipers and washers'),
    (6, N'Inspect battery and terminals'),
    (7, N'Replace engine oil and oil filter'),
    (8, N'Inspect steering and suspension'),
    (9, N'Inspect engine and cabin air filters');

CREATE TABLE #Plan (Name nvarchar(100) COLLATE DATABASE_DEFAULT PRIMARY KEY, KM int, Months int, Notes nvarchar(200));
INSERT #Plan VALUES
    (N'Toyota periodic service', 10000, 6, N'Toyota UAE periodic-service example. Apply the earlier threshold and consult the vehicle maintenance schedule.'),
    (N'Mazda 10,000 km inspection', 10000, 6, N'Mazda UAE 10,000 km or six-month example. Use the vehicle-specific maintenance schedule.'),
    (N'Mazda annual inspection', 20000, 12, N'Mazda UAE 20,000 km or annual inspection example. Verify the checklist against the owner manual.'),
    (N'Honda periodic service', 10000, 6, N'Honda UAE 10,000 km or six-month example. Confirm model and rental-usage requirements.');

CREATE TABLE #PlanItem (PlanName nvarchar(100) COLLATE DATABASE_DEFAULT, ItemId int, PRIMARY KEY(PlanName,ItemId));
INSERT #PlanItem VALUES
    (N'Toyota periodic service', 1),
    (N'Toyota periodic service', 2),
    (N'Toyota periodic service', 3),
    (N'Toyota periodic service', 4),
    (N'Toyota periodic service', 5),
    (N'Toyota periodic service', 7),
    (N'Mazda 10,000 km inspection', 1),
    (N'Mazda 10,000 km inspection', 2),
    (N'Mazda 10,000 km inspection', 4),
    (N'Mazda 10,000 km inspection', 5),
    (N'Mazda 10,000 km inspection', 7),
    (N'Mazda 10,000 km inspection', 9),
    (N'Mazda annual inspection', 1),
    (N'Mazda annual inspection', 2),
    (N'Mazda annual inspection', 3),
    (N'Mazda annual inspection', 4),
    (N'Mazda annual inspection', 6),
    (N'Mazda annual inspection', 7),
    (N'Mazda annual inspection', 8),
    (N'Mazda annual inspection', 9),
    (N'Honda periodic service', 1),
    (N'Honda periodic service', 2),
    (N'Honda periodic service', 3),
    (N'Honda periodic service', 4),
    (N'Honda periodic service', 6),
    (N'Honda periodic service', 7),
    (N'Honda periodic service', 9);

DECLARE @Counts table (Operation nvarchar(50), Affected int);

BEGIN TRY
    BEGIN TRANSACTION;

    IF EXISTS (
        SELECT 1 FROM #Reason p WHERE p.Id IS NOT NULL AND NOT EXISTS
        (SELECT 1 FROM dbo.VehicleNotReadyReason r WHERE r.Id=p.Id AND r.SubscriptionId=@Tenant
         AND ISNULL(r.IsDeleted,0)=0 AND r.Reason IN (p.Previous,p.Reason))
    )
        THROW 51101,'A known reason changed after review.',1;

    SELECT p.BodyStyle,p.ProductionYear,m.Id AS ModelId
      INTO #ModelKeys
      FROM #Variant p
      JOIN dbo.CarMake mk ON mk.Name=p.Make AND mk.SubscriptionId=@Tenant AND ISNULL(mk.IsDeleted,0)=0 AND mk.IsActive=1
      JOIN dbo.CarModel m ON m.MakeId=mk.Id AND m.Name=p.Model AND m.SubscriptionId=@Tenant
                         AND ISNULL(m.IsDeleted,0)=0 AND m.IsActive=1;
    IF (SELECT COUNT(*) FROM #ModelKeys)<>(SELECT COUNT(*) FROM #Variant)
        THROW 51102,'A manufacturer/model link was missing or ambiguous.',1;

    UPDATE r SET Reason=p.Reason,IsChanged=1
      FROM dbo.VehicleNotReadyReason r JOIN #Reason p ON p.Id=r.Id AND p.Previous=r.Reason
      WHERE r.SubscriptionId=@Tenant AND ISNULL(r.IsDeleted,0)=0;
    INSERT @Counts VALUES(N'Not-ready reasons corrected',@@ROWCOUNT);

    INSERT dbo.VehicleNotReadyReason (Reason,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT p.Reason,@Tenant,0,NEWID(),1,1,0,@Now,@Actor FROM #Reason p
      WHERE p.Id IS NULL AND NOT EXISTS (
          SELECT 1 FROM dbo.VehicleNotReadyReason r WHERE r.Reason=p.Reason AND r.SubscriptionId=@Tenant AND ISNULL(r.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Not-ready reasons added',@@ROWCOUNT);

    INSERT dbo.CarType (Type,ModelId,ProductionYear,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT p.BodyStyle,p.ModelId,p.ProductionYear,@Tenant,0,NEWID(),1,1,0,@Now,@Actor FROM #ModelKeys p
      WHERE NOT EXISTS (
          SELECT 1 FROM dbo.CarType d WHERE d.ModelId=p.ModelId AND d.Type=p.BodyStyle AND d.ProductionYear=p.ProductionYear
               AND d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Model/year/body style entries added',@@ROWCOUNT);

    INSERT dbo.ServiceItem (Name,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT p.Name,@Tenant,0,NEWID(),1,1,0,@Now,@Actor FROM #Item p WHERE NOT EXISTS
          (SELECT 1 FROM dbo.ServiceItem i WHERE i.Name=p.Name AND i.SubscriptionId=@Tenant AND ISNULL(i.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Maintenance checklist items added',@@ROWCOUNT);

    INSERT dbo.VehicleService (Name,DueAtKMs,OrMonths,Notes,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT p.Name,p.KM,p.Months,p.Notes,@Tenant,0,NEWID(),1,1,0,@Now,@Actor FROM #Plan p WHERE NOT EXISTS
          (SELECT 1 FROM dbo.VehicleService v WHERE v.Name=p.Name AND v.SubscriptionId=@Tenant AND ISNULL(v.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Workshop service definitions added',@@ROWCOUNT);

    INSERT dbo.VehicleServicePlan (Name,DueAtKms,DueInMonths,Notes,IsInactive,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT p.Name,p.KM,p.Months,p.Notes,0,@Tenant,0,NEWID(),1,1,0,@Now,@Actor FROM #Plan p WHERE NOT EXISTS
          (SELECT 1 FROM dbo.VehicleServicePlan v WHERE v.Name=p.Name AND v.SubscriptionId=@Tenant AND ISNULL(v.IsDeleted,0)=0);
    INSERT @Counts VALUES(N'Periodic maintenance plans added',@@ROWCOUNT);

    SELECT s.Id AS ServiceId,p.Id AS PlanId,i.Id AS ServiceItemId, i.Name AS ItemName
      INTO #DesiredChecklist
      FROM #PlanItem x
      JOIN #Plan spec ON spec.Name=x.PlanName
      JOIN #Item a ON a.Id=x.ItemId
      JOIN dbo.ServiceItem i ON i.Name=a.Name AND i.SubscriptionId=@Tenant AND ISNULL(i.IsDeleted,0)=0 AND i.IsActive=1
      JOIN dbo.VehicleService s ON s.Name=spec.Name AND s.SubscriptionId=@Tenant AND ISNULL(s.IsDeleted,0)=0
          AND s.IsActive=1 AND s.DueAtKMs=spec.KM AND s.OrMonths=spec.Months
      JOIN dbo.VehicleServicePlan p ON p.Name=spec.Name AND p.SubscriptionId=@Tenant AND ISNULL(p.IsDeleted,0)=0
          AND p.IsActive=1 AND p.IsInactive=0 AND p.DueAtKms=spec.KM AND p.DueInMonths=spec.Months;
    IF (SELECT COUNT(*) FROM #DesiredChecklist)<>(SELECT COUNT(*) FROM #PlanItem)
       OR EXISTS (SELECT ServiceId,PlanId,ServiceItemId FROM #DesiredChecklist GROUP BY ServiceId,PlanId,ServiceItemId HAVING COUNT(*)>1)
        THROW 51103,'Maintenance references or published intervals did not resolve uniquely.',1;

    INSERT dbo.ServiceChecklistItem (VehicleServiceId,VehicleServicePlanId,ServiceItemId,Name,SubscriptionId,IsDeleted,
                                      GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT x.VehicleServiceId,x.VehicleServicePlanId,c.ServiceItemId,c.ItemName,@Tenant,0,NEWID(),1,1,0,@Now,@Actor
      FROM #DesiredChecklist c
      CROSS APPLY (VALUES(c.ServiceId,NULL),(NULL,c.PlanId)) x(VehicleServiceId,VehicleServicePlanId)
      WHERE NOT EXISTS (
          SELECT 1 FROM dbo.ServiceChecklistItem d WHERE d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0
            AND d.ServiceItemId=c.ServiceItemId AND ISNULL(d.VehicleServiceId,0)=ISNULL(x.VehicleServiceId,0)
            AND ISNULL(d.VehicleServicePlanId,0)=ISNULL(x.VehicleServicePlanId,0));
    INSERT @Counts VALUES(N'Service and plan checklist links added',@@ROWCOUNT);

    IF EXISTS (
        SELECT 1 FROM #DesiredChecklist c WHERE
        (SELECT COUNT(*) FROM dbo.ServiceChecklistItem d WHERE d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0
         AND d.ServiceItemId=c.ServiceItemId AND d.VehicleServiceId=c.ServiceId AND d.VehicleServicePlanId IS NULL)<>1
        OR (SELECT COUNT(*) FROM dbo.ServiceChecklistItem d WHERE d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0
         AND d.ServiceItemId=c.ServiceItemId AND d.VehicleServicePlanId=c.PlanId AND d.VehicleServiceId IS NULL)<>1
    ) OR EXISTS (
        SELECT 1 FROM #ModelKeys p WHERE (SELECT COUNT(*) FROM dbo.CarType d WHERE d.ModelId=p.ModelId
            AND d.Type=p.BodyStyle AND d.ProductionYear=p.ProductionYear AND d.SubscriptionId=@Tenant AND ISNULL(d.IsDeleted,0)=0)<>1
    ) OR EXISTS (
        SELECT 1 FROM #Reason p WHERE (SELECT COUNT(*) FROM dbo.VehicleNotReadyReason r WHERE r.Reason=p.Reason
            AND r.SubscriptionId=@Tenant AND ISNULL(r.IsDeleted,0)=0)<>1
    )
        THROW 51104,'A refreshed fleet definition is missing or duplicated.',1;

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;

    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END AS Result;
    SELECT Operation,Affected FROM @Counts;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
