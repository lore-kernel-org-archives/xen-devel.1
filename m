Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4070C606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:43:15 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1520265.1708133 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbNZ1-0007KW-Kw; Wed, 09 Dec 2026 19:42:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520265.1708133; Wed, 09 Dec 2026 19:42:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbNZ1-0007Je-GC; Wed, 09 Dec 2026 19:42:55 +0000
Received: by outflank-mailman (input) for mailman id 1520265;
 Wed, 09 Dec 2026 19:42:54 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbNZ0-0007En-Gj; Wed, 09 Dec 2026 19:42:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbNYz-006ENL-Te; Wed, 09 Dec 2026 20:42:53 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b19af25-e002-0a2a0a5209dd-0a2a4508c3b4-24
 for <multiple-recipients>; Wed, 09 Dec 2026 20:42:53 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b19af3c-f659-0a2a45080019-6882d72595ac-3
 for <multiple-recipients>; Wed, 09 Dec 2026 20:42:53 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbNYv-00000003ScT-0s1a; Wed, 09 Dec 2026 19:42:49 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbNYv-00000005ktm-0aD7; Wed, 09 Dec 2026 19:42:49 +0000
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
Subject: Xen Security Advisory 548 v1 (CVE-2026-142565) - x86: shared info
 page reference underflow on soft reset
Message-Id: <E1xbNYv-00000005ktm-0aD7@xenbits.xenproject.org>
Date: Wed, 09 Dec 2026 19:42:49 +0000
X-purgate-ID: tlsNG-c1860d/1796845373-CCD7087B-E3815480/0/0
X-purgate-type: clean
X-purgate-size: 6611
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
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

           Xen Security Advisory CVE-2026-142565 / XSA-548

      x86: shared info page reference underflow on soft reset

ISSUE DESCRIPTION
=================

The shared info page of a domain belongs to Xen, and is only freed on
domain destruction.  An HVM or PVH guest can map the page into its physical
address space and then release it again using XENMEM_decrease_reservation.
This drops the only reference held on the page, while Xen keeps using it.

When a soft reset is then performed on the domain, Xen attempts to take
a temporary reference on the shared info page.  It fails to notice that
no reference could be obtained, and drops one regardless.  The reference
count underflows, corrupting the state recorded for the page, and Xen
hits a BUG() check when the page is freed as part of destroying the
domain.

IMPACT
======

A malicious or buggy HVM or PVH guest kernel can crash the host, leading
to a Denial of Service (DoS) affecting the entire system.

VULNERABLE SYSTEMS
==================

Xen versions 4.7 and onwards are vulnerable.  Xen versions 4.6 and
older are not vulnerable.

Only x86 systems are vulnerable.  Arm systems are not vulnerable.

Only HVM and PVH guests can leverage the vulnerability, and only when
the toolstack performs a soft reset at the request of the guest.  The
xl toolstack does so by default, for HVM guests only.

MITIGATION
==========

Not performing soft resets avoids the issue.

With xl, soft resets can be avoided by changing the
on_soft_reset= action to anything other than "soft-reset" in the
guest configuration file, for example on_soft_reset="restart".
Guests which rely on soft reset, for example to kexec, will then be
restarted instead.

CREDITS
=======

This issue was discovered by an automated scan run by AMD.  It was
subsequently reported by Anthropic's OSS-Scanner service.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa548.patch           xen-unstable - Xen 4.17.x

$ sha256sum xsa548*
fbbd9810fd197b0f292e48cd692348e8c7fd3403e2e36b72bdd1e9d5a1eb7ff5  xsa548.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

The issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsZrygMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZjvcH/34m/IQlztn7g/yHBowH3NHveeyuoishUfq8yLHI
qDK+LDqDoKO9V6mpmt83ku1udr5Y4H/+y6peADNP/+v2wlofV4OCsTfGX+snB/3m
QQpgT4PhXTqK8IySKybRcXWG9VFO5RhdFY5nXM6es5nNM+IdXxqMOGdzNRXvk51/
HNWJbtSnEJVedv90c/CLSzYLzvZ1W2w1ufcB8Ps10IcQUi499WEUoUfV8SGzVz1r
mr6d3pdWofrTvJ8klvcKjtNEasFucTu1vj7YkZ680XRKtNImKkgQyBHD6WmfdDyt
jI/2sWEKtcaAN4XT+QJTo1So4P7iz2OBfrskgXUv+lmWSQw=
=OIeY
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa548.patch"
Content-Disposition: attachment; filename="xsa548.patch"
Content-Transfer-Encoding: base64

RnJvbTogUm9nZXIgUGF1IE1vbm5lIDxyb2dlckB4ZW5wcm9qZWN0Lm9yZz4KRGF0ZTogRnJpLCA0
IERlYyAyMDI2IDE1OjI0OjAyICswMTAwClN1YmplY3Q6IFtQQVRDSF0geDg2L2h2bTogZml4IHBv
c3NpYmxlIHNoYXJlZF9pbmZvIHBhZ2UgcmVmZXJlbmNlIGltYmFsYW5jZSBvbgogc29mdC1yZXNl
dApNSU1FLVZlcnNpb246IDEuMApDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRG
LTgKQ29udGVudC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdAoKYXJjaF9kb21haW5fc29mdF9yZXNl
dCgpIGF0dGVtcHRzIHRvIHRha2UgYSBwYWdlIHJlZmVyZW5jZSBvbiB0aGUKc2hhcmVkX2luZm8g
cGFnZSwgYnV0IGZhaWxzIHRvIGNoZWNrIGZvciBzdWNjZXNzLiAgSXQgcHJvY2VlZHMgYW5kCnVu
Y29uZGl0aW9uYWxseSBwdXRzIGEgcmVmZXJlbmNlIGxhdGVyLgoKV2hpbGUgaXQncyBub3QgbmVj
ZXNzYXJ5IHRvIHRha2UgYSBzaGFyZWRfaW5mbyBwYWdlIHJlZmVyZW5jZQooZC0+c2hhcmVkX2lu
Zm8ncyBsaWZldGltZSBpcyB0aGUgc2FtZSBhcyB0aGUgZG9tYWluLCBhbmQgY2Fubm90IGJlIGZy
ZWVkCmVhcmxpZXIpLCBkbyBzbyB0byBlbnN1cmUgdGhlIHBhZ2Ugc3RhdGUgaXMgYXMgaW50ZW5k
ZWQsIGFuZCBkcm9wIGl0CmFmdGVyd2FyZHMuICBJZiBhIHJlZmVyZW5jZSBjYW5ub3QgYmUgdGFr
ZW4sIG9yIHRoZSBwYWdlIG93bmVyIGRvZXNuJ3QKbWF0Y2ggdGhlIGRvbWFpbiByZWZ1c2UgdG8g
ZG8gdGhlIHNvZnQgcmVzZXQuCgpUaGlzIGlzIFhTQS01NDggLyBDVkUtMjAyNi0xNDI1NjUuCgpG
aXhlczogMzIzNWNiZmU4MDMwICgiYXJjaC1zcGVjaWZpYyBob29rcyBmb3IgZG9tYWluX3NvZnRf
cmVzZXQoKSIpCk9TUy1TY2FubmVyLUlEOiBBTlQtMjAyNi1OSkZUMVdGRwpTaWduZWQtb2ZmLWJ5
OiBSb2dlciBQYXUgTW9ubsOpIDxyb2dlckB4ZW5wcm9qZWN0Lm9yZz4KUmV2aWV3ZWQtYnk6IEph
biBCZXVsaWNoIDxqYmV1bGljaEBzdXNlLmNvbT4KLS0tCiB4ZW4vYXJjaC94ODYvZG9tYWluLmMg
fCAxMiArKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDUgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L2RvbWFpbi5jIGIveGVuL2FyY2gv
eDg2L2RvbWFpbi5jCmluZGV4IDk3NjI5ZjczNDA4OS4uZjcyZTQzNWQ1MzVjIDEwMDY0NAotLS0g
YS94ZW4vYXJjaC94ODYvZG9tYWluLmMKKysrIGIveGVuL2FyY2gveDg2L2RvbWFpbi5jCkBAIC0x
MDQ3LDExICsxMDQ3LDE1IEBAIGludCBhcmNoX2RvbWFpbl9zb2Z0X3Jlc2V0KHN0cnVjdCBkb21h
aW4gKmQpCiAKICAgICAvKgogICAgICAqIFRoZSBzaGFyZWRfaW5mbyBwYWdlIG5lZWRzIHRvIGJl
IHJlcGxhY2VkIHdpdGggYSBuZXcgcGFnZSwgb3RoZXJ3aXNlIHdlCi0gICAgICogd2lsbCBnZXQg
YSBob2xlIGlmIHRoZSBkb21haW4gZG9lcyBYRU5NQVBTUEFDRV9zaGFyZWRfaW5mby4KKyAgICAg
KiB3aWxsIGdldCBhIGhvbGUgaWYgdGhlIGRvbWFpbiBkb2VzIFhFTk1BUFNQQUNFX3NoYXJlZF9p
bmZvLiAgVGFrZSBhCisgICAgICogdHJhbnNpZW50IHJlZmVyZW5jZSBqdXN0IHRvIGVuc3VyZSB0
aGUgcGFnZSBzdGF0ZSBpcyBhcyBleHBlY3RlZC4KICAgICAgKi8KIAogICAgIG93bmVyID0gcGFn
ZV9nZXRfb3duZXJfYW5kX3JlZmVyZW5jZShwYWdlKTsKLSAgICBBU1NFUlQoIG93bmVyID09IGQg
KTsKKyAgICBpZiAoIG93bmVyICkKKyAgICAgICAgcHV0X3BhZ2UocGFnZSk7CisgICAgaWYgKCBv
d25lciAhPSBkICkKKyAgICAgICAgcmV0dXJuIC1FSUxTRVE7CiAKICAgICBtZm4gPSBwYWdlX3Rv
X21mbihwYWdlKTsKICAgICBnZm4gPSBtZm5fdG9fZ2ZuKGQsIG1mbik7CkBAIC0xMDYxLDcgKzEw
NjUsNyBAQCBpbnQgYXJjaF9kb21haW5fc29mdF9yZXNldChzdHJ1Y3QgZG9tYWluICpkKQogICAg
ICAqIHRvIHRoZSBkb21haW4ncyBhZGRyZXNzIHNwYWNlIGFuZCB0aGVyZSBpcyBub3RoaW5nIHRv
IHJlcGxhY2UuCiAgICAgICovCiAgICAgaWYgKCBnZm5fZXEoZ2ZuLCBJTlZBTElEX0dGTikgKQot
ICAgICAgICBnb3RvIGV4aXRfcHV0X3BhZ2U7CisgICAgICAgIHJldHVybiAwOwogCiAgICAgaWYg
KCAhbWZuX2VxKGdldF9nZm5fcXVlcnkoZCwgZ2ZuX3goZ2ZuKSwgJnAybXQpLCBtZm4pICkKICAg
ICB7CkBAIC0xMTExLDggKzExMTUsNiBAQCBpbnQgYXJjaF9kb21haW5fc29mdF9yZXNldChzdHJ1
Y3QgZG9tYWluICpkKQogCiAgZXhpdF9wdXRfZ2ZuOgogICAgIHB1dF9nZm4oZCwgZ2ZuX3goZ2Zu
KSk7Ci0gZXhpdF9wdXRfcGFnZToKLSAgICBwdXRfcGFnZShwYWdlKTsKIAogICAgIHJldHVybiBy
ZXQ7CiB9Ci0tIAoyLjU1LjAKCg==

--=separator--

