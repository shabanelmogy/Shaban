# Payment purpose and method details reconciliation

| Item | Value |
|---|---|
| Status | Closed |
| Owner verification pending | yes |
| Scope | 2026-12-04. Ordinary customer and supplier payment purpose, eligible methods and instrument fields. |

## Source reconciliation

| Concern | Producer and consumer | Result |
|---|---|---|
| Voucher purpose | PaymentPurpose enum and Add/Update/Detail/List VMs, Payment entity, Angular radio group and list filter | Customer and Supplier choices are independent of method type. Counterparty selection uses the corresponding existing lookup. The write validation checks actual partner role. |
| Grid and filter | ID, purpose, method type, date, branch name, counterparty name, method name, approval/void status. PaymentListVM provides Id, Purpose, PaymentType, Date, BranchName, CustomerName, PaymentMethodName, ApprovalStatus, IsVoided and CanEdit. | Row labels and filter values represent purpose independently. Existing method-family, method-ID and direct approval/void filters remain available. Source-owned rows can have no purpose on the list. |
| Allowed methods | PaymentMethodLookup catalog operation, PaymentMethod/payment-options, PaymentMethodEligibility, Payment editor | Active and payment-capable records use a typed projection. The editor narrows by selected branch. The server checks the branch and rejects the separate cheque workflow. |
| Method details | Bank.GetSelect, transfer and card form controls, Add/Update, Payment, Detail VM | Transfer persists an active bank reference. Cards accept transaction number, last four ASCII digits and normalized expiry month. Mode changes clear previous method details. |
| Currency and journal | Existing DocumentCurrency and Payment approval journal | Exact amount text and existing money rules still apply. The configured method account supplies the credit leg. The selected bank is documentary. Settlement remains under the Bill workflow. |
| Mapping and output | PaymentProfiler, persisted Bank relationship, UI08 routed editor | Existing maps carry matching properties. BankName is projected from the selected Bank, and the existing detail read restores the conditional controls. |
| Shared owners | UI13 form section and PrimeNG radio group; UI16 enum option helper; UI19 field errors and Month Picker | Existing shared controls suffice. PrimeNG generated metadata validated the radio, select and DatePicker API. The DatePicker also uses Sigma's local appDatePicker directive. |
| Guide | Vouchers module Payments topic for /Payment | English and Arabic steps cover purpose, method eligibility, bank/card fields, filtering, draft, approval and separate settlement. |

## Verification and outstanding decisions

- Applied Phase 0 discovery, Phase 1 contract freeze, Phase 2 grid/filter, Phase 3 editor and write path, Phase 5 API integration and Phase 6 reconciliation for this slice. Phase 4 added no new transition. Existing approval validates the same persisted selection and keeps its journal owner.
- Customer and supplier reads retain their reference cache. Payment-method options are a finite, server-filtered operational read in editor initialization. The bank catalogue is loaded when a transfer needs it. View reads the existing saved snapshot, create/edit retain aggregate and currency locks, and delete uses the existing lifecycle guards. Pending owner measurement covers latency and SQL plans. The new Bank FK has an index. There is no provisional performance index proposal.
- The Angular development build passed with `npm run build -- --configuration=development --output-path=<isolated output>`. The targeted `ng test --watch=false --ts-config=<temporary config> --include=<Payment list spec> --include=<Payment detail spec>` compiled only these Payment specs because the standard TypeScript test config includes unrelated failing specs. All 17 tests passed. `node node_modules/eslint/bin/eslint.js <changed frontend files>` passed. Scoped Git whitespace checks passed.
- `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore -m:1 -v:q -o <isolated output>` succeeded with 14 warnings and zero errors. The initial build's default output was locked by the running API. `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -m:1 -p:OutDir=<isolated output> --filter FullyQualifiedName~PaymentMethodOptionsTests` passed both tests. The tests cover the Lookup capability and actual tenant-scoped option projection.
- The configured hosted Sigma development database history matched the previous migration `20261204084546_TrackLeaseSupplementalInvoiceSources`. Applied the reviewed EF-generated SQL for `20261204150521_AddPaymentPurposeAndMethodDetails` under the EF migration lock in one transaction. Independent verification confirmed its history row, five nullable Payment columns, the Bank index and trusted foreign key. All 16 existing Payment rows were retained with no backfill.
- Petty cash contact eligibility is confirmed as customers and suppliers. Activating it needs owner confirmation of the expense, input-tax and credit-account posting rule. General/Staff lines, supplier advance use, stock valuation and the dedicated payroll/loan/deposit sources remain financial-contract decisions. Owner application acceptance should exercise save/reopen with bank and card, branch switching, edit of a pending payment and approval with the configured posting account.
- Root owns Angular, the contracts, EF migration and integration. One inherited-model worker owned the bounded API/service work that could proceed against the frozen contract in parallel. No full test suite, live browser workflow, commit, push or deployment was run.

Suggested commits are `feat(payments): capture voucher purpose and method details` for both application repositories and `docs(payments): reconcile purpose and method details` for documentation.

## Follow-up — separate primary and additional filters

The owner requested that overflow fields move to the second filter card. The
main grid keeps Payment No, Payment Type, Branch and the wide Date Range.
Customer / Supplier and Payment Method move to the shared UI4 More Filters
panel with Method Type, Approval Status, Keyboard Search, Status and Voided Only.
The new additional filters participate in the shared active-filter count and the
same Payment query when the panel closes. Removing the local date/party wrapper
restores the shared responsive grid. The in-app guide lists the new locations.

Scoped Angular compilation and all 15 Payment list tests passed. The filter
test covers date readability in both directions and an applied search with the
additional panel closed. Live visual acceptance is pending.

Suggested commits are `fix(payments): group additional list filters` and
`docs(payments): record the list filter groups`.

## Follow-up — compact date range and primary Customer / Supplier

Customer / Supplier is back in the primary grid next to Date Range. The date
track is capped at 196px to fit both dates and the clear control. A wider
container gives the party field more room. The grid wraps when the list panel
is narrower or the shared single-column breakpoint applies. Payment Method stays
in More Filters. The guide and advanced-filter count reflect these locations.

The list regression covers 700px, 1080px and 1600px panel widths, date
readability in both directions, and an applied search that combines the
primary party and additional payment method. Live visual acceptance is pending.

Suggested commits are `fix(payments): compact the primary list filters` and
`docs(payments): record responsive list filter widths`.

## Follow-up — align the Status filter with the other dropdowns

The Status field in More Filters uses the same UI4 PrimeNG Select presentation
as the adjacent Approval Status field. It now binds to the Payments filter form,
retains the default All choice and maps Active and Inactive to the existing
query. The Payments guide already identifies the filter location. PrimeNG
metadata validation and the scoped source review passed. Build and application
verification were left pending at the owner's request.

Suggested commits are `fix(payments): align the status filter dropdown`
and `docs(payments): record the status filter presentation`.
