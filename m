X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/28/3
Message-ID: <CAH067RkAmsZkymu089jzp5D7_uwnvzi+gg_vab6sD6mA9SamxA@mail.gmail.com>
Date: Mon, 28 Dec 2026 12:59:08 +0100
From: Jarek Potiuk <potiuk@...che.org>
To: oss-security@...ts.openwall.com
Cc: security <security@...che.org>
Subject: Apache Airflow providers: 11 CVEs fixed in recent provider releases
Content-Type: text/plain; charset=utf-8

The 11 vulnerabilities below are fixed in Apache Airflow provider
packages. Each was announced on 27 December 2026 on
announce@...che.org and users@...flow.apache.org. Each entry gives the
ASF rating, the title, the affected versions of the package and a link
to the full announcement.

CVE-2026-137445 moderate Keycloak auth manager: default roles let
Viewer read audit logs, Variables and Connections
  apache-airflow-providers-keycloak 0.7.2 before 0.15.0
  https://lists.apache.org/thread/mn54gd3k5b0t6hhnvj2v82wb336zl3kb

CVE-2026-137658 moderate Keycloak auth manager: refresh-token cookie
not bound to the Airflow session identity
  apache-airflow-providers-keycloak 0.10.0 before 0.14.0
  https://lists.apache.org/thread/61c4t5zxsxst407sn1288ophdfgjpd0o

CVE-2026-146869 low CeleryExecutor: scheduler decodes
worker-writable result-backend data
  apache-airflow-providers-celery 3.3.0 before 4.1.0
  https://lists.apache.org/thread/f3qo3yrsvks4lw5oh4cb0mlhnlpw4orb

CVE-2026-146871 low No TLS hostname verification for the RabbitMQ broker
  apache-airflow-providers-celery 3.3.0 before 4.1.0
  https://lists.apache.org/thread/2fh3n8ht0vk5rj2ldy03pjwyk3omtchv

CVE-2026-146883 low ClickHouseHook: a null verify saved from the UI
form disables TLS certificate verification
  apache-airflow-providers-clickhousedb 1.0.0 before 2.0.0
  https://lists.apache.org/thread/tlsz9pkz4g9tn4c9kyctqnw36ncd8lvc

CVE-2026-146884 low YDBHook: connection password sent without TLS
even for grpcs hosts
  apache-airflow-providers-ydb 1.0.0 before 2.6.2
  https://lists.apache.org/thread/zbfg0lcjv7slpsm68zp1n8vw04b3l55n

CVE-2026-146890 moderate Hostname substring check sends the
google_cloud_default token to any broker
  apache-airflow-providers-apache-kafka 1.8.0 before 3.2.0
  https://lists.apache.org/thread/woy68wcrr464k369jpv8byy2to4z37br

CVE-2026-149383 moderate Teradata TdLoadOperator: unquoted
tdload_options allow command injection on the SSH host
  apache-airflow-providers-teradata 3.4.0 before 3.7.3
  https://lists.apache.org/thread/7x6vv5hwwotcko14p97tlfgzxjcz061g

CVE-2026-149384 moderate GCSToSambaOperator path traversal via
backslashes in GCS object names
  apache-airflow-providers-samba before 4.15.0
  https://lists.apache.org/thread/on03tqqwghmlgo0kdv0hqw90jsfclxqr

CVE-2026-149385 low GCS and S3 to Azure Blob transfers: path
traversal via source object names
  apache-airflow-providers-microsoft-azure before 15.6.0
  https://lists.apache.org/thread/w760kk38rfrxz4zlw21g27hxxlbl45zk

CVE-2026-149386 low Snowflake COPY INTO operator: SQL injection via
backslashes in file names
  apache-airflow-providers-snowflake before 6.22.1
  https://lists.apache.org/thread/ny8ny0pjz0p7gzctf20o0zykr95rx61n

CVE-2026-137658, CVE-2026-149384 and CVE-2026-149386 complete earlier
fixes (CVE-2026-76186, CVE-2026-49818 and CVE-2025-50213), so users
who upgraded for those need to upgrade again. For CVE-2026-137445,
also re-run "airflow keycloak-auth-manager create-permissions" after
upgrading.

Jarek Potiuk, for the Apache Airflow PMC
