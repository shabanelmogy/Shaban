# Current reviews and contracts

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | no |
| Compacted | 2026-12-14 |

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

Open the feature's current state first, including a module summary for work
filed under another name. Follow only the contract and review sections needed.
Without a summary, list headings and read the relevant sections.
For older entries see [earlier links](Archive/README.md#earlier-index-links).

Multi-part features live in subfolders:

```text
Accounts/ Authorization/ Customers/ Fleet/ Lease/ Rental/ Workshop/ Transportation/
```

- Pending decisions: [Deferred](Deferred/README.md); a listed item grants no implementation authority.
- Finished evidence: [Archive](Archive/README.md).
- Full narrative index up to 2026-11-19: [INDEX_HISTORY.md](INDEX_HISTORY.md), history only.
- Documentation entry: [README](../../README.md).
- Full System Audit & Quality Assurance: [Master plan, screen and settings inventories, dependencies and reset coverage](SystemAudit/FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Start checklist](SystemAudit/EXECUTION_READINESS.md) · [Phase zero results](SystemAudit/PHASE_ZERO_AUDIT_RESULTS.md) · [Phase one voucher results](SystemAudit/PHASE_ONE_VOUCHER_AUDIT_RESULTS.md) · [Phase two billing results](SystemAudit/PHASE_TWO_BILLING_AUDIT_RESULTS.md) · [Progress dashboard](SystemAudit/QA_PROGRESS_DASHBOARD.md) · [Impact index](SystemAudit/CROSS_SCREEN_IMPACT_REGISTER.md#root-traces) · [Reverse lookup](SystemAudit/CROSS_SCREEN_IMPACT_REGISTER.md#reverse) · [Execution tracker](SystemAudit/QA_EXECUTION_TRACKER.md) · [200 root variants](SystemAudit/QA_EXECUTION_TRACKER.md#variants) · [Defects](SystemAudit/DEFECT_REGISTER.md) · [Acceptance](SystemAudit/QA_ACCEPTANCE_CRITERIA.md).

## Recent work

Newest first. Details and exact status live in the linked file.

| Work | Main file |
|---|---|
| Document approvals and unified invoice posting | [Current state](ERP_APPROVAL_CURRENT_STATE.md) |
| Documentation, review routing and packet checks | [Current state](SIGMA_DOCUMENTATION_SYSTEM_CURRENT_STATE.md) |
| Journals and Adjustments from entry through posting and reversal | [Full-stack review](JOURNALS_AND_ADJUSTMENTS_FULL_STACK_REVIEW.md) |
| Journal vouchers, approvals and settlement | [Current state and December 13 review](JVS_CURRENT_STATE.md) |
| Data entry correction requests and models, from registration through closure | [Full-stack review and remediation](DATA_ENTRY_CORRECTIONS_FULL_STACK_REVIEW.md) |
| Subscription portal, SubscriptionAPI and SecurityAPI comprehensive review | [Current state](SUBSCRIPTION_PLATFORM_CURRENT_STATE.md) |
| Support menu from entry through request closure | [Reconciliation and full review](Support/SUPPORT_MENU_FINAL_RECONCILIATION.md) |
| Branch administration, working selection and access | [Current state](Authorization/USER_BRANCH_ACCESS_CURRENT_STATE.md) |
| Reports menu from data entry through financial close | [Current state](REPORTS_MENU_ENTRY_TO_CLOSE_CURRENT_STATE.md) |
| Administration menu from data entry to closure | [Current state](ADMINISTRATIONS_CURRENT_STATE.md) |
| Assets menu from entry through financial close | [Posting, report reconciliation and stored-data evidence](ASSETS_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) |
| Accounts menu from entry through financial close | [Corrections and verification](Accounts/ACCOUNTS_ENTRY_TO_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md) |
| Loan menu from financed bill entry through settlement | [Review findings, closure rules and stored evidence](LOAN_FEATURE_REVIEW.md#entry-to-close-review--2026-12-06) |
| Banking menu from data entry through month close | [Corrections and verification](BANKING_ENTRY_TO_CLOSE_CORRECTIONS_FINAL_RECONCILIATION.md) |
| HRM menu from data entry through financial close | [Current state](HRM_CURRENT_STATE.md) |
| Stock menu from data entry to close | [Current state](STOCK_REPORTS_CURRENT_STATE.md) |
| Workshop menu from data entry to closure | [Current state](WORKSHOP_CURRENT_STATE.md) |
| Movements menu and unified movement log | [Current state](MOVEMENTS_LOG_CURRENT_STATE.md) |
| Fleet sidebar menu and operational workflows | [Review and implementation reconciliation](Fleet/FLEET_MENU_FULL_STACK_REVIEW.md) |
| Sales menu from data entry to financial close | [Current state](SALES_CURRENT_STATE.md) |
| Transportation from agreement and trip sheet to invoice posting | [Current state](TRANSPORTATION_MODULE_CURRENT_STATE.md) |
| Rental excess kilometres from delivery to invoice creation | [End-to-end review](EXCESS_KMS_INVOICE_FULL_STACK_REVIEW.md) |
| Limousine from booking to invoice approval and revenue reporting | [Current state](LIMOUSINE_CURRENT_STATE.md) |
| Long-term lease from inquiry to settlement | [Current state](LEASE_CURRENT_STATE.md) |
| Car rental from data entry to invoice | [Current state](RENTAL_CURRENT_STATE.md) |
| Rental menu from entry through operational and financial close | [Workflow, findings and acceptance cases](Rental/RENTAL_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) |
| Standalone Miscellaneous invoice against Speed | [Review and matching plan](MISCELLANEOUS_INVOICE_MAINTENANCE_EVOLUTION_PLAN.md) |
| Suppliers corrections and experimental groups | [Current state](SUPPLIERS_CURRENT_STATE.md) |
| Purchasing and Suppliers cycle | [Current state](PURCHASING_SUPPLIERS_CURRENT_STATE.md) |
| Staff module full-stack review | [Current state](STAFF_CURRENT_STATE.md) |

## Maintaining this index

- For recorded work promote one row per topic to the top. Use one main
  link, preferably the current state if it covers the work and links its evidence.
- Keep details, status and pending verification in the linked record.
- Keep up to 30 rows. Preserve the underlying files and links to earlier work.
- The reference check enforces the size, row count and one link per row.
