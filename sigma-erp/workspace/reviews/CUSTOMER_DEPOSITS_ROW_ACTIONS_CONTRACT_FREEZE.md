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

## 2026-12-11 — Approval action belongs to the collection receipt

The owner agreed to remove the generic Approval Status entry from the deposit row menu. This supersedes the earlier row-menu decision for that entry. The deposit register uses its existing source status and available balance to govern movement actions. Operators review the stages and approve a Deposit Receipt through the Receipts screen. The deposit workflow catalog, source approval, journal posting and action eligibility retain their existing contracts.

The row-action regression reproduced the old entry. After removal, `ngc -p tsconfig.app.json --noEmit` passed, the Angular `ng test` bundle compiled and all 36 Customer Deposit list and action tests passed in Chrome Headless. ESLint passed for the list, its spec and the bilingual in-app guide. Owner verification in the running application remains pending.

Suggested commits are `fix(ui): remove generic approval status from deposit actions` and `docs(deposits): clarify collection receipt approval`.

## 2026-12-11 — View and Edit layouts from the owner screenshots

| Concern | Contract and reconciliation |
| --- | --- |
| Visible View and Print | UI13 shared EditorDialog and report preview. The first regression found the field in the DOM while the scroller had zero height. The scoped dialog uses the shared auto-basis fill utility and keeps its internal scrolling. |
| Source details | `GET CustomerDeposit/RecordDetails/{depositId}` uses the existing View grant and tenant/branch-scoped deposit query. It returns saved date, method, exact amount text, available currency metadata, detail, deposit notes, source additional notes and a linked collection receipt ID. The View/Print request keeps the existing exact-ID register read for status and balances. Words derive from the source currency. |
| Edit and attachments | The new Edit summary displays the saved source data. The existing Update payload edits hold days and deposit notes. The screenshot shows a document add control. Sigma routes document access and management to the linked Receipt under its current permission and approval rules. The register exposes the receipt link to users with Receipt View. |
| Movement actions | View displays Use Deposit and Refund when the refreshed server row permits movement and the corresponding action grants are present. They open the existing movement dialogs. Posted-source checks, deposit transitions, ledger posting, reports and print ownership stay with their existing services. |

The screenshot's combined customer identity is rendered as separate name and code fields. The Used figure is read-only and is calculated from recorded usage. The hold-days label retains Sigma's source-date semantics. The two functional screenshots guide field coverage and action placement within the Sigma shell.

The first Angular regression reproduced the hidden content for both View and Print. The final Customer Deposit list and action bundle compiled and passed 39 Chrome Headless tests. The suite covers visible details, the unchanged Edit write payload and permission-aware movement from View. The Angular application compilation with `ngc -p tsconfig.app.json --noEmit`, scoped ESLint and the Server API `DepositRefund` build passed. Live application verification and physical printing remain pending.

The focused .NET run for deposit availability, transfer capacity and held PDC passed 12 tests. Deposit cases also checked the saved date, currency, method, notes and receipt identity from the new record read. The temporary test-project exclusion covered the unrelated migration fixture that references the missing `updateauth` type. The change requires no database migration.

Suggested commits are `feat(deposits): expose scoped source details for register dialogs`, `fix(ui): show deposit view and edit details` and `docs(deposits): reconcile view and edit screenshots`.

## 2026-12-11 — Content-sized View and shared Edit composition

The owner clarified that the View and Edit screenshots define the data and fields. Sigma UI13 and the shape 09 action-dialog reference govern the visual composition. View uses the content-sized EditorDialog, its body inset and workflow actions in the shared footer. Its field rows keep date, hold and status together, agreement beside the customer and code, and method beside the source detail. Amount, currency and amount in words occupy the same row where space permits. The shared totals line contains Used, Refunded and Available Balance. Notes and attachment access follow the totals. The projected content uses Sigma's typography, spacing and overflow utilities, and reserves scrolling for a viewport or saved text that cannot fit.

Edit uses the flat shared field grid, native typed note input, shared validation and the dialog footer. The source context and update contract remain as documented above. The frontend commit suggestion is `fix(ui): fit deposit preview details using the shared dialog layout`.

The frontend test bundle compiled and passed 40 Chrome Headless tests. The preview regression checked field alignment, both eligible footer actions and zero overflow at a 480px dialog height and at a 430px width with a 600px height limit. Scoped ESLint and diff checks passed. Owner visual verification in the running application remains pending.

## 2026-12-11 — Edit Deposit field behavior from the supplied screenshot

The owner repeated the Edit screenshot to require working inputs and the document add action. The screenshot defines the fields. UI13, UI17 and UI18 provide the shared dialog, date picker, editor grid, validation and file controls. This supersedes the earlier display-only interpretation for eligible draft collection receipts.

| Screenshot field | Sigma behavior |
| --- | --- |
| Date and Amount | Edit the linked draft collection date and exact amount in the base currency. Date changes refresh the existing receipt currency evidence through its owner. |
| Currency Code and Amount in Words | Display the saved currency and recalculate words as the exact amount changes. |
| Type and Detail | Use eligible receipt methods for the saved branch, together with the source description. Bank Transfer and card methods show the corresponding shared input patterns. |
| Hold Days and Notes | Edit the deposit's existing hold duration and notes. The hold-days label keeps the saved source-date semantics. |
| Additional Notes and Documents | Edit the receipt's additional notes and add files through the shared FileField and upload tracker. Saved receipt documents remain readable. Files can be added to an eligible draft with both receipt editing and media grants. |

`ReceiptEditContext/{depositId}` supplies a versioned edit context using the owning receipt lifecycle. A nested collection payload uses the existing receipt writer inside the settlement and currency transaction, which saves the receipt, draft journal and wrapper together. The saved record identities, customer, branch, agreement, currency and approval cycle retain their governing contracts. The server rejects stale edits and posted or consumed sources. Cheque, opening balance and instrument records retain their existing source-owned paths. Native Receipt remains the owner for editing with a foreign currency preview. No schema change is required.

Suggested commits are `feat(deposits): edit eligible draft collection receipts atomically`, `feat(ui): implement Edit Deposit source fields and attachments`, and `docs(deposits): record functional edit source fields`.

The scoped Angular bundle passed 41 tests, including rendered draft inputs and adding an uploaded file to the save payload. Application compiler and changed-file ESLint checks passed. The API built, and the two final scoped InMemory tests passed for eligible draft context, stale and foreign-tenant attachment rejection, and the posted collection lock. The shared journal path requires a relational transaction, so successful integrated save and live visual verification remain pending.

## 2026-12-11 — Edit Deposit field placement and saved amount precision

The latest Edit screenshots establish the field order and row grouping. The reference row sequence is Date, Amount with Currency Code, Amount in Words, Type with Detail, Hold Days, Notes, Additional Notes, and Documents with its add control. The Sigma comparison shows Date, Amount and Currency Code sharing a row, an empty Amount in Words value, and no document add control.

| Concern | Book and reference | Decision and shared owner |
| --- | --- | --- |
| Editor dialog and fields | UI1 field grid and UI13 content-sized dialog. Workshop `close-job.component.html` uses the padded `EditorDialog` and `sigma-editor-grid`. | Use the shared shell and grid. Place the amount and hold fields at the start of their own rows, give Detail the remaining columns beside Type, and keep the notes and document blocks full-width. Use the shared single-column breakpoint. |
| Exact amount text | UI19 exact-amount policy and the shared `amountTextInWords` converter. | Remove only trailing fractional zeroes from saved amount text before using the converter or loading the draft amount control. Validate user-entered amounts and currency scale through the existing financial policy. |
| Documents and source state | UI13 and UI18, `EditorDialog`, `FileField`, and `FileLink`. | Put the shared add icon button beside Documents. Disable it for a locked linked receipt when attachment permissions are present. The receipt link remains available with Receipt View. |

The experimental source shown in the comparison, `CUSTOMERDEPOSIT-639325450395280049`, was checked read-only in `SQL5106 / db_a82a9c_sigmaoperations1`, subscription 1007. Its approved, posted receipt ends in `-0044`. The saved amount was `100.000000 AED` at currency scale 2, with no recorded use. The six-place representation caused the strict amount-in-words converter to reject the saved string. Posted collection fields remain read-only under the receipt contract. Hold Days retains its Sigma source-date meaning.

The first scoped Angular component run reproduced three failures involving field placement, saved amount words, and the draft amount input. After correction, `ng test --watch=false --browsers=ChromeHeadless` with the two Customer Deposit list and action specs passed all 42 tests. The tests cover row geometry, the posted receipt lock, valid saved amount initialization, rejection of excess input precision, and the draft attachment save payload. Application compilation passed with `ngc -p tsconfig.app.json --noEmit`, along with ESLint and whitespace checks for the changed files. The bilingual Customer Deposits topic under Vouchers explains the attachment behavior. Owner verification in the running application remains pending. This change is frontend-only and requires no migration.

Suggested commits are `fix(ui): align Edit Deposit fields with the supplied reference` and `docs(deposits): record Edit Deposit layout verification`.

## 2026-12-11 — Edit Deposit Details and Documents tabs

The owner requested a separate Documents tab and editable date, amount, and type. This supersedes the placement of Documents under Additional Notes.

| Concern | Owner and decision |
| --- | --- |
| Tabs | UI13 and shape 09 action dialog. Use `EditorTabs` with Details and Documents, following Rental Agreement `deposit.component.html`. Keep one `EditorDialog` and one typed form. Retain both panels while switching and return to Details on validation errors. |
| Documents | UI18 and `FileField`/`DocumentUploadTracker`. Move file actions, linked receipt access and the empty state into Documents. Keep the receipt and media permission checks and the existing save payload. |
| Date, amount and type | `ReceiptService.DepositEditing` owns the editable context and transactional update. An eligible draft collection exposes inputs for all three. A posted source requires Receipts' existing Unapprove workflow where eligible, followed by edit and approval. Unapproval remains a separate decision with a reason and the existing period, allocation and bank-settlement checks. |

The screenshot's linked receipt is posted. Direct editing of a posted date, amount or type would require a new accounting workflow decision covering the original journal and dependent movements. This slice uses the existing receipt approval route and draft update contract.

The scoped Angular `ng test --watch=false --browsers=ChromeHeadless` run passed all 42 Customer Deposit list and action tests. The draft test verifies tab visibility, return to Details after invalid Save, preservation of entered values, and one save request with the new date, amount, bank-transfer method, bank, and attachment. The posted case verifies the separate Documents tab, the disabled attachment action, and the link to the source receipt. Changed-file ESLint and whitespace checks passed. The development server at `localhost:4200` served the compiled Customer Deposit chunk containing both tab panels. Interactive rendering and persistence against SQL Server remain pending.

Application compilation passed with `ngc -p tsconfig.app.json --noEmit`. UI13 and the bilingual in-app Customer Deposits guide now describe the Documents tab and the guide records the existing receipt correction workflow. Generated recipes were refreshed and both documentation checks passed. No migration is needed for the tab change.

Suggested commits are `feat(ui): split deposit editing into details and documents tabs` and `docs(ui): clarify the documents tab in modal editors`.

## Edit footer, hold label and attachment maintenance

The owner's latest screenshot shows the lock hint competing with Cancel and Save. Place the explanation beside the locked collection fields and reserve the shared footer for its actions (UI13). Use the requested English hold-days label in Edit. This is a label change to the existing duration field. The current maturity calculation still uses the source date.

The Documents tab must support adding, replacing and removing linked receipt attachments on eligible drafts and posted collections. Keep the receipt's financial edit gate separate. Use the existing receipt edit permission context, saved receipt identity, version check and settlement transaction. Save the final attachment list, hold days and notes together with any permitted draft financial edits. Compare the saved version before changing links and keep saved files available until the edit commits. UI18 owns the upload controls and draft-file cleanup.

The attachment request carries the version and the complete intended list of receipt paths. Clearing or replacing a saved file detaches its link. Existing physical files are retained. The server validates new tenant receipt paths, rejects stale versions and checks Media.UploadMedia and Media.DeleteMedia. A posted receipt accepts this change while its approval, amount, date and journal stay intact.

All 42 scoped Customer Deposit Angular tests passed in Chrome Headless, including Cancel and Save aligned on the same row, the renamed hold label, draft edits with attachments, and replacement of a posted receipt file. Changed-file ESLint passed. Both filtered BranchAccess service tests passed with EF InMemory. The posted case saves an attachment, replaces it, rejects a stale change and removes it, then checks receipt values and the posted journal. The scoped test build used the DepositRefund configuration and temporarily excluded the unrelated migration fixture which references the missing updateauth type. The local Angular development server served the updated feature chunk. A live SQL Server file save remains unverified. The API was built in the verification configuration while the user's Visual Studio Debug session was running.

Suggested commits are `feat(deposits): maintain receipt attachments independently of posting`, `fix(ui): align deposit edit actions and manage saved files`, and `docs(deposits): record attachment edits and hold label`.
