Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7F5606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=afwTpttn
Received: from list by lists.xenproject.org with outflank-mailman.1531795.1714349 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRG2-00047s-Jc; Tue, 15 Dec 2026 12:03:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531795.1714349; Tue, 15 Dec 2026 12:03:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRG2-00044q-34; Tue, 15 Dec 2026 12:03:50 +0000
Received: by outflank-mailman (input) for mailman id 1531795;
 Tue, 15 Dec 2026 12:03:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xdRFx-0003FB-PD; Tue, 15 Dec 2026 12:03:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRFx-00ATqF-56; Tue, 15 Dec 2026 13:03:45 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b212c90-e002-0a2a0a5209dd-0a2a4501a2ac-42
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:45 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b212c9f-5bcc-0a2a45010019-6882d725b506-3
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:44 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFt-0000000GZKo-3Zr9;
 Tue, 15 Dec 2026 12:03:41 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFt-0000000CiTJ-3R4q;
 Tue, 15 Dec 2026 12:03:41 +0000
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
	bh=F5hV2EYll7JvVboGKg3hp4wXR9bF34dEICSMt93SB3s=; b=afwTpttnVS2hxRQn8z/Ev07XPy
	a974YK5kI+7rro56Z0EcNN9ARqZVt9O4FbTYNhfc70NSy+isP5ewRrVfQlT14vzOP3fc+6a5v7b3D
	pih46c1HgyvFaboKlEopR+JIW8SNEBa+l+5xYk2X7kdqsFH7MR6gwBdxmGF5zq1Jrqnk=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 538 v2 (CVE-2026-119787) - x86/NPT:
 use-after-free due to GFN truncation
Message-Id: <E1xdRFt-0000000CiTJ-3R4q@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:41 +0000
X-purgate-ID: tlsNG-d62444/1797336225-CBF485FD-CED7D6E8/0/0
X-purgate-type: clean
X-purgate-size: 5870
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

           Xen Security Advisory CVE-2026-119787 / XSA-538
                              version 2

             x86/NPT: use-after-free due to GFN truncation

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

When descending NPT page tables, truncation of the incoming GFN can
occur, as it is expected that the upper bits are all zero.  Due to a
missing bounds check they may not be, resulting in P2M and IOMMU
mappings to potentially go out of sync: An entry may thus later be
removed from the P2M (as the authoritative source) wihtout also being
removed from the IOMMU page tables.

IMPACT
======

Privilege escalation, information leaks, and Denial of Services (DoD)
affecting the entire host are all possible.

VULNERABLE SYSTEMS
==================

All Xen versions are vulnerable.

Only x86 AMD and Hygon hardware is affected. x86 Intel and Arm systems
are not effected.

Only HVM and PVH guests can leverage this vulnerability.  x86 PV guests
cannot leverage this vulnerability.

MITIGATION
==========

There is no known mitigation.

CREDITS
=======

This issue was discovered by Alejandro Vallejo of AMD.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa538.patch           xen-unstable - Xen 4.17.x

$ sha256sum xsa538*
54ec7dfc0beaaa82edaddd3aaa24497cd37fe21e2267dcc58a4ffc05417119a1  xsa538.patch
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
b3JnAAoJEIP+FMlX6CvZsC8H/08GxWQFbFW3mxnUGjW8c7hcpUAUwzfhgI39haGy
YDaf64se3D+cpEbvKCs+m6ppwswelmZpsLmYX0WSBdk/hcYAvmoZtLVgA1NNB12Z
tVzUjKwPqKkIVi9OLFB5574cJphPS81NrZjcHxcVtiOdycTzgd2elBvpZhUhbl/T
mXmzHG3mqrq82nbQLNBvGIPdN3gH2h5my4ewtBf4cs4dAhUG7j8jG0fKWqkgw9Tm
zxwCegxYG6QArVy9qEebVOnyZ0PNAq8eumIgoNk05hJ4AyrWRZQaBjchRd9j2UWr
kzBD1R9QknYcQH4Fpy9iIVGFYAADhqZFpoZm1iPv4yG1IAo=
=E4ee
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa538.patch"
Content-Disposition: attachment; filename="xsa538.patch"
Content-Transfer-Encoding: base64

RnJvbTogQWxlamFuZHJvIFZhbGxlam8gPGFsZWphbmRyby5nYXJjaWF2YWxsZWpvQGFtZC5jb20+
ClN1YmplY3Q6IHg4Ni9wMm06IEFkZCBtaXNzaW5nIGJvdW5kcyBjaGVjayBmb3IgZ2ZucyBpbiBw
Mm1fcHRfc2V0X2VudHJ5KCkKCk5vdCBkb2luZyBzbyBtZWFucyB0aGUgZmlyc3QgcGFzcyB0aHJv
dWdoIHAybV9maW5kX2VudHJ5KCkgbWF5IHRydW5jYXRlCnRoZSBnZm4gcmVtYWluZGVyIHdoZW4g
aXQgZXhjZWVkcyAzMiBiaXRzIHdpdGhvdXQgcmV0dXJuaW5nIGFuIGVycm9yLiBBCm1hbGljaW91
cyBkb21haW4gY291bGQgdGh1cyBjb2VyY2UgWGVuIGludG8gY29ycnVwdGluZyBpdHMgb3duIHAy
bS4KClRoaW5ncyBhcmUgd29yc2Ugd2l0aCBwYXNzdGhyb3VnaC4gcDJtX3B0X3NldF9lbnRyeSgp
IHJhaXNlcwptYXhfbWFwcGVkX3BmbiBiZWZvcmUgdGhlIElPTU1VIG1hcCBmYWlscyAoYW5kIHRo
ZSBkb21haW4gY3Jhc2hlcykuCgpBdCB0aGlzIHBvaW50IGxvb2t1cHMgYWxzbyBhbGlhcyBkdWUg
dG8gdGhlIG5ldyBib3VuZDsgYSByZW1vdmFsIGF0IGFuCmFsaWFzaW5nIGdmbiBmZXRjaGVzIHRo
ZSByZWFsIGVudHJ5IGFuZCBjbGVhcnMgaXQsIGFuZCB3aGVuIGFza2luZyB0aGUKSU9NTVUgdG8g
dW5tYXAgdGhlIGdmbiBpdCByZXR1cm5zIHN1Y2Nlc3MgYmVjYXVzZSBpdCB0cmVhdHMgcGFnZXMg
YmV5b25kCml0cyBQVHMgYXMgIm5vdGhpbmcgbWFwcGVkIi4gVGhlIGVuZCByZXN1bHQgaXMgYSBm
cmVlZCBwYWdlIHN0aWxsIG1hcHBlZApvbiB0aGUgSU9NTVUuCgpTZXBhcmF0ZWx5LCBub3RlIHRo
YXQgZG9tYWluX2NyYXNoKCkgcGF1c2VzIHRoZSB2Q1BVcywgYnV0IHRoZSBkb21haW4KbWlnaHQg
YmUgYmFsbG9vbmluZyBvdXQgYXQgdGhhdCB0aW1lIG9uIGFub3RoZXIgdkNQVS4KZ3Vlc3RfcmVt
b3ZlX3BhZ2UoKSBuZXZlciBjaGVja3MgZm9yIHNodXRkb3duLCBzbyBhIHBhZ2Ugc3RpbGwgbWFw
cGVkIG9uCmFuIElPTU1VIG1pZ2h0IHJlYWNoIHRoZSBmcmVlIHBvb2wuCgpUaGlzIGlzIFhTQS01
MzggLyBDVkUtMjAyNi0xMTk3ODcuCgpGaXhlczogNDlmN2M3MzY0ZTBhICgiUmVwbGFjZSBzaGFk
b3cgcGFnZXRhYmxlIGNvZGUgd2l0aCBzaGFkb3cyLiIpClNpZ25lZC1vZmYtYnk6IEFsZWphbmRy
byBWYWxsZWpvIDxhbGVqYW5kcm8uZ2FyY2lhdmFsbGVqb0BhbWQuY29tPgpSZXZpZXdlZC1ieTog
SmFuIEJldWxpY2ggPGpiZXVsaWNoQHN1c2UuY29tPgoKZGlmZiAtLWdpdCBhL3hlbi9hcmNoL3g4
Ni9tbS9wMm0tcHQuYyBiL3hlbi9hcmNoL3g4Ni9tbS9wMm0tcHQuYwppbmRleCA1YTZjZTJmOGJj
MmUuLmZjMWIxYzU0NjdmZCAxMDA2NDQKLS0tIGEveGVuL2FyY2gveDg2L21tL3AybS1wdC5jCisr
KyBiL3hlbi9hcmNoL3g4Ni9tbS9wMm0tcHQuYwpAQCAtNTk2LDYgKzU5Niw5IEBAIHAybV9wdF9z
ZXRfZW50cnkoc3RydWN0IHAybV9kb21haW4gKnAybSwgZ2ZuX3QgZ2ZuXywgbWZuX3QgbWZuLAog
ICAgIGlmICggIXN2ZSApCiAgICAgICAgIHJldHVybiAtRU9QTk9UU1VQUDsKIAorICAgIGlmICgg
Z2ZuID4+IChMNF9QQUdFVEFCTEVfU0hJRlQgKyBQQUdFVEFCTEVfT1JERVIgLSBQQUdFX1NISUZU
KSApCisgICAgICAgIHJldHVybiAtRUlOVkFMOworCiAgICAgaWYgKCB0Yl9pbml0X2RvbmUgKQog
ICAgIHsKICAgICAgICAgc3RydWN0IHsK

--=separator--

