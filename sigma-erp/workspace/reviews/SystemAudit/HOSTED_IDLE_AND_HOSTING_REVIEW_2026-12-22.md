# Hosted idle and hosting review

| Status | Owner verification pending | Scope |
|---|---|---|
| Closed | yes | Trial sites 74 and 75, read-only browser verification |

## Purpose

This record covers the requested hosting-settings review and real elapsed inactivity checks after the session and startup changes. The test used a fresh browser session against the trial frontend on site 75, the security service on site 81 and the ERP API on site 74. No production environment was used.

## Hosting settings review

The deployment account could read and hash the deployed `web.config`, `SiGma.ServerAPI.runtimeconfig.json` and `SiGma.ServerAPI.dll`. All three matched the release package from backend commit [`a587fd21`](https://github.com/hhelwany/SiGma/commit/a587fd211b5bc001b178207b9c4e893c0623f1e4).

Observed application settings were as follows.

| Item | Observed value |
|---|---|
| Hosting model | `outofprocess` |
| ASP.NET environment | `HostedDevelopment` |
| stdout logging | enabled |
| Server GC | enabled |
| Target framework | `net10.0` |
| Explicit ANCM overrides in web.config | none |
| Application initialization element | absent |
| IIS AppHost and application-pool settings | unavailable to the deployment account |

No pool setting, recycle threshold, idle timeout, memory limit or keep-alive workaround was changed. The 503 trigger therefore remains an operational hosting question. The provider or an account with Pool Manager access must correlate the earlier graceful stop at 2026-12-22 11:40:19 UTC with WAS and HTTPERR data before any hosting policy is changed.

## Real elapsed idle checks

Each run started a fresh sign-in after the stated quiet period. The browser sent no requests during the quiet period. It then opened the dashboard, three customer or supplier Credit Note and Debit Note records on desktop width 1366 and mobile emulation width 390, and three concurrent read-only Debit Note requests. No create, update, approval, delete or settings request was sent.

| Quiet period | Login | First Authorization/me | Median detail read | Parallel reads | HTTP or browser errors | Writes |
|---|---:|---:|---:|---:|---:|---:|
| 30 minutes | 200, 5.51 s | 251 ms | 773 ms | 730 ms | 0 | 0 |
| 60 minutes | 200, 5.32 s | 325 ms | 660 ms | 962 ms | 0 | 0 |

Both samples used the same served bundle `main-GDXAOR4S.js`. All 12 detail visits per sample matched the expected record and made one detail request. All three concurrent routes returned HTTP 200. No request interruption, page error or API failure occurred.

The complete sanitized evidence is in [`idle-and-hosting.json`](evidence/Z35-20261222-74/idle-and-hosting.json).

## Conclusions and remaining items

The available demo checks pass after 30 and 60 minutes of real inactivity. They do not prove the provider's IIS idle or recycle policy because the deployment account cannot read the application-pool configuration and the other tenant traffic is outside this test's control. The mobile result is viewport emulation rather than a physical handset.

The financial approval and external hosting confirmation remain open. Any hosting change should wait for the provider's recycle reason and then be retested with the same evidence format.
