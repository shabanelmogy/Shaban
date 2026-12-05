| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-03 |

# Suppliers confirmed fixes reconciliation

The [frozen corrections](SUPPLIERS_CONFIRMED_FIXES_CONTRACT_FREEZE.md) address the seven source findings in the [full-stack review](SUPPLIERS_DOCUMENTATION_REVIEW_FULL_STACK_REVIEW.md). The existing Supplier field, endpoint, report period, signed range, paging and accounting contracts remain in force.

| Finding | Source verification and decision |
|---|---|
| S1 profile access | The route registry builds the Supplier.View route from administrativeDefinitionAccess. The list uses the shared current-session owner, action permissions and post-confirmation recheck. The editor uses the same policy, actual permissions for the three lookup reads, a blocked overlay, read cancellation and independent mutation outcome ownership. The existing API authorization translates inherited CRUD operations. |
| S2 payable mapping | SupplierService now matches Contacts, Supplier subtype, normalized job type zero and Default section. Tenant/live account filtering remains in QueryReport. History after account remapping remains an open policy question. |
| S3 recursive detail | The bounded no-tracking read has the existing SupplierDetailVM/mapper and the four necessary navigation paths. The endpoint, result wrapper and missing result are preserved. View/Edit and the Purchase Return and DocumentCurrency consumers share the same response. |
| S4 repeated aging scan | ToLookup materializes each supplier's group once. The matcher, signs, order, totals, buckets and complete response metadata use the existing owners. |
| S5 dirty close | The editor uses freezeFormState with deferred identity, saving and current-access checks. |
| S6 advance invoice query | The advance section filters the same typed period rows by voucher enum and accumulates its own balance in the original date/ID order. Outstanding filtering follows accumulation. |
| S7 aging errors | Shared StateMessage presents report errors. Existing Search repeats the valid filter. |

## Method dispositions

The Supplier delete wrapper now delegates directly from the list to the inherited operation, with the same success invalidation. Removed the unused Angular tax preview method and the report refresh/lookup pass-through methods. The server delete override keeps its reference and address behavior with direct Task forwarding. The typed create/update wrappers keep their singular result and now carry permission-aware outcome context. The backend Add/Update overrides still own Supplier group semantics. Their additional existence check is retained because eliminating it safely requires a shared typed-reference validation contract. The scoped fix uses the existing base validation and uniqueness owner.

## Experimental data correction

Target verified from the configured host/catalog, earlier owner-approved development evidence and the live schema: SQL5106, `db_a82a9c_sigmaoperations1`, subscription 1007. The preflight counted 35 live suppliers. Eight lacked a group, six had Staff groups and one had a Customer group. All 15 had zero effective posted journal lines. The existing Supplier default group is 10 with exact payable account 194. The other valid supplier group maps to 169. Neither account link needed editing.

The [repair script](SUPPLIERS_EXPERIMENTAL_GROUP_DATA_REPAIR.sql) locked and revalidated the 15 evidenced supplier IDs, checked the default group and exact account slot, and aborted if the supplier scope or effective posted-line precondition changed. The rehearsal updated 15 rows with zero invalid groups and rolled back. The authorized run updated the same 15 rows and committed. The fresh verification found 35 live suppliers, zero invalid groups and 18 suppliers on the default group. Additional checks found zero invalid identities, currency/address/country references or normalized VAT/TRN duplicate groups. The one updated field was Supplier.ContactGroupId. The script's rehearsed old values were NULL for 311/440/449/454/467/468/469/470, 5 for 325/326/340/426/453, 6 for 465, and 4 for 486. These values document original state. Any later undo would require matching the same tenant and verifying each current row against the repaired value and intervening activity.

## Verification and owner handoff

- Source and documentation: packet drift and scoped Git whitespace checks passed. Scope includes the frontend module, Supplier authorization registry and test, guide, backend service and focused regression, and these review/data records.
- Frontend: `ng build --configuration development` compiled the application to a temporary output folder. Five checks ran under Node against the emitted RouteAccessPolicyRegistry for the recorded view allow/deny cases, query navigation and plan restriction. A focused `ngc` type/template check covered the final editor and guide edits. ESLint passed on all 14 changed TypeScript and HTML files. The initial Karma command was stopped during compilation to free memory.
- Backend: the initial filtered command compiled SiGma.Business but stopped before tests when a running ServerAPI process locked its output copy. The application process was left running. The retry built SiGma.Business, SiGma.ServerAPI and the test project into an isolated output directory. `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --output <isolated-output> --filter FullyQualifiedName~Supplier_balance_report_requires_the_default_supplier_account_slot --nologo -m:2 -p:RunAnalyzers=false` passed 1 test with 0 failures and 0 skips. Existing warnings appeared outside the changed scope. A targeted Roslyn build with the EF InMemory fixture independently passed both payable-slot scenarios, rejecting wrong subtype/job type/section and accepting the normalized default slot.
- Schema and runtime: no schema change requires a migration. Browser workflow, access-revocation presentation, print output, and SQL duration/plan measurements still require acceptance.
- Verify Supplier.View with an ordinary reader, independent create/edit/delete grants, revoked access during an open dialog, continued save outcome isolation, referenced-delete refusal and the three report modes. Compare statement advance order and totals, balance filtering/output, and the aging buckets before measuring query costs.
- Guide: the existing bilingual Suppliers guide documents the new action and lookup requirements.
- Suggested commits: `fix(suppliers): enforce profile access and reuse shared actions` for frontend, `fix(suppliers): bound reads and resolve payable slots exactly` for backend, and `docs(suppliers): record corrections and experimental group repair` for documentation.
