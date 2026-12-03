X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/18
Message-ID: <CAEvdU_1UYm9YaJraeETgyhobOfiJjU563LGVvUH9bbtSKJkUGg@mail.gmail.com>
Date: Thu, 3 Dec 2026 17:03:15 +0100
From: Jacopo Cappellato <jacopoc@...che.org>
To: oss-security@...ts.openwall.com
Subject: Apache OFBiz: CVE Announcements
Content-Type: text/plain; charset=utf-8

Multiple security vulnerabilities have been identified in Apache OFBiz.

========================================
Affected versions: Versions prior to 24.09.09.

Mitigation:
Users are advised to upgrade to Apache OFBiz 24.09.09, which addresses
these vulnerabilities.

Vulnerabilities:
CVE-2026-129475: SQL Injection in Find Service Date Filter Enables
Authenticated Database Access
CVE-2026-129793: Incorrect Authorization Order in Catalog Image
Uploads Enables Image Replacement by View-Only Users
CVE-2026-129819: Authorization Bypass in Timesheet Services Enables
Tampering with Other Users' Time Entries
CVE-2026-129828: Incorrect Privilege Assignment in Order Manager
Returns Enables Unauthorized Modification of Return Adjustments
CVE-2026-129841: Expression Language Injection in Portal Page Menus
Enables Authenticated Remote Code Execution
CVE-2026-129901: Use of Incorrect Operator in WorkEffort Permission
Check Enables Unauthorized Deletion
CVE-2026-129910: Direct Request in Payment Gateway Services Enables
Unauthorized Payment Capture, Release and Refund
CVE-2026-129917: Path Traversal in Image Frame Feature Enables File
Read and Write Outside the Image Directory
CVE-2026-129918: Direct Request in Service Credit Creation Enables
Unauthorized Store Credit Issuance
CVE-2026-133677: External Control of File Name or Path in
ScreenFactory Enables Remote Code Execution
CVE-2026-133679: External Control of File Name or Path in
SurveyWrapper Enables Server-Side Template Execution
CVE-2026-133711: Eval Injection in Human Resources Training Approvals
Enables Remote Code Execution
CVE-2026-133731: External Control of File Name or Path in
MimeTypeHtmlTemplate Enables Local File Read and Template Execution
CVE-2026-133732: Expression Language Injection in Product Feature
Description Enables Remote Code Execution
CVE-2026-133741: Missing Critical Step in Authentication in Tomcat SSO
Login Enables Account Takeover
CVE-2026-134928: Path Traversal in Catalog URL Filters Enables
Unauthenticated WEB-INF File Disclosure
CVE-2026-135072: Authorization Bypass Through User-Controlled Key in
Ecommerce Content Views Enables Unauthenticated Content Disclosure
CVE-2026-135074: Authorization Bypass Through User-Controlled Key in
Order Checkout Enables Payment With Another Party's Stored Instruments
CVE-2026-135076: Direct Request in Catalog Image Management Enables
Unauthorized Image Approval and Publication
CVE-2026-135077: Direct Request in Accounting Party GL Account
Mappings Enables Unauthorized Changes to GL Postings
CVE-2026-135085: Direct Request in Accounting Financial Account Type
GL Mappings Enables Unauthorized GL Account Assignment
CVE-2026-135086: Direct Request in Accounting Financial Account Roles
Enables Unauthorized Role Changes
CVE-2026-135093: Direct Request in Accounting Financial Account
Authorizations Enables Unauthorized Release of Held Funds
CVE-2026-136802: Missing Authentication in WorldPay Payment
Notifications Enables Unauthenticated Order Approval and Cancellation
CVE-2026-136804: Missing Verification Step in PayPal Payment
Notifications Enables Unauthenticated Order Approval and Payment
Forging
CVE-2026-136819: Authorization Bypass Through User-Controlled Key in
Payment Method Address Update Enables Tampering With Other Parties'
Payment Methods
CVE-2026-136820: Direct Request in Customer Request Services Enables
Unauthorized Status, Party and Note Changes
CVE-2026-136826: Direct Request in Order Requirement Services Enables
Unauthorized Requirement Changes, Approval and Deletion
CVE-2026-136827: Direct Request in Manufacturing Production Run
Services Enables Unauthorized Production Run Changes
CVE-2026-136828: Authorization Bypass Through User-Controlled Key in
Work Effort Associations Enables Disclosure of Private Tasks
CVE-2026-136829: Use of Non-Canonical URL Paths in Password-Reset
Sessions Enables Access to Restricted Views
CVE-2026-137442: Direct Request in Order Confirmation Email Enables
System Property Tampering and SMTP Credential Disclosure

========================================
Affected versions: 24.09.03, 24.09.04, 24.09.05, 24.09.06, 24.09.07

Mitigation:
Users are advised to upgrade to Apache OFBiz 24.09.09, which addresses
this vulnerability.

Vulnerability:
CVE-2026-143960: Incomplete Fix for Reflected Cross-site Scripting in
URL Parameter Check Enables Script Injection

========================================
References:
- Apache OFBiz: https://ofbiz.apache.org/
- CVE details: https://www.cve.org/
