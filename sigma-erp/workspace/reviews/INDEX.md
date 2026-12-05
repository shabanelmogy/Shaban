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
| Transportation from agreement and trip sheet to invoice posting | [End-to-end review](TRANSPORTATION_MODULE_FULL_STACK_REVIEW.md) · [Current state](TRANSPORTATION_MODULE_CURRENT_STATE.md) |
| Rental excess kilometres from delivery to invoice creation | [End-to-end review](EXCESS_KMS_INVOICE_FULL_STACK_REVIEW.md) |
| Limousine from booking to invoice approval and revenue reporting | [End-to-end review](LIMOUSINE_FEATURE_REVIEW.md) · [Current state](LIMOUSINE_CURRENT_STATE.md) |
| Long-term lease from inquiry to settlement | [End-to-end review](Lease/LEASE_END_TO_END_FULL_STACK_REVIEW.md) · [Lease current state](LEASE_CURRENT_STATE.md) · [Quotation current state](LEASE_QUOTATION_CURRENT_STATE.md) |
| Car rental from data entry to invoice | [End-to-end review](Rental/RENTAL_TO_INVOICE_FULL_STACK_REVIEW.md) · [Rental current state](RENTAL_CURRENT_STATE.md) · [Invoice current state](RENTAL_INVOICE_CURRENT_STATE.md) |
| Standalone Miscellaneous invoice against Speed | [Review and matching plan](MISCELLANEOUS_INVOICE_MAINTENANCE_EVOLUTION_PLAN.md) |
| Unified customer invoice approval | [Review](UNIFIED_INVOICE_APPROVAL_FEATURE_REVIEW.md) |
| Suppliers corrections and experimental groups | [Current state](SUPPLIERS_CURRENT_STATE.md) · [Reconciliation](SUPPLIERS_CONFIRMED_FIXES_FINAL_RECONCILIATION.md) · [Review](SUPPLIERS_DOCUMENTATION_REVIEW_FULL_STACK_REVIEW.md) |
| Staff module full-stack review | [Review](STAFF_MODULE_FULL_STACK_REVIEW.md) |
| Rental sidebar, financial impact and settlement | [First delivery](Rental/RENTAL_SETTLEMENT_FIRST_DELIVERY_CONTRACT_FREEZE.md) · [Plan](Rental/RENTAL_SETTLEMENT_MAINTENANCE_EVOLUTION_PLAN.md) · [Review](Rental/RENTAL_SIDEBAR_FINANCIAL_IMPACT_ANALYSIS.md) |
| Broker settings | [Contract and reconciliation](BROKER_SETTINGS_SCREEN_CONTRACT_FREEZE.md) |
| National ID format settings | [Contract and reconciliation](NATIONAL_ID_FORMAT_SETTINGS_SCREEN_CONTRACT_FREEZE.md) |
| Enterprise Dashboard settings | [Screen contract](ENTERPRISE_DASHBOARD_SETTINGS_SCREEN_CONTRACT_FREEZE.md) |
| E-Darb accounts and two-tab settings | [Contract and reconciliation](E_DARB_SETTINGS_SCREEN_CONTRACT_FREEZE.md) |
| Common settings: save gaps and settings-by-screen guide | [Review](COMMON_SETTINGS_FEATURE_REVIEW.md) |
| Debitor Reconciliation Report | [Implementation and verification](DEBITOR_RECONCILIATION_FEATURE_REVIEW.md) |
| Point In Time Sales Performance Report | [Implementation and verification](POINT_IN_TIME_SALES_PERFORMANCE_FEATURE_REVIEW.md) |
| Amortization Report | [Implementation and verification](AMORTIZATION_REPORT_FEATURE_REVIEW.md) |
| Amortization FY Report | [Read contract](AMORTIZATION_FY_DOMAIN_API_CONTRACT_FREEZE.md) |
| Revenue Analysis | [Implementation and verification](REVENUE_ANALYSIS_FEATURE_REVIEW.md) |
| Revenue by Vehicle Type | [Implementation and verification](REVENUE_BY_VEHICLE_TYPE_FEATURE_REVIEW.md) |
| Due for Sale / De-fleeting Vehicles Report | [Implementation and verification](DUE_FOR_SALE_VEHICLES_REPORT_FEATURE_REVIEW.md) |
| Rental Vehicles on Service Replacements | [Implementation and verification](RENTAL_SERVICE_REPLACEMENT_REPORT_FEATURE_REVIEW.md) |
| Idle Vehicle Report by branch | [Implementation and verification](IDLE_VEHICLE_REPORT_FEATURE_REVIEW.md) |
| Permanent Vehicles Ready to Go Report | [Contract and source reconciliation](PERMANENT_VEHICLES_READY_TO_GO_REPORT_FULL_STACK_CONTRACT_FREEZE.md) |
| Vehicle Ageing Report by category | [Implementation and verification](VEHICLE_AGEING_REPORT_FEATURE_REVIEW.md) |
| Documentation audit fixes and completed version-control cutover | [Current state and handoff](SIGMA_DOCUMENTATION_SYSTEM_CURRENT_STATE.md) |
| Trips With Overtime Report (with Driver↔Staff link & shift-based overtime) | [Review & implementation](TRIPS_WITH_OVERTIME_REPORT_FEATURE_REVIEW.md) |
| Instruction slimming and token reduction | [Current state](SIGMA_DOCUMENTATION_SYSTEM_CURRENT_STATE.md) |
| Surcharge Variance Report deferred (inactive / `Soon`) | [Deferred](Deferred/SURCHARGE_VARIANCE_REPORT_DEFERRED_REVIEW.md) |
| Fines & Tolls reports deferred (inactive / `Soon`) | [Deferred](Deferred/TOLLS_REPORT_DEFERRED_REVIEW.md) |
| Detailed Vehicle Utilization Report | [Review](DETAILED_VEHICLE_UTILIZATION_REPORT_FEATURE_REVIEW.md) |
| Agreements Report | [Review](AGREEMENTS_REPORT_FEATURE_REVIEW.md) |
| Vehicle Expense Type Report | [Review](VEHICLE_EXPENSE_TYPE_REPORT_FEATURE_REVIEW.md) |
| Vehicle Expense Report | [Review](VEHICLE_EXPENSE_REPORT_FEATURE_REVIEW.md) |
| Tax Return view | [Review](TAX_RETURN_REPORT_FEATURE_REVIEW.md) |

## Maintaining this index

- When work finishes, add one row at the top of Recent work: the work name and its main file link only, in English.
- Details, status and pending verification belong in the review file, not here.
- Keep at most thirty rows; drop the oldest — their files stay findable by name.
- `Check-BookReferences.ps1` enforces this file's size budget.
