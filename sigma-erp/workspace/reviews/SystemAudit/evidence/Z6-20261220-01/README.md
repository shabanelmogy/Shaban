# Z6-20261220-01 — release and hosting readiness

Date: 2026-12-20

## Repository state

- Backend branch: Test
- Backend commit: 67acde4258fc0d06f63ead8768a9b7edaafb6329
- Frontend branch: master
- Frontend commit: a34de1626fc293c3ef3f49a782be689c0a61e4f0
- Phase-six start marker commits were created locally in both repositories.

## Hosted settings

- Shared HostedDevelopment settings file present: True
- Settings file hash: 335E096C7A18D41167B32B2D9922C6C2D0A4A8DD4DCD023F9C3F0B7EC5D72966
- No settings content is copied into this evidence file.

## Checks to continue

- Publish profile destination validation
- HTTP/HTTPS endpoint matrix
- Backup and restore evidence for Security, Subscription, and ERP databases
- Idle-start and 503 timing samples
- Dependency and bundle warning triage

## Current decision

This is a readiness review only. No Production database or Production endpoint was changed.


## Results

- All five Web Deploy profiles passed destination validation.
- HTTP root checks returned 200 for sites 74 and 75.
- HTTPS root checks returned 200 for sites 81, 10, and 14.
- HTTPS checks for sites 74 and 75 failed during TLS negotiation. The trial endpoints remain HTTP-only and require hosting SSL configuration before Production.
- Hosted Security login completed 5/5 times with HTTP 200. Timings were 1168, 595, 567, 552, and 556 ms.

## Phase-six decision

The application package and deployment destinations are ready for another trial deployment. Production readiness is blocked by external SSL configuration for sites 74 and 75, plus backup/restore evidence and human device/printer verification. No application code was changed in this round.

## Follow-up

The next readiness evidence is [Z6-20261220-02](../Z6-20261220-02/README.md). It records build, test, cold-start, and backup follow-up results without copying credentials or connection strings.
