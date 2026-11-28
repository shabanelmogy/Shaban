# Credit Notes lifecycle contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Approval | 2026-11-24 owner requested execution of the recommended lifecycle |
| Boundary | Credit Note source and owned journal, reservation, approval history, protected UI |

The approved read slice remains the entry point. UI08, UI7/13/22/26 and BE15 govern. Follow the same source-owned pattern as Receipt native decisions and the existing shared approval gate. Speed 2026-10-27 guide §11 and S231, then 2026-10-28 R0321/C1263 show the menu, workflow and numbering. Pinned Odoo 19 credit notes describes a partial invoice credit separately from refund. Sigma keeps its flag-only Void and source-owned allocation rules.

| Action | Source → target | Preconditions and effect |
|---|---|---|
| Approve | Pending + unposted owned journal → Approved + posted journal | Existing approval policy gate, source identity and original period guards, valid source and reserved targets. Append native journal approval history. |
| Unapprove | Approved + posted owned journal → Pending + unposted journal | Nonblank reason up to 500, original fiscal period open, no live external allocation or receipt. Keep own invoice reservations and source consumption. Existing ledger-effective readers stop counting them. The approved receipt or external journal references are blockers, including those across the actor's visible branches. |
| Void | Approved + posted owned journal → retained voided note and journal | Nonblank reason up to 500, same supported source and period, no external dependency. Soft-delete only the note-owned allocation links to release live reservation, retaining deleted history and CreditNoteAllocationDetail. Persist actor/date/reason on the existing journal; retain journal lines, posting state and number. No replacement journal or restore route. |
| Draft edit/delete | Pending + owned unposted journal | The note's own reservations are recognised as its source-owned effects. Keep existing external, fiscal, journal and currency guards. Rebuild or release own provisional rows with the existing writer. |

GET CreditNote/{id}/approval uses CreditNote.View and exposes native eligibility and history. POST CreditNote/{id}/approval accepts a typed desired status and reason and retains CreditNote.ManageApproval and the shared workflow gate. POST CreditNote/{id}/void accepts a reason and uses the existing CreditNote.ToggleVoidStatus permission key plus View. Legacy body-free toggles have no callers in Sigma and are retired. Source state is checked again under existing allocation and currency locks. Approve and Unapprove are directional. A stale or duplicate request fails without executing the opposite transition. The action-state dialog uses the shared native cycle with transaction-branch and access checks. Void collects its reason in the shared editor dialog. No model migration is needed for existing journal audit columns and approval logs.

A note-owned link is identified by the note ID, a matching explicit source detail of its generated journal and a distinct target journal, with no receipt or debit-note owner. Same-tenant checks outside branch visibility are used only as execution blockers, never as returned document data. Disagreement of journal/header state, ambiguous provenance, a closed period and inconsistent link ownership fail closed.

Tax output uses the existing Tax Collection definition with a Credit Notes scope and date range, preserving the no-saved-VAT exception. Attachments use the existing private-file owner after document/authorization scope is confirmed. Import and a separate printable management report require a separate template or output decision. No unapproved change to working data is part of the implementation.
