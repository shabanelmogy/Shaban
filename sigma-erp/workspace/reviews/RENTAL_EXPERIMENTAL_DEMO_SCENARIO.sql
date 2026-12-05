-- Internal Rental training scenario using existing experimental rates.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0,@Tenant int=1007,@Branch int=20;
DECLARE @Actor nvarchar(50)=N'rental-demo-data-2026-12-02',@Now datetime2=SYSUTCDATETIME();
DECLARE @Pickup datetime2='2026-12-03T09:00:00',@Dropoff datetime2='2026-12-05T09:00:00';
DECLARE @Counts table (Area nvarchar(100),Affected int);
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1' OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106',N'SQL5106.site4now.net')
    THROW 51320,'Unexpected Sigma experimental target.',1;

BEGIN TRY
    BEGIN TRANSACTION;
    DECLARE @LockResult int;
    EXEC @LockResult=sys.sp_getapplock @Resource=N'Unique:SiGma.Helpers.Models.Vehicles.Vehicle:1007',
       @LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=10000;
    IF @LockResult<0 THROW 51321,'Could not acquire the vehicle writer lock.',1;

    DECLARE @Customer int=(SELECT Id FROM dbo.Partner WHERE SubscriptionId=@Tenant AND No=N'DEMO-CUST-01'
       AND PartnerType=1 AND BranchId=@Branch AND BillingInfoId IS NULL AND IsActive=1 AND IsInactive=0 AND IsDeleted=0);
    DECLARE @Tax decimal(8,2)=(SELECT TOP(1) TaxPercentage FROM dbo.SettingsCommonModel
       WHERE SubscriptionId=@Tenant AND IsDeleted=0 AND IsActive=1 AND CreateNewBookingAlwaysAsConfirmed=0 ORDER BY Id DESC);
    DECLARE @Rate decimal(15,2)=(SELECT r.Rate FROM dbo.TariffRentalRate r JOIN dbo.Tariff t ON t.Id=r.TariffId AND t.SubscriptionId=r.SubscriptionId
       WHERE r.Id=139 AND r.SubscriptionId=@Tenant AND r.IsDeleted=0 AND r.FromDay=N'1' AND r.ToDay=N'10'
             AND r.RateType=0 AND r.TariffRentalType=0 AND r.YoungDriverRate=0
             AND t.Id=10 AND t.VehicleTypeId=4 AND t.Type=0 AND t.IsInactive=0 AND t.IsDeleted=0);
    DECLARE @QuoteRate decimal(15,2)=(SELECT i.RatePerMonth FROM dbo.RentalQuotationItem i JOIN dbo.RentalQuotation q
       ON q.Id=i.RentalQuotationId AND q.SubscriptionId=i.SubscriptionId WHERE i.Id=44 AND i.CarModelId=1
         AND q.SubscriptionId=@Tenant AND q.IsDeleted=0 AND i.IsDeleted=0 AND q.CustomerApproval=1 AND q.InternalApproval=1);

    IF @Customer IS NULL OR @Tax IS NULL OR @Tax<>5 OR @Rate IS NULL OR @Rate<>500 OR @QuoteRate IS NULL OR @QuoteRate<>1000
       OR NOT EXISTS (SELECT 1 FROM dbo.Branch WHERE Id=@Branch AND SubscriptionId=@Tenant AND IsActive=1 AND IsDeleted=0)
       OR EXISTS (SELECT 1 FROM dbo.TariffSetting WHERE SubscriptionId=@Tenant AND BranchId=@Branch AND ISNULL(IsDeleted,0)=0)
       OR NOT EXISTS (SELECT 1 FROM dbo.CarModel m JOIN dbo.CarMake k ON k.Id=m.MakeId AND k.SubscriptionId=m.SubscriptionId
             WHERE m.SubscriptionId=@Tenant AND m.Id=108 AND m.Name=N'3 Series' AND m.IsDeleted=0
                AND k.Id=5 AND k.Name=N'BMW' AND k.IsDeleted=0 AND m.IsActive=1 AND k.IsActive=1)
       OR NOT EXISTS (SELECT 1 FROM dbo.VehicleType WHERE SubscriptionId=@Tenant AND Id=37 AND Name=N'Standard Automatic Sedan' AND IsDeleted=0 AND IsInactive=0)
        THROW 51322,'Reference rates, tax, branch or demonstration records changed.',1;

    DECLARE @DemoType int=(SELECT Id FROM dbo.VehicleType WHERE SubscriptionId=@Tenant AND Name=N'Demo Premium Sedan' AND IsDeleted=0);
    IF @DemoType IS NULL
    BEGIN
        INSERT dbo.VehicleType (Name,Detail,AcrissCode,VehicleCategory,Type,AcrissTransDriveType,AcrissFuelAcType,PassengerCapacity,
          SkipWebBookingCreditCardPayment,HideFromBookingPlugin,IsInactive,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
        SELECT N'Demo Premium Sedan',N'Internal rental demonstration class',AcrissCode,VehicleCategory,Type,AcrissTransDriveType,
          AcrissFuelAcType,PassengerCapacity,0,1,0,@Tenant,0,NEWID(),1,1,0,@Now,@Actor
        FROM dbo.VehicleType WHERE Id=4 AND SubscriptionId=@Tenant AND IsDeleted=0 AND IsActive=1 AND IsInactive=0 AND AcrissCode=N'PDAV';
        SET @DemoType=CONVERT(int,SCOPE_IDENTITY());
        INSERT @Counts VALUES(N'Internal demonstration vehicle type added',1);
    END;
    IF NOT EXISTS (SELECT 1 FROM dbo.VehicleType WHERE Id=@DemoType AND SubscriptionId=@Tenant AND CreatedBy=@Actor
                   AND AcrissCode=N'PDAV' AND IsDeleted=0 AND IsActive=1 AND IsInactive=0 AND HideFromBookingPlugin=1)
       THROW 51323,'The internal vehicle type could not be verified.',1;

    DECLARE @Tariff int=(SELECT Id FROM dbo.Tariff WHERE SubscriptionId=@Tenant AND VehicleTypeId=@DemoType
         AND TariffCardId IS NULL AND Type=0 AND IsDeleted=0 AND IsInactive=0);
    IF @Tariff IS NULL
    BEGIN
        INSERT dbo.Tariff (Name,TariffGroup,IsInactive,VehicleTypeId,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy,Type)
          VALUES(N'Demo Premium Sedan Daily',N'',0,@DemoType,@Tenant,0,NEWID(),1,1,0,@Now,@Actor,0);
        SET @Tariff=CONVERT(int,SCOPE_IDENTITY());
        INSERT dbo.TariffRentalRate (TariffId,FromDay,ToDay,RateType,TariffRentalType,Rate,YoungDriverRate,
          SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
          VALUES(@Tariff,N'1',N'10',0,0,@Rate,0,@Tenant,0,NEWID(),1,1,0,@Now,@Actor);
        INSERT @Counts VALUES(N'Demo-only tariff and matching daily rate added',1);
    END;
    IF NOT EXISTS (SELECT 1 FROM dbo.Tariff WHERE Id=@Tariff AND SubscriptionId=@Tenant AND CreatedBy=@Actor)
       OR (SELECT COUNT(*) FROM dbo.TariffRentalRate WHERE SubscriptionId=@Tenant AND TariffId=@Tariff AND IsDeleted=0
           AND FromDay=N'1' AND ToDay=N'10' AND RateType=0 AND TariffRentalType=0 AND Rate=@Rate AND YoungDriverRate=0)<>1
        THROW 51324,'The isolated demo rate is invalid.',1;

    DECLARE @Vehicles table(Id int, FleetNo nvarchar(60));
    INSERT dbo.Vehicle (BranchId,PlateNo,CarMakeId,CarModelId,ChassisNo,KMs,InteriorColor,ExteriorColor,eTag,ACRISSCode,IsActive,FleetType,
      Ownership,FleetNo,Notes,SubscriptionId,IsDeleted,GUID,IsValid,IsChanged,CreatedAt,CreatedBy,VehicleTypeId,No)
      OUTPUT inserted.Id,inserted.FleetNo INTO @Vehicles
      SELECT @Branch,CONCAT(N'DEMO-RENT-PL-',x.Code),5,108,CONCAT(N'TEST-RENT-VIN-',x.Code),x.Km,N'Black',x.Color,
          CONCAT(N'DEMO-RENT-TAG-',x.Code),N'PDAV',1,0,0,CONCAT(N'DEMO-RENTAL-',x.Code),N'Internal demonstration unit with synthetic identifiers and mileage.',
          @Tenant,0,NEWID(),1,0,@Now,@Actor,@DemoType,CONCAT(N'DEMO-RENTAL-',x.Code)
      FROM (VALUES(N'01',7400,N'Silver'),(N'02',5200,N'White')) x(Code,Km,Color)
      WHERE NOT EXISTS (SELECT 1 FROM dbo.Vehicle v WHERE v.SubscriptionId=@Tenant AND v.IsDeleted=0
          AND (v.FleetNo=CONCAT(N'DEMO-RENTAL-',x.Code) OR v.PlateNo=CONCAT(N'DEMO-RENT-PL-',x.Code)
              OR v.ChassisNo=CONCAT(N'TEST-RENT-VIN-',x.Code) OR v.eTag=CONCAT(N'DEMO-RENT-TAG-',x.Code)));
    INSERT @Counts VALUES(N'Demonstration vehicles added',@@ROWCOUNT);
    INSERT dbo.VehicleStatuses (VehicleId,Status,SubscriptionId,No,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
      SELECT Id,0,@Tenant,CONCAT(FleetNo,N'-STATUS'),0,NEWID(),1,1,0,@Now,@Actor FROM @Vehicles;
    INSERT @Counts VALUES(N'Initial vehicle statuses added',@@ROWCOUNT);

    DECLARE @Vehicle int=(SELECT Id FROM dbo.Vehicle WHERE SubscriptionId=@Tenant AND IsDeleted=0 AND IsActive=1
        AND FleetNo=N'DEMO-RENTAL-01' AND BranchId=@Branch AND VehicleTypeId=@DemoType AND CarModelId=108 AND CreatedBy=@Actor);
    IF @Vehicle IS NULL OR (SELECT COUNT(*) FROM dbo.Vehicle WHERE SubscriptionId=@Tenant AND IsDeleted=0
           AND BranchId=@Branch AND VehicleTypeId=@DemoType AND CreatedBy=@Actor AND FleetNo IN (N'DEMO-RENTAL-01',N'DEMO-RENTAL-02'))<>2
        THROW 51325,'The demonstration vehicles could not be verified.',1;

    DECLARE @Driver int=(SELECT Id FROM dbo.Partner WHERE SubscriptionId=@Tenant AND No=N'DEMO-RENTAL-DRIVER-01' AND IsDeleted=0);
    IF @Driver IS NULL
    BEGIN
        INSERT dbo.Partner (Name,PartnerType,BranchId,No,IsInactive,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
          VALUES(N'Demo Rental Driver',4,@Branch,N'DEMO-RENTAL-DRIVER-01',0,@Tenant,0,NEWID(),1,1,0,@Now,@Actor);
        SET @Driver=CONVERT(int,SCOPE_IDENTITY());
        INSERT dbo.MemberPartner(Id,FirstName,LastName) VALUES(@Driver,N'Demo',N'Rental Driver');
        INSERT dbo.Driver (Id,CompanyId) VALUES(@Driver,@Customer);
        INSERT @Counts VALUES(N'Fictional training driver added',1);
    END;

    IF NOT EXISTS (SELECT 1 FROM dbo.Driver d JOIN dbo.Partner p ON p.Id=d.Id WHERE d.Id=@Driver AND d.CompanyId=@Customer
        AND p.SubscriptionId=@Tenant AND p.IsDeleted=0 AND p.IsActive=1 AND p.CreatedBy=@Actor)
        THROW 51326,'The selected training driver is invalid.',1;

    IF NOT EXISTS (SELECT 1 FROM dbo.Booking WHERE SubscriptionId=@Tenant AND No=N'DEMO-RENTAL-BOOKING-01' AND IsDeleted=0)
    BEGIN
        IF EXISTS (SELECT 1 FROM dbo.Booking WHERE SubscriptionId=@Tenant AND VehicleId=@Vehicle AND IsDeleted=0
                  AND Status IN(0,1) AND PickUp<@Dropoff AND DropOff>@Pickup)
           OR EXISTS (SELECT 1 FROM dbo.Agreement a JOIN dbo.RentalAgreement r ON r.Id=a.Id WHERE a.SubscriptionId=@Tenant
                  AND a.VehicleId=@Vehicle AND ISNULL(a.IsDeleted,0)=0 AND a.IsClosed=0 AND r.IsVoided=0
                  AND a.DateAndTime<@Dropoff AND r.ReturnDateAndTime>@Pickup)
           OR EXISTS (SELECT 1 FROM dbo.Agreement a JOIN dbo.LeaseAgreement l ON l.Id=a.Id WHERE a.SubscriptionId=@Tenant
                  AND a.VehicleId=@Vehicle AND ISNULL(a.IsDeleted,0)=0 AND a.IsClosed=0 AND l.IsVoided=0
                  AND a.DateAndTime<@Dropoff AND l.EndDate>@Pickup)
            THROW 51327,'The demo vehicle was booked by another workflow.',1;

        DECLARE @Net decimal(15,2)=@Rate*DATEDIFF(day,@Pickup,@Dropoff);
        INSERT dbo.Booking (Type,PickUp,PickUpLocationId,DropOff,DropOffLocationId,TotalDays,Hours,Inactive,VehicleId,CustomerType,
          DriverId,Discount,TotalCharges,Advance,Deposit,VehicleTypeId,Notes,SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,
          CreatedAt,CreatedBy,No,CustomerId,MakeAndModelId,TaxPercent,Status)
        VALUES (0,@Pickup,@Branch,@Dropoff,@Branch,2,0,0,@Vehicle,0,@Driver,0,@Net+ROUND(@Net*@Tax/100.0,2),0,0,@DemoType,
          N'Demo reservation for the Rental Booking list and Rental Planner. No actual advance or deposit.',
          @Tenant,0,NEWID(),1,1,0,@Now,@Actor,N'DEMO-RENTAL-BOOKING-01',@Customer,108,@Tax,0);
        DECLARE @Booking int=CONVERT(int,SCOPE_IDENTITY());
        INSERT dbo.BookingCharge (ChargeType,RateUnit,TotalCharge,BookingId,IsSelected,Rate,InvoiceToDriver,SubscriptionId,
          IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
        VALUES (0,N'/Day',@Net,@Booking,1,@Rate,0,@Tenant,0,NEWID(),1,1,0,@Now,@Actor);
        INSERT dbo.BookingHistory (BookingId,Action,FromStatus,ToStatus,Notes,SubscriptionId,IsDeleted,
          GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy)
        VALUES (@Booking,0,0,0,N'Demo booking created for internal testing.',@Tenant,0,NEWID(),1,1,0,@Now,@Actor);
        INSERT @Counts VALUES(N'Dated demo reservation added with charge and history',1);
    END;

    IF NOT EXISTS (SELECT 1 FROM dbo.RentalQuotation WHERE SubscriptionId=@Tenant AND No=N'DEMO-RENTAL-QUOTE-01' AND IsDeleted=0)
    BEGIN
        DECLARE @QuoteTotal decimal(15,2)=@QuoteRate+ROUND(@QuoteRate*@Tax/100.0,2);
        INSERT dbo.RentalQuotation (Date,Type,CustomerId,BranchId,Total,Discount,GrandTotal,Notes,SubscriptionId,No,IsDeleted,
           GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy,CustomerApproval,InternalApproval)
         VALUES (CONVERT(date,@Now),2,@Customer,@Branch,@QuoteTotal,0,@QuoteTotal,
           N'Internal draft quotation using an existing experimental monthly rate.',@Tenant,N'DEMO-RENTAL-QUOTE-01',0,
           NEWID(),1,1,0,@Now,@Actor,0,0);
        DECLARE @Quote int=CONVERT(int,SCOPE_IDENTITY());
        INSERT dbo.RentalQuotationItem (CarModelId,VehicleTypeId,Description,Units,PeriodInMonths,RatePerMonth,RentalQuotationId,
           SubscriptionId,IsDeleted,GUID,IsActive,IsValid,IsChanged,CreatedAt,CreatedBy,TaxPercent)
        VALUES (1,37,N'Nissan Altima or equivalent standard automatic sedan',1,1,@QuoteRate,@Quote,
           @Tenant,0,NEWID(),1,1,0,@Now,@Actor,@Tax);
        INSERT @Counts VALUES(N'Draft demo quotation added with one monthly line',1);
    END;

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END Result;
    SELECT Area,Affected FROM @Counts WHERE Affected<>0 ORDER BY Area;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
