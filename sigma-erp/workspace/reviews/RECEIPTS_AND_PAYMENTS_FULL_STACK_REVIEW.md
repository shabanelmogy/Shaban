# Receipts and Payments full-stack review

| Field | Value |
| --- | --- |
| Status | Closed |
| Owner verification pending | yes |
| Review date | 2026-12-10 |
| Scope | Tier L, source review, remediation, and browser verification on experimental SQL Server |
| Source baseline | Angular `4b32c4c4`, backend `688c68c4`, with existing scoped working-tree changes included |

## Scope and evidence

| Sidebar entry | Route and shape | Owners and boundary |
| --- | --- | --- |
| Receipts | `/Receipt`; routed list, create/view/edit, allocation and lifecycle dialogs | UI08/UI09, BE15. Receipt owns its document and generated journal. Receivables, sales, deposits, PDC, card and Cash Deposit are integration boundaries. |
| Payments | `/Payment`; routed list, create/view/edit, supplier allocation and lifecycle dialogs | UI08/UI09, BE15. Payment owns ordinary payment posting. Bill down payments, payroll, loan payments and PDC retain their source ownership. |
| Customer Deposits | `/CustomerDeposit`; management grid and operation dialogs | UI01/UI09, BE14 with BE15 money movements. The source creates collections or instruments. The register owns deposit operations and history. |
| Group guide | `/UserGuide/vouchers-cash` | Receipts, Payments and Customer Deposits topics. |
| Shared features | Approval workspace, journal access, filters, report and export | Reviewed at the entry points used by these screens. A separate audit of Banking, Purchasing, Payroll and the approval configuration UI is outside this scope. |

The binding references are the active Master/UI/backend books and the [Receipt domain contract](RECEIPTS_DOMAIN_API_CONTRACT_FREEZE.md), [Payments list](PAYMENTS_LIST_CONTRACT_FREEZE.md), [Payment lifecycle](PURCHASING_PAYMENT_LIFECYCLE_CONTRACT_FREEZE.md), [Payment staff-funding draft](STAFF_ADVANCE_AND_LOAN_PAYMENT_DRAFT_CONTRACT_FREEZE.md), [Deposit list](CUSTOMER_DEPOSITS_SCREEN_CONTRACT_FREEZE.md), [Deposit row actions](CUSTOMER_DEPOSITS_ROW_ACTIONS_CONTRACT_FREEZE.md), and [Deposit cycle](CUSTOMER_DEPOSITS_CYCLE_CONTRACT_FREEZE.md) freezes. The latest scoped amendments take precedence over historical review snapshots.

| Supplemental evidence inspected | Supported interpretation | Limit |
| --- | --- | --- |
| Speed Analysis Guide, 2026-10-27, collection/final settlement and deposit/accounting sections | Separate collection, settlement and accounting effects | Sigma's accepted scopes and commands govern implementation. |
| Speed voucher evidence, 2026-10-28. Receipt R0304, list C1424, editor C1419; Payment R0328, list C1379, editor C1376; Deposit R0306, list C1295, refund C1290 | Separate lists and transactions, filter and document fields, refund as a deposit operation | Historical functional reference. No new screenshots or visual comparison of the running Sigma screens. |
| Pinned Odoo originals, 2026-11-02, finance payments and rental deposit management | Standalone payments, later reconciliation, source-linked collection and refund | Comparative domain evidence only. |

## Findings at review baseline

### P1 PAY-01 — Re-approving an ordinary Payment can fail at the approval write gate

**Trigger.** Approve an eligible base-currency ordinary Payment with no live allocations, unapprove it, then approve it again with the retained journal and its saved lines. The first approval of a Payment without a retained journal avoids this particular path.

**Source evidence.** `PaymentService.Approval.cs:206` unposts the existing journal. The next approval calls `Repository.DeleteRange` for its existing lines and creates replacement lines at `PaymentService.Approval.cs:250–260`. EF tracks the old lines as Deleted (`Repository.cs:189`). `JournalVoucherResolver.cs:312,416` registers the replacement entries and starts saving before the Payment decision is recorded. The native approval action filter installs a gate even when the policy is disabled (`DocumentApprovalActionFilter.cs:72–73`). The gate recognizes registered generated lines in Added or Modified state and rejects unregistered document line changes, including the old Deleted journal lines (`SiGmaDbContext.DocumentApprovals.cs:188–196,240–241`). `DocumentApprovalSourceReader.cs` includes journal details in its line registry. The gate executes before the audit/soft-delete pass (`SiGmaDbContext.cs:514–515`).

**Effect.** The second approval is expected to fail with `ApprovalSourceChanged` at the write gate. The intended Pending-to-Approved transition is broken for the retained-line case. This is a source trace. The sampled database contained no pending Payment with the retained unposted journal and live lines needed to replay this transition.

**Acceptance.** Exercise Approve → Unapprove → Approve for both manual mode and a policy-approved revision. The same journal ID should be retained, one effective balanced posting should result, and earlier decision history should remain visible. Verify that a genuine revision change still fails and a failed posting leaves no partial effect.

### P1 DEP-01 — Customer Deposits shows unposted collections as available funds

**Trigger.** A direct Deposit Receipt has a positive amount and its collection is pending. A register row can also outlive the cancellation or unapproval of an unused collection. The same eligibility issue can affect the monetary Due To Return filter when the due-date conditions are met.

**Source evidence.** The register already projects `HasPostedSource` (`CustomerDepositService.cs:418–433`). Its `AvailableAmount` applies that test to PDC only (`:479–487`). The due filter compares nominal value, usage and date without checking the posted source (`:322–336`). The Angular grid displays that value (`CustomerDeposit/components/list/list.component.ts:155`), and the report and Excel output read the applied list query. Actual Use and Refund require a valid posted collection (`CustomerDepositService.cs:1562–1622`). Receipt void changes receipt and journal flags (`ReceiptService.Approval.cs:249`), while this read path still derives the display amount from the receipt.

**Effect.** The screen and outputs can represent a face value as money ready to use or refund. The movement API blocks the invalid use. The database scan identified 12 nonvoid pending-receipt wrappers with no usage and nominal amounts totaling 1,454. That is a sum of stored amounts without currency conversion.

**Acceptance.** For a pending collection with face value 100, display 100 as the face amount and 0 available. After effective posting, show 100 available. Use 30 and refund 20, then show 50. Refunding the remainder should produce zero availability and status Refunded. Full consumption through Use should produce Settled. Check list, due filter, report and Excel together. An unused collection that is unapproved or voided must lose availability. Verify blocked reversal after live consumption and zero monetary balance for instruments in custody.

### P2 APR-01 — The shared approval workspace can show voided Receipts and Payments as Approved

**Trigger.** Void an approved voucher and reopen its approval workspace entry.

**Source evidence.** The owning voucher commands set `IsVoided` on the source and journal and retain the earlier approval decision. The voucher lists consume that flag. `DocumentApprovalSourceReader.cs:155–168` resolves terminal status first for three purchasing types and reflects `ApprovalStatus` before a corresponding Receipt/Payment terminal check. Approval workspace start, decide and capability checks use the existing purchasing terminal predicate (`DocumentApprovalService.cs:230,296,665,790–795`). The reversal check itself sees `IsVoided` and blocks reversal (`DocumentApprovalSourceReader.cs:114–130`).

**Effect.** The workspace can present Approved as the current source state for a canceled voucher and can evaluate policy actions without the terminal check used for comparable financial documents. Actual availability depends on the policy, permissions and revision. Native voucher approval still has its own void guard. The database contains one voided Approved Receipt and one voided Approved Payment.

**Acceptance.** Show Voided as the current source state in both places and preserve approval history. Verify that the shared workspace cannot start or progress a new approval for a voided source. Check the retained Receipt compatibility command separately under its frozen ownership and guards.

## State machine and workflow

This records document decision, policy decision, journal, settlement and source state independently under [Master4](../../master/04-required-decisions-artifacts-and-contract-invariants.md#recording-the-state-machine-and-workflow-in-a-screen-review). Pending in the owner workflows corresponds to native `NotApproved`. Voided is an operational flag. An approved policy revision supplies permission to perform the owner action when required.

### Remediation contract

| Finding | Governing contract and owner | Accepted transition and output |
| --- | --- | --- |
| PAY-01 | BE15 single financial boundary, the existing Payment lifecycle freeze, and the generated journal resolver used by the approved financial-document owner | Re-approve an eligible pending Payment against its current saved revision. Reuse its own retained generated journal, retire only its old lines and validate the replacements inside the existing transaction. Retain document and approval history. Shared, posted, voided or allocated journals and unrelated document edits stay subject to their guards. |
| DEP-01 | Deposit cycle freeze, BE09 read/filter contract and the existing Deposit service | Return the recorded face amount independently of effective monetary balance. Require a posted live collection for monetary availability and Due To Return. Preserve custody, historical amounts, due-date rules and independently guarded editing, transfer and extension. Existing list, report and export consumers receive the same corrected result. |
| APR-01 | Master4 lifecycle evidence and the shared document approval workspace | Treat voided Receipt and Payment as terminal source states in the workspace. Retain historical decisions and block Start and Decide. Preserve the owning voucher actions, including the separately guarded Receipt compatibility path. |

### Receipt

| Transition | Guard and owner | Persisted effect and visible result |
| --- | --- | --- |
| New → Pending | Receipt service validates type, authorized branch, eligible party/account, payment method and draft data | Persists receipt, draft selections and an owned unposted JV. Date/type/party/amount and approval display from the server. |
| Pending → Pending by edit | Owning route, editable draft, allowed type/source and valid references | Updates saved draft and its permitted journal or allocation inputs. Detail reload uses saved values. |
| Pending → Approved | Native decision, matching policy revision when enabled, open period and valid posting/currency/context, target capacity and relevant source guards | Posts the owned journal, validates settlement and updates owned linkage. Approved effective balances drive receivables allocation. |
| Approved → partly or fully allocated | Allocation authority and target access, transaction branch, same eligible party/currency context, valid posted source and remaining amounts | Applies ledger allocations under the settlement lock. Receipt decision remains Approved. |
| Approved → Pending | Reason, eligible owned journal, open financial period, no live allocations or downstream locks | Unposts the owned journal and preserves history. Source consumers such as PDC, Card, Cash Deposit or a used deposit can block the action. |
| Pending → Rejected, or eligible voucher → Voided | Decision/void authority, reason and source guards. Void also checks effective allocations and downstream ownership | Rejection records history. Void marks voucher/JV, retains history and reopens eligible sales linkage through its owner. Approval workspace detail shows the terminal source state and blocks new policy actions. The workspace grid has an open projection defect. |
| Eligible virgin draft → deleted | Required permissions and ownership, eligible draft journal/source and history checks | Owner removes draft effects. Deposit draft deletion enters via the Deposit action and delegates to Receipt. |

The retained Receipt `ToggleVoid` API has a guarded compatibility path under its freeze. Its historical path is separate from the ordinary terminal action. General receipts, customer receipts, deposits and staff/source variants keep type-specific party/account and allocation rules.

### Payment

| Transition | Guard and owner | Persisted effect and visible result |
| --- | --- | --- |
| New → Pending and editable draft | Payment purpose, method, branch, date and authorized references. An eligible foreign payment retains a previewed quote | Saves draft totals, purpose-specific lines and any supplier bill selections. Ordinary Save has no effective posting. |
| Pending → Approved | Native decision and eligible policy revision, open period, base-currency posting, account and source eligibility. Draft bill allocations require bill access and current capacity | Posts the balanced generated JV and eligible saved allocations in the transaction. Salary, source-owned payment records, staff funding and PDC follow their respective contracts. |
| Approved → allocated or fully allocated | Eligible supplier payment or advance, permitted target document type and matching branch/party, effective source, remaining balance | Applies eligible bill/JV lines via `supplier-allocation`. Allocation changes financial settlement while preserving the approval decision. |
| Approved → Pending → Approved | Reason to unapprove, prior owned postable journal, open period, no active allocations or external owner, then normal approval and revision guards | Unapproval unposts the retained journal. Re-approval replaces only its previous lines and posts it again. The journal identity and decisions are retained. |
| Pending → Rejected, or eligible voucher → Voided | Authority, reason and source/lifecycle guards. Void blocks live allocation/source-owned paths | Rejection is terminal. Void retains prior decision and disables effective posting. Approval workspace detail shows Voided and disallows new policy actions. The workspace grid has an open projection defect. |
| Eligible draft → deleted | Draft ownership, deletion permission and history/journal/source guards | Removes eligible draft data through Payment owner. |

Staff advance and loan funding via Payments is draft-only under the freeze. Payroll makes the cash effect in its own flow. Ordinary foreign Payment approval, posting and allocation remain outside the current foreign-currency contract. The Payment detail's Open Supplier Bills action and the list's Allocation action are separate entry points for their corresponding contexts.

### Customer Deposits

| Transition | Guard and owner | Persisted effect and visible result |
| --- | --- | --- |
| Source registration → In Hold | Explicit typed source from Booking/Rental/Lease or specialized source flow. Same tenant, valid customer and branch | Creates receipt/PDC/opening wrapper or guarantee cheque/card custody. No generic register Add. A pending receipt or uncleared PDC cannot fund settlement. |
| Receipt approved and posted, or PDC cleared with effective receipt → spendable In Hold | One valid live source and effective JV. Opening balances also require their recorded posting | Register Use and Refund become eligible with positive remaining balance. The grid, due filter, report and export use posted-source eligibility. Pending, rejected and voided collections retain face value and show zero available. |
| In Hold → partially used/refunded → Settled or Refunded | Tenant, branch, party, source, effective balance, invoice eligibility and remaining capacity under the settlement lock. Refund method and bank prerequisites apply | Use records the invoice application and sets Settled if it consumes the last balance. Refund records the liability/cash effect and sets Refunded if it consumes the last balance. Partial movements keep the record In Hold. |
| Eligible hold → extended or transferred | Source/record state, branch and history guards. Transfer requires eligible destination and no prior use | Updates the eligible expiry or source association with history. Cash is unaffected. |
| Guarantee custody → Returned | Eligible held original instrument under the register action | Returns instrument and retains its identity/history with zero cash availability. A live-security cheque remains a PDC path. |
| Card hold → Renewed, or → Captured/Settled | Eligible unexpired authorization. Capture selects an existing approved posted card collection with matching tenant, customer, branch and current source and unique linkage | Renew changes expiry. Capture links the actual existing receipt and retains history. It does not create a duplicate collection. Expired authorizations are historical records. |
| Eligible draft → edited or deleted | Independent edit/delete scope. Delete requires a genuine virgin source draft and Receipt.Delete in addition to the register action permission | Metadata changes stay with the owning record. Eligible wrapper and source receipt are deleted atomically by Receipt owner. |

Deposit editing and draft removal are independent of monetary movement eligibility. The newer cycle contract makes posted source a prerequisite for collected funds and rules out terminal operations. For acceptance, distinguish source registration and pre-clearance custody from a collected monetary hold when exercising Extend/Transfer. Their source checks permit some held pre-collection contexts. Operational expectations for those contexts were not verified with an owner scenario.

## Grid, editor and output decisions

The row-action column and page selection controls are shared UI behavior. The data fields below describe application columns and their backing read models, including action metadata and inherited identifiers where relevant.

| Owner | Visible data columns | DTO fields used or returned for list context |
| --- | --- | --- |
| Receipt | no, receiptType, allocationStatus, date, contact, contactCode, createdBy, agreementNo, quotationNo, currencyCode, amount, approvalStatus, isVoided | Id, BranchId, No, Date, Contact, ContactCode, CreatedBy, AgreementNo, QuotationNo, Amount, CurrencyCode, MoneyDecimalPlaces, ReceiptType, AllocationStatus, ApprovalStatus, IsVoided, JournalVoucherId, CanEdit, CanDelete, CanApprove, CanUnapprove, CanReject, CanVoid, CanJournal, CanAllocateReceivables, IsSupplierParty |
| Payment | id, purpose, date, customerName, contactCode, paymentMethodName, amount, currencyCode, branchName, paymentType, approvalStatus | PaymentType, Purpose, Date, BranchId, BranchName, CustomerName, ContactCode, Amount, CurrencyCode, MoneyDecimalPlaces, PaymentMethodName, ApprovalStatus, IsVoided, IsPayrollPayment, IsPayrollPosted, PayrollRunId, CanEdit, CanDelete, CanOpenVoid, JournalVoucherId |
| CustomerDeposit | depositNo, paymentMethod, date, expiryDays, customer, customerCode, agreementNo, status, amount, usedAmount, refundedAmount, availableAmount | DepositNo, PaymentMethod, Date, Customer, CustomerCode, AgreementNo, Amount, ExpiryDays, UsedAmount, RefundedAmount, AvailableAmount, Status, IsVoided, InstrumentKind, InstrumentReference, InstrumentExpiryDate, CapturedReceiptId, CanReturnInstrument, CanRenewInstrument, CanCaptureInstrument, CanExtend, CanTransfer, CanMoveBalance, CanEdit, CanDelete |

| Decision | Evidence and result |
| --- | --- |
| Receipt filters | Voucher no, agreement, receipt type, date range, branch, payment method, contact, allocation state, voided-only and grid filters. Read owner applies supported search/sort and counts before paging. Currency accompanies amount. |
| Payment filters | Date, branch, party, payment method, purpose/type/approval and grid filters. Purpose-specific choices remain routed through the owning lookup and service. |
| Deposit filters | Date/source/party/state and operational buckets, including due, used, refunded and extended. Monetary Due To Return requires effective posting and a positive remaining balance. Custody keeps its own due date. |
| Lists, reports and export | Reports and Excel retrieve the server pages under the retained filters and ordering. Voucher amounts use currency metadata, and Payment output retains amount per document. Deposit outputs inherit face value and effective balance from the same projection. Pending visual inspection covers long translations, mixed-currency rendering, wide filters and report/Excel parity. |
| Editor and attachment path | Receipt and Payment use routed modes with leave guards. Server validates party, method, branch, currency and purpose-specific requirements. Accepted currency preview and final receipt/payment posting rules remain server-owned. Attachment cleanup retry is separate from draft Save. Deposit provides register actions and dialogs. |
| Routes, providers and access | Sidebar routes, active route entry and owner HTTP services were traced to controllers. Per-action access, lookup access and branch transaction checks are distinct. Reference data follows the feature's shared lookup owners. Access changes and replacement reads cancel applicable requests. Exact expired-session and permission-loss behavior remains for interactive verification. |
| Action result and refresh | Voucher lists combine server action flags, workflow context and permission. Deposit uses server eligibility flags and operation-specific POST, followed by list reloading where successful. Check success, stale revision, closed period, permission loss and retry in a running application. |
| Mapping and calculations | Keep typed projections/custom mappings in each read owner where they apply lifecycle, money or permissions. The Deposit read owner shares posted-source eligibility across its projection and filter. Preserve settlement math and same-transaction updates. |
| Responsive and accessibility | [UI29 matrix](../../ui/29-verification-expectations.md#responsive-consistency-gate) applies to all three entries and their dialogs. Receipt and Payment list table minimum widths are 830px, Deposit is 840px. Receipt editor 820px/460px and Payment editor 820px/460px with a 54rem sheet were traced in source. Confirm widths, keyboard/focus, status announcements, stacked filters, scroll and RTL on desktop/tablet/phone. |
| In-app guide | `receipts-topic.ts`, `payments-topic.ts` and `customer-deposits-topic.ts` are routed from `/UserGuide/vouchers-cash`. Updated both languages for retained-journal re-approval, voided source status and the balance shown for unposted collections. Visual acceptance is pending. |
| Query and performance | Bounded lists and server filtering inspected. Receipt list materializes journal provenance and relevant fiscal/settlement context. Payment allocation limits candidate document scope. Deposit query correlates live usage and source references. Save/edit/delete and movement locks were traced. Timings, actual execution plans, query counts and concurrency are pending. No index change proposed without measured evidence. |

### Override and forwarding inventory

| Owner | Overrides identified and disposition |
| --- | --- |
| Receipt service | 17 AddAsync, UpdateAsync, RemoveAsync, AddListAsync, UpdateListAsync, SearchColumns, GetManyWithNavigationsAsync, GetManyAsync, ApplyListFilters, GridFilterProjection, ApplyGridFilters, ApplyListOrder, MaterializeListAsync, GetAllWithNavigationsAsync, DetailAsync, DetailWithNavigationsAsync, HandleActiveAsync |
| Payment service | 14 AddAsync, AddListAsync, UpdateAsync, UpdateListAsync, RemoveAsync, HandleActiveAsync, GetManyWithNavigationsAsync, SearchColumns, ApplyListFilters, ApplyGridFilters, ApplyListOrder, MaterializeListAsync, DetailAsync, DetailWithNavigationsAsync |
| CustomerDeposit service | 6 AddListAsync, UpdateListAsync, AddAsync, UpdateAsync, RemoveAsync, GetManyAsync |
| Controllers | Receipt `AddAsync`, `GetListAsync`; Payment `GetListAsync`; no CustomerDeposit controller override in this set. |

Keep the 37 service overrides as reviewed in the source baseline. Custom read and write paths own projection, scoped paging, action guards or the batch/active contract. Same-owner forwarders, including Receipt's read aliases, preserve inherited public entry points and can be reconsidered when their caller and response contracts are reviewed together. CustomerDeposit removal independently enforces register eligibility and delegates source removal to Receipt. Keep the three controller overrides for their scoped entry point behavior. No shared extraction from a review-only change.

## Experimental data and reconciliation

Read-only queries ran against SQL Server instance `sql5106`, catalog `db_a82a9c_sigmaoperations1`, verified against the application development configuration and `DB_NAME()`. Tenant scope was `1007` for rows and journal joins. Counts excluded soft-deleted records where applicable.

| Owner | Executed result | Readiness or correction |
| --- | --- | --- |
| Receipt | 33 rows: 7 Approved live, 25 Pending, 1 voided Approved. Six live approved rows had a same-tenant effective posted journal. General Receipt ID 1 has amount 4 and no journal ID. A follow-up read found no live posting lines, deposit wrapper or approval log. | Owner classification pending. There is insufficient saved evidence to reconstruct the original financial posting or decision. The row was retained. |
| Payment | 39 rows: 7 Approved live with effective posted JV, 7 Pending, 24 null approval status, 1 voided Approved. No pending row with a retained unposted JV and live lines in the selected tenant. | A dedicated ordinary payment fixture is needed for P1. Null approval states remain separately reported and do not demonstrate an approvable ordinary draft. |
| Deposit | 18 rows: 12 direct receipt wrappers, 2 PDC, 2 opening and 2 custody instruments. All stored In Hold. Zero live use/refund rows. The 12 direct pending receipt wrappers described above carried a nominal total of 1,454. | A read-only SQL comparison using the corrected monetary predicates returned zero available for those 12 wrappers. None were past due on the review date. A positive SQL Server Due To Return case still requires a posted, due fixture. |
| Approval policy | No live Receipt, Payment or CustomerDeposit policy settings rows in the sampled tenant. | The configured multi-step path remains pending and requires a suitable experiment fixture. |

### Coverage handoff

| Phase | Outcome |
| --- | --- |
| Inventory and references | Three screen routes and the guide, two financial editors, register actions and their dependent services traced. Canonical packet drift check passed for all eight packets. |
| State and accounting | Document/policy/journal/allocation/source axes traced. Two P1 and one P2 findings. Historical General Receipt without JV and pre-collection Extend/Transfer outcome remain open for owner classification and runtime acceptance. |
| Data/tenant readiness | Read-only database selection completed. No data correction or schema change performed. |
| UI and performance execution | Browser verification ran for selected workflows. The follow-up records passed, failed and pending cases. Query plans and performance measurements remain pending. |
| Documentation and source diff | Remediation updates the Backend Payment, Deposit and approval workspace owners, the affected test project, the three bilingual guide topics and this report. DTOs, routes and database schema are preserved. |
| Delegation | No subagents. Review kept the overlapping approval, journal and settlement evidence together. |

### Source conformance after remediation

| Concern | Canonical and source reference | Result |
| --- | --- | --- |
| Payment approval and reposting | BE15 financial document pattern (`InvoiceService.cs` explicit transaction), Payment lifecycle freeze and `PaymentService.DecideApprovalAsync` | Use the existing journal resolver and one document transaction. Only the previous persisted lines of the owned retained draft are eligible for retirement under the gate for that Payment. The write boundary still validates revision and authorization. |
| Deposit listing, filtering and report reads | BE09 filters, UI01 list, `CustomerDepositService.SearchDepositsAsync` and the Customer Deposits list's shared output readers | One source predicate feeds the due filter, balance and movement flag. The custody/date path is independent. No API, mapping, schema or permission catalogue changes. |
| Terminal voucher status | Master4 state-machine evidence, `DocumentApprovalSourceReader.Status` and `DocumentApprovalService` | Both types reuse the existing terminal financial document path. Prior decisions remain available. The native Receipt and Payment owners still enforce their own lifecycle operations. |

### Verification after remediation

| Check | Observed outcome |
| --- | --- |
| Baseline regression replay | The new tests were run using the pre-fix Business and DataAccess assemblies in a separate temporary output. Of 17 cases, 11 failed and 6 passed. Failures reproduced `ApprovalSourceChanged` on Payment re-approval, an available amount of 100 instead of zero for invalid Deposit sources, and a Voided source presenting an approval decision path and Approved display. |
| Backend build | Incremental `SiGma.ServerAPI.csproj` build succeeded with zero errors and zero warnings in the isolated output. The prior recompilation emitted existing warnings in other files. The standard Debug path is locked by a running API instance. |
| Scoped Backend tests | 35 passed, zero failed and zero skipped. The Payment fixture verifies Approve → Unapprove → Approve, one retained journal ID, two balanced new live lines, two archived old lines and three recorded decisions. The policy case also rejects an earlier version without posting or retiring the original lines. Deposit tests cover pending, rejected, approved/unposted, source-voided, deposit-voided, posted, partially consumed and fully refunded states. Approval tests cover source status, action flags, gate conflict and prior-history visibility for voided vouchers. |
| Provider and endpoint limits | The Payment and Deposit regression fixtures use EF InMemory. The transaction and application-lock boundaries were traced in source. Direct calls to the workflow Start and Decide commands require SQL Server and were checked in source. The verification runs did not include live endpoint/browser execution. |
| Angular source | Application `tsconfig.app.json` type check passed. ESLint passed for the three changed guide files. No feature template or UI contract changed. |
| Out-of-scope failure from wider test selection | The payable-cheque maturity test reached `AccountClassificationBankRoleMismatch` in its Banking fixture. The same failure was reproduced with the pre-change Debug test assembly. The final focused test filter covers the remediated paths and adjacent approval/allocation checks. |
| Data and schema | Read-only comparisons ran in the verified experimental tenant. No migration, data correction or schema write was needed for these fixes. |

Exact scoped commands, from the Sigma workspace for .NET and the Angular root for the last two commands.

```powershell
$projects = '-m:1', '-nodeReuse:false', '-p:BuildInParallel=false',
    '-p:BaseOutputPath=bin/PaymentReceiptReview/', '-p:UseSharedCompilation=false'
$filter = 'FullyQualifiedName~AccountingPartnerTests.Payment_posts_to_its_linked_party_group_and_can_post_again|FullyQualifiedName~CustomerDepositAvailabilityTests|FullyQualifiedName~DocumentApprovalInlineDecisionTests|FullyQualifiedName~DocumentApprovalNativeReversalTests|FullyQualifiedName~PurchasingApprovalRevisionTests|FullyQualifiedName~PaymentSupplierAllocationTests'
dotnet build 'SigmaBackend/SiGma.ServerAPI/SiGma.ServerAPI.csproj' --no-restore @projects --verbosity minimal
dotnet test 'SigmaBackend/tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj' --no-restore @projects --filter $filter --verbosity minimal --logger 'trx;LogFileName=payment-receipt-workflow.trx'
node_modules/.bin/tsc.cmd --noEmit -p tsconfig.app.json
node_modules/.bin/eslint.cmd src/app/modules/UserGuide/content/customer-deposits-topic.ts src/app/modules/UserGuide/content/payments-topic.ts src/app/modules/UserGuide/content/receipts-topic.ts
```

### Browser and SQL Server follow-up

#### Follow-up repair contract

| Finding | Owner | Acceptance |
| --- | --- | --- |
| APR-01 workspace grid | Approval source reader and its paged SQL projection, UI05 and Master4 | Project the existing void flag for the same financial source types that give void precedence in detail. An approved-then-voided Receipt or Payment displays Voided in the workspace list and details while retaining its original decision. One bounded page query, no per-row detail lookups. |
| QA-01 reason field | Shared document approval cycle, Approval Documents and UI09/UI13 Editor Dialog | Give both reason forms intrinsic content height using the existing action-dialog grid. Keep the reason label, validation, submission/close semantics and access boundary. Verify that the textarea can be hit-tested and focused. |

The browser used the local Angular development application and the authenticated experimental tenant 1007. SQL checks verified instance `sql5106` and catalog `db_a82a9c_sigmaoperations1`. The first run used the reviewed API build on port 7178. Follow-up after restart used the local Debug API. SQL evidence below comes from tenant-scoped reads.

| Scenario | Browser and database evidence | Result |
| --- | --- | --- |
| PAY-01 manual payment approval | Created and saved the QA-only AED 7.31 supplier advance `PAY-31` (Payment ID 51, branch 2, reference `QA-20261210-PAY-LIFECYCLE`). The browser showed Pending → Approved → Pending → Approved and three history entries. SQL showed no initial journal. First approval posted journal 205 with two live lines. Unapproval retained journal 205 and set `IsPosted=false`. Re-approval posted 205 again with two live lines, two archived lines and debit and credit of AED 7.31. | Passed for one-step manual approval. |
| Payment terminal void | Submitted Void for `PAY-31` from the browser. The first response showed a server error, and SQL still showed the record live. Retried once. SQL then showed the source and journal 205 both marked voided, with the preceding Approved decision, three native decisions, two live balanced lines retained and two archived lines. The Payments list shows Canceled and Approval Documents detail reads the source as Voided. | Passed for the terminal source and journal effects. The raw `IsPosted` flag is historical on a voided Payment journal. |
| DEP-01 pending collection and outputs | Deposit 3 (`CUSTOMERDEPOSIT-639325053922526191`), linked to pending Receipt 69 (`-0023`) and unposted journal 191, displayed face amount 100.00 and balance 0.00. The filtered Deposit Report and downloaded `CustomerDeposits.xlsx` showed the same values. A separate pending deposit, ID 16, showed 136.00 and 0.00 in the list. | Passed for the pending collection across list, report and Excel. |
| DEP-01 Due To Return | With the filter applied, pending Deposit 3 returned zero rows. The source date was 2026-12-10 with seven expiry days, so this browser case also fails the date requirement. Opening balance Deposit 17 had zero expiry days and posted journal 204. After a retry, the browser returned one row with 60.00 face amount and 60.00 available. | Positive case passed. The pending case matched the expected result, with source isolation covered by the scoped regression test and source predicate. |
| Receipt approval and deposit funding | The receipt editor showed `-0023` as Pending and offered manual approval. The approval request displayed `The saved journal no longer matches the receipt or its configured accounts. Review the draft before approval.` A subsequent SQL read confirmed Pending, unposted journal 191 and no deposit usage. | Guard observed. That fixture could not demonstrate a successful activation or subsequent use/refund. |
| APR-01 workflow detail | Approval Documents showed `Source status: Voided` for Receipt `-0005` and Payment `PAY-31`. With policy disabled, Payment showed `Not started` and no decision action. A first read on the separate old Payment `PAY-6` returned HTTP 500 on its inbox detail endpoint. SQL confirmed no live Receipt or Payment policy settings and no approval workflow runs for these sampled records. | Terminal detail verified. The native Payment history was verified separately in the voucher dialog. Configured Start/Decide requests remain pending in the browser. |
| APR-01 approval document grid | The first browser run showed voided Payment `PAY-6` as Approved. The list had projected the native decision without the void flag. Detail already gave the void flag precedence. | The follow-up repair uses the same void precedence in the page and detail. |
| Browser finding QA-01 | The first run showed an empty Payment UnApprove dialog even though the accessibility tree contained `Reason*`. Setting the value through that element enabled the action, and the submitted reason appeared in history. The full-editor flex form was clipped in the content-sized dialog. | The follow-up repair uses the shared action form grid. |
| Approval policy | SQL returned no active Receipt or Payment policy setting for tenant 1007. | The configured multi-step browser path remains pending. Scoped automated policy checks are recorded above. |
| Experimental data | Created one labeled QA Payment, recorded three approval decisions, and voided that Payment and its retained journal. Receipt 69, the opening balance deposit and historical samples were read or rejected by existing guards. Receipt 6 was already voided while its historical journal 57 was still posted and unvoided. | The QA fixture is retained in terminal state for traceability. The historical Receipt/journal discrepancy requires classification before correction. |

#### Follow-up verification on 2026-12-10

| Check | Evidence | Result |
| --- | --- | --- |
| APR-01 source status | The paged EF projection and source reader use the same set of void-capable financial sources. The scoped .NET tests covered approved and approved-then-voided Receipt and Payment rows. On experimental SQL Server, the revised page query and details both returned `Voided` for `PAY-31`, whose stored approval decision remains Approved. | Passed in the .NET regression tests and against SQL Server. |
| QA-01 UnApprove reason | Chrome Headless rendered the source Payment dialog with the application stylesheet. The test measured positive textarea height, hit-tested its centre and verified focus. Both the native history dialog and Approval Documents stage dialog use the action form grid. The scoped suites cover required input, saving, decision history and access changes. | 23 of 23 Chrome Headless tests passed across the two approval suites. |
| Live workspace session | The experimental tenant session stopped at `Could not load your current access. Retry without signing out.` after a save attempt. A tenant-scoped SQL read found no committed Payment policy from that attempt. A later retry opened Approval Documents. Selecting Payments and searching for `PAY-31` produced `An unexpected server error occurred. Please try again.` The tenant error log recorded a SQL command timeout (SQL error -2) in `DocumentApproval.InboxDocuments` during the retry. | Signed-in browser acceptance remains pending. Chrome Headless verified the reason form, and the SQL Server service runs verified the data paths below. |
| APR-01 two-stage Payment workflow | Created `PAY-32` with AED 7.32 under a temporary two-stage policy. An attempt to approve stage 2 first was rejected. Stage 1 exposed stage 2, left the native source Pending with no journal, and kept the native gate closed. Stage 2 completed the workflow and opened the gate for the matching version. The separate native approval moved the Payment to Approved and posted balanced JV 210 with two live lines and AED 7.32 on each side. | Passed through Sigma services on experimental SQL Server. The service harness supplied the approval actor and branch context. Policy, document and journals were rolled back. |
| DEP-01 use and refund | In one rolled-back SQL Server transaction, a posted AED 50 opening balance created Deposit 19 for a customer with an eligible invoice. A use of AED 30 kept it `InHold` with AED 20 available, created approved Receipt 82 and posted JV 208. Allocation reduced `INV-58` due from AED 525 to AED 495. A refund of AED 21 was rejected. The refund of AED 20 recorded refund 1, posted JV 209 with AED 20 debit to the original liability and AED 20 credit, and left the deposit `Refunded` with zero available. A repeat refund was rejected. | Passed through Sigma services against the experimental SQL Server. The funding source was a posted opening balance. The browser-observed guard on older Receipt 69 remains a separate case. |

After rollback, a fresh SQL Server connection confirmed zero rows for the test Payment and workflow, opening balance and deposit, usage and refund, journals 208–210, and active Payment policy. The scoped verification passed 18 .NET regression tests, 23 Chrome Headless tests and two SQL Server scenarios. Angular application type-check, changed-file lint and recipe drift checks passed. Remaining acceptance covers the signed-in browser paths, denied branch and target access, a closed period, competing settlement capacity, and responsive checks outside the scenarios above.

#### Use Deposit dialog visibility on 2026-12-11

| Concern | Owning reference | Verification |
| --- | --- | --- |
| Blank action body | UI screen 09 and UI13. The Workshop close-job reference uses the shared Editor Dialog with a body that sizes to its contents. | The deposit dialog used the full editor scroll class with a zero flex basis and a utility class absent from the loaded styles. In Chrome Headless, an eligible invoice loaded and the amount input existed, but the centre of that input did not hit the field. Using the existing Sigma flex-fill utility preserves one scroll owner and restores content height. |
| Eligible and empty invoice responses | UI22 and the existing Customer Deposits cycle contract | After the repair, Chrome Headless verified that the amount field is visible and interactive with an eligible invoice, and that a successful empty response visibly explains the absence of eligible invoices. The action suite passed 14 tests. The Angular application type-check and changed-file lint passed. |

#### Use Deposit allocation layout on 2026-12-11

| Concern | Owner and reference | Implementation |
| --- | --- | --- |
| Layout and page behaviour | UI13 Document Allocation dialog, UI14 line amounts, Payment Supplier Allocation and Receipt Remaining Allocation | The deposit action adopts the same shared editor shell, summary totals, editable collection table, sticky header, bounded table scroll, and fixed footer. Empty results use the compact dialog and visible balance. |
| Allocation and validation | Existing Customer Deposits cycle contract and atomic Use service | Allocate Now records one exact decimal amount per eligible voucher journal. The UI shows the total, projected deposit balance, and projected due on each invoice. It blocks saves for amounts above the invoice due or deposit balance. Reloaded drafts show ineligible edited rows so operators can clear them. The existing payload carries one deposit-use total and the matching per-invoice rows. |
| Deposit details above the table | Owner screenshot and UI13 document header | Show the deposit number in the dialog subtitle. Display use date, customer, agreement number, original amount, amount already applied to invoices, currency and available balance above the table. The Use context returns amount and actual usage as decimal text. Prior refunds affect availability through the existing balance calculation. |
| Compact allocation rows | Owner request on 11 December 2026 and shared Field Error | Valid rows have no hidden validation spacer. An invalid row grows to show its accessible error inside the Allocate Now cell and returns to its original height after correction. |

#### Retained deposit test records on 2026-12-11

The checked experimental SQL Server catalog is `db_a82a9c_sigmaoperations1`, tenant 1007. The register read reconciled 26 newly labelled rows with references beginning `QA-DEPOSIT-20261211-`. The scenario runners used the normal Sigma service commands and the audit interceptor. Card actions used labelled test receipt evidence. The expired card scenario set the expiry back on its own test row after registering the authorization through the source service.

| Deposit ID | Customer / branch | Evidence for action review |
| --- | --- | --- |
| 27, 33, 30 | Farah El-Sisi / 60, Adel Zaki / 2, Farah El-Sisi / 60 | Posted cash, bank transfer and debit card deposits, each AED 100 available. The use context returned `INV-58`, `INV-59`, `INV-60` for Farah and a posted Limousine invoice for Adel. |
| 26, 28, 29 | Farah / 60 | Draft receipt with zero availability and Edit/Delete available, posted cash due for return with AED 100 available, and voided source receipt with zero availability. Deposit 29 still presents Edit, Extend and Transfer flags in the register. |
| 22, 25, 41 | Farah / 60 | Deposit 22 used AED 30 and refunded AED 70. Deposit 25 used the full AED 100 and settled. Deposit 41 used AED 15 against `INV-58` and AED 25 against `INV-59` in one write, leaving AED 60. SQL confirmed one usage receipt 101, posted JV 232 and two allocation rows for AED 40 total. |
| 31, 23, 37, 38 | Farah / 60 | Pending, cleared, bounced and resubmitted collection cheques. Only cleared deposit 23 exposes Use/Refund and has AED 100 available. |
| 32, 24, 45 | Farah / 60 or 3 | Held guarantee cheque, returned guarantee cheque, and held guarantee whose transfer to voided agreement 117 was rejected. Available balances are zero. A valid same-branch target is still needed for a successful guarantee transfer. |
| 20, 39, 42, 44 | Farah / 60 | Renewed card authorization, capture-ready authorization with approved Receipt 99, captured authorization linked to Receipt 102, and expired authorization. Captured and expired rows expose no movement actions. Deposit 35 is an additional held authorization from an earlier rejected capture attempt. |
| 34 | Farah / 3 | Hold extended to 20 days and the existing cash deposit was transferred from agreement 116 to 115. The original posted receipt and journal were retained. |

Use Deposit 27 for a fresh allocation test and Deposit 41 for a partially used deposit. Clear the date range if the target record is filtered out. Signed-in browser verification could not proceed because the computer-use surface could not verify the current browser URL.

The final Chrome Headless action suite passed 17 tests. It covered per-invoice and aggregate limits, preserving a draft across a stale target, visible controls and empty feedback, details positioned above the table, and compact rows that grow only for active errors. The SQL Server service read confirmed Deposit 41 returns Farah El-Sisi, agreement `RENTALAGREEMENT-639315541995282242`, AED 100 original, AED 40 used, AED 60 available, and JSON decimal text for all three amounts. A separate SQL read confirmed allocations of AED 15 and AED 25 to the two distinct invoice journals and 26 retained labelled rows in the register.

Suggested commit messages for this follow-up.

- Angular `fix(deposits): adopt allocation layout and show deposit details`.
- Backend `feat(deposits): expose use dialog deposit details`.
- Documentation `docs(review): record deposit allocation and test data`.

#### Use Deposit opening and dialog width

| Concern | Owner and reference | Correction |
| --- | --- | --- |
| Initial width | UI13 Document Allocation dialog, shared Editor Dialog | Open Use Deposit at the allocation width from the first render. The shared viewport limits continue to constrain narrow screens. |
| Read dependency and loading | UI22 and Master5 performance evidence | Use the dedicated deposit allocation read as the opening dependency. It already includes the record identity, summary, balance, and eligible rows. Keep the existing context and write grants and the local loader, stale-response guard and retry. |
| Invoice round trips | Master5 and the existing deposit allocation service | Concatenate the five eligible invoice projections in SQL before materializing the rows. Each branch keeps its existing tenant, branch, document type, journal and currency predicates. The existing receivable-line eligibility and live allocation totals still determine the displayed and permitted amounts. |

| Experimental service read | Before | After |
| --- | --- | --- |
| Deposit 27, first read including provider initialization | 20 SQL reads, 24.05 s | 16 SQL reads, 21.95 s |
| Deposit 33 after initialization | 19 SQL reads, 4.31 s | 15 SQL reads, 3.49 s |
| Deposit 27 repeated in the same scope | 16 SQL reads, 3.49 s | 12 SQL reads, 2.86 s |

The same fixtures and execution order on SQL Server returned the same invoice identities, types, dues and AED 100 available in both runs. Each timing is one direct service sample. The measured service times exclude browser and HTTP overhead. The Chrome Headless component suite reproduced the original 640 px start and a stalled allocation when the general context request stayed open. After correction, the suite passed all 18 tests and showed the 1,200 px width setting immediately, one Use Context request and an enabled dialog after that request completes. The shared dialog limits the actual width to the available viewport.

The Angular development build, scoped backend build and changed-file ESLint passed. A SQL Server write check allocated AED 1.23 and AED 2.22 to two selected invoices and verified both dues and the deposit balance. The test transaction was rolled back. An independent read confirmed Deposit 27 still shows zero used with zero test usage rows. Signed-in application timing remains pending.

Suggested commit messages are `fix(deposits): open allocation at full width from one context read` for Angular, `perf(deposits): combine eligible invoice queries` for the backend, and `docs(review): record deposit opening measurements` for documentation.

Suggested commit messages.

- Backend `fix(vouchers): reconcile payment reapproval, deposit availability and voided approval state`.
- Angular `docs(vouchers): explain reposting, voided status and deposit availability`.
- Documentation `docs(review): reconcile receipts and payments workflow fixes`.
