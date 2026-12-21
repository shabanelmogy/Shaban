# Z8-05 · إغلاق البوابات التقنية وحصر الاعتماد الخارجي

**Checked at** 2026-12-22T00:29:12.9467174+02:00 local time on the hosted demo.

## Read-only stability probe

| Target | Round 1 | Round 2 | Round 3 |
| --- | ---: | ---: | ---: |
| Site 10 root | 302 | 302 | 302 |
| Site 10 Swagger | 200 | 200 | 200 |
| Site 81 root | 302 | 302 | 302 |
| Site 14 root | 200 | 200 | 200 |
| Site 75 HTTP | 200 | 200 | 200 |
| Site 74 HTTP | 301 | 301 | 301 |

## Closed technical items

- The subscription API recovery monitor is stable after the earlier 503 incident.
- Z8-03 already verified portal login, dashboard data load, and counter refresh.
- The hosted release and read-only API checks remain evidenced by Z8-01.

## Remaining acceptance items

- Independent financial sign-off.
- Physical Arabic and English printer verification.
- SSL activation and TLS verification for 74 and 75.
- Backup and restore proof for Operations and the three service databases.
- Hosted limited-role allow and deny verification.
- Product-owner dated Go or No-Go decision.

This closes the technical checks that can be proven from the demo and keeps the phase open for external acceptance. No application or database data was changed.
