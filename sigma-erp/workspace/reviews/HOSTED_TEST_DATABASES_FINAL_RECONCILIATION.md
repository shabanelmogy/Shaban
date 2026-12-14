# Hosted test database initialization and local run

2026-12-13. [Scope](HOSTED_TEST_DATABASES_CONTRACT_FREEZE.md). The owner selected migration of prior test accounts, plans and company links. All three databases already existed. The configured Security and Subscription targets had zero user tables. ERP had 447 tables and three current migrations, so no ERP migration or business write was needed.

| Area | Verification |
|---|---|
| Security | db34823 to db_a82a9c_sigmasecurity. 9 tables, 134 rows including 58 users, 12 roles, 57 assignments, three tenant identities and four historical migrations. 14 secondary indexes and seven foreign keys. Refresh sessions were intentionally invalidated. Database diagram tooling was excluded. |
| Subscriptions | LocalDB SiGmaSubscriptions to db_a82a9c_sigmasubscripton (owner's exact catalog name). 27 tables and 44 original rows, 32 secondary indexes and 25 foreign keys. Then applied the seven indexes in 20261207122500_AddPlatformPerformanceIndexes and recorded the third migration on the target. 39 secondary indexes after migration. |
| Data parity | Separate SQL Server transactions per database. Serializable source reads, empty target guard, transactional dry runs and verified committed copies. Compared ordered table digests, counts, metadata, identity counters, constraints, defaults and indexes before committing. Sources retained. |
| Relationships | All three onboarding records match the registration ID, company, account, subscription, code and active ERP owner. Two terms were already expired, one is eligible and active. No terms changed. |
| Local verification | Development services on 7120, 7178 and 7142 with current settings. ERP warm-up confirmed SQL connection. Browser visited ERP sign-in on 4200, validated operator login on 4201, loaded overview, three plans and three companies with no browser API errors. Two public plans through both the direct endpoint and portal proxy. No tenant credential login. Security rebuilt with zero errors and existing package warning NU1902. No code changes, deployment, full suites or lint in this task. |
| Operating note | Running SubscriptionAPI process has renewal simulation and expiry scanning temporarily disabled. Database check found no due terms. The automated policy blocked the combined restart command for returning to normal flags. Project settings remain enabled for the next normal launch. |

Suggested documentation commit message — Record hosted development database initialization and local verification.
