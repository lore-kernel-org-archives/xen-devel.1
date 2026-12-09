Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B0F606A330
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:32:38 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1519857.1708013 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbNOh-0006KU-RD; Wed, 09 Dec 2026 19:32:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519857.1708013; Wed, 09 Dec 2026 19:32:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbNOh-0006JR-GN; Wed, 09 Dec 2026 19:32:15 +0000
Received: by outflank-mailman (input) for mailman id 1519857;
 Wed, 09 Dec 2026 19:32:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbNOf-00061v-SX; Wed, 09 Dec 2026 19:32:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbNOf-00AVAI-97; Wed, 09 Dec 2026 20:32:13 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b19aca0-8faa-0a2a0a5109dd-0a2a450bd080-24
 for <multiple-recipients>; Wed, 09 Dec 2026 20:32:13 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b19acbb-b7e8-0a2a450b0019-6882d725d438-3
 for <multiple-recipients>; Wed, 09 Dec 2026 20:32:13 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbNOb-00000003SOT-1Mhl; Wed, 09 Dec 2026 19:32:09 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbNOb-00000005T7v-1AQ4; Wed, 09 Dec 2026 19:32:09 +0000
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
Subject: Xen Security Advisory 545 v1 - Linux: pciback allows reads of
 unassigned PCI config space
Message-Id: <E1xbNOb-00000005T7v-1AQ4@xenbits.xenproject.org>
Date: Wed, 09 Dec 2026 19:32:09 +0000
X-purgate-ID: tlsNG-42698a/1796844733-1A6DA9EA-71D5AAFA/0/0
X-purgate-type: clean
X-purgate-size: 6111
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

                    Xen Security Advisory XSA-545

      Linux: pciback allows reads of unassigned PCI config space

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

The CNA covering Linux has declined to assign a CVE at this juncture.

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

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsZrFEMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZ16sIAK/8z237O4KwM0j/ScA4GlIB9Xgsze/dJB7n/FW/
WnKExthY0jmzdaR9v6uQKJMPZQavwhDfPycAUvzbv/kl+N0yabOcr8NMQDzxaV31
YpinLXXl1lTk7OBs5hb04P01ZpKuNNUk+P8Zwu5bEJdTBaFK4GTChYhuAv/j8whL
bTD7P8y1Y/HlptMV5C2tysy2uDH5K6g68AD283NdBkQ7wYETC9zFmGA2FQ2yMmg0
rAhU7wr0lBqjyPpZfMuAusXiWYgluV3gRBfjPi27JFpHwgiaU7bz4voRqeuwlTw5
waABxMIHWxKfslT5K6UoV7CPTWgXkS+30Y0U2FNfsxOWVig=
=tdyN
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

