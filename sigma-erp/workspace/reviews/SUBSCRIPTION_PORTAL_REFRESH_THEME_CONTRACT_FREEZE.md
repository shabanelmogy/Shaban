# Subscription Portal Theme and Refresh

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Authenticated shell palette, portal session restoration and dashboard availability |

The owner requested the original portal theme and continuity after a browser refresh. The authenticated shell currently overrides the root colors. The session service initializes with no token on every application bootstrap, and the route guard then sends the operator to sign-in. The owner request revises the in-memory-only decision in the platform operator roles contract. Existing roles and server checks remain authoritative.

| Concern | Decision and owning source |
| --- | --- |
| Theme | Remove the private palette from LayoutComponent's stylesheet. Use the original portal CSS tokens and neutral toolbar surface in both display modes. Keep the current shell structure and display preference owner. UI24 and UI25 apply. |
| Restore | The existing PlatformSessionService stores the opaque token, server expiry and display grants in sessionStorage for the current tab. Restore and validate their shape and expiry synchronously before route guards read them. No credential renewal or extra API request. Continue in memory if storage is unavailable. UI26 applies. |
| Exit | Remove stored session data on logout, expiry or a matching unauthorized response. Keep stale-response checks, pending write handling, reauthentication and registration reference recovery. The backend checks every protected request. |
| Dashboard | Keep the existing complete overview response, including plan distribution. The old local binary predates that contract and is replaced by a build of the current API. When the returned company and subscription totals are zero, show the real counts and point onboarding operators to the existing creation action. |
| Verification | Exercise initial guard resolution on a restored protected route, token attachment, expiry, corrupt storage, sign-out and the affected production build and lint. Browser verification remains pending. |
