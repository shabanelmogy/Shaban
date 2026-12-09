| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |

# Support menu remediation reconciliation

7 December 2026. Scope and acceptance criteria are in the [remediation contract](SUPPORT_MENU_REMEDIATION_CONTRACT_FREEZE.md). The implementation addresses findings S1–S5 in the [end-to-end review](SUPPORT_MENU_FULL_STACK_REVIEW.md).

| Finding | Producer and consumer reconciliation |
|---|---|
| S1 · Attachment privacy | Multipart create is the only upload owner for SupportRequestAttachments. FileStore writes outside the web root and the static pipeline rejects the Support folder. The authorized media read resolves to SupportRequest.View, verifies the canonical tenant path and looks up an active request containing the path. Generic Media upload and delete reject the folder. The existing blob reader loads on demand and clears the object URL when its context closes or loses access. |
| S2 · Support navigation | RouteAccessPolicyRegistry now consumes the two distinct View requirements. The sidebar and direct navigation share that registry. The guide remains linked at /UserGuide/support. |
| S3 · Operation grants | The two pages bind Create, View and Edit to the current access contract. Request Close checks its independent grant before confirmation and sending. Mounted editors use the shared EditorDialog access boundary. Read cancellation follows denial or access context change, and old mutation errors are suppressed. Agreement editors require their existing validation endpoint grant. |
| S4 · Shared agreement references | The agreement delete service checks all three live primitive-ID owners. The tenant-level agreement lock serializes reference validation and publication with expiry/name updates, activation and deletion. The corrections' attachment lock remains the outer boundary for their writes. |
| S5 · Preparation progress | Request detail and SLA reads share one dialog progress state. Agreement detail uses its dialog status. Saves use the editor's existing overlay. Lists, export and Close keep page progress. |

Both list VMs and all persisted fields remain as in the review. No AutoMapper, financial calculation, schema or data mutation was needed. The SQL aggregate read in the review found zero saved Support attachments on experimental subscription 1007. With a deployment that already has files in the old public directory, relocate the canonical files into the configured private root before serving them, preserving each saved tenant path. Keep the static rejection in force. The application reads from the private store only.

The existing bilingual [Support guide](<F:/My Work/Sigma/SiGmaAngularFrontEnd/src/app/modules/UserGuide/content/support-guide.ts>) now covers the two list permissions, operation prerequisites and the protected attachment flow. Owner acceptance should check both directions and themes, access withdrawal while an editor/file read is mounted, same-tenant and foreign-tenant requests, multipart cleanup, and two-session SLA writes/delete against SQL Server. The review had no fixtures for saved support attachments and no timing or query-plan baseline.

## Verification

- Source contract check found five expected failures before implementation and five passes afterward. The Angular parser accepted all four edited Support templates. Recipe drift check reported all eight packets current. Scoped Git diff checks used cr-at-eol for the repository's native line endings.
- Angular development build passed with `npm run ng -- build --configuration=development --output-path=.angular/support-menu-audit-build`.
- Server API build passed with `dotnet build SiGma.ServerAPI/SiGma.ServerAPI.csproj --no-restore -m:1 -p:OutDir=<isolated temp directory> -v quiet`. The shared Debug output was locked by a running API process. The isolated retry produced zero errors and 13 warnings in other API areas.
- The three Support access Jasmine specs passed in Node using an esbuild bundle of the actual registry and spec. The original Karma task was stopped when the host was low on memory during the builds.
- The compiled path smoke check accepted the canonical tenant and filename, rejected an unrelated tenant and unsupported extension, and confirmed static-folder rejection. Four checks passed.
- ESLint passed for all 17 changed Angular TypeScript and template files.
- The focused .NET run passed 7/7 with `dotnet vstest` against the isolated test assembly, filtering to SupportRequestAttachmentPathTests and Live_correction_references_block_support_agreement_removal.
- The expanded .NET filter for both test classes completed with 19 passed and 9 failed out of 28. The two diagnosed failures in existing correction tests occurred in unchanged code. EF InMemory rejects the transaction opened by SiGmaDbContext.SaveChangesAsync and cannot translate the nested primitive attachment collection query in CorrectionAttachmentPolicy.ValidateNewAsync. The new SLA application lock bypasses InMemory. A full pre-change test run was not recorded.

## Suggested commits

- ERP Angular — `fix(support): enforce route and editor access and protect attachment reads`
- ERP API — `fix(support): secure attachments and preserve agreement references`
- Documentation — `docs(support): freeze and reconcile menu remediation`
