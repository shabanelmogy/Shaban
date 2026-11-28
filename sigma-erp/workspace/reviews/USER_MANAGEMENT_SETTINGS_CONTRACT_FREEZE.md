# User Management settings contract

| Item | Value |
|---|---|
| Status | Frozen for the settings editor |
| Tier | M, UI06 Tabbed settings workspace, BE16 single-row settings |
| Owner acceptance pending | yes |
| Date | 2026-11-21 |

The owner screenshot and Speed settings screen 38 specify four Boolean preferences
in two groups and one Save. Speed route R0103 and controller C0431 (2026-10-28)
show the separate whole-page user settings save. Screenshot values are reference
data. The existing editor defaults (all four checked) are preserved after a
successful read explicitly returns no row. A failed or malformed read shows a
retry action and blocks editing and saving. A save failure keeps the draft.

The owner requested a single group for the four simple choices on 2026-11-21.
Show all four fields in one compact section within the Settings shell. Keep the
discard confirmation and the notice explaining that account registration and
sign-in do not consume these preferences. One fixed Save sends the entire form.

The admin-only editor migrates from generic list and record writes to
`GET RegistrationSettings/Mine` returning `Result<RegistrationSettingsDetailVM>`
and `PUT RegistrationSettings/Mine` with only the four Boolean fields. The backend
gets tenant scope from the authenticated context. Its BE16 helper reads and upserts
the latest live row. The filtered unique subscription index prevents concurrent
creation of duplicate live rows. No rows are deleted by the API or this migration.
The inherited endpoint methods retain their existing admin authorization and the
legacy POST delegates to the same upsert. Opening the tab creates nothing.

| Concern | Owning block | Reference and shared owner | Application |
|---|---|---|---|
| Workspace | UI01 and UI03, with the owner's User Management layout decision | Profile settings shell, FormSection, FeatureTitle | One compact section, one shared body viewport and fixed Save |
| Load and draft | UI02, UI10, UI22 | Profile read/retry and shared ConfirmationDialog, page loading and form freeze owners | Direct read, guarded Save, retain a failed draft |
| Store and authorization | BE16, UI26, Settings workspace access freeze | Workshop settings single-row bases, SettingsWorkspaceAdminEndpointRules | One live row per tenant, same admin boundary for both Mine actions |

Tenant onboarding, administrator-managed users, and Security sign-in have their own
contracts. There is no established self-registration entry point for existing
tenants or enforcement consumer for these four fields. Enabling account rules
requires a decision on tenant discovery, provisioning, default access and activation,
Captcha ownership/validation, and application of verified email to existing,
administrative, and new accounts. No account behavior is changed by this slice.
