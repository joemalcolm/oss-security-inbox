X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/18/5
Message-ID: <58b9e3ba-a1cf-b016-3aff-faa49b7f6631@apache.org>
Date: Fri, 18 Dec 2026 20:33:15 +0000
From: Lucas Capistrant <capistrant@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-111799: Apache Druid: Remote code execution by users with read access via MSQ query context 
Content-Type: text/plain; charset=utf-8

Severity: important 

Affected versions:

- Apache Druid 37.0.0 through 38.0.0

Description:

External Control of System or Configuration Setting in the multi-stage query (MSQ) task engine in Apache Druid 37.0.0 through 38.0.0 allows an authenticated user with read access to a datasource to execute arbitrary code as the Druid process user via query context parameters that the task runner applies as JVM options and system properties when launching MSQ worker tasks.

Upgrade to Druid 39.0.0 or later if you are running an impacted version and allow clients to set query context parameters freely.

Short term mitigation if you are not able to upgrade immediately:

We recommend you upgrade to Druid 39+, but if you can't upgrade right away, you can temporarily mitigate by turning on query context authorization and allowlist only the context parameters your users need. Add the following to the common runtime properties (at least on Brokers):

druid.auth.authorizeQueryContextParams=true
druid.auth.unsecuredContextKeys=...

Change the unsecuredContextKeys list to fit your workload. Do not add druid.indexer.runner.javaOpts, druid.indexer.runner.javaOptsArray, or any key starting with druid.indexer.fork.property. With this setting on, a user who supplies a context key that isn't on the list must have WRITE permission on a QUERY_CONTEXT resource matching that key, or the query is rejected.

After you enable it, check that no untrusted user or role has QUERY_CONTEXT permission with a wildcard resource name (for example .*). Such a grant lets that user set any context key, so they would still be exposed.

Use the allowlist (unsecuredContextKeys), not druid.auth.securedContextKeys. The secured list only matches exact key names, so it can't block the druid.indexer.fork.property.* prefix.


Action Item Summary
  *  Upgrade to Druid 39.0.0 or later

References:

https://druid.apache.org
https://www.cve.org/CVERecord?id=CVE-2026-111799

