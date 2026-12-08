X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/08/19
Message-ID: <CALSCM07aoC_2WkcuUxTAk37-foQJ3pX77-Pz8uajpczYtpOxvQ@mail.gmail.com>
Date: Tue, 8 Dec 2026 11:18:43 -0800
From: Micah Hausler <hausler.m@...il.com>
To: oss-security@...ts.openwall.com
Subject: [kubernetes] CVE-2026-124275: kube-apiserver remote code execution via data race
Content-Type: text/plain; charset=utf-8

Hello Kubernetes Community,

A security issue was discovered in Kubernetes where an authenticated user
who can create or update a CustomResourceDefinition, and read its custom
resources, may be able to execute arbitrary code as the kube-apiserver
process.

This issue has been rated High
(CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:C/C:H/I:H/A:H, 8.0), and assigned
CVE-2026-124275.

Remote code execution as the kube-apiserver process has been confirmed.
Exploitation to code execution depends on the exact kube-apiserver binary
and CPU architecture. The same issue may also crash kube-apiserver, causing
a denial of service, on any build.

Am I vulnerable?

A cluster is affected if it runs an affected version of kube-apiserver and
any user who should not have kube-apiserver-level access can create or
update CustomResourceDefinitions.

The vulnerable code path is reached only through a CustomResourceDefinition
whose additionalPrinterColumns[].jsonPath uses the JSONPath range keyword.
A field that happens to be named range, such as .spec.range, is not
affected. This command lists existing CustomResourceDefinitions with such
columns, but will produce false positives if a legitimate field is named
"range".

    kubectl get crd -o json | jq -r '.items[] |
select(any(.spec.versions[].additionalPrinterColumns[]?; .jsonPath |
test("range"))) | .metadata.name'

Components that use k8s.io/client-go/util/jsonpath and share a parsed
JSONPath across goroutines may also be affected and should update client-go.

Affected Versions

- kube-apiserver v1.37.0 - v1.37.3
- kube-apiserver v1.36.0 - v1.36.7
- kube-apiserver <= v1.35.11
- k8s.io/client-go v0.37.0 - v0.37.3, v0.36.0 - v0.36.7, <= v0.35.11

The affected code has been present since v1.11, so unsupported versions are
also affected.

How do I mitigate this vulnerability?

Upgrade kube-apiserver to a fixed version.

Prior to upgrading, this vulnerability can be mitigated by rejecting
CustomResourceDefinitions whose additionalPrinterColumns[].jsonPath uses
the range keyword, using the ValidatingAdmissionPolicy below. The policy
rejects creation or update of any CustomResourceDefinition with such a
column, so run the "Am I vulnerable?" command first to find and fix or
remove existing CustomResourceDefinitions that it would block from being
updated. Like the detection above, the policy rejects harmless columns that
include a field named "range" like .spec.range.

    apiVersion: admissionregistration.k8s.io/v1
    kind: ValidatingAdmissionPolicy
    metadata:
      name: disallow-crd-printer-column-range
    spec:
      failurePolicy: Fail
      matchConstraints:
        resourceRules:
        - apiGroups:   ["apiextensions.k8s.io"]
          apiVersions: ["v1"]
          operations:  ["CREATE", "UPDATE"]
          resources:   ["customresourcedefinitions"]
      validations:
      - expression: >-
          object.spec.versions.all(v,
            !has(v.additionalPrinterColumns) ||
            v.additionalPrinterColumns.all(c,
              !c.jsonPath.contains('range')
            )
          )
        message: "additionalPrinterColumns[].jsonPath must not contain
'range'"
    ---
    apiVersion: admissionregistration.k8s.io/v1
    kind: ValidatingAdmissionPolicyBinding
    metadata:
      name: disallow-crd-printer-column-range
    spec:
      policyName: disallow-crd-printer-column-range
      validationActions: ["Deny"]

Fixed Versions

- kube-apiserver v1.37.4
- kube-apiserver v1.36.8
- kube-apiserver v1.35.12
- k8s.io/client-go v0.37.4, v0.36.8, v0.35.12

Fix impact: none. The fix has no behavior change.

To upgrade, refer to the documentation:
https://kubernetes.io/docs/tasks/administer-cluster/cluster-upgrade/

Detection

There is no known reliable signature for exploitation. The triggering
traffic is concurrent Table-format reads of custom resources, which may be
indistinguishable from normal client and controller traffic. Recovered
panics in kube-apiserver logs, or kube-apiserver restarts, may accompany
failed attempts, but a successful attempt may produce neither. To check
whether the preconditions exist, use the command in "Am I vulnerable?"
above, and review audit logs for creation or update of
CustomResourceDefinitions whose additionalPrinterColumns[].jsonPath
contains the range string.

If you find evidence that this vulnerability has been exploited, please
contact security@...ernetes.io

Additional Details

See the GitHub issue for more details:
https://github.com/kubernetes/kubernetes/issues/144789

Acknowledgements

This vulnerability was identified by OpenAI. Thanks to Chris Ayoub for
reporting.

The issue was released and coordinated by Jeremy Rickard and Marko Mudrinić.

Thank You,

Micah Hausler on behalf of the Kubernetes Security Response Committee

