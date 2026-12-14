| Item | Value |
|---|---|
| Status | Implemented — source-only; schema and owner acceptance pending |
| Owner verification pending | yes |
| Date | 2026-10-26 |

# Receipts final reconciliation

Current contract: RECEIPTS_DOMAIN_API_CONTRACT_FREEZE.md. Detailed evidence,
files, phased decisions, cache/loading/query/index matrices and owner checklist:
RECEIPTS_FULL_STACK_REVIEW.md. The screenshot styling is not the layout owner.

| Gate | Final source evidence | Remaining acceptance |
|---|---|---|
| Party | Partner storage; Individual/Company customer types, Staff only for staff receipts, chosen credit account for General. UI and writes use authoritative eligible parties. | Owner checks each type and historical incompatible party. |
| List | Exact flat columns/typed ListVM, count before sort/page, custom named/grid filters, server flags, complete applied export/report; no per-row detail reads. | Real counts, SQL translation, concurrent export data changes and numeric workbook values. |
| Editor | Shared full-width routed shell and preserved embedded API; typed fields, BankId/card/source contracts, full selected allocation snapshot, tracked documents, saved-snapshot print. | Desktop/mobile/sidebar/RTL/theme and print matrix. |
| Accounting | Existing Save=draft, approval=post; debit target ↔ receipt partner-credit allocation; server money/context/capacity validation, paired allocation and same transaction/lock order. | Owner inspects expected gross two-line JV and actual allocation rows after migration/build. |
| Decisions | Shared status tab/dialog, persisted reasoned history, terminal reject, guarded unapprove/void, retained legacy route restrictions, no invented reversal or legacy history. | Period closure, active allocations, source ambiguity and competing writes. |
| Compatibility | Source-generated cheque/deposit/card cases remain read-only as applicable; no legacy credit-note target migration. Existing old allocation endpoint remains a compatibility read, unused by new UI/write paths. | Existing sales/rental/lease/quotation embedded flows and representative history. |
| Mapping/types | Explicit computed flag ignores, source namespaces/global imports and project references checked; Result.id and actual flat labels aligned. Root read proposed party/branch without incompatible saved receipt ID. | Backend/frontend compiler, DI and AutoMapper runtime verification. |
| Loading/cache | Actual route and shared progress host traced; global page/financial reads/writes, local lookups/body dialogs, silent retained reference refresh. Per-source classification/watch/failure/context evidence in review. | Browser visibility, cancellation overlap, cache network/tenant behavior. |
| Performance | Scalar projection, batched≤100 action flags, bounded500 receivables/10000 usage, split aggregate reads, no per-child numbering reads for internal children. Existing index coverage and exact proposals/costs recorded. | Comparable five cold/five warm samples, SQL/logical reads/plans and deployed index audit. No speedup claimed. |
| Guide | New bilingual receipts-topic.ts registered with existing record-list topics and vouchers-cash guide. | Owner opens guide from Receipts and Payments menu and verifies navigation. |
| Syntax/source diff | Roslyn32 C# files zero syntax errors;52 referenced localization keys present in both XMLs; TypeScript/Angular12 files zero parsing/local-import issues;83 new bilingual keys matched; scoped whitespace checks pass. Root reviewed scoped changed/new files; unrelated changes preserved. | These are source checks only; compiler/build/tests/runtime remain pending. |
| Recipes | Final read-only Check reports all eight packets OK. No feature-only canonical rule was invented; no generated packet edited. | None for source drift check. |

DDAS import is explicitly unsupported: screenshot supplies an action name only,
without a file/API/validation/duplicate contract. No fake importer or guessed
financial import was added. This gap is separate from completed source paths.

Schema handoff: owner runs `Add-Migration CompleteReceiptReceivablesAndApproval`,
reviews and applies the generated migration through normal deployment. New
schema includes Receipt.CreditAccountId and void audit fields,
ReceiptAllocationDetail.TargetJournalVoucherDetailId/VoucherType and restricted
FK, plus ReceiptApprovalLog and its tenant/receipt/time index. Keep legacy FK and
historical data. The API now reads that new schema, so migration must precede
runtime verification. No migration/snapshot/database command was run here.

Suggested backend commit: `feat(receipts): complete receivable allocation and approval lifecycle`.
Suggested frontend commit: `feat(receipts): complete receipt workspace actions and user guide`.
Suggestions only; nothing was committed, pushed or deployed. No build, test,
lint, browser or application execution was performed under the source-only rule.

### DDAS notice removal — 2026-12-08

The owner requested removal of the DDAS import notice from Receipts. The list drops the paragraph under the feature title. Its English and Arabic translations and the duplicate notice in the in-app guide are removed. The approved import workflow boundary remains in the domain contract. This change concerns the Receipt list header and guide only.

The scoped Angular test bundle compiled and all 20 Receipt list tests passed. ESLint passed for the three changed frontend files. The source scan found zero remaining references to the notice key or message in the application. Live visual verification is pending.

Suggested frontend commit: `fix(receipts): remove DDAS import notice`. Suggested documentation commit: `docs(receipts): record DDAS notice removal`.

### Branch-dependent customer lookup — 2026-12-08

The Receipt editor sends the selected branch to Receipt.Parties for manual customer choices. The server checks the branch scope and uses the customer branch in the option predicate. Changing branch replaces the options and clears the prior manual customer, contact, draft agreement and allocation inputs. Source-owned receipts use the existing saved or source selection. The register lookup and posting rules retain their own contracts. The in-app guide describes the editor behavior in both languages.

UI16 now owns the cross-screen rule for branch-dependent lookups. The generator refreshed PHASE-02 and PHASE-03, and all eight recipe drift checks and the book reference check passed. The scoped Angular test build and all 50 Receipt tests passed. Changed-file ESLint and scoped diff checks passed. Live application verification is pending.

The isolated `SiGma.BranchAccess.Tests` build and `SalesInvoiceDownstreamConsumerTests` filter passed all 15 cases, including eligible customer type and branch authorization. A read-only check in hosted development subscription 1007 confirmed that DEMO-CUST-01 and DEMO-CUST-02 both belong to Default Branch. The task made no database writes.

Suggested frontend commit: `fix(receipts): reload customer choices by voucher branch`. Suggested backend commit: `fix(receipts): scope customer choices to selected branch`. Suggested documentation commit: `docs(lookups): define branch-dependent eligibility`.

### Receipt allocation test with existing customers — 2026-12-08

The owner requested test movements for existing customers. The data-only batch used the verified hosted development catalog db_a82a9c_sigmaoperations1 on SQL5106, subscription 1007, Default Branch (20), the December 2026 open period and base AED. Existing company customer IDs 298 and 309 use their configured receivables account 192, with account 81 as the offset. One guarded transaction, rehearsed with rollback, reserved two JV numbers and wrote two approved posted journals (IDs 130 and 131), four balanced lines, two base-currency snapshots and two approval records. An independent read verified both open debits, 350 and 600 AED, and no saved allocations against them. No customer records or application source files changed.

## Receipt allocation load readiness — 2026-12-08

Two recorded manual customer debits remain open on the verified development tenant. Receipt reads their current balance after a customer, branch and accepted base-currency selection are available. UI19 and UI22 require the editor to react to the accepted selection independently of the currency control's optional loading transitions. Opening Allocation recovers an unread eligible context. The existing Receipt.Receivables operation and source eligibility remain authoritative.

| Concern | Owner | Verification |
|---|---|---|
| Currency readiness | Receipt editor and shared DocumentCurrency | An accepted quote triggers the receivables read even when the currency component did not emit a busy-state transition. |
| Context and feedback | Receipt editor and UI22 | Reload reads the current form values. Opening Allocation loads an eligible context that has no result. The empty state distinguishes incomplete selection, permission, currency readiness and an empty result. |

The two regressions failed on the previous editor and passed after wiring allocation reads to the accepted currency and the current form context. The scoped Angular test bundle compiled, all 52 Receipt tests passed, and changed-file ESLint passed. The bilingual guide explains when the rows load. An independent hosted development read confirmed IDs 130 and 131 still carry 350 and 600 AED available, with zero saved allocation rows. Live browser verification is pending.

Suggested frontend commit: `fix(receipts): load allocations when currency becomes ready`. Suggested docs commit: `docs(receipts): record allocation load readiness`.

### Live allocation follow-up — 2026-12-08

With the owner's browser authorization, opened Allocation in the existing unsaved Receipt draft. The selected customer was Al-Majd Trading Co., the document branch was Default Branch and the amount currency was AED. The accessibility tree contained JV639238827340374422 with 350.00 remaining and 0 entered for allocation. A separate read-only call to the Receipt service against development subscription 1007 returned that same row and JV639238827340374423 with 600.00 for Elite Car Services. The second customer was checked at the service boundary. The browser remained on the allocation tab with the existing draft unsaved.

### Allocation panel height — 2026-12-08

An authorized live browser check found the 350 AED journal row in the accessibility tree while the screenshot showed only the Allocation section heading. The section host lacked a remaining-space flex allocation, and a nested zero-basis editor scroll wrapper collapsed inside its clipped content. Apply the already documented UI1/UI13/UI14 composition. The Allocation section fills the editor body, the shared table frame owns both scroll axes, and the reload toolbar, totals and footer sit outside that frame. The reference is the bounded document allocation in the Credit Note editor.

After the change, a browser screenshot of the same unsaved draft showed the journal row, 350.00 remaining, the allocation amount field, the totals and the Save button. The draft stayed open and unsaved.

The Receipt allocation rows use the UI14 control line for reference, type, date, description and money cells. Read-only money uses the shared numeric style and the remaining balance uses the same indicator as Supplier Payment Allocation. The decimal input and its reserved inline error stay in one cell. Allocation and Documents use the UI13 title visibility input so the active tab supplies the on-screen section name while the panels retain their accessible labels.

The scoped Angular bundle compiled and all 53 Receipt tests passed in Chrome Headless. The short-editor case checks the hidden Allocation heading, row alignment and access to the last of 24 rows while totals and the footer stay fixed. Changed-file ESLint and scoped diff checks passed.

Suggested frontend commit: `fix(receipts): show and align allocation rows in the editor`. Suggested documentation commit: `docs(receipts): record allocation presentation verification`.

### Receipt rental agreement choices — 2026-12-08

The previously inspected draft had branch 20 and customer 298. A read-only check of experimental subscription 1007 found the selected rental agreement 116 under branch 3 and customer 355. Receipt rejected the effective-branch mismatch before allocation processing. The manual selector previously loaded all rental agreements visible to the lookup grant.

| Concern | Rule and reference | Reconciliation |
|---|---|---|
| Dependent agreement options | UI16 branch-dependent lookups and Job payment-options | The existing Rental Agreement Lookup capability now has a receipt-specific read with explicit branch and optional customer inputs. It returns open, non-voided rental agreements for the authorized branch and selected party. General receipts use branch alone. The agreement branch takes precedence over the current non-deleted vehicle branch. Agreements without either branch are omitted from manual choices. |

The owner subsequently excluded the Booking / agreement no. field from General Receipt. Selecting General in a standalone draft clears the manual agreement selection and cancels its options read. The saved-receipt editor and print omit the field for this type. Existing source-owned references are retained.
| Draft and source ownership | UI16 and the Receipt domain contract | A manual branch or party change clears the draft selection and cancels the previous read. The optional selector offers Retry for a failed lookup. Source-linked and saved agreements keep their labels. The write service still validates ownership and eligibility. |

The customer-change regression reproduced the old retained agreement. The updated Angular bundle compiled and all 55 Receipt tests passed, including cancellation of a previous-branch request and clearing the branch. Changed-file ESLint and scoped diff checks passed. The ServerAPI project built without errors. Its 13 warnings were outside the changed files. A read-only service probe on development subscription 1007 returned agreement 116 for branch 3 and customer 355, excluded it with the wrong branch or customer, and denied access without the branch grant. The bilingual Receipt guide records the optional agreement selection and its prerequisites. Browser save verification remains pending.

Suggested frontend commit: `fix(receipts): scope rental agreement choices to the receipt`. Suggested backend commit: `fix(rental): provide receipt-scoped agreement options`. Suggested documentation commit: `docs(receipts): record agreement lookup eligibility`.

### Receipt save performance — 2026-12-08

| Concern | Rule and owner | Scoped decision |
|---|---|---|
| Saving the pending journal and its source link | Master5 performance and BE14 explicit transaction boundary. Receipt, JournalVoucherResolver, and the DbContext generated-currency boundary. | Persist the source first so the journal can inherit its saved currency evidence. For a new Receipt journal, track the source navigation with exactly that new draft journal and persist the link in the journal save. Keep the existing outer transaction, currency evidence and ownership guards. |
| Repeated checks in the save transaction | Master5 performance and BE8 concurrency. Receipt and the shared UnitOfWork application lock. | Reuse the tenant sales lock already held by the outer transaction, read the previous sales links from the tracked receipt, and reuse edit authorization already checked in that transaction. For a currency preview on the unchanged date, check the accounting period once. |

The database probe calls the real Receipt service against the verified experimental subscription 1007, Default Branch, with an AED 10 cash receipt and the existing customer 298. Each run uses an outer transaction that is explicitly rolled back. EF interception counts executed reader/non-query commands and `SaveChanges` calls. Direct application lock commands are outside that count. The backend build covers ServerAPI and its runtime dependencies. The isolated verification build excludes unmodified migration sources.

| Service operation | Baseline | Changed |
|---|---|---|
| Create cash receipt without allocations | 48 EF commands and 3 saves. Cold sample 18.495 s. Warm sample 14.566 s. | 44 EF commands and 2 saves. Cold sample 20.055 s. Warm sample 12.702 s. |
| Edit amount on the same date with an accepted currency preview | 79 EF commands and 2 saves, 23.299 s. | 70 EF commands and 2 saves, 19.307 s. |
| Create receipt with invalid allocation target | 11 EF commands and 0 saves. | 11 EF commands and 0 saves. |

These timings cover the service operation, without the browser, navigation or list reload. Wall-clock samples vary with the hosted database and network. Command counts establish the reduced work. The changed edit retained the existing journal, left it unposted and preserved two active, balanced lines for the corrected amount.

The probe rejected a since-settled target for customer 298 before any save. A separate run for customer 309 used open debit line 400 and saved an AED 3 draft allocation with a balanced pending journal in two saves. A read-only check after the probes found zero persisted probe receipts.

ServerAPI compiled with zero errors. All 27 scoped tests passed across SalesInvoiceDownstreamConsumerTests, SalesAgreementCorrectionServiceTests and the Receipt scenarios in LeaseWave1AuditTests. The isolated test build omitted the unrelated migration-only test that requires the excluded historical migration sources. The scoped diff checks passed. Browser save and list-refresh timing remain pending.

Suggested backend commit: `perf(receipts): save the receipt link with its draft journal`. Suggested documentation commit: `docs(receipts): record save performance measurements`.

### Receipt register column order — 2026-12-08

| Concern | Rule and owner | Reconciliation |
|---|---|---|
| Allocation Status placement | UI6 declared column order. Receipt list column descriptors and shared DataTable. | The owner requested Allocation Status immediately after Receipt No. The register, report and Excel output use that same order through the existing descriptors. |

The owner subsequently placed Receipt Type between Receipt No. and Allocation Status. The shared Receipt column descriptors define this order for the register, report and Excel export.

### Receipt register allocation actions — 2026-12-08

The owner requested receivables allocation from the row menu when credit remains. The two supplied dialogs distinguish receivable documents from charge types. Speed C1220 proves the dedicated target-and-amount workflow. C1427 proves a separate receipt-and-charge breakdown payload, and does not establish the underlying accounting effect of that second command.

| Concern | Rule and owner | Reconciliation |
|---|---|---|
| Draft receivables | Receipt domain freeze; existing draft form and UI13 tabs. | The menu enters the authorized Edit route on Allocation. Saving continues to record intent for approval. |
| Posted receivables | Saved-receipt parity plan R5; UI13 Allocation dialog, UI14 and BE8. | Allocate only unused base-currency receipt credit. Reuse Receipt.Receivables, Receipt.View and the existing JournalVoucher.Allocate grant, verify branch transaction access, preserve prior settlements, and revalidate capped exact target amounts under the Receipt settlement lock. The existing paired ledger writer handles settlement, and an exhausted receipt no longer advertises the action. The first release retains existing open-period and special-source restrictions. |
| Target eligibility | Receipt receivable domain freeze. | Offer proven open invoices and eligible manual ledger debits. Opening balances, Payment items and new booking-reference mappings remain outside the current verified target contract. |
| Charge types | Saved-receipt parity plan R6 and Speed C1427. | The second window shows receipt amount, amounts by charge type and total. The classification-only versus invoice settlement decision is pending before enabling its writer. |

The scoped ServerAPI build succeeded with no errors. All 57 Receipt Angular tests and the changed-file ESLint check passed. A transactional service probe in development subscription 1007, Default Branch (20), read 650 AED remaining on the existing posted receipt 10. A separate test receipt started with 100 AED available against eligible debit line 400. Allocating 60 left 40 available and reduced the target balance by 60. Replaying the first request was rejected, and allocating the last 40 exhausted the receipt. The saved allocation total was 100 and its journal remained posted. The transaction rolled back, and an independent database read found zero test receipts retained. Browser modal and HTTP endpoint acceptance remain pending.

Suggested frontend commit: `feat(receipts): add receivables allocation row action`. Suggested backend commit: `feat(receipts): settle remaining posted receipt credit`. Suggested documentation commit: `docs(receipts): reconcile saved receipt allocation actions`.

### Receipt allocation scope clarification — 2026-12-08

The owner approved a receipt-level breakdown for reporting. The distribution may be partial, is capped at the receipt amount, and leaves invoice balances, journal entries, and receivable allocation status unchanged. This resolves the accounting-effect decision in R6. Classification rows are owned by the saved receipt and use its currency precision.

| Concern | Confirmed rule and evidence |
|---|---|
| General Receipt | The owner confirmed that General Receipt has no allocation actions in Speed. C1424:96,226–227 excludes its subtype from both menu entries. Sigma already rejects receivable allocations for General Receipt in `ReceiptService.Allocations.cs` and excludes it from the saved-receipt action in `ReceiptService.RemainingAllocation.cs`. The charge breakdown is also excluded for General Receipt. |
| Other receipt types | The owner explicitly approved the charge-type action for every other Sigma receipt type, including Asset Sale, Advance Tax and Deposit. This is the Sigma rule where the Speed source differs. Offer it on pending and approved receipts, with current Receipt View and Update grants, transaction access to the receipt branch and a positive amount. Recheck these conditions in the dedicated endpoints. Voided and rejected receipts cannot modify the breakdown. Ledger allocation status does not affect this action. |
| Catalog and subsequent edits | Use tenant-configured charge types from Charge Settings and deduplicate by stable charge type. Retain previously saved types when their settings are retired so users can see and clear their amounts. Changing a receipt to General, changing its currency, or lowering its amount below the saved breakdown requires the breakdown to be reduced or cleared first. Void retains breakdown history. |
| Dialog and amounts | UI13 and UI14, using the receipt receivables dialog as a composition reference. Use the shared editor and bounded collection table with exact amount entry. The standalone charges window has charge type and allocation columns, receipt amount, total, Cancel and Save. |

The owner requested tighter charge rows and removal of unused space. The standalone charges dialog uses UI13's content-sized shell with a maximum height, UI14's shared row scroll and control dimensions, and UI19's content-sized field feedback. An invalid amount displays its linked message within its row. Valid rows have no reserved validation height.

The owner requested the distribution total under its amount column. The dialog uses the UI14 shared collection footer with a row heading and the amount cell in the same table as the inputs.

The dedicated GET and PUT use Receipt.Update with its Receipt.View prerequisite. `ReceiptChargeAllocation` stores the current positive amounts by receipt and charge type. A write checks a version derived from the receipt amount, currency context and saved breakdown under the existing receipt settlement lock. No journal or receivables writer is called. Source reads require a live, same-tenant receipt and transaction access to its branch. A soft-deleted or voided receipt keeps its classification rows for history. A physical receipt deletion cascades to them.

The scoped ServerAPI verification build compiled the new migration, its designer, the model snapshot and the preceding migration. It finished with zero errors. All 58 Receipt Angular specs and changed-file ESLint checks passed. The full Angular application build and browser acceptance remain pending. No report screen was added in this slice.

The reviewed EF SQL applied `20261208145941_AddReceiptChargeAllocations` in the verified Sigma experimental catalog `db_a82a9c_sigmaoperations1`. History and the primary key, positive-amount check and receipt foreign key were verified. The new table started with zero rows. A transactional probe for subscription 1007 and receipt 10 read 16 distinct active charge types, saved and reopened AED 150.00, rejected excess total, invalid precision, unknown type and stale version, and cleared the split. It checked all seven receipt types. Unused ledger credit stayed AED 650.00, eligible target balances matched before and after, and the journal stayed posted. The probe rolled back, leaving zero classification rows.

Suggested frontend commit: `feat(receipts): add charge type distribution action`. Suggested backend commit: `feat(receipts): persist receipt charge distributions`. Suggested documentation commit: `docs(receipts): reconcile charge distribution eligibility`.

### General Receipt editor and posting lines — 2026-12-08

The supplied form and Speed Receipts C1419 establish the General Receipt header, its line fields and the credit-minus-debit calculation. The [receipt domain amendment](RECEIPTS_DOMAIN_API_CONTRACT_FREEZE.md#owner-amendment--general-receipt-posting-lines) records the matching receipt posting direction and data boundaries.

| Concern | Conformance |
|---|---|
| Editor and money | UI08/UI13/UI14/UI19. The routed Receipt editor uses the shared editable table with a column-aligned Debit and Credit footer, the existing documents tab and output actions, and the shared exact-money policy. The General Receipt header derives its amount and words and displays the company base currency. |
| Add row | UI14 shared editable collection and Payment posting lines. Place the Add icon in the Account heading to eliminate the separate Add toolbar. |
| Live net amount | UI19 exact-money preview. With entered posting amounts, the header shows credit minus debit immediately, including negative and zero differences. A valid receipt still requires positive net collection. |
| Lookups and access | UI16 and BE8/9. The General Payment reference supplies the regulated posting-account and party selectors. Job receipt options use the selected branch and transaction access, the two existing lookup grants, and cancellation on branch change. Receipt writes apply the relevant account, Job and party lookup prerequisites. |
| Save, approval and journal | BE15. A full line snapshot belongs to the Receipt and keeps existing line IDs on edit. The generated balanced journal uses the entered lines and a method-account debit for the net receipt. Save leaves the journal unposted. Approval confirms the exact line snapshot and posts through the existing workflow. |
| Data readiness | The verified development catalog had one existing General Receipt (ID 1, tenant 1007), marked approved with neither a credit account nor a journal. It provided no evidence for a backfill. Its original data remains intact. |

The scoped ServerAPI build included the new EF migration and model snapshot and completed with zero errors. The Receipt AOT compile, 63 scoped Angular tests and ESLint for the changed Angular files passed. The browser and print preview remain owner acceptance.

EF migration `20261208163944_AddGeneralReceiptPostingLines` was applied to the verified experimental catalog `db_a82a9c_sigmaoperations1`. The migration history, empty new table, one-sided amount check and all four foreign keys were verified. A rolled-back service probe in tenant 1007, branch 20, used accounts 45 and 74 and receipt cash method 12. A credit of AED 125.25 and debit of AED 25.25 produced an AED 100.00 receipt and balanced unposted three-line journal. Editing recalculated to AED 130.00, retained the existing line and journal identities where expected, and replaced the removed line. Approval posted all three balanced lines. A two-sided input was rejected. The test receipt did not persist after rollback.

Suggested frontend commit: `feat(receipts): add general receipt ledger lines`. Suggested backend commit: `feat(receipts): post general receipt accounting lines`. Suggested documentation commit: `docs(receipts): reconcile general receipt ledger workflow`.

### General Receipt save latency — 2026-12-08

| Concern | Governing block and shared owner | Scope |
|---|---|---|
| Save round trips | Master5 performance and BE8 validation. ReceiptService and the shared Currency and Link Account resolvers. | Reuse resolved information for the base-currency selection and payment-method account mapping. Keep exact link resolution and fail on ambiguity. |
| Draft update eligibility | BE8 lifecycle guards and BE14 explicit transaction boundary. ReceiptService action-state and settlement checks. | Compute only edit eligibility for a save, batch historical source checks, and query classifications only for an eligible original type. The list and approval paths keep their own state checks. |
| Ledger evidence | BE15 journal policy and BE14 transaction boundary. JournalVoucherResolver and DbContext. | Reuse the validated journal header branch for matching lines, check active account status and live children in a single query, and retain both saves in the existing transaction. |

For an ordinary create or same-date edit, the Angular editor validates the form and sends a single Receipt POST or PUT. Edits with a new recognition date still request the required currency preview before the write. Successful saves reconcile attachment changes and return to the list or open the print view. The attachment tracker issues no deletion request when there are no pending or removed files. Measurements below time the Receipt service call only. Browser timing, attachment cleanup, list refresh, and print timing remain pending.

The Save path previously repeated the company currency and validated payment method reads. Journal validation checked the same branch twice and checked for live children separately from validating posting accounts. The edit guard also loaded approval and allocation-button data and issued four serial history checks. The edit guard still checks journal provenance, related settlements and the current receipt state. The write still validates the open period and both saves remain atomic. The account child check uses the existing tenant and parent indexes. The history predicates continue to use existing receipt reference keys and indexes. No index or migration was added. SQL execution-plan comparison under a larger tenant remains pending.


The benchmark reused the Receipt service and SQL Server in the verified experimental catalog `db_a82a9c_sigmaoperations1`, subscription 1007, branch 20, cash method 12 and AED. Each run created a two-line draft yielding AED 100.00 and saved a same-date edit yielding AED 130.00, then approved it and timed a second create that omitted the currency ID. Two runs per version used the same settings and payloads. The change tracker was cleared before editing and before the warm create. EF counts cover reader and non-query commands. The elapsed time includes command and application-lock waits within the service call. Connection opening, the test harness's outer transaction, and verification reads are outside the timings.

| Service operation | Before | After |
|---|---|---|
| First create, explicit base currency | 41 EF commands. 14.88 s and 15.24 s. | 37 EF commands. 16.49 s and 19.51 s. |
| Save same-date edit | 65 EF commands. 17.77 s and 18.24 s. | 52 EF commands. 17.35 s and 15.55 s. |
| Warm create, default base currency | 41 EF commands. 11.85 s and 13.10 s. | 37 EF commands. 11.05 s and 11.10 s. |

The command reduction is repeatable. These samples showed shorter warm creates and edits and slower first creates. A follow-up alternated the two assemblies after automated tests had finished. It ran only the first create in a fresh process, with no concurrent test workload, and verified rollback. Total time was 14.16 and 15.05 s before versus 13.75 and 15.39 s after. Time recorded in EF command execution was 8.54 and 9.27 s before versus 8.34 and 8.85 s after. The follow-up showed no consistent total first-create latency change. Two saves ran per measured write. The probe verified the original journal stayed linked during the edit, the draft stayed unposted, approval posted three balanced lines, and an invalid two-sided posting line was rejected. Every run rolled back, with no probe receipts found afterward.


The scoped `SiGma.ServerAPI` build completed with zero errors. The filtered `SiGma.BranchAccess.Tests` run passed 83 of 87 cases, including the selected Receipt cases. All four failures reproduced against the pre-change business assembly, with the same results. Three fiscal close and integrity fixtures raised SQLite `no such table: Asset`. The payable-cheque fixture returned `AccountClassificationBankRoleMismatch`. The backend and documentation diff checks passed.


### Staff Receipt save diagnosis — 2026-12-09

Master5 performance scope: standalone Staff Receipt create and same-date edit; no application source changes. The routed editor submits one write for this path. Its save-time currency preview branch applies to General Receipt. The response is followed by attachment reconciliation and navigation, outside the service measurement.

A direct Receipt service probe used the current scoped ServerAPI build, verified experimental SQL Server catalog `db_a82a9c_sigmaoperations1`, subscription 1007, branch 20, cash method 12, base AED, an existing eligible staff member and an exact mapped account under the single Staff group. There were no attachments or receivable allocations. The probe used a first create, a warm create with a fresh service instance, and a same-date edit. Connection opening, outer transaction start/rollback, fixture selection and result verification are outside the totals. EF command durations include network time and exclude direct application locks.

| Save path | Service time | EF commands | Time in EF commands | SaveChanges |
|---|---:|---:|---:|---:|
| First create | 13.84 s | 40 | 8.50 s | 2 |
| Warm create | 11.53 s | 40 | 8.52 s | 2 |
| Same-date edit | 20.06 s | 54 | 16.18 s | 2 |

Most create commands took about 200 ms. Initial staff validation and the four subsequent partner, group and account reads took approximately 1.02 s combined. The two ContactGroup queries first enforce a single Staff group and then read the type of that same group. The partner is also read in journal validation. An absent exact mapping can invoke auto-linking. The linked-account benchmark did not take that branch. The common path writes the receipt, its currency evidence and draft journal atomically. In the edit sample, the eligibility query took 1.83 s and the journal provenance query took 0.55 s. These figures identify repeated reads and edit eligibility/provenance as candidates for a scoped follow-up. No index is proposed on one sample. The existing ContactGroup index is filtered to default rows and does not cover all groups used by the Staff uniqueness guard. The LinkAccounts mapping already has a tenant/type/value-leading slot key. Query-plan and browser measurements remain pending.

The scoped ServerAPI build completed with zero errors. The probe verified a balanced unposted journal at the updated amount, linked the credit to the selected employee and the existing Staff account, and rolled back all probe writes. No application code, schema or retained business data changed.


### Staff Receipt save optimization — 2026-12-09

| Concern | Governing block and owner | Implementation boundary |
|---|---|---|
| Staff account reads | Master5 performance, BE8 and BE15. ReceiptService party validation and LinkAccountLookup. | Reuse the validated Staff party and the group type used by the unique-group query. Preserve missing, ambiguous and auto-link outcomes. |
| Receipt edit state | BE8. ReceiptService action-state predicates and JournalReportSourceResolver. | For a saved Staff Receipt, restrict the query to that receipt type and evaluate its two-line journal and Staff-party predicates. Project receipt ID, journal ID and the eligibility result. Keep journal provenance, historical downstream guards and the final save-time checks. |
| Editable generated journal | BE8, BE14 and BE15. SiGmaDbContext currency journal guard and JournalVoucherResolver. | Evaluate the same live-draft, active-allocation and source exclusivity predicates together, preserving the special note allocation rules and both atomic saves. |


The performance regression probe used the same subscription 1007, branch 20, AED, cash method 12, an eligible staff member with exact account mapping, and no allocations or attachments. It required at most 38 EF commands for create and 49 for edit. The baseline passed the accounting checks but failed the command ceilings. The final build passed both ceilings.

| Save path | Before | After | EF commands |
|---|---:|---:|---:|
| First create | 13.84–14.00 s | 13.66 s | 40 to 38 |
| Warm create | 11.06–11.53 s | 11.37 s | 40 to 38 |
| Same-date edit | 14.90–20.06 s | 16.02 s | 54 to 48 |

The table includes the two baseline runs and the final implementation run. The edit eligibility query in the final run took 1.24 s and the ownership query 0.44 s. Elapsed times remain within the range of the baseline samples. The reductions are two commands on create and six on edit. There were two atomic saves per measured write. The probe verified the staff account, balanced draft, successful journal posting, rejected editing after approval, rejected ambiguity with two Staff groups, and rolled back both the receipts and temporary group. No schema change was needed. Browser timing remains pending.


The scoped `SiGma.ServerAPI` build passed with zero errors. The final scoped `SiGma.BranchAccess.Tests` run passed 12 of 12 selected receipt and credit-note cases. The earlier broader selection passed 28 of 33. All five failures reproduced against the pre-change assemblies: three journal-approval fixtures raised null-reference errors and two supplier-receivable fixtures lacked required PaymentApprovalLog.CreatedBy data. A separate SQL Server probe verified the shared edit and journal guards for the current credit-only General Receipt workflow. It created a two-line draft, edited the amount from AED 100 to AED 130, approved the balanced journal, rejected a debit input, and verified rollback. The scoped source and documentation whitespace checks passed.

Suggested backend commit: `perf(receipts): reduce staff account and draft journal reads`. Suggested documentation commit: `docs(receipts): record staff receipt performance results`.


### Advance Tax Receipt Party Type — 2026-12-10

The existing Receipt editor and party lookup now support Customer and Supplier on standalone Advance Tax Receipts, under the owner amendment in the Receipt domain/API contract. The subtype remains AdvanceTaxReceipt. The bilingual guide describes the selector and source-owned customer rule. The picker, draft write, edit eligibility and approval follow the selected party. The existing posting method, tax handling and allocation rules apply. No migration was required.

The scoped ServerAPI build completed with zero errors. All eight selected backend tests passed, including allowed and denied supplier grants and distinct customer/supplier choices. The isolated Receipt Angular suite compiled and passed 72 of 74, including the two new party selection cases. A pre-change snapshot reproduced the same two existing failures in allocation retry and card expiry rendering. Changed-file ESLint reported the two existing loose null comparisons on the receipt details template. Scoped whitespace checks passed.

The rolled-back service probe on verified development SQL Server catalog db_a82a9c_sigmaoperations1 used subscription 1007, branch 20, base AED, an existing eligible supplier with its mapped group account and cash method 12. It verified separate party choices, rejected an invalid supplier contact and an attempted allocation, created AED 100, edited it to AED 110 on the same subtype, and approved a balanced two-line journal with the supplier's linked credit. The receipt did not persist after rollback. Manual application acceptance remains pending.

Suggested frontend commit: `feat(receipts): show party type on advance tax receipts`. Suggested backend commit: `feat(receipts): accept authorized suppliers on advance tax receipts`. Suggested documentation commit: `docs(receipts): record advance tax receipt party eligibility`.

### Advance Tax Receipt allocation actions — 2026-12-10

The register now omits Allocation (Charges Types) for Advance Tax Receipt through the same row eligibility rule used to open that dialog. The existing document-allocation allowlist already excludes this type. The result applies to Customer and Supplier rows before and after approval. The owner amendment records the UI7 action rule and its scope. The bilingual Receipt guide reflects the exception.

The scoped Karma build compiled the Receipt register and all 25 register tests passed. Before the fix, the menu regression test found the charge action for all four party and approval combinations. Changed-file ESLint passed for the register, test and guide. Manual application acceptance remains pending.

### Receipt operation performance — implementation scope

Master5 topic 05/02. Trace and compare the common Receipt register and routed document paths for each subtype, plus both party roles for Advance and Advance Tax. The existing Staff Receipt measurements establish the cost of serial SQL requests. The controlled matrix uses branch 20, base currency, Cash and a fresh transaction per case in the experimental tenant. Fixtures are rolled back. Measure service create, draft detail and same-date update with SQL command and save counts, then compare the same data shape on the scoped API build. Network, browser rendering, uploads, printing and application-side acceptance remain separate measurements.

| Path | Existing owner and decision |
|---|---|
| View and list | UI22, BE7 and the Receipt list/detail projection. Reuse booking-source evidence in the detail query. Avoid bank-reservation reads for rows that cannot use a posted action. Preserve source, tenant, branch and journal provenance checks. |
| Create and update | BE8, BE14 and the Receipt writer. Resolve branch existence with the payment method read while preserving the validation order and subsequent posting checks. Combine edit-only settlement and card guards into one read. Apply eligibility as a SQL filter on the single-record edit path, then check provenance on the matches. When the currency snapshot is unchanged, persist the existing receipt and its rebuilt draft journal in one save. When the snapshot changes, save the new currency evidence before rebuilding the journal. On create, stage the Deposit wrapper with the draft journal. Keep transaction locks and linked document checks. |
| Delete, refresh and readiness | Reuse the guarded document delete and current list refresh. Delete is source-reviewed in this slice. The task requires no schema change, backfill, cache policy change or production access. Compare scoped builds, tests and whitespace. Revert the three query changes independently if their source/fixture checks fail. |

### Staff Advance Receipt and Staff Loan Receipt — 2026-12-10

The routed editor, register and print labels recognize the two new staff receipt types. The editor uses the Receipt parties selector, the base-currency amount and words, the existing payment method and detail fields, and the existing document and print flow. Deposit is preselected by its source-owned entry path and remains in the register filter. General manual creation excludes Deposit. Existing Cash Deposit and card settlement readers label the two added types when shown in those workflows.

Both types use the Staff Receipt party and accounting checks. The Receipt writer generates the draft journal with the collection method debit and the configured staff account credit. Approval Status posts it and the existing state rules govern edit, journal, allocation and void. The existing integer receipt type column accepts the two new values. The mapper and journal transport shapes stay the same. No migration or backfill was needed.

The scoped SQL Server API build completed with zero errors. The filtered BranchAccess run passed 12 of 12 tests, including staff lookup isolation and existing Receipt branch and bank-clearing cases. The three affected Angular spec files compiled. They passed 73 of 75 tests, including both new type choices and source-owned Deposit entry. The same allocation retry and card expiry assertions failed in the pre-change run. ESLint passed on the seven changed TypeScript and template files. Source diff checks passed. Browser verification of printing, controls, and attachments remains pending.

Suggested frontend commit `feat(receipts): add staff advance and loan receipt options`. Suggested API commit `feat(receipts): support staff recovery vouchers and reduce receipt SQL reads`. Suggested documentation commit `docs(receipts): record staff recovery and performance evidence`.

### Receipt operation performance — measurements

The repeatable comparison runs the same service calls on an isolated local SQL Server Express test catalog. Each case uses branch 20, AED, a Cash method, and a new draft of AED 100. It opens the draft, changes the value to AED 110, approves it, and opens the approved record. It verifies totals, type, party, state and the journal. Both new staff types are checked against the exact configured staff account. Each case rolls back, and the fixture catalog has zero receipts, journals or deposits after the run. The hosted development run showed timeouts waiting for transaction resources, so hosted times are unsuitable for a before/after comparison.

| Cases | Create | Draft view | Edit | Approved view |
|---|---|---|---|---|
| Customer, Advance for customer or supplier, Asset Sale | 39 to 38 | 10 to 7 | 49 to 44 | 11 to 9 for customer, customer Advance and Asset Sale. 10 to 8 for supplier Advance. |
| Advance Tax for customer or supplier, Supplier | 39 to 38 | 10 to 7 | 49 to 44 | 10 to 8 |
| General | 36 to 35 | 10 to 7 | 47 to 42 | 10 to 8 |
| Staff | 38 to 37 | 10 to 7 | 48 to 43 | 11 to 9 |
| Staff Advance, Staff Loan | 38 to 37 | 10 to 7 | 47 to 42 | 11 to 9 |
| Deposit | 41 to 38 | 10 to 7 | 49 to 44 | 10 to 8 |

Counts are EF commands per operation. Stopwatch data includes service-side lock and database waits. Raw SQL commands used for transaction locks are outside the EF count. Every same-date edit in the matrix uses one save. Creation of a Deposit Receipt uses two saves. Date-change probes for General Receipt and Staff Advance Receipt verified two saves, new currency evidence for the new date, and successful approval afterward. Receipt, journal and deposit-wrapper writes use the existing atomic transaction boundary. The affected detail, edit and reserve predicates target Receipt primary keys, JournalVoucherDetail.JournalVoucherId, CustomerDeposit.ReceiptId, CardTransactionBankTransferDetail (SubscriptionId, SourceReceiptId) and BankReconciliationLine (SubscriptionId, JournalVoucherDetailId). Those indexes exist in the local schema. The observed bottleneck calls for profiling the eligibility query under hosted load before proposing any index.

Local elapsed times varied between runs. SQL traces showed the multi-table action eligibility query taking roughly 700–820 ms on some samples, including with its single-receipt primary-key predicate. A subtype-specific query was tried and removed after the traces continued to include the same eligibility tables. The list uses the same evaluator in batches after the paged projection. Routed view reads the saved detail and edit loads the needed lookups through the existing parallel and reference-cache bindings. Hosted application timing, the slow-query plan under representative load, and manual browser acceptance remain pending.

The controlled latency run added 25 ms per intercepted EF command to both builds. Across the 12 cases, median service time changed from 1,225 to 1,185 ms for create, 340 to 260 ms for draft view, 1,800 to 1,730 ms for same-date edit, and 410 to 310 ms for approved view. The run passed every scenario, including generated journal balances, approval, and currency date changes. A final database check found zero receipts, journals and deposits. The local catalog retains synthetic reference fixtures. These measurements describe the controlled run.
