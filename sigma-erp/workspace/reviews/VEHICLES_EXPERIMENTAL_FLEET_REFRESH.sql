-- Scope: hosted Sigma experimental ERP, subscription 1007 only.
-- Run with @Commit = 0 first. Scope guards intentionally reject a second committed run.
-- Public model names and documented trim data are real. Unit identifiers are marked as demo.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit = 0;
DECLARE @SubscriptionId int = 1007;
DECLARE @Audit nvarchar(50) = N'fleet-catalog-refresh-2026-12-01';

IF DB_NAME() <> N'db_a82a9c_sigmaoperations1'
   OR CONVERT(nvarchar(128), SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106', N'SQL5106.site4now.net')
    THROW 51000, 'Unexpected Sigma experimental database.', 1;

CREATE TABLE #Makes (
    Id int NULL, OldName nvarchar(100) COLLATE DATABASE_DEFAULT NULL,
    Name nvarchar(100) COLLATE DATABASE_DEFAULT PRIMARY KEY
);
INSERT #Makes VALUES
    (1, N'CarMake1', N'Nissan'),
    (2, N'Make2', N'Hyundai'),
    (3, N'Make3', N'Kia'),
    (4, N'Toyota', N'Toyota'),
    (5, N'bwm', N'BMW'),
    (6, N'Mercedes', N'Mercedes-Benz'),
    (NULL, NULL, N'Mazda'),
    (NULL, NULL, N'Honda');

CREATE TABLE #Models (
    Id int NULL, OldName nvarchar(100) COLLATE DATABASE_DEFAULT NULL,
    Make nvarchar(100) COLLATE DATABASE_DEFAULT NOT NULL, Model nvarchar(100) COLLATE DATABASE_DEFAULT NOT NULL,
    PRIMARY KEY (Make, Model)
);
INSERT #Models VALUES
    (1, N'model2025', N'Nissan', N'Altima'),
    (4, N'Model2', N'Nissan', N'Sunny'),
    (5, N'Corolla', N'Toyota', N'Corolla'),
    (NULL, NULL, N'Toyota', N'Yaris'),
    (NULL, NULL, N'Toyota', N'Corolla Hybrid'),
    (NULL, NULL, N'Toyota', N'Camry'),
    (NULL, NULL, N'Toyota', N'Camry Hybrid'),
    (NULL, NULL, N'Toyota', N'Corolla Cross'),
    (NULL, NULL, N'Toyota', N'Corolla Cross Hybrid'),
    (NULL, NULL, N'Toyota', N'Raize'),
    (NULL, NULL, N'Toyota', N'RAV4'),
    (NULL, NULL, N'Toyota', N'RAV4 Hybrid'),
    (NULL, NULL, N'Toyota', N'Fortuner'),
    (NULL, NULL, N'Toyota', N'Land Cruiser'),
    (NULL, NULL, N'Toyota', N'Land Cruiser Prado'),
    (NULL, NULL, N'Toyota', N'Innova Hybrid'),
    (NULL, NULL, N'Toyota', N'Hiace'),
    (NULL, NULL, N'Toyota', N'Hilux'),
    (NULL, NULL, N'Nissan', N'Kicks'),
    (NULL, NULL, N'Nissan', N'Magnite'),
    (NULL, NULL, N'Nissan', N'X-Trail'),
    (NULL, NULL, N'Nissan', N'X-Terra'),
    (NULL, NULL, N'Nissan', N'Pathfinder'),
    (NULL, NULL, N'Nissan', N'Patrol'),
    (NULL, NULL, N'Nissan', N'Urvan'),
    (NULL, NULL, N'Hyundai', N'Accent'),
    (NULL, NULL, N'Hyundai', N'Elantra'),
    (NULL, NULL, N'Hyundai', N'Creta'),
    (NULL, NULL, N'Hyundai', N'Tucson'),
    (NULL, NULL, N'Hyundai', N'Santa Fe'),
    (NULL, NULL, N'Hyundai', N'Palisade'),
    (NULL, NULL, N'Hyundai', N'Staria'),
    (NULL, NULL, N'Kia', N'Picanto'),
    (NULL, NULL, N'Kia', N'Pegas'),
    (NULL, NULL, N'Kia', N'K3'),
    (NULL, NULL, N'Kia', N'K5'),
    (NULL, NULL, N'Kia', N'Sonet'),
    (NULL, NULL, N'Kia', N'Seltos'),
    (NULL, NULL, N'Kia', N'Sportage L'),
    (NULL, NULL, N'Kia', N'Sorento'),
    (NULL, NULL, N'Kia', N'Carnival'),
    (NULL, NULL, N'Kia', N'EV3'),
    (NULL, NULL, N'Kia', N'EV9'),
    (NULL, NULL, N'Mazda', N'Mazda3 Sedan'),
    (NULL, NULL, N'Mazda', N'Mazda3 Hatchback'),
    (NULL, NULL, N'Mazda', N'CX-3'),
    (NULL, NULL, N'Mazda', N'CX-30'),
    (NULL, NULL, N'Mazda', N'CX-5'),
    (NULL, NULL, N'Mazda', N'CX-60'),
    (NULL, NULL, N'Mazda', N'CX-90'),
    (NULL, NULL, N'Mazda', N'MX-5'),
    (NULL, NULL, N'Honda', N'City'),
    (NULL, NULL, N'Honda', N'Civic'),
    (NULL, NULL, N'Honda', N'Accord'),
    (NULL, NULL, N'Honda', N'HR-V'),
    (NULL, NULL, N'Honda', N'CR-V'),
    (NULL, NULL, N'BMW', N'3 Series'),
    (NULL, NULL, N'BMW', N'5 Series'),
    (NULL, NULL, N'BMW', N'X3'),
    (NULL, NULL, N'BMW', N'X5'),
    (NULL, NULL, N'Mercedes-Benz', N'C-Class'),
    (NULL, NULL, N'Mercedes-Benz', N'E-Class'),
    (NULL, NULL, N'Mercedes-Benz', N'GLC'),
    (NULL, NULL, N'Mercedes-Benz', N'GLE'),
    (NULL, NULL, N'Mercedes-Benz', N'V-Class');

CREATE TABLE #Types (
    Id int NULL, OldName nvarchar(100) COLLATE DATABASE_DEFAULT NULL, Name nvarchar(100) COLLATE DATABASE_DEFAULT PRIMARY KEY,
    AcrissCode char(4) COLLATE DATABASE_DEFAULT NOT NULL, Category int NOT NULL, Body int NOT NULL,
    Drive int NOT NULL, Fuel int NOT NULL, Seats int NOT NULL, CategoryName nvarchar(40) NOT NULL,
    BodyName nvarchar(40) NOT NULL, DriveName nvarchar(40) NOT NULL, FuelName nvarchar(40) NOT NULL
);
INSERT #Types VALUES
    (1, N'HatBag', N'Standard Sedan', N'SDAV', 8, 2, 3, 15, 5, N'Standard', N'4–5 Door', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (2, N'vehicleType2', N'Economy Sedan', N'EDAV', 2, 2, 3, 15, 5, N'Economy', N'4–5 Door', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (3, N'TestAhmed', N'Mini Hatchback', N'MDAV', 0, 2, 3, 15, 5, N'Mini', N'4–5 Door', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (4, N'AhmedDeveloper', N'Premium Sedan', N'PDAV', 12, 2, 3, 15, 5, N'Premium', N'4–5 Door', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (5, N'Sedan', N'Compact Sedan', N'CDAV', 4, 2, 3, 15, 5, N'Compact', N'4–5 Door', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (6, N'Hatchback', N'Compact Hatchback', N'CDAR', 4, 2, 3, 1, 5, N'Compact', N'4–5 Door', N'Automatic, unspecified drive', N'Unspecified fuel with A/C'),
    (7, N'SUV', N'Fullsize 4WD SUV', N'FFBV', 10, 8, 4, 15, 7, N'Fullsize', N'SUV', N'Automatic, 4WD', N'Petrol with A/C'),
    (NULL, NULL, N'Economy Automatic Sedan', N'EDAR', 2, 2, 3, 1, 5, N'Economy', N'4–5 Door', N'Automatic, unspecified drive', N'Unspecified fuel with A/C'),
    (NULL, NULL, N'Compact Automatic Sedan', N'CDAR', 4, 2, 3, 1, 5, N'Compact', N'4–5 Door', N'Automatic, unspecified drive', N'Unspecified fuel with A/C'),
    (NULL, NULL, N'Standard Automatic Sedan', N'SDAR', 8, 2, 3, 1, 5, N'Standard', N'4–5 Door', N'Automatic, unspecified drive', N'Unspecified fuel with A/C'),
    (NULL, NULL, N'Compact Hybrid Sedan', N'CDAH', 4, 2, 3, 5, 5, N'Compact', N'4–5 Door', N'Automatic, unspecified drive', N'Hybrid with A/C'),
    (NULL, NULL, N'Standard Hybrid Sedan', N'SDAH', 8, 2, 3, 5, 5, N'Standard', N'4–5 Door', N'Automatic, unspecified drive', N'Hybrid with A/C'),
    (NULL, NULL, N'Economy Crossover', N'EGAV', 2, 20, 3, 15, 5, N'Economy', N'Crossover', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (NULL, NULL, N'Intermediate Crossover', N'IGAV', 6, 20, 3, 15, 5, N'Intermediate', N'Crossover', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (NULL, NULL, N'Intermediate Hybrid Crossover', N'IGAH', 6, 20, 3, 5, 5, N'Intermediate', N'Crossover', N'Automatic, unspecified drive', N'Hybrid with A/C'),
    (NULL, NULL, N'Standard SUV', N'SFAV', 8, 8, 3, 15, 5, N'Standard', N'SUV', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (NULL, NULL, N'Standard 4WD SUV', N'SFBV', 8, 8, 4, 15, 7, N'Standard', N'SUV', N'Automatic, 4WD', N'Petrol with A/C'),
    (NULL, NULL, N'Standard Hybrid SUV', N'SFAH', 8, 8, 3, 5, 5, N'Standard', N'SUV', N'Automatic, unspecified drive', N'Hybrid with A/C'),
    (NULL, NULL, N'Special Passenger Van', N'XVAV', 17, 4, 3, 15, 13, N'Special', N'Passenger Van', N'Automatic, unspecified drive', N'Petrol with A/C'),
    (NULL, NULL, N'Standard 4WD Double-Cab Pickup', N'SQBV', 8, 12, 4, 15, 5, N'Standard', N'Double-Cab Pickup', N'Automatic, 4WD', N'Petrol with A/C'),
    (NULL, NULL, N'Compact Electric Crossover', N'CGAE', 4, 20, 3, 7, 5, N'Compact', N'Crossover', N'Automatic, unspecified drive', N'Electric'),
    (NULL, NULL, N'Mini Automatic Hatchback', N'MDAR', 0, 2, 3, 1, 5, N'Mini', N'4–5 Door', N'Automatic, unspecified drive', N'Unspecified fuel with A/C'),
    (NULL, NULL, N'Fullsize 4WD Automatic SUV', N'FFBR', 10, 8, 4, 1, 7, N'Fullsize', N'SUV', N'Automatic, 4WD', N'Unspecified fuel with A/C');

CREATE TABLE #Samples (
    Sequence int PRIMARY KEY, Make nvarchar(100) COLLATE DATABASE_DEFAULT NOT NULL,
    Model nvarchar(100) COLLATE DATABASE_DEFAULT NOT NULL, [Type] nvarchar(100) COLLATE DATABASE_DEFAULT NOT NULL,
    ModelYear int NULL, EngineCapacity nvarchar(20) NULL, BranchId int NOT NULL
);
INSERT #Samples VALUES
    (1, N'Toyota', N'Yaris', N'Economy Automatic Sedan', 2026, N'1.5 L', 20),
    (2, N'Toyota', N'Corolla', N'Compact Automatic Sedan', 2026, N'1.6 L', 2),
    (3, N'Toyota', N'Corolla', N'Compact Automatic Sedan', 2026, N'2.0 L', 46),
    (4, N'Toyota', N'Corolla Hybrid', N'Compact Hybrid Sedan', 2026, N'1.8 L', 47),
    (5, N'Toyota', N'Camry', N'Standard Automatic Sedan', 2026, N'2.5 L', 20),
    (6, N'Toyota', N'Camry Hybrid', N'Standard Hybrid Sedan', 2026, N'2.5 L', 2),
    (7, N'Toyota', N'Raize', N'Economy Crossover', 2026, NULL, 46),
    (8, N'Toyota', N'Corolla Cross', N'Intermediate Crossover', 2026, N'1.8 L', 47),
    (9, N'Toyota', N'Corolla Cross Hybrid', N'Intermediate Hybrid Crossover', 2026, N'1.8 L', 20),
    (10, N'Toyota', N'RAV4 Hybrid', N'Standard Hybrid SUV', 2026, NULL, 2),
    (11, N'Toyota', N'Fortuner', N'Standard 4WD SUV', 2026, N'2.7 L', 46),
    (12, N'Toyota', N'Land Cruiser', N'Fullsize 4WD Automatic SUV', 2026, NULL, 47),
    (13, N'Toyota', N'Hiace', N'Special Passenger Van', 2026, NULL, 20),
    (14, N'Toyota', N'Hilux', N'Standard 4WD Double-Cab Pickup', 2027, N'2.7 L', 2),
    (15, N'Nissan', N'Sunny', N'Economy Automatic Sedan', 2024, N'1.6 L', 46),
    (16, N'Nissan', N'Altima', N'Standard Automatic Sedan', NULL, NULL, 47),
    (17, N'Nissan', N'Kicks', N'Intermediate Crossover', NULL, NULL, 20),
    (18, N'Nissan', N'X-Trail', N'Standard SUV', NULL, NULL, 2),
    (19, N'Hyundai', N'Accent', N'Economy Automatic Sedan', NULL, NULL, 46),
    (20, N'Hyundai', N'Tucson', N'Standard SUV', NULL, NULL, 47),
    (21, N'Kia', N'Picanto', N'Mini Automatic Hatchback', NULL, NULL, 20),
    (22, N'Kia', N'EV3', N'Compact Electric Crossover', NULL, NULL, 2),
    (23, N'Mazda', N'CX-30', N'Intermediate Crossover', NULL, NULL, 46),
    (24, N'Honda', N'Civic', N'Compact Automatic Sedan', NULL, NULL, 47);

CREATE TABLE #Overrides (
    Id int PRIMARY KEY, Make nvarchar(100) COLLATE DATABASE_DEFAULT NOT NULL,
    Model nvarchar(100) COLLATE DATABASE_DEFAULT NOT NULL, [Type] nvarchar(100) COLLATE DATABASE_DEFAULT NOT NULL
);
INSERT #Overrides VALUES
    (4, N'Toyota', N'Corolla', N'Compact Sedan'),
    (5, N'Toyota', N'Land Cruiser', N'Fullsize 4WD SUV'),
    (6, N'Toyota', N'Land Cruiser', N'Fullsize 4WD SUV'),
    (8, N'Toyota', N'Camry', N'Standard Sedan'),
    (10, N'Toyota', N'Corolla', N'Compact Sedan'),
    (11, N'Toyota', N'Corolla', N'Compact Sedan'),
    (81, N'Toyota', N'Land Cruiser Prado', N'Fullsize 4WD SUV'),
    (105, N'Hyundai', N'Elantra', N'Compact Sedan'),
    (106, N'Mazda', N'Mazda3 Hatchback', N'Compact Hatchback'),
    (139, N'Toyota', N'RAV4', N'Standard SUV'),
    (275, N'Hyundai', N'Santa Fe', N'Standard SUV'),
    (279, N'Mazda', N'Mazda3 Hatchback', N'Compact Hatchback'),
    (281, N'Toyota', N'Fortuner', N'Standard 4WD SUV');

CREATE TABLE #ExpectedVehicles (Id int PRIMARY KEY);
INSERT #ExpectedVehicles VALUES
    (2), (3), (4), (5), (6), (7), (8), (9), (10), (11), (13), (14),
    (16), (17), (18), (62), (65), (81), (93), (94), (95), (96), (97), (98),
    (99), (100), (101), (102), (105), (106), (107), (108), (109), (110), (111), (112),
    (113), (114), (139), (140), (268), (269), (270), (271), (274), (275), (279), (280),
    (281), (282), (283), (284);

DECLARE @Counts table (Operation nvarchar(80) NOT NULL, Affected int NOT NULL);

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @LockResult int;
    EXEC @LockResult = sys.sp_getapplock @Resource = N'Unique:SiGma.Helpers.Models.Vehicles.Vehicle:1007',
        @LockMode = 'Exclusive', @LockOwner = 'Transaction', @LockTimeout = 10000;
    IF @LockResult < 0 THROW 51001, 'Could not acquire the Sigma vehicle write lock.', 1;

    IF (SELECT COUNT(*) FROM dbo.CarMake WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0) <> 6
       OR (SELECT COUNT(*) FROM dbo.CarModel WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0) <> 3
       OR (SELECT COUNT(*) FROM dbo.VehicleType WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0) <> 7
       OR EXISTS (SELECT 1 FROM dbo.VehicleCategory WHERE SubscriptionId=@SubscriptionId)
       OR EXISTS (SELECT Id FROM dbo.Vehicle WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0 EXCEPT SELECT Id FROM #ExpectedVehicles)
       OR EXISTS (SELECT Id FROM #ExpectedVehicles EXCEPT SELECT Id FROM dbo.Vehicle WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0)
       OR EXISTS (SELECT 1 FROM #Makes p WHERE p.Id IS NOT NULL AND NOT EXISTS
           (SELECT 1 FROM dbo.CarMake d WHERE d.Id=p.Id AND d.Name=p.OldName AND d.SubscriptionId=@SubscriptionId AND ISNULL(d.IsDeleted,0)=0))
       OR EXISTS (SELECT 1 FROM #Models p WHERE p.Id IS NOT NULL AND NOT EXISTS
           (SELECT 1 FROM dbo.CarModel d WHERE d.Id=p.Id AND d.Name=p.OldName AND d.SubscriptionId=@SubscriptionId AND ISNULL(d.IsDeleted,0)=0))
       OR EXISTS (SELECT 1 FROM #Types p WHERE p.Id IS NOT NULL AND NOT EXISTS
           (SELECT 1 FROM dbo.VehicleType d WHERE d.Id=p.Id AND d.Name=p.OldName AND d.SubscriptionId=@SubscriptionId AND ISNULL(d.IsDeleted,0)=0))
       OR EXISTS (SELECT 1 FROM #Samples s WHERE NOT EXISTS
           (SELECT 1 FROM dbo.Branch b WHERE b.Id=s.BranchId AND b.SubscriptionId=@SubscriptionId AND ISNULL(b.IsDeleted,0)=0 AND b.IsActive=1))
        THROW 51002, 'Fleet fixture changed after preflight.', 1;

    UPDATE d SET Name=p.Name, IsChanged=1
      FROM dbo.CarMake d JOIN #Makes p ON p.Id=d.Id
      WHERE d.SubscriptionId=@SubscriptionId AND ISNULL(d.IsDeleted,0)=0 AND d.Name<>p.Name;
    INSERT @Counts VALUES (N'Makes corrected', @@ROWCOUNT);

    INSERT dbo.CarMake (Name, SubscriptionId, IsDeleted, GUID, IsActive, IsValid, IsChanged, CreatedAt, CreatedBy)
      SELECT Name, @SubscriptionId, 0, NEWID(), 1, 1, 0, SYSUTCDATETIME(), @Audit FROM #Makes WHERE Id IS NULL;
    INSERT @Counts VALUES (N'Makes added', @@ROWCOUNT);

    UPDATE d SET Name=p.Model, MakeId=m.Id, IsChanged=1
      FROM dbo.CarModel d JOIN #Models p ON p.Id=d.Id
      JOIN dbo.CarMake m ON m.Name=p.Make AND m.SubscriptionId=@SubscriptionId AND ISNULL(m.IsDeleted,0)=0
      WHERE d.SubscriptionId=@SubscriptionId AND ISNULL(d.IsDeleted,0)=0 AND (d.Name<>p.Model OR ISNULL(d.MakeId,-1)<>m.Id);
    INSERT @Counts VALUES (N'Models corrected', @@ROWCOUNT);

    INSERT dbo.CarModel (Name, MakeId, SubscriptionId, IsDeleted, GUID, IsActive, IsValid, IsChanged, CreatedAt, CreatedBy)
      SELECT p.Model, m.Id, @SubscriptionId, 0, NEWID(), 1, 1, 0, SYSUTCDATETIME(), @Audit
      FROM #Models p JOIN dbo.CarMake m ON m.Name=p.Make AND m.SubscriptionId=@SubscriptionId AND ISNULL(m.IsDeleted,0)=0
      WHERE p.Id IS NULL;
    INSERT @Counts VALUES (N'Models added', @@ROWCOUNT);

    UPDATE d SET Name=p.Name, Detail=CONCAT(p.CategoryName,N' / ',p.BodyName), AcrissCode=p.AcrissCode,
                 VehicleCategory=p.Category, Type=p.Body, AcrissTransDriveType=p.Drive, AcrissFuelAcType=p.Fuel,
                 PassengerCapacity=p.Seats, SmallBagsCapacity=NULL, LargeBagsCapacity=NULL, IsChanged=1
      FROM dbo.VehicleType d JOIN #Types p ON p.Id=d.Id
      WHERE d.SubscriptionId=@SubscriptionId AND ISNULL(d.IsDeleted,0)=0;
    INSERT @Counts VALUES (N'Vehicle types corrected', @@ROWCOUNT);

    INSERT dbo.VehicleType (Name, Detail, AcrissCode, VehicleCategory, Type, AcrissTransDriveType, AcrissFuelAcType,
                            PassengerCapacity, SkipWebBookingCreditCardPayment, HideFromBookingPlugin, IsInactive,
                            SubscriptionId, IsDeleted, GUID, IsActive, IsValid, IsChanged, CreatedAt, CreatedBy)
      SELECT Name, CONCAT(CategoryName,N' / ',BodyName), AcrissCode, Category, Body, Drive, Fuel, Seats, 0, 1, 0,
             @SubscriptionId, 0, NEWID(), 1, 1, 0, SYSUTCDATETIME(), @Audit
      FROM #Types WHERE Id IS NULL;
    INSERT @Counts VALUES (N'Vehicle types added', @@ROWCOUNT);

    INSERT dbo.VehicleCategory (Name, Detail, Category, Type, AcrissTransmissionDriveType, FuelAc, AcrissCode,
                                PassengerCapacity, SmallBagsCapacity, LargeBagsCapacity, Notes, IsInactive, ImageUrl,
                                SubscriptionId, IsDeleted, GUID, IsActive, IsValid, IsChanged, CreatedAt, CreatedBy)
      SELECT Name, CONCAT(CategoryName,N' / ',BodyName), CategoryName, BodyName, DriveName, FuelName, AcrissCode,
             Seats, 0, 0, N'Rental classification example. Luggage capacity is unspecified.', 0, N'',
             @SubscriptionId, 0, NEWID(), 1, 1, 0, SYSUTCDATETIME(), @Audit
      FROM #Types;
    INSERT @Counts VALUES (N'Vehicle category definitions added', @@ROWCOUNT);

    -- Align the current experimental vehicle definitions without replacing vehicle rows.
    -- Keep recognizable Corolla links and use explicit scenarios where the previous model was a placeholder.
    SELECT v.Id, v.FleetNo, v.ChassisNo, v.CarModelId, v.CarMakeId
      INTO #BeforeVehicles
      FROM dbo.Vehicle v JOIN #ExpectedVehicles p ON p.Id=v.Id WHERE v.SubscriptionId=@SubscriptionId;

    UPDATE v SET CarMakeId=m.MakeId, CarModelId=m.Id, VehicleTypeId=t.Id, ACRISSCode=t.AcrissCode,
                 EngineCapacity=CASE WHEN v.Id=11 OR v.Id BETWEEN 93 AND 114 OR v.Id IN (139,140)
                     OR v.Id BETWEEN 268 AND 282 THEN NULL ELSE v.EngineCapacity END, IsChanged=1
      FROM dbo.Vehicle v JOIN #BeforeVehicles p ON p.Id=v.Id
      LEFT JOIN #Overrides o ON o.Id=v.Id
      JOIN dbo.CarModel originalModel ON originalModel.Id=p.CarModelId AND originalModel.SubscriptionId=@SubscriptionId
      JOIN dbo.CarMake originalMake ON originalMake.Id=originalModel.MakeId AND originalMake.SubscriptionId=@SubscriptionId
      JOIN dbo.CarMake selectedMake ON selectedMake.Name=COALESCE(o.Make,originalMake.Name)
             AND selectedMake.SubscriptionId=@SubscriptionId AND ISNULL(selectedMake.IsDeleted,0)=0
      JOIN dbo.CarModel m ON m.Name=COALESCE(o.Model,originalModel.Name) AND m.MakeId=selectedMake.Id
             AND m.SubscriptionId=@SubscriptionId AND ISNULL(m.IsDeleted,0)=0
      JOIN dbo.VehicleType t ON t.Name=COALESCE(o.Type,CASE originalModel.Id WHEN 1 THEN N'Standard Sedan'
             WHEN 4 THEN N'Economy Sedan' WHEN 5 THEN N'Compact Sedan' END)
             AND t.SubscriptionId=@SubscriptionId AND ISNULL(t.IsDeleted,0)=0
      WHERE v.SubscriptionId=@SubscriptionId AND ISNULL(v.IsDeleted,0)=0;
    INSERT @Counts VALUES (N'Existing active and inactive vehicle records corrected', @@ROWCOUNT);

    -- Keep one occurrence of each known internal duplicate. Before replacing a test chassis token,
    -- verify that none of the current tenant's document snapshots identify a unit by that value.
    IF EXISTS (
        SELECT 1 FROM #BeforeVehicles duplicate JOIN #BeforeVehicles first ON first.Id=2 AND duplicate.Id IN (3,4)
        WHERE duplicate.ChassisNo<>first.ChassisNo OR duplicate.ChassisNo NOT LIKE N'TEST%'
    ) OR (SELECT COUNT(*) FROM #BeforeVehicles WHERE Id IN (2,3,4) AND ChassisNo LIKE N'TEST%') <> 3
        THROW 51003, 'Duplicate experimental chassis evidence changed.', 1;

    DECLARE @OldChassis nvarchar(max) = (SELECT ChassisNo FROM #BeforeVehicles WHERE Id=2);
    IF EXISTS (SELECT 1 FROM dbo.BillDetail WHERE SubscriptionId=@SubscriptionId AND ChassisNo=@OldChassis)
       OR EXISTS (SELECT 1 FROM dbo.DeliveryNote WHERE SubscriptionId=@SubscriptionId AND ChassisNo=@OldChassis)
       OR EXISTS (SELECT 1 FROM dbo.GoodsReceivedNoteDetail WHERE SubscriptionId=@SubscriptionId AND ChassisNo=@OldChassis)
       OR EXISTS (SELECT 1 FROM dbo.SalesAgreementItem WHERE SubscriptionId=@SubscriptionId AND ChassisNo=@OldChassis)
       OR EXISTS (SELECT 1 FROM dbo.SalesDeliveryNote WHERE SubscriptionId=@SubscriptionId AND ChassisNo=@OldChassis)
       OR EXISTS (SELECT 1 FROM dbo.Equipment WHERE SubscriptionId=@SubscriptionId AND ChassisNo=@OldChassis)
        THROW 51004, 'A historical record uses the duplicate chassis text.', 1;

    ;WITH Duplicates AS (
        SELECT Id,
               ROW_NUMBER() OVER (PARTITION BY TRIM(FleetNo) ORDER BY Id) AS FleetOccurrence,
               ROW_NUMBER() OVER (PARTITION BY TRIM(ChassisNo) ORDER BY Id) AS ChassisOccurrence
        FROM #BeforeVehicles
    )
    UPDATE v SET FleetNo=CASE WHEN d.FleetOccurrence>1 THEN CONCAT(N'SIGMA-DEMO-OLD-',v.Id) ELSE v.FleetNo END,
                 ChassisNo=CASE WHEN d.ChassisOccurrence>1 THEN CONCAT(N'TEST-LEGACY-',RIGHT(CONCAT(N'00000',v.Id),5))
                           ELSE v.ChassisNo END,
                 eTag=CASE WHEN v.Id=9 AND NULLIF(TRIM(v.eTag),N'') IS NULL THEN N'SIGMA-DEMO-TAG-OLD-9' ELSE v.eTag END
      FROM dbo.Vehicle v JOIN Duplicates d ON d.Id=v.Id
      WHERE v.SubscriptionId=@SubscriptionId AND ISNULL(v.IsDeleted,0)=0
        AND (d.FleetOccurrence>1 OR d.ChassisOccurrence>1 OR (v.Id=9 AND NULLIF(TRIM(v.eTag),N'') IS NULL));
    INSERT @Counts VALUES (N'Vehicles with duplicate or missing identifiers repaired', @@ROWCOUNT);

    -- Sales Fleet shares these make and model definitions. Keep sale and accounting fields intact.
    UPDATE e SET CarMakeId=m.MakeId,
                 VehicleTypeId=CASE WHEN m.Id=1 THEN 1 WHEN m.Id=4 THEN 2 END,
                 Year=CASE WHEN e.Year NOT BETWEEN 1900 AND 2027 THEN NULL ELSE e.Year END, IsChanged=1
      FROM dbo.Equipment e JOIN dbo.CarModel m ON m.Id=e.CarModelId AND m.SubscriptionId=@SubscriptionId
      WHERE e.SubscriptionId=@SubscriptionId AND ISNULL(e.IsDeleted,0)=0
        AND e.Id IN (2,3,4,5,6,7,8,9,11,12,15) AND e.CarModelId IN (1,4);
    INSERT @Counts VALUES (N'Related Sales Fleet definitions repaired', @@ROWCOUNT);

    -- Only established test tariff titles. Keep every tariff ID, assignment and amount.
    UPDATE r SET Name=t.Name+N' Tariff', IsChanged=1
      FROM dbo.Tariff r JOIN dbo.VehicleType t ON t.Id=r.VehicleTypeId AND t.SubscriptionId=@SubscriptionId
      WHERE r.SubscriptionId=@SubscriptionId AND ISNULL(r.IsDeleted,0)=0
        AND ((r.Id=3 AND r.Name=N'String') OR (r.Id=8 AND r.Name=N'A') OR (r.Id=10 AND r.Name=N'AhmedDeveloper'));
    INSERT @Counts VALUES (N'Rental tariff titles corrected', @@ROWCOUNT);

    UPDATE r SET Name=t.Name+N' Lease Tariff', IsChanged=1
      FROM dbo.LeaseTariff r JOIN dbo.VehicleType t ON t.Id=r.VehicleTypeId AND t.SubscriptionId=@SubscriptionId
      WHERE r.SubscriptionId=@SubscriptionId AND ISNULL(r.IsDeleted,0)=0
        AND ((r.Id=1 AND r.Name=N'Ahmed') OR (r.Id=3 AND r.Name=N'AhmedDeveloper') OR (r.Id=4 AND r.Name=N'TestAhmed'));
    INSERT @Counts VALUES (N'Lease tariff titles corrected', @@ROWCOUNT);

    INSERT dbo.Vehicle (BranchId, PlateNo, CarMakeId, CarModelId, Year, ChassisNo, EngineCapacity, eTag,
                        ACRISSCode, IsActive, FleetType, Ownership, FleetNo, Notes, SubscriptionId, IsDeleted,
                        GUID, IsValid, IsChanged, CreatedAt, CreatedBy, VehicleTypeId, No)
      SELECT s.BranchId, CONCAT(N'SIGMA-TEST-',n.Suffix), m.MakeId, m.Id, s.ModelYear, CONCAT(N'TEST-FLEET-',n.Suffix),
             s.EngineCapacity, CONCAT(N'SIGMA-TEST-TAG-',n.Suffix), t.AcrissCode, 1, 0, 0,
             CONCAT(N'SIGMA-DEMO-26-',n.Suffix), N'Experimental fleet example. Official model data and synthetic unit identifiers.',
             @SubscriptionId, 0, NEWID(), 1, 0, SYSUTCDATETIME(), @Audit, t.Id, CONCAT(N'SIGMA-DEMO-26-',n.Suffix)
      FROM #Samples s
      CROSS APPLY (SELECT RIGHT(CONCAT(N'000000',s.Sequence),6) AS Suffix) n
      JOIN dbo.CarMake mk ON mk.Name=s.Make AND mk.SubscriptionId=@SubscriptionId AND ISNULL(mk.IsDeleted,0)=0
      JOIN dbo.CarModel m ON m.MakeId=mk.Id AND m.Name=s.Model AND m.SubscriptionId=@SubscriptionId AND ISNULL(m.IsDeleted,0)=0
      JOIN dbo.VehicleType t ON t.Name=s.Type AND t.SubscriptionId=@SubscriptionId AND ISNULL(t.IsDeleted,0)=0 AND t.IsInactive=0;
    INSERT @Counts VALUES (N'Experimental vehicles added', @@ROWCOUNT);

    IF (SELECT Affected FROM @Counts WHERE Operation=N'Existing active and inactive vehicle records corrected') <> 52
       OR (SELECT Affected FROM @Counts WHERE Operation=N'Vehicles with duplicate or missing identifiers repaired') <> 4
       OR (SELECT Affected FROM @Counts WHERE Operation=N'Related Sales Fleet definitions repaired') <> 11
       OR (SELECT Affected FROM @Counts WHERE Operation=N'Rental tariff titles corrected') <> 3
       OR (SELECT Affected FROM @Counts WHERE Operation=N'Lease tariff titles corrected') <> 3
       OR (SELECT COUNT(*) FROM dbo.Vehicle WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0) <> 76
       OR (SELECT COUNT(*) FROM dbo.CarMake WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0) <> 8
       OR (SELECT COUNT(*) FROM dbo.CarModel WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0) <> 65
       OR (SELECT COUNT(*) FROM dbo.VehicleType WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0) <> 23
       OR (SELECT COUNT(*) FROM dbo.VehicleCategory WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0) <> 23
       OR EXISTS (
          SELECT 1 FROM dbo.Vehicle v
          LEFT JOIN dbo.CarModel m ON m.Id=v.CarModelId AND m.SubscriptionId=@SubscriptionId AND ISNULL(m.IsDeleted,0)=0
          LEFT JOIN dbo.CarMake mk ON mk.Id=v.CarMakeId AND mk.SubscriptionId=@SubscriptionId AND ISNULL(mk.IsDeleted,0)=0
          LEFT JOIN dbo.VehicleType t ON t.Id=v.VehicleTypeId AND t.SubscriptionId=@SubscriptionId AND ISNULL(t.IsDeleted,0)=0
          WHERE v.SubscriptionId=@SubscriptionId AND ISNULL(v.IsDeleted,0)=0
            AND (mk.Id IS NULL OR m.Id IS NULL OR ISNULL(m.MakeId,-1)<>mk.Id OR t.Id IS NULL
                OR COALESCE(t.AcrissCode,N'')=N'' OR COALESCE(v.ACRISSCode,N'')<>t.AcrissCode
                OR NULLIF(TRIM(v.PlateNo),N'') IS NULL OR NULLIF(TRIM(v.FleetNo),N'') IS NULL
                OR NULLIF(TRIM(v.ChassisNo),N'') IS NULL OR NULLIF(TRIM(v.eTag),N'') IS NULL))
       OR EXISTS (SELECT TRIM(FleetNo) FROM dbo.Vehicle WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0 GROUP BY TRIM(FleetNo) HAVING COUNT(*)>1)
       OR EXISTS (SELECT TRIM(ChassisNo) FROM dbo.Vehicle WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0 GROUP BY TRIM(ChassisNo) HAVING COUNT(*)>1)
       OR EXISTS (SELECT TRIM(PlateNo) FROM dbo.Vehicle WHERE SubscriptionId=@SubscriptionId AND ISNULL(IsDeleted,0)=0 GROUP BY TRIM(PlateNo) HAVING COUNT(*)>1)
        THROW 51005, 'Fleet refresh integrity check failed.', 1;

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;

    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END AS Result;
    SELECT Operation,Affected FROM @Counts;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
