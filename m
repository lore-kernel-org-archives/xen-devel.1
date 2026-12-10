Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070CE606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:40:02 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1521995.1709604 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhBJ-0006jQ-Hn; Thu, 10 Dec 2026 16:39:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521995.1709604; Thu, 10 Dec 2026 16:39:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhBJ-0006h5-Ao; Thu, 10 Dec 2026 16:39:45 +0000
Received: by outflank-mailman (input) for mailman id 1521995;
 Thu, 10 Dec 2026 16:39:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhBH-0006PU-GV; Thu, 10 Dec 2026 16:39:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhBG-003xzi-T6; Thu, 10 Dec 2026 17:39:42 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b1ad5b8-2eae-0a2a0a5409dd-0a2a450c9824-40
 for <multiple-recipients>; Thu, 10 Dec 2026 17:39:42 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b1ad5cd-f479-0a2a450c0019-6882d725d956-3
 for <multiple-recipients>; Thu, 10 Dec 2026 17:39:42 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhBC-00000005ckR-1RxY; Thu, 10 Dec 2026 16:39:38 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhBC-0000000HPiv-1DXf; Thu, 10 Dec 2026 16:39:38 +0000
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
Subject: Xen Security Advisory 547 v2 (CVE-2026-145926) - Linux: guest can
 trigger DoS via xen-netback
Message-Id: <E1xbhBC-0000000HPiv-1DXf@xenbits.xenproject.org>
Date: Thu, 10 Dec 2026 16:39:38 +0000
X-purgate-ID: tlsNG-d25034/1796920782-024DFA5B-CFAABA9F/0/0
X-purgate-type: clean
X-purgate-size: 7794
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

           Xen Security Advisory CVE-2026-145926 / XSA-547
                              version 2

             Linux: guest can trigger DoS via xen-netback

UPDATES IN VERSION 2
====================

CVE assigned.

ISSUE DESCRIPTION
=================

For efficiency the PV-network protocols allows the frontend to setup
a hash cache for selecting the queue a package should be put on. For
setting up the hash cache the guest needs to provide a control ring.
When the frontend disconnects, the hash cache is destroyed, but the
configuration parameters of it are not cleared.

If the guest reconnects without control-ring, but with multiple queues,
the xen-netback driver will try to use the hash cache again, as its
configuration hasn't been cleared. This triggers a BUG(), as the
cache is not present.

IMPACT
======

A malicious guest can cause a xen-netback driver creash, resulting in
a host Denial-of-Service (DoS).

VULNERABLE SYSTEMS
==================

Systems running Linux 4.7 or newer using the Linux kernel's xen-netback
driver as the network backend for guests are vulnerable.

Systems running Linux 4.6 or older are not vulnerable. Systems not
using the Linux kernel's xen-netback driver are not vulnerable.

MITIGATION
==========

Using another network backend (e.g. the qemu based qnic backend) or a
per-guest network driver domain will prohibit the vulnerability.

Configuring the network interfaces of the guests to use only a single
queue will prohibit the vulnerability.

CREDITS
=======

This issue was discovered by Jiwoo Kim.

RESOLUTION
==========

Applying the attached patch resolves this issue.

xsa547-linux.patch     Linux

$ sha256sum xsa547*
8c0cdd17cadbf95f4d81f87accc10fd91e0cd5274b6489974a4178e3488861da  xsa547-linux.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

This issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsa1asMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZEGwIAJa0+3DhTUcIbR4THJiI2ynJzu/18gbFtawel1MP
rp9aHzaIcR7lvn1AM4cPgpqegtD30FbDp9Yuev+2TXNB8rcY28NwTirnqYKPwtTe
zR0tLHi0IIj8MU+IKKXp3m/OtIzNmvXtPcB8j+WD+FhROEbwhuWxRaNNpnfp/j9k
9UqI6do10wrDqRFZfSeaKttKGyuFmyGLepRvMJEMN0wZONHSxknNYMq2u5HNe7R1
062jz7HifHM4q4CLhE35Mf2Ds5DztpMQwWTMUQRdcPcf/el9AtZvcPbq84ljDZzh
x/0Ey9XejJ4mX3xEzu1vbJZ/MlfDaq60mc18AWOLiroD7kU=
=vYIL
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa547-linux.patch"
Content-Disposition: attachment; filename="xsa547-linux.patch"
Content-Transfer-Encoding: base64

RnJvbTogSml3b28gS2ltIDxhcnBlMTYxOEBnbWFpbC5jb20+CkRhdGU6IEZyaSwgNCBEZWMgMjAy
NiAxNjoxMTozMyArMDEwMApTdWJqZWN0OiBbUEFUQ0hdIHhlbi1uZXRiYWNrOiByZXNldCB0aGUg
aGFzaCBjb25maWd1cmF0aW9uIHdoZW4gdGhlIGNvbnRyb2wKIHJpbmcgZ29lcyBhd2F5CgpUaGUg
aGFzaCBjb25maWd1cmF0aW9uIChhbGdvcml0aG0sIGhhc2ggdHlwZXMsIGtleSBhbmQgbWFwcGlu
ZyBzaXplKSBpcwpzZXQgdXAgYnkgdGhlIGZyb250ZW5kIHRocm91Z2ggdGhlIGNvbnRyb2wgcmlu
ZywgYnV0IGl0IGlzIGtlcHQgd2hlbiB0aGUKY29udHJvbCByaW5nIGlzIGRpc2Nvbm5lY3RlZC4g
eGVudmlmX2Rpc2Nvbm5lY3RfY3RybCgpIG9ubHkgZmx1c2hlcyB0aGUKaGFzaCBjYWNoZSwgYW5k
IG9ubHkgaWYgYSBjb250cm9sIHJpbmcgd2FzIGNvbm5lY3RlZC4KCldoZXRoZXIgdG8gcHJvdmlk
ZSBhIGNvbnRyb2wgcmluZyBpcyB1cCB0byB0aGUgZnJvbnRlbmQgb24gZXZlcnkKY29ubmVjdGlv
bjogY29ubmVjdF9jdHJsX3JpbmcoKSBzaW1wbHkgc2tpcHMgaXQgd2hlbiB0aGUgZnJvbnRlbmQg
aGFzCm5vdCBwdWJsaXNoZWQgImN0cmwtcmluZy1yZWYiLiBJZiB0aGUgZnJvbnRlbmQgY29ubmVj
dHMgYWdhaW4gd2l0aG91dCBhCmNvbnRyb2wgcmluZyBhbmQgd2l0aCBtb3JlIHRoYW4gb25lIHF1
ZXVlLCB4ZW52aWZfc2VsZWN0X3F1ZXVlKCkga2VlcHMKaGFzaGluZyBwYWNrZXRzIHdpdGggdGhl
IG9sZCBhbGdvcml0aG0gYW5kIGhhc2ggdHlwZXMgYW5kIHBvcHVsYXRlcyB0aGUKaGFzaCBjYWNo
ZS4gTm90aGluZyBmbHVzaGVzIHRoZSBjYWNoZSB3aGVuIHRoYXQgY29ubmVjdGlvbiBnb2VzIGF3
YXksCmJlY2F1c2UgdGhlcmUgaXMgbm8gY29udHJvbCByaW5nLiBXaGVuIHRoZSBmcm9udGVuZCBs
YXRlciBjb25uZWN0cyB3aXRoCmEgY29udHJvbCByaW5nIGFnYWluLCB4ZW52aWZfaW5pdF9oYXNo
KCkgZmluZHMgYSBub24tZW1wdHkgY2FjaGUgYW5kCmhpdHMgQlVHX09OKHZpZi0+aGFzaC5jYWNo
ZS5jb3VudCkuCgpUaGUgY29uZmlndXJhdGlvbiBoYXMgb3V0bGl2ZWQgdGhlIGNvbnRyb2wgcmlu
ZyBzaW5jZSB0aGUgY29udHJvbApwcm90b2NvbCB3YXMgYWRkZWQuIENvbW1pdCBjMGZjZGVkMmU2
ODcgKCJ4ZW4tbmV0YmFjazogb25seQpkZWluaXRpYWxpemVkIGhhc2ggaWYgaXQgd2FzIGluaXRp
YWxpemVkIikgbWFkZSB0aGUgZmx1c2ggY29uZGl0aW9uYWwgb24KYSBjb25uZWN0ZWQgY29udHJv
bCByaW5nLCBhbmQgY29tbWl0IGEyMjg4ZDRlMzU1OSAoInhlbi1uZXRiYWNrOiBkb24ndApwb3B1
bGF0ZSB0aGUgaGFzaCBjYWNoZSBvbiBYZW5CdXMgZGlzY29ubmVjdCIpIGFkZGVkIHRoZSBCVUdf
T04oKSB0aGF0Cm5vdyBmaXJlcy4gV2l0aCB0aGUgc3RhbGUgYWxnb3JpdGhtLCB0aGUgYmFja2Vu
ZCBhbHNvIGtlZXBzIHBhc3NpbmcgaGFzaAp2YWx1ZXMgdG8gYSBmcm9udGVuZCB0aGF0IGhhcyBu
b3QgZW5hYmxlZCBoYXNoaW5nIG9uIHRoZSBuZXcgY29ubmVjdGlvbi4KClJlc2V0IHRoZSBoYXNo
IGNvbmZpZ3VyYXRpb24gaW4geGVudmlmX2RlaW5pdF9oYXNoKCksIHJpZ2h0IGFmdGVyIHRoZQpj
YWNoZSBoYXMgYmVlbiBmbHVzaGVkLiBJbiB4ZW52aWZfZGlzY29ubmVjdF9jdHJsKCksIHVuYmlu
ZCB0aGUgY29udHJvbAppbnRlcnJ1cHQgYmVmb3JlIGNhbGxpbmcgeGVudmlmX2RlaW5pdF9oYXNo
KCksIHNvIHRoYXQgbm8gY29udHJvbApyZXF1ZXN0IHN0aWxsIGJlaW5nIGhhbmRsZWQgY2FuIHNl
dCB0aGUgY29uZmlndXJhdGlvbiBhZ2Fpbi4gQQpjb25uZWN0aW9uIHdpdGhvdXQgYSBjb250cm9s
IHJpbmcgdGhlbiBubyBsb25nZXIgaGFzaGVzIHBhY2tldHMgaW50bwp0aGUgY2FjaGUsIGFuZCB0
aGUgY2FjaGUgaXMgZW1wdHkgd2hlbiB0aGUgbmV4dCBjb250cm9sIHJpbmcgaXMKY29ubmVjdGVk
LgoKVGhpcyBpcyBYU0EtNTQ3LgoKRml4ZXM6IDQwZDhhYmRlZTgwNiAoInhlbi1uZXRiYWNrOiBh
ZGQgY29udHJvbCBwcm90b2NvbCBpbXBsZW1lbnRhdGlvbiIpCkNjOiBzdGFibGVAdmdlci5rZXJu
ZWwub3JnClNpZ25lZC1vZmYtYnk6IEppd29vIEtpbSA8YXJwZTE2MThAZ21haWwuY29tPgpSZXZp
ZXdlZC1ieTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPgpTaWduZWQtb2ZmLWJ5OiBK
dWVyZ2VuIEdyb3NzIDxqZ3Jvc3NAc3VzZS5jb20+Ci0tLQogZHJpdmVycy9uZXQveGVuLW5ldGJh
Y2svaGFzaC5jICAgICAgfCAxMCArKysrKysrKysrCiBkcml2ZXJzL25ldC94ZW4tbmV0YmFjay9p
bnRlcmZhY2UuYyB8ICAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC94ZW4tbmV0YmFjay9oYXNoLmMg
Yi9kcml2ZXJzL25ldC94ZW4tbmV0YmFjay9oYXNoLmMKaW5kZXggMjBjMmM2YzViZGExLi44MTlk
MWM3YTAxYWUgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3hlbi1uZXRiYWNrL2hhc2guYworKysg
Yi9kcml2ZXJzL25ldC94ZW4tbmV0YmFjay9oYXNoLmMKQEAgLTQ2NCw0ICs0NjQsMTQgQEAgdm9p
ZCB4ZW52aWZfaW5pdF9oYXNoKHN0cnVjdCB4ZW52aWYgKnZpZikKIHZvaWQgeGVudmlmX2RlaW5p
dF9oYXNoKHN0cnVjdCB4ZW52aWYgKnZpZikKIHsKIAl4ZW52aWZfZmx1c2hfaGFzaCh2aWYpOwor
CisJLyogVGhlIGhhc2ggY29uZmlndXJhdGlvbiB3YXMgc2V0IHVwIHRocm91Z2ggdGhlIGNvbnRy
b2wgcmluZyB0aGF0CisJICogaXMgZ29pbmcgYXdheS4gUmVzZXQgaXQsIHNvIHRoYXQgYSBsYXRl
ciBjb25uZWN0aW9uIHdpdGhvdXQgYQorCSAqIGNvbnRyb2wgcmluZyBkb2VzIG5vdCBrZWVwIGhh
c2hpbmcgcGFja2V0cyBpbnRvIHRoZSBoYXNoIGNhY2hlLAorCSAqIHdoaWNoIGlzIG9ubHkgZmx1
c2hlZCB3aGVuIGEgY29udHJvbCByaW5nIGlzIGRpc2Nvbm5lY3RlZC4KKwkgKi8KKwl2aWYtPmhh
c2guYWxnID0gWEVOX05FVElGX0NUUkxfSEFTSF9BTEdPUklUSE1fTk9ORTsKKwl2aWYtPmhhc2gu
ZmxhZ3MgPSAwOworCW1lbXNldCh2aWYtPmhhc2gua2V5LCAwLCBzaXplb2YodmlmLT5oYXNoLmtl
eSkpOworCXZpZi0+aGFzaC5zaXplID0gMDsKIH0KZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3hl
bi1uZXRiYWNrL2ludGVyZmFjZS5jIGIvZHJpdmVycy9uZXQveGVuLW5ldGJhY2svaW50ZXJmYWNl
LmMKaW5kZXggZWE1ODRjYzU4MWM2Li5hMjVjOGVhNzIyOTAgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMv
bmV0L3hlbi1uZXRiYWNrL2ludGVyZmFjZS5jCisrKyBiL2RyaXZlcnMvbmV0L3hlbi1uZXRiYWNr
L2ludGVyZmFjZS5jCkBAIC04MTgsOSArODE4LDkgQEAgdm9pZCB4ZW52aWZfZGlzY29ubmVjdF9k
YXRhKHN0cnVjdCB4ZW52aWYgKnZpZikKIHZvaWQgeGVudmlmX2Rpc2Nvbm5lY3RfY3RybChzdHJ1
Y3QgeGVudmlmICp2aWYpCiB7CiAJaWYgKHZpZi0+Y3RybF9pcnEpIHsKLQkJeGVudmlmX2RlaW5p
dF9oYXNoKHZpZik7CiAJCXVuYmluZF9mcm9tX2lycWhhbmRsZXIodmlmLT5jdHJsX2lycSwgdmlm
KTsKIAkJdmlmLT5jdHJsX2lycSA9IDA7CisJCXhlbnZpZl9kZWluaXRfaGFzaCh2aWYpOwogCX0K
IAogCWlmICh2aWYtPmN0cmwuc3JpbmcpIHsKLS0gCjIuNTYuMAoK

--=separator--

