# Credit Notes — On Account allocation reconciliation

| Decision | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Credit Notes list action, settlement dialog, allocation API and ledger links |

## Source comparison

| Concern | Result |
| --- | --- |
| Screenshots 10–12 | The On Account row action opens a settlement dialog with credit amount, target type and number, booking when resolved, date, description, original amount, already allocated, allocation input and target due. It displays the selected total and source remainder and supports Save and Excel export. |
| List | The grid displays the saved document amount. The ListVM adds `CanAllocate` for the action. Availability is calculated for the current result page. |
| Financial write | Under the shared ledger allocation lock, validate the posted note and each open debit against the same customer, account, applicable branch and base currency. Include eligible customer opening debits. Recheck exact amounts and expected source availability. Write paired references to the existing ledger entries in one save. |
| Access and lifecycle | `CreditNote.Allocate` depends on `CreditNote.View`. Save checks transaction access on the note branch. Company-wide opening balances follow administrator access. Standalone settlement links block unapproval and void while active. The opening-balance journal keeps its existing active-allocation replacement guard. |
| Shared owners | Reuse the action menu, editor dialog, editable collection table, exact monetary helpers, Excel export and ledger allocation model. Allocation VMs use scalar projections and the existing ledger schema. |
| Documentation | The bilingual Credit Notes topic on the existing user guide route covers the new workflow. The future review of opening balances across screens is tracked under SUS-003 in the shared review register. |

## Verification boundary

| Check | Result |
| --- | --- |
| Backend build and tests | The scoped `dotnet test` build compiled the API, business, data-access and test projects. All 13 Credit Note and Opening Balance authorization tests passed. |
| Angular build | `npm run ng -- build --configuration=development --output-path ../.codex-build/credit-note-allocation-angular` succeeded. |
| Angular tests | Three tests passed with ChromeHeadless using an isolated TypeScript spec configuration. Coverage includes two allocation dialog cases and the existing list smoke test. The default spec configuration reported existing type errors in unrelated fixtures. |
| Changed-file lint | ESLint passed for the 11 changed Angular application files and the new dialog spec. |
| Sources | Reviewed scoped backend, Angular and documentation diffs. The recipe drift check passed for all eight packets. |

The backend test command used this filter:

```powershell
dotnet test SigmaBackend/tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --artifacts-path .codex-build/credit-note-allocation-check --no-restore --filter 'FullyQualifiedName~CreditNote|FullyQualifiedName~OpeningBalanceBatchAdministratorAuthorizationTests'
```

The settlement tests exercise the business writer and persisted balance rereads in the test store. The in-memory adapter substitutes for SQL Server transaction locks. A single workstream covered both layers because the action, permission and settlement payload share one contract.

The owner check is to open an approved On Account note with available base-currency credit, partially settle a posted customer opening debit, reopen it to verify both reduced balances and export the displayed rows. Also verify a branch-only actor cannot select a company-wide opening balance. Live application and SQL concurrency acceptance remain pending. The new list availability read is batched per page and the target reservations are aggregated by ledger line. Query timings and execution plans have no live measurements in this change.

## Suggested commit messages

- Backend — `feat(credit-notes): settle on-account credits against open debits`
- Frontend — `feat(credit-notes): add on-account allocation dialog`
- Documentation — `docs: track opening-balance allocation across screens`
