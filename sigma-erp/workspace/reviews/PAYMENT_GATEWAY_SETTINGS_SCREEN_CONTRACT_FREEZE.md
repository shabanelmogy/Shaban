# Payment Gateway settings screen

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-11-23 |
| Scope | Existing Administration Settings tab and its tenant settings API |

## Discovery and evidence

The request “راجع الشاشة وظبط المطلوب وسجل فى ملفات الاعدادات” authorizes reviewing and correcting the visible settings and recording them in the settings references. `PG-01` is the supplied `PaymentGateway.png`, showing the Payment Gateways tab on the Settings page with an empty form. It establishes the fields and Save action. It supplies no credentials or configured values.

| PG-01 item | Classification | Sigma decision and evidence |
|---|---|---|
| Booking Plugin Payment Method | Explicit, matched | Optional choice using the existing tenant PaymentMethod select lookup. Persist the selected ID as its canonical decimal string in the existing column. Check the same live tenant predicate at save. An obsolete saved choice reads as unselected. |
| Public Key | Explicit, matched | Existing optional text. Keep the current storage and request text normalization. |
| Secret Key | Explicit, partial | Current detail/list responses expose the stored value. Apply the known BE19 item 26 decision. A read exposes only `hasSecretKey` in the detail. A nonblank write replaces the key. Omitted, empty or whitespace-only input preserves it. First save without a key stores an empty value. No clear action is in scope. |
| Payment Link | Explicit, matched | Existing optional text. Keep its current storage and normalization. The source has no provider-specific URL contract or operational consumer. |
| Save | Explicit, partial | Whole-tab save through `PUT /PaymentGateway/Mine`, with one save, retryable errors and no follow-up GET. The current screen silently ignores declared errors and reloads the form after a save. |

Speed evidence was reviewed in order. The 2026-10-27 Analysis Guide §17 covers Settings and access generally. The 2026-10-28 Administration → Settings cycle (`sidebar/24-administration/screens/38-settings.md`) links the captured route, Settings controller and bindings. Its raw controller parses the booking method ID, carries public/private key data and saves the payment gateways section separately (`raw/application.js:107372`, `:107826`). The standalone advanced provider dialog lists additional provider-specific fields outside PG-01. The pinned Odoo 19.0 `payment_providers.rst` credential setup and test mode distinguish storing credentials from enabling and testing a provider. These references supply no Sigma provider, transaction, validation guarantee or posting contract.

## Read, write and access contract

| Decision | Contract |
|---|---|
| Shape and owners | UI screen 06 under Administration Settings. Use the existing Settings route host, feature title, compact form section, content pane and fixed Save. The approved Link Accounts details workspace establishes the bounded editor and shared draft exit. BE16 singleton settings use the existing `SingleRowSettingsService` and `IServiceHelper`. |
| Read | `GET /PaymentGateway/Mine` returns a successful result with null on first open, or the effective tenant row with `bookingPluginPaymentMethod`, `publicKey`, `paymentLink` and `hasSecretKey`. The inherited detail and list paths cannot return `secretKey`. |
| Write | `PUT /PaymentGateway/Mine` accepts method, public key, link and optional replacement `secretKey`; success carries a normal save result. The existing legacy POST uses the same singleton write. Legacy ID-based PUT keeps its existing tenant/ID check and applies the same credential and method validation. |
| Concurrency | Use the existing tenant/entity write lock around participating saves to keep first writes and replacement versus blank-key saves consistent. Reuse the one-save helper and keep the selection and persistence tenant-scoped. |
| Authorization | Keep `/Settings/paymentGatewaySetting` under the existing Settings administrator route. Backend action resolution enforces the existing tenant-administrator requirement for Mine and inherited settings endpoints. UI handles current-session revocation through the existing administration policy. |
| Cache and requests | Read settings directly. Reuse the existing cached `PaymentMethod/GetSelect` and reference watch with one page loading surface. Cache is only for the method reference, never for the credential. Keep drafts during failed saves and use the existing confirmation before discarding edits. |
| Accounting and provider boundary | Configuration only. Speed evidence and PG-01 establish no provider activation, outbound request, account mapping, transaction receipt, payment confirmation, or accounting posting. No operational Sigma consumer was found in the scoped references. |

## Conformance and owner checks

| Area | Source comparison and check |
|---|---|
| UI1/3/13, UI16 | Compare Link Accounts details and Administration Settings shell. Reuse the parent route/tab navigation, child scroll classes, PrimeNG Select and InputText, shared form section and fixed primary action. Check labels, keyboard, Arabic RTL and themes in the running app. |
| UI2/22 and UI26 | Use shared loading and cache binding. Test failed initial load, retry, failed save preserving the draft, and loss of administrator access. |
| BE3/4/16 and BE19 item 26 | Read-only key status, one-way maps and optional replacement use the existing SMTP settings convention. Inspect the read and list response shape, then save another field with the key blank and reopen. |
| Size and timing | A normal open uses one settings request plus a cold/cached method lookup. A save requires one settings request. Scope the method check to an indexed ID, avoid per-row work and record runtime timing as pending. |
| Guide | Record four controls, first save, replacement, retry and the configuration boundary in the bilingual Administration settings guide. |

## Final reconciliation

| Area | Result |
|---|---|
| Scope | Discovery, domain/API, form, route integration and source reconciliation completed. The screen has no records grid, paging, export, provider transaction, or posting action. |
| Source | Four visible controls and Save are present. Settings reads carry a configured flag, and blank input preserves the stored key on both write models. The audit capture already redacts properties containing `secret`. One successful save resets the draft without rereading the settings. Failed writes preserve the draft. The existing Settings administrator route and endpoint permissions cover the setting. |
| Performance | A configured method adds one qualified ID existence check on read or save. Method options use the shared reference cache. Save has no second HTTP request. The tenant write lock protects first saves and replacements. Runtime timing remains pending. |
| Migration | Generated `20261123133205_EnforceSinglePaymentGatewayPerTenant`. Its model changes are restricted to the filtered unique `IX_PaymentGateway_SubscriptionId`. `Up` creates the index and `Down` removes it. |
| Experimental database | Read-only verification on `SQL5106.site4now.net / db_a82a9c_sigmaoperations1`. Applied baseline is `20261122205828_CompleteLimousineSettings`. The intervening Cost Center migration is pending and belongs to a separate change. Tenant 1007 has three live gateway rows. Row 3 is effective by the existing latest-row rule. Rows 1 and 2 both differ from row 3 in their settings. No referencing foreign keys or null deletion flags were found. Confirm which configuration to retain before cleanup and index application. No database rows or migration history were changed. |
| Documentation | Updated the Settings README and field catalog. Administration's bilingual `settings-topics.ts` includes the gateway topic at `/UserGuide/administration`. BE19 item 26 is resolved in source. Generated packets were refreshed through the generator and checked against the books. |

### Executed verification

- Angular `ngc -p ../.codex-build/payment-gateway-frontend.app.json --noEmit` passed for the affected route, guide and vocabulary entry points.
- Angular `ng test --watch=false --browsers=ChromeHeadless --include=<payment-gateway-setting.component.spec.ts> --ts-config=../.codex-build/payment-gateway-frontend.spec.json` passed three component tests. These cover the masked field, a successful save without a second read, preserving a failed draft, replacing a key and retrying an initial read.
- Changed-file ESLint passed on nine Angular files. PrimeNG validated the Select and InputText usage. The native password input retains its browser autocomplete attribute.
- The isolated `dotnet test` run filtered to `PaymentGatewaySettingsMappingTests` and `SettingsWorkspaceAdminEndpointTests` passed 108 tests. Four mapping cases reproduced the credential defect before implementation. The backend test build used isolated outputs and the existing build target that excludes the unrelated equipment spec.
- EF scaffolding and SQL scripting compiled the DataAccess project. The migration Up and Down, designer, and snapshot delta were reviewed. The scoped SQL adds the unique index and its history entry in one transaction. It was generated for review and was not executed. The five mapping cases passed again against the final source. Recipe drift and documentation reference checks passed.

### Owner checks

Open the tab as a tenant administrator in the running app. Save a test key, reopen the screen and confirm that the field is empty while the saved indicator is visible. Save a public key or link change with the secret blank, then reopen again. Verify that the authorized workflow retains the credential status and that the Save, error and retry states work in Arabic and English. Review duplicate configuration ownership and the separate migration baseline before applying the unique index.

### Suggested commits

- Angular: `Fix payment gateway settings editing and mask the secret key`
- Backend: `Make payment gateway credentials write-only per tenant`
- Documentation: `Document payment gateway settings and migration readiness`
