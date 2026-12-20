DECLARE @tenant int=1007;
WITH CurrentLines AS (
    SELECT r.Id RunId, r.[Type], r.PeriodStart, r.CurrentRevision, r.ApprovedRevisionNumber, r.IsPaid,
        rv.Id RevisionId, rv.TotalNet, rv.AccountingJournalVoucherId AccrualId, l.Id LineId, l.StaffId,
        l.NetPay, JSON_QUERY(CASE WHEN ISJSON(l.SourceSnapshot)=1 THEN l.SourceSnapshot END,'$.AccountingComponents') Components
    FROM PayrollRun r
    JOIN PayrollRunRevision rv ON rv.PayrollRunId=r.Id AND rv.RevisionNumber=r.CurrentRevision
        AND rv.SubscriptionId=@tenant AND ISNULL(rv.IsDeleted,0)=0
    JOIN PayrollLine l ON l.PayrollRunRevisionId=rv.Id AND l.SubscriptionId=@tenant AND ISNULL(l.IsDeleted,0)=0
    WHERE r.SubscriptionId=@tenant AND ISNULL(r.IsDeleted,0)=0 AND r.PeriodStart>='20260101' AND r.PeriodStart<'20270101'
), Paid AS (
    SELECT pp.PayrollLineId, pp.PayrollRunRevisionId, SUM(pp.Amount) Paid, COUNT(DISTINCT p.Id) Vouchers
    FROM PayrollPayment pp
    JOIN Payment p ON p.Id=pp.PaymentId AND p.SubscriptionId=@tenant AND ISNULL(p.IsDeleted,0)=0
    JOIN JournalVoucher j ON j.Id=p.JournalVoucherId AND j.SubscriptionId=@tenant AND ISNULL(j.IsDeleted,0)=0 AND j.IsPosted=1 AND j.IsVoided=0
    WHERE pp.SubscriptionId=@tenant AND ISNULL(pp.IsDeleted,0)=0
        AND NOT EXISTS(SELECT 1 FROM PayrollPaymentVoid pv WHERE pv.PayrollPaymentId=pp.Id AND pv.SubscriptionId=@tenant AND ISNULL(pv.IsDeleted,0)=0)
    GROUP BY pp.PayrollLineId,pp.PayrollRunRevisionId
)
SELECT CONVERT(varchar(7),c.PeriodStart,120) Period,c.[Type],c.CurrentRevision Revision,c.ApprovedRevisionNumber Approval,c.IsPaid,c.TotalNet,
    COUNT(*) Lines,SUM(c.NetPay) LinesNet,SUM(CASE WHEN ISNULL(c.Components,'[]')<>'[]' THEN 1 ELSE 0 END) WithComponents,
    SUM(ISNULL(p.Paid,0)) Paid,SUM(ISNULL(p.Vouchers,0)) Vouchers,
    SUM(CASE WHEN c.IsPaid=1 AND ISNULL(p.Paid,0)<>c.NetPay THEN 1 ELSE 0 END) PaidMismatch
FROM CurrentLines c LEFT JOIN Paid p ON p.PayrollLineId=c.LineId AND p.PayrollRunRevisionId=c.RevisionId
GROUP BY c.PeriodStart,c.[Type],c.CurrentRevision,c.ApprovedRevisionNumber,c.IsPaid,c.TotalNet ORDER BY c.PeriodStart;
WITH SourceJournals AS (
    SELECT rv.AccountingJournalVoucherId Id FROM PayrollRunRevision rv JOIN PayrollRun r ON r.Id=rv.PayrollRunId AND r.CurrentRevision=rv.RevisionNumber
    WHERE r.SubscriptionId=@tenant AND rv.SubscriptionId=@tenant AND ISNULL(r.IsDeleted,0)=0 AND ISNULL(rv.IsDeleted,0)=0 AND r.Id=4
    UNION
    SELECT p.JournalVoucherId FROM PayrollPayment pp JOIN Payment p ON p.Id=pp.PaymentId AND p.SubscriptionId=@tenant AND ISNULL(p.IsDeleted,0)=0
    WHERE pp.SubscriptionId=@tenant AND pp.PayrollRunId=4 AND ISNULL(pp.IsDeleted,0)=0
), Posted AS (
    SELECT j.Id,SUM(d.Debit) Dr,SUM(d.Credit) Cr FROM SourceJournals s JOIN JournalVoucher j ON j.Id=s.Id
    JOIN JournalVoucherDetail d ON d.JournalVoucherId=j.Id AND d.SubscriptionId=@tenant AND ISNULL(d.IsDeleted,0)=0
    WHERE j.SubscriptionId=@tenant AND ISNULL(j.IsDeleted,0)=0 AND j.IsPosted=1 AND j.IsVoided=0 GROUP BY j.Id
)
SELECT COUNT(*) ActiveJournals,SUM(Dr) Debit,SUM(Cr) Credit,SUM(CASE WHEN Dr<>Cr THEN 1 ELSE 0 END) OutOfBalance FROM Posted;
SELECT COUNT(*) Requests,SUM(CASE WHEN FromDate IS NULL OR ToDate IS NULL OR LeaveTypeId IS NULL OR StaffId IS NULL THEN 1 ELSE 0 END) Incomplete,
SUM(CASE WHEN FromDate IS NULL OR ToDate IS NULL THEN 1 ELSE 0 END) Undated FROM [Leave] WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0;
SELECT CONVERT(varchar(7),[Month],120) Period, COUNT(*) AS RowsCount,SUM(CASE WHEN TotalOTHours<>NormalOTHours+HolidayOTHours THEN 1 ELSE 0 END) Mismatch,
SUM(CASE WHEN OvertimeAmount IS NULL THEN 1 ELSE 0 END) NoAmount,SUM(CASE WHEN OvertimeAmount IS NULL AND TotalOTHours>0 THEN 1 ELSE 0 END) PositiveHoursNoAmount
FROM Overtime WHERE SubscriptionId=@tenant AND ISNULL(IsDeleted,0)=0 GROUP BY CONVERT(varchar(7),[Month],120);
