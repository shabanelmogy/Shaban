# Customer Portal Product Experience Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | [Public experience contract](SUBSCRIPTION_PUBLIC_EXPERIENCE_CONTRACT_FREEZE.md) |

| Area | Result |
|---|---|
| Hero | `LandingHeroComponent` owns three manually controlled slides with named direct selectors, wraparound arrows, live content text and localized labels. The selected slide survives a language change. The page renders one image with responsive candidates at a time. The existing rental photo is reused, and two original photos show leasing and workshop scenes. The smallest new candidates are about 32 kB and 42 kB. |
| Product and quote journey | `ProductJourneysComponent` shows an illustrative rental from quotation to invoice, with example values for each stage. Each business segment links to the real published plans. The public quote area explains the receipt, offer review and company setup after agreement. The page and portal README provide bilingual on-page guidance and setup instructions. |
| Scope | Existing public landing shape, translation and display preference owners, plan comparison, quote form and quote preferences. Speed's public product and process pages inform content structure. Sigma's feature owners establish the supported terms. The dated Speed and pinned Odoo references establish no new public contract. No protected routes, API payloads, mappers, financial calculations, permission changes or migrations. |

Discovery, a scoped contract, frontend implementation, wiring and reconciliation apply. Backend, database and new route phases are outside the slice. The sample entries are illustrative. No authorized demo ERP capture was identified, so verified application screenshots and a visual mobile/desktop pass remain open. The change adds no API calls. Browser image selection and page loading were not measured.

| Check | Result |
|---|---|
| Production build | `npm run build` passed. Initial bundle 473.71 kB. Six new responsive image files were present in output. |
| Scoped tests | `npm test -- --watch=false` with `landing-quote`, `quote-form.component`, `public-subscription.service` and `app.component` passed 15 tests. The carousel regression first failed because the controls were absent, then passed after implementation. Existing tests cover responsive image attributes and plan comparison, quote preferences and the receipt. |
| Lint and source | ESLint passed for landing TypeScript/templates and both touched vocabularies. The eight generated Sigma packets passed drift checking. The standalone portal has no Git root. Changed source, docs and output were reviewed directly. |

No subagents, browser automation, live data writes, commits or deployments were used. Suggested portal commit `Add product carousels and guided rental journeys to the customer landing page`. Suggested documentation commit `Record customer landing carousel and product journey decisions`.
