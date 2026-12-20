# Z5-20261220-11 — automated financial reconciliation

Date: 2026-12-20
Environment: HostedDevelopment trial site 74 over the active HTTP endpoint
Tenant: 1007
Source: read-only authenticated API checks using the demo administrator session

## Payroll run under review

- Run: `4`
- Period: `2026-11`
- Employees: `12`
- Status: approved, paid, and accounting-linked
- Currency: AED

| Measure | Amount |
|---|---:|
| Basic | 24,000.00 |
| Allowances | 9,600.00 |
| Gross | 33,600.00 |
| Deductions | 0.00 |
| Net pay | 33,600.00 |
| Total paid | 33,600.00 |
| Outstanding | 0.00 |

## Accounting reconciliation

- Accrual voucher: `JV639238827340374403`
- Accrual debit: `33,600.00`
- Accrual credit: `33,600.00`
- Payment journals: `12`
- Payment journal debit total: `33,600.00`
- Payment journal credit total: `33,600.00`
- Every payment journal was posted and not voided.
- No payment line had an outstanding balance.

## Control result

The automated reconciliation passed. The hosted data is internally consistent for this demo payroll cycle. This result verifies system arithmetic and posting state. It does not replace a human financial sign-off or a physical printer/device check.

## External approval record

- Financial reviewer: pending
- Review date: pending
- External device/printer result: pending
- Final phase approval: pending
