# Payments and Receipts full-stack review — 2026-12-11

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Review date | 2026-12-11 |
| Scope | Tier L, source-read-only review of Receipt and Payment from route/list and editor through validation, journal posting, approval, void, allocation, reports/exports and direct source-owned boundaries |
| Source baseline | Current shared workspace source, including pre-existing working-tree changes. Scoped backend source and focused regression tests were changed for the confirmed findings. |
| Prior artifact | `reviews/RECEIPTS_AND_PAYMENTS_FULL_STACK_REVIEW.md` remains historical and was not rewritten. |

## Opening plan and selected shapes

The review follows the Master1 journey from list entry and first input through saved draft, approval, effective journal, settlement, reversal/void and terminal history. It covers `/Receipt`, `/Payment`, their routed financial-document editors, row actions, approval/log/journal dialogs, receivable and supplier allocation dialogs, report/export readers, and directly related source-owned PDC, deposit, card, payroll and bill gates. A generic Deposit register review is used only where it consumes Receipt posting or settlement state.

The selected UI shapes are UI01 routed list, UI08 financial document and UI09 action dialog. The selected backend shapes are BE09 filtered list/read and BE15 master-detail with financial effect. The cross-cutting owners are UI02/04/06/07/13/14/19/22/23/25/26/27/28/29, BE03/06/07/08/09/15/18 and Master4 state-machine and access decisions.

Reference sequence applied: active Master/UI/backend books, the Speed Analysis Guide dated 2026-10-27 and its dated voucher code cycle dated 2026-10-28, then pinned Odoo payment guidance dated 2026-11-02 for comparative domain terminology. Speed establishes separate voucher, approval, allocation and settlement surfaces. It does not establish Sigma server guards. Odoo is comparative evidence only. No new screenshot evidence was supplied.

## Coverage handoff

| Journey / screen | Source coverage | Result |
|---|---|---|
| Entry, route, permissions and list bootstrap | Angular routes, list services/components, controller and permission prerequisites | Core route and list flow traced. Payment action prerequisites require remediation. Receipt keeps the documented historical register lookup. |
| Search, filters, count, page, sort and grid projection | Receipt/Payment `Read.cs`, base `Service.cs`, list models and filter forms | Reviewed API field policy traced. Remediation covers the stock-purchase key, omitted paging, payroll void status and trimmed agreement text. |
| Create, edit, view and delete draft | UI08 details, Add/Update DTOs, service validation and transaction owners | Match for the reviewed ordinary paths. Source-owned Payroll, PDC, Bill and deposit paths keep their own writers. |
| Approval, reject, unapprove, void and journal | Approval services, action flags, journal resolver and state readers | Partial. General Receipt net posting and Receipt approval provenance have findings. Existing Payment re-approval transaction matches the frozen repair contract. |
| Receivable and supplier settlement | Receipt remaining/charge allocation, Payment supplier allocation, journal allocation and locks | The historical allocation viewer is read-only. Remediation covers its labeling and the legacy allocation read. Posted allocation writes otherwise revalidate capacity and lock. |
| Reports, print and Excel | Shared list output readers, voucher preview, allocation exports and guide routes | Source path traced. Runtime visual and output parity remain pending. Allocation export date formatting is pending owner verification. |
| Source-owned PDC, deposits, cards, payroll and bills | Direct guards and source links used by Receipt/Payment | Boundaries are preserved. PDC bounce and Payroll void remain source-owned paths and were not rewritten. |

## Findings

### P1 REC-01 — Fixed

General Receipt posting now accepts one-sided debit or credit lines, calculates the document net as total credit minus total debit, requires a positive net, and keeps the existing journal balance and exact-money checks. Focused regression coverage was added for mixed one-sided lines and invalid non-positive nets.

### P1 PAY-01 — Fixed

Payment Update, Delete, ManageApproval and Void now require `Payment.View` alongside the action grant. The saved-document action boundary matches the access contract.

### P1 PAY-02 — Fixed

Payment Create and Update now require the shared editor grants for Branch, Customer, Supplier, PaymentMethod and Currency financial policy. Posting account and Job grants remain conditional on the submitted lines. Customer payment validation reuses the branch-visible Customer policy at the write boundary.

### P1 REC-02 — Fixed

`Receipt.GetAllocations` now requires `Receipt.View` and `Receipt.Receivables`. The legacy read counts only approved, posted, approved-journal, non-void receipt settlements, so drafts and terminal rows do not consume effective capacity.

### P2 REC-03 — Fixed

Receipt approval context now combines the structural journal check with the unique journal-source ownership check used by action flags. Shared or ambiguous journal identities are reported as unproven and remain blocked.

### P2 PAY-04 — Fixed

Payment list entry points default omitted paging to page 1 with page size 10. The dedicated `isVoided` filter and grid field use the same payroll-owned void state as the returned rows before count and paging.

### REC-04 and REC-05/PAY-05 — Preserved by contract

Voided allocation candidates stay outside new settlement writes. Historical allocation details remain readable. Receipt register party lookup stays branchless for historical search, and Payment method lookup retains configured historical methods while editor eligibility remains payment-specific.

### PAY-03 — Fixed

The Payment list allow-list now includes the emitted `stockPurchaseOnly` direct filter. Existing global request validation remains the owner for unsupported direct, grid and sort fields.

### P3 REC-06 — Fixed

Receipt `agreementNo` input is trimmed before the count, page and output query.
## Confirmed matches and decisions

- Receipt and Payment Add/Update/Delete draft writes use the owning transaction and settlement/unique-write locks. The scoped backend fixes preserve those owners.
- Payment approval and re-approval rebuild the retained generated journal under one transaction, preserves the journal identity, revalidates retained lines and blocks source-owned Bill, Payroll, cash-deposit and live allocation paths.
- Receipt approval, rejection, unapproval, void, period checks, source/journal provenance and downstream locks follow the frozen lifecycle boundaries. REC-01 and REC-03 are fixed in the scoped source changes.
- Payment supplier allocation rechecks access, branch, supplier, currency, payable account, target capacity and pending debit-note holds under the allocation lock. It writes settlement links without changing posted journals.
- Foreign Receipt and Payment approval/allocation remain fail-closed under the current currency contracts. PDC bounce, Payroll void, Bill down-payment/installment and deposit capture/refund remain source-owned integrations.
- Angular lists and editors use shared `DataTable`, `EditorDialog`, `DocumentApprovalCycle`, `FieldError`, exact-money and loading/request-cancellation owners. No competing wrapper or new extraction qualified.
- The existing override inventory remains 37 service overrides and 3 controller overrides from the historical review. This round made no change to that inventory.
- Receipt and Payment translations, route wiring and in-app guide routes were traced. Interactive visual, RTL, responsive and guide acceptance remain pending.
- AutoMapper and projection decision: retain the current typed Receipt and Payment projections and explicit action-flag materializers. The findings concern access, state and filter semantics, not a justified mapping replacement.
- Domain-calculation decision: retain server-owned exact-money, journal, allocation and currency policies. REC-01 is the confirmed exception where the General Receipt input validator contradicts its approved net-line contract.
- Migration decision: no schema migration or backfill is proposed or applied by this source review. The open items are application-contract and validation corrections.

## In-app guide and owner verification

The affected guide topics are `SiGmaAngularFrontEnd/src/app/modules/UserGuide/content/receipts-topic.ts`, `payments-topic.ts` and `customer-deposits-topic.ts`, routed through `/UserGuide/vouchers-cash`. Source coverage was traced. Bilingual wording and live navigation still require owner verification after any remediation.

## Data readiness and correction

A read-only query was executed against the verified development target `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`, tenant 1007. No data was changed. The 11 December tenant-scoped read counted 54 Receipts (24 live Approved, 26 Pending and four voided Approved) and 40 Payments (seven live Approved, seven Pending, two voided Approved and 24 without a native decision). Earlier 33/39 counts belong to the preceding audit. General Receipt 1, branch 4, had AED 4 with no journal or approval log. Of the 24 Payments without a native decision, 12 had a live payroll link and posted journal, two had a live installment link and posted journal, and ten had no posted journal. Receipt 101 had AED 40 settled against two journals for 15 and 25. Supplier Payment 30 had a balanced AED 1,000 journal. These rows require owner classification and a clean-start fixture for ordinary approval, retained-journal re-approval, net general receipt lines and access tests. No compatibility path should be added for experimental rows.

## Performance, output and runtime boundary

The source trace found bounded normal Angular list requests, batched action flags and bounded allocation candidate reads. The reviewed `ReviewedListFields` owner rejects unsupported direct and grid filter keys. Payment omitted paging is now bounded at the service entry point. No measured view/create/edit/delete timings, SQL execution plans or index proposal are claimed. Allocation export date formatting and report/Excel parity require owner runtime evidence. Browser automation, responsive/RTL inspection and application verification were not run because the request was a source review and browser verification was not explicitly requested.

## Verification performed

| Check | Outcome |
|---|---|
| Sigma workflow and skill entry points | Read `AGENTS.md`, `SIGMA_WORKFLOW_RULES.md`, `sigma-screen-refactor/SKILL.md`, routed canonical blocks and applicable generated packets |
| Packet drift | `Generate-SigmaRecipes.ps1 -Check` passed for PLAN-00 and PHASE-00 through PHASE-06 |
| ServerAPI build | `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore -m:1 -p:BuildInParallel=false -p:OutputPath=bin\remed-build\ -p:UseSharedCompilation=false --verbosity minimal` passed with 0 errors and 13 existing warnings |
| Targeted tests | The requested focused test filter reached test-project compilation but was blocked by the pre-existing `RequiredExecutionBranchMigrationTests.cs` reference to missing `updateauth`. The new test-file compile errors were corrected before this result was recorded. No test result is claimed. |
| Source checks | Scoped diff inspection completed. `git diff --check` reports existing CRLF/trailing-whitespace warnings in the shared authorization file. |
| Runtime boundary | Browser, responsive/RTL, live output parity, timing/SQL plans and application verification remain pending. No database write, migration, commit, push or deployment was performed. |
## Required owner decisions and follow-up checks

1. Run owner browser checks for create, edit, approval, rejection, unapproval, void, historical allocation, access loss, mixed currency, responsive/RTL, output and guide scenarios.
2. Restore or otherwise resolve the pre-existing migration test fixture that references `updateauth`, then rerun the focused Payment and Receipt tests.
3. Classify the legacy experimental rows before any data correction. Do not add compatibility paths for them.
## Files changed

- `reviews/PAYMENTS_AND_RECEIPTS_CURRENT_STATE.md` — updated current-state summary.
- `reviews/PAYMENTS_AND_RECEIPTS_20261211_FULL_STACK_REVIEW.md` — updated findings and verification status.
- Backend source — scoped Payment permission, branch-write scope, list paging/filter status, Receipt net posting, allocation capacity, approval provenance and agreement filter fixes.
- Backend tests — focused PermissionPrerequisite, PaymentList, PaymentWriteScope and ReceiptBackendRemediation coverage.
- No frontend source, configuration, migration, generated packet or database row was changed for this slice.
## Suggested commit messages

- Documentation: `docs(review): audit payments and receipts end to end`
- Backend follow-up: `fix(receipts-payments): align lifecycle, access and bounded reads`
- Frontend follow-up: `fix(receipts-payments): align filters and terminal actions`

The backend and frontend subjects are suggestions only. No commit, push or deployment was performed.

## Agent utilization

Three bounded read-only subagents were used after initial discovery and packet drift verification. The Payment backend, Receipt backend and Angular UI workstreams had separate file ownership and returned source evidence. Root retained scope, reference selection, data reads, contract decisions, integration and report ownership. Delegation reduced wall-clock time for independent layer audits and introduced no source changes.

## Prohibited actions

The Sigma MCP server, Graphify, full-solution scans, production/out-of-project databases, browser automation, migrations, commits and deployments were not run. The verified experimental database was read only. A scoped ServerAPI build was run. The focused test project remains blocked by the pre-existing missing `updateauth` migration type.

## Remediation contract, 2026-12-11

| Concern | Governing source and frozen change |
|---|---|
| Receipt posting | Receipt domain freeze, General Receipt posting lines, BE15 and existing UI14 ledger editor. Honor one positive side per row and a positive net credit, with the collecting debit balancing the entry. Preserve currency, tenant, account, amount and source guards. |
| Receipt reads | Keep the legacy read shape, require its own grant plus Receipt.View and Receipt.Receivables, and count only effective approved settlements. Approval provenance and flags use the same unique journal ownership check. Trim agreement text. Keep access to historical allocation details, and keep terminal rows outside financial writes. |
| Payment access | Payment access freeze and UI26/BE08, Payment controller and permission prerequisites. Pair View with saved-document actions and Update. Validate editor grants and selected references against their authorized scope using the existing policy owners. |
| Payment list | Payment list freeze, BE07/09 and existing API list request policy. Enforce supported direct/grid query keys and bounded paging on normal list entry points. Preserve owned source status through filtering and output. |
| Register choices | Receipt domain freeze, historical cross-branch register clause, and Payment list configured method lookup. Preserve search of saved historical documents. Distinguish a historical allocation view from a mutable action. |
| Schema and verification | Application changes only. Scoped API and Angular builds, affected tests, changed-file lint and per-repository diff checks. |


