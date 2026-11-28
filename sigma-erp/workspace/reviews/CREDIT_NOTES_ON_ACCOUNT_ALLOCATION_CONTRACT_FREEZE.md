# Credit Notes — On Account allocation

| Decision | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Owner scope | Add the Allocation action from screenshots 10–12, including eligible customer opening balances. Record opening-balance settlement as a future cross-screen review item. |

## Action and accounting contract

- An approved, posted, active On Account credit note with available base-currency credit is the source. Resolve its customer, account, branch and credit line from the saved journal. The transaction must use the same tenant, customer, receivables account and base currency on both sides.
- Select open debit lines from posted, approved, non-voided invoices, payments, debit notes and ordinary journals. Customer opening-balance debits are also eligible if their posted journal is linked to that customer's opening-balance source. Existing branch permissions apply. The current customer opening-balance journal is company-wide, so its rows are visible to tenant administrators under the existing ownership rule.
- Read and save through GET and POST `CreditNote/{id}/allocation` under `CreditNote.Allocate` with `CreditNote.View` as prerequisite. Save additionally enforces the note's transaction branch scope. The request carries target line IDs, exact positive decimal amounts and the source balance shown at load time. The server recomputes both balances under the existing shared allocation lock and rejects duplicate, stale and over-capacity requests.
- Store the allocation in the existing ledger link with both journal line IDs, CreditNoteId and the explicit source journal ID. An empty explicit source journal ID identifies a Counter Receivable reservation made during note creation. Standalone settlements block unapproval and void while active. The opening-balance replacement guard also checks active settlements. Save uses the existing journal entries and allocation schema.
- UI shows the credit amount, document type/number, booking where there is a real source value, date, description, amount, already allocated, editable amount, balance, total and unallocated remainder. Export uses the dialog's current rows. Positive remaining debit is required for a row to accept allocation.

## Reference and conformance

| Concern | Owner and reference | Decision |
| --- | --- | --- |
| Functional evidence | Speed analysis guide §11, Speed C1263 and C1220, screenshots 10–12 | Standalone partial settlement, editable target amounts, opening balance, totals, export and save. |
| Reconciliation | Pinned Odoo credit notes documentation | Apply existing posted entries through settlement. Use Sigma's approved posting, branch and currency policy. |
| UI 09 action dialog | UI7/13/19/22 and Workshop Job close action | Reuse DataTable action, EditorDialog, editable collection table, shared exact number functions and export. |
| Backend pattern 3 action | BE8/15, JournalVoucherService allocation and Credit Note lifecycle | Branch-checked domain action using the existing allocation entity and cross-writer transaction lock. |

Future cross-screen review is tracked as [SUS-003](../../UNCERTAIN_CASES.md#sus-003--opening-balance-allocation-across-screens).
