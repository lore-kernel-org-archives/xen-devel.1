Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C302606A68A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:50 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1521985.1709522 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhBA-0004Z6-Af; Thu, 10 Dec 2026 16:39:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521985.1709522; Thu, 10 Dec 2026 16:39:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhBA-0004YW-42; Thu, 10 Dec 2026 16:39:36 +0000
Received: by outflank-mailman (input) for mailman id 1521985;
 Thu, 10 Dec 2026 16:39:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhB8-0004UT-FE; Thu, 10 Dec 2026 16:39:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhB7-002ZEc-Ri; Thu, 10 Dec 2026 17:39:33 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b1ad5b5-e002-0a2a0a5209dd-0a2a4507848c-36
 for <multiple-recipients>; Thu, 10 Dec 2026 17:39:33 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b1ad5c4-b4ea-0a2a45070019-6882d7258928-3
 for <multiple-recipients>; Thu, 10 Dec 2026 17:39:33 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhB4-00000005cjj-36gQ; Thu, 10 Dec 2026 16:39:30 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhB4-0000000HPQp-2ndk; Thu, 10 Dec 2026 16:39:30 +0000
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
Subject: Xen Security Advisory 545 v2 (CVE-2026-145924) - Linux: pciback
 allows reads of unassigned PCI config space
Message-Id: <E1xbhB4-0000000HPQp-2ndk@xenbits.xenproject.org>
Date: Thu, 10 Dec 2026 16:39:30 +0000
X-purgate-ID: tlsNG-ef75cf/1796920773-354C3AE4-845886BB/0/0
X-purgate-type: clean
X-purgate-size: 6151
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

           Xen Security Advisory CVE-2026-145924 / XSA-545
                              version 2

      Linux: pciback allows reads of unassigned PCI config space

UPDATES IN VERSION 2
====================

CVE assigned.

ISSUE DESCRIPTION
=================

The Linux xen-pciback driver is used to do PCI passthrough to PV guests.
All accesses to a PCI-device's config space of the guest are routed
through xen-pciback, which should prohibit any accesses outside the
config space of the assigned PCI-devices.

The access parameters (size and offset into the config space) are
only partially validated and they are given as signed integers.
Especially the offset is tested only to have a valid alignment and the
PCI subsystem only allows offsets below the size of the config space.

For PCI domain 0 the offset is clamped via a bitwise AND to be in the
range 0..4095, but for other PCI domains a negative offset can result
in accesses to the config space of other PCI devices. As write accesses
are matched against known config offsets, only read accesses can result
in data leakage or device side effects.

IMPACT
======

An unprivileged guest which has an assigned PCI-device outside of PCI
domain 0 is able to read data from other device's PCI space, no matter
whether those are assigned to any guest or to dom0 only.

Leakage of sensitive data or side effects on other devices can't be
ruled out.

VULNERABLE SYSTEMS
==================

All systems running PV guests with passed through PCI-devices outside
of PCI domain 0 are affected.

Systems not using PCI passthrough to PV guests are not affected.
Systems passing through only PCI devices of PCI domain 0 are not
affected.

MITIGATION
==========

There is no known mitigation.

CREDITS
=======

This issue was discovered by Yehyeong Lee of Hyundai Mobis.

RESOLUTION
==========

Applying the attached patch resolves this issue.

xsa545-linux.patch           Linux

$ sha256sum xsa545*
9ddcb3c5c3a74fca3a09d71c9261a890f5442884d871ad71f2d7e7f75ef5eac7  xsa545-linux.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

This issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsa1agMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZ3qwH/1eEczoMrOrz0zqnk3SnEdpI2S+prR+OOPBNTQlh
mKAF3X5gx5EkjSNm7xdL9ReSe4mE0Srq4yB3BVRbLvGZVoMCYGjrmmdtCQ7gfpRh
ViizZ45RP2zR1MHP5aBmhSZng9ZXXS4WAeqLXEnOf5bJH+XYEjhx9M53wAYgFwCZ
35Nw0fd1ELggJmTfuldqzJlnpsYRFmTcojTW+t6TmPbFBiMUxNtXnqC6hLK5vDDT
2sqo9RN4fA3zxxmaBs3UnZeEAJXlGb+lBxc56UU+aBwZJWifAqhzsxOJ1XBmtY5B
NEBawKfFy0YCDxDLAzb/SgmWJ4NyLZjaDo41P1FO65N6xh0=
=N+gd
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa545-linux.patch"
Content-Disposition: attachment; filename="xsa545-linux.patch"
Content-Transfer-Encoding: base64

RnJvbTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPgpEYXRlOiBGcmksIDQgRGVjIDIw
MjYgMTU6MzQ6NDMgKzAxMDAKU3ViamVjdDogW1BBVENIXSB4ZW4vcGNpYmFjazogZml4IGNvbmZp
ZyBzcGFjZSBhY2Nlc3MgdmFsaWRhdGlvbgoKVGhlIHZhbGlkYXRpb24gb2YgY29uZmlnIHNwYWNl
IGFjY2Vzc2VzIHJlZ2FyZGluZyBlc3BlY2lhbGx5IHRoZSBvZmZzZXQKb2YgdGhlIGFjY2VzcyBp
cyBicm9rZW4sIGFzIHRoZSBvZmZzZXQgc2hvdWxkIGJlIHdpdGhpbiB0aGUgY29uZmlnCnNwYWNl
IHBhZ2UsIGJ1dCBpdCBpcyBjaGVja2VkIHRvIG9ubHkgYmUgcHJvcGVybHkgYWxpZ25lZC4KClRo
aXMgaXMgWFNBLTU0NS4KCkZpeGVzOiAzMGVkYzE0YmYzOWEgKCJ4ZW4vcGNpYmFjazogeGVuIHBj
aSBiYWNrZW5kIGRyaXZlci4iKQpSZXBvcnRlZC1ieTogWWVoeWVvbmcgTGVlIDx5aGxlZUBpc3Ns
YWIua29yZWEuYWMua3I+ClNpZ25lZC1vZmYtYnk6IEp1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNl
LmNvbT4KUmV2aWV3ZWQtYnk6IEphbiBCZXVsaWNoIDxqYmV1bGljaEBzdXNlLmNvbT4KLS0tCiBk
cml2ZXJzL3hlbi94ZW4tcGNpYmFjay9jb25mX3NwYWNlLmMgfCAxNSArKysrKysrKy0tLS0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZHJpdmVycy94ZW4veGVuLXBjaWJhY2svY29uZl9zcGFjZS5jIGIvZHJpdmVycy94ZW4v
eGVuLXBjaWJhY2svY29uZl9zcGFjZS5jCmluZGV4IGEyYWU4ZGU2ZjllMi4uODI1ZjcxNjljMTVm
IDEwMDY0NAotLS0gYS9kcml2ZXJzL3hlbi94ZW4tcGNpYmFjay9jb25mX3NwYWNlLmMKKysrIGIv
ZHJpdmVycy94ZW4veGVuLXBjaWJhY2svY29uZl9zcGFjZS5jCkBAIC0xMDQsMTIgKzEwNCwxMyBA
QCBzdGF0aWMgaW5saW5lIHUzMiBnZXRfbWFzayhpbnQgc2l6ZSkKIAkJcmV0dXJuIDB4ZmZmZmZm
ZmY7CiB9CiAKLXN0YXRpYyBpbmxpbmUgaW50IHZhbGlkX3JlcXVlc3QoaW50IG9mZnNldCwgaW50
IHNpemUpCitzdGF0aWMgaW5saW5lIGJvb2wgdmFsaWRfcmVxdWVzdChjb25zdCBzdHJ1Y3QgcGNp
X2RldiAqZGV2LCB1bnNpZ25lZCBpbnQgb2Zmc2V0LAorCQkJCSB1bnNpZ25lZCBpbnQgc2l6ZSkK
IHsKLQkvKiBWYWxpZGF0ZSByZXF1ZXN0IChubyB1bi1hbGlnbmVkIHJlcXVlc3RzKSAqLwotCWlm
ICgoc2l6ZSA9PSAxIHx8IHNpemUgPT0gMiB8fCBzaXplID09IDQpICYmIChvZmZzZXQgJSBzaXpl
KSA9PSAwKQotCQlyZXR1cm4gMTsKLQlyZXR1cm4gMDsKKwkvKiBWYWxpZGF0ZSByZXF1ZXN0IChu
byB1bi1hbGlnbmVkIHJlcXVlc3RzLCBubyBvdXQtb2YtYm91bmRzKSAqLworCXJldHVybiAoc2l6
ZSA9PSAxIHx8IHNpemUgPT0gMiB8fCBzaXplID09IDQpICYmCisJICAgICAgIChvZmZzZXQgJSBz
aXplKSA9PSAwICYmCisJICAgICAgIG9mZnNldCA8IGRldi0+Y2ZnX3NpemU7CiB9CiAKIHN0YXRp
YyBpbmxpbmUgdTMyIG1lcmdlX3ZhbHVlKHUzMiB2YWwsIHUzMiBuZXdfdmFsLCB1MzIgbmV3X3Zh
bF9tYXNrLApAQCAtMTU4LDcgKzE1OSw3IEBAIGludCB4ZW5fcGNpYmtfY29uZmlnX3JlYWQoc3Ry
dWN0IHBjaV9kZXYgKmRldiwgaW50IG9mZnNldCwgaW50IHNpemUsCiAKIAlkZXZfZGJnKCZkZXYt
PmRldiwgInJlYWQgJWQgYnl0ZXMgYXQgMHgleFxuIiwgc2l6ZSwgb2Zmc2V0KTsKIAotCWlmICgh
dmFsaWRfcmVxdWVzdChvZmZzZXQsIHNpemUpKSB7CisJaWYgKCF2YWxpZF9yZXF1ZXN0KGRldiwg
b2Zmc2V0LCBzaXplKSkgewogCQllcnIgPSBYRU5fUENJX0VSUl9pbnZhbGlkX29mZnNldDsKIAkJ
Z290byBvdXQ7CiAJfQpAQCAtMjEzLDcgKzIxNCw3IEBAIGludCB4ZW5fcGNpYmtfY29uZmlnX3dy
aXRlKHN0cnVjdCBwY2lfZGV2ICpkZXYsIGludCBvZmZzZXQsIGludCBzaXplLCB1MzIgdmFsdWUp
CiAJZGV2X2RiZygmZGV2LT5kZXYsICJ3cml0ZSByZXF1ZXN0ICVkIGJ5dGVzIGF0IDB4JXggPSAl
eFxuIiwKIAkJc2l6ZSwgb2Zmc2V0LCB2YWx1ZSk7CiAKLQlpZiAoIXZhbGlkX3JlcXVlc3Qob2Zm
c2V0LCBzaXplKSkKKwlpZiAoIXZhbGlkX3JlcXVlc3QoZGV2LCBvZmZzZXQsIHNpemUpKQogCQly
ZXR1cm4gWEVOX1BDSV9FUlJfaW52YWxpZF9vZmZzZXQ7CiAKIAlsaXN0X2Zvcl9lYWNoX2VudHJ5
KGNmZ19lbnRyeSwgJmRldl9kYXRhLT5jb25maWdfZmllbGRzLCBsaXN0KSB7Ci0tIAoyLjU2LjAK
Cg==

--=separator--

