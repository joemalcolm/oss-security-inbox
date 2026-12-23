X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/23/11
Message-ID: <a128a10c-c3e7-5f38-9480-4f9ee2ce1383@apache.org>
Date: Wed, 23 Dec 2026 15:47:48 +0000
From: Yi Hu <yhu@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-146782: Apache Beam ElasticsearchIO: Java SDK ElasticsearchIO bulk request injection 
Content-Type: text/plain; charset=utf-8

Severity: moderate 

Affected versions:

- Apache Beam ElasticsearchIO 0.5.0 before 2.79.0

Description:

Improper neutralization of CRLF sequences ('CRLF injection') vulnerability in Apache Beam Java SDK ElasticsearchIO (org.apache.beam:beam-sdks-java-io-elasticsearch).


This issue affects Apache Beam Java SDK ElasticsearchIO: from 0.5.0 before 2.79.0.


In affected versions, `ElasticsearchIO.write()` and `ElasticsearchIO.docToBulk()` interpolate input elements directly into Elasticsearch newline-delimited `_bulk` API requests and JSON action wrappers without validating that each element is a single JSON object or neutralizing raw line breaks. In pipelines that forward untrusted, unvalidated strings (for example, from messaging queues or external inputs) and without compact JSON re-serialization or line splitting to `ElasticsearchIO`, an attacker who controls input elements can inject arbitrary `_bulk` actions (such as cross-index `delete`, `index`, or `update` requests, including inline Painless scripts if enabled on the cluster) or break out of JSON wrappers on partial-update and scripted-upsert paths, within the permissions of the Elasticsearch credentials configured for the pipeline.


This vulnerability affects only the write transforms (`ElasticsearchIO.write()` and `ElasticsearchIO.docToBulk()`) in the Java SDK ElasticsearchIO connector artifact (`org.apache.beam:beam-sdks-java-io-elasticsearch`). Pipelines that only use `ElasticsearchIO.read()` are not affected. Apache Beam pipelines and deployments that do not use `org.apache.beam:beam-sdks-java-io-elasticsearch` — including other Beam Java SDK modules and I/O connectors, as well as the other SDKs — are not affected.


Users are recommended to upgrade `org.apache.beam:beam-sdks-java-io-elasticsearch` to Apache Beam version 2.79.0, which validates every input element as a single JSON object with no trailing tokens, compacts valid multi-line JSON objects onto a single line, and adds `ErrorHandler` support via `withErrorHandler(...)`.


Mitigation:


Upgrade `org.apache.beam:beam-sdks-java-io-elasticsearch` to version 2.79.0 or later.


If an immediate upgrade is not possible, validate and serialize each input element as a compact (single-line) RFC 8259 JSON object with no trailing tokens before passing it to `ElasticsearchIO.write()` or `ElasticsearchIO.docToBulk()`, and restrict the Elasticsearch credentials used by the pipeline to least-privilege index permissions.

Credit:

Mohammad Sheeban (GitHub: dark-argus) (finder)

References:

https://beam.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-146782

