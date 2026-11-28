# Credit Notes read contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Approval | 2026-11-24 owner authorized implementation following the review |
| Applies | List, full-result Excel, journal read and visible allocation context |

Use UI08, BE15 and PLAN-00 through the relevant read, detail and reconciliation phases. The list uses the current working branch when allowed, the current calendar month under UI17, and the existing inclusive status scope until Voided Only is applied. Clear and search outside the current month via the date-range control. The agreement filter uses the note's own visible agreement reference. Description comes from header Notes. Credit Note Date is the business date. Keep source notes read-only in this slice.

| Concern | Owning pattern | Source and implementation |
|---|---|---|
| List filters, count and ordering | UI4/UI6, BE7/BE9 | Shared FilterPanel, DatePicker directive and DataTable. Receipt list demonstrates applied filter state, paging/export and reference lookup lifecycle. Reuse base paged count with a CreditNote-only predicate/projection. Order date descending with ID tie-break. |
| API | BE3/BE9 | Existing GET CreditNote, ListSmBase query. Number, type, fromDate, toDate, agreementNo, customerId, branchId and voidedOnly. Existing id/no/createdAt accepted for caller compatibility. Only enumerated sort keys. Unknown keys and malformed typed values fail. |
| Grid and ListVM | UI5/6/19 | CreditNoteNo, Type, CreditNoteDate, Customer, CustomerCode, Branch, Description, Amount, CurrencyCode, MoneyDecimalPlaces, plus Id and IsVoided for row UI. Journal availability derives from a linked journal. Project exact money from saved owned type rows; do not sum currencies. |
| Reference grants | UI26/BE9 | CreditNote.View for list/export. Branch.Lookup and Customer.Lookup for the corresponding IDs, RentalAgreement.Lookup for agreement search. Scope each lookup to the visible live related record and existing repo branch boundary. |
| Journal and detail | UI13/14/22 | Shared DocumentJournal, CreditNote.View plus reviewed CreditNote.GetVoucherDetails. Reuse authorized current endpoint with local progress. Print stays within the existing editor. Surface existing allocation date, description and notes. |
| Outputs | UI8 | Re-read applied matching list pages through fetchAllPages and shared export. Exact money remains text. No write, posting, attachment, report attribution, import or schema contract is changed. |

Void, restore, unapproval effects, a distinct printable management report,
tax report attribution, attachments and import retain the open decisions in
[CREDIT_NOTES_MAINTENANCE_EVOLUTION_PLAN.md](CREDIT_NOTES_MAINTENANCE_EVOLUTION_PLAN.md).
