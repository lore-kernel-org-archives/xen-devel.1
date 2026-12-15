Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5AB606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=Xd6XLMai
Received: from list by lists.xenproject.org with outflank-mailman.1531841.1714454 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRGT-0008K5-Df; Tue, 15 Dec 2026 12:04:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531841.1714454; Tue, 15 Dec 2026 12:04:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRGQ-0008CW-Vt; Tue, 15 Dec 2026 12:04:15 +0000
Received: by outflank-mailman (input) for mailman id 1531841;
 Tue, 15 Dec 2026 12:04:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xdRG9-0005Az-9h; Tue, 15 Dec 2026 12:03:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRG8-000TTJ-GY; Tue, 15 Dec 2026 13:03:56 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b212ca4-8faa-0a2a0a5109dd-0a2a4504e1a6-44
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:56 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b212cab-b57f-0a2a45040019-6882d725b914-3
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:56 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRG5-0000000GZMd-0OO1;
 Tue, 15 Dec 2026 12:03:53 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRG5-0000000Cimw-0EBK;
 Tue, 15 Dec 2026 12:03:53 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20200302mail header.d=xen.org header.i="@xen.org" header.h="Date:Message-Id:Subject:CC:From:To:MIME-Version:Content-Transfer-Encoding:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xen.org;
	s=20200302mail; h=Date:Message-Id:Subject:CC:From:To:MIME-Version:
	Content-Transfer-Encoding:Content-Type;
	bh=0gYm0tI3S0Xij1fDcCEZJRWE9JHOHHGXleD/7jgD3is=; b=Xd6XLMaiMNWJdxN79ZrNaH7Cey
	5m9VP4Gya0BFswwvkvcVSUDS2EsE53VTHSrQcxnEN6NfKzu9PPFQtgiWZf9KEbSn26b0hj/wVukCv
	9Ht69+mOW0SfpAK5BxFL5bPgwepNv8vEGOaSDDIxjE2kFg0xEIUP2sLWqrL1fuuz6jKs=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 541 v2 (CVE-2026-142562) - Arm: incorrect
 unmap of grants
Message-Id: <E1xdRG5-0000000Cimw-0EBK@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:53 +0000
X-purgate-ID: tlsNG-ebf023/1797336236-C24CBB50-48023E4E/0/0
X-purgate-type: clean
X-purgate-size: 11442
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=separator
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

           Xen Security Advisory CVE-2026-142562 / XSA-541
                              version 2

                    Arm: incorrect unmap of grants

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

On Arm, Xen does not check that the address given to
GNTTABOP_unmap_grant_ref is where the grant is mapped.  This allows a
domain to keep a granted page mapped in its second stage translation
after the grant has been released.

No reference to the page is held for such a left-over mapping, so the
page can be freed and re-used while the domain still has access to it.

IMPACT
======

A domain can retain access to memory it's no longer supposed to access.
This can lead to privilege escalation, Denial of Service (DoS) affecting
the entire host, and information leaks.

VULNERABLE SYSTEMS
==================

All Xen versions from 4.3 onwards are vulnerable.  Xen versions 4.2 and
earlier are not vulnerable.

Only Arm systems are vulnerable.  x86 systems are not vulnerable.

MITIGATION
==========

There is no known mitigation.

CREDITS
=======

This issue was discovered by Michal Orzel of AMD.

RESOLUTION
==========

Applying the appropriate attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa541.patch           xen-unstable - Xen 4.18.x
xsa541-4.17.patch      Xen 4.17.x

$ sha256sum xsa541*
ae5b917a17fd9f5cf06858c4e7895c4eda408a870defc65b4f9300af0476b71c  xsa541.patch
0e0be48254b45264eb74e7722ce46413466e9724a55b4c98fb3ebb84498da440  xsa541-4.17.patch
$

DEPLOYMENT DURING EMBARGO
=========================

Deployment of the patches and/or mitigations described above (or
others which are substantially similar) is permitted during the
embargo, even on public-facing systems with untrusted guest users and
administrators.

But: Distribution of updated software is prohibited (except to other
members of the predisclosure list).

Predisclosure list members who wish to deploy significantly different
patches and/or mitigations, please contact the Xen Project Security
Team.

(Note: this during-embargo deployment notice is retained in
post-embargo publicly released Xen Project advisories, even though it
is then no longer applicable.  This is to enable the community to have
oversight of the Xen Project Security Team's decisionmaking.)

For more information about permissible uses of embargoed information,
consult the Xen Project community's agreed Security Policy:
  http://www.xenproject.org/security-policy.html
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGsMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZjboH/2Milw52Dp3EX1t4KQLDQrOAI101sPkbZ6/eGUcZ
JnixJqO5Qgg4kui59CtNzkTAmW89JvHF/QCK7NYmE5gHPBHqG9sMDBI7L8iRQOKA
XVeZOvXWUPJxHV/6M5XTojzY3LVu+a2Oo0Mrs/3oQEOeD6k3zmLGRJTa9LQbZwCX
ITnh7BZyKbttwfU4dhCrHkBE6We4V0/IQnNrzsWwZWuEaQNuYdYEsoZzeXNQrrO4
rsCpiLn/YMhltoMgmg3CJ0+quLAq9CQqXtFYGrfqbNHvovycgdE5bbtG6UaeE1rP
4Yae43fC9rHZErm/cQMg14IJ5tjTx+ONLR01IdJ4rFLnLag=
=K2fn
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa541.patch"
Content-Disposition: attachment; filename="xsa541.patch"
Content-Transfer-Encoding: base64

RnJvbTogTWljaGFsIE9yemVsIDxtaWNoYWwub3J6ZWxAYW1kLmNvbT4KRGF0ZTogVGh1LCAzIERl
YyAyMDI2IDEyOjExOjI3ICswMTAwClN1YmplY3Q6IFtQQVRDSF0geGVuL2FybTogUHJvcGVybHkg
dmFsaWRhdGUgdGhlIGdmbiBpbgogcmVwbGFjZV9ncmFudF9ob3N0X21hcHBpbmcoKQpNSU1FLVZl
cnNpb246IDEuMApDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVu
dC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdAoKVW5saWtlIHg4Niwgb24gQXJtIHdlIGRvbid0IGNo
ZWNrIHRoZSBnZm4gcHJvdmlkZWQgYnkgdGhlIGd1ZXN0IGlmCml0IGNvbnRhaW5zIGEgZ3JhbnQg
bWFwcGluZyBvciBub3QgYW5kIGlmIHRoZSBjb3JyZXNwb25kaW5nIG1mbiBlcXVhbHMgdGhlCmJh
Y2tpbmcgbWZuLiBwMm1fcmVtb3ZlX21hcHBpbmcoKSBvbmx5IGNvbXBhcmVzIHRoZSBtZm4gY3Vy
cmVudGx5IG1hcHBlZAp3aXRoIHRoZSBvbmUgcHJvdmlkZWQgaWYgdGhlIGdmbiBpcyBSQU0sIGdy
YW50IG9yIGZvcmVpZ24gbWFwcGluZy4gSWYgdGhlCmdmbiBtYXBzIGFueXRoaW5nIGVsc2UgKGUu
Zy4gZW1wdHkgb3IgTU1JTyksIHAybV9zZXRfZW50cnkoKSByZW1vdmVzIHRoZQptYXBwaW5nICh1
bmxlc3MgZW1wdHkpIHdoaWNoIGlzIG5vdCB0aGUgYWN0dWFsIGdyYW50IG1hcHBpbmcuIFRoZSBn
cmFudAp1bm1hcCBvcGVyYXRpb24gc3VjY2VlZHMsIFhlbiByZWxlYXNlcyB0aGUgZ3JhbnQgYW5k
IGRyb3BzIHRoZSBwYWdlCnJlZmVyZW5jZSBidXQgdGhlIGdyYW50ZWUgaXMgc3RpbGwgYWJsZSB0
byBhY2Nlc3MgdGhlIGdyYW50ZWQgcGFnZQphZnRlcndhcmRzIHRoYXQgY291bGQgYmUgcmUtdXNl
ZCBieSBYZW4gb3IgYW5vdGhlciBkb21haW4uCgpBbHNvIGNoZWNrIHRoYXQgdGhlIHR5cGUgb2Yg
dGhlIG1hcHBpbmcgKHJlYWQtb25seSB2cyByZWFkLXdyaXRlKSBtYXRjaGVzCnRoZSBvbmUgdGhl
IGdyYW50IHdhcyBtYXBwZWQgd2l0aC4KClRoaXMgaXMgWFNBLTU0MSAvIENWRS0yMDI2LTE0MjU2
Mi4KCkZpeGVzOiBjNjZhZjBlYTVkZDYgKCJ4ZW4vYXJtOiBpbXBsZW1lbnQgcGFnZSByZWZlcmVu
Y2UgYW5kIGdudHRhYiBmdW5jdGlvbnMgbmVlZGVkIGJ5IGdyYW50X3RhYmxlLmMiKQpTaWduZWQt
b2ZmLWJ5OiBNaWNoYWwgT3J6ZWwgPG1pY2hhbC5vcnplbEBhbWQuY29tPgpSZXZpZXdlZC1ieTog
SnVsaWVuIEdyYWxsIDxqZ3JhbGxAYW1hem9uLmNvbT4KW0FkanVzdCB0byBhdm9pZCBpbnRyb2R1
Y2luZyBYU0EtNTQzIHRvIEFSTV0KU2lnbmVkLW9mZi1ieTogUm9nZXIgUGF1IE1vbm7DqSA8cm9n
ZXJAeGVucHJvamVjdC5vcmc+ClJldmlld2VkLWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29v
cGVyM0BjaXRyaXguY29tPgotLS0KIHhlbi9hcmNoL2FybS9tbS5jIHwgMjAgKysrKysrKysrKysr
KysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAxOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL21tLmMgYi94ZW4vYXJjaC9hcm0vbW0uYwppbmRl
eCA3NTFmMmY0MmZiLi42Y2M3YTg0NWRiIDEwMDY0NAotLS0gYS94ZW4vYXJjaC9hcm0vbW0uYwor
KysgYi94ZW4vYXJjaC9hcm0vbW0uYwpAQCAtNDM5LDExICs0MzksMjkgQEAgaW50IHJlcGxhY2Vf
Z3JhbnRfaG9zdF9tYXBwaW5nKHVpbnQ2NF90IGdwYWRkciwgbWZuX3QgZnJhbWUsCiAgICAgZ2Zu
X3QgZ2ZuID0gZ2FkZHJfdG9fZ2ZuKGdwYWRkcik7CiAgICAgc3RydWN0IGRvbWFpbiAqZCA9IGN1
cnJlbnQtPmRvbWFpbjsKICAgICBpbnQgcmM7CisgICAgbWZuX3Qgb2xkX21mbjsKKyAgICBwMm1f
dHlwZV90IHR5cGUsIGV4cF90eXBlID0gKGZsYWdzICYgR05UTUFQX3JlYWRvbmx5KSA/IHAybV9n
cmFudF9tYXBfcm8KKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICA6IHAybV9ncmFudF9tYXBfcnc7CisgICAgc3RydWN0IHAybV9kb21haW4g
KnAybSA9IHAybV9nZXRfaG9zdHAybShkKTsKIAogICAgIGlmICggbmV3X2dwYWRkciAhPSAwIHx8
IChmbGFncyAmIEdOVE1BUF9jb250YWluc19wdGUpICkKICAgICAgICAgcmV0dXJuIEdOVFNUX2dl
bmVyYWxfZXJyb3I7CiAKLSAgICByYyA9IGd1ZXN0X3BoeXNtYXBfcmVtb3ZlX3BhZ2UoZCwgZ2Zu
LCBmcmFtZSwgMCk7CisgICAgcDJtX3dyaXRlX2xvY2socDJtKTsKKworICAgIG9sZF9tZm4gPSBw
Mm1fZ2V0X2VudHJ5KHAybSwgZ2ZuLCAmdHlwZSwgTlVMTCwgTlVMTCwgTlVMTCk7CisgICAgaWYg
KCB0eXBlICE9IGV4cF90eXBlIHx8ICFtZm5fZXEob2xkX21mbiwgZnJhbWUpICkKKyAgICB7Cisg
ICAgICAgIHAybV93cml0ZV91bmxvY2socDJtKTsKKyAgICAgICAgZ2RwcmludGsoWEVOTE9HX1dB
Uk5JTkcsCisgICAgICAgICAgICAgICAgICJPbGQgbWFwcGluZyBpbnZhbGlkICh0eXBlICVkLCBt
Zm4gJSJQUklfbWZuIiwgZnJhbWUgJSJQUklfbWZuIilcbiIsCisgICAgICAgICAgICAgICAgIHR5
cGUsIG1mbl94KG9sZF9tZm4pLCBtZm5feChmcmFtZSkpOworICAgICAgICByZXR1cm4gR05UU1Rf
Z2VuZXJhbF9lcnJvcjsKKyAgICB9CisKKyAgICByYyA9IHAybV9zZXRfZW50cnkocDJtLCBnZm4s
IDEsIElOVkFMSURfTUZOLCBwMm1faW52YWxpZCwgcDJtX2FjY2Vzc19yd3gpOworCisgICAgcDJt
X3dyaXRlX3VubG9jayhwMm0pOwogCiAgICAgcmV0dXJuIHJjID8gR05UU1RfZ2VuZXJhbF9lcnJv
ciA6IEdOVFNUX29rYXk7CiB9Ci0tIAoyLjQ3LjMKCg==

--=separator
Content-Type: application/octet-stream; name="xsa541-4.17.patch"
Content-Disposition: attachment; filename="xsa541-4.17.patch"
Content-Transfer-Encoding: base64

RnJvbTogTWljaGFsIE9yemVsIDxtaWNoYWwub3J6ZWxAYW1kLmNvbT4KRGF0ZTogVGh1LCAzIERl
YyAyMDI2IDEyOjExOjI3ICswMTAwClN1YmplY3Q6IFtQQVRDSF0geGVuL2FybTogUHJvcGVybHkg
dmFsaWRhdGUgdGhlIGdmbiBpbgogcmVwbGFjZV9ncmFudF9ob3N0X21hcHBpbmcoKQpNSU1FLVZl
cnNpb246IDEuMApDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVu
dC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdAoKVW5saWtlIHg4Niwgb24gQXJtIHdlIGRvbid0IGNo
ZWNrIHRoZSBnZm4gcHJvdmlkZWQgYnkgdGhlIGd1ZXN0IGlmCml0IGNvbnRhaW5zIGEgZ3JhbnQg
bWFwcGluZyBvciBub3QgYW5kIGlmIHRoZSBjb3JyZXNwb25kaW5nIG1mbiBlcXVhbHMgdGhlCmJh
Y2tpbmcgbWZuLiBwMm1fcmVtb3ZlX21hcHBpbmcoKSBvbmx5IGNvbXBhcmVzIHRoZSBtZm4gY3Vy
cmVudGx5IG1hcHBlZAp3aXRoIHRoZSBvbmUgcHJvdmlkZWQgaWYgdGhlIGdmbiBpcyBSQU0sIGdy
YW50IG9yIGZvcmVpZ24gbWFwcGluZy4gSWYgdGhlCmdmbiBtYXBzIGFueXRoaW5nIGVsc2UgKGUu
Zy4gZW1wdHkgb3IgTU1JTyksIHAybV9zZXRfZW50cnkoKSByZW1vdmVzIHRoZQptYXBwaW5nICh1
bmxlc3MgZW1wdHkpIHdoaWNoIGlzIG5vdCB0aGUgYWN0dWFsIGdyYW50IG1hcHBpbmcuIFRoZSBn
cmFudAp1bm1hcCBvcGVyYXRpb24gc3VjY2VlZHMsIFhlbiByZWxlYXNlcyB0aGUgZ3JhbnQgYW5k
IGRyb3BzIHRoZSBwYWdlCnJlZmVyZW5jZSBidXQgdGhlIGdyYW50ZWUgaXMgc3RpbGwgYWJsZSB0
byBhY2Nlc3MgdGhlIGdyYW50ZWQgcGFnZQphZnRlcndhcmRzIHRoYXQgY291bGQgYmUgcmUtdXNl
ZCBieSBYZW4gb3IgYW5vdGhlciBkb21haW4uCgpBbHNvIGNoZWNrIHRoYXQgdGhlIHR5cGUgb2Yg
dGhlIG1hcHBpbmcgKHJlYWQtb25seSB2cyByZWFkLXdyaXRlKSBtYXRjaGVzCnRoZSBvbmUgdGhl
IGdyYW50IHdhcyBtYXBwZWQgd2l0aC4KClRoaXMgaXMgWFNBLTU0MSAvIENWRS0yMDI2LTE0MjU2
Mi4KCkZpeGVzOiBjNjZhZjBlYTVkZDYgKCJ4ZW4vYXJtOiBpbXBsZW1lbnQgcGFnZSByZWZlcmVu
Y2UgYW5kIGdudHRhYiBmdW5jdGlvbnMgbmVlZGVkIGJ5IGdyYW50X3RhYmxlLmMiKQpTaWduZWQt
b2ZmLWJ5OiBNaWNoYWwgT3J6ZWwgPG1pY2hhbC5vcnplbEBhbWQuY29tPgpSZXZpZXdlZC1ieTog
SnVsaWVuIEdyYWxsIDxqZ3JhbGxAYW1hem9uLmNvbT4KW0FkanVzdCB0byBhdm9pZCBpbnRyb2R1
Y2luZyBYU0EtNTQzIHRvIEFSTV0KU2lnbmVkLW9mZi1ieTogUm9nZXIgUGF1IE1vbm7DqSA8cm9n
ZXJAeGVucHJvamVjdC5vcmc+ClJldmlld2VkLWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29v
cGVyM0BjaXRyaXguY29tPgotLS0KIHhlbi9hcmNoL2FybS9tbS5jIHwgMjAgKysrKysrKysrKysr
KysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAxOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL21tLmMgYi94ZW4vYXJjaC9hcm0vbW0uYwppbmRl
eCA5MzMxM2Q1NWE4Li5lYWZkMWIyMWM0IDEwMDY0NAotLS0gYS94ZW4vYXJjaC9hcm0vbW0uYwor
KysgYi94ZW4vYXJjaC9hcm0vbW0uYwpAQCAtMTU5NSwxMSArMTU5NSwyOSBAQCBpbnQgcmVwbGFj
ZV9ncmFudF9ob3N0X21hcHBpbmcodW5zaWduZWQgbG9uZyBhZGRyLCBtZm5fdCBtZm4sCiAgICAg
Z2ZuX3QgZ2ZuID0gZ2FkZHJfdG9fZ2ZuKGFkZHIpOwogICAgIHN0cnVjdCBkb21haW4gKmQgPSBj
dXJyZW50LT5kb21haW47CiAgICAgaW50IHJjOworICAgIG1mbl90IG9sZF9tZm47CisgICAgcDJt
X3R5cGVfdCB0eXBlLCBleHBfdHlwZSA9IChmbGFncyAmIEdOVE1BUF9yZWFkb25seSkgPyBwMm1f
Z3JhbnRfbWFwX3JvCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgOiBwMm1fZ3JhbnRfbWFwX3J3OworICAgIHN0cnVjdCBwMm1fZG9tYWlu
ICpwMm0gPSBwMm1fZ2V0X2hvc3RwMm0oZCk7CiAKICAgICBpZiAoIG5ld19hZGRyICE9IDAgfHwg
KGZsYWdzICYgR05UTUFQX2NvbnRhaW5zX3B0ZSkgKQogICAgICAgICByZXR1cm4gR05UU1RfZ2Vu
ZXJhbF9lcnJvcjsKIAotICAgIHJjID0gZ3Vlc3RfcGh5c21hcF9yZW1vdmVfcGFnZShkLCBnZm4s
IG1mbiwgMCk7CisgICAgcDJtX3dyaXRlX2xvY2socDJtKTsKKworICAgIG9sZF9tZm4gPSBwMm1f
Z2V0X2VudHJ5KHAybSwgZ2ZuLCAmdHlwZSwgTlVMTCwgTlVMTCwgTlVMTCk7CisgICAgaWYgKCB0
eXBlICE9IGV4cF90eXBlIHx8ICFtZm5fZXEob2xkX21mbiwgbWZuKSApCisgICAgeworICAgICAg
ICBwMm1fd3JpdGVfdW5sb2NrKHAybSk7CisgICAgICAgIGdkcHJpbnRrKFhFTkxPR19XQVJOSU5H
LAorICAgICAgICAgICAgICAgICAiT2xkIG1hcHBpbmcgaW52YWxpZCAodHlwZSAlZCwgbWZuICUi
UFJJX21mbiIsIGZyYW1lICUiUFJJX21mbiIpXG4iLAorICAgICAgICAgICAgICAgICB0eXBlLCBt
Zm5feChvbGRfbWZuKSwgbWZuX3gobWZuKSk7CisgICAgICAgIHJldHVybiBHTlRTVF9nZW5lcmFs
X2Vycm9yOworICAgIH0KKworICAgIHJjID0gcDJtX3NldF9lbnRyeShwMm0sIGdmbiwgMSwgSU5W
QUxJRF9NRk4sIHAybV9pbnZhbGlkLCBwMm1fYWNjZXNzX3J3eCk7CisKKyAgICBwMm1fd3JpdGVf
dW5sb2NrKHAybSk7CiAKICAgICByZXR1cm4gcmMgPyBHTlRTVF9nZW5lcmFsX2Vycm9yIDogR05U
U1Rfb2theTsKIH0KLS0gCjIuNDcuMwoK

--=separator--

