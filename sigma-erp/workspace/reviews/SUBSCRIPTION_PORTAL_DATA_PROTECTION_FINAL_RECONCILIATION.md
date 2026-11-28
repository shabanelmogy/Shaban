# Platform Portal Data Protection Reconciliation

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Scope | Security hosting configuration and the IIS deployment guide |

Security registers an optional certificate-encrypted file-system key ring through `AddSecurityHost`. An opted-in profile requires an environment-specific application name, an existing absolute key directory, and a password-protected RSA PFX. Missing or invalid configuration fails during service registration. An absent section uses the framework defaults. Security's existing platform session and Identity token consumers use the same registered provider. The deployment guide records directory and certificate access, separate environments, rollback material and possible token reissue during cutover. [Microsoft Data Protection configuration](https://learn.microsoft.com/en-us/aspnet/core/security/data-protection/configuration/overview?view=aspnetcore-10.0)

| Check | Result |
|---|---|
| Scoped build | `dotnet build SiGma.Security/SiGma.Security.csproj --artifacts-path ../.codex-build/portal-security --no-restore -v minimal` passed with zero warnings and errors. |
| Regression tests | `dotnet test tests/SiGma.Platform.Tests/SiGma.Platform.Tests.csproj --artifacts-path ../.codex-build/portal-specs --no-restore` filtered to SecurityDataProtectionTests, PlatformPortalSessionTests and PortalTrustedForwardingTests passed 25 tests. The six new cases failed before implementation. Independent providers read the same persisted protected payload, a different application name cannot open it, and the key XML uses certificate encryption. The fixtures did not connect to Identity's database. |
| Source and formatting | Reviewed the Security registration and documentation diff and the two new C# files. The portal has no Git root and its README change was checked directly. File-scoped `dotnet format whitespace --no-restore --verify-no-changes --include` passed for the changed Security and platform test C# files. |

This is a hosting configuration change. The portal routes, authentication and grants, session lifetime, database and user interface continue to use their existing contracts. No generated packets, subagents, browser, live services, database changes, deployment or Git mutations were used. Verify the deployed Security process identity and share permissions, session validation across instances and recycling, and current grants through the approved IIS environment. Full platform acceptance and the independent billing and entitlement contracts remain open.

Suggested backend commit message `Persist Security data protection keys with certificate protection`.

Suggested portal message if placed under version control `Document persistent Security keys for IIS`.

Suggested documentation commit message `Record Security key storage and scoped verification`.
