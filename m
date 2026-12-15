Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AF9606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=Frb+NKP5
Received: from list by lists.xenproject.org with outflank-mailman.1531772.1714201 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRFj-0000NV-6K; Tue, 15 Dec 2026 12:03:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531772.1714201; Tue, 15 Dec 2026 12:03:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRFj-0000M3-0w; Tue, 15 Dec 2026 12:03:31 +0000
Received: by outflank-mailman (input) for mailman id 1531772;
 Tue, 15 Dec 2026 12:03:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xdRFh-0000JC-8v; Tue, 15 Dec 2026 12:03:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRFg-00AThx-Lv; Tue, 15 Dec 2026 13:03:28 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b212c7e-e002-0a2a0a5209dd-0a2a4509a4b6-46
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:28 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b212c8f-be1a-0a2a45090019-6882d725c624-3
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:28 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFc-0000000GZJA-1EOz;
 Tue, 15 Dec 2026 12:03:24 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFc-0000000CiBV-0tnT;
 Tue, 15 Dec 2026 12:03:24 +0000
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
	bh=AM4OSorMEx7SxkGkao7Eax/5MPubUABtTV2DRpThwWM=; b=Frb+NKP5vF+1JnaBJ7J1U/UTim
	ij74Uji/eP+fRnhyCgh/wRE4XR+8sIJf2KwnApW3zktPd1jRR97ptNLn+XDx5xwdk89M8TQ5Bo7L+
	R83nrmDSgTwpxDzynnqoTba/vrvjvblblnl4+mQMRVrwmcrUm/NlATPtUMSz1tB73rDM=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 533 v2 (CVE-2026-119785) - Xenstore-stubdom:
 UB in xen-9pfsd can break live update
Message-Id: <E1xdRFc-0000000CiBV-0tnT@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:24 +0000
X-purgate-ID: tlsNG-bad1c0/1797336208-BE0C5034-1D5FA70F/0/0
X-purgate-type: clean
X-purgate-size: 7172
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

           Xen Security Advisory CVE-2026-119785 / XSA-533
                              version 2

        Xenstore-stubdom: UB in xen-9pfsd can break live update

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

Xenstore-stubdom uses xen-9pfsd as a file backend during live update.
For writing data, xen-9pfsd is using memcpy() to copy the data to be
written with potentially overlapping source and destination areas.  This
is undefined behavior for memcpy().

IMPACT
======

Depending on the used libc implementation, either a crash of Xenstore
or clobbered Xenstore data might happen during a live update operation
of Xenstore-stubdom, causing a DoS of the host regarding further domain
administration actions.

VULNERABLE SYSTEMS
==================

Only systems running Xen 4.21 and newer are vulnerable.  Systems running
Xen 4.20 or older are not vulnerable.

Only systems running C xenstore as a stubdom are vulnerable.  Systems
running oxenstored or C xenstore as a daemon are not vulnerable.

MITIGATION
==========

Not doing a live update of Xenstore stubdom avoids the vulnerability.

Switching to C xenstore as daemon or oxenstored avoids the vulnerability.

CREDITS
=======

This issue was discovered by Teddy Astie of Vates.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa533.patch           xen-unstable, Xen 4.22, Xen 4.21

$ sha256sum xsa533*
6d0571493d3c8f53976d4fbd6b1db0fc0bf0f8d9f403e8967b2cdd945c896704  xsa533.patch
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

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGEMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZwVQH/16epEiuVVQq+pIsrkyBsm7c8N2Rh54rpwbXZGI3
pEG+5RXA2Wx6E4bqVX1ncky/Retyfu+FbGk8S5G4FDCYH/7QZwnEyo1QLy6I1Tb4
N5IxuTnZ9axCwoVA4XfiMdaZCqyMEVq17oCNU/9PBK8mmjZXdrJLgL+V/9sbBzd1
vDpz9ewSEvaaj7Nu7QysGQaiO7tMk3Yyd7JH7rl7V/7dKStWiRfDa9MokpQ7KS3P
O4D4/JSW9a8hFzkH63EQcM4RKApNr9YASSXTN+Vtp99ELw6pBhKagA4o2JFj5Sdf
JG40fT3/lIb0ElUqn8KimVvZ90W9vURYOmhud8uVHSUXYpM=
=an7N
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa533.patch"
Content-Disposition: attachment; filename="xsa533.patch"
Content-Transfer-Encoding: base64

RnJvbTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPgpEYXRlOiBUdWUsIDI3IE9jdCAy
MDI2IDEyOjQ0OjU4ICswMTAwClN1YmplY3Q6IHRvb2xzL3hlbi05cGZzZDogYXZvaWQgb25lIGNv
cHkgb2YgZGF0YSBmb3Igd3JpdGUKCkR1cmluZyBhIHdyaXRlIG9wZXJhdGlvbiB0aGUgZGF0YSB0
byBiZSB3cml0dGVuIGlzIGNvcGllZCBtb3JlIG9mdGVuCnRoYW4gcmVxdWlyZWQuIEFkZGl0aW9u
YWxseSB0aGlzIGNvcHkgb3BlcmF0aW9uIG1pZ2h0IGhhdmUgYW4gb3ZlcmxhcApvZiB0aGUgc291
cmNlIGFuZCB0aGUgZGVzdGluYXRpb24sIHJlc3VsdGluZyBpbiB1bmRlZmluZWQgYmVoYXZpb3IK
d2l0aCB0aGUgdXNlIG9mIG1lbWNweSgpLgoKSW5zdGVhZCBvZiBjb3B5aW5nIHRoZSBkYXRhIHRv
IGEga25vd24gbG9jYXRpb24sIGp1c3QgcmV0dXJuIHRoZQpwb2ludGVyIHRvIHRoZSBkYXRhIGFu
ZCB1c2UgdGhhdCBmb3IgdGhlIHdyaXRlKCkgY2FsbC4KClRoaXMgaXMgWFNBLTUzMyAvIENWRS0y
MDI2LTExOTc4NS4KCkZpeGVzOiBiY2VjNTljZjdmZjQgKCJ0b29scy94ZW4tOXBmc2Q6IGFkZCA5
cGZzIHZlcnNpb24gcmVxdWVzdCBzdXBwb3J0IikKUmVwb3J0ZWQtYnk6IFRlZGR5IEFzdGllIDx0
ZWRkeS5hc3RpZUB2YXRlcy50ZWNoPgpTaWduZWQtb2ZmLWJ5OiBKdWVyZ2VuIEdyb3NzIDxqZ3Jv
c3NAc3VzZS5jb20+ClRlc3RlZC1ieTogVGVkZHkgQXN0aWUgPHRlZGR5LmFzdGllQHZhdGVzLnRl
Y2g+CgpkaWZmIC0tZ2l0IGEvdG9vbHMvOXBmc2QvaW8uYyBiL3Rvb2xzLzlwZnNkL2lvLmMKaW5k
ZXggMTRjZmNhZjU2OGY3Li5mZWRhY2Q3MzkwZDEgMTAwNjQ0Ci0tLSBhL3Rvb2xzLzlwZnNkL2lv
LmMKKysrIGIvdG9vbHMvOXBmc2QvaW8uYwpAQCAtNDA4LDcgKzQwOCw3IEBAIHN0YXRpYyBib29s
IGZpbGxfZGF0YV9lbGVtKHZvaWQgKipwYXIsIHZvaWQgKiphcnJheSwgdW5zaWduZWQgaW50ICph
cnJheV9zeiwKICAqICAgIFRoZSB2YWx1ZSBpcyBzdG9yZWQgaW4gdGhlIG5leHQgcGFyYW1ldGVy
IHdpdGggdHlwZSB1aW50OF90LgogICogRDogRGF0YSBibG9iICg0IGJ5dGUgbGVuZ3RoICsgPGxl
bmd0aD4gYnl0ZXMpCiAgKiAgICAyIHBhcmFtZXRlcnMgYXJlIGNvbnN1bWVkLCBmaXJzdCBhbiB1
bnNpZ25lZCBpbnQgZm9yIHRoZSBsZW5ndGgsIHRoZW4gYQotICogICAgcG9pbnRlciB0byB0aGUg
Zmlyc3QgdWludDhfdCB2YWx1ZS4KKyAqICAgIHBvaW50ZXItdG8tcG9pbnRlciB3aGljaCBpcyB1
cGRhdGVkIHRvIHBvaW50IGF0IHRoZSBkYXRhLgogICogICAgTm8gYXJyYXkgc3VwcG9ydC4KICAq
IEw6IDggYnl0ZSB1bnNpZ25lZCBpbnRlZ2VyCiAgKiAgICBUaGUgdmFsdWUgaXMgc3RvcmVkIGlu
IHRoZSBuZXh0IHBhcmFtZXRlciB3aXRoIHR5cGUgdWludDY0X3QuCkBAIC00NzYsNyArNDc2LDcg
QEAgc3RhdGljIGludCBmaWxsX2RhdGEoc3RydWN0IHJpbmcgKnJpbmcsIGNvbnN0IGNoYXIgKmZt
dCwgLi4uKQogICAgICAgICAgICAgcGFyID0gdmFfYXJnKGFwLCB2b2lkICopOwogICAgICAgICAg
ICAgaWYgKCAhY2hrX2RhdGEocmluZywgZGF0YSwgbGVuKSApCiAgICAgICAgICAgICAgICAgZ290
byBvdXQ7Ci0gICAgICAgICAgICBtZW1jcHkocGFyLCBkYXRhLCBsZW4pOworICAgICAgICAgICAg
Kih2b2lkICoqKXBhciA9IGRhdGE7CiAgICAgICAgICAgICBkYXRhICs9IGxlbjsKICAgICAgICAg
ICAgIGJyZWFrOwogCkBAIC0xMzY4LDcgKzEzNjgsNyBAQCBzdGF0aWMgdm9pZCBwOV93cml0ZShz
dHJ1Y3QgcmluZyAqcmluZywgc3RydWN0IHA5X2hlYWRlciAqaGRyKQogICAgIHN0cnVjdCBwOV9m
aWQgKmZpZHA7CiAgICAgaW50IHJldDsKIAotICAgIHJldCA9IGZpbGxfZGF0YShyaW5nLCAiVUxE
IiwgJmZpZCwgJm9mZiwgJmxlbiwgcmluZy0+YnVmZmVyKTsKKyAgICByZXQgPSBmaWxsX2RhdGEo
cmluZywgIlVMRCIsICZmaWQsICZvZmYsICZsZW4sICZidWYpOwogICAgIGlmICggcmV0ICE9IDMg
KQogICAgIHsKICAgICAgICAgcDlfZXJyb3IocmluZywgaGRyLT50YWcsIEVJTlZBTCk7CkBAIC0x
MzgyLDcgKzEzODIsNyBAQCBzdGF0aWMgdm9pZCBwOV93cml0ZShzdHJ1Y3QgcmluZyAqcmluZywg
c3RydWN0IHA5X2hlYWRlciAqaGRyKQogICAgICAgICBnb3RvIG91dDsKICAgICB9CiAKLSAgICBi
dWYgPSByaW5nLT5idWZmZXI7CisgICAgd3JpdHRlbiA9IDA7CiAKICAgICB3aGlsZSAoIGxlbiAh
PSAwICkKICAgICB7CkBAIC0xMzkyLDkgKzEzOTIsOSBAQCBzdGF0aWMgdm9pZCBwOV93cml0ZShz
dHJ1Y3QgcmluZyAqcmluZywgc3RydWN0IHA5X2hlYWRlciAqaGRyKQogICAgICAgICBsZW4gLT0g
cmV0OwogICAgICAgICBidWYgKz0gcmV0OwogICAgICAgICBvZmYgKz0gcmV0OworICAgICAgICB3
cml0dGVuICs9IHJldDsKICAgICB9CiAKLSAgICB3cml0dGVuID0gYnVmIC0gcmluZy0+YnVmZmVy
OwogICAgIGlmICggd3JpdHRlbiA9PSAwICkKICAgICB7CiAgICAgICAgIHA5X2Vycm9yKHJpbmcs
IGhkci0+dGFnLCBlcnJubyk7Cg==

--=separator--

