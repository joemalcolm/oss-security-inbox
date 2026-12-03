X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/03/6
Message-ID: <CAELOW3XMK=JN-iLX48jsiveT89__+MDd4sJ9J+VBm7FOi_j2Og@mail.gmail.com>
Date: Thu, 3 Dec 2026 13:09:47 +0100
From: Andrea Cosentino <ancosen@...il.com>
To: oss-security@...ts.openwall.com, users@...el.apache.org
Subject: Apache Camel: 53 CVEs fixed in 4.18.6, 4.22.3 and 4.24.0
Content-Type: text/plain; charset=utf-8

On 2 and 3 December the Apache Camel PMC published 53 security advisories.
All of the issues are fixed in Apache Camel 4.24.0. The 4.22.3 and 4.18.6
LTS releases carry the fixes for the issues that affect those lines, except
CVE-2026-111580, CVE-2026-135918 and CVE-2026-135919, which are fixed in
4.24.0 only. We recommend upgrading. The 4.14.x line has reached end of
life and does not get these fixes, so if you are still on 4.14.x or older,
please move to a supported release.

Apache Camel: Camel-Platform-HTTP-Main: management server restrictions not
applied on a shared port
CVE-2026-107485 (HIGH):
https://camel.apache.org/security/CVE-2026-107485.html
When the management server shared the port of the application HTTP server,
its own host binding, context path, TLS and authentication settings were
not applied, so the management endpoints were served with the exposure of
the application server.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Thrift: cleartext transport for the SSL and SASL
negotiation types
CVE-2026-107486 (MEDIUM):
https://camel.apache.org/security/CVE-2026-107486.html
A consumer configured for the SSL negotiation type in the default
asynchronous mode started its server without TLS, and the SASL negotiation
type, which is not implemented, was treated as plaintext on both the
consumer and the producer, so a transport configured to be secure ran in
cleartext.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Thrift: information disclosure through consumer
exceptions
CVE-2026-107487 (MEDIUM):
https://camel.apache.org/security/CVE-2026-107487.html
When processing of an inbound call failed, the consumer returned the
route's own exception, including its internal message, to the remote client.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-A2A: tasks not isolated between authenticated callers
CVE-2026-107489 (MEDIUM):
https://camel.apache.org/security/CVE-2026-107489.html
The task owner was derived from a shared API key, or from a missing subject
claim, so one caller could see or act on the tasks of another caller.
Fixed in: 4.22.3, 4.24.0
Affected: from 4.21.0 before 4.22.3, from 4.23.0 before 4.24.0

Apache Camel: Camel-Thrift: trust managers and client authentication not
enforced by the SSL consumer
CVE-2026-107505 (MEDIUM):
https://camel.apache.org/security/CVE-2026-107505.html
The SSL consumer built its TLS listener from the key store alone, so the
trust managers and the client authentication requirement configured through
SSLContextParameters were not applied, and a consumer configured for mutual
TLS did not require a client certificate.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Telegram: unauthenticated webhook updates
CVE-2026-109112 (MEDIUM):
https://camel.apache.org/security/CVE-2026-109112.html
The webhook consumer accepted updates on a predictable default path without
verifying that they came from Telegram, so anyone able to reach the path
could post crafted updates that the route processed as genuine.
Fixed in: 4.18.6, 4.22.2, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.2, from 4.23.0
before 4.24.0

Apache Camel: Camel-OAuth: login cross-site request forgery
CVE-2026-109120 (MEDIUM):
https://camel.apache.org/security/CVE-2026-109120.html
OAuthBearerTokenProcessor was stateful and bound the bearer token request
parameters to the browser session, so an attacker could bind them to the
session of a victim, who then operated under an identity the attacker
influenced.
Fixed in: 4.18.6, 4.22.2, 4.24.0
Affected: from 4.11.0 before 4.18.6, from 4.19.0 before 4.22.2, from 4.23.0
before 4.24.0

Apache Camel: Camel-LRA: unauthenticated participant callbacks
CVE-2026-109128 (HIGH):
https://camel.apache.org/security/CVE-2026-109128.html
The compensation and completion callbacks that the LRA coordinator invokes
were not authenticated, so anyone able to reach them could trigger the
registered compensation and completion steps without going through the
coordinator. After upgrading, set camel.lra.callbackSecret: without it the
callbacks are still accepted unverified.
Fixed in: 4.18.6, 4.22.2, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.2, from 4.23.0
before 4.24.0

Apache Camel: Camel-LRA: server-side request forgery through the
Long-Running-Action header
CVE-2026-109130 (HIGH):
https://camel.apache.org/security/CVE-2026-109130.html
The Long-Running-Action header of an incoming request was trusted to
identify the LRA coordinator, so an untrusted value could make the
component join or contact a coordinator URL chosen by the attacker.
Fixed in: 4.18.6, 4.22.2, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.2, from 4.23.0
before 4.24.0

Apache Camel: Camel-Chunk: template injection through message data
CVE-2026-109146 (HIGH):
https://camel.apache.org/security/CVE-2026-109146.html
Message body and header content was parsed again as Chunk template code, so
template directives in attacker-controlled data were evaluated and could
read other headers and template variables.
Fixed in: 4.18.6, 4.22.2, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.2, from 4.23.0
before 4.24.0

Apache Camel: Camel-PQC: shared secret confusion between concurrent
exchanges
CVE-2026-110471 (MEDIUM):
https://camel.apache.org/security/CVE-2026-110471.html
The key encapsulation operations and the PQC data format shared one
KeyGenerator instance, and the hybrid operations one KeyAgreement instance,
across concurrent exchanges without synchronization, so an operation could
return the encapsulation and the secret key of another exchange.
Fixed in: 4.18.6, 4.22.2, 4.24.0
Affected: from 4.12.0 before 4.18.6, from 4.19.0 before 4.22.2, from 4.23.0
before 4.24.0

Apache Camel: Camel-GraphQL: credential disclosure on cross-origin redirects
CVE-2026-110477 (MEDIUM):
https://camel.apache.org/security/CVE-2026-110477.html
The configured accessToken or basic credentials were sent with every
request, including a request to another origin that an HTTP redirect
pointed to.
Fixed in: 4.18.6, 4.22.2, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.2, from 4.23.0
before 4.24.0

Apache Camel: Camel-SSH: host key verification bypass
CVE-2026-110480 (MEDIUM):
https://camel.apache.org/security/CVE-2026-110480.html
With a knownHostsResource, the trusted key was selected by substring
matching of the known_hosts entries with the first match winning, so the
key listed for a different but overlapping entry could be accepted for the
server, even with failOnUnknownHost=true.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 2.20.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Milo: OPC UA server certificate not validated
CVE-2026-110481 (HIGH):
https://camel.apache.org/security/CVE-2026-110481.html
The OPC UA client and the browse consumer did not validate the server
certificate against a trust list, even with a secure security policy, and
had no option to turn validation on. The fixed releases validate it against
configured trust material and fail a secured endpoint that has none.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.16.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Undertow: CRLF injection into outbound HTTP requests
CVE-2026-111476 (HIGH):
https://camel.apache.org/security/CVE-2026-111476.html
The HTTP producer built the path and query of its requests from the decoded
target URI, so percent-encoded control characters such as CR and LF reached
the outgoing request, letting a remote client of a forwarding route change
the request sent to the backend.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Elasticsearch: credential disclosure on cross-origin
redirects
CVE-2026-111556 (MEDIUM):
https://camel.apache.org/security/CVE-2026-111556.html
The component followed cross-origin redirects and sent the configured
credentials again to the redirect target.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Elasticsearch-Rest-Client: credential disclosure on
cross-origin redirects
CVE-2026-111557 (MEDIUM):
https://camel.apache.org/security/CVE-2026-111557.html
The component followed cross-origin redirects and sent the configured
credentials again to the redirect target.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.3.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-OpenSearch: credential disclosure on cross-origin
redirects
CVE-2026-111558 (MEDIUM):
https://camel.apache.org/security/CVE-2026-111558.html
The component followed cross-origin redirects and sent the configured
credentials again to the redirect target.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Netty: information disclosure through consumer
exceptions
CVE-2026-111580 (MEDIUM):
https://camel.apache.org/security/CVE-2026-111580.html
A synchronous TCP or UDP consumer with a textline or object-capable codec
could return the internal processing exception, with its type and message,
to the remote client. The fix, a muteException option enabled by default,
is in 4.24.0 only.
Fixed in: 4.24.0
Affected: from 4.0.0 before 4.24.0

Apache Camel: Camel-Smooks: XML external entity processing, incomplete fix
for CVE-2026-88901
CVE-2026-112194 (HIGH):
https://camel.apache.org/security/CVE-2026-112194.html
A body already converted to a Smooks Source, such as a StringSource or
StreamSource, was still parsed by the default Smooks XML reader, which
resolves external entities, so it could read local files or reach other
hosts even with allowExternalEntities=false.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.7.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-XSLT-Saxon: XML external entity processing in
XsltSaxonAggregationStrategy
CVE-2026-112253 (HIGH):
https://camel.apache.org/security/CVE-2026-112253.html
The aggregation strategy built its Saxon TransformerFactory without the
secure processing and external access limits that Camel applies to its
other XML transformers, so a DTD or external entity in an XML Source body
being aggregated was resolved.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Google-Mail, Drive, Calendar and Sheets: one account
used for every endpoint
CVE-2026-113632 (MEDIUM):
https://camel.apache.org/security/CVE-2026-113632.html
The google-mail, google-drive, google-calendar and google-sheets
components, and their stream variants, built one API client from the
credentials of the first endpoint and gave it to every endpoint, so routes
configured for different Google accounts all read and changed the data of
the first account. Applications with a single Google account are not
affected.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-AS2: cross-partner MDN credential and allow-list
confusion
CVE-2026-114367 (MEDIUM):
https://camel.apache.org/security/CVE-2026-114367.html
The server connection shared by all consumers on a port took the
asynchronous MDN credentials and the asyncMdnAllowedHosts list from the
first endpoint, so a receipt for the path of another trading partner was
delivered with the credentials of the first one, under its allow-list.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Vertx-HTTP, Camel-Vertx-WebSocket,
Camel-Platform-HTTP-Vertx: custom TrustManager ignored
CVE-2026-115278 (HIGH):
https://camel.apache.org/security/CVE-2026-115278.html
When TLS was configured through SSLContextParameters with a standalone
custom TrustManager, for example for certificate pinning, the Vert.x SSL
adapter did not apply it and fell back to the default trust store, so
certificates that the TrustManager would reject could be accepted.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Netty-HTTP: requests dispatched across host listeners
on a shared port
CVE-2026-115674 (MEDIUM):
https://camel.apache.org/security/CVE-2026-115674.html
Consumers on the same port but bound to different host addresses shared one
request dispatcher, so a request received on one listener could reach
routes meant for another, such as loopback-only routes, or TLS-only routes
over a plaintext listener.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Netty-HTTP: endpoint security options change the shared
security configuration
CVE-2026-115689 (CRITICAL):
https://camel.apache.org/security/CVE-2026-115689.html
securityConfiguration options in an endpoint URI modified the security
configuration shared by all endpoints of the component, so turning
authentication off for one public route could turn it off for other routes
that relied on the shared configuration.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Stripe: endpoints use the API key of another endpoint
CVE-2026-116377 (MEDIUM):
https://camel.apache.org/security/CVE-2026-116377.html
The producer set the API key and the API base URL as JVM-wide Stripe SDK
settings, so with several Stripe endpoints for different accounts a request
could be sent with the API key of another endpoint or to its base URL.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.17.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-OAuth: session identifier logged and not rotated on
login
CVE-2026-116379 (MEDIUM):
https://camel.apache.org/security/CVE-2026-116379.html
The default InMemorySessionStore logged new session identifiers at INFO and
the identifier was not rotated when the authorization code flow completed,
so anyone with read access to the logs could reuse a logged identifier to
access protected routes as the authenticated user.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.11.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Shiro: authentication bypass across security policies
CVE-2026-116484 (MEDIUM):
https://camel.apache.org/security/CVE-2026-116484.html
INI-based policies set their SecurityManager in JVM-wide static state and
the processor took the subject globally, so with several policies and
realms in one JVM, credentials valid in one realm could authenticate on
routes protected by another policy.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Minio: server-side encryption options ignored
CVE-2026-116628 (MEDIUM):
https://camel.apache.org/security/CVE-2026-116628.html
The producer did not apply serverSideEncryption or
serverSideEncryptionCustomerKey to putObject and copyObject, so objects
were stored without encryption at rest, and objects meant for SSE-C could
be read without the customer key.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-CometD: cross-origin credentialed access through the
JSONP transport
CVE-2026-116629 (MEDIUM):
https://camel.apache.org/security/CVE-2026-116629.html
The legacy JSONP (callback-polling) transport was enabled and could not be
turned off, so a page from another origin could send requests carrying the
browser's cookies or client certificate and read the responses. The fixed
releases limit allowedTransports to websocket and long-polling by default.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-LRA: server-side request forgery through the
coordinator start response
CVE-2026-117529 (MEDIUM):
https://camel.apache.org/security/CVE-2026-117529.html
The URL returned by the LRA coordinator when an LRA started was used for
the join, complete and compensate calls without checking that it belongs to
the configured coordinator, so a compromised coordinator or an intermediary
could direct HTTP PUT requests to arbitrary endpoints.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-OAuth: missing audience and authorized party validation
CVE-2026-119026 (HIGH):
https://camel.apache.org/security/CVE-2026-119026.html
OAuthBearerTokenProcessor on the Jakarta Servlet backend checked the
signature and expiry of access tokens but not aud and azp, so a token
issued by the identity provider for a different client or audience was
accepted on protected routes.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.11.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Mina: reply returned to the wrong caller
CVE-2026-120397 (MEDIUM):
https://camel.apache.org/security/CVE-2026-120397.html
With the non-default disconnectOnNoReply=false, a synchronous producer
reused after a timeout could accept the late reply to an earlier request as
the result of a later exchange, returning the reply meant for one caller to
another.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Netty-HTTP: endpoints share a producer and its TLS
settings
CVE-2026-120400 (MEDIUM):
https://camel.apache.org/security/CVE-2026-120400.html
Endpoints that differed only in options shared one producer through
ProducerTemplate or toD, because the producer cache key left out the
security options, so an endpoint could use the TLS settings, hostname
verification, trust store, client certificate and header filter of another
endpoint.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-JPA: expression evaluation of CamelJpaParameters values
CVE-2026-121149 (MEDIUM):
https://camel.apache.org/security/CVE-2026-121149.html
String values in the CamelJpaParameters header were evaluated as Simple
expressions, so a route that fills the header from an external message
could have those values evaluated with the exchange in scope.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Netty: exchange state taken over through ObjectDecoder
without transferExchange
CVE-2026-121883 (HIGH):
https://camel.apache.org/security/CVE-2026-121883.html
With the object codec on a TCP consumer, a received DefaultExchangeHolder
was unmarshalled even when transferExchange was not enabled, so an
unauthenticated sender could replace the body, headers, properties and
variables of the exchange without passing the header filters.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Hazelcast: unsafe deserialization in the hazelcast-seda
consumer
CVE-2026-122029 (HIGH):
https://camel.apache.org/security/CVE-2026-122029.html
The hazelcast-seda consumer unmarshalled a DefaultExchangeHolder taken from
the shared Hazelcast structure without checking transferExchange, through
an unfiltered ObjectInputStream, so anyone able to place items on the
structure could set the headers and state of the exchange.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-OData: backend credentials returned in HTTP response
headers
CVE-2026-126635 (HIGH):
https://camel.apache.org/security/CVE-2026-126635.html
The authentication header that the endpoint generates from its Basic or
Bearer options could be copied into the originating exchange and returned
to the caller as an HTTP response header through the default servlet
binding.
Fixed in: 4.24.0
Affected: from 4.23.0 before 4.24.0

Apache Camel: Camel-WhatsApp: recipient identifiers written to the log
CVE-2026-127042 (LOW):
https://camel.apache.org/security/CVE-2026-127042.html
The producer logged the full WhatsApp Cloud API response body at INFO on
every send, copying the submitted recipient value, the WhatsApp contact id
and the message identifiers into routine logs.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-WordPress: endpoints use the site or credentials of
another endpoint
CVE-2026-128982 (MEDIUM):
https://camel.apache.org/security/CVE-2026-128982.html
The site API base and the credentials were kept in JVM-wide shared state,
so with several endpoints in one JVM a request could go out with the
credentials of another endpoint or to its site.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-SFTP: file names treated as glob patterns
CVE-2026-128984 (MEDIUM):
https://camel.apache.org/security/CVE-2026-128984.html
File names were passed to JSch put, get, rm and rename as glob patterns, so
a name containing ? or * acted on other files in the same directory, which
could then be read, overwritten or deleted.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Main: secret options logged in clear text
CVE-2026-129893 (MEDIUM):
https://camel.apache.org/security/CVE-2026-129893.html
jwtKeystorePassword and several camel.vault options were missing from the
list of sensitive keys, so the startup configuration summary and the other
log paths that mask secrets printed their values unmasked.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-FTP: FTP command injection through file names
CVE-2026-129902 (HIGH):
https://camel.apache.org/security/CVE-2026-129902.html
File and directory names went onto the FTP control connection unchecked, so
a name containing a carriage return or line feed sent an additional FTP
command that the server executed.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Core: placeholder and class resolution in option values
of dynamic endpoints
CVE-2026-130612 (HIGH):
https://camel.apache.org/security/CVE-2026-130612.html
Option values of an endpoint URI computed from message content, by toD,
enrich, pollEnrich, recipientList, routingSlip, dynamicRouter or wireTap,
were resolved as property placeholders and as #class:, #bean: and #type:
references, so a message sender could expose configuration values and
secrets and have classes of its choice instantiated.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Vertx-HTTP: https:// requests sent over plain HTTP
CVE-2026-132828 (HIGH):
https://camel.apache.org/security/CVE-2026-132828.html
With no sslContextParameters configured, the producer sent requests for an
https:// address over plain HTTP, exposing the URL, headers, credentials
and body. From 4.21.0 this applied to every https:// address, in earlier
releases to an https:// address with an explicit port.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-FTP: FTPS server certificate not validated without
trust material
CVE-2026-132829 (HIGH):
https://camel.apache.org/security/CVE-2026-132829.html
An ftps endpoint with neither sslContextParameters nor
ftpClientTrustStoreParameters trusted any certificate within its validity
dates, so an attacker able to intercept the connection could act as a man
in the middle. The fixed releases validate the certificate against
configured trust material and fail the connection when there is none.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Redis: unsafe deserialization in
RedisAggregationRepository
CVE-2026-133005 (HIGH):
https://camel.apache.org/security/CVE-2026-133005.html
The repository read values back from Redis through the default Redisson
Kryo5Codec, with unrestricted class instantiation and an unfiltered
ObjectInputStream, so anyone able to write to the Redis store could achieve
remote code execution when a usable gadget chain is on the classpath.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-Undertow: WebSocket OAuth validation shared across
endpoints
CVE-2026-135915 (MEDIUM):
https://camel.apache.org/security/CVE-2026-135915.html
OAuth token validation of a WebSocket connection was scoped to the
connection instead of the endpoint, so a connection validated under the
OAuth profile of one endpoint could be treated as validated by another
endpoint on the same path.
Fixed in: 4.22.3, 4.24.0
Affected: from 4.19.0 before 4.22.3, from 4.23.0 before 4.24.0

Apache Camel: Camel-JSch: SCP protocol injection through the file name
CVE-2026-135916 (MEDIUM):
https://camel.apache.org/security/CVE-2026-135916.html
The SCP producer wrote the file name into the line-based SCP control stream
without rejecting a line feed or a NUL character, so a name taken from
untrusted message data could break out of its control line.
Fixed in: 4.18.6, 4.22.3, 4.24.0
Affected: from 4.0.0 before 4.18.6, from 4.19.0 before 4.22.3, from 4.23.0
before 4.24.0

Apache Camel: Camel-A2A: control header confusion in nested agent routes
CVE-2026-135917 (MEDIUM):
https://camel.apache.org/security/CVE-2026-135917.html
The consumer and the producer used the same CamelA2A* header names, so in a
route that consumes an A2A request and calls another agent, a remote caller
could influence the downstream request and the task identity in the reply.
Fixed in: 4.22.3, 4.24.0
Affected: from 4.21.0 before 4.22.3, from 4.23.0 before 4.24.0

Apache Camel: Camel-AWS2-Kinesis: endpoints share the client of the first
endpoint
CVE-2026-135918 (MEDIUM):
https://camel.apache.org/security/CVE-2026-135918.html
All endpoints of a component instance shared one client built from the
region and credentials of the first endpoint to start, so an endpoint
configured for another region or account produced to or consumed from the
first one.
Fixed in: 4.24.0
Affected: from 4.0.0 before 4.24.0

Apache Camel: Camel-XMPP: messages delivered to the wrong participant or
sent from the wrong account
CVE-2026-135919 (MEDIUM):
https://camel.apache.org/security/CVE-2026-135919.html
The endpoint cache of the component left the user and the chat participant
out of its key, so routes for different participants or users on the same
server could share one endpoint.
Fixed in: 4.24.0
Affected: from 4.0.0 before 4.24.0

Corrections to two of the individual announcements: for CVE-2026-132828,
releases before 4.21.0, including the 4.18.x line, are also affected when
the https:// address has an explicit port, and 4.18.6 fixes it; the
announcement listed 4.21.0 as the first affected release. For
CVE-2026-135919, the description says that the fix also ships in 4.22.3 and
4.18.6; it is in 4.24.0 only. The entries above give the corrected details.

Thanks,
Andrea Cosentino
on behalf of the Apache Camel PMC

