DECLARE @tenant int = 1007;
WITH ActiveLines AS (
 SELECT r.Id RunId,r.Type,r.PeriodStart,r.LastWorkingDay,l.StaffId,r.IsPaid,rv.AccountingJournalVoucherId
 FROM PayrollRun r JOIN PayrollRunRevision rv ON rv.PayrollRunId=r.Id AND rv.RevisionNumber=r.CurrentRevision
 JOIN PayrollLine l ON l.PayrollRunRevisionId=rv.Id
 WHERE r.SubscriptionId=@tenant AND ISNULL(r.IsDeleted,0)=0 AND rv.SubscriptionId=@tenant AND ISNULL(rv.IsDeleted,0)=0
 AND l.SubscriptionId=@tenant AND ISNULL(l.IsDeleted,0)=0
)
SELECT COUNT(DISTINCT x.RunId) Runs,COUNT(*) ActiveLines,
 COUNT(DISTINCT CASE WHEN x.[Type]='FinalSettlement' THEN x.RunId END) Settlements,
 COUNT(DISTINCT CASE WHEN x.[Type]='FinalSettlement' AND later.RunId IS NOT NULL THEN x.RunId END) SameOrLaterSalary,
 COUNT(DISTINCT CASE WHEN x.AccountingJournalVoucherId IS NOT NULL AND x.IsPaid=0 THEN x.RunId END) UnpaidWithAccrual
FROM ActiveLines x LEFT JOIN ActiveLines later ON x.[Type]='FinalSettlement' AND later.StaffId=x.StaffId
 AND later.[Type] IN ('Payroll','LeaveSalary') AND later.PeriodStart>=x.PeriodStart;
SELECT COUNT(*) AS LiveRuns, SUM(CASE WHEN r.Type='FinalSettlement' THEN 1 ELSE 0 END) AS SettlementRoots
FROM PayrollRun r WHERE r.SubscriptionId=@tenant AND ISNULL(r.IsDeleted,0)=0;
