-- Tenant 1007 legacy saved-card cleanup. No card value is selected or returned.
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
DECLARE @Commit bit=0,@Tenant int=1007;
IF DB_NAME()<>N'db_a82a9c_sigmaoperations1' OR CONVERT(nvarchar(128),SERVERPROPERTY('ServerName')) NOT IN (N'SQL5106',N'SQL5106.site4now.net')
    THROW 51200,'Unexpected Sigma experimental target.',1;
DECLARE @Cards int,@Settings int;
BEGIN TRY
    BEGIN TRANSACTION;

    -- Match CreditCardInfo.SetLastFour. Keep four ASCII digits when they exist and clear the obsolete verification column.
    UPDATE c SET CardNumber=s.SafeLastFour,CVV=N'',IsChanged=1
    FROM dbo.CreditCardInfo c
    CROSS APPLY (SELECT RIGHT(TRIM(c.CardNumber),4) AS LastFour) n
    CROSS APPLY (SELECT CASE WHEN LEN(n.LastFour)=4 AND n.LastFour COLLATE Latin1_General_100_BIN2 NOT LIKE N'%[^0-9]%'
                            THEN n.LastFour ELSE N'' END AS SafeLastFour) s
    WHERE c.SubscriptionId=@Tenant AND (CONVERT(varbinary(max),c.CardNumber)<>CONVERT(varbinary(max),s.SafeLastFour) OR DATALENGTH(c.CVV)<>0);
    SET @Cards=@@ROWCOUNT;

    UPDATE dbo.IndividualCustomerSettings SET CreditCardCvv=0,IsChanged=1
    WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0 AND CreditCardCvv=1;
    SET @Settings=@@ROWCOUNT;

    IF EXISTS (
        SELECT 1 FROM dbo.CreditCardInfo WHERE SubscriptionId=@Tenant
        AND (DATALENGTH(CVV)<>0 OR DATALENGTH(CardNumber) NOT IN (0,8)
            OR CardNumber COLLATE Latin1_General_100_BIN2 LIKE N'%[^0-9]%')
    ) OR EXISTS (
        SELECT 1 FROM dbo.IndividualCustomerSettings WHERE SubscriptionId=@Tenant AND ISNULL(IsDeleted,0)=0 AND CreditCardCvv=1
    )
        THROW 51201,'Legacy card fields did not match the storage contract.',1;

    IF @Commit=1 COMMIT TRANSACTION;
    ELSE ROLLBACK TRANSACTION;
    SELECT CASE @Commit WHEN 1 THEN 'Committed' ELSE 'Rolled back' END Result,@Cards AS CardRowsCleaned,@Settings AS SettingsCorrected;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
