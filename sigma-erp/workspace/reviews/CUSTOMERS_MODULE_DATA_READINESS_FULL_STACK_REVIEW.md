# Customers module source and demo data review

| Item | Value |
|---|---|
| Status | Closed |
| Owner verification pending | yes |
| Review date | 2026-12-02, Cairo |
| Scope | Eight visible Customers sidebar routes and their directly related writers, report producers and guide topics |
| Evidence | Current source, accepted contracts, local Speed and Odoo references, tenant-scoped SQL reads |
| Test target | Sigma hosted development ERP, SQL5106 / db_a82a9c_sigmaoperations1, subscription 1007 |
| Runtime status | Interactive browser and deployed-API acceptance pending |

## Manifest and reference comparison

The navigation source is [sidebar-menu-data.ts](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/layout/components/sidebar/sidebar-menu/sidebar-menu-data.ts:13>). The eight entries match the approved module inventory and the page imports in `src/app/pages/routing.ts`. The scoped source baselines were frontend `012239ec` and backend `016fb727`. The unrelated Rental changes already present in both repositories were preserved. Customer projects, deposits and transactions owned by other menus are included only as inputs or drill-downs where these eight screens consume them.

Authority starts with the [module contract](CUSTOMERS_MODULE_DOMAIN_API_CONTRACT_FREEZE.md), [Statement backend freeze](CUSTOMER_STATEMENT_BACKEND_CONTRACT_FREEZE.md) and applicable November authorization contracts. Dated evidence comes from the Speed analysis guide of 27 October, chapters 8, 11 and 16, and the [Customers code snapshot](<F:/My Work/Shaban Documents/Shaban/sigma-erp/references/speed-analysis/2026-10-28/sidebar/03-customers/README.md>) of 28 October. Original local explanations S247 (Individuals), S190 (Companies), S047 (Statement) and S281 (Receivable Age Analysis) were read. The snapshot route/controller/service references below represent captured frontend declarations. Its fields and actions do not prove an accounting, validation or permission rule. The local library did not provide a dedicated explanation for all three operational screens. Odoo 19.0's pinned `accounting/payments/follow_up.rst` was consulted for the distinction between a planned follow-up and an actual payment. Automated reminders and sending remain outside the Sigma review scope. No user screenshot or video was supplied.

| Screen and expected outcome | Speed comparison | Sigma shape, owner and source match |
|---|---|---|
| Individuals `/IndividualPartner` | S247 + screen 01 cover create, documents, billing, view, edit and delete. Matched for those tasks. | UI03 routed step form and BE2 aggregate. `IndividualPartnerService` list and detail use separate typed results. The list compares code, name, group, phone/email, branch and status against the returned row. Branch, text and status filters feed server paging and export. The editor validates owned children and live references. |
| Companies `/CompanyPartner` | S190 + screen 02 cover company, documents, billing and driver details. Matched for those tasks. | UI03 routed step form and BE2 aggregate. `CompanyService` supplies typed list/details, contact and driver children, and server filters for grid/export. Columns include code, company name, group, contact, website/email and status. The editor checks company identity, group and child ownership. |
| Statement of Account `/StatementOfAccount` | S047 + screen 03 and C1066 show Ledger/Outstanding, a customer and dates, and related deposits. Matched at workflow level. | UI07 / BE5. `Customer/Statement` returns `Result<CustomerStatementResponseDto>`. The grid reads date, voucher, description, debit, credit, allocation, due and running amounts. Mode-specific tabs share one response and use section-level export. Cutoff and current sections have different approved meanings. |
| Balances Summary `/BalancesSummary` | Screen 04 declares balance filters and statement drill-down. Matched at workflow level. | UI07 / BE5. `Customer/BalancesSummary` returns `Result<CustomerBalancesSummaryResponseDto>` with paged rows and full matching totals. Grid keys cover customer, type, branch and signed amount columns. The customer branch filter selects the profile scope. Ledger aggregation remains governed by its report contract. |
| Receivable Age Analysis `/ReceivableAgeAnalysis` | S281 + screen 05 describe customer/group/type/sales filters and print/export. Partial because Sigma uses one as-of date and its own period boundaries and allocation rules. | UI07 / BE5. `Customer/ReceivableAgeAnalysis` returns `Result<ReceivableAgeAnalysisResponseDto>`. Grid displays seven age bands, allocation and remaining, balance and bad debt. The current page asks for a complete result deliberately through `IncludeAllRows` and prints/exports that result. |
| Alerts `/Alerts` | R0171/C0702 call `GetCustomersByExpiredDocuments` and export. Partial: Sigma's accepted screen also classifies eligible expiring and valid documents. Speed's masked card references are outside this screen's contract. | Operational read-only list, shared DataTable, `Customer/Alerts` returns `Results<CustomerAlertDto>`. Customer, agreement, company, type and document issue/expiry fields are supplied by the API. Date status and search are computed locally. Export uses the filtered result. See F1. |
| Debt Collection `/DebtCollection` | R0172/C0768 and C0765–C0767 declare as-of, status, due/promised filters, note and blacklist actions. Partial where further Speed filters or calculations differ. | UI07 / BE5, with separate UI09 follow-up and blacklist dialogs. `Customer/DebtCollection` returns `Results<DebtCollectionResultDto>` today. Columns include customer/contact, credit period/limit, seven bands, subtotal, unallocated, balance, next follow-up and collector. Counters use the fully collected result. See F1, F2, F3 and D2. |
| Follow-up Report `/followUpReport` | R0173/C0700 declare dates, user/customer selectors and Excel. Matched for those tasks. Sigma adds a summary and server counters. | UI07 / BE5. `Customer/FollowUpReport` returns `Result<FollowUpReportResponseDto>` with detail, per-user summary and global totals. Detail fields include customer code/name, user, note, promise and next date. Summary and detail reconcile on the selected filter, and global distinct customers are counted independently. |

## Confirmed findings and priorities

The findings below describe the original review baseline. See the customer
list corrective reconciliation for the current status of F1 and the profile
data in F4.

| ID | Priority | Finding and effect | Evidence and proposed verification |
|---|---|---|---|
| F1 | High | Alerts considers an agreement open when `IsClosed=false`, although Rental and Lease can be voided with that flag still false. SQL found a document whose only qualifying link is to a voided agreement. The same closed-only predicate is used by agreement-status filters in Individuals, Companies, Debt Collection and Receivable Age Analysis. The tenant snapshot found zero customer profiles qualified exclusively by that status condition, so the observed data effect is the alert. | [Alert query](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Customers/CustomerService.cs:188>), [customer list status filter](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Customers/AgreementStatusFilter.cs:9>), [Debt Collection status](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Customers/CustomerService.cs:413>), [Age Analysis status](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Customers/CustomerService.cs:1728>), [Rental status contract in source](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/AgreementServices/RentalAgreementService.cs:2748>). Document 247, partner 423, agreement 13. Apply the active status rule in the owning queries, retaining existing branch guards. Test void-only, nonvoid open, and a partner linked to both. Keep the document and the voided agreement history. |
| F2 | High | A follow-up can be saved with an earlier next calendar date. The current form and API check input shape without enforcing that date relationship. Stored follow-up 4 was recorded on 9 March 2026 with 8 March as its next date. Historical occurrence and current validation gap are independently established. | [Form submit and date payload](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Customers/debtCollection/components/followup-report/followup-report.component.ts:350>), [calendar input](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Customers/debtCollection/components/followup-report/followup-report.component.html:95>), [API input](<F:/My Work/Sigma/SigmaBackend/SiGma.ViewModels/ViewModels/FollowUp/FollowUpAddVM.cs:3>), [generic insert](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Bases/Service.cs:38>), [FollowUp owning service](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/FollowUpService.cs:5>). Freeze whether entered date is a new next appointment or a carry-forward overdue date. For the former, test same day, future, earlier and null in the owning writer and dialog. Correct the experimental row only from a known intended date or a supported clear-date decision. |
| F3 | Medium | The bilingual guide contradicts itself about the Debt Collection row limit. Search now requests the first page and follows all additional pages, with each page capped at 100. The server assembles the filtered result before slicing it, so large searches repeat that work for successive page requests. | [Current service](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/Customers/debtCollection/services/debtCollection.service.ts:11>), [server paging](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Customers/CustomerService.cs:710>), [existing test source for 205 rows](<F:/My Work/Sigma/SigmaBackend/tests/SiGma.BranchAccess.Tests/Authorization171180EndpointTests.cs:160>) and [contradictory guide entries](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/UserGuide/content/customer-report-topics.ts:110>). Update the old 100-row statement and historical contract pointer. Measure request count and SQL time with multiple pages before choosing any performance change. Exercise whole-result export and a failed later page. |
| F4 | Medium | Existing customer records include blank codes, incomplete individual name components and references that do not resolve to a live customer group, live branch or billing profile. This weakens branch-limited and billing demonstrations. Duplicate normalized display names were absent in the inspected scope. | See the inventory and candidate rules below. Preserve existing code identity, posted history and confirmed existing references. Do not infer names, groups, branches or billing policy from similarity alone. |

## Contract decisions to confirm before changes

- **D1. Explanations for the three financial reports.** The Statement freeze expressly retains Today-based ageing, period-cutoff ledger/allocations, undated current balance and whole-customer deposits/pending PDCs. The current source follows that decision. The guide can explain these scopes more explicitly. Changing the ageing basis or historical deposit/PDC semantics would require a new business decision. Balances Summary accumulates through `toDate`; its start date validates the range. Receivable Age Analysis uses the as-of date and eligible allocation balances. A common date and customer are necessary for reconciliation; the buckets and supporting sections need not coincide. [Frozen Statement behavior](CUSTOMER_STATEMENT_BACKEND_CONTRACT_FREEZE.md)
- **D2. Debt Collection unallocated label.** The current calculation sums the negative credit side of all eligible journal lines. Receivable Age Analysis applies eligible matched allocations and exposes remaining net instead. The field named “Unallocated” cannot be reconciled by label alone. Confirm whether Debt Collection should expose gross credits with a different label or allocation-aware remaining credit, then freeze one formula and test a partial match and an unapplied credit. [Debt formula](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Customers/CustomerService.cs:644>) · [Age Analysis remaining amounts](<F:/My Work/Sigma/SigmaBackend/SiGma.Business/Services/Customers/CustomerService.cs:1863>)
- **D3. Customer card schema.** The earlier module review lists card data handling as open. The current model and public update DTO use the last four digits, while the EF configuration still names the legacy physical columns. This review did not query card values. Source-only mapping is insufficient to conclude anything about values at rest. Any storage or migration decision remains separate. [Card model](<F:/My Work/Sigma/SigmaBackend/SiGma.Helpers/Models/CreditCardInfo.cs:12>) · [EF mapping](<F:/My Work/Sigma/SigmaBackend/SiGma.DataAccess/Configuration/CreditCardInfoConfig.cs:7>)

## Verified demo data inventory

Read-only T-SQL confirmed database and server identity before querying the tenant. Scope was limited by `SubscriptionId=1007` and live-row predicates, with subtype reads anchored through `Partner`. Counts identify readiness candidates rather than automatically invalid rows. No email addresses, personal names, card values, documents or note text were retrieved for this review.

| Check | Individuals | Companies |
|---|---:|---:|
| Live profiles | 62 | 61 |
| Active and not marked inactive | 57 | 60 |
| Blank displayed name | 0 | 0 |
| Missing subtype or required subtype name components | 8 | 0 |
| Blank customer code | 8 | 27 |
| Linked branch absent from the live tenant lookup | 5 | 2 |
| No assigned branch | 31 | 2 |
| Missing live customer group | 23 | 14 |
| Missing live billing profile | 5 | 4 |
| Present billing profile outside the current regular Rental mode/rule set | 16 | 17 |
| Live saved primary-address reference | 54 | 59 |
| Email matches the screened reserved example domains | 25 | 10 |

The blank-code individuals were created from 20 October 2025 to 21 February 2026 and companies from 30 October 2025 to 12 June 2026. Visible name matches were grouped after trimming and case-folding. No duplicate group was returned. This checks only identical normalized display names. It leaves legal identity, mobile and email duplication for record-level review. A missing branch may be intentional historically, with an impact on users restricted to a branch. Rental billing compatibility is relevant only for customers intended to be used in that workflow.

The date anchor was 2 December 2026. All three customer receivable groups had a live account link. A raw base-amount ledger control found ten live, posted, nonvoid receivable lines for four individuals. One had a debit balance, one a zero balance and two a credit balance. One spans two known ledger branches. There were no company receivable lines that matched this control. Its unscoped effective ledger branches and cutoff do not simulate the API's branch permissions, status filters, allocation logic or tenant clock.

| Customer ID | Direct AR control through 2 December | Use in a later screen check |
|---|---:|---|
| 2 | -14,003.00 | Unassigned-profile example. Confirm the expected administrative versus branch-limited view. |
| 355 | 0.00 | Zero balance and matching debit/credit fixture. Check actual allocation links before asserting the ageing bands are zero. |
| 360 | -3,668.25 | Two known ledger branches; compare authorized scope and company-wide effects separately. |
| 499 | 37.80 | Simple posted debit candidate. Verify mapping of its unassigned effective ledger branch before using it in a branch-limited scenario. |

There are 15 alert-candidate documents for ten parties before an actor's branch filter, including 11 expired and two between today and 30 days ahead. One qualifies solely via a voided agreement. There are 15 live follow-ups for four customers, seven with promises and zero upcoming as of the anchor date; one has an inverted next date. There are 15 blacklist history rows for seven customers. Company demo candidates 610, 611 and 612 were created on 1 December at branch 20 with numbered profiles and live groups. All three lack a live billing profile. Reconcile their intended use before writing billing data.

## Screen data scenario and action plan

| Screen | Demo scenario and verification | Repair, seed or retention criterion |
|---|---|---|
| Individuals | Search by an assigned branch, name and code. View a complete fictional active profile with a group, address, contact and dated document, plus an inactive fixture. Verify that the chosen user sees only intended branch records. | Review the eight incomplete name/code cases and the branch/group links first. Restore only supported values. Use clearly fictional identity/contact references and reserve an inactive test row for filter checks. |
| Companies | View a named demo company, edit its designated contact and review its preserved driver/document links. Test name/VAT uniqueness with separate synthetic input. | Prefer one of 610–612 after assigning a confirmed billing profile for its intended transaction. Keep company name, designated contact and driver identities distinct. Resolve the old blank codes without changing commercial identity or dependent records. |
| Statement of Account | Compare Ledger and Outstanding for customer 355 and 499 in a fixed date range. Add a controlled company invoice/receipt scenario for customer-facing demonstration. Observe opening, in-range, outstanding and current amounts independently. | Use the owning posting/allocation workflow for additional examples. Reconcile invoice and receipt dates, matching allocations, posted lines, deposits and PDCs before classifying any movement for repair. |
| Balances Summary | Compare the four control customers for a common cutoff, test both zero and nonzero views, and drill down to Statement. Check the filtered total against complete Excel output. | Confirm the active customer group/account and branch scope first. Provide a company with a matching posted ledger example to exercise both types. |
| Receivable Age Analysis | Use a fixed as-of date and two due-age bands with a partly allocated and an unallocated transaction. Check totals before and after custom bands and confirm the same filters reach print/Excel. | Seed through the approved writer with known source/target amounts. Confirm effective branches and eligibility of reversals and allocations before comparing to a net-ledger control. |
| Alerts | Show a genuine expired, expiring-soon and valid document linked to an eligible active agreement. Verify closed, voided and invisible-branch cases and compare exported rows to shown filters. | Fix the source eligibility for F1. Keep the linked document and voided agreement. Seed fictional document metadata with explicit dates only where necessary. |
| Debt Collection | Use an overdue debit and a customer with a due-today or promised follow-up. Compare add-note/history, blacklist state and filtered print/Excel under their distinct grants. | Reuse approved posted receivables and a planned follow-up. Check F2 before adding a new inverted schedule. Remove a movement only if its test ownership, dependencies and accounting treatment are proven and the removal is authorized. |
| Follow-up Report | Search a March–October 2026 period for the historical examples, then demonstrate a new upcoming appointment and one customer with notes by two users. Verify global distinct customers, promises and current-date upcoming counts. | Keep history unless a note is unrepairable under the agreed date rule. Add a fictional upcoming appointment through the owning writer after that rule is resolved. |

## Scope reconciliation and verification

- **Routes and access.** The actual eight sidebar routes were checked against the Angular imports and current backends. Profile View and edit/delete grants remain separate, with branch authorization on writes. Report choices are conditional on their own grants. Alerts additionally requires Customer Lookup only when choosing a customer, and its agreement source retains the whole-document branch filter. Debt history, new note and blacklist are independent actions. Follow-up Report has a separate report grant and an administrative user selector. Source checks leave permission-revocation and reachable-branch exercises for runtime.
- **Loading and cache.** Profile routes use shared reference cache/watch bindings for opted-in lookups and separate direct Staff and Tariff reads. View loads persisted labels. Alerts, Debt Collection and report results are operational reads. Their shared progress, cancellation, inline errors and retries were traced to the owning components. The existing shared DataTable, report printing and typed DTOs remain the comparison owners. Visual spacing, keyboard, RTL and theme acceptance are pending.
- **Performance.** No per-row database read was observed in the inspected list/report assembly. Profile details use projected/owned reads with split collection queries, and the source owner handles tenant and branch conditions. The Alerts data fetch is one row projection plus a batched agreement-name read. Debt Collection repeats server aggregation across export-sized pages. Whole-result reports need a measured test before paging or index changes are proposed. No before/after timings were measured.
- **Evidence and worktrees.** Phase 0 discovery, domain/read-grid and write/action review, route/source integration and reconciliation were applied as read-only checks. The root coordinated two bounded read-only agents, one for profiles and one for financial reports, and reconciled both against the accepted contracts. SQL identity, grouped inventory and targeted case checks executed successfully. Recipe drift check passed for all eight packets. Source-only review made no production, schema, application or database changes. No build, tests, lint, browser, commit, push or deployment ran. The bilingual Customers guide stays at `/UserGuide/customers`; updated wording and UI acceptance remain tracked.

Suggested documentation commit message `docs(customers): record module data and source audit`.

## Customer list corrective reconciliation — 2026-12-02

The owner confirmed that the hosted Sigma ERP database is experimental and
authorized suitable values for the reviewed customer fixtures. The
[frozen amendment](CUSTOMERS_MODULE_DEMO_READINESS_CONTRACT_FREEZE.md)
records the target and the selection rules.

### Source and documentation

| Finding | Current evidence and disposition |
|---|---|
| Individual list actions during Delete | The list now uses its existing delete state to disable create, search/reset, export and row actions during the write. The paging event handler also guards that state. This follows the Companies action model and the shared FilterPanel and DataTable under UI4 and UI7, with the existing progress owner under UI22 and export owner under UI8. Existing permissions and delete, refresh, error and paging contracts apply. |
| F1 agreement eligibility | The current shared `AgreementStatusFilter.ExcludeVoided` excludes voided Rental and Lease agreements from both Open and Closed. Individuals and Companies use it through `Apply`. Alerts, Debt Collection and Receivable Age Analysis also call it in current source. F1 records the earlier source and data snapshot. Deployed behavior remains pending interactive verification. |
| In-app guide | The existing bilingual Individuals topic under `/UserGuide/customers` describes the temporary pause after confirming deletion. |

### Experimental data

The before/after SQL used `SQL5106 / db_a82a9c_sigmaoperations1`, subscription
`1007`, scoped to live individual and company profiles. The
[repair script](CUSTOMERS_LIST_EXPERIMENTAL_DATA_REPAIR.sql) was rehearsed
with rollback and then committed with the same mutation counts. A fresh
read confirmed the following results. A second rehearsal proposed zero
changes and reproduced the same protected-profile counts.

| Check | Individuals before → after | Companies before → after |
|---|---:|---:|
| Base customer profiles | 62 → 62 | 61 → 61 |
| Missing current individual subtype | 8 → 0 | Not applicable |
| Blank customer code | 8 → 0 | 0 → 0 |
| No assigned branch | 31 → 21 | 2 → 0 |
| Branch absent from the live lookup | 5 → 0 | 2 → 0 |
| Missing live customer group | 12 → 6 | 0 → 0 |
| Missing live billing profile | 5 → 0 | 4 → 2 |

The eight restored profiles kept their original partner IDs and display
names. Their first and last names were derived from the stored display names,
and their birth dates came from the matching legacy identity rows. Residence
uses the current editor default. The legacy contact links did not resolve to
live records, so phone values remain unset. The eight codes `IND-118` through
`IND-125` are distinct, with the existing individual counter advanced to
`125`. The company blank-code finding had already cleared at the preflight.

Branch repairs used live demo branch 20. Group repairs used default group 9
with active receivables account 193. The seven new billing profiles use
DateToDate, Post, zero credit settings and disabled invoice email. They are
linked to five individuals and two companies. Profiles with operational or
accounting references retained their branch, group and billing assignments.
The correction wrote profile data and the existing numbering counter.

### Verification and handoff

The Angular development build passed. The repository-wide spec configuration
blocked the selected spec on type errors in unrelated fixtures. With a temporary
TypeScript test configuration limited to the Individual list spec, Karma
ChromeHeadless passed both cases. ESLint passed for the four changed frontend
files. The backend API and schema had no changes in this correction.

Runtime acceptance remains pending for the deployed list, branch permissions
and workbook output. Exercise Delete success and failure while observing the
action state, then verify the list refresh and the last row on a later page.
The correction adds no query to the list or delete path. Database timing,
visual layout, and browser interaction were outside this verification.

Suggested commits are `fix(customers): block conflicting individual list actions during delete`
for Angular and `docs(customers): reconcile experimental profile corrections`
for the documentation repository.

## Customer service override review (2026-12-02)

The [domain and API amendment](CUSTOMERS_MODULE_DOMAIN_API_CONTRACT_FREEZE.md)
records the owner-approved behavior. This review covers the existing customer lists
and their services under UI2, BE5, BE8, BE9 and Master5 topic 05/03.

| Member and caller | Shared implementation | Decision and verified source behavior |
|---|---|---|
| Company and Individual advisory check, Add and Update | Service.CheckUniqueAsync and InvalidInputAsync | Remove the four method overrides. Each service declares the subscription scope and unique columns. Advisory and final checks share the predicate and existence query. Save still runs reference validation and holds the entity write lock. A valid submission with both unique fields populated now issues two uniqueness probes instead of four. |
| Company and Individual GetById | Service.DetailAsync | Simplify. Fetch the row once through the visible-branch query and map it. Hidden and missing rows use the existing profile-specific 404. The editor continues to use its separate navigation endpoint. |
| Profile list grid filters | GridFilter.Apply | Keep the derived contact-number expression. Remove the inactive alias because the scalar property resolves to the same expression. |
| Combined Customer list | Service.NormalizePaging and ListResult | Keep the Partner query with both customer types and the branch filter. Reuse shared paging and response metadata. Omitting both inputs returns all visible rows. Supplying either input activates paging, with a default of 10 and a maximum of 100 rows per page. |
| Company list Delete | Angular BaseService.delete | Remove the service forwarder. The page passes the string ID and the same HTTP context to the inherited operation, which invalidates reference data on success. |

The change has no schema, fixture, label or user workflow impact. The existing
bilingual customer list guide continues to describe the same screen actions.

The combined-list regression uses both customer subtypes. It exposed an
untranslatable sort on the polymorphic DTO and an implicit conversion of the
optional nationality navigation to text. The query now orders by the Partner
ID before projection. The Individual mapping returns the country name when
selected and null when omitted, matching the existing nullable list field.

Verification passed on the final customer projection and mixed Individual/Company
fixtures. The scoped .NET build and filter `CustomerPartnerReadScope171180Tests`
passed all 20 cases with a separate build output while the local API was running.
They use EF InMemory. The Angular development build passed, the existing Companies
list smoke spec passed its single case in ChromeHeadless with a scoped test
configuration, and ESLint passed both changed TypeScript files. All eight recipe
drift checks and the documentation reference check passed. Deployed UI acceptance
and SQL Server query timings remain unmeasured.

Suggested commits: `refactor(customers): share duplicate checks and normalize paging`
(backend), `refactor(customers): use inherited company deletion` (Angular), and
`docs(review): require source comparison for overrides and forwarding methods`
(documentation).

## Customer contact data repair (2026-12-02)

The owner requested realistic contact fixtures for company and individual
customers. The repair targeted SQL5106, database
`db_a82a9c_sigmaoperations1`, development subscription 1007. It read 62
individuals, 61 companies and 49 existing company contact rows. Both company
contact and company profile had to belong to the same subscription. The
website field belongs to the company profile. The list contact field uses the
first populated primary or alternate phone.

| Profile type | Mobile | Contact | Alternate phone | Email | Website |
|---|---:|---:|---:|---:|---:|
| Individual | 37 | 51 | 8 | 32 | 0 |
| Company | 0 | 25 | 13 | 15 | 60 |
| Company contact | 26 | 36 | 0 | 15 | 0 |

The [repair script](CUSTOMERS_CONTACT_DATA_REPAIR.sql) uses fictional phone
numbers in the reserved 555-01xx range and `example.com` for generated
addresses. It added an HTTPS scheme to 14 existing websites and used fictional
URLs for 46 website updates. Blank optional alternate numbers were retained
where the primary contact was available.

The rollback rehearsal and first commit each reported 317 changes. The first
post-commit rehearsal showed that the original SQL character-class pattern
also marked its generated hyphenated addresses as invalid. That pattern could
have replaced existing, otherwise valid hyphenated emails or website hosts.
The original text was not retained in the repair. The corrected predicate
accepts legal hyphens and identified one further website correction, which was
committed. The final rehearsal reported zero changes. An independent read found
zero missing list contacts, individual mobiles, emails or company websites,
and all 49 company contacts had a mobile, contact number and email. The repair
updated values in existing rows and required no schema changes.
