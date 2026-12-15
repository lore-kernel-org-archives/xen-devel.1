Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3942C606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=NJlRdv5o
Received: from list by lists.xenproject.org with outflank-mailman.1531786.1714316 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRFx-0003CP-Qd; Tue, 15 Dec 2026 12:03:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531786.1714316; Tue, 15 Dec 2026 12:03:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRFx-0003B5-6I; Tue, 15 Dec 2026 12:03:45 +0000
Received: by outflank-mailman (input) for mailman id 1531786;
 Tue, 15 Dec 2026 12:03:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xdRFv-0002bG-1d; Tue, 15 Dec 2026 12:03:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRFu-00ATn8-D5; Tue, 15 Dec 2026 13:03:42 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b212c95-bab6-0a2a0a5309dd-0a2a4504eaec-24
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:42 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b212c9c-b57f-0a2a45040019-6882d72580a0-3
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:42 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFq-0000000GZKN-1pwA;
 Tue, 15 Dec 2026 12:03:38 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFq-0000000CiQk-1eBH;
 Tue, 15 Dec 2026 12:03:38 +0000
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
	bh=zml8rC2RM37cSNHz75rCHgOpboLLvHByNXMj96jLIFg=; b=NJlRdv5oKfw7jQ2asZKLiSWmty
	B94IHbRmUDmYdwV6QGzw40ayQMGqa/FV3Zas1LcsWRjG+S1J1gZUsS3nIzTCQBXIbwwz0pViQNaAc
	5bm2mv4L3xTGodMRlbA8I+bImvvELLoN9boNkvf597e0XUH84TMwhGckcdaam/o2+Ejw=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 537 v2 (CVE-2026-119786) - x86: Incorrect
 IOMMU flushing in XENMEM_add_to_physmap and XEN_DMOP_relocate_memory
Message-Id: <E1xdRFq-0000000CiQk-1eBH@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:38 +0000
X-purgate-ID: tlsNG-ebf023/1797336222-51ED6B50-824DE3D7/0/0
X-purgate-type: clean
X-purgate-size: 13073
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

           Xen Security Advisory CVE-2026-119786 / XSA-537
                              version 2

 x86: Incorrect IOMMU flushing in XENMEM_add_to_physmap and XEN_DMOP_relocate_memory

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

For HVM and PVH guests, Xen defers the IOMMU TLB flush done in
xenmem_add_to_physmap_one() to its caller xenmem_add_to_physmap() which is
used to implement XENMEM_add_to_physmap and XEN_DMOP_relocate_memory
hypercalls.  However the IOMMU flush done in xenmem_add_to_physmap() might
not be wide enough.

This may leave stale IOMMU TLB entries, allowing the guest access to memory
no longer assigned to it.

IMPACT
======

A guest can retain access to memory it no longer owns.  This can lead
to privilege escalation, Denial of Service (DoS) affecting the entire
host, and information leaks.

VULNERABLE SYSTEMS
==================

Xen versions 4.12 and onwards are vulnerable.  Xen versions 4.11 and
older are not vulnerable.

Only x86 systems are vulnerable.  Arm systems are not vulnerable.

Only HVM and PVH guests with PCI devices assigned can leverage the
vulnerability.

MITIGATION
==========

There is no known mitigation.

CREDITS
=======

This issue was discovered by Roger Pau Monné of AMD.

RESOLUTION
==========

Applying the appropriate attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa537.patch           xen-unstable - Xen 4.20.x
xsa537-4.19.patch      Xen 4.19.x - Xen 4.17.x

$ sha256sum xsa537*
be837176850a5c8eefaf0c19699f5ca220135efd0340661376d59755897a43ff  xsa537.patch
c2ed2d4db72575434232dbeac7a51a7f75329507e78b923793906b72cb35bef5  xsa537-4.19.patch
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

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGoMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZp0sH+QFwbGdy5kTUFKTBlM5NQeW44lCFtyLRUwYt3cMS
eTPzLtnJ99ccTo9oWY8bZDVY1LOMx3hJaGMQNGne3J9/hnJtmQQsA09tcj8M9LuX
d1UC6QxK396oGSGNMel5SmeaThPP7x/fS12A5SHmhwuMMx5DR036G3QzD44cIscf
vlX9mR6JbdjhZZES9t9GH4j5sISaB7uNOZv7asLa+e52v9h8lyomiFFjzSybYj6U
8Vt9/xwtXjYIiamrzE0h1cuNFTV0VCysCrbULVu5UafDU2MDm6J4nIh7yltPI6+2
zP7xpgXtgfZOfmHUqFGua3s0Em2y3MACa1U4OCvLsRbe6WI=
=u0mC
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa537.patch"
Content-Disposition: attachment; filename="xsa537.patch"
Content-Transfer-Encoding: base64

RnJvbTogUm9nZXIgUGF1IE1vbm5lIDxyb2dlckB4ZW5wcm9qZWN0Lm9yZz4KRGF0ZTogVHVlLCAx
MCBOb3YgMjAyNiAxNTozMjozOCArMDEwMApTdWJqZWN0OiB4ZW4vaW9tbXU6IGZvcmNlIGZ1bGwg
SU9NTVUgVExCIGZsdXNoIGluIHhlbm1lbV9hZGRfdG9fcGh5c21hcCgpCk1JTUUtVmVyc2lvbjog
MS4wCkNvbnRlbnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD1VVEYtOApDb250ZW50LVRyYW5z
ZmVyLUVuY29kaW5nOiA4Yml0Cgp4ZW5tZW1fYWRkX3RvX3BoeXNtYXAoKSBzdXBwcmVzc2VzIHRo
ZSBJT1RMQiBmbHVzaGVzIHRoZSBJT01NVSBtYXAgYW5kCnVubWFwIGhlbHBlcnMgd291bGQgb3Ro
ZXJ3aXNlIGRvIHdoaWxlIHRoZSBiYXRjaCBvcGVyYXRpb24gaXMgdGFraW5nIHBsYWNlLgpIb3dl
dmVyIHRoZSBmbHVzaCBmbGFncyByZXR1cm5lZCBieSB0aGUgb3BlcmF0aW9ucyBkb25lIGFzIHBh
cnQgb2YgdGhlCnhlbm1lbV9hZGRfdG9fcGh5c21hcF9vbmUoKSBjYWxsIGFyZSBub3QgcHJvcGFn
YXRlZCB0bwp4ZW5tZW1fYWRkX3RvX3BoeXNtYXAoKS4KClRoZSBjdXJyZW50IGNvZGUgYXR0ZW1w
dHMgdG8gY29wZSB3aXRoIHRoaXMgYnkgZG9pbmcgYSBwYWlyIG9mIGZsdXNoZXMgd2l0aApJT01N
VV9GTFVTSEZfYWRkZWQgYW5kIElPTU1VX0ZMVVNIRl9tb2RpZmllZC4gIEhvd2V2ZXIgdGhpcyBp
cyBub3QgZW5vdWdoCmFzIHRoZSBJT01NVSBtYXAgYW5kIHVubWFwIGhlbHBlcnMgY2FuIGFsc28g
cmV0dXJuIElPTU1VX0ZMVVNIRl9hbGwgaWYKdGhlcmUgYXJlIG1vZGlmaWNhdGlvbnMgdG8gcGFn
aW5nIHN0cnVjdHVyZXMgdGhlbXNlbHZlcy4gIEluIHRoYXQgY2FzZSB0aGUKY3VycmVudCBmbHVz
aCBpcyB0b28gbmFycm93LCBhbmQgY2FuIGxlYXZlIHN0YWxlIGVudHJpZXMgaW4gdGhlIFRMQi4K
SW50cm9kdWNlIGFuIHVuY29uZGl0aW9uYWwgaW9tbXVfaW90bGJfZmx1c2hfYWxsKCkgdG8gY29t
cGx5IHdpdGggSU9NTVUKaGVscGVycyBoYXZpbmcgcG9zc2libHkgcmV0dXJuZWQgSU9NTVVfRkxV
U0hGX2FsbC4KClN3aXRjaGluZyB0byBpb21tdV9pb3RsYl9mbHVzaF9hbGwoKSBmaXhlcyBhbm90
aGVyIGJ1ZywgYXMgdGhlbgp4ZW5tZW1fYWRkX3RvX3BoeXNtYXAoKSBhbHNvIGZsdXNoZXMgd2hl
biB0aGUgYmF0Y2ggaGFzIG1hZGUgYXBwYXJlbnRseSBubwpwcm9ncmVzcy4gIHhlbm1lbV9hZGRf
dG9fcGh5c21hcF9vbmUoKSBjYW4gZmFpbCBhZnRlciBoYXZpbmcgYWxyZWFkeQpyZW1vdmVkIHRo
ZSBvbGQgbWFwcGluZy4KClRoaXMgaXMgWFNBLTUzNyAvIENWRS0yMDI2LTExOTc4Ni4KCkZpeGVz
OiBjYmUyMWZkMDQ3YzUgKCJhbWQtaW9tbXU6IGFkZCBmbHVzaCBpb21tdV9vcHMiKQpGaXhlczog
MmQxYmI2NmQ4N2MyICgiQU1EL0lPTU1VOiBmcmVlIGFsbC1lbXB0eSBwYWdlIHRhYmxlcyIpCkZp
eGVzOiAwZjkxZjc1ZWI3ZWMgKCJBTUQvSU9NTVU6IHJlcGxhY2UgYWxsLWNvbnRpZ3VvdXMgcGFn
ZSB0YWJsZXMgYnkgc3VwZXJwYWdlIG1hcHBpbmdzIikKRml4ZXM6IDAwYzQwMGVkZDdmNSAoIlZU
LWQ6IGZyZWUgYWxsLWVtcHR5IHBhZ2UgdGFibGVzIikKRml4ZXM6IDNlYjVjMjM1NDJmYSAoIlZU
LWQ6IHJlcGxhY2UgYWxsLWNvbnRpZ3VvdXMgcGFnZSB0YWJsZXMgYnkgc3VwZXJwYWdlIG1hcHBp
bmdzIikKU2lnbmVkLW9mZi1ieTogUm9nZXIgUGF1IE1vbm7DqSA8cm9nZXJAeGVucHJvamVjdC5v
cmc+ClJldmlld2VkLWJ5OiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+CgpkaWZmIC0t
Z2l0IGEveGVuL2NvbW1vbi9tZW1vcnkuYyBiL3hlbi9jb21tb24vbWVtb3J5LmMKaW5kZXggM2Fi
ZGYyN2QyZDNiLi43NGM5ZjBiOWY4MDggMTAwNjQ0Ci0tLSBhL3hlbi9jb21tb24vbWVtb3J5LmMK
KysrIGIveGVuL2NvbW1vbi9tZW1vcnkuYwpAQCAtMTA0MywyNyArMTA0MywxOSBAQCBpbnQgeGVu
bWVtX2FkZF90b19waHlzbWFwKHN0cnVjdCBkb21haW4gKmQsIHN0cnVjdCB4ZW5fYWRkX3RvX3Bo
eXNtYXAgKnhhdHAsCiAKICAgICAgICAgdGhpc19jcHUoaW9tbXVfZG9udF9mbHVzaF9pb3RsYikg
PSAwOwogCi0gICAgICAgIGlmICggbGlrZWx5KGFkanVzdCA+IDApICkKLSAgICAgICAgICAgIGFk
anVzdCA9IGRvbmU7Ci0KLSAgICAgICAgcmV0ID0gaW9tbXVfaW90bGJfZmx1c2goZCwgX2Rmbih4
YXRwLT5pZHggLSBhZGp1c3QpLCBkb25lLAotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBJT01NVV9GTFVTSEZfbW9kaWZpZWQpOworICAgICAgICAvKgorICAgICAgICAgKiBGbHVzaCBJ
T01NVSBUTEIgYmVmb3JlIGZyZWVpbmcgdGhlIHBhZ2VzLiAgVGhpcyBjb250ZXh0IGRvZXNuJ3QK
KyAgICAgICAgICogYWNjdW11bGF0ZSBmbHVzaCBmbGFncywgc28gZG8gYSBmdWxsIG9uZS4gIERv
IHNvIGV2ZW4gaWYgbm8gcHJvZ3Jlc3MKKyAgICAgICAgICogaGFzIGFwcGFyZW50bHkgYmVlbiBt
YWRlOiB4ZW5tZW1fYWRkX3RvX3BoeXNtYXBfb25lKCkgY2FuIHJldHVybiBhbgorICAgICAgICAg
KiBlcnJvciBhZnRlciBoYXZpbmcgbW9kaWZpZWQgdGhlIHAybS4KKyAgICAgICAgICovCisgICAg
ICAgIHJldCA9IGlvbW11X2lvdGxiX2ZsdXNoX2FsbChkLAorICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgSU9NTVVfRkxVU0hGX2FkZGVkIHwgSU9NTVVfRkxVU0hGX21vZGlmaWVk
KTsKICAgICAgICAgaWYgKCB1bmxpa2VseShyZXQpICYmIHJjID49IDAgKQogICAgICAgICAgICAg
cmMgPSByZXQ7CiAKLSAgICAgICAgLyoKLSAgICAgICAgICogTm93IHRoYXQgdGhlIElPTU1VIFRM
QiBmbHVzaCB3YXMgZG9uZSBmb3IgdGhlIG9yaWdpbmFsIEdGTiwgZHJvcAotICAgICAgICAgKiB0
aGUgcGFnZSByZWZlcmVuY2VzLiBUaGUgMm5kIGZsdXNoIGJlbG93IGlzIGZpbmUgdG8gbWFrZSBs
YXRlciwgYXMKLSAgICAgICAgICogd2hvZXZlciByZW1vdmVzIHRoZSBwYWdlIGFnYWluIGZyb20g
aXRzIG5ldyBHRk4gd2lsbCBoYXZlIHRvIGRvCi0gICAgICAgICAqIGFub3RoZXIgZmx1c2ggYW55
d2F5LgotICAgICAgICAgKi8KICAgICAgICAgZm9yICggaSA9IDA7IGkgPCBkb25lOyArK2kgKQog
ICAgICAgICAgICAgcHV0X3BhZ2UocGFnZXNbaV0pOwotCi0gICAgICAgIHJldCA9IGlvbW11X2lv
dGxiX2ZsdXNoKGQsIF9kZm4oeGF0cC0+Z3BmbiAtIGFkanVzdCksIGRvbmUsCi0gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIElPTU1VX0ZMVVNIRl9hZGRlZCB8IElPTU1VX0ZMVVNIRl9t
b2RpZmllZCk7Ci0gICAgICAgIGlmICggdW5saWtlbHkocmV0KSAmJiByYyA+PSAwICkKLSAgICAg
ICAgICAgIHJjID0gcmV0OwogICAgIH0KICNlbmRpZgogCg==

--=separator
Content-Type: application/octet-stream; name="xsa537-4.19.patch"
Content-Disposition: attachment; filename="xsa537-4.19.patch"
Content-Transfer-Encoding: base64

RnJvbTogUm9nZXIgUGF1IE1vbm5lIDxyb2dlckB4ZW5wcm9qZWN0Lm9yZz4KRGF0ZTogVHVlLCAx
MCBOb3YgMjAyNiAxNTozMjozOCArMDEwMApTdWJqZWN0OiB4ZW4vaW9tbXU6IGZvcmNlIGZ1bGwg
SU9NTVUgVExCIGZsdXNoIGluIHhlbm1lbV9hZGRfdG9fcGh5c21hcCgpCk1JTUUtVmVyc2lvbjog
MS4wCkNvbnRlbnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD1VVEYtOApDb250ZW50LVRyYW5z
ZmVyLUVuY29kaW5nOiA4Yml0Cgp4ZW5tZW1fYWRkX3RvX3BoeXNtYXAoKSBzdXBwcmVzc2VzIHRo
ZSBJT1RMQiBmbHVzaGVzIHRoZSBJT01NVSBtYXAgYW5kCnVubWFwIGhlbHBlcnMgd291bGQgb3Ro
ZXJ3aXNlIGRvIHdoaWxlIHRoZSBiYXRjaCBvcGVyYXRpb24gaXMgdGFraW5nIHBsYWNlLgpIb3dl
dmVyIHRoZSBmbHVzaCBmbGFncyByZXR1cm5lZCBieSB0aGUgb3BlcmF0aW9ucyBkb25lIGFzIHBh
cnQgb2YgdGhlCnhlbm1lbV9hZGRfdG9fcGh5c21hcF9vbmUoKSBjYWxsIGFyZSBub3QgcHJvcGFn
YXRlZCB0bwp4ZW5tZW1fYWRkX3RvX3BoeXNtYXAoKS4KClRoZSBjdXJyZW50IGNvZGUgYXR0ZW1w
dHMgdG8gY29wZSB3aXRoIHRoaXMgYnkgZG9pbmcgYSBwYWlyIG9mIGZsdXNoZXMgd2l0aApJT01N
VV9GTFVTSEZfYWRkZWQgYW5kIElPTU1VX0ZMVVNIRl9tb2RpZmllZC4gIEhvd2V2ZXIgdGhpcyBp
cyBub3QgZW5vdWdoCmFzIHRoZSBJT01NVSBtYXAgYW5kIHVubWFwIGhlbHBlcnMgY2FuIGFsc28g
cmV0dXJuIElPTU1VX0ZMVVNIRl9hbGwgaWYKdGhlcmUgYXJlIG1vZGlmaWNhdGlvbnMgdG8gcGFn
aW5nIHN0cnVjdHVyZXMgdGhlbXNlbHZlcy4gIEluIHRoYXQgY2FzZSB0aGUKY3VycmVudCBmbHVz
aCBpcyB0b28gbmFycm93LCBhbmQgY2FuIGxlYXZlIHN0YWxlIGVudHJpZXMgaW4gdGhlIFRMQi4K
SW50cm9kdWNlIGFuIHVuY29uZGl0aW9uYWwgaW9tbXVfaW90bGJfZmx1c2hfYWxsKCkgdG8gY29t
cGx5IHdpdGggSU9NTVUKaGVscGVycyBoYXZpbmcgcG9zc2libHkgcmV0dXJuZWQgSU9NTVVfRkxV
U0hGX2FsbC4KClN3aXRjaGluZyB0byBpb21tdV9pb3RsYl9mbHVzaF9hbGwoKSBmaXhlcyBhbm90
aGVyIGJ1ZywgYXMgdGhlbgp4ZW5tZW1fYWRkX3RvX3BoeXNtYXAoKSBhbHNvIGZsdXNoZXMgd2hl
biB0aGUgYmF0Y2ggaGFzIG1hZGUgYXBwYXJlbnRseSBubwpwcm9ncmVzcy4gIHhlbm1lbV9hZGRf
dG9fcGh5c21hcF9vbmUoKSBjYW4gZmFpbCBhZnRlciBoYXZpbmcgYWxyZWFkeQpyZW1vdmVkIHRo
ZSBvbGQgbWFwcGluZy4KClRoaXMgaXMgWFNBLTUzNyAvIENWRS0yMDI2LTExOTc4Ni4KCkZpeGVz
OiBjYmUyMWZkMDQ3YzUgKCJhbWQtaW9tbXU6IGFkZCBmbHVzaCBpb21tdV9vcHMiKQpGaXhlczog
MmQxYmI2NmQ4N2MyICgiQU1EL0lPTU1VOiBmcmVlIGFsbC1lbXB0eSBwYWdlIHRhYmxlcyIpCkZp
eGVzOiAwZjkxZjc1ZWI3ZWMgKCJBTUQvSU9NTVU6IHJlcGxhY2UgYWxsLWNvbnRpZ3VvdXMgcGFn
ZSB0YWJsZXMgYnkgc3VwZXJwYWdlIG1hcHBpbmdzIikKRml4ZXM6IDAwYzQwMGVkZDdmNSAoIlZU
LWQ6IGZyZWUgYWxsLWVtcHR5IHBhZ2UgdGFibGVzIikKRml4ZXM6IDNlYjVjMjM1NDJmYSAoIlZU
LWQ6IHJlcGxhY2UgYWxsLWNvbnRpZ3VvdXMgcGFnZSB0YWJsZXMgYnkgc3VwZXJwYWdlIG1hcHBp
bmdzIikKU2lnbmVkLW9mZi1ieTogUm9nZXIgUGF1IE1vbm7DqSA8cm9nZXJAeGVucHJvamVjdC5v
cmc+ClJldmlld2VkLWJ5OiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+CgpkaWZmIC0t
Z2l0IGEveGVuL2NvbW1vbi9tZW1vcnkuYyBiL3hlbi9jb21tb24vbWVtb3J5LmMKaW5kZXggY2E2
ZjFlNzdkOS4uYzcyNDdjNTBiYSAxMDA2NDQKLS0tIGEveGVuL2NvbW1vbi9tZW1vcnkuYworKysg
Yi94ZW4vY29tbW9uL21lbW9yeS5jCkBAIC05MDksMjQgKzkwOSwxOSBAQCBpbnQgeGVubWVtX2Fk
ZF90b19waHlzbWFwKHN0cnVjdCBkb21haW4gKmQsIHN0cnVjdCB4ZW5fYWRkX3RvX3BoeXNtYXAg
KnhhdHAsCiAKICAgICAgICAgdGhpc19jcHUoaW9tbXVfZG9udF9mbHVzaF9pb3RsYikgPSAwOwog
Ci0gICAgICAgIHJldCA9IGlvbW11X2lvdGxiX2ZsdXNoKGQsIF9kZm4oeGF0cC0+aWR4IC0gZG9u
ZSksIGRvbmUsCi0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIElPTU1VX0ZMVVNIRl9t
b2RpZmllZCk7CisgICAgICAgIC8qCisgICAgICAgICAqIEZsdXNoIElPTU1VIFRMQiBiZWZvcmUg
ZnJlZWluZyB0aGUgcGFnZXMuICBUaGlzIGNvbnRleHQgZG9lc24ndAorICAgICAgICAgKiBhY2N1
bXVsYXRlIGZsdXNoIGZsYWdzLCBzbyBkbyBhIGZ1bGwgb25lLiAgRG8gc28gZXZlbiBpZiBubyBw
cm9ncmVzcworICAgICAgICAgKiBoYXMgYXBwYXJlbnRseSBiZWVuIG1hZGU6IHhlbm1lbV9hZGRf
dG9fcGh5c21hcF9vbmUoKSBjYW4gcmV0dXJuIGFuCisgICAgICAgICAqIGVycm9yIGFmdGVyIGhh
dmluZyBtb2RpZmllZCB0aGUgcDJtLgorICAgICAgICAgKi8KKyAgICAgICAgcmV0ID0gaW9tbXVf
aW90bGJfZmx1c2hfYWxsKGQsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBJ
T01NVV9GTFVTSEZfYWRkZWQgfCBJT01NVV9GTFVTSEZfbW9kaWZpZWQpOwogICAgICAgICBpZiAo
IHVubGlrZWx5KHJldCkgJiYgcmMgPj0gMCApCiAgICAgICAgICAgICByYyA9IHJldDsKIAotICAg
ICAgICAvKgotICAgICAgICAgKiBOb3cgdGhhdCB0aGUgSU9NTVUgVExCIGZsdXNoIHdhcyBkb25l
IGZvciB0aGUgb3JpZ2luYWwgR0ZOLCBkcm9wCi0gICAgICAgICAqIHRoZSBwYWdlIHJlZmVyZW5j
ZXMuIFRoZSAybmQgZmx1c2ggYmVsb3cgaXMgZmluZSB0byBtYWtlIGxhdGVyLCBhcwotICAgICAg
ICAgKiB3aG9ldmVyIHJlbW92ZXMgdGhlIHBhZ2UgYWdhaW4gZnJvbSBpdHMgbmV3IEdGTiB3aWxs
IGhhdmUgdG8gZG8KLSAgICAgICAgICogYW5vdGhlciBmbHVzaCBhbnl3YXkuCi0gICAgICAgICAq
LwogICAgICAgICBmb3IgKCBpID0gMDsgaSA8IGRvbmU7ICsraSApCiAgICAgICAgICAgICBwdXRf
cGFnZShwYWdlc1tpXSk7Ci0KLSAgICAgICAgcmV0ID0gaW9tbXVfaW90bGJfZmx1c2goZCwgX2Rm
bih4YXRwLT5ncGZuIC0gZG9uZSksIGRvbmUsCi0gICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIElPTU1VX0ZMVVNIRl9hZGRlZCB8IElPTU1VX0ZMVVNIRl9tb2RpZmllZCk7Ci0gICAgICAg
IGlmICggdW5saWtlbHkocmV0KSAmJiByYyA+PSAwICkKLSAgICAgICAgICAgIHJjID0gcmV0Owog
ICAgIH0KICNlbmRpZgogCg==

--=separator--

