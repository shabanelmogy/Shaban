# Z8-03 · Subscription API and portal login check

**Checked at** 2026-12-22T00:20:21.8557546+02:00 local time on the hosted demo.

## Scope

- Followed the earlier intermittent 503 on site 10 with five read-only rounds.
- Tested the portal login on site 14 with the authorized demo account.
- Confirmed the overview data loaded and that **Refresh counts** completed without a load error.

## Results

| Check | Result |
| --- | --- |
| Site 10 root | 302 in all 5 rounds |
| Site 10 Swagger | 200 in all 5 rounds |
| Portal login | Passed |
| Portal overview | Loaded |
| Overview refresh | Passed |
| Browser errors | None observed |
| Data changes | None |

The portal showed 3 companies, 1 active subscription, 0 trial subscriptions, 0 past-due subscriptions, and 1 new quote request. These are demo counters only.

The previous 503 is classified as recovered with continued monitoring. This check does not close the independent financial approval, physical printer verification, SSL, backup and restore, limited-role account, or product-owner Go/No-Go gates.

Raw credentials and tokens are intentionally excluded from this evidence.
