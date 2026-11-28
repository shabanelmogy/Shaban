# Subscription Portal Operator Workspaces Design Reconciliation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [Operator workspaces design](SUBSCRIPTION_PORTAL_OPERATOR_WORKSPACES_DESIGN_CONTRACT_FREEZE.md) |

| Area | Finding and result |
| --- | --- |
| Reference | The earlier portal change covered the dashboard and shell. The operating routes still used the original list and record layout. The directly supplied ERPSYSTEM TenantManagementPage, TenantCollectionView and TenantEditorWorkspace establish the collection controls, filter surface, card view and draft summary. Their design is adapted to the portal's existing typed and permission-filtered owners. |
| Collections | Company directory, company registration queue and subscriptions now share the collection layout. The directory offers table and card views. Company directory and subscriptions use URL criteria and preserve them on detail and return links. One direct data request serves both directory views. |
| Editor | The existing step form uses a compact step strip, a bounded editor surface and a live summary. The summary uses company, address, selected plan and administrator email. The registration reference, confirmation, recovery, quote and activation flow still use their existing owners. |
| Records | Company details use company, registered administrator and ERP usage sections. The registration tracker groups the record and its collapsible technical details while keeping the existing recovery and sign-in actions. Subscription details separate terms, actions and history. |
| Grid fields | Company table and cards use Company, Address and Status from company, subdomain and status. Subscription table uses Company, Plan, Status, Term end and Next billing from company, plan, status, endDate and nextBillingDate. Existing record IDs support navigation. Queue columns and stored states retain their contract. |
| Shared adoption | The portal FeatureTitle, StepForm, PortalPager, reactive forms, navigation and route guards remain the integration points. A shared collection helper owns normalized URL criteria and cancellation for the two numeric-status lists. The registration queue keeps its existing string-status owner. The shared scoped styles cover the targeted collections and records. The bilingual guide adds collection and editor instructions. |
| Usability evidence | The source review considered link semantics, named controls, focus scroll regions and URL state using the [Web Interface Guidelines](https://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md). Desktop, mobile and RTL visual results are pending browser acceptance. |

Applied discovery, UI contract freeze, collection, record presentation and integration checks. API routes, data projections, persistence, migrations, mapping, write rules and financial calculations were outside this UI change. Existing operational reads remain direct. Switching directory view issues no read, and a new criteria request supersedes an older one. There are no new API endpoints or data queries. SQL timing and browser measurements remain pending.

| Check | Result |
| --- | --- |
| Production build | `npm run build` passed with the final workspace sources. |
| Tests | The scoped Angular run passed 43 cases in five files. The new URL-state and draft-summary assertions failed against the old code, then passed with the redesign. Recovery navigation, worklist routes and the existing API contracts were also exercised. |
| Lint and packets | ESLint passed across 23 changed TypeScript and template files. All eight recipe packets passed drift validation. |

The standalone Customer Portal workspace has no Git root. Scoped app sources and the separate documentation artifacts were reviewed directly. Suggested portal change message `Align company and subscription workspaces with the ERPSYSTEM reference`. Suggested documentation commit `Record the operator workspace reference and verification`.
