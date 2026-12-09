# Current reviews and contracts

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | no |
| Compacted | 2026-11-19 |

A short routing index. Do not read history for every task; read only the
requested feature's files. One feature's record does not define a general rule
for other screens, and a frozen contract proves a decision, not its completion.

## Finding a feature's files

Search by name instead of reading this index. File names are upper snake case,
with the artifact type after the feature name:

```text
reviews/**/<FEATURE>_*.md
```

| Artifact | Name ending |
|---|---|
| Current state (read first) | `_CURRENT_STATE.md` |
| Review and reconciliation | `_FEATURE_REVIEW.md` or `_FULL_STACK_REVIEW.md` |
| Frozen contract | `_CONTRACT_FREEZE.md` |
| Plan | `_MAINTENANCE_EVOLUTION_PLAN.md` |
| Separate reconciliation | `_FINAL_RECONCILIATION.md` or `_RECONCILIATION.md` |

When a current-state file exists, read it first, then open only the needed
section of the full review by searching for its heading.

Multi-part features live in subfolders:

```text
Accounts/ Authorization/ Customers/ Fleet/ Lease/ Rental/ Workshop/ Transportation/
```

- Pending decisions: [Deferred](Deferred/README.md); a listed item grants no implementation authority.
- Finished evidence: [Archive](Archive/README.md).
- Full narrative index up to 2026-11-19: [INDEX_HISTORY.md](INDEX_HISTORY.md), history only.
- Documentation entry: [README](<F:/My Work/Shaban Documents/Shaban/sigma-erp/README.md>).

## Recent work

Newest first. Details and exact status live in the linked file.

| Work | Main file |
|---|---|
| Journals and Adjustments from entry through posting and reversal | [Full-stack review](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md) |
| Data entry correction requests and models, from registration through closure | [Full-stack review and remediation](DATA_ENTRY_CORRECTIONS_FULL_STACK_REVIEW.md) |
| Subscription portal, SubscriptionAPI and SecurityAPI comprehensive review | [Full-stack review](SUBSCRIPTION_SECURITY_COMPREHENSIVE_FULL_STACK_REVIEW.md) |
| Support menu from entry through request closure | [Remediation and verification](Support/SUPPORT_MENU_FINAL_RECONCILIATION.md) · [Full-stack review](Support/SUPPORT_MENU_FULL_STACK_REVIEW.md) |
| Branch administration, working selection and access | [Full-stack review](CURRENT_BRANCH_FULL_STACK_REVIEW.md) |
| Reports menu from data entry through financial close | [Corrections and verification](REPORTS_MENU_ENTRY_TO_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md) · [Full review](REPORTS_MENU_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) |
| Administration menu from data entry to closure | [Workflow, findings and stored-data evidence](ADMINISTRATIONS_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) |
| Assets menu from entry through financial close | [Posting, report reconciliation and stored-data evidence](ASSETS_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) |
| Accounts menu from entry through financial close | [Corrections and verification](Accounts/ACCOUNTS_ENTRY_TO_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md) |
| Loan menu from financed bill entry through settlement | [Review findings, closure rules and stored evidence](LOAN_FEATURE_REVIEW.md#entry-to-close-review--2026-12-06) |
| Banking menu from data entry through month close | [Corrections and verification](BANKING_ENTRY_TO_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md) |
| HRM menu from data entry through financial close | [Review and stored-data evidence](HRM_CURRENT_FEATURE_REVIEW.md#stored-data-and-implementation-coverage) |
| Stock menu from data entry to close | [Operational cycle, reports and close findings](STOCK_MENU_FULL_STACK_REVIEW.md) |
| Workshop menu from data entry to closure | [Workflow, financial handoffs and open findings](Workshop/WORKSHOP_MENU_FULL_STACK_REVIEW.md) |
| Movements menu and unified movement log | [Menu review and verification](Movements/MOVEMENTS_MENU_FULL_STACK_REVIEW.md) |
| Fleet sidebar menu and operational workflows | [Review and implementation reconciliation](Fleet/FLEET_MENU_FULL_STACK_REVIEW.md) |
| Sales menu from data entry to financial close | [End-to-end review and corrective implementation](SALES_MENU_END_TO_END_FULL_STACK_REVIEW.md#authorized-corrective-implementation-reconciliation--2026-12-06) |
| Transportation from agreement and trip sheet to invoice posting | [End-to-end review](TRANSPORTATION_MODULE_FULL_STACK_REVIEW.md) · [Current state](TRANSPORTATION_MODULE_CURRENT_STATE.md) |
| Rental excess kilometres from delivery to invoice creation | [End-to-end review](EXCESS_KMS_INVOICE_FULL_STACK_REVIEW.md) |
| Limousine from booking to invoice approval and revenue reporting | [End-to-end review](LIMOUSINE_FEATURE_REVIEW.md) · [Current state](LIMOUSINE_CURRENT_STATE.md) |
| Long-term lease from inquiry to settlement | [Entry-to-close review](Lease/LEASE_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) · [December 4 review](Lease/LEASE_END_TO_END_FULL_STACK_REVIEW.md) · [Lease current state](LEASE_CURRENT_STATE.md) · [Quotation current state](LEASE_QUOTATION_CURRENT_STATE.md) |
| Car rental from data entry to invoice | [End-to-end review](Rental/RENTAL_TO_INVOICE_FULL_STACK_REVIEW.md) · [Rental current state](RENTAL_CURRENT_STATE.md) · [Invoice current state](RENTAL_INVOICE_CURRENT_STATE.md) |
| Rental menu from entry through operational and financial close | [Workflow, findings and acceptance cases](Rental/RENTAL_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) |
| Standalone Miscellaneous invoice against Speed | [Review and matching plan](MISCELLANEOUS_INVOICE_MAINTENANCE_EVOLUTION_PLAN.md) |
| Unified customer invoice approval | [Review](UNIFIED_INVOICE_APPROVAL_FEATURE_REVIEW.md) |
| Suppliers corrections and experimental groups | [Current state](SUPPLIERS_CURRENT_STATE.md) · [Reconciliation](SUPPLIERS_CONFIRMED_FIXES_FINAL_RECONCILIATION.md) · [Review](SUPPLIERS_DOCUMENTATION_REVIEW_FULL_STACK_REVIEW.md) |
| Purchasing and Suppliers cycle | [Current state](PURCHASING_SUPPLIERS_CURRENT_STATE.md) · [End-to-end review](PURCHASING_SUPPLIERS_FULL_STACK_REVIEW.md#2026-12-07-end-to-end-review) |
| Staff module full-stack review | [Review](STAFF_MODULE_FULL_STACK_REVIEW.md) |
| Rental sidebar, financial impact and settlement | [First delivery](Rental/RENTAL_SETTLEMENT_FIRST_DELIVERY_CONTRACT_FREEZE.md) · [Plan](Rental/RENTAL_SETTLEMENT_MAINTENANCE_EVOLUTION_PLAN.md) · [Review](Rental/RENTAL_SIDEBAR_FINANCIAL_IMPACT_ANALYSIS.md) |
| Broker settings | [Contract and reconciliation](BROKER_SETTINGS_SCREEN_CONTRACT_FREEZE.md) |

## Maintaining this index

- When work finishes, add one row at the top of Recent work: the work name and its main file link only, in English.
- Details, status and pending verification belong in the review file, not here.
- Keep at most thirty rows; drop the oldest — their files stay findable by name.
- `Check-BookReferences.ps1` enforces this file's size budget.
