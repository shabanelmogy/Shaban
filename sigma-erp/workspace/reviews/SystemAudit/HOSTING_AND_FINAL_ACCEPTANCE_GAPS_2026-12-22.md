# Hosting and final acceptance gaps

| Status | Owner verification pending | Scope |
|---|---|---|
| Blocked | yes | Demo hosting evidence and final acceptance gates |

## Current position

The 30-minute and 60-minute real-elapsed demo idle checks passed on sites 74 and 75. The deployed files match the release package. No application or hosting setting was changed during the App Pool review.

## Remaining gaps

| Gap | Evidence available | Required next step | Owner |
|---|---|---|---|
| App Pool policy | Web Deploy cannot read `appHostConfig` or `appPoolConfig`; the control-panel Pool Manager view was not reached | Provide a redacted Pool Manager screenshot or read-only export for site 74 | Hosting account owner |
| Previous 503 trigger | Site stdout shows a graceful stop and a replacement worker, but no WAS or HTTPERR event | Correlate 22 December 2026 11:40:19 UTC with the provider event and resource limits | Hosting provider |
| Physical-device and printer acceptance | Responsive browser emulation passed | Run the approved print and device checks on the target phone, desktop and printer | External reviewer |
| Financial approval | Technical checks only | Record independent financial approval for the current release | Financial reviewer |
| SSL for the HTTP demo sites | Sites 74 and 75 remain HTTP by trial decision | Enable and verify TLS before any production decision | Hosting owner |
| Backup and restore | No current restore evidence for this release | Produce a dated backup, restore it in an isolated trial target and compare the result | Operations owner |
| Limited-account acceptance | Local permission coverage passed | Re-run the hosted checks with an authorized limited account | QA owner |
| Site 10 503 monitoring | Previous incident recovered in the recorded rounds | Continue monitoring and record a clean observation window | Operations owner |
| Final release decision | Current decision remains No-Go for production | Resolve the external gates and record Go or No-Go with owner and date | Product owner |

## Recommended next step

Collect the redacted Pool Manager evidence first. Then ask the provider to correlate the earlier 503 event. After those two hosting items are resolved, run the physical print, limited-account and backup-restore checks in one acceptance window. Keep the demo status separate from the production decision.

This register records open evidence only. It does not authorize a hosting change, a Production deployment or a database reset.

Related records

- [Hosted idle and hosting review](HOSTED_IDLE_AND_HOSTING_REVIEW_2026-12-22.md)
- [App Pool panel review](HOSTING_POOL_PANEL_REVIEW_2026-12-22.md)
- [Phase three-half startup results](PHASE_THREE_HALF_STARTUP_RESULTS.md)
- [Phase eight final acceptance](PHASE_EIGHT_FINAL_ACCEPTANCE.md)
