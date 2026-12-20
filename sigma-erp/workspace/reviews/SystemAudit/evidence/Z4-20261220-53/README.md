# Z4-20261220-53 · 503 mitigation and hosted retest

## Scope

This evidence records the post-deployment verification of the bounded retry added to `ErpPlanAccess` and the 10-second hosted client timeout. The five trial sites were published before the probe. Site 74 and Site 75 remain HTTP trial endpoints. The probe used the demo account and read-only stock summary requests. No hosted data was written.

## Results

- All five trial sites reported successful publication.
- Login at Site 81 returned HTTP 200.
- Five consecutive authenticated stock-summary reads at Site 74 returned HTTP 200.
- The first read after deployment took 32,578 ms and the next four took 853, 783, 631 and 649 ms.
- After a 35-second idle interval, login returned HTTP 200 in 881 ms and the stock summary returned HTTP 200 in 682 ms.
- No HTTP 503 occurred in the post-fix probes.

The first post-deployment delay is consistent with trial-host cold start. The bounded retry prevents a single transient SubscriptionAPI response from becoming an immediate ERP 503. It does not remove cold-start latency, and the original upstream trace is not available from the host.

## Code change

`ErpPlanAccess` now retries one transient 408/502/503/504 or connection/timeout failure, waits at most one second or the bounded `Retry-After`, and logs the failed attempt. The named client timeout is 10 seconds. Forbidden responses remain an immediate subscription denial.

## Reproduction command

See `checks.txt`. The command intentionally records only status, duration and response size. Tokens and passwords are not written to evidence.
