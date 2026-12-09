# Equipment rental entry-to-close corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Authorization | Owner requested implementation of the four findings in the December 6 source review |

| Contract | Decision and evidence |
|---|---|
| Returned delivery correction | Permit the existing Change Invoicing Start Date action on an already dispatched and returned note when its asset is prepared for sale. The existing locked date merge preserves the physical custody dates and identity. Keep optimistic date comparison, branch checks, billing limits and sheet checks. The sale-preparation guard still covers new hires and the other write paths. |
| Credit reversal | Require the linked equipment agreement to be reopened before unapproval or void removes an effective credit settlement. Match the owned allocation to the exact posted equipment invoice and receivable line. Reuse the allocation lock shared with close and the existing reasoned equipment reopen permission. Current credits and unrelated closed agreements are unaffected. Surface the reason in the Credit Note lifecycle dialogs and recheck it at write time. |
| Currency | Agreement approval requires an active base currency at currently supported precision. The existing customer billing currency or base fallback remains the owner of the currency choice. Equipment draft preparation and direct posting also reject a non-base currency. The approval projections reflect the posting boundary. Currency changes to previously approved agreements and foreign-currency ledger support require an accounting contract. |
| Quotation choices | Use the existing quotation list's `canCreateMasterAgreement` flag for new selections, with the current saved or routed reference supplied by the editor's existing retained-option path. Preserve both approval checks and duplicate-link validation on save. |

| Concern | Owner and reference |
|---|---|
| Routed document and lookup | UI02 and UI13 routed editors, Workshop Job editor, existing Equipment Master Agreement editor, reviewed quotation list and current scoped lookup. No layout or paging change. |
| Domain actions and feedback | UI09, UI07 and UI22, Workshop Job close action, existing controlled delivery and credit lifecycle dialogs and Reason form. Preserve grants, request scopes and localized business feedback. |
| Writes and settlement | BE08, BE15 and Master4. Existing sales and allocation locks, effective ledger query, approval rules, audit and financial posting owners. No DTO write or schema change. |

Verification targets include the returned-note date correction and denial of custody updates, base and non-base billing, a closed agreement with an owned credit allocation, quotation eligibility and retained reference, scoped compilation and the bilingual in-app guide.

## Implementation reconciliation

| Finding | Implemented behavior and evidence |
|---|---|
| Removed settlement after close | Credit Note approval context and reversal actions share the closed-agreement check. The check uses live tenant-owned allocations with ledger effect and matches the original invoice journal and customer debit. Unapproval and void recheck under the allocation lock used by financial close. The bilingual dialog message directs the operator to the existing reasoned reopen action. |
| Stranded billing after equipment sale preparation | The existing date action merges the request into the current source under the sales lock. The exception applies to billing start on a dispatched and returned note. The other date actions still reject the sale-prepared unit. The regression test checks saved custody values on the tracked update. |
| Currency approval and posting | Agreement approval, common draft preparation and direct invoice posting enforce active base currency. Invoice finance and the unified list consume the same posting eligibility projection. Existing incompatible drafts show a localized blocker in financial status. The two additive read fields are `approvalBlockReason` and `reversalBlockReason`. |
| Already converted quotations | The agreement editor uses the authoritative eligibility flag on the existing scoped list. It merges the saved quotation reference independently from new selector choices. The exact quotation read and save-time duplicate checks remain in place. |

### Verification evidence

- The isolated backend build compiled the Business, ServerAPI and branch access test projects through `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore -p:OutDir=<isolated-output> --filter "FullyQualifiedName~EquipmentBillingTimeSheetSettingTests|FullyQualifiedName~EquipmentRentalCloseCorrectionTests|FullyQualifiedName~CreditNoteAllocationOwnershipTests|FullyQualifiedName~EquipmentAgreementApprovalRevisionTests"`. All 14 selected tests passed. The initial attempt hit locked binaries from the running API. An existing approval test needed the request context restored before inspecting the revision. The service tests use an isolated provider and do not exercise SQL Server transaction locks.
- Angular `ng build --configuration development --progress=false --output-path <isolated-output>` succeeded. `ng test --watch=false --browsers=ChromeHeadless --ts-config <scoped-config>` selected the quotation selector, delivery editor and invoice finance specs. The selector test failed against the original filter and passed after the change. The final run passed all 18 tests and emitted Angular recursive-tick console errors during the run. ESLint passed on the ten touched TypeScript and template files.
- Reviewed scoped diffs and both server localization resources. All eight packet drift checks passed. Shared owners are reused. The credit lifecycle check adds one bounded existence query on approved credits. Finance reads a currency eligibility scalar for a draft with a blocked approval action. No cache, schema, AutoMapper, amount calculation or index change was needed. SQL execution plans and operation timings remain unmeasured.
- The existing guide reader serves revised Arabic and English content from `equipment-rental-guide.ts`. The guide covers quotation eligibility, currency, billing start after return and the credit reversal prerequisite.
- Owner acceptance in the application remains pending. Exercise return and sale preparation before correcting the billing start, reject a new delivery for the same unit, close an agreement settled by credit, verify blocked reversal, reopen with a reason, then verify reversal and outstanding balance. Confirm that another agreement is unaffected. Check the two currency paths and the saved quotation choice in both languages.
- A previously approved agreement with a foreign currency requires a separate accounting correction decision. This change preserves its saved currency. Database, browser workflow, deployment and commits were outside this execution. The root reviewer integrated the scoped changes.
- Suggested commits are `fix(equipment): protect rental billing and financial close`, `fix(equipment): show eligible quotes and financial blockers` and `docs(equipment): reconcile entry-to-close corrections`.
