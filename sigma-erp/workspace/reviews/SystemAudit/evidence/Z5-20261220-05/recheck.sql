DECLARE @tenant int=1007;
-- Execute alongside the preceding run/journal inventory in ../Z5-20261220-04/demo-read.sql.
SELECT r.CurrentRevision,rv.PolicyVersion,rv.TotalNet,COUNT(*) AS Lines,
 SUM(CASE WHEN JSON_QUERY(l.SourceSnapshot,'$.AccountingComponents')<>'[]' THEN 1 ELSE 0 END) WithComponents,
 r.IsPaid, r.ApprovedRevisionNumber,rv.AccountingJournalVoucherId
FROM PayrollRun r JOIN PayrollRunRevision rv ON rv.PayrollRunId=r.Id AND r.CurrentRevision=rv.RevisionNumber AND rv.SubscriptionId=@tenant AND rv.IsDeleted=0
JOIN PayrollLine l ON l.PayrollRunRevisionId=rv.Id AND l.SubscriptionId=@tenant AND l.IsDeleted=0
WHERE r.SubscriptionId=@tenant AND r.IsDeleted=0 AND r.[Type]='LeaveSalary' AND r.PeriodStart='20261101'
GROUP BY r.CurrentRevision,rv.PolicyVersion,rv.TotalNet,r.IsPaid,r.ApprovedRevisionNumber,rv.AccountingJournalVoucherId;
SELECT COUNT(*) Requests, SUM(IIF(LeaveStatus=0,1,0)) PendingCount, SUM(IIF(LeaveStatus=1,1,0)) ApprovedCount,
 SUM(IIF(LeaveStatus=2,1,0)) RejectedCount,
 SUM(IIF(FromDate IS NULL OR ToDate IS NULL OR LeaveTypeId IS NULL OR ToDate<FromDate OR NoOfLeaves<>1+DATEDIFF(day,FromDate,ToDate) OR CurrentlyBooked<>NoOfLeaves,1,0)) InvalidCount,
 SUM(IIF(LeaveStatus IN(1,2) AND DecisionAt IS NULL,1,0)) MissingDecisionTime
FROM [Leave] WHERE SubscriptionId=@tenant AND IsDeleted=0;
SELECT COUNT(*) Overlaps FROM [Leave] a JOIN [Leave] b ON a.SubscriptionId=b.SubscriptionId AND a.StaffId=b.StaffId AND a.Id<b.Id
AND a.FromDate<=b.ToDate AND a.ToDate>=b.FromDate WHERE a.SubscriptionId=@tenant AND a.IsDeleted=0 AND b.IsDeleted=0;
SELECT b.OpeningDays,COALESCE(u.daysUsed,0) UsedDays,b.OpeningDays-COALESCE(u.daysUsed,0) Available
FROM LeaveOpeningBalance b OUTER APPLY (SELECT SUM(l.NoOfLeaves) daysUsed FROM [Leave] l
WHERE l.SubscriptionId=b.SubscriptionId AND l.StaffId=b.StaffId AND l.LeaveTypeId=b.LeaveTypeId AND l.IsDeleted=0 AND l.LeaveStatus=1
AND l.FromDate>=b.EffectiveDate AND l.ToDate<='20270131') u WHERE b.SubscriptionId=@tenant AND b.IsDeleted=0 ORDER BY Available;
SELECT CONVERT(char(7),[Month],120) Period,COUNT(*) RowsCount,SUM(OvertimeAmount) SavedAmount,
 SUM(IIF(TotalOTHours>0 AND OvertimeAmount IS NULL,1,0)) PositiveMissing,
 SUM(IIF(TotalOTHours>0 AND OvertimeRate=0,1,0)) ZeroRates,
 SUM(IIF(TotalOTHours<>NormalOTHours+HolidayOTHours,1,0)) InconsistentHours
FROM Overtime WHERE SubscriptionId=@tenant AND IsDeleted=0 GROUP BY CONVERT(char(7),[Month],120) ORDER BY Period;
WITH MatchLines AS (
SELECT l.Id,l.NetPay,rv.AccountingJournalVoucherId Accrual,p.JournalVoucherId Paid,
 (SELECT SUM(d.Credit-d.Debit) FROM JournalVoucherDetail d WHERE d.JournalVoucherId=rv.AccountingJournalVoucherId AND d.PartnerId=l.StaffId AND d.AccountId=168 AND d.SubscriptionId=@tenant AND d.IsDeleted=0) AccruedAmount,
 (SELECT SUM(d.Debit-d.Credit) FROM JournalVoucherDetail d WHERE d.JournalVoucherId=p.JournalVoucherId AND d.PartnerId=l.StaffId AND d.AccountId=168 AND d.SubscriptionId=@tenant AND d.IsDeleted=0) PaidAmount
FROM PayrollRun r JOIN PayrollRunRevision rv ON rv.PayrollRunId=r.Id AND rv.RevisionNumber=r.CurrentRevision AND rv.SubscriptionId=@tenant AND rv.IsDeleted=0
JOIN PayrollLine l ON l.PayrollRunRevisionId=rv.Id AND l.SubscriptionId=@tenant AND l.IsDeleted=0
LEFT JOIN PayrollPayment pp ON pp.PayrollRunId=r.Id AND pp.PayrollLineId=l.Id AND pp.PayrollRunRevisionId=rv.Id AND pp.SubscriptionId=@tenant AND pp.IsDeleted=0
 AND NOT EXISTS(SELECT 1 FROM PayrollPaymentVoid v WHERE v.PayrollPaymentId=pp.Id AND v.SubscriptionId=@tenant AND v.IsDeleted=0)
LEFT JOIN Payment p ON p.Id=pp.PaymentId AND p.SubscriptionId=@tenant AND p.IsDeleted=0
WHERE r.SubscriptionId=@tenant AND r.Id=4 AND r.IsDeleted=0 AND r.IsPaid=1)
SELECT COUNT(DISTINCT Id) Lines,COUNT(DISTINCT Paid) CashJournals,SUM(NetPay) NetPay,SUM(AccruedAmount) Accrued,SUM(PaidAmount) Paid,
 SUM(IIF(AccruedAmount=NetPay AND PaidAmount=NetPay,0,1)) Mismatches FROM MatchLines;
