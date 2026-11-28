# Subscription Workshop Pilot and Expiry Activation

| Item | Value |
| --- | --- |
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Target | Local .NET development hosts and verified hosted development databases |
| Contract | [Workshop pilot](SUBSCRIPTION_WORKSHOP_PILOT_CONTRACT_FREEZE.md) |

## Hosted development data

The SubscriptionAPI database `db_a82a9c_sigmaoperations1` received one Workshop module, one Module-type feature and two plan inclusion rows for Fleet Evaluation and Professional Monthly in a checked serializable transaction. The repair used their existing product and edition relationships and preserved their commercial prices and terms. The pilot maps the documented ERP resource `Workshop` to `WORKSHOP`.

The legacy Sigma company had eight active ERP users under Identity subscription 1007. The unique unlocked Identity administrator's account, ERP user ID and registration GUID matched an active ERP user. The owner chose a private one-month free Workshop plan. SubscriptionAPI created company 3, subscription 3, one private plan and inclusion, and a completed link to the verified owner. The term starts on November 26, 2026 and ends on December 26, 2026 under the exclusive UTC date rule. Auto-renewal is disabled. The operation recorded activation history and an audit entry. The Identity database `db34823` received one approved registry link using the existing company code and identities. Neither operation created users or changed credentials, roles, branches or payment records.

The local ERP ignored configuration enables the existing policy against the local SubscriptionAPI over HTTPS. The SubscriptionAPI internal endpoint returned Workshop access for all three linked development subscriptions. The scoped ERP authorization tests cover the administrator and ordinary-user paths. Operator browser and interactive ERP-login checks remain pending.

## Expiry

Before enabling the existing worker, the hosted database query mirrored the trial, active and suspended term date predicates and found zero due records. The local SubscriptionAPI development override enables the worker. The restarted host ran both bounded candidate queries successfully. The scoped lifecycle tests cover an actual transition and replay on isolated data.

## Checks

- Platform filter covering ERP access, lifecycle and catalogue features passed 20 tests and built SubscriptionAPI.
- ERP authorization filter covering plan access passed 6 tests and built ServerAPI.
- SubscriptionAPI restarted on 7142, ServerAPI started on 7178 and Security started on 7120 in the local development environment.
- The rollout changed ignored development settings and bounded hosted data. Application code, tracked configuration and schema were outside these changes. The changes were completed in the main workstream.

Suggested documentation commit message `docs(subscription): record the Workshop pilot and expiry verification`.
