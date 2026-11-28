# Settings Profile review

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Tier M. Profile upload, preview, save, and the verified print reader. |
| UI / backend shape | UI06 Settings workspace / BE16 singleton intent with existing list and id-based transport |

See [Profile settings contract](PROFILE_SETTINGS_CONTRACT_FREEZE.md) for
the screenshot mapping and frozen behavior. The consumer register is
`references/settings/PROFILE_SETTINGS_BY_SCREEN.md`, linked from the existing
Settings reference and field catalog. The Common inventory remains the
first-stage record.

## Findings and reconciliation

| Finding | Resolution and source |
|---|---|
| The read failure could be treated as a new profile. | Only a successful empty list enables create. HTTP and unsuccessful-envelope failures expose Retry. The current profile is loaded with a one-row limit, using the backend's newest-first list order. |
| UI advertised SVG and generic image support despite Media rejecting files outside its allowlist. | Two typed FileField controls accept JPEG/PNG up to the existing shared limit. FormSection preserves separate, proportional same-origin previews. FieldError handles required fields and invalid selections. |
| Feature-local uploads could abandon unused files or clear the saved path on removal of the pending picker item. | FileField and DocumentUploadTracker own the file lifecycle. Previously persisted files remain available. The editor protects paths in successful or uncertain submissions and cleans unused draft uploads. Save/discard and cleanup prevent new file actions while pending. |
| The Gate Pass read the oldest live profile although Profile displayed the newest. | The Job service reads the newest live tenant profile for its logo. The Gate Pass continues to handle an absent or unavailable image. |
| No external letterhead consumer verified. | The saved setting is recorded in the per-screen register as a contract gap. Its exact print targets belong to those screens' review. |

## Source evidence and verification

- Speed reference: section 17 of the analysis guide, the Settings screen
  #38 of the dated 2026-10-28 cycle, route R0103, and C0431's independent
  letterhead and logo uploaders. The owner screenshot supplied the labels,
  split pickers and previews. No dedicated print-target explanation was
  identified in the local original Speed guide collection or the pinned
  Odoo comparison.
- Layout and shared owner conformance: UI1/UI3 keep one Settings body scroll
  and the shared heading. UI18 uses FileField and DocumentUploadTracker.
  UI19 uses the inline FieldError. UI22 uses page progress for initial
  read/save and file-local progress for Media. The standard Settings access
  route and admin endpoints apply, and the Gate Pass uses its existing
  Job operation. No new cache, mapping, calculation or migration.
- The bilingual Administration guide includes the Profile topic. The Workshop
  guide links Gate Pass behavior to the saved logo. Scoped verification
  results are recorded below. Manual acceptance remains for upload and
  retry, save and reload, draft discard, RTL, and Gate Pass printing.

## Verification results

| Check | Result |
|---|---|
| Angular development build | `ng build --configuration development` passed after the final Profile template change. |
| Angular scoped Karma | 13 passed in the Profile and shared FileField access specs. The default test TypeScript project includes unrelated failing specs, so this run limited the temporary TypeScript include list as well as Karma discovery. The temporary config was removed. |
| Frontend changed-file ESLint | 9 files checked, zero errors or warnings. |
| Backend Release build and Settings endpoint tests | `dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj -c Release --filter FullyQualifiedName~SettingsWorkspaceAdminEndpointTests` built the server and passed 70 tests. Existing build warnings were reported. |
| Runtime and data | Actual browser use, SQL timing, media storage, and printed output await owner verification. The one-row read was verified in source. No data migration was needed. |

Manual acceptance covers a saved profile and a tenant with no profile. Replace
one image and confirm the other stays, save and reload, then print a Job Gate
Pass with the saved logo and with an unavailable image. Retry after a failed
load and verify Save remains blocked before that read succeeds. Check discard
and the file picker in both LTR and RTL.

The frozen Settings transport still uses the legacy list/create/update
contract. The scope uses the existing first-row order consistently across
Profile and the Gate Pass. Enforcing a unique live row at the database boundary
requires a separate singleton migration and concurrent-first-save review.

The review and implementation were completed in one workstream because the
Profile producer and Gate Pass reader share the same frozen record selection.

Suggested commits:

- Frontend — `fix(settings): harden profile image editing`
- Backend — `fix(workshop): read the current gate pass logo`
- Documentation — `docs(settings): map profile settings to print consumers`

## Opening performance and card layout (2026-11-21)

The owner reported that Profile took too long to open and asked for a layout
improvement. The active route is Settings / profile → lazy ProfileComponent.
The existing Speed evidence identifies the two branding images. This follow-up
uses the current UI06 Settings shape and the BE16 singleton read, with no new
reference behavior or Odoo dependency.

| Path | Before | After |
|---|---|---|
| Required opening read | One HTTP GET through the generic paged list action. It performs `CountAsync` and a separate latest-row query. | One tenant-admin `GET SettingsProfileModel/Mine`, one `IServiceHelper.GetSingleAsync` lookup and a single object or null. The repository retains tenant and soft-delete filters and orders by descending ID. |
| Preview work | Two proportional images in a sequential layout. Intrinsic image dimensions could alter the layout after load. | Two bounded previews with independent browser-managed lazy loading and async decoding. Failed previews keep their space and show a message. Neither preview participates in the metadata loader, validation, or Save readiness. |
| Required state and progress | Profile opened a page load and displayed Retry on read failure. | The same page LoadingService lease ends on success, unsuccessful response, HTTP failure, access loss, or destruction. Only an explicit successful null enables create. Media upload remains file-local through FileField. |
| Save and runtime scope | One existing POST or PUT and shared attachment cleanup. | Same write and attachment owners. The Gate Pass continues to select the same newest live row. |

The cards reuse FeatureTitle, FormSection and FileField with one Settings body
scroll region. The grid stacks based on actual available content width. The
bilingual guide identifies the matching card for each file. The single-row read
is direct with no cache. The existing primary key supports the ID order and the
logical volume is one row per tenant. No additional index is proposed without
a measured plan showing a material scan. No schema migration is required.

For comparable timing on the same development server and tenant, record at
least five cold and five warm navigations before and after. Capture the lazy
route request, metadata request TTFB and full duration, SQL command count,
its actual plan, and the two image requests and bytes separately. The source
target is one metadata request and one SQL query before the editor is ready.
Check both content widths, themes and directions, including a slow or broken
image and retry after a metadata error.

Verification for this follow-up:

- `ng build --configuration development` completed successfully.
- Scoped Karma ran Profile and shared FileField access, 14/14 passed. The
  prior list-shaped reader failed the two specified nonempty/empty cases
  before implementation. The temporary spec configuration was removed.
- Changed-file ESLint passed for seven files with zero errors or warnings.
- Release build and the filtered `SettingsWorkspaceAdminEndpointTests`
  passed 72/72, including administrator enforcement for the new GET.
- Live navigation timing, SQL plan, preview rendering and RTL remain pending.
  The new frontend requires a backend version exposing the new endpoint.

Suggested commits for this follow-up:

- Frontend — `fix(settings): streamline profile opening and preview cards`
- Backend — `perf(settings): read the current profile in one query`
- Documentation — `docs(settings): reconcile profile opening and card layout`
