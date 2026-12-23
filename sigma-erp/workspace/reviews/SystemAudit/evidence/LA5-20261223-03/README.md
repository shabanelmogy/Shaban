# LA5 · الدفعة الثالثة · 23 ديسمبر 2026

تخص الأرقام اشتراك العرض 1007. نفّذت أداة محلية خدمة التقرير المعدلة في معاملة قراءة على بيانات الاستضافة ثم تراجعت عن المعاملة. بقي خادم التطبيق على الإصدار السابق. تخص القيود المولدة في اختبارات الورشة قاعدة SQL Server مؤقتة مستقلة.

| الملف | ما يمكن التحقق منه |
|---|---|
| [checks.json](checks.json) | نطاق الفحص، تغيير حساب الربط، القيود الثلاثة، رصيد الورشة والمخزون والاستثناءات التاريخية |
| [cash-flow.csv](cash-flow.csv) | إقفالات متطابقة للتقرير المحلي والنسخة المنشورة وعدد التحذيرات وحالة المطابقة في كل تاريخ |
| [trial.csv](trial.csv) | أرقام الميزان قبل تغيير الربط وبعده. تمثل اللاحقة 0 كل الفروع. عمود الفرق يخص المطابقة مع SQL |
| [ledger.csv](ledger.csv) | مقارنة المدين والدائن والرصيد وعدد الأسطر ومعرّفات القيود لكل حساب ونطاق فرع في 2026 |
| [tests.csv](tests.csv) | حالات التشغيل النهائي المحدد ونتيجة كل حالة |

## طريقة إعادة الفحص

- في بيئة اختبارات SQL المعزولة فقط، شغّل الاختبارات المحددة أدناه من مجلد الباك إند. تتطلب حالات المخزون نسخة SQL Server Express المحلية. الاختبارات لا تستخدم قاعدة الديمو.
- شغّل `CashFlowReportService.GetCashFlowIndirectAsync` للعام المالي 4 مع تواريخ الجدول الثمانية وإعدادات الشركة نفسها. قارن الرصيد مع مجموع المدين ناقص الدائن للحسابات النقدية حتى التاريخ، بعد استبعاد القيود الملغاة وغير المرحّلة. قارن صافي التشغيل والتمويل والاستثمار مع النسخة المنشورة.
- للتحقق بعد النشر، أعد قراءة التقرير من API ثم جرّب إغلاق أمر مفوتر له رصيد مرحّل. راجع قيد التكلفة وسجل الإغلاق ورصيد تحت التنفيذ ومخزون الفرع بعد تكرار الطلب. لا تُعد إدخال القيد 303.
- لا يتضمن المجلد مستندات خاصة أو بيانات دخول. محفوظات SQL وصور الربط قبل التعديل وبعده وملف الرجوع محلية خارج Git.

```powershell
$env:SIGMA_STOCK_SQL_TEST = '1'
dotnet test tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj --no-restore --filter "FullyQualifiedName~MixedCashFlowTests|FullyQualifiedName~Workshop_close_releases_posted_net_wip_once|FullyQualifiedName~WorkshopClosureTests|FullyQualifiedName~StockMovementSqlTests.Workshop|FullyQualifiedName~PurchaseOrderThroughWorkshopInvoicePostingAndGatePass|FullyQualifiedName~PaymentDirectPurchaseReferenceTests"
```

[العودة إلى نتائج LA5](../../LINK_ACCOUNTS_LA5_RESULTS_2026-12-23.md)
