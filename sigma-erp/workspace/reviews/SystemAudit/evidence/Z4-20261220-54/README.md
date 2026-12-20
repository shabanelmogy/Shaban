# Z4-20261220-54 · Final deployment smoke test

The committed phase-four backend and documentation were pushed and redeployed to all five trial sites. The ERP read probe used the demo account and the read-only stock summary endpoint on Site 74 over HTTP. No data was written and no token was recorded.

- Deployment: all five sites published successfully.
- Login: HTTP 200 in 11,701 ms during the post-deploy cold cycle.
- Stock summary: three consecutive HTTP 200 responses in 30,977 ms, 780 ms and 705 ms.
- No HTTP 503 was observed.

The first report remains a cold-start latency observation. The bounded retry continues to prevent one transient subscription lookup failure from immediately surfacing as 503.