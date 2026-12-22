X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/22/18
Message-ID: <b90faf99-ffad-4268-a42a-63f06c78b469@apache.org>
Date: Tue, 22 Dec 2026 10:18:16 +0100
From: Francesco Chicchiriccò <ilgrosso@...che.org>
To: oss-security@...ts.openwall.com
Subject: Apache Syncope 4.2.0 / 4.1.5: 24 CVEs fixed (combined announcement)
Content-Type: text/plain; charset=utf-8

Apache Syncope 4.2.0 and 4.1.5 were released on 18 December 2026:
https://syncope.apache.org/downloads

They fix the 24 vulnerabilities listed below.
All of them affect Apache Syncope 3.0.0-M0 through 3.0.16; 4.0.0-M0 through 4.0.9; 4.1.0-M0 through 4.1.4, and users are recommended to upgrade to 4.1.5 / 4.2.0. Each was announced on 21 December 2026 on announce@...che.org and on the Apache Syncope user and dev lists; this message replaces the 24 separate postings to this list.

Each entry gives the ASF rating, the title and a link to the full announcement (description, mitigation and credit).
The CVE records are at https://www.cve.org/CVERecord?id=<CVE id>.

CVE-2026-126689  important  Blind reset/activation token oracle via unescaped LIKE
   https://lists.apache.org/thread/j36sjpk3b0d9bt48kp00m1426wblsj94

CVE-2026-127107  moderate   Remote Code Execution via Flowable delegate expression
   https://lists.apache.org/thread/2spjtdbx3otgx0cnf2hc160c55509f5b

CVE-2026-135064  moderate   Remote code execution via unrestricted UEL expressions in Flowable BPMN
   https://lists.apache.org/thread/6lb0x1p8qp0r68f9dm9vrw36tks2h7o7

CVE-2026-135104  moderate   Cypher Injection via Improper escaping on Neo4j Persistence
   https://lists.apache.org/thread/mxwxw5pl1tmskq1x5wpt5jt6yr8q70od

CVE-2026-135903  important  Unauthorized Realm migration via self-update
   https://lists.apache.org/thread/26h3zvtdgm9krrjzlhtvtj14s21g32bg

CVE-2026-136896  important  Persistent Role revocation bypass in JWT authentication
   https://lists.apache.org/thread/n5tb0jndd7gvb0gonzxvz5gw39vcfphn

CVE-2026-137654  moderate   SCIM: JEXL evaluation of PATCH value-path filters causes denial of service
   https://lists.apache.org/thread/91o4qs4dfncbx3p6wx0xf2q108m6oryc

CVE-2026-137900  important  Groovy sandbox escape via thread creation
   https://lists.apache.org/thread/m0xvhn8km2dsxqxvyrzroqmml3vzqz3z

CVE-2026-138704  important  Unauthorized disclosure of schema secret keys and realm attributes
   https://lists.apache.org/thread/ycro8wc55hgnofv7dxdsy6pkkodd0mkn

CVE-2026-139813  moderate   Sensitive information exposure in audit records
   https://lists.apache.org/thread/pyftcnghcdqpj3h71hj0rrywpwpnft00

CVE-2026-141352  important  User resource passwords exposed through propagation task data
   https://lists.apache.org/thread/60smlbgn1mn6omy3lgtv5otqs7p69cst

CVE-2026-143863  moderate   Delegated administrators can take over client applications and connectors from other realms
   https://lists.apache.org/thread/63znrj9lc3v4mx99ldrw5zrszjs36rtt

CVE-2026-143950  important  Delegated administrators can escalate user privileges across realms
   https://lists.apache.org/thread/ck0927lyl0wsr0swdzdg7mgom6n7lb0t

CVE-2026-146426  important  Role creation with an existing key bypasses authorization
   https://lists.apache.org/thread/k7ff18f98b8s6sssc9k05bn5tjkqw55p

CVE-2026-146684  moderate   Missing authorization on SRA route list and read endpoints
   https://lists.apache.org/thread/htoqmmstyporq65j2s52jxyqkqf0vytx

CVE-2026-149407  important  Improper isolation in ConnId CMD bundle enables Remote Code Execution
   https://lists.apache.org/thread/jy2o8tkp6qcq3wdsb5tjll7mprtpl8cj

CVE-2026-152139  important  Authentication bypass via unvalidated Microsoft Entra JWT audience and validity claims
   https://lists.apache.org/thread/o1cx9pyt58vb3x8krzy9by77x5onqr8p

CVE-2026-152153  moderate   Incorrect authorization and premature commit in Flowable User Request forms
   https://lists.apache.org/thread/864dnhxo9f5d82s0dcvq2l5777nfph56

CVE-2026-152231  moderate   RCE via Groovy sandbox bypass in implementation management
   https://lists.apache.org/thread/swfh054tf7hphhybq4qkbo6yfggt7y87

CVE-2026-152296  important  Missing realm authorization check in delegation management allows privilege escalation
   https://lists.apache.org/thread/3m4wxxymjqcsk00bw4pfqtpkpltw4365

CVE-2026-152657  moderate   OIDCC4UI shared client allows cross-request callback URL modification
   https://lists.apache.org/thread/y8cp6pm5gwy5kqc2kmd2tplbgqyppb13

CVE-2026-152665  moderate   OIDCC4UI Login CSRF due to missing state parameter validation
   https://lists.apache.org/thread/9f1skv323g6zq3vgb2v9lnxgkpccmyy7

CVE-2026-154895  moderate   Cross-realm resource reassignment via connector change by delegated administrator
   https://lists.apache.org/thread/xmf8szk77ro4qzw9rrdzpcv8nyrpm0b8

CVE-2026-154960  important  WA MFA bypass through AuthProfile self-service modification
   https://lists.apache.org/thread/kfo7t6b4z0cvxbcwf12b10p9zr78wxd5

Note: several advisories require additional post-upgrade action; see the individual announcements for details (for example, purging propagation tasks for CVE-2026-141352, rotating exposed schema secret keys for CVE-2026-138704, purging audit records and changing passwords for CVE-2026-139813, and removing the ConnId CMD bundle JAR for CVE-2026-149407).

Francesco Chicchiriccò, for the Apache Syncope PMC

-- 
Francesco Chicchiriccò

Tirasa - Open Source Excellence
http://www.tirasa.net/

Member at The Apache Software Foundation
Syncope, CXF, OpenJPA
https://about.me/ilgrosso

