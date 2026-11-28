# Portal Display Preferences Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Display language and theme on the public landing, operator sign-in and administration shell |

The existing public surface contract uses Arabic and English, document direction, and shared light and dark tokens. Sigma UI23 and UI25 keep document direction under the translation owner, and the ERP layout's theme owner establishes `data-bs-theme`. The standalone portal now uses one display-preference service for browser storage and theme updates. The existing `TranslationService` still sets document language and direction. The locale defaults to the browser's primary supported locale or English. The theme defaults to light. If browser storage is denied, both switches continue to apply to the current session. The two persisted values describe display settings only.

The public and administration headers use the same theme state and expose it through their pressed state. Direct sign-in provides a native language switch, and each language button identifies the language of its visible label. The root initializes the small preference service so direct entry takes the saved theme. Translation dictionaries still load with the routes that use them. The README describes the controls. No backend or authentication contract changes are needed.

| Check | Result |
|---|---|
| Build | `npm run build:iis` passed with example HTTPS upstreams. Initial bundle size is 472.83 kB, within the existing 500 kB warning budget. A first implementation that initialized all dictionaries from the root produced 549.50 kB. Initializing the preference service alone removed that warning. |
| Scoped tests | `npm test -- --watch=false` filtered to app component, operator entry, landing quote and registration queue passed 29 tests. The saved theme assertion failed before implementation. Tests cover saved theme and locale, blocked storage, toggling on the public page, language switching at direct sign-in, and sharing theme state across public and operator routes. |
| Lint and source | Targeted ESLint passed on nine TypeScript and HTML files. The layout styles and README were inspected. The standalone portal has no Git root. |

Browser acceptance remains pending for first-paint theme, RTL, and control placement at mobile widths and for blocked storage. Verify both display settings after a reload and direct navigation to the operator login. No browser or deployment was used.

Suggested portal commit message if placed under version control `Persist language and theme across customer portal routes`.

Suggested documentation commit message `Record portal display preference behavior and build checks`.
