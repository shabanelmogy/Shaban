# Transportation module current state

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest round | 2026-12-04, confirmed end-to-end review corrections |

Read the [current full-stack review](TRANSPORTATION_MODULE_FULL_STACK_REVIEW.md), especially **Findings in priority order**, **Manifest, references and workflow**, and **Phase reconciliation and acceptance**.

The seven route families include the agreement, monthly trip sheet, Trips, standalone agreement items, transactions, transaction items and the Transportation invoice entry to unified Invoices. The December generator produces period-owned drafts, preserves monthly/extra charge snapshots and posts through shared document approval. Tax reporting has a matching posted-journal consumer.

The confirmed fixes separate the editable schedule and persisted extras, make locked terms read-only, apply the saved inclusive end to scheduled occurrences, and use visible posted invoice snapshots for the extra-trip billing label. The generator supports billing-month and exact agreement search plus posting status on existing rows and replays. The bilingual guide describes actual standalone transaction items. See the [correction contract](TRANSPORTATION_MODULE_REVIEW_CORRECTIONS_CONTRACT_FREEZE.md) and the full review's implementation section for verification.

Contracts in force include the [agreement handoff](TRANSPORTATION_AGREEMENTS_DOMAIN_API_CONTRACT_FREEZE.md), [module fixes](TRANSPORTATION_MODULE_CONFIRMED_FIXES_CONTRACT_FREEZE.md), [frontend editor contract](TRANSPORTATION_FRONTEND_CONTRACT_FREEZE.md) and the [December billing decisions and implementation record](TRANSPORTATION_INVOICE_MAINTENANCE_EVOLUTION_PLAN.md). The [older module review](TRANSPORTATION_MODULE_FEATURE_REVIEW.md) retains the detailed Speed and prior implementation history.

Pending decisions include zero-rate semantics, handling priced extras outside contract dates, mandatory transaction-item ownership and persisted trip finish/undo semantics. Browser, live database, accounting posting and measured performance remain pending.
