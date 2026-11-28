# Profile settings contract

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Settings / Profile and its demonstrated print-branding reader |
| Date | 2026-11-21 |

The owner requested review, confirmed fixes and settings documentation by consuming screen. UI06 and the frozen Settings layout own the routed workspace. The logical setting is one branding profile per subscription (BE16 shape). This slice preserves the current Settings workspace transport contract.

| Evidence from profile.PNG | Sigma contract |
|---|---|
| Separate Letter Head and Logo pickers and image previews | Two required saved path controls, with independent selection, shared inline validation and proportional previews. Requiredness is from the existing Sigma form. |
| Distinct previews | Use each field's own saved or draft image path. The displayed sample images are reference content. |
| Settings / Profile | Existing administrator-only route and one whole-profile Save. The screenshot does not establish an automatic-save requirement. |

- Read the first newest settings row from the existing GET list envelope. A successful empty list enables initial POST. A failed GET leaves editing and Save unavailable and exposes Retry. With an existing row use PUT with its ID. Both send only the two existing image paths plus the required legacy update ID.
- Keep the Media storage contract and the route permissions. Use the shared FileField and DocumentUploadTracker. Profile accepts JPEG/PNG up to the existing 5 MiB shared limit. Upload progress is local to each field. Keep previously persisted files when replacing them. Clean uploads abandoned in the current draft after a confirmed discard or successful Save. Preserve submitted files if a transport failure leaves their commit outcome uncertain.
- The Workshop Job Gate Pass uses the logo from the same newest live tenant profile as the Profile screen. It can print without a logo when one is unavailable. The letterhead's print target needs a consuming screen contract.
- UI1/UI3/UI18/UI19/UI22 owners are the Settings shell and FeatureTitle, FormSection, FileField, DocumentUploadTracker, FieldError and StateMessage. Layout reference is the routed Link Accounts workspace. The image preview belongs to Profile's content, with no new upload or scroll owner.

Speed evidence: dated Settings route R0103 and controller C0431 use separate letterhead and logo uploaders. The local analysis guide and captured explanations do not establish a Profile-specific print mapping. The pinned Odoo reference has no directly comparable Profile mapping in scope.

## Opening and presentation follow-up (2026-11-21)

The owner's opening-speed and visual feedback supersedes the list-shaped read
above. Profile uses one tenant-admin GET `SettingsProfileModel/Mine`.
The shared settings helper selects the newest live tenant row in one query.
The envelope carries the row in `entity` or explicit `null` for a tenant
without a profile. The existing POST/PUT write contract still owns changes.

The Profile body uses two shared FormSection cards in a responsive grid.
Each image has a bounded preview and independent FileField. Preview bytes and
decoding are separate from the metadata read and Save readiness. The shared
page indicator remains the single owner of the required read and save. Source
query counts and end-user timing are recorded separately.
