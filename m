X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/10/4
Message-ID: <69906e4c-269f-0732-b055-650046e0d1b7@apache.org>
Date: Thu, 10 Dec 2026 14:09:25 +0000
From: Andrea Cosentino <acosentino@...che.org>
To: oss-security@...ts.openwall.com
Subject: CVE-2026-132172: Apache Camel Kamelets: spring-rabbitmq-source and spring-rabbitmq-sink disable TLS certificate and host name verification for amqps 
Content-Type: text/plain; charset=utf-8

Severity: 
    CVSS 3.1: 7.4 (high) CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N

Affected versions:

- Apache Camel Kamelets (org.apache.camel.kamelets:camel-kamelets) 4.4.0 before 4.24.0

Description:

In Apache Camel Kamelets, the spring-rabbitmq-source and spring-rabbitmq-sink Kamelets support TLS through the protocol option (amqp or amqps). Both build a Spring CachingConnectionFactory from the URI {{protocol}}://{{host}}:{{port}}, and for an amqps:// URI the RabbitMQ client enables TLS with a configuration that does not validate the broker certificate against any trust store and does not verify the broker host name. The Kamelets also expose no option to supply a trust store. A user who selects amqps therefore obtains an encrypted connection with no server authentication, which an attacker on the network path between the integration and the broker can man-in-the-middle to read and modify messages and to capture the broker credentials sent at connection time.




The vulnerable template has been present since the spring-rabbitmq Kamelets were introduced in 4.4.0 and affects all releases before 4.24.0, as well as the 4.22.x and 4.18.x maintenance lines.




The issue is fixed in Apache Camel Kamelets 4.24.0 only. The 4.22.x and 4.18.x maintenance lines are not fixed; on those lines, use the camel-spring-rabbitmq component directly with an explicit trust store (SSLContextParameters) instead of the spring-rabbitmq Kamelets with amqps.

Solution:

Upgrade to Apache Camel Kamelets 4.24.0, which fixes the issue: the spring-rabbitmq Kamelets now build the connection with Spring AMQP's RabbitConnectionFactoryBean and useSSL derived from the protocol, so that amqps validates the broker certificate with the Java trust store (or a configured one) and verifies the broker host name, and new trustStore, trustStorePassword and trustStoreType options are available. This fix ships only in 4.24.0. The 4.22.x and 4.18.x maintenance lines are not fixed; on those lines do not use the spring-rabbitmq Kamelets with protocol amqps, and instead use the camel-spring-rabbitmq component directly with an explicit SSLContextParameters / trust store configuration. After the fix, a broker that uses a self-signed or private-CA certificate needs that CA in the trust store.

Work Arounds:

Do not select protocol amqps on the spring-rabbitmq-source or spring-rabbitmq-sink Kamelets on an unfixed version. Where a verified TLS connection to the broker is required, use the camel-spring-rabbitmq component directly and configure its connection factory with an explicit trust store (SSLContextParameters) so that the broker certificate and host name are validated.

Credit:

Claus Ibsen (finder)

References:

https://camel.apache.org/security/CVE-2026-132172.html
https://github.com/apache/camel-kamelets/issues/3210
https://github.com/apache/camel-kamelets/pull/3211
https://camel.apache.org/
https://www.cve.org/CVERecord?id=CVE-2026-132172

