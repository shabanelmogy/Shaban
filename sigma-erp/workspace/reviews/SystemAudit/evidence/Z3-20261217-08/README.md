# Z3-20261217-08 · Phase three verification

17 December 2026 · [Attempts](../../QA_EXECUTION_TRACKER.md#wave-three-08) · [Findings](../../DEFECT_REGISTER.md#wave-three-08) · [Previous observations](../Z3-20261217-07/README.md)

<a id="login"></a>
## O45 · Subscription verification and sign-in

The prior hosted failure was a 503 from the subscription check. A single attempt timed out after five seconds by configuration. Historical server logs were unavailable to distinguish an upstream response from a transport timeout.

- Security now issues at most two GETs with a ten-second timeout each. The normal delay is 300 ms. Respect longer Retry-After values up to one second and stop instead of retrying sooner when the requested delay is greater. Eligible responses are 408, 502, 503 and 504. Transient connection failures and timeouts are also eligible. Requests and responses are disposed per attempt. The warning records attempt, elapsed time and failure type without headers or credentials.
- No password submission or token rotation is replayed. An explicit denial remains 403. An invalid reply, another tenant or an exhausted lookup cannot create a session. Caller cancellation ends retries. The refresh client allows 30 seconds for the full operation.
- Targeted dotnet test on SiGma.Platform.Tests passed 37/37. SecuritySubscriptionAccessTests 19, SecurityHardeningTests 6, ErpSubscriptionAccessEndpointTests 6 and SecurityDataProtectionTests 6. The first run exposed a missing typed client in the test provider for two older cases. Restoring that dependency kept both checks active.
- Three console login cases used an in-memory identity store, actual password validation and an HTTP handler substituting for the subscription service. After the first GET returned 503, a matching response issued a session. A second 503 and a different tenant each left the refresh token and last login unset. All three made exactly two internal reads.
- After publishing the matching builds, reproduce an idle start on site 81 with site 10 idle, then repeat warm. Correlate request traces and timings, confirm a single browser submission, check the tenant and load a scoped lease list. A fresh hosted login against this change remains pending.

## O46 · Angular sign-in and session continuity

ChromeHeadless passed 190/190 using Angular CLI test with watch disabled and includes for login, auth services, LeaseAgreement, lease generation and the invoice list. Both HTTP and envelope 503 responses restore an editable form and show a temporary failure in Arabic or English. A manual retry can proceed without an automatic second POST. The refresh test retains the existing session after a transient 503. The component tests replace the login template, so they verify message keys and behavior only.

ESLint passed all eight changed TypeScript files after replacing five constructor injection sites with inject and adapting the service fixtures to Angular TestBed. The existing translation files retain their CRLF line endings.

<a id="billing"></a>
## O47 · Split lease VAT and journal

The server applies the settings rate and currency precision to the complete discounted base schedule before selecting due or unbilled periods. VatPolicy allocates the rounded total proportionally and assigns the remainder to the largest base. An independently calculated supplemental closing invoice keeps its own tax. The preview rebuilds candidates from server data. The invoice uses the sum of the item taxes and retains the rate.

| Ten-day lease at 90 per day | First net | Second net | First VAT | Second VAT | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| Discount 20 | 792.00 | 88.00 | 39.60 | 4.40 | 924.00 |
| Discount 25 | 787.50 | 87.50 | 39.37 | 4.38 | 918.75 |
| Discount 25, first period saved under old calculation | 787.50 | 87.50 | 39.38 | 4.37 | 918.75 |

The annual boundary is 1 January 2026. All three cases ignored an archived rent line. The earlier as-of date matched the first candidate in the full preview. Tests exercised the generation mapper, lease item and header tax, balanced journal construction with persistence disabled, isolated EF InMemory invoice storage, readback and the remaining period. The legacy variant seeded the older saved first amount before the readback. Only matching dates, taxable basis and rate are eligible for reconciliation of a prior standalone calculation or a one-unit rounding difference. A materially changed historical basis is not transferred to a new period.

No live invoice, SQL posting or retrospective correction was performed. The contract-level allocation can differ from rounding a single period independently. Include the two-period example in financial acceptance.

## O48 · Trial consistency and branch scope

Ran the local service assemblies against the previously confirmed trial database using a read probe with rollback. Five pages matched the export source and order. Branch 2 returned 24 leases, one active, no missing labels and exactly one current charge on each detail. Branch 20 returned no rows, details or candidates for this cohort. The deposit history for agreement 45 retained one receipt with zero held and zero received on that view.

| Through | Agreements | Periods | Net | VAT | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| 17 December 2026 | 23 | 35 | 39100.00 | 1955.00 | 41055.00 |
| 3 February 2027 | 24 | 38 | 43800.00 | 2190.00 | 45990.00 |

Each complete schedule matched its own agreement total. The hosted demonstration discount stayed at 20. The 25 example exists only in the regression fixture. No data, schema or hosted configuration changed.

<a id="regression"></a>
## O49 · Operations regression

Backend 9d84887a and Angular 773f8de9 on audit-phase-3. Final SiGma.BranchAccess.Tests run with dotnet test against the new build passed 151/151 in 7 minutes 2 seconds. No skips. The earlier 120-test run and the three targeted rounding cases overlap with this selection and were excluded from the total.

| Test group | Passed |
| --- | ---: |
| Lease agreement reads and termination fees | 4 |
| Lease invoice generation | 17 |
| Outstanding and overdue agreement reports | 41 |
| LeaseWave1, LeaseWave2 and LeaseWave3 | 59 |
| RentalWave2 and RentalWave3 | 30 |

The Angular development build passed in 176.795 seconds. The combined scoped result was 378/378 including the separate 37 platform cases and 190 Angular tests. Documentation recipe and reference checks passed. No application source scope was supplied to the documentation reference checker.

Existing build diagnostics included nullable and test analyzer warnings and NuGet advisories NU1902 for Microsoft.AspNetCore.Identity.EntityFrameworkCore 10.0.9 and NU1903 for AutoMapper 14.0.0. Dependency changes were outside this run. No full suite, production deployment, physical device or print sign-off.
