# Credit Notes lifecycle, tax and attachment reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-11-24 |
| Contracts | [Lifecycle](CREDIT_NOTES_LIFECYCLE_CONTRACT_FREEZE.md), [private attachments](CREDIT_NOTES_PRIVATE_DOCUMENTS_CONTRACT_FREEZE.md), [previous read reconciliation](CREDIT_NOTES_FINAL_RECONCILIATION.md) |

## Delivered

| Concern | Result and source |
|---|---|
| Approval and unapproval | `CreditNoteService.Lifecycle` uses directional decisions and the existing approval workflow enforcement. Approval posts the owned draft journal. Unapproval records a reason and returns the note and journal to Pending/unposted under the currency and allocation locks. The note's own reservation remains live. The existing ledger-effective allocation query excludes it while the journal is unposted. The owned draft remains editable or deletable within the existing fiscal, currency and dependency rules. |
| Final Void | The same source writer rechecks generated-journal provenance, settled dependencies and the original fiscal period. It soft-deletes only note-owned allocation links and marks the note and journal voided atomically. Journal lines, source allocation details and the document number remain. Actor/date/reason are stored on the existing journal. The historical toggle was replaced with an explicit Void command using the same grant. |
| Authorization | Native GET approval and POST decision map through `DocumentApprovalEndpointRules` to View and ManageApproval. Void retains `CreditNote.ToggleVoidStatus` plus View. Writes also enforce the transaction branch. The allocation graph check inspects tenant-wide links only to block unsafe source actions. |
| Tax | `SalesReportsService.TaxCollection` adds an explicit credit-note-only scope. The existing report screen shows the selected date interval and reuses access, read, print and export. It reports saved figures and retains the allocation-only missing-tax indicator. |
| Attachments | The saved draft editor uses FileField in selection-only mode and the existing private FileStore validation. The generated path identifies tenant and note. The append endpoint requires note update access and draft eligibility. FileLink requests the note-owned read with CreditNote.View and branch scope. Static, generic media and standalone CustomerDocument operations cannot read or mutate those files. Files remain readable from a retained note after posting, unapproval or void. |
| In-app guide | The bilingual Credit Notes topic describes approval, unapproval, final void, scoped tax output and how to attach a document after saving a draft. |

The existing allocations and journal records hold all data needed by the state transitions. Approval history and Void audit use existing journal fields/entities. The attachment uses the existing document ownership FK. Schema changes and migration are unnecessary.

Phases 1, 3, 4, 5 and 6 cover this handoff. The previous list projection gained branch ID and approval status for the action surface. Attachments use one upload operation and scoped reads. The native decision dialog reads eligibility and history on demand. No per-row eligibility requests were added to the list. The restricted tax report skips invoice and debit reads. SQL timing and plan measurements are open.

## Verification

- Angular development build succeeded with `npm run build -- --configuration development --output-path F:/My Work/Sigma/.codex-build/credit-note-lifecycle-web`.
- ESLint passed on 21 changed Angular TypeScript and template files.
- The .NET ServerAPI and affected test project built with isolated output. Nine targeted tests passed with the filter covering `CreditNoteListTests`, `CreditNoteAllocationOwnershipTests`, `CreditNoteAttachmentAccessTests`, and the named Credit Note authorization tests. A separate `CreditNoteTaxCollectionTests` filter passed one test, for ten in total.
- Targeted tests prove route authorization, allocation ownership classification and draft edit eligibility, attachment path and branch scope including the generic document route guard, list pagination, and the tax exception. Native posting and reversal against a configured SQL fiscal period, filesystem upload/download round-trip, and browser verification remain pending.
- Packet checks and scoped diff checks passed. The root reviewed the frontend, backend and documentation changes. A read-only agent reviewed the financial lifecycle. Its route-permission observation was resolved by checking the operative native rule mapping. No application session, full suite, database command, migration, commit or deployment ran.

A manual acceptance pass should compare a posted note's invoice balance before and after Unapprove and Void. Confirm the former retains a draft reservation, the latter releases it, and both refuse a closed period or external settlement. Open a saved attachment with the note reader and with an actor in a different branch. Check tax output with an allocation-only note and compare its date and credit scope through Excel and print. Excel remains the list output. On Account import, saved attachment removal and a separate printable administrative report still require their own output or policy decisions.

## Suggested commits

- Angular: `feat: add credit note actions, attachments and tax report`
- .NET: `feat: enforce credit note reversals and private attachment scope`
- Documentation: `docs: record credit note lifecycle and attachment contracts`
