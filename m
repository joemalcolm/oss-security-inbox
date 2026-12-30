X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/30/12
Message-ID: <CAHCzpv5DPwqfbVDVf1ouEzymr_hi5dXooF0QCtpFNsu5Oj6ULQ@mail.gmail.com>
Date: Wed, 30 Dec 2026 08:53:25 -0800
From: Jonathan Corners <jonathan.corners@...ell.ai>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-141983: CordysCRM <= v1.9.7: incomplete CVE-2026-108692 fix in ModuleFieldController (vciy-2026-0006)
Content-Type: text/plain; charset=utf-8

Advisory ID: vciy-2026-0006
Assigned CVE: CVE-2026-141983 (covers Finding 2 getSourceRefDetail;
Findings 1 and 3 remain unassigned)
Canonical URL:
https://www.google.com/url?q=https://vciy.com/advisories/vciy-2026-0006&source=gmail&ust=1798734238704000&sa=E
Related CVE: CVE-2026-108692 (
https://www.google.com/url?q=https://vciy.com/cve/CVE-2026-108692&source=gmail&ust=1798734238704000&sa=E
)
Upstream project:
https://www.google.com/url?q=https://github.com/1Panel-dev/CordysCRM&source=gmail&ust=1798734238704000&sa=E
Affected versions: CordysCRM <= v1.9.7 (verified on main HEAD)
Weakness class: CWE-862 (Missing Authorization)

Summary
=======
Commit a31fa16fb2dc86ab6b0fdc1ee58a204af424f38d (fixing CVE-2026-108692)
added PermissionUtils.hasPermission(...) and
DataScopeService.getDataScope(...) checks to 10 /field/source/* endpoints in
backend/crm/src/main/java/cn/cordys/crm/system/controller/ModuleFieldController.java.

Verification through CordysCRM v1.9.7 confirmed five sibling endpoints in
ModuleFieldController.java and ModuleFieldService.java that omit module read
permission and department/organization data-scope checks:

1. POST /field/source/product and POST /field/source/price
(ModuleFieldController.java:245-261):
Unlike ProductController.list
(@RequiresPermissions(PRODUCT_MANAGEMENT_READ))
and ProductPriceController.list (@RequiresPermissions(PRICE_READ)),
sourceProductPage performs no permission check, and
POST /field/resolve/business delegates directly to those handlers.

2. POST /field/source/ref-detail
(ModuleFieldController.java:423-427 ->
ModuleFieldService.getSourceRefDetail):
SOURCE_REF_CLASS maps PRODUCT, PRICE, and BUSINESS_TITLE domain services
and fetches entities by primary key without checking
PRODUCT_MANAGEMENT_READ, PRICE_READ, or CONTRACT_BUSINESS_TITLE_READ and
without verifying OrganizationContext.getOrganizationId() ownership.

3. POST /field/check/repeat
(ModuleFieldController.java:324-328 -> ModuleFieldService.checkRepeat):
Queries extModuleFieldMapper.checkRepeat across all 14 business tables in
FORM_TABLE (customer, clue, customer_contact, opportunity,
opportunity_quotation, contract, product, product_price, follow_up_record,
follow_up_plan, contract_payment_plan, contract_payment_record,
contract_invoice, business_title) without module read permission or
department DataScope checks, returning matching record names in
RepeatCheckResponse.

Remediation
===========
Enforce PermissionUtils.hasPermission(...) for the target module and
DataScopeService department/organization scoping in
ModuleFieldController.sourceProductPage, getDatasourceRefDetail, and
checkRepeat.

Timeline
========
2026-10-22: Reported privately via GitHub PVR (GHSA-cf47-36cc-qj3f).
2026-10-27: Maintainer closed GHSA-cf47-36cc-qj3f citing internal tracking
while endpoints remained unpatched on main.
2026-11-22: 31-day coordinated embargo ceiling reached; verified unpatched
through v1.9.7.
2026-11-26: Public advisory published at
https://www.google.com/url?q=https://vciy.com/advisories/vciy-2026-0006&source=gmail&ust=1798734238704000&sa=E
.

Credit
======
Jonathan Corners (@JCorners68), Voxell, Inc. (
https://www.google.com/url?q=https://vciy.com&source=gmail&ust=1798734238704000&sa=E
)

