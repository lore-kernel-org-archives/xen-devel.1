Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5724D606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:21:12 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1513008.1704816 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEEd-0005mh-0o; Thu, 03 Dec 2026 21:20:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513008.1704816; Thu, 03 Dec 2026 21:20:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEEc-0005mI-Pm; Thu, 03 Dec 2026 21:20:58 +0000
Received: by outflank-mailman (input) for mailman id 1513008;
 Thu, 03 Dec 2026 21:20:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xZEEa-0005gV-Og; Thu, 03 Dec 2026 21:20:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZEEa-00FI7G-5I; Thu, 03 Dec 2026 22:20:56 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b11dd33-e002-0a2a0a5209dd-0a2a4501dbe0-4
 for <multiple-recipients>; Thu, 03 Dec 2026 22:20:56 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b11dd36-5bcc-0a2a45010019-6882d725c54e-3
 for <multiple-recipients>; Thu, 03 Dec 2026 22:20:56 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xZEEW-000000091d7-0NAo; Thu, 03 Dec 2026 21:20:52 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xZEEW-0000000CqXN-0AvL; Thu, 03 Dec 2026 21:20:52 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 543 v1 (CVE-2026-142564) - x86:
 insufficient grant unmapping checks for HVM domains
Message-Id: <E1xZEEW-0000000CqXN-0AvL@xenbits.xenproject.org>
Date: Thu, 03 Dec 2026 21:20:52 +0000
X-purgate-ID: tlsNG-d62444/1796332856-CB54D5FD-D36C7652/0/0
X-purgate-type: clean
X-purgate-size: 6422
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=separator
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

           Xen Security Advisory CVE-2026-142564 / XSA-543

       x86: insufficient grant unmapping checks for HVM domains

ISSUE DESCRIPTION
=================

Grants allow a domain to map pages of another domain, either read-only
or writable.  When an x86 HVM or PVH guest unmaps a grant, Xen checks
that the address given by the guest holds a grant mapping of the right
page, but not whether that mapping is the read-only or the writable one.

A HVM/PVH domain which has the same page mapped both writable and read-only
can therefore ask Xen to remove its writable mapping while naming the
read-only one.  Xen then no longer accounts for a writable mapping, but
the guest still has it.

This is the same problem that XSA-234 fixed for PV guests.

IMPACT
======

A domain can retain an unaccounted writable mapping to a page.  This can
lead to privilege escalation, Denial of Service (DoS) affecting the entire
host, and information leaks.

VULNERABLE SYSTEMS
==================

Xen versions 4.0 and onwards are vulnerable.  Xen versions 3.4 and
older are not vulnerable.

Only x86 systems are vulnerable.  Arm systems are not vulnerable.

Only HVM and PVH domains can leverage the vulnerability.

MITIGATION
==========

There is no known mitigation.

CREDITS
=======

This issue was discovered by an automated scan run by AMD.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa543.patch           xen-unstable - Xen 4.17.x

$ sha256sum xsa543*
615a54b90403e655756fa984738097ee35e334550e7ce5a8e433fe8c8e77e5c4  xsa543.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

The issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsR3RoMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZRq4H/2M0qRDDGj7UDLSmrnm7g+gUslArIzcNKl53asma
XWqI31w2dQ6DknZMthHDBJvvorWUxEvcqpSNYqYKc6X4BZDfjfg8JozpHi9WBtLL
4FmmQ2cSv8HBj0TUmuDQIGryexxQGM8zICTlumOSCeFyZL9YcQ0hTjYyWWYi+TcW
Lbjpw0AeLQZSwOdTf9aqVH1sMM6MuFe8iLjlIuDpxAIjl5H79O0BUuvPruuQ6leY
76biUX5No27HhXIOuJwJd5QYxzGEdqAk0cRm87/VopPhMb2VZ+O7B4cbnEsTg7x5
Fith5amVEHpvy2uv7vUy7Ao8kUwud3oFh+Xvnvpbf93nAkQ=
=l8Fd
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa543.patch"
Content-Disposition: attachment; filename="xsa543.patch"
Content-Transfer-Encoding: base64

RnJvbTogUm9nZXIgUGF1IE1vbm5lIDxyb2dlckB4ZW5wcm9qZWN0Lm9yZz4KRGF0ZTogVGh1LCAz
IERlYyAyMDI2IDE3OjUzOjQ0ICswMTAwClN1YmplY3Q6IFtQQVRDSF0geDg2L2h2bTogY2hlY2sg
dGhlIHR5cGUgb2YgZ3JhbnQgbWFwcGluZ3Mgb24gdW5tYXAKTUlNRS1WZXJzaW9uOiAxLjAKQ29u
dGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04CkNvbnRlbnQtVHJhbnNmZXItRW5j
b2Rpbmc6IDhiaXQKCldoZW4gYSBncmFudCBpcyB1bm1hcHBlZCBmcm9tIGFuIEhWTS9QVkggZ3Vl
c3QsIFhlbiByZW1vdmVzIHRoZSBwMm0gZW50cnkKYXQgdGhlIGFkZHJlc3Mgc3VwcGxpZWQgYnkg
dGhlIGd1ZXN0IGFuZCByZWxlYXNlcyB0aGUgcGluIGhlbGQgYnkgdGhlCm1hcHBpbmcgaGFuZGxl
LiAgcmVwbGFjZV9ncmFudF9wMm1fbWFwcGluZygpIG9ubHkgY2hlY2tzIHRoYXQgdGhlIGVudHJ5
IGF0CnRoYXQgYWRkcmVzcyBpcyBhIGdyYW50IG1hcHBpbmcgb2YgdGhlIGV4cGVjdGVkIGZyYW1l
LCBub3Qgd2hldGhlciBpdCdzIGEKcmVhZC1vbmx5IG9yIGEgcmVhZC13cml0ZSBvbmUuCgpBIGd1
ZXN0IGhhdmluZyB0aGUgc2FtZSBmcmFtZSBtYXBwZWQgYm90aCByZWFkLXdyaXRlIGFuZCByZWFk
LW9ubHkgY2FuCmhlbmNlIHVubWFwIHRoZSByZWFkLXdyaXRlIGhhbmRsZSB3aGlsZSBwYXNzaW5n
IHRoZSBhZGRyZXNzIG9mIHRoZQpyZWFkLW9ubHkgbWFwcGluZy4gIFRoZSB3cml0ZSBwaW4gaXMg
dGhlbiBkcm9wcGVkLCB0b2dldGhlciB3aXRoIHRoZQp3cml0YWJsZSB0eXBlIHJlZmVyZW5jZSBp
ZiBvbmUgd2FzIHRha2VuLCB3aGlsZSB0aGUgcmVhZC13cml0ZSBwMm0gZW50cnkKc3RheXMgaW4g
cGxhY2UgYmFja2VkIG9ubHkgYnkgdGhlIHJlYWQgcGluIG9mIHRoZSBvdGhlciBoYW5kbGUuCgpS
ZWZ1c2UgdGhlIHVubWFwIHVubGVzcyB0aGUgdHlwZSBvZiB0aGUgcDJtIGVudHJ5IG1hdGNoZXMg
dGhlIGZsYWdzIHRoZQpoYW5kbGUgd2FzIG1hcHBlZCB3aXRoLiAgVGhlIGZsYWdzIHBhc3NlZCB0
byB0aGUgZnVuY3Rpb24gYXJlIGFscmVhZHkKdGhvc2Ugb2YgdGhlIGV4aXN0aW5nIG1hcHBpbmcs
IHNvIG5vIG5ldyBwYXJhbWV0ZXIgaXMgbmVlZGVkLgoKVGhpcyBpcyB0aGUgSFZNIGNvdW50ZXJw
YXJ0IG9mIFhTQS0yMzQsIHdoaWNoIGFkZGVkIHRoZSBlcXVpdmFsZW50IGNoZWNrCmZvciBQViBn
dWVzdHMgaW4gMTZiMTQxNGRlOTFiICgiZ250dGFiOiBhbHNvIHZhbGlkYXRlIFBURSBwZXJtaXNz
aW9ucyB1cG9uCmRlc3Ryb3kvcmVwbGFjZSIpLgoKVGhpcyBpcyBYU0EtNTQzIC8gQ1ZFLTIwMjYt
MTQyNTY0CgpGaXhlczogYjM3ZDMwYzhmYzUyICgiTWFwcGluZyBncmFudCByZWZlcmVuY2VzIGlu
dG8gSFZNIGd1ZXN0cywgdGFrZSAyIikKU2lnbmVkLW9mZi1ieTogUm9nZXIgUGF1IE1vbm7DqSA8
cm9nZXJAeGVucHJvamVjdC5vcmc+ClJldmlld2VkLWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcu
Y29vcGVyM0BjaXRyaXguY29tPgotLS0KIHhlbi9hcmNoL3g4Ni9odm0vZ3JhbnRfdGFibGUuYyB8
IDUgKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L2h2bS9ncmFudF90YWJsZS5jIGIveGVuL2FyY2gv
eDg2L2h2bS9ncmFudF90YWJsZS5jCmluZGV4IGFmZTQ0OWQ4ODgyYy4uZmE4YzE3MTk5ZGE0IDEw
MDY0NAotLS0gYS94ZW4vYXJjaC94ODYvaHZtL2dyYW50X3RhYmxlLmMKKysrIGIveGVuL2FyY2gv
eDg2L2h2bS9ncmFudF90YWJsZS5jCkBAIC0zOCw3ICszOCw4IEBAIGludCByZXBsYWNlX2dyYW50
X3AybV9tYXBwaW5nKHVpbnQ2NF90IGFkZHIsIG1mbl90IGZyYW1lLAogICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgdWludDY0X3QgbmV3X2FkZHIsIHVuc2lnbmVkIGludCBmbGFncykKIHsK
ICAgICB1bnNpZ25lZCBsb25nIGdmbiA9ICh1bnNpZ25lZCBsb25nKShhZGRyID4+IFBBR0VfU0hJ
RlQpOwotICAgIHAybV90eXBlX3QgdHlwZTsKKyAgICBwMm1fdHlwZV90IHR5cGUsIGV4cF90eXBl
ID0gKGZsYWdzICYgR05UTUFQX3JlYWRvbmx5KSA/IHAybV9ncmFudF9tYXBfcm8KKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICA6IHAybV9n
cmFudF9tYXBfcnc7CiAgICAgbWZuX3Qgb2xkX21mbjsKICAgICBzdHJ1Y3QgZG9tYWluICpkID0g
Y3VycmVudC0+ZG9tYWluOwogCkBAIC00Niw3ICs0Nyw3IEBAIGludCByZXBsYWNlX2dyYW50X3Ay
bV9tYXBwaW5nKHVpbnQ2NF90IGFkZHIsIG1mbl90IGZyYW1lLAogICAgICAgICByZXR1cm4gR05U
U1RfZ2VuZXJhbF9lcnJvcjsKIAogICAgIG9sZF9tZm4gPSBnZXRfZ2ZuX3F1ZXJ5KGQsIGdmbiwg
JnR5cGUpOwotICAgIGlmICggIXAybV9pc19ncmFudCh0eXBlKSB8fCAhbWZuX2VxKG9sZF9tZm4s
IGZyYW1lKSApCisgICAgaWYgKCB0eXBlICE9IGV4cF90eXBlIHx8ICFtZm5fZXEob2xkX21mbiwg
ZnJhbWUpICkKICAgICB7CiAgICAgICAgIHB1dF9nZm4oZCwgZ2ZuKTsKICAgICAgICAgZ2Rwcmlu
dGsoWEVOTE9HX1dBUk5JTkcsCi0tIAoyLjU1LjAKCg==

--=separator--

