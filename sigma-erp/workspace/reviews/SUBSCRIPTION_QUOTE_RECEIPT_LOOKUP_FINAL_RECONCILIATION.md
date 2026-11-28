# Quote Receipt Lookup Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Customer quote receipt and protected sales queue search |

The anonymous intake already shows the saved quote ID as a reference such as `#123`. The protected queue previously searched only company name, contact name and email, so the displayed reference could select a different request if its company name contained the same text. The quote receipt now tells customers to keep the reference for follow-up, and the existing sales search accepts that displayed form as an exact positive quote ID. Other search text retains the company, contact and email predicates. The selected status still filters all searches. No anonymous read, new route, grant, data field, pricing action or migration was added.

| Concern | Conformance |
|---|---|
| Filter and guidance | UI4 filter semantics and the approved Workshop Job list inform the labelled filter. The standalone customer portal keeps its existing filter form, state owner, pager and detail link. The Arabic and English labels and the protected in-app guide describe the receipt form. |
| Protected read | BE7 projection and pagination remain in `QuoteRequestService.ListPortalAsync`. Both count and bounded page use the same predicate. The exact lookup uses the existing primary key. The list still reads ID, date, company, contact, email, vehicles and status. The current quote permission and ingress route apply. No production SQL timing was measured. |

| Check | Result |
|---|---|
| .NET build and affected tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to QuoteWorkflowTests, QuoteRequestServiceTests and PortalAuthorizationTests built SubscriptionAPI and passed 15 tests. Before the correction the receipt regression selected a different quote. It now checks the saved ID, an overlapping company name, the active status filter and ordinary text search. |
| Angular build and tests | `npm run build:iis` succeeded with example HTTPS upstreams. `npm test -- --watch=false` filtered to the quote service, quote form, public landing quote and quote-history route specifications passed 10 tests. The service spec checks that the hash is encoded in the HTTP query. |
| Ingress | `node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs` passed 18 tests. |
| Formatting and source | ESLint passed on eight changed portal source and test files. Scoped .NET formatter reported existing initializer formatting in the history and older test sections. Changed code and portal README were reviewed directly. |

Browser and live IIS acceptance remain pending. An authorized sales operator can verify the handoff by submitting a controlled quote, pasting its reference with `#` and opening the result after setting the status filter to All statuses. The local build used example endpoints. No browser, external submission, deployed services, database writes or Git mutations were used. No subagents were used.

Suggested backend commit message `Find an exact quote from the customer receipt reference`.

Suggested portal message if placed under version control `Explain quote receipt follow-up and sales search`.

Suggested documentation commit message `Record customer quote receipt lookup and verification`.
