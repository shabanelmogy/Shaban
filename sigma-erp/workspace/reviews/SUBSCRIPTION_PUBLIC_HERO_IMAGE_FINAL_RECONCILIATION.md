# Public Portal Hero Image Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Contract | SUBSCRIPTION_CUSTOMER_PORTAL_PUBLIC_CONTRACT_FREEZE.md |

The public landing page previously requested the full 1448-pixel photograph at every viewport size. It now uses native `srcset` and `sizes` based on the existing 34rem and 50rem breakpoints and the desktop hero grid. The browser can choose a smaller copy of the same photograph according to its viewport and pixel density. The original remains the high-resolution candidate and fallback. Decorative semantics, the rendered frame and high fetch priority are preserved. The assets use the existing same-origin JPEG static delivery path. [HTML Standard](https://html.spec.whatwg.org/multipage/images.html)

| Asset | Dimensions | File bytes | Reduction from original |
|---|---:|---:|---:|
| `fleet-depot-480.jpg` | 480 × 360 | 43,235 | 86.5% |
| `fleet-depot-768.jpg` | 768 × 576 | 97,252 | 69.6% |
| `fleet-depot-1152.jpg` | 1152 × 864 | 196,453 | 38.6% |
| `fleet-depot.jpg` | 1448 × 1086 | 319,844 | — |

| Check | Result |
|---|---|
| Build | `npm run build:iis` passed with example HTTPS API origins. All four packaged JPEGs decoded at their declared dimensions and matched the source assets by SHA-256. The smallest image was inspected directly. |
| Affected tests | `npm test -- --watch=false` filtered to landing quote, quote form and public subscription service passed 11 tests. The image markup regression initially failed on the absent responsive candidates. `node --test proxy.conf.spec.cjs deploy/iis-config.spec.cjs` passed 18 tests. |
| Lint and source | Targeted ESLint passed for the landing template and spec. The edited template, test and assets were reviewed directly because the standalone portal has no Git root. |

UI29 browser metrics and visual acceptance remain pending. Verify candidate selection, framing and cold-load image transfer in Arabic and English at narrow and wide sizes and different device pixel ratios. The byte counts describe delivered files on disk and are not measured network timings. No browser or deployment was used.

Suggested portal commit message if placed under version control `Serve responsive versions of the public fleet photograph`.

Suggested documentation commit message `Record public hero image delivery and file size verification`.
