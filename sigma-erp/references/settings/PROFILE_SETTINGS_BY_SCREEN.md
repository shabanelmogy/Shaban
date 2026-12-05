# Profile settings by consuming screen

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Producer | Administration → Settings → Profile |
| Evidence date | 2026-11-21 |

Use this file alongside [Common settings by screen](COMMON_SETTINGS_BY_SCREEN.md).
When reviewing a screen with print or PDF output, start with its own row or add a
row once the actual field-to-template path is verified.

| Consuming screen or output | Setting | Coverage | Behavior and evidence |
|---|---|---|---|
| Workshop → Job Card → Gate Pass | Logo (`logoPath`) | Reader verified | `JobController.GetGatePassAsync` → `JobService.GetGatePassAsync` → `JobGatePassDto.LogoPath` → `GatePassComponent` → gate-pass image. The report reads the newest live profile for its authenticated subscription. With no logo path, or if the image cannot be loaded, the gate pass remains printable. |
| Other print screens | Letter Head (`letterHeadPath`) | Saved, consumer unverified | The Profile form loads, previews and saves this path. The reviewed print source has no verified external reader. Record the exact print target and injection point in that screen's review before wiring it. |
| Other print screens | Logo (`logoPath`) | Saved, consumer unverified | The Gate Pass reader is the verified example. Check each screen's real PDF or print template before assigning this setting to it. |

The Common inventory also lists `showLogoInAppReportPrint` and
`allowGatePassPrintWithoutReceipt` as saved settings with no proven reader.
The current Gate Pass logo path has no source dependency on either flag.
Record a separate print rule if a future screen review confirms one.

## Producer details

- The administrator selects one JPEG or PNG up to 5 MiB for each field and
  previews the images separately. The two paths are required by the editor.
- Profile reads the latest live row via `GET SettingsProfileModel/Mine` and
  the shared single-row query. It saves both paths together via `POST` for a
  confirmed empty profile or `PUT` with the saved ID. The authenticated
  backend context owns tenant scope. This direct read has no reference-cache
  registration. The previews load separately using the saved image URLs.
- The shared FileField uploads through `Media` using the `settings-profile`
  folder. Previously saved images stay available. Confirmed discard and a
  successful save can clean unused uploads owned by the current draft.
- Each consuming screen records what it reads, the server or template that
  applies it, where it appears, what happens when absent or unavailable, and
  which printed output needs owner acceptance.

## Source locations

- Producer: `Administration/Settings/components/profile`, `services/profile.service.ts`,
  `SettingsProfileModelController` and `SettingsProfileModelService`.
- Gate Pass: `SiGma.Business/Services/WorkshopOperations/Jobs/JobService.cs`,
  `Workshop/Job/components/gate-pass/gate-pass.component.ts` and its template.
- Review and frozen decisions: `reviews/PROFILE_SETTINGS_FEATURE_REVIEW.md`
  and `reviews/PROFILE_SETTINGS_CONTRACT_FREEZE.md`.
