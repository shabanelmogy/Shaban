# Subscription Onboarding Lease Renewal

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Existing tenant registration orchestration and waiting budgets |

The direct registration and worklist contracts own saved links, idempotent recovery and the in-progress state. Five sequential Security and ERP calls have individual 30-second timeouts. An attempt can exceed the existing two-minute lease even when each response arrives in time. The registration job remains request-driven.

| Concern | Decision |
|---|---|
| Lease | Renew the existing two-minute lease after each verified remote response and before the next external call. Persist identity and ERP IDs in their existing conditional updates. Guard subsequent renewals by registration, exact lease and unexpired time. At expiry the holder loses ownership. No lease is held open as a database transaction during HTTP. |
| Identity result | Check the returned subscription, owner, ERP user and code against the original identity response before activation. The existing Security response contains all four. |
| Recovery | A stale response may neither extend an expired lease nor start the next step. Preserve already checkpointed progress and reuse the same registration ID for retry. Keep the existing final transaction and idempotent active result. A canceled attempt remains recoverable when its lease expires. |
| Client budgets | Angular and MVC allow three minutes for a registration POST. MVC status and plan reads keep the existing read timeout. Proxies need enough time for the complete POST. No automatic retry or browser persistence of a password. |
| Verification | Use controlled time and SQLite for healthy slow provisioning, expired ownership, and a mismatched link response. Verify existing status and resume tests, targeted builds and Angular transport. No new columns or data operations. |
