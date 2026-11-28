# CustomerMVC retirement release candidate r3

| Item | Value |
| --- | --- |
| Date | 2026-11-27 |
| Status | Blocked |
| Owner verification pending | yes |
| Scope | Local IIS redirect and ServerAPI publish fixes, candidate packaging, and hosted acceptance handoff |
| Evidence | [Redirect contract](SUBSCRIPTION_PORTAL_MVC_REDIRECTS_CONTRACT_FREEZE.md), [previous candidate and source provenance](SUBSCRIPTION_CUSTOMERMVC_RC_R2_FINAL_RECONCILIATION.md), [Phase 5 runbook](SUBSCRIPTION_CUSTOMERMVC_RETIREMENT_PHASE5_EXECUTION_RUNBOOK.md) |

## Changes

- The IIS method expression now anchors the whole alternation, restricting legacy document redirects to GET or HEAD. The Admin root canonicalizes mixed-case document requests. The lowercase Angular route continues to reach the SPA, and legacy POST on any Admin casing returns 303 so the next request is a document read.
- The ServerAPI project excludes appsettings.Local.json from publish through the same SDK metadata as Security and SubscriptionAPI. Local build output still receives the override. Scoped Release publish was exercised from the extracted snapshot with a synthetic empty local override and verified the file in build output and its absence from publish output.
- The hosted runbook now covers the current 58-path/68-method ingress baseline, keyboard and carousel acceptance, public plan comparison, quote intake, and identification of the compatible rollback package by checksum and unified trial writer. The accepted AED renewal environment gate remains in place.

## Candidate contents and verification

The candidate is stored under `F:\My Work\Sigma\SigmaBackend\artifacts\rc-2026-11-27-r3`. Both r2 source archives were verified before updating their three changed paths. Their r3 source manifests contain 6,953 backend and 222 portal files. Every extracted source file was checked before building. The unchanged SubscriptionAPI, Security and transitional CustomerMVC ZIPs retain their r2 bytes and hashes. ServerAPI and the local portal were freshly built. The only changed file among the 78 portal build outputs is the generated IIS configuration.

| Archive | Files | SHA-256 |
| --- | ---: | --- |
| `SiGmaCustomerPortal-local-rc-r3.zip` | 78 | `051DE8CA6AFCA0C14E99EC5B63630BB79AC3801F5DE9911D45BA8843F858FD3A` |
| `SiGma.ServerAPI-release-rc-r3.zip` | 135 | `699E7E201216878368EBE11D66EF079E136C5D02D0AAA217D217F50A63E52F33` |
| `SiGma.SubscriptionAPI-release-rc-r2.zip` | 66 | `FE4FE28C4348BFDC48EE1764B7A061E1959D548F6718A605823ABD6B440808F1` |
| `SiGma.Security-release-rc-r2.zip` | 64 | `79FAE7139C4C7A8401C5ECAB698E81B162BA3852CFE625EE720DDE5A85ABACB0` |
| `SiGma.CustomerMVC-release-rc-r2.zip` | 204 | `1CD6A0885DE5B2043D0FA35918B6082B167499B8D2AEF52C858D187D2EB0F7D5` |

`SHA256SUMS.txt` SHA-256 is `E8CDB5D8AFEFE7AAD4D667C45745DE849EEEA2935F9EBEB58DF77DF071B6C015`.

The directory contains `release-files.tsv` with file-by-file fingerprints and a `SHA256SUMS.txt` inventory covering both source archives, all five deployable archives and the three manifest files. The five deployable ZIPs were reopened and each file checked.

| Check | Result |
| --- | --- |
| Regression reproduction | Proxy tests reproduced the unmatched method alternation and mixed-case Admin behavior before each fix. MSBuild originally reported PreserveNewest for the ServerAPI local settings publish item. |
| Node and ESLint | All 24 scoped proxy and IIS tests passed after the final change. Targeted ESLint passed for the two changed CJS files. |
| Angular scoped regression | All 39 tests across six tenant registration and operations spec files passed on the r3 source snapshot. |
| Build and packaging | Local Angular IIS build and ServerAPI Release publish passed. Existing Angular bundle and dashboard stylesheet budgets warn; existing compiler warnings remain. |
| Scoped review | Code and docs diffs passed whitespace checks. Eight Sigma recipe packet checks passed. No change was made to database schema or application data. |
| Hosted execution | The four target HTTPS origins are unconfirmed. This local portal candidate still targets localhost. Host build, capture of the active package and IIS bindings, restore rehearsal, Phase 5 browser and ERP acceptance, traffic switch, and MVC removal remain pending. |

Suggested commit messages

- Backend — Exclude ServerAPI local settings from publish output
- Portal — Anchor legacy IIS methods and normalize Admin root redirects
- Documentation — Record CustomerMVC candidate r3 and hosted acceptance cases
