# Unified invoice approval

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Original review | 2026-12-03, source only |
| Latest source check | 2026-12-14 · [Approval scope and revisions](ERP_APPROVAL_CURRENT_STATE.md) |

## Current invoice approval

The December 3 review required an enabled policy with at least one level. The checked source now accepts a recorded direct approval for an eligible draft when no levels exist. The earlier decision and its rationale remain below. A saved draft alone never authorizes posting.

| Policy and source | Decision on the current revision |
|---|---|
| Missing policy or no live levels | Apply the [direct decision checks](ERP_APPROVAL_SCREEN_REVIEW_TRACKER.md#current-approval-routes). Approval is the only direct action. |
| Levels exist, policy disabled | Block invoice approval. Disabling a chain cannot turn it into direct approval. |
| Enabled levels | Check the assigned user or role and current pending step. Only the final approval triggers posting. |
| Pending attempt, stale version or changed source | No direct takeover of a pending attempt on the same revision. Reject stale decisions and reload. A rejected invoice draft can start a fresh eligible attempt with history retained. |
| Posted or voided | No further workflow decision. |

The unified Invoice list in `Vouchers/Invoices/Invoice/components/list/list.component.ts` maps ten row kinds to six keys. `DocumentApprovalCatalog.RequiresInvoiceApproval` and `InvoiceApprovalPosting.PostAsync` use the same keys.

| Document key | Unified row kinds | Posting method |
|---|---|---|
| Invoice | rental, lease, excessKms | invoices.ApproveAsync |
| EquipmentRentalInvoice | equipmentRental | equipment.ApproveAsync |
| TransportationInvoice | transportation | transportation.ApproveAsync |
| TaxAdvanceInvoice | taxAdvance | taxAdvance.ApproveAsync |
| MiscellaneousInvoice | workshop, miscellaneous | invoices.ApprovePreparedAsync |
| LimousineInvoice | limousineSingle, limousineBulk | invoices.ApprovePreparedAsync |

**Write boundary.** `DocumentApprovalService.DecideAsync` takes the source and run locks. `SaveDecisionAsync` saves the decision before invoking the posting service in the same transaction. `ExecuteLockedAsync` commits its own transaction only on success. Failed posting leaves the direct or final decision uncommitted. Earlier committed levels remain. Recheck the source and retry after correcting the cause. The access provider also requires EquipmentRentalInvoice.Finance for a non-admin equipment approver.

**Posting check.** The invoice writers register `RequireDocumentApprovalGate`. In `SiGma.DataAccess/SiGmaDbContext.DocumentApprovals.cs`, the latest approved run must match the source revision and the direct or staged mode. Disabled levels block posting. The direct path uses the workflow decision endpoint. The separate native endpoint gate (`EvaluateGateAsync`) still refuses invoice approval without an enabled chain.

**Evidence.** The December 13 local review (`DOCUMENT_APPROVAL_REVIEW_AR.md`) was checked against both application checkouts. The shared status dialog, `invoice-guide.ts` and the decision service agree on approval without levels. `DocumentApprovalInlineDecisionTests.cs` contains cases for missing and empty policies, disabled levels, terminal invoices and repeat decisions. This round checked source only. Exercise both modes through posting, including a failed post, retry and concurrent requests, before runtime acceptance.

## Scope and reference

The unified customer invoice list exposes eight creation entries and ten known row source kinds. Workshop originates from Job, and Limousine has two row kinds. The query in `InvoiceService.GetVisibleListAsync` defines this boundary. Billing Workspace invoices, supplier bills and credit notes have other owners. Sales Agreement and Rental Settlement outputs can appear under existing row kinds and require separate treatment.

The [Speed screen guide](../../references/speed-analysis/2026-10-28/sidebar/18-vouchers/screens/01-invoices.md) lists approval, unapproval and bulk approval. The [index controller](../../references/speed-analysis/2026-10-28/readable/controllers/C1336--tenant.views.crs.vouchers.invoices.index.js#L1612) checks authorization and branch permissions, displays approval state and dispatches invoice actions. Neither source establishes when Speed posts a journal for each subtype. The [pinned Odoo reference](../../references/odoo-rental/2026-11-02/originals/content/applications/finance/accounting/customer_invoices.rst#L178) illustrates draft to posted on confirmation. Master4's three-layer model distinguishes operational source consumption, human approvals on a document revision and the financial effect of the native action.

## Source inventory

The following inventory describes the pre-implementation baseline.

Backend paths below name files in SigmaBackend. Frontend paths refer to the unified Invoice module. Posting is traced to the committed writer path in the code, including the second accounting call after any validation-only preview. No actual journal or tenant policy was read.

| Source | Normal creation and financial effect | Unified list and exception | Evidence |
|---|---|---|---|
| Rental | Generate marks source consumption and posts the journal | Approve is available for a qualifying unposted generated journal with rental source rows, typically after UnApprove. UnApprove and Void have downstream guards. | RentalInvoiceGenerationService.cs:414, InvoiceActionService.cs:128,347 |
| Lease | Generate consumes the period and posts | Same reapproval pattern, with lease-specific checks on the saved agreement, lines and amounts | LeaseInvoiceGenerationService.cs:351, InvoiceActionService.cs:184,249 |
| Equipment Rental | Generate saves a priced draft. Approve checks delivery, agreement and applicable hours, then creates and posts the journal | List offers financial approval and workflow status. Finance owns collection and conditional Void. | EquipmentRentalInvoiceService.Billing.cs:15, EquipmentRentalInvoiceService.Finance.cs:27,70 |
| Transportation | Due-period generation saves a draft. Approve posts against its stored billing terms | Financial approval and workflow status from the list. No posted unapproval action there. Writer directly registers the document gate. The type is missing from the common HTTP native action registry. | TransportationInvoiceService.Generation.cs, TransportationInvoiceService.Finance.cs:9,28, DocumentApprovalEndpointRules.cs:6 |
| Advance Tax | Both standalone and receipt-backed saves stage a posted journal. When linked, they also write the receipt allocation in that save | Workflow status is visible. Allocate requires a live posted journal. No separate financial Approve in the list. | TaxAdvanceService.cs:280,341,344–375, InvoiceActionService.cs:122 |
| Excess KMs | Generate posts and records source use for the closed rental agreement | No native Approve, UnApprove or workflow status action on the list. Immediate posting follows a prior explicit owner decision. | ExcessKmsInvoiceService.cs:76–103, action-policy.ts, list.component.ts:273 |
| Limousine bulk and single | Both use the common positive-amount generation and posting writer. Billed portions affect the remaining trip balance | Guarded Void releases the billed balance. No financial Approve or UnApprove in the list. | LimousineInvoiceService.cs:214, InvoiceService.cs:217–245, InvoiceActionService.cs:123–130 |
| Miscellaneous, standalone | Save posts the journal for its charge lines. Eligible edits reopen and rebuild it | No financial Approve or UnApprove in the list. An approved-document edit would need a different contract under a draft-first system. | MiscellaneousInvoiceService.cs:92–97,167–213, action-policy.ts |
| Workshop | Invoice Customer and Close Job call the miscellaneous writer with the workshop source and post | The list offers guarded UnApprove. The native Approve writer accepts only Rental and Lease, so the list has no matching reapproval for Workshop. Job currently counts existence of an invoice when checking downstream readiness. | JobService.cs:830,1018,1094–1102, InvoiceActionService.cs:125,178–186 |

Two embedded writers also matter. SalesAgreementService.cs:349,391 issues a sales-owned miscellaneous invoice with its own revenue and cost treatment. RentalSettlementService.cs:310–319 posts the positive settlement difference and links the resulting rental invoice when the settlement is approved. InvoiceActionService.cs:93–115,403–416 protects those links from independent financial mutations. A second approval must not post the same parent-owned effect again.

> Historical record through December 3. For the current zero-level exception and posting checks use [Current invoice approval](#current-invoice-approval).

## Owner direction after review, 2026-12-03

Every new customer invoice appearing in the unified list must pass through Sigma's existing DocumentApproval workflow before its financial effect can be posted. This direction supersedes the earlier recommendation below to restrict the common gate to independent invoices or allow direct posting without workflow levels. It also supersedes posting Excess KMs on generation. Creating an invoice from an approved job, sales agreement or rental settlement still requires approval of the invoice revision. Coordinate the parent transaction and its downstream state with that approval so each invoice posts once.

The proposed user experience is to save the draft, show its approval progress and actions on the unified list, and make posting conditional on the approved revision. A single assigned level is sufficient when a company wants only one approver. A missing policy should leave the invoice pending and explain the missing setup. Whether final approval itself triggers posting or releases a separate financial confirmation remains an implementation decision. This records the proposed behavior at that time.

## Implementation contract

The owner authorized implementation after reviewing the recommendation for automatic posting on the final approval. The final decision and posting commit together. A posting failure leaves the final step available to retry and returns the posting error. Earlier decisions are durable. The approver must have the source's current permission and write scope. The last decision takes the same locks in the same order as the native source writer, then the approval-run lock, and posts through the existing financial service.

The existing unified list, row menu and shared approval status dialog own the interaction (UI7, UI13 and UI26). The source service owns pricing and accounting. DocumentApproval owns assignment, approval history and revision validation (Master4 and BE8/11). Generation that already builds a journal can store it as an unposted draft. Sources that already persist a complete billing snapshot can continue to create the journal at posting. An active allocation, a void, or a deleted journal must never be treated as a new approved posting. Existing posted records keep their financial state and history.

Implementation order: common decision and transaction integration, existing draft writers and rental/lease draft-journal writers, the other direct invoice writers, then parent-owned Sales and Rental Settlement effects. Use existing journal, approval run and source links. Existing accounting records keep their audit history.

## Implemented source reconciliation

| Boundary | Source outcome |
|---|---|
| All unified list types | Six registered invoice document keys cover all ten known row source kinds. The Invoice policy covers Rental, Lease and Excess KMs. The Miscellaneous Invoice policy covers standalone, Workshop and Sales Agreement outputs. Both Limousine modes share their existing policy. |
| Generation and posting | New independent invoices and parent-generated outputs create drafts. Source-specific locks precede the approval-run lock. The existing posting services execute on the last decision inside the same transaction. Recheck source scope, fiscal period and balancing. A failed posting rolls back the last decision. |
| Approval policies | The December 3 implementation required an enabled policy with at least one level. See the [later direct approval path](#current-invoice-approval). Assigned decisions require actor, branch and revision checks. Historical posted/voided invoices expose workflow history and block repeat decisions. For a rejected draft, a later review starts a new attempt and retains the old history. The draft retains its source reservation. |
| Advance Tax | Keep receipt optional. Use the existing allocation record as the reservation while the target journal is unposted. Revalidate its receipt and available capacity at approval. Ledger-effective allocation starts with the posted target journal. |
| Sales and Workshop | Sales retains its agreed-item reservation and existing posted-invoice delivery guards. The invoice journal includes all saved revenue and cost lines and approval checks the write scope on its branches. Job completion can create a draft. Gate pass requires a posted, live invoice. |
| Rental Settlement | A positive difference creates an invoice draft and records the settlement review using the existing Approved state. The case and agreement reach Resolved when that invoice posts. No-invoice outcomes and credits follow their own existing workflows. |
| Unified list and guide | Shared Approval Status action for every supported source with a refresh after workflow changes. Posting Status is derived from the existing journal relationship, rather than from allocation balance. Open and Closed filters use posted invoices. Updated the bilingual invoice, equipment and transportation guides. |
| Data and schema | The change uses the existing tables and settlement states. No migration or data update. Tenant policy and assignment readiness remain for runtime verification. |

Source checks cover parser diagnostics for modified C# and Angular sources, whitespace, route/permission dispatch and the owner of each final ledger effect. Build, tests, lint and runtime acceptance are pending at the owner's request. Suggested commit messages: `Require document approval before customer invoice posting` (backend), `Use the unified invoice approval action` (frontend), and `Record unified invoice approval contract and source reconciliation` (documentation).

## Findings and original proposal (before owner direction)

1. **Posting depends on the creation path.** Only Equipment Rental and generated Transportation defer the initial posting to an invoice action. Making an Approve button visible alone would leave other sources already posted. Rental/Lease reapproval reuses and revalidates the existing journal. A new draft and an unposted former journal are different cases.
2. **Finishing approval levels and posting are distinct operations.** DocumentApprovalService.cs:347–379 completes the workflow run. SiGmaDbContext.DocumentApprovals.cs:232–245 validates permission and the current approved revision where a policy is enabled. The posting writers apply the financial effect. Display both states. Source-specific permissions remain necessary, including Equipment Finance and write access to the branch.
3. **The common list cannot currently express all these states.** The list DTO has action flags and a journal ID. Open/Closed currently compare allocations with the invoice total. Neither field says who approved the invoice, whether a revision passed, or whether a journal is effective. Workflow status actions are wired for Rental/Lease, Advance Tax, Equipment Rental and Transportation only. The Angular source allowlist and the server hints both limit available actions.
4. **Recommended policy for newly created independent invoices.** Generate/Save reserves the source and stores a draft with no ledger effect. Show an approval status and an independent posting/collection status in the unified list. Reuse the existing review levels if configured. After the current revision clears its required levels, one authorized financial confirmation posts once. Without levels, the same confirmation remains available to an authorized user. Recheck branch, fiscal period, source, accounts and allocations inside the posting transaction. Leave prices, tax, source exclusivity and account selection with the source owner.
5. **Decisions for adoption.** Moving Excess KMs to draft-first supersedes the existing immediate-post contract and needs explicit owner adoption. For Advance Tax, keep the receipt optional, reserve or recheck its available amount across competing drafts, and make the actual allocation atomic with posting. Preserve trip/period/mileage uniqueness while drafts await approval and define when rejected/cancelled drafts release it. For Workshop, distinguish invoiced from financially approved in job closing and gate-pass eligibility. For parent-owned invoices, keep parent approval authoritative unless the parent flow is redesigned in the same change.
6. **Reversal and transition.** Distinguish rejecting a pending revision, withdrawing a workflow decision before posting, unposting and voiding a posted document. Define any allowed financial reversal separately with open-period, allocation, receipt, credit and source-ownership guards. Already-posted documents retain their existing effect and audit links. Classify by effective journal, source linkage, allocations and parent owner before rollout. Do not repost based on an empty approval history.

## Verification boundary

Reviewed the creation registry, list source projection, permission and action dispatch, document approval engine and registry, posting helpers, generating writers and relevant downstream owners. No application files, configuration, migrations or database records were changed. No build, test, lint or runtime action was executed. Runtime acceptance for a future implementation should cover policy on/off, final-level approval versus financial confirmation, changed revisions, concurrent approval or retry producing one journal, refusal outside an authorized branch or in a closed period, duplicate source reservation, receipt allocation and reversal after settlement.
