| Status | Frozen |
|---|---|
| Owner verification pending | yes |

# Amortization report read contract

## Criteria and scope

`GET /AmortizationReports/Options` uses `AmortizationReports.Read` and returns distinct account IDs and labels from live, permitted source schedules and accounts. `GET /AmortizationReports/Read` and `/Export` apply inclusive `fromDate` and `toDate` calendar dates plus optional positive `accountId` from the same option population. The date picker defaults to the current month. Export requires Read and Export and makes a fresh complete read with the applied criteria. It reflects any posting changes made after Search. The report uses existing whole-document branch authorization and tenant isolation. An otherwise reportable schedule with an inaccessible prior reserved run or approved journal blocks the result to protect balance completeness.

Reviewer decision under the standing rule. The report covers Bill and Opening Balance prepaid schedules, as the Speed account selector names prepaid accounts. The separate, arbitrary-account custom workflow remains in the voucher workspace. Include a schedule existing by the period end if its coverage overlaps the requested dates, it still has an opening balance, or it has a posting inside the range. Include an expired schedule with an unamortized balance. Exclude future coverage and omit a fully amortized schedule with neither overlap nor period movement. Source dates after the end exclude the schedule when visible. Missing source voucher dates display blank. Do not generate schedules, previews, accruals, or journals.

## Response and calculations

`Result<AmortizationReportDto>` returns the validated criteria, base currency, money precision, summary and details. Return a complete result or an explicit limit error over 2,000 detail rows. Account codes and names come from the live chart. Sort by account code, name and ID; detail ties use voucher date, voucher number and schedule ID.

| Field | Authoritative source |
|---|---|
| Voucher number, date and vehicle | Schedule source number and vehicle snapshots; visible Bill date or Opening Balance journal date |
| From date / To date | Saved schedule coverage dates |
| Principal amount | Saved schedule amount |
| Already amortized | Sum of reserved run line expenses from approved non-void runs with posted non-void journals dated before the start |
| Amount | The same posted expense with the journal accounting date inside the inclusive range |
| Pending amount | Principal less the prior and in-period posted expenses |
| Summary | One row per saved credit account identity using exact sums of the detail rows |

The report shows current posted state viewed by effective journal date. A subsequently unposted or voided run therefore does not represent historical posted activity in this report. No assumption of a prior posting is made from the planned cumulative amounts. Schedules and eligible postings must use the current base currency or the report fails with a currency error. Amounts are serialized using the shared decimal-string converter. The frontend displays those same amounts in both grids and exports both arrays with the applied date and account criteria. Separate Read and Export grants use the existing permission catalogue and grant prerequisite owner. No Print action is in the screenshot scope.

## Conformance owners

| Concern | Block | Reference and owner | Application |
|---|---|---|---|
| Report shell and filters | UI20 | Statement of Account, Trial Balance, `appReportPage`, `appReportActions` | Shared report layout and explicit Search |
| Two complete report sections | UI6 / UI20 | `app-data-table`, report table frame | One document flow with Summary then Detail |
| Authorization, loading, and stale responses | UI22/26/28, BE9 | `createReportReadState`, `PermissionCatalogAction`, branch scope registry | Protected options, read and export with denied-context clearing |
| Money and data | UI19, BE17 | `CurrencyAmountJsonConverter`, `FinancialNumberPolicy`, `QueryReport` | Scoped account projection and backend-owned totals |

## 2026-11-21 owner amendments

The owner requested tabs and a documented rule. This supersedes the single-flow
presentation above. Use Summary first, then Details, through the shared
workspace tabs in UI20 topic `20/04`. Both sections use the same complete
response. Tab selection resets the scroll frame and keeps the current result.
The Excel action explicitly names its established all-sections scope.

The owner also reported an empty account selector. The selector and account
filter preflight now accept source accounts in the tenant's configured
`PrepaidExpense` links when both linked accounts pass the posting-account
policy, as well as live accounts on visible standard schedules.
The link's `Value` is the prepaid account, and its `AccountId` is the expense
destination. A configured source without any visible schedule gives an empty
report. Schedule membership and branch scope still come from the existing
report query.
