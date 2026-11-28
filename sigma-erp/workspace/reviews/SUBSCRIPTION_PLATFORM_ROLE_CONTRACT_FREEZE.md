# Sigma Platform Operator Roles

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Security grant resolution, SubscriptionAPI permission enforcement and Angular operator navigation |

| Decision | Contract and evidence |
|---|---|
| Grant owner | The Security deployment administrator assigns exact Identity IDs. Existing OperatorUserIds are administrators, preserving the currently approved grants. Assign operational staff through explicit named role lists. Ordinary tenant/ERP accounts receive no grant. Missing and unrecognized role lists grant nothing. |
| Role matrix | OnboardingOperator receives onboarding read/create/resume. SalesOperator receives quote review. CatalogueManager receives catalogue operations. SubscriptionManager receives subscription operations. Administrator receives all currently defined portal permissions. Multiple explicit roles combine. |
| Cross-workspace action | Quote onboarding and reconciliation require quote and onboarding permissions. Onboarding actions retain their existing API policies. The shell, guide and action visibility use the same effective permission names. |
| Session authority | Sign-in returns the effective permissions for navigation. Security resolves the current permissions on each protected validation along with the identity and stamp. SubscriptionAPI uses only known permissions from that response. The internal validation contract is versioned so mismatched service versions fail closed. |
| Session and persistence | Existing opaque 30-minute identity session, HTTPS, service credential, and in-memory portal token stay in use. No database changes or self-assignable roles. Deploy Security, SubscriptionAPI and Angular together before configuring restricted grants. |
| Two-factor sign-in | A Security account with Identity two-factor enabled must present its authenticator code before either platform UI receives a session. Password and incorrect authenticator attempts use the existing Identity lockout counters. Rotate the protection purpose to revoke portal tokens minted before that check. |
| Evidence | Portal operator freeze, currently distinct endpoint policies, and exact scoped Identity configuration. No external reference governs Sigma staff grants. Master4 authorization contract and UI26 govern permission-aware navigation and server authority. |
