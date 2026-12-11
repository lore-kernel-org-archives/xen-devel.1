Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C004606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=Ypa7Ic/4
Received: from list by lists.xenproject.org with outflank-mailman.1524696.1710859 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7Pw-0008Tt-Am; Fri, 11 Dec 2026 20:40:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524696.1710859; Fri, 11 Dec 2026 20:40:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7Pw-0008Ti-50; Fri, 11 Dec 2026 20:40:36 +0000
Received: by outflank-mailman (input) for mailman id 1524696;
 Fri, 11 Dec 2026 20:40:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xc7Pu-0008QU-Mt; Fri, 11 Dec 2026 20:40:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc7Pu-00D8D7-3m; Fri, 11 Dec 2026 21:40:34 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b1c5fb7-2eae-0a2a0a5409dd-0a2a4506ed8e-12
 for <multiple-recipients>; Fri, 11 Dec 2026 21:40:34 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b1c5fc0-195a-0a2a45060019-6882d72595a6-3
 for <multiple-recipients>; Fri, 11 Dec 2026 21:40:33 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xc7Pp-00000007voc-1aMU;
 Fri, 11 Dec 2026 20:40:29 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xc7Pp-00000004a1m-1IXw;
 Fri, 11 Dec 2026 20:40:29 +0000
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
	bh=VRZLiqi5h8JssOagAPAbp59n5HASnKEoau721nhua5Q=; b=Ypa7Ic/4GYXjC8tCqhB5bP5/ot
	voBc3OIaWKvWUaSTVHMKd3ry01tHJKlbedEGLiMiwNzHy4Ij1XRq0WQEwmKdOX38ZaLrMsCXy6LrZ
	WxffJNzoH6b2dAmFDWZKqPlz1W3vDdIm+q1DN59hGCI1IZ31iUqAnqghe3SXyHO0d6x8=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 549 v1 (CVE-2026-142566) - x86: HVM guest
 emulated MMIO access may crash Xen
Message-Id: <E1xc7Pp-00000004a1m-1IXw@xenbits.xenproject.org>
Date: Fri, 11 Dec 2026 20:40:29 +0000
X-purgate-ID: tlsNG-16d1c6/1797021634-1F0C777B-EA229B51/0/0
X-purgate-type: clean
X-purgate-size: 4938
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

           Xen Security Advisory CVE-2026-142566 / XSA-549

           x86: HVM guest emulated MMIO access may crash Xen

ISSUE DESCRIPTION
=================

Guest accesses starting within the emulated virtual IO-APIC MMIO window
but extending past its end will result in a NULL de-reference, crashing
Xen.

Userspace guest accesses crossing any emulated MMIO boundary may crash
the VM.

IMPACT
======

A malicious HVM guest can crash the hypervisor, causing Denial of Service
(DoS) affecting the entire host.

If userspace is permitted access to MMIO, it could crash the guest.

VULNERABLE SYSTEMS
==================

Xen versions 4.9 and onwards are vulnerable.  Xen versions 4.8 and earlier
are not known to be vulnerable.

Only x86 systems are affected.  Arm systems are not affected.

Only x86 HVM guests can leverage the vulnerability.  x86 PV and PVH
guests cannot leverage the vulnerability.

MITIGATION
==========

There is no known mitigation.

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

xsa549.patch           xen-unstable - Xen 4.17.x

$ sha256sum xsa549*
585c6d427aff01bdeb3f13eb7500928777db095603e097640f74e68aa038bd64  xsa549.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

The issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmscX6EMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZPuYIAKerM3Gjg8C8mEGuArD6Kpsp9GYHIOv35oS+Hv2H
oICXNlc9USdMSd5Dh1ZC92qUdupckQI12e/KCmV/hw8MCJqFWgCUyuUNe6xcSSxF
+79RH9ZIotxvDwFI7oFqtAWWIp+7gBCwO8KyaEFJ4OEoRxOt1+qZ8+piw2llk1RK
Vfz30nkDhmZTf3UdogAqp9a6/pXe3X4oe69N+YV7zGo80tmA3JNnBYenwWv5qW94
ibeLl9d4caVc6bXyOpEG+AAAN2tt/SRu1ahY7ET/HdDowOxRK/R1pR4qwHv4Hs51
oOtVjeCO+nww2VOXbH7AfIV6wcojjfQwUl/ZSOeKEnGYZxU=
=V8Mg
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa549.patch"
Content-Disposition: attachment; filename="xsa549.patch"
Content-Transfer-Encoding: base64

RnJvbSA3NmUzMzE3NzUyOTJjMDg2NzU3YmFjY2QwMmIxZGRiOGRkZDZlNTNhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+CkRhdGU6
IEZyaSwgMTEgRGVjIDIwMjYgMjA6MDY6NDYgKzAwMDAKU3ViamVjdDogeDg2L0hWTTogZG9uJ3Qg
YWNjZXB0IE1NSU8gYWNjZXNzZXMgd2hpY2ggZmFpbCB0aGUgbGFzdC1ieXRlIGNoZWNrCk1JTUUt
VmVyc2lvbjogMS4wCkNvbnRlbnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD1VVEYtOApDb250
ZW50LVRyYW5zZmVyLUVuY29kaW5nOiA4Yml0CgpNZW1vcnkgYWNjZXNzZXMgaW4geDg2IGNhbiBs
ZWdhbGx5IGNyb3NzIGJvdW5kYXJpZXMgaW4gdGhpcyB3YXkuCgpDcmFzaGluZyB0aGUgZG9tYWlu
IGlzIG5vdCBzdWZmaWNpZW50IHRvIHByZXZlbnQgaGFybSBlbHNld2hlcmUgaW4KWGVuIChlLmcu
IGluIHZpb2FwaWNfe3JlYWQsd3JpdGV9KCkpLiAgQ3Jhc2hpbmcgdGhlIGRvbWFpbiBpcyBhbHNv
IG5vdAphY2NlcHRhYmxlIGZvciBPU2VzIHdoaWNoIG1hcCBNTUlPIGludG8gdXNlcnNwYWNlIChl
LmcuIExpbnV4KS4gIFJlamVjdAphY2Nlc3NlcyB3aGljaCBjcm9zcyB0aGUgYm91bmRhcnkuCgpX
aGlsZSB0aGVyZSwgY29udmVydCB0aGUgb3RoZXIgdHdvIHJldHVybi1zIHRvIHVzZSB0cnVlL2Zh
bHNlIGFzIHdlbGwuCgpUaGlzIGlzIFhTQS01NDkgLyBDVkUtMjAyNi0xNDI1NjYuCgpGaXhlczog
MWUwZDA5MGY5ZGY0ICgieDg2L2h2bTogYWRkIGxlbmd0aCB0byBtbWlvIGNoZWNrIG9wIikKUmVw
b3J0ZWQtYnk6IFJvZ2VyIFBhdSBNb25uw6kgPHJvZ2VyLnBhdUBhbWQuY29tPgpPU1MtU2Nhbm5l
ci1JRDogQU5ULTIwMjYtUzUzSVNFOEsKU2lnbmVkLW9mZi1ieTogSmFuIEJldWxpY2ggPGpiZXVs
aWNoQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogUm9nZXIgUGF1IE1vbm7DqSA8cm9nZXIucGF1QGFt
ZC5jb20+CgpkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L2h2bS9pbnRlcmNlcHQuYyBiL3hlbi9h
cmNoL3g4Ni9odm0vaW50ZXJjZXB0LmMKaW5kZXggZGEyMmMzODY3NjNlLi40NjZhMjk4MzJmOWMg
MTAwNjQ0Ci0tLSBhL3hlbi9hcmNoL3g4Ni9odm0vaW50ZXJjZXB0LmMKKysrIGIveGVuL2FyY2gv
eDg2L2h2bS9pbnRlcmNlcHQuYwpAQCAtMjgsMTUgKzI4LDE1IEBAIHN0YXRpYyBib29sIGNmX2No
ZWNrIGh2bV9tbWlvX2FjY2VwdCgKICAgICBCVUdfT04oaGFuZGxlci0+dHlwZSAhPSBJT1JFUV9U
WVBFX0NPUFkpOwogCiAgICAgaWYgKCAhaGFuZGxlci0+bW1pby5vcHMtPmNoZWNrKGN1cnJlbnQs
IGZpcnN0KSApCi0gICAgICAgIHJldHVybiAwOworICAgICAgICByZXR1cm4gZmFsc2U7CiAKICAg
ICAvKiBNYWtlIHN1cmUgdGhlIGhhbmRsZXIgd2lsbCBhY2NlcHQgdGhlIHdob2xlIGFjY2Vzcy4g
Ki8KICAgICBsYXN0ID0gaW9yZXFfbW1pb19sYXN0X2J5dGUocCk7CiAgICAgaWYgKCBsYXN0ICE9
IGZpcnN0ICYmCiAgICAgICAgICAhaGFuZGxlci0+bW1pby5vcHMtPmNoZWNrKGN1cnJlbnQsIGxh
c3QpICkKLSAgICAgICAgZG9tYWluX2NyYXNoKGN1cnJlbnQtPmRvbWFpbik7CisgICAgICAgIHJl
dHVybiBmYWxzZTsKIAotICAgIHJldHVybiAxOworICAgIHJldHVybiB0cnVlOwogfQogCiBzdGF0
aWMgaW50IGNmX2NoZWNrIGh2bV9tbWlvX3JlYWQoCg==

--=separator--

