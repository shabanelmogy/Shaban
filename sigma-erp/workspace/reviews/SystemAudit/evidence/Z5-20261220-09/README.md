# Z5-20261220-09 · Hosted deployment read-only probes

The five trial URLs were checked with GET/HEAD-equivalent read-only requests. No login, write, approval or payroll operation was sent. Site 74 returns Swagger JSON, a 204 startup response and a 401 challenge on PayrollRuns without a token. Its root 404 is expected for an API host. Sites 75, 81, 10 and 14 returned their HTML entry points with HTTP 200.

These probes establish availability only. They do not establish restricted-user access, authenticated data loading, deployment of the current local fixes, physical output or financial acceptance.
