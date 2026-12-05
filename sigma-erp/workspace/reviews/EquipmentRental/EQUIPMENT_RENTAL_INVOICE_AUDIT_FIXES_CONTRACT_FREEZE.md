# Equipment invoice audit fixes

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Authorization | Owner requested the fixes recorded in the setup-to-invoice audit on 2026-12-04 |

| Finding | Consumed contract |
|---|---|
| Duration evidence across due windows | Preserve due schedule, complete approved-sheet evidence and nonoverlapping duration coverage. When an uncovered due window lacks a contained sheet but a larger uncovered range within the same cutoff includes the approved sheet, advise manual Delivery Billing and identify a concrete delivery and date range. The existing notice transport owns this feedback. |
| Rounded zero | Reject zero totals in the common preparation path before linking sheets or reserving dates. Future accumulation of sub-minor-unit charges requires separate finance rules. |
| Business calendar | Use the tenant's existing Common Settings UTC offset, as represented by the time-zone enum, for equipment cutoff, manual invoice date, dispatch, return and time-sheet approval. UTC is the fallback when the setting is missing or invalid. Date transport stays calendar-only. A blank due cutoff or manual preview end means the tenant's current day. An explicit date still passes the same authoritative future check. The configured offset is static, so this change does not add daylight-saving rules. |

| Concern | Canonical block | Existing owner and conformance |
|---|---|---|
| Due workspace and manual action | UI13, UI19, UI22 | Existing Equipment due route, shared filter and billing dialog. Reuse inline API feedback and existing Preview/Generate grants. |
| Persistence and money | BE8, BE15, Master4 | Existing Equipment draft preparation and transactional save, with shared rounding and VAT. No migration or posting change. |
| Operation and date handling | UI17, Master5 | Existing date-picker directive and date-only transport. Fresh tenant settings lookup, no new cache or endpoint. |

## Implementation and verification

- The due workspace retains the existing row contract. When the larger range can be billed, the notice replaces the generic empty result and identifies one delivery and its usable dates. The shared draft preparer rejects a zero total for both single-delivery and batch creation before recording coverage.
- The company date is read once per invoice operation. An omitted manual end date is capped by actual return. Existing permission gates and saved coverage still govern all writes. Delivery and time-sheet approval use the same date rule. The bilingual equipment guide describes the new defaults and guidance.
- Server build and filtered tests ran through `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter "FullyQualifiedName~EquipmentBillingTimeSheetSettingTests|FullyQualifiedName~DeliveryNote|FullyQualifiedName~EquipmentTimeSheet"`. Business, ServerAPI and the test project compiled. Six tests passed using the isolated in-memory provider. The initial test run stopped at missing required fixture fields, so a clean red-green sequence was not recorded.
- Angular development build passed with `ng build --configuration development --progress=false`. The ordinary Karma test invocation encountered existing compilation errors from unrelated specs covered by the shared test configuration. Retrying `ng test --watch=false --browsers=ChromeHeadless` with a temporary test configuration and include paths scoped to Delivery Note billing and detail access ran 13 tests successfully. ESLint passed on 12 touched frontend files.
- A fresh lookup of the configured offset adds one scalar settings read per operation. Due search continues to batch source and coverage queries. No new cache, schema migration, index or measured latency claim. Browser workflow, midnight in a configured tenant and SQL Server write acceptance remain pending.
- Suggested commits: `fix(equipment): validate rental invoice periods and totals` for the backend, `fix(equipment): show billing guidance and company date defaults` for Angular, and `docs(equipment): reconcile invoice audit fixes` for the guide repository.
