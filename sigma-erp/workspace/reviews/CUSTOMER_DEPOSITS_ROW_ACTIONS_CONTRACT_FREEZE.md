# Customer Deposits row actions

| Item | Decision |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Authority | Deposit row action screenshots supplied in continuation of the approved customer deposit cycle implementation, 2026-12-08. |

The two screenshots show View, Edit, Delete, Print and Journal, with Use, Refund, Extend and Transfer dependent on the row. Speed's Deposits guide and C1295 controller confirm a separate view and single-record print. Sigma's existing cycle freeze governs allocations, refund, maturity, journal, and transfer. Odoo's rental deposit guide describes collection/refund and adds no rule for these row operations.

| Concern | Owner and decision |
| --- | --- |
| Row menu | UI7 shared ActionButton. Follow the screenshot sequence for the supported operations and preserve the existing Approval Status entry. Preserve the owner's prior filter layout. |
| View and Print | UI13 shared EditorDialog and the existing Customer Deposits ReportPrintService/ReportPage. Both load the current row through Search with its saved ID, outside the list date filters. View shows the canonical register fields; Print opens a single-record preview with an explicit print control. Both retain the existing branch-scoped View and Search permissions. |
| Edit | UI shape 09, existing Deposit action dialog and Workshop close-job reference. Edit applies the existing Update contract for expiry days and notes only, through the scoped deposit. ActionContext adds editable notes and eligibility only when the edit context is requested. Save requires CustomerDeposit.Update. The backend retains its state and source ownership rules. |
| Delete | The owner selected deletion of the deposit and its unapproved receipt together from the deposit register. Use the existing CustomerDeposit.Delete endpoint and require Receipt.Delete as a delegated prerequisite. Receipt Service resolves the saved deposit inside its existing settlement and allocation lock and owns the atomic soft deletion of the draft receipt, matching register wrapper and draft journal, with existing receipt action rules. Use the shared confirmation and name both affected records. Cheques, opening balances, voided/posted sources and consumed or refunded deposits are ineligible. |

The data model, list filters, accounting state and posting rules stay under their existing contracts. No data changes or migration are required for these row actions.
