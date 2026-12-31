X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2027/01/01/2
Message-ID: <CAH8yC8np48eZ5=yd4EC4e-cOnbjjijiABFf=hRprQX4-OmnUHA@mail.gmail.com>
Date: Thu, 31 Dec 2026 18:31:42 -0500
From: Jeffrey Walton <noloader@...il.com>
To: oss-security@...ts.openwall.com
Subject: Re: US Government advisory on cryptographic algorithms
Content-Type: text/plain; charset=utf-8

On Thu, Dec 31, 2026 at 5:01 PM Alan Coopersmith <
alan.coopersmith@...cle.com> wrote:

> [While the below is not about a specific piece of open source software,
>   since it involves algorithms implemented by a fair number of open source
>   cryptography providers, and used by an even larger number of open source
>   cryptography consumers, I believe it's on topic here - but please don't
>   bring tangents on how these issues were disclosed in general or other
>   impacts outside of open source to this list - there are other forums for
>   those non-open-source-software related discussions.]
>
> [...]
>
> https://csrc.nist.gov/projects/crypto-transitions advises:
> > NIST is therefore accelerating the transition from quantum-vulnerable
> > public-key algorithms, such as RSA and elliptic-curve cryptography, to
> > ML-KEM (FIPS 203), ML-DSA (FIPS 204) and SLH-DSA (FIPS 205):
> >
> >  * Now: elliptic-curve cryptography on curves smaller than 384 bits,
> >    including P-256 and Ed25519, is deprecated. NIST recommends
> >    migrating off these curves now. Finite-field Diffie-Hellman and MQV
> >    with FIPS 186-type parameters are disallowed.
> >
> >  * After December 31, 2027: those elliptic curves are disallowed. The
> >    only exception is legacy use: verifying signatures and recomputing
> >    keys for information that is already protected.
> >
> >  * After December 31, 2028: other quantum-vulnerable public-key
> >    algorithms, such as RSA and elliptic-curve cryptography on P-384
> >    and larger curves, are deprecated.
> >
> >  * After December 31, 2032: quantum-vulnerable public-key algorithms
> >    are planned to be generally disallowed.


This announcement was also made on NIST's pqc-foums list at <
https://groups.google.com/a/list.nist.gov/g/pqc-forum/c/3IPQjVAp6QY/m/j-IngguoBQAJ>.
It is generating a fair amount of questions about details, like how to
handle Ed25519 signatures that were made prior to the dates and deadlines.
There are questions from folks like Bernstein and Mattsson.

Jeff

