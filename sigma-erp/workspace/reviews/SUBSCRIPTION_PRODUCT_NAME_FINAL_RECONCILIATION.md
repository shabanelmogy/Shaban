# 7STARSS ERP product name and SubscriptionAPI settings
2026-12-13. Implemented and verified locally. Owner review and hosting configuration remain open. The owner expanded [the original scope](SUBSCRIPTION_PRODUCT_NAME_CONTRACT_FREEZE.md) to move the local connection into appsettings.json and requested a site dependency order.

| Area | Evidence |
|---|---|
| Existing record | A transactional update matched one active, non-deleted product in SiGmaSubscriptions. Product 1 now reads 7STARSS ERP, code SIGMA-ERP, with three linked plans. |
| Future catalogues | Seed and focused test use the new name without changing the identifier. Repeated seeding leaves a single product. |
| Visible names | Chrome displayed 7STARSS ERP on the list, detail, new and existing plan screens in both languages. The technical code remains available in its column and product actions. Updated ERP guide and translation copy, portal copy and SubscriptionAPI Swagger title. |
| Connection | Moved SubscriptionConnStr from the ignored local override to SubscriptionAPI appsettings.json using Windows authentication. A fresh Release process on a temporary localhost port returned the new Swagger title and two public plans. Stopped only the verification instance. Hosted SQL and service URLs need external configuration before deployment. |
| Verification | 30 filtered .NET tests and 49 scoped Angular tests passed. Portal production build, scoped portal lint and ERP TypeScript checks passed. ERP browser sign-in and hosted workflows were not exercised. No deployment. |
| Handoff | SigmaBackend/SiGmaCustomerPortal/DEPLOYMENT-AR.md contains the IIS sequence, database prerequisites, service configuration and acceptance checklist. |
