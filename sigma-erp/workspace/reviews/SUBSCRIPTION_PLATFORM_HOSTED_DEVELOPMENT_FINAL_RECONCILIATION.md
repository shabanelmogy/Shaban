# Subscription Platform Hosted Development Cutover

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Interactive portal development connections and local service restart |

The owner selected the existing hosted Sigma experimental databases for interactive development. The SubscriptionAPI README owns that policy and the portal README and current-state file point to it. The checked-in SubscriptionAPI settings no longer select LocalDB. The ignored development overrides select the verified hosted subscriptions and identity targets. The ERP continues to use its hosted target.

| Service | Verified database | Evidence |
| --- | --- | --- |
| SubscriptionAPI | db_a82a9c_sigmaoperations1 | Generated SQL from the current SubscriptionAPI EF model. The verified database and dbo schema had zero collisions with all 25 model tables and granted the required DDL permissions. Applied 55 create-only batches in one transaction and checked all 25 tables and trusted foreign keys. The existing ERP table count increased from 437 to 462. The SubscriptionAPI context has no migration baseline, and the existing ERP history was outside the setup. |
| Catalogue | db_a82a9c_sigmaoperations1 | The existing development seeder added one product, one edition and the Fleet Evaluation and Professional Monthly plans. Subsequent SQL read confirmed both plans and zero subscriptions and tenants. |
| Security | db34823 | Confirmed the hosted Identity provisioning schema. Copied one matching non-tenant development operator through Identity UserManager, retaining its original ID and password hash. Checked that the resulting operator matches the existing portal Administrator grant. No other accounts were copied. |
| ERP ServerAPI | db_a82a9c_sigmaoperations1 | Verified the connection with SQL and the ERP startup warmup. ServerAPI started on localhost port 7178. |
| Local services | Hosted data | Security and SubscriptionAPI restarted on ports 7120 and 7142 using the saved development settings. Browser acceptance and real tenant provisioning remain pending. |

Verification: six focused Platform tests passed for the operations overview and ERP subscription access. The scoped SubscriptionAPI build succeeded during EF script generation. Verified all three configured SQL connections and listeners on 4201, 7120, 7142 and 7178. No browser run was performed.

No APIs, routes, permission rules, financial calculations, mapper or business payload changes. The change is scoped to the existing hosted development environment. No database reset, deletion, or production deployment was performed. Suggested backend commit: `Use hosted databases for subscription platform development`. Suggested documentation commit: `Record the hosted subscription platform development cutover`.
