# Trial review and company archive reconciliation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |

The [frozen contract](SUBSCRIPTION_TRIAL_REVIEW_AND_COMPANY_ARCHIVE_CONTRACT_FREEZE.md) supersedes the earlier public intake and company disposition decisions. Existing quote conversion and direct company registration keep their entry points.

| Workflow | Implementation evidence |
| --- | --- |
| Public submission | The existing public POST stores a pending company and reserved address. The receipt has no company identifier or credentials. Existing rows were never inferred to be requests. |
| Review and approval | The review list uses the company grid. Operators open the existing wizard, choose a published ERP plan with a trial duration and complete onboarding on the original company. The lease and registration ID support recovery after partial failure. The trial uses the approved duration and starts on the UTC date when both account activations have succeeded. Setup-only continues to use normal free activation. |
| Company archive | Archive and restore retain references and log the operator. Current terms and unfinished onboarding prevent archive. Archived companies retain details and history, and must be restored before subscription changes. |
| Design and data | Reused UI 01 directory, UI 03 wizard and shared confirmation. The specialized backend transitions use the existing tenant and subscription services. Queries use the existing bounded search and paging. No mappings, billing changes or additional indexes were needed for this change. |

The EF migration `20261126143602_AddTrialReviewAndCompanyArchive` applied to the verified hosted development database `db_a82a9c_sigmaoperations1`, after the recorded renewal migration. The checked SQL added four nullable columns in two tables and one migration history entry. Verification found four columns, three existing companies, zero company/onboarding values backfilled, and one eligible published ERP trial plan: Professional Monthly, 14 days, with a Workshop inclusion. EF reported no pending model changes.

Targeted `.NET` tests covered intake and server permissions, archive and restore, registration retry and original company preservation, subscription lifecycle and ERP access. All 57 passed. Development proxy and IIS configuration tests passed all 23 cases.

Angular `npm run build` passed with the existing initial bundle and overview stylesheet size warnings. The scoped `npm test -- --watch=false` run for TenantRegistration, landing, public subscription service and Operations overview passed 47 tests in eight files. ESLint passed on 35 operator and public vocabulary files. The eight-packet drift check and scoped whitespace checks passed.

Manual acceptance remains: submit a disposable public request, open **Trial requests**, approve the same company, sign in as its ERP manager and confirm the trial end date. Verify an ineligible archive, then archive and restore a separate disposable company with no open subscription. No deployment or CustomerMVC traffic switch was performed. The bilingual **Platform guide** describes the workflows. Root owned backend, ingress, migration and integration, with a separate Angular operator workstream.

Suggested commits: `feat(subscription): review public trials and archive companies` for SigmaBackend and `docs(subscription): reconcile trial approval and company archive` for the documentation repository. The portal workspace has no Git metadata.
