# Advance Tax invoice review fixes

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Six confirmed findings from the 2026-12-04 end-to-end review |

| Concern | Decision and owner |
|---|---|
| VAT return | The Tax Return reader recognizes effective consumption in the bridge's posting period. It uses the original advance's saved tax treatment and the exact debit links that reverse its revenue and VAT credits. A voided bridge contributes nothing. A generated advance VAT credit carries a saved line role, using the same journal metadata convention as opening balance lines. A posted source with insufficient evidence surfaces unknown amounts under the existing Tax Return rule. |
| Allocation replay | The Allocate request carries a required UUID. The allocation writer uses it as the generated journal GUID under the existing tenant allocation lock. An identical previously committed allocation is acknowledged, including after cancellation. A reused ID with different source, amounts, target or notes returns a conflict. The dialog retains the ID for a retry and generates a fresh ID for a new dialog session. |
| Detail and exact amounts | Derive posting state from the saved journal. Funding and reconciliation indicators apply once the invoice posts. Use invariant decimal text in the dedicated Advance Tax detail and allocation DTOs and keep exact math in the Angular financial-number utilities. Use UI13 routed editor and UI19 financial text in the existing invoice detail and shared allocation dialog. |
| Currency | Candidate and target paths use the same base-currency requirement as the persistence guard. Source and target branch and journal constraints are rechecked at write time. |
| Collection | The existing Receipt.Receivables endpoint accepts an optional target line ID for the collect shortcut. Receipt save and approval query only the submitted target IDs. Existing customer, branch, account, currency and provenance checks still govern collection. The list hint requires the current receipt control account. |
| Data and permissions | No new permission, schema or data migration. Generic invoice edit/delete and draft abandonment remain outside this repair. |

Verification order is tax-return regression tests, scoped backend build/tests, Angular compilation and changed-file lint, followed by source reconciliation. Runtime and browser acceptance remain owner checks.
