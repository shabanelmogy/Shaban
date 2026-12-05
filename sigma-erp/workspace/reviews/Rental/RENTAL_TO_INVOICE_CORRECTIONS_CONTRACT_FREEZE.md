# Rental to invoice corrections

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-04 |
| Scope | Corrections backed by the end-to-end review and existing contracts |

| Correction | Governing evidence and implementation boundary |
|---|---|
| Late fines and tolls | The customer billing contract makes supplementary events independent of periodic rent. Use settlement case invoice ownership to exclude settlement rows from periodic schedule history. Keep settlement accounting lines and event ownership intact. |
| Source booking retry | UI22 inline feedback and UI28 request identity, using the existing routed editor and its booking prefill owner. Consume pending prefill on the first successful matching load. Normal refresh keeps edited fields. |
| Driver-only completed contracts | Preserve bounded candidate search and its existing per-role half-open coverage. Require coverage only for recipients with eligible positive saved charges. Keep genuinely incomplete or ambiguous coverage visible. |
| Settlement approval | The December 3 unified approval decision owns the draft-to-post transition. Align the bilingual Rental guide and scoped test expectations with the existing writer and the final invoice approval owner. |
| Manual payer safety | The signed charge split owns the payer. A manual total cannot establish a new payer split. Reject manual settlement of a contract with active payable driver charges using the existing split warning pending a payer-specific resolution contract. |

The review used the Speed guides and the dated agreement and invoice controllers, followed by pinned Odoo draft and confirmation evidence. The routed Agreement editor retains the Workshop Job editor's guarded source-read and inline retry conventions. Invoice generation retains the current financial document service, branch gates, bounded queries, exact amounts, locks and transaction. There is no model, AutoMapper, route or migration change in this slice.

Material owner decisions pending include the Hourly booking conversion basis, signed pricing for partial-period returns and the accounting treatment of driver settlement differences. These questions leave the independent corrections available.

## Implementation reconciliation

The invoice source reader excludes case-owned settlement invoice rows from periodic rules and coverage. Pending supplementary charges retain their existing identity and consumption controls. The search prefilter checks continuous coverage only on sides with positive selected contract charges. The regression uses 1,000 completed driver-only agreements and one genuinely due agreement. The existing scan limit remains in force for incomplete contracts. Actual SQL timing remains pending.

The Agreement editor keeps its booking prefill pending until a successful response and invalidates it on booking or context reset. Completion retains the shared guards and loading/error owners. The focused test covers a failed first request, a successful retry and a later refresh after the user edits the draft. No changes to invoice projection, grid columns, API transport, AutoMapper, permissions, persisted snapshots, or schema were needed for these corrections.

A positive settlement still creates a draft and remains Approved until final invoice posting. The Rental guide now documents this in both languages. It also covers booking retry and late charges. The settlement service returns its existing split message when the manual total has unresolved driver attribution. This preserves the customer's balance until the payer-specific accounting policy is adopted.

## Verification and rollout

* Source diff and whitespace checked within the Angular, backend and documentation scopes. All eight recipe drift checks passed. Production code uses its existing services, query scopes and decision owners.
* Backend `dotnet test SigmaBackend/tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter FullyQualifiedName~RentalSettlementPhasesTests` built ServerAPI, its dependencies and the test assembly. The final run passed 19 of 19. Existing compiler and analyzer warnings appeared in other files.
* Angular application compilation passed with `node node_modules/@angular/compiler-cli/bundles/src/bin/ngc.js -p tsconfig.app.json --noEmit`. ESLint passed on the Agreement editor, its specification, and the Rental guide.
* The default Angular test tsconfig pulled in unrelated specification errors despite the include argument. A temporary scoped tsconfig ran the Agreement source-access spec in Karma/ChromeHeadless. The final run passed 15 of 15. The temporary config was removed.
* Owner acceptance remains pending for the mounted workflow and the verified experimental database. Review an eligible late charge after a settlement draft and after the invoice posts, verify no periodic rent reappears, and retry booking prefill following a failed lookup. No migration or database data correction was required for this slice. No commit or release was run.

Suggested commit subjects

* Backend `fix(rental): reconcile settlement sources and protect payer attribution`
* Angular `fix(rental): preserve booking prefill across retries`
* Documentation `docs(rental): record invoice cycle corrections and pending policy`
