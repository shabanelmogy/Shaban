# Platform Operator Home Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_PORTAL_OPERATOR_HOME_CONTRACT_FREEZE.md |

| Concern | Source and verification outcome |
|---|---|
| Home and onboarding | The RegistrationHome component shows the three existing onboarding steps and puts Create company and admin in the shared FeatureTitle slot. It keeps existing lookup authority and opens the exact validated reference. Invalid input has a visible error and an associated accessible invalid state. |
| Role aware navigation | PlatformNavigationService owns the bilingual catalogue, quote, subscription, company and finance destination list consumed by the header and home. The header retains the guide. Existing route guards and server-side permission checks retain control of access. |
| Sign-in return | The login component uses the Router URL tree to validate a primary route under the admin prefix. It retains query and fragment, excludes the login destination and auxiliary outlets, and defers route existence and destination access to the Router. It replaces the login URL after success. |
| Reference and layout | Reviewed Speed's October guide and dated R0080 route, pinned Odoo Rental Orders dashboard and the Sigma ERP dashboard. The result is an action launcher under UI1, UI3 and UI26. The portal's shared title, buttons and theme tokens own presentation. The workspace uses a bounded content region and responsive semantic links. No screenshot was supplied. |
| Data, requests and schema | The operator home starts no request and displays no derived metrics. Lookup and destination requests continue through the existing Angular services. No storage, cache, mapping, entity, database migration or domain change. |
| Guide | The bilingual /admin/guide uses the updated company setup text and the existing steps and recovery instructions. The portal README describes role-specific navigation and sign-in return. |

Phases 0, 1, 5 and 6 apply. There is no grid, editor, report or domain command in this slice. View uses local session state and translation synchronously. Create and lookup navigate to existing screens. Edit and delete are not part of this entry point. Navigation extraction is shared by the header and home.

| Check | Result |
|---|---|
| Regression before implementation | The real Angular Router discarded the valid finance invoice URL and went to /admin. The old home also lacked the permitted workspace links. |
| Build | npm run build succeeded without warnings. |
| Scoped tests | npm test -- --watch=false with operator-entry, platform-session, finance routes and registration service specs passed 16 tests. Tested sign-in URL restoration, permission denial, invalid destination handling, restricted navigation and valid/invalid same-reference lookup. |
| Lint | ESLint passed on the changed Angular TypeScript and template files. |
| Sources and recipes | Reviewed the scoped application files directly because the sibling Angular workspace has no Git root. Reviewed the new review documents in the Shaban documentation repository. All eight recipe packets passed the drift check. |

For browser acceptance, open the operator home with accounts from the onboarding, sales and finance roles. Check small-screen and RTL layout, keyboard focus, the registration steps, and a deep link through a fresh login. Local build and isolated Angular tests do not establish browser, live backend or production acceptance. No subagents, full suites, deployment or commits were used.

Suggested portal message if placed under version control: `Streamline platform entry and preserve guarded deep links`.

Suggested documentation commit message: `Record operator entry and navigation acceptance evidence`.
