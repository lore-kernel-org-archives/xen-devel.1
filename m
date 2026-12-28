Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFDB606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=oct0tWeW
Received: from list by lists.xenproject.org with outflank-mailman.1551847.1723587 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiGcy-0003or-St; Mon, 28 Dec 2026 19:43:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551847.1723587; Mon, 28 Dec 2026 19:43:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiGcy-0003nw-Jn; Mon, 28 Dec 2026 19:43:28 +0000
Received: by outflank-mailman (input) for mailman id 1551847;
 Mon, 28 Dec 2026 19:43:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xiGcx-0003la-E9; Mon, 28 Dec 2026 19:43:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiGcw-002t0I-6i; Mon, 28 Dec 2026 20:43:26 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b32bbde-02d0-0a2a0a5309dd-0a2a450bdccc-0
 for <multiple-recipients>; Mon, 28 Dec 2026 20:43:26 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b32bbdc-c87a-0a2a450b0019-6882d725b06c-3
 for <multiple-recipients>; Mon, 28 Dec 2026 20:43:25 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xiGcr-00000000x2A-0Fs5;
 Mon, 28 Dec 2026 19:43:21 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xiGcr-000000002Cq-1nR5;
 Mon, 28 Dec 2026 19:43:21 +0000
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
	bh=UB4KqBkwWyaQHLiDmhticJ3dI/IhU20N3cX8pD49jTw=; b=oct0tWeWBoMhpdEP+UBzJXW7Zs
	wMCezjoTg1dw0DsmW/DN9jA3vNp3P2hqzHO9aVNWFiBIyK35x4mxRC2IBa8V/ELKl/e0QryILBh7U
	7y/gSOS3rOJcY6+ELdwjk+c1HF3mAabmTJ3Ba8RBfTdrPcBs7AWX7FBVubaMKcLaeB+k=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 553 v1 (CVE-2026-161219) - x86: PV
 emulation may invoke NULL put-FPU hook
Message-Id: <E1xiGcr-000000002Cq-1nR5@xenbits.xenproject.org>
Date: Mon, 28 Dec 2026 19:43:21 +0000
X-purgate-ID: tlsNG-42698a/1798487006-6691264D-CCC168D0/0/0
X-purgate-type: clean
X-purgate-size: 13109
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

           Xen Security Advisory CVE-2026-161219 / XSA-553

            x86: PV emulation may invoke NULL put-FPU hook

ISSUE DESCRIPTION
=================

PV guests are typically permitted to write to their page tables, with
those writes being emulated by the hypervisor.  Use of Floating Point Unit
(FPU, aka x87) instructions to write to page tables is supposed to be
rejected.  The internal ordering of operations, unfortunately, would then
result in FPU usage to nevertheless be ended by invoking the respective
hook.  That hook, for PV page table emulation, is NULL, allowing the guest
to have code of its own (when placed at the very start of the address
space) invoked when the SMEP feature is not in use.

IMPACT
======

An unprivileged guest may be able to elevate its privileges to that of
the host.

VULNERABLE SYSTEMS
==================

All Xen versions from 4.11 onwards are vulnerable.  Xen versions 4.10 and
earlier are not vulnerable.

Only x86 PV guests can leverage this vulnerability.  x86 HVM and PVH
guests cannot leverage this vulnerability.  Arm systems are unaffected.

MITIGATION
==========

Running x86 PV guests under the PV shim will avoid the vulnerability.

On x86 CPUs with the SMEP feature (Intel Ivy Bridge ~2012, AMD Excavator
~2015), and where SMEP is enabled (Xen uses SMEP by default when
available), the severity is downgraded to a Denial of Service.

CREDITS
=======

This issue was discovered by an automated scan run by AMD.  It was
subsequently reported by Anthropic's OSS-Scanner service.

RESOLUTION
==========

Applying the appropriate attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa553.patch           xen-unstable - Xen 4.18.x
xsa553-4.17.patch      Xen 4.17.x

$ sha256sum xsa553*
0cacfaa458247ac068edda13fb806e2b3f3915a10c569cbe7941623892c2d4ca  xsa553.patch
9bf0975b66f412dc33093e5909373d29fc39098ca49dd387878f7f5f775e622c  xsa553-4.17.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

The issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsyu7AMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZhGwH/1GUrn0wlk7uoptIxtBgznCt5I6rxIW+hS02LdCB
KVzlASYFHuMZdmgrKa1yOHFms/uK9XF3pk1q4kgxJy/8RC+G68YW0cquzsgXszkH
vFh7bXzgBU9aSB9E9qluJVfvzw7mkwbILlyDR5NiF0/mDLboThuJx2hqgwlDh+2n
mpbDlmXIAvDNFvUffirkBQJdXnw4prdqLxRjoNpZVS+hvoJaWOL6Wx7aZ4dd1hO3
b3wVI5Wv+mikoqWP+rkfuO27XW3fDjKIFZgETlMRkOwBlI9wo4G9l+hZFXJqdu/1
RI/JLx1qZNk5J2R+MaRpboRgRmT67anDg13p3Vg5gmf5qqY=
=BGlB
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa553.patch"
Content-Disposition: attachment; filename="xsa553.patch"
Content-Transfer-Encoding: base64

RnJvbTogSmFuIEJldWxpY2ggPGpiZXVsaWNoQHN1c2UuY29tPgpTdWJqZWN0OiB4ODZlbXVsOiBk
b24ndCBjYWxsIE5VTEwgLT5wdXRfZnB1KCkgaG9vawoKRmlyc3QgYW5kIGZvcmVtb3N0IGRvbid0
IHNldCBmcHVfdHlwZSB0b28gZWFybHkgaW4gZ2V0X2ZwdSgpIGFuZCB0aGUgb25lCm9wZW4tY29k
ZWQgY2FsbCB0byB4ODZlbXVsX2dldF9mcHUoKS4gV2hpbGUgdGhlIGZvcm1lciBjaGFuZ2VzIHdo
ZXRoZXIKLT5wdXRfZnB1KCkgd291bGQgYmUgY2FsbGVkIHVwb24gZmFpbHVyZSwgZXhpc3Rpbmcg
aG9vayBmdW5jdGlvbnMgY29wZQp3aXRoIGJvdGggbW9kZXMuCgpUaGVuIGhhcmRlbiBjb2RlIGlu
IHg4NmVtdWxfZ2V0X2ZwdSgpOiBhbHdheXMgZGVtYW5kIC0+cHV0X2ZwdSgpIHRvZ2V0aGVyCndp
dGggLT5nZXRfZnB1KCksIHRodXMgZWxpbWluYXRpbmcgdGhlIG5lZWQgZm9yIGNoZWNrcyBpbiBw
dXRfZnB1KCkuIFB1dAp0aGUgY29tYmluZWQgY2hlY2sgcGFzdCBYQ1IwIGNoZWNraW5nLCB0aG91
Z2guCgpUaGlzIGlzIFhTQS01NTMgLyBDVkUtMjAyNi0xNjEyMTkuCgpGaXhlczogYWJmNWZiNjJm
NzNkICgieDg2L0hWTTogZWxpbWluYXRlIGN1c3RvbSAjTUYvI1hNIGhhbmRsaW5nIikKRml4ZXM6
IDZjYjdlNTJlZGY4MiAoIng4NmVtdWw6IGRvbid0IHJlYWQgbWFzayByZWdpc3RlciBvbiBBVlg1
MTJGLWluY2FwYWJsZSBwbGF0Zm9ybXMiKQpSZXBvcnRlZC1ieTogUm9nZXIgUGF1IE1vbm7DqSA8
cm9nZXIucGF1QGFtZC5jb20+Ck9TUy1TY2FubmVyLUlEOiBBTlQtMjAyNi03S1JHTktZRQpTaWdu
ZWQtb2ZmLWJ5OiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+CkFja2VkLWJ5OiBBbmRy
ZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29tPgoKLS0tIGEveGVuL2FyY2gveDg2
L3g4Nl9lbXVsYXRlL3ByaXZhdGUuaAorKysgYi94ZW4vYXJjaC94ODYveDg2X2VtdWxhdGUvcHJp
dmF0ZS5oCkBAIC03NDgsOCArNzQ4LDkgQEAgaW50IHg4NmVtdWxfZ2V0X2ZwdShlbnVtIHg4Nl9l
bXVsYXRlX2ZwdQogCiAjZGVmaW5lIGdldF9mcHUodHlwZSkgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgXAogZG8geyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKLSAgICByYyA9IHg4NmVtdWxfZ2V0X2Zw
dShmcHVfdHlwZSA9ICh0eXBlKSwgY3R4dCwgb3BzKTsgICAgICAgICBcCisgICAgcmMgPSB4ODZl
bXVsX2dldF9mcHUodHlwZSwgY3R4dCwgb3BzKTsgICAgICAgICAgICAgICAgICAgICAgXAogICAg
IGlmICggcmMgKSBnb3RvIGRvbmU7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIFwKKyAgICBmcHVfdHlwZSA9ICh0eXBlKTsgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBcCiB9IHdoaWxlICgwKQogCiBpbnQgeDg2ZW11bF9kZWNvZGUoc3RydWN0
IHg4Nl9lbXVsYXRlX3N0YXRlICpzLAotLS0gYS94ZW4vYXJjaC94ODYveDg2X2VtdWxhdGUveDg2
X2VtdWxhdGUuYworKysgYi94ZW4vYXJjaC94ODYveDg2X2VtdWxhdGUveDg2X2VtdWxhdGUuYwpA
QCAtMzk0LDcgKzM5NCw2IEBAIGludCB4ODZlbXVsX2dldF9mcHUoCiAgICAgdWludDY0X3QgeGNy
MDsKICAgICBpbnQgcmM7CiAKLSAgICBmYWlsX2lmKCFvcHMtPmdldF9mcHUpOwogICAgIEFTU0VS
VCh0eXBlICE9IFg4NkVNVUxfRlBVX25vbmUpOwogCiAgICAgaWYgKCB0eXBlIDwgWDg2RU1VTF9G
UFVfeW1tIHx8ICFvcHMtPnJlYWRfeGNyIHx8CkBAIC00MjUsMTQgKzQyNCwxMyBAQCBpbnQgeDg2
ZW11bF9nZXRfZnB1KAogICAgICAgICBicmVhazsKICAgICB9CiAKKyAgICBmYWlsX2lmKCFvcHMt
PmdldF9mcHUgfHwgIW9wcy0+cHV0X2ZwdSk7CiAgICAgcmMgPSAob3BzLT5nZXRfZnB1KSh0eXBl
LCBjdHh0KTsKIAogICAgIGlmICggcmMgPT0gWDg2RU1VTF9PS0FZICkKICAgICB7CiAgICAgICAg
IHVuc2lnbmVkIGxvbmcgY3IwOwogCi0gICAgICAgIGZhaWxfaWYodHlwZSA9PSBYODZFTVVMX0ZQ
VV9mcHUgJiYgIW9wcy0+cHV0X2ZwdSk7Ci0KICAgICAgICAgZmFpbF9pZighb3BzLT5yZWFkX2Ny
KTsKICAgICAgICAgaWYgKCB0eXBlID49IFg4NkVNVUxfRlBVX3htbSApCiAgICAgICAgIHsKQEAg
LTUzNiw3ICs1MzQsNyBAQCBzdGF0aWMgdm9pZCBwdXRfZnB1KAogICAgICAgICB9CiAgICAgICAg
IG9wcy0+cHV0X2ZwdShjdHh0LCBYODZFTVVMX0ZQVV9ub25lLCAmYXV4KTsKICAgICB9Ci0gICAg
ZWxzZSBpZiAoIHR5cGUgIT0gWDg2RU1VTF9GUFVfbm9uZSAmJiBvcHMtPnB1dF9mcHUgKQorICAg
IGVsc2UgaWYgKCB0eXBlICE9IFg4NkVNVUxfRlBVX25vbmUgKQogICAgICAgICBvcHMtPnB1dF9m
cHUoY3R4dCwgWDg2RU1VTF9GUFVfbm9uZSwgTlVMTCk7CiB9CiAKQEAgLTEzOTIsMTEgKzEzOTAs
MTIgQEAgeDg2X2VtdWxhdGUoCiAjaWZuZGVmIFg4NkVNVUxfTk9fU0lNRAogICAgIC8qIFdpdGgg
YSBtZW1vcnkgb3BlcmFuZCwgZmV0Y2ggdGhlIG1hc2sgcmVnaXN0ZXIgaW4gdXNlIChpZiBhbnkp
LiAqLwogICAgIGlmICggZWEudHlwZSA9PSBPUF9NRU0gJiYgZXZleC5vcG1zayAmJgotICAgICAg
ICAgeDg2ZW11bF9nZXRfZnB1KGZwdV90eXBlID0gWDg2RU1VTF9GUFVfb3BtYXNrLAotICAgICAg
ICAgICAgICAgICAgICAgICAgIGN0eHQsIG9wcykgPT0gWDg2RU1VTF9PS0FZICkKKyAgICAgICAg
IHg4NmVtdWxfZ2V0X2ZwdShYODZFTVVMX0ZQVV9vcG1hc2ssIGN0eHQsIG9wcykgPT0gWDg2RU1V
TF9PS0FZICkKICAgICB7CiAgICAgICAgIHVpbnQ4X3QgKnN0YiA9IGdldF9zdHViKHN0dWIpOwog
CisgICAgICAgIGZwdV90eXBlID0gWDg2RU1VTF9GUFVfb3BtYXNrOworCiAgICAgICAgIC8qIEtN
T1Z7VyxRfSAlazxuPiwgKCVyYXgpICovCiAgICAgICAgIHN0YlswXSA9IDB4YzQ7CiAgICAgICAg
IHN0YlsxXSA9IDB4ZTE7CkBAIC0xNDExLDE2ICsxNDEwLDE1IEBAIHg4Nl9lbXVsYXRlKAogICAg
ICAgICBpbnNuX2J5dGVzID0gMDsKICAgICAgICAgcHV0X3N0dWIoc3R1Yik7CiAKKyAgICAgICAg
cHV0X2ZwdShYODZFTVVMX0ZQVV9vcG1hc2ssIGZhbHNlLCBzdGF0ZSwgY3R4dCwgb3BzKTsKKyAg
ICAgICAgZnB1X3R5cGUgPSBYODZFTVVMX0ZQVV9ub25lOworCiAgICAgICAgIGZhdWx0X3N1cHBy
ZXNzaW9uID0gdHJ1ZTsKICAgICB9CiAKLSAgICBpZiAoIGZwdV90eXBlID09IFg4NkVNVUxfRlBV
X29wbWFzayApCi0gICAgeworICAgIGlmICggZWEudHlwZSA9PSBPUF9NRU0gJiYgZXZleC5vcG1z
ayApCiAgICAgICAgIC8qIFNxdWFzaCAoc2lkZSkgZWZmZWN0cyBvZiB0aGUgeDg2ZW11bF9nZXRf
ZnB1KCkgYWJvdmUuICovCiAgICAgICAgIHg4Nl9lbXVsX3Jlc2V0X2V2ZW50KGN0eHQpOwotICAg
ICAgICBwdXRfZnB1KFg4NkVNVUxfRlBVX29wbWFzaywgZmFsc2UsIHN0YXRlLCBjdHh0LCBvcHMp
OwotICAgICAgICBmcHVfdHlwZSA9IFg4NkVNVUxfRlBVX25vbmU7Ci0gICAgfQogI2VuZGlmIC8q
ICFYODZFTVVMX05PX1NJTUQgKi8KIAogICAgIC8qIERlY29kZSAoYnV0IGRvbid0IGZldGNoKSB0
aGUgZGVzdGluYXRpb24gb3BlcmFuZDogcmVnaXN0ZXIgb3IgbWVtb3J5LiAqLwo=

--=separator
Content-Type: application/octet-stream; name="xsa553-4.17.patch"
Content-Disposition: attachment; filename="xsa553-4.17.patch"
Content-Transfer-Encoding: base64

RnJvbTogSmFuIEJldWxpY2ggPGpiZXVsaWNoQHN1c2UuY29tPgpTdWJqZWN0OiB4ODZlbXVsOiBk
b24ndCBjYWxsIE5VTEwgLT5wdXRfZnB1KCkgaG9vawoKRmlyc3QgYW5kIGZvcmVtb3N0IGRvbid0
IHNldCBmcHVfdHlwZSB0b28gZWFybHkgaW4gZ2V0X2ZwdSgpIGFuZCB0aGUgb25lCm9wZW4tY29k
ZWQgY2FsbCB0byB4ODZlbXVsX2dldF9mcHUoKS4gV2hpbGUgdGhlIGZvcm1lciBjaGFuZ2VzIHdo
ZXRoZXIKLT5wdXRfZnB1KCkgd291bGQgYmUgY2FsbGVkIHVwb24gZmFpbHVyZSwgZXhpc3Rpbmcg
aG9vayBmdW5jdGlvbnMgY29wZQp3aXRoIGJvdGggbW9kZXMuCgpUaGVuIGhhcmRlbiBjb2RlIGlu
IHg4NmVtdWxfZ2V0X2ZwdSgpOiBhbHdheXMgZGVtYW5kIC0+cHV0X2ZwdSgpIHRvZ2V0aGVyCndp
dGggLT5nZXRfZnB1KCksIHRodXMgZWxpbWluYXRpbmcgdGhlIG5lZWQgZm9yIGNoZWNrcyBpbiBw
dXRfZnB1KCkuIFB1dAp0aGUgY29tYmluZWQgY2hlY2sgcGFzdCBYQ1IwIGNoZWNraW5nLCB0aG91
Z2guCgpUaGlzIGlzIFhTQS01NTMgLyBDVkUtMjAyNi0xNjEyMTkuCgpGaXhlczogYWJmNWZiNjJm
NzNkICgieDg2L0hWTTogZWxpbWluYXRlIGN1c3RvbSAjTUYvI1hNIGhhbmRsaW5nIikKRml4ZXM6
IDZjYjdlNTJlZGY4MiAoIng4NmVtdWw6IGRvbid0IHJlYWQgbWFzayByZWdpc3RlciBvbiBBVlg1
MTJGLWluY2FwYWJsZSBwbGF0Zm9ybXMiKQpSZXBvcnRlZC1ieTogUm9nZXIgUGF1IE1vbm7DqSA8
cm9nZXIucGF1QGFtZC5jb20+Ck9TUy1TY2FubmVyLUlEOiBBTlQtMjAyNi03S1JHTktZRQpTaWdu
ZWQtb2ZmLWJ5OiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+CkFja2VkLWJ5OiBBbmRy
ZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29tPgoKLS0tIGEveGVuL2FyY2gveDg2
L3g4Nl9lbXVsYXRlL3g4Nl9lbXVsYXRlLmMKKysrIGIveGVuL2FyY2gveDg2L3g4Nl9lbXVsYXRl
L3g4Nl9lbXVsYXRlLmMKQEAgLTEzOTcsNyArMTM5Nyw2IEBAIHN0YXRpYyBpbnQgX2dldF9mcHUo
CiAgICAgdWludDY0X3QgeGNyMDsKICAgICBpbnQgcmM7CiAKLSAgICBmYWlsX2lmKCFvcHMtPmdl
dF9mcHUpOwogICAgIEFTU0VSVCh0eXBlICE9IFg4NkVNVUxfRlBVX25vbmUpOwogCiAgICAgaWYg
KCB0eXBlIDwgWDg2RU1VTF9GUFVfeW1tIHx8ICFvcHMtPnJlYWRfeGNyIHx8CkBAIC0xNDI4LDE0
ICsxNDI3LDEzIEBAIHN0YXRpYyBpbnQgX2dldF9mcHUoCiAgICAgICAgIGJyZWFrOwogICAgIH0K
IAorICAgIGZhaWxfaWYoIW9wcy0+Z2V0X2ZwdSB8fCAhb3BzLT5wdXRfZnB1KTsKICAgICByYyA9
IG9wcy0+Z2V0X2ZwdSh0eXBlLCBjdHh0KTsKIAogICAgIGlmICggcmMgPT0gWDg2RU1VTF9PS0FZ
ICkKICAgICB7CiAgICAgICAgIHVuc2lnbmVkIGxvbmcgY3IwOwogCi0gICAgICAgIGZhaWxfaWYo
dHlwZSA9PSBYODZFTVVMX0ZQVV9mcHUgJiYgIW9wcy0+cHV0X2ZwdSk7Ci0KICAgICAgICAgZmFp
bF9pZighb3BzLT5yZWFkX2NyKTsKICAgICAgICAgaWYgKCB0eXBlID49IFg4NkVNVUxfRlBVX3ht
bSApCiAgICAgICAgIHsKQEAgLTE0NzQsOCArMTQ3Miw5IEBAIHN0YXRpYyBpbnQgX2dldF9mcHUo
CiAKICNkZWZpbmUgZ2V0X2ZwdSh0eXBlKSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBcCiBkbyB7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgXAotICAgIHJjID0gX2dldF9mcHUoZnB1X3R5cGUgPSAodHlw
ZSksIGN0eHQsIG9wcyk7ICAgICAgICAgICAgICAgIFwKKyAgICByYyA9IF9nZXRfZnB1KHR5cGUs
IGN0eHQsIG9wcyk7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCiAgICAgaWYgKCByYyAp
IGdvdG8gZG9uZTsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorICAg
IGZwdV90eXBlID0gKHR5cGUpOyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIFwKIH0gd2hpbGUgKDApCiAKIHN0YXRpYyB2b2lkIHB1dF9mcHUoCkBAIC0xNTIxLDcgKzE1
MjAsNyBAQCBzdGF0aWMgdm9pZCBwdXRfZnB1KAogICAgICAgICB9CiAgICAgICAgIG9wcy0+cHV0
X2ZwdShjdHh0LCBYODZFTVVMX0ZQVV9ub25lLCAmYXV4KTsKICAgICB9Ci0gICAgZWxzZSBpZiAo
IHR5cGUgIT0gWDg2RU1VTF9GUFVfbm9uZSAmJiBvcHMtPnB1dF9mcHUgKQorICAgIGVsc2UgaWYg
KCB0eXBlICE9IFg4NkVNVUxfRlBVX25vbmUgKQogICAgICAgICBvcHMtPnB1dF9mcHUoY3R4dCwg
WDg2RU1VTF9GUFVfbm9uZSwgTlVMTCk7CiB9CiAKQEAgLTM4NTAsMTAgKzM4NDksMTIgQEAgeDg2
X2VtdWxhdGUoCiAjaWZuZGVmIFg4NkVNVUxfTk9fU0lNRAogICAgIC8qIFdpdGggYSBtZW1vcnkg
b3BlcmFuZCwgZmV0Y2ggdGhlIG1hc2sgcmVnaXN0ZXIgaW4gdXNlIChpZiBhbnkpLiAqLwogICAg
IGlmICggZWEudHlwZSA9PSBPUF9NRU0gJiYgZXZleC5vcG1zayAmJgotICAgICAgICAgX2dldF9m
cHUoZnB1X3R5cGUgPSBYODZFTVVMX0ZQVV9vcG1hc2ssIGN0eHQsIG9wcykgPT0gWDg2RU1VTF9P
S0FZICkKKyAgICAgICAgIF9nZXRfZnB1KFg4NkVNVUxfRlBVX29wbWFzaywgY3R4dCwgb3BzKSA9
PSBYODZFTVVMX09LQVkgKQogICAgIHsKICAgICAgICAgdWludDhfdCAqc3RiID0gZ2V0X3N0dWIo
c3R1Yik7CiAKKyAgICAgICAgZnB1X3R5cGUgPSBYODZFTVVMX0ZQVV9vcG1hc2s7CisKICAgICAg
ICAgLyogS01PVntXLFF9ICVrPG4+LCAoJXJheCkgKi8KICAgICAgICAgc3RiWzBdID0gMHhjNDsK
ICAgICAgICAgc3RiWzFdID0gMHhlMTsKQEAgLTM4NjgsMTYgKzM4NjksMTUgQEAgeDg2X2VtdWxh
dGUoCiAgICAgICAgIGluc25fYnl0ZXMgPSAwOwogICAgICAgICBwdXRfc3R1YihzdHViKTsKIAor
ICAgICAgICBwdXRfZnB1KFg4NkVNVUxfRlBVX29wbWFzaywgZmFsc2UsIHN0YXRlLCBjdHh0LCBv
cHMpOworICAgICAgICBmcHVfdHlwZSA9IFg4NkVNVUxfRlBVX25vbmU7CisKICAgICAgICAgZmF1
bHRfc3VwcHJlc3Npb24gPSB0cnVlOwogICAgIH0KIAotICAgIGlmICggZnB1X3R5cGUgPT0gWDg2
RU1VTF9GUFVfb3BtYXNrICkKLSAgICB7CisgICAgaWYgKCBlYS50eXBlID09IE9QX01FTSAmJiBl
dmV4Lm9wbXNrICkKICAgICAgICAgLyogU3F1YXNoIChzaWRlKSBlZmZlY3RzIG9mIHRoZSBfZ2V0
X2ZwdSgpIGFib3ZlLiAqLwogICAgICAgICB4ODZfZW11bF9yZXNldF9ldmVudChjdHh0KTsKLSAg
ICAgICAgcHV0X2ZwdShYODZFTVVMX0ZQVV9vcG1hc2ssIGZhbHNlLCBzdGF0ZSwgY3R4dCwgb3Bz
KTsKLSAgICAgICAgZnB1X3R5cGUgPSBYODZFTVVMX0ZQVV9ub25lOwotICAgIH0KICNlbmRpZiAv
KiAhWDg2RU1VTF9OT19TSU1EICovCiAKICAgICAvKiBEZWNvZGUgKGJ1dCBkb24ndCBmZXRjaCkg
dGhlIGRlc3RpbmF0aW9uIG9wZXJhbmQ6IHJlZ2lzdGVyIG9yIG1lbW9yeS4gKi8K

--=separator--

