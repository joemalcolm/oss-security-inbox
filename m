X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/09/8
Message-ID: <CAKG2iZjnTLjZbwEhaVMU1LnS1jkcjK9=RqSmsY0t6sACEEESUg@mail.gmail.com>
Date: Wed, 9 Dec 2026 14:56:07 +0100
From: Kevin Guerroudj <kguerroudj@...udbees.com>
To: oss-security@...ts.openwall.com
Subject: Multiple vulnerabilities in Jenkins plugins
Content-Type: text/plain; charset=utf-8

Jenkins is an open source automation server which enables developers around
the world to reliably build, test, and deploy their software.

The following releases contain fixes for security vulnerabilities:

* Config File Provider Plugin 1016.v45ec4d9795b_c
* Email Extension Plugin 2038.2044.v80df5262e03a_
* Generic Webhook Trigger Plugin 2.5.0
* Git client Plugin 6.7.2
* Git Plugin 5.11.1
* GitHub Branch Source Plugin 1989.v8b_98b_d4859b_7
* GitLab Branch Source Plugin 751.v1c8069c57e13
* MCP Server Plugin 0.202.vdb_1a_a_9cfe7b_1
* OpenText Application Automation Tools Plugin 26.4
* ORAS Artifact Manager Plugin 25.v7ccd50b_f8895
* ORAS Parameters Plugin 57.v51b_175e3db_c9
* Pipeline: Input Step Plugin 569.v0f8e151653c2


Summaries of the vulnerabilities are below. More details, severity, and
attribution can be found here:
https://www.jenkins.io/security/advisory/2026-12-09/

We provide advance notification for security updates on this mailing list:
https://groups.google.com/d/forum/jenkinsci-advisories

If you discover security vulnerabilities in Jenkins, please report them as
described here:
https://www.jenkins.io/security/#reporting-vulnerabilities

---

SECURITY-4266 / CVE-2026-148490
The Git plugin provides the "Git Publisher" post-build action, which uses
Git client Plugin to push tags, branches, and notes to a remote repository.

Git client Plugin 6.7.1 and earlier does not validate the remote URL and
the refspec when pushing to a remote repository. This allows attackers able
to control the remote URL or the tag name of a push (e.g., through a build
parameter) to execute arbitrary OS commands on the agent running the build,
or on the Jenkins controller for builds running on the built-in node.


SECURITY-3807 / CVE-2026-148491
Git client Plugin 6.7.1 and earlier provides the credentials configured for
a Git repository to any server requesting them while pulling Git LFS
objects.

This allows attackers able to control the contents of a Git repository to
capture the credentials configured for that repository.


SECURITY-3675 / CVE-2026-148492
Git Plugin restricts checking out repositories from the Jenkins
controller's file system.

Git Plugin 5.11.0 and earlier applies this restriction to the repository
URL before build parameters in it are expanded. This allows attackers with
Item/Configure permission to check out repositories stored on the Jenkins
controller's file system.


SECURITY-3680 / CVE-2026-148493
Git Plugin restricts checking out repositories from the Jenkins
controller's file system.

Git Plugin 5.11.0 and earlier does not apply this restriction to operations
on Git SCM sources, such as listing branches and tags or reading files from
repositories. This allows attackers with Item/Configure permission to
access repositories stored on the Jenkins controller's file system.


SECURITY-3715 / CVE-2026-148494
Pipeline: Input Step Plugin 568.v0c9db_2652741 and earlier does not require
Credentials/Use Item permission from users who submit a credentials
parameter of an `input` step with credentials other than the default value.

This allows attackers with Item/Build permission who are allowed to submit
the `input` step and know the ID of credentials to have Pipelines use
credentials they do not have permission to use.


SECURITY-3817 / CVE-2026-148495
Email Extension Plugin restricts the recipients of emails to the allowed
domains configured in the global configuration.

Email Extension Plugin 2038.v7b_8817a_499d9 and earlier only checks whether
the recipient address ends with the configured domain. This allows
attackers with Item/Configure permission to have emails sent to recipients
in domains that are not allowed (e.g., allowing `example.com` would allow
emails to `notanexample.com`).


SECURITY-3818 / CVE-2026-148496
Email Extension Plugin allows specifying users as recipients of email
notifications, resolving them to the email addresses configured in their
user profiles.

Email Extension Plugin 2038.v7b_8817a_499d9 and earlier does not validate
these email addresses. This allows attackers with Overall/Read permission
to cause email notifications for builds that notify them to fail for all
recipients, by configuring an email address containing line breaks or other
characters not allowed in email addresses.


SECURITY-4149 / CVE-2026-148497
Email Extension Plugin allows users to watch jobs and configure email
notifications for their builds, including attachments matching a pattern in
the workspace of the job.

Email Extension Plugin 2038.v7b_8817a_499d9 and earlier does not check that
watchers have Item/Workspace permission when attaching workspace files to
these emails. This allows attackers with Item/Read permission, but lacking
Item/Workspace permission, to receive, as email attachments, files from the
workspace of a job they watch.


SECURITY-4142 / CVE-2026-148498
Email Extension Plugin 2038.v7b_8817a_499d9 and earlier documents that
enabling the global configuration option "Require Administrator for
Template Testing" restricts email template testing to administrators, but
only requires Overall/Manage permission.

This allows attackers with Overall/Manage permission to test email
templates, even though the option suggests that this is restricted to
administrators.


SECURITY-3819 / CVE-2026-148499
Email Extension Plugin restricts the email triggers that watchers can
configure for the jobs they watch.

Email Extension Plugin 2038.v7b_8817a_499d9 and earlier does not apply
these restrictions to triggers submitted through the user account
configuration form. This allows attackers with Item/Read permission who
watch a job to configure triggers that send emails with custom content to
arbitrary recipients, as well as triggers that watchers are not allowed to
use, such as script triggers.


SECURITY-3876 / CVE-2026-148500
GitHub Branch Source Plugin 1988.v87ea_66346560 and earlier treats pull
requests from forks owned by the same user or organization as the origin
repository as trusted.

This allows attackers able to submit pull requests from such forks to
change the `Jenkinsfile` used for their builds.


SECURITY-3809 / CVE-2026-148501
Config File Provider Plugin 1015.v4567853b_8df9 and earlier does not mask
(i.e., replace with asterisks) credentials specified in configuration files
when they're written to the build log in some cases.

This allows attackers with Item/Read permission to obtain these credentials
from the build log.


SECURITY-4067 / CVE-2026-148502
Generic Webhook Trigger Plugin 2.4.3 and earlier does not limit the size of
request bodies it reads into memory when processing webhook requests.

This allows unauthenticated attackers to cause a denial of service by
sending requests with excessively large bodies, resulting in out of memory
errors.


SECURITY-3954 / CVE-2026-148503
GitLab Branch Source Plugin 750.v73c84b_04428f and earlier does not perform
permission checks in several HTTP endpoints.

This allows attackers with Item/Read permission to connect to a configured
GitLab server using attacker-specified credentials IDs obtained through
another method, enumerating GitLab project paths.


SECURITY-3906 / CVE-2026-148504
MCP Server Plugin 0.196.vf1b_3e3eb_005a_ and earlier does not perform a
permission check in the `getQueueItem` MCP tool that returns a queue item
by its ID.

This allows attackers with Overall/Read permission, but lacking Item/Read
permission, to obtain details of queue items for jobs they do not have
permission to view.


SECURITY-3952 / CVE-2026-148505
OpenText Application Automation Tools Plugin 26.3 and earlier does not
perform permission checks in several HTTP endpoints.

This allows attackers with Overall/Read permission to enumerate the
Software Delivery Management servers configured in the global
configuration, and to list the workspaces available on a configured server.


SECURITY-4063 / CVE-2026-148506
ORAS Parameters Plugin 50.v2e55a_84cdd0d and earlier does not set the
appropriate context for credentials lookup, allowing the use of
System-scoped credentials otherwise reserved for the global configuration.

This allows attackers with Item/Configure permission to access and capture
credentials they are not entitled to.


SECURITY-4062 / CVE-2026-148507
ORAS Artifact Manager Plugin 15.vf6b_b_89da_9103 and earlier stores the
artifacts and stashes of jobs whose names only differ in letter case or
special characters in the same location of the OCI registry.

This allows attackers with Item/Read permission on a job whose name
collides with the name of another job to access the archived artifacts of
the other job, and attackers with Item/Build permission on such a job to
overwrite the stashes of the other job.

-- 
CONFIDENTIALITY NOTICE:_ This email and any attachments contain 
confidential and proprietary information of Cloudbees intended only for the 
named recipient(s). Unauthorized use or distribution is prohibited. If you 
received this in error, please notify the sender and delete this email._

