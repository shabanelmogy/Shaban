# Email (SMTP) settings contract

| Status | Frozen |
| --- | --- |
| Owner verification pending | yes |

The 2026-11-23 request (“راجع الشاشة وظبط المطلوب”) and Email(SMTP).png place the default sender configuration, Save, and a recipient-specific test action in scope. Screenshot values are examples. The dated Speed Settings explanation and controller C0431 (sendTestEmail, validatingEmailSettings, saveEmailSettings) resolve the required fields and independent actions. Sigma's delivery service owns the supported port range and outcome semantics. The pinned Odoo reference policy was checked. Speed and Sigma resolve the functional scope.

| Screenshot group | Sigma contract |
| --- | --- |
| Default sender | Required sender address and display name |
| SMTP connection | Required host and integer port in 1–65535, and SSL flag |
| Credentials | Default credentials toggle. Otherwise require username and a stored or newly supplied password. Domain is optional. An omitted password preserves the stored value. |
| Test email | POST SendTestEmail with a recipient and saved settings identity. The recipient is local to the action. The existing delivery service owns SMTP acceptance and message logging. |
| Save | Tenant-scoped GET/PUT Mine, with first-save insert and serialized upsert through the existing settings owner and write lock. |

| Concern | Authority and reference | Decision |
| --- | --- | --- |
| Route and layout | UI1/UI3/UI13, shape 06, Link Accounts and existing Settings workspace | Lazy child, shared tabs, feature title, compact sections, content viewport and fixed Save footer. |
| Access and lifetime | UI10/UI22/UI26/UI28, Settings Workspace 169 contract | Existing tenant-admin route and HTTP owner, one initial-load indicator, independent submitted requests, shared discard confirmation. |
| Read and save | BE16, SingleRowSettingsService and ServiceHelper | Direct singleton read and no read-side insert. Existing entity. Existing endpoint paths retained. |
| Secret response | BE3/BE16, ApiKeySetting write-only precedent | Detail reports a configured flag. List and detail omit the SMTP password. |
| Test | Message Logs contract and MessageDeliveryService | Saved configuration and existing delivery log. Test address remains transient. |

Existing operational SMTP readers retain their contracts. The current change uses the existing schema. Legacy duplicate rows and a filtered unique constraint require evidence of the actual tenant data and migration baseline before a schema change.


## Implementation reconciliation

- Discovery, contract freeze, form and save implementation, route integration, and reconciliation covered the scalar settings workspace. The screenshots and Speed evidence are represented by the sender section, conditional credentials, test section, and fixed Save action.
- The Angular route is `/Settings/emailSmtp`. The shared tenant administrator prefix covers the child. The layout and form section owners handle the tab, viewport, cards, controls, and footer. The Administration guide topic lives in `src/app/modules/UserGuide/content/settings-topics.ts` and covers setup, password replacement, saved-configuration testing, and Message Logs.
- The server uses `SettingsEmailSmtpModelController`, the singleton settings helper, the tenant write lock, and the existing message delivery owner. The AutoMapper profile projects `HasPassword` and preserves an omitted secret on Save. The entity and its persisted fields use the current schema.
- The initial load sends one uncached settings request. Save sends one write and then refreshes the saved settings. The test sends one request and records the outcome through the existing delivery service. Runtime timings and the unique-index baseline remain pending.

| Verification | Evidence |
| --- | --- |
| Source | Scoped Git diffs reviewed in both application repositories and this documentation repository. Whitespace checks passed with Windows line endings recognized. Recipe drift check passed. |
| Angular scoped compilation | `ngc -p ../.codex-build/smtp-frontend.app.json --noEmit` passed for the Settings routes, translations, and guide. The full development bundle did not complete during verification. |
| Angular scoped tests | `ng test --watch=false --browsers=ChromeHeadless --ts-config=../.codex-build/smtp-frontend.spec.json --include=src/app/modules/Administration/Settings/components/email-smtp-settings/email-smtp-settings.component.spec.ts` passed 2 of 2. |
| Angular lint | ESLint passed on the 10 affected TypeScript and template files. |
| Server build | `dotnet build <project> --no-restore -m:1 -nr:false -p:BuildProjectReferences=false -p:OutputPath=bin/CodexSmtp -p:UseSharedCompilation=false` passed for ViewModels, Business, and ServerAPI, using the already built dependencies. The wider dependency build ran out of memory while compiling DataAccess. |
| Server scoped tests | VSTest passed 65 of 65 cases across `EmailSmtpSettingsMappingTests` and `SettingsWorkspaceAdminEndpointTests.Management_action_requires_tenant_administrator_and_is_not_assignable`. The test assembly used the separate output folder. A temporary MSBuild target excluded the unrelated equipment test file that fails to compile without Xunit imports. |
| Owner verification | Open the tab with a tenant administrator, save settings, reload and check that the password field stays empty, then send to a controlled test recipient and check Message Logs. Visual, SQL, and SMTP acceptance remain pending. |

Suggested commits per repository

- Frontend `feat(settings): add SMTP configuration and test email tab`
- Backend `feat(settings): manage default SMTP settings per tenant`
- Documentation `docs(settings): freeze and reconcile the SMTP settings contract`
