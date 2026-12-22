# Hosting App Pool panel review

| Status | Owner verification pending | Scope |
|---|---|---|
| Blocked | yes | Site 74 App Pool read-only review |

## Result

The SmarterASP.NET customer login page opened at `https://www.smarterasp.net/login` and the existing browser session reached the provider control-panel host. The review could not reach the Pool Manager view because the Edge window was being controlled manually and the ControlPanel tab closed or was replaced before that view was opened.

The deployment account was also tested through the read-only Web Deploy provider. The site files and stdout logs remain readable, while both `appHostConfig` and `appPoolConfig` are rejected for the site account. No hosting setting was changed.

## Values not claimed

The following values are still unverified and are intentionally not inferred from provider marketing pages or the application package.

- Application-pool name and whether it is shared
- Idle timeout and idle timeout action
- Start mode and preload behavior
- Scheduled or request-based recycle interval
- Private or virtual memory recycle threshold
- Rapid-fail protection values
- WAS or HTTPERR recycle reason for the previous 503 window

## Required panel evidence

Open the provider control panel for site 74 and export or screenshot the read-only Pool Manager details. The evidence should show the pool name, idle timeout, start mode, preload setting, periodic recycle values, memory thresholds and rapid-fail settings. Hide usernames, passwords, tokens and billing information before sharing the screenshot.

Until those values are available, the 30-minute and 60-minute real-elapsed idle checks remain valid demo observations, while the hosting-policy investigation remains open. No keep-alive request or pool-policy workaround was applied.
