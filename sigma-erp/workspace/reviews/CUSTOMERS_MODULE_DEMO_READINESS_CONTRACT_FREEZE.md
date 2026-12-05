# Customers demo readiness correction contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-02 |
| Authority | Owner authorized implementation after the eight-screen review |
| Evidence | [Customers source and data review](CUSTOMERS_MODULE_DATA_READINESS_FULL_STACK_REVIEW.md) |

| Slice | Decision and owner |
|---|---|
| Agreement eligibility | Customer Alerts and the agreement filters on Individuals, Companies, Debt Collection and Receivable Age Analysis exclude voided Rental and Lease rows. Open/closed tests run on remaining agreements. Preserve query roots, existing branch authorization, type filters, DTOs and operations. Use the existing Customers agreement-filter owner for the common EF-translatable predicate. A voided-only driver document remains stored. Reference is the existing Rental and Lease service status predicate. |
| Follow-up scheduling | The field entered from Debt Collection is a new optional next appointment. Accept no date, the same calendar day and later dates. Reject malformed dates as appropriate and earlier calendar days in the owning writer/DTO validation and the dialog. Past appointments that were valid when entered remain readable. Preserve the wall-clock timestamps, endpoints, permissions and notes. Use the existing typed form dialog, shared date picker and field error, plus standard localized business or model-validation errors. |
| Guide reconciliation | Explain the full filtered Debt Collection output, with the current maximum of 100 rows per server page. Explain the approved Statement cutoff, ageing and current-supporting-section scopes. Update existing bilingual Customers guide topics and preserve the historical contract snapshots. |
| Data repair | Target only verified development subscription 1007. Apply deterministic data repairs and controlled demo data where backed by a valid same-tenant owner/reference. For the one invalid optional follow-up date, clear the date after matching the reviewed row and preserve the note and promise. Retain posted history and unresolved branch, billing and identity values. |
| Deferred business decisions | Preserve the confirmed Statement semantics. Debt Collection's allocation definition, card storage, and any new accounting posting workflow require their existing policy owners. No scope change to posting or external deployment. |

UI07 report, UI09 action dialog and UI03 profile routes stay in their existing shapes. Applicable owners are UI19/22/23, BE8/9, Master4 and Master5. Speed S247/S190/S047/S281, dated code routes and pinned Odoo follow-up evidence remain documented in the review. Scoped regression tests, API and affected frontend compilation, changed-file lint, and before/after SQL evidence close this implementation slice. Browser acceptance remains an owner check.

## 2026-12-02 owner decision for customer list fixtures

The owner confirmed that the hosted Sigma ERP database in this review is
experimental and authorized suitable replacement values for the customer
data findings. This amendment applies to development subscription 1007.
Preserve existing customer IDs, customer names, populated codes, and posted
history. Restore the eight identified legacy individuals to the current
profile shape using their saved display names and birth dates. Reserve missing
codes through the existing individual numbering counter. The legacy contact
references have no matching live contact, so phone fields remain unset.

Use the existing demo branch 20 for missing or invalid branches, the verified
default customer group with its receivables account, and an owned billing
profile with the current Rental defaults (DateToDate and Post) where the
reference is missing or invalid. Limit those three changes to active customer
profiles without operational or accounting dependencies. Preserve references
on profiles with such dependencies. Keep existing billing choices and do not
create posting or agreement records for this correction.

The frontend adopts the existing Companies busy policy for Individuals
Delete. UI4 and UI7 govern filter and row-action availability during the
write. UI8 and UI22 govern export and progress. The current list API, grants,
server delete checks and subsequent page refresh retain their contracts.
