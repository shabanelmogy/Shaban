# Public Quote Form Focus Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Public quote form and receipt keyboard focus |

The existing public portal contract keeps one native, reactive form in document flow. The form now focuses its first visible invalid input after Angular renders validation. When a successful response replaces the form, focus reaches the receipt, which associates its translated title with the saved reference. If the customer has moved focus elsewhere, the receipt leaves it there. Sending another request puts focus back on the company field. HTTP contracts, translations, visual layout and pricing are outside this change.

The focus rule follows Sigma UI27 and the [Web Interface Guidelines](https://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md). The standalone customer portal uses native controls in one document flow, so the ERP overlay and nested-scroll helper does not apply. The component scopes target selection to its own DOM and uses Angular's [afterNextRender](https://angular.dev/api/core/afterNextRender) to wait for the new view and validation attributes. The existing bilingual inline validation and receipt guidance remain the user-facing instructions.

| Check | Result |
|---|---|
| Build | `npm run build` and `npm run build:iis` passed. IIS configuration used example HTTPS upstreams. |
| Affected tests | `npm test -- --watch=false` with quote-form, landing-quote and public-subscription-service specifications passed 10 tests. The first invalid field assertion failed before the change. Cases check invalid and fractional input, one submitted request, receipt focus, reset and preservation of focus outside the form. |
| Lint and source | ESLint passed for the TypeScript implementation, native template and spec. Reviewed the three files directly because the standalone portal has no Git root. |

Keyboard, mobile scroll and screen-reader behavior in a real browser remain pending. Use an invalid submission, a successful receipt and Send another request in both languages. No live request, browser, deployment, database or Git mutation was performed.

Suggested portal commit message if placed under version control `Keep keyboard focus through public quote validation and receipt`.

Suggested documentation commit message `Record public quote form focus and scoped checks`.
