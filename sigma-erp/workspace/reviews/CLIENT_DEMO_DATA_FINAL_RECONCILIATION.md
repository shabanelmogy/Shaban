# Client demo data reconciliation

| Item | Value |
| --- | --- |
| Status | Closed |
| Owner verification pending | yes |
| Database scope | Hosted Sigma ERP development, subscription 1007 |
| Date | 2026-12-01 |
| Detail | [Full physical-table inventory and remaining archive references](CLIENT_DEMO_DATA_INVENTORY.md) |

## Scope and decisions

The owner requested a whole-data inventory and repairs to support a client demonstration. The hosted development target was confirmed from ERP configuration, the accepted development evidence and the server's own identity. All 468 tables were inventoried. Scope was resolved through the integer subscription column or the table-per-type parent where applicable. Repairs were restricted to subscription 1007. Review included existing Fleet, Workshop, Sales, Equipment Rental, Currency and Subscription Platform evidence. SQL storage and current application owners established validity. No screen, API, schema, commercial entitlement, posting or onboarding changes were required for the data repairs.

The repair used exact test markers and row identifiers where existing labels were unreliable, preserved references and replaced blanks in master lists with bounded demonstration definitions. Transactions used serializable isolation, rehearsal with rollback, scoped commit, independent checks and a no-op replay. No card values, credentials, source email addresses or contact PII were exported into the inventory or tool results.

## Repairs committed

| Area | Result |
| --- | --- |
| Shared catalog | Corrected 71 legacy labels across branch, country, department, industry, workshop, limousine and supporting lists. Added 40 definitions for countries, departments, industries, job categories, expense types and units. |
| Geography | Corrected the Dubai country label to United Arab Emirates. Kept and marked two unresolved country placeholders inactive because historic addresses and nationality records still reference them. Added three public airport references without inventing route distances or prices. |
| Partners | Added three explicitly fictional customer companies and three suppliers. Linked them to existing company/supplier groups, the demo branch and localities in the UAE or Egypt. Their email domains are reserved for invalid test destinations. |
| Stock | Added eight catalog-only parts and consumables with unit and branch links. Reassigned six older stock items with no live operational references to the active default demo branch. For four legacy stock items the available documents did not establish an approved owning branch. |
| Document numbering | Archived 37 inactive-profile detail rows still marked non-deleted. The active profile and its 38 active rule rows remained unchanged. Document numbers and counters were outside the write. |
| Card data | Applied the current `CreditCardInfo.SetLastFour` storage rule to 79 active or archived records. Verification values were cleared and identifiers became four ASCII digits or blank. Turned off one obsolete verification-code field setting. Card rows and their ownership were retained. |

Sources for public definitions were [UN country and area names](https://unstats.un.org/unsd/methodology/m49/overview), [UN/CEFACT units of measure](https://unece.org/trade/uncefact/cl-recommendations), [Dubai International Airport](https://dubaiairports.ae/en/), [Zayed International Airport](https://www.adairports.ae/en/our-expertise/zayed-international), [Cairo International Airport](https://fly.cairo-airport.com/?loc=cai) and [IANA's reserved .invalid domain](https://www.iana.org/domains/root/db/invalid). The saved-card cleanup follows the existing application contract and the [PCI SSC verification-code guidance](https://www.pcisecuritystandards.org/faqs/1280/).

## Demonstration coverage and open gates

| Area | Available data for an internal demonstration | Gate for a client self-service trial |
| --- | --- | --- |
| Workshop and fleet | Within the prepared ERP tenant there are 76 non-deleted vehicles, 18 jobs, 20 work orders, four maintenance plans and a populated workshop checklist. | The public Professional Monthly plan has a 14-day trial and only WORKSHOP in the hosted plan features. Other modules need the approved plan feature and route configuration. |
| Rental, sales and limousine | Existing records include 40 agreement headers, six bookings, five sales quotations, five sales agreements, eight limousine quotations and 31 trips. The seeded fictional customers and suppliers provide distinct pickable examples. | Use separate trial records for a client, with confirmed access and a follow-through of the intended workflow. |
| Purchasing and stock | There are 22 purchase orders and 29 stock catalog items. The eight new items have no stock balance or invented price. | Four older stock definitions remain tied to the archived branch pending an approved stock-location decision. No opening stock was fabricated. |
| Finance and people | There are 55 journal vouchers, 22 non-deleted invoice headers, 12 payments and 13 payroll lines for internal review. | Historical postings, employee data and ordinary customer records belong to the shared demonstration workspace. An external trial needs an isolated dataset and suitable access. |

The existing hosting database confirms an active payment-gateway row with configuration present in the shared experimental tenant. The check inspected presence only. Of 287 non-deleted partner records with emails, 205 fall outside reserved example addresses. A customer-facing tenant should use sandbox payment and controlled outbound destinations, with the intended plan and branch permissions verified. No customer account, companion identity record, invitation or outbound transaction was created by this work.

The public intake workflow creates a separate trial request. An operator then approves the same company through **Trial requests** and chooses an eligible published plan. This reconciliation verified plan data and read the existing workflow. The new trial's access, provisioning and data seeding have yet to be exercised. See [trial and company archive reconciliation](SUBSCRIPTION_TRIAL_REVIEW_AND_COMPANY_ARCHIVE_FINAL_RECONCILIATION.md).

## Verification

An independent SQL read found 7,755 non-deleted directly scoped physical rows, with records in 308 of the 446 direct-scope tables. Another 17 subtype tables were scoped through their parent and five tables were shared metadata. The audit examined 8,427 non-null relationship instances across 448 populated foreign-key paths, with zero missing physical parents, zero wrong-tenant parents and all 836 declared foreign keys trusted and enabled. References from non-deleted rows to soft-deleted parents fell from 410 to 367. The detail inventory lists the remaining 32 paths. Most are retained documents. One old vehicle is still attached to an archived branch with two open agreements and no explicit owning branch.

All three write transactions were rehearsed, committed and replayed at zero additional changes. Eighteen before/after content checks matched, including agreements, invoice headers, ledger vouchers and details, payment and receipt records, purchase orders, rates, users, role/branch assignments and the numbering profile. Independent checks found six new demo partners, eight new stock catalog entries, zero remaining live rules below the archived numbering profile and zero legacy verification values or invalid saved-card identifiers.

Application builds, test suites, browser checks and deployments were outside the data-only operation. Final client acceptance still requires opening the path with a separately provisioned client role and the authorized sandbox integrations. Suggested documentation commit message is `docs(demo): reconcile experimental data readiness`.

Reproducible SQL defaults to rollback. [Reference and stock-branch repair](CLIENT_DEMO_DATA_REFERENCE_REPAIR.sql), [Legacy card storage cleanup](CLIENT_DEMO_DATA_CARD_CLEANUP.sql).
