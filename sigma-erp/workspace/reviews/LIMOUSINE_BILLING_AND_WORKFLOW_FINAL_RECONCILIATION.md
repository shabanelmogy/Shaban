# Limousine billing and workflow final reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-04 |
| Contract | [Billing and workflow corrections](LIMOUSINE_BILLING_AND_WORKFLOW_CONTRACT_FREEZE.md) |

## Implemented findings

| Finding | Current owner and result |
|---|---|
| Invoice eligibility | `LimousineBillingService.PriceAsync` enforces Finished or NoShow for shared generation and draft repricing. Both existing callers supply the trip loaded in the invoice write boundary. |
| Partial tax | The rounded proportional tax is bounded by the net and tax available before and after the part. The 115.00 invoice example consumes 15.00 of tax and clears the balance after five portions. |
| Currency precision | `TaxPolicyService.ResolveTaxAmountAsync` uses `FinancialNumberPolicyResolver` for the trip and quotation writers. Both screens already calculate previews with base-currency precision. |
| Finish correction | `TripBookingListVM.FinishedAt` conventionally maps from the existing entity. It provides action data without changing visible grid columns. The API uses the current stored finish inside the write lock when a correction sends null, and validates an explicit replacement against the actual start. |
| Vehicle type | Dispatch always checks the vehicle type. The setting can skip the overlap portion of the existing validator. |
| Discounted tax preview | The finish and no-show dialogs recalculate after settings and precision load and after charge changes. Manual tax and saved optional zero for unchanged charges retain their behavior. |
| In-app guide | The English and Arabic invoice topic in `limousine-guide.ts` explains the reservation, approval, posting and void sequence through the existing guide reader. |

The implementation used the existing review for discovery and frozen the implementation details before modifying application source. List/DTO, dialog, domain-action, integration and reconciliation concerns were reviewed. Grid columns and filters continue to use the existing list contract. The feature uses its current shared action-dialog, money, tax, invoice and guide owners. No new shared UI component, routes, localization keys, database schema or migration was needed.

## Verification

The Angular development build passed with `npm.cmd run ng -- build --configuration=development`. The Angular unit suite ran the trip list spec with `ng test --watch=false --browsers=ChromeHeadless --include` and a temporary tsconfig limited to that spec. All eight checks passed, including the actual finish, retain-on-save payload, current VAT, manual VAT, optional zero and list access. ESLint passed on all five changed Angular files. The packet drift check passed. Scoped changes were reviewed in the frontend, backend and documentation repositories.

The command below built the backend API, business and test projects and passed all nine scoped tests. The tests used the in-memory provider. Existing warnings appeared in unrelated backend sources and tests.

```powershell
dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter 'FullyQualifiedName~LimousinePricingRegressionTests|FullyQualifiedName~TripBookingGridLayoutAccessTests|FullyQualifiedName~LimousineSettingsWorkspaceTests'
```

## Owner acceptance

On a test tenant, issue two or more invoice parts, approve the final journal, then void and rebill. Correct charges on an unbilled trip whose planned and actual finish land on different dates, and confirm its daily revenue and overtime stay on the correct dates. Verify the discount and tax preview for both workflow dialogs and the dispatch overlap setting. Application acceptance, SQL transaction behavior and before/after performance measurement remain pending. Data access during verification was limited to disposable test fixtures. No subagents were used. No commits, pushes or deployments were made.

Suggested commits

- Backend `Enforce limousine billing and trip workflow invariants`
- Frontend `Preserve actual trip finish and refresh limousine tax previews`
- Documentation `Reconcile limousine billing and workflow corrections`
