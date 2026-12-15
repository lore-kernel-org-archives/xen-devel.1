Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFD8606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=GdwEj6iv
Received: from list by lists.xenproject.org with outflank-mailman.1531804.1714377 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRG9-000531-GE; Tue, 15 Dec 2026 12:03:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531804.1714377; Tue, 15 Dec 2026 12:03:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRG7-0004wI-Il; Tue, 15 Dec 2026 12:03:55 +0000
Received: by outflank-mailman (input) for mailman id 1531804;
 Tue, 15 Dec 2026 12:03:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xdRG2-00044Q-6a; Tue, 15 Dec 2026 12:03:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRG1-000TQ2-IH; Tue, 15 Dec 2026 13:03:49 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b212ca4-8faa-0a2a0a5109dd-0a2a4504e1a6-8
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:49 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b212ca3-b57f-0a2a45040019-6882d725b510-3
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:49 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFx-0000000GZLH-2rfl;
 Tue, 15 Dec 2026 12:03:45 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFx-0000000CiXc-2hTd;
 Tue, 15 Dec 2026 12:03:45 +0000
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
	bh=SUbvr9m77kv2rW+0V7NWZqxYLW4j21+4VG4jmPmBE+g=; b=GdwEj6ivGP6YC55iXVnTDDjxv4
	smi6+L4pF1sFx333+4UJ1FMsHM5+4abR3MwhkRDOOjmqlpc1UBSqxmoiKid7q8SBLf72bMsX0tyPm
	kWu27u6d7eEFSY4c+qFmo6PRc/xJXydAoPh0tcfgLyLoLq/kJd1qOHtRf4tzUokwpHqQ=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 539 v2 (CVE-2026-119788) - libxl: OoB write
 in libxl__ms_vm_genid_set()
Message-Id: <E1xdRFx-0000000CiXc-2hTd@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:45 +0000
X-purgate-ID: tlsNG-ebf023/1797336229-50CDFB50-18EC86FB/0/0
X-purgate-type: clean
X-purgate-size: 6462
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

           Xen Security Advisory CVE-2026-119788 / XSA-539
                              version 2

             libxl: OoB write in libxl__ms_vm_genid_set()

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

The VM Generation ID lives at a fixed position in guest memory chosen by
hvmloader, but the HVM_PARAM which hvmloader uses to communicates the
location to the toolstack is generally writable by the guest kernel.

When libxl comes to update the Generation ID, it maps only a single page
of guest RAM, without checking whether the ID crosses a page boundary.

IMPACT
======

A malicious guest kernel can cause libxl to write up to 15 bytes
out-of-bounds.  libxl typically runs as a root process in dom0.

VULNERABLE SYSTEMS
==================

Xen version 4.5 and onward are vulnerable.  Xen versions 4.4 and older
are not vulnerable.

Only guests configured with VM Generation IDs can leverage the
vulnerability.  Libxl limits this to x86 HVM guests only.

For the xl toolstack, `ms_vm_genid="generate"` must be specified in
guest configuration file to enable VM Generation ID support.  Guests
without this configuration cannot leverage the vulnerability.

MITIGATION
==========

There are no mitigations.

CREDITS
=======

This issue was discovered by 0 <1350430676@qq.com>.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa539.patch           xen-unstable - Xen 4.17.x

$ sha256sum xsa539*
b40bd78e77c7638b6698255462be00ad21057a98061e7fc74baa1cef7230936a  xsa539.patch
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
b3JnAAoJEIP+FMlX6CvZpLoH/jko+Lk94YkqVagu1zMe941azPxRVbuMZePdlSlh
HK+u/GP9y8JWEkmlYHP5k1mQN7jt6XUMsxxEeppG85M55dOR6OKVAzrnpA0mKv9i
VOhLT5+5c+Mon+pAR/0dDthk+72bZR3PDIZU+KP78JwCUdzs+2GzmsvXA0tt5TJ2
GA7edC0vYvWQ+5hHCkwVutTFfsGb35ovxKI6IizylUMf11Hr1qpy63MZQjQIZj+t
zPt9DaP6b0XECy42waxb0TaEgdcpmFXb13cHm5p7khAP913JnI3uE1ZaQMV2BRDz
s9J2FTF4QSkEQcinst5LR7u1jj6sWRMRM3jriDL115DteVM=
=mG6L
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa539.patch"
Content-Disposition: attachment; filename="xsa539.patch"
Content-Transfer-Encoding: base64

RnJvbTogQW5kcmV3IENvb3BlciA8YW5kcmV3LmNvb3BlcjNAY2l0cml4LmNvbT4KRGF0ZTogRnJp
LCAyNyBOb3YgMjAyNiAxMDowMjo1MyArMDAwMApTdWJqZWN0OiB0b29scy9saWJ4bDogTWFwIHRo
ZSBHZW5lcmF0aW9uIElEIGZ1bGx5IGlmIGl0IGNyb3NzZXMgYSBwYWdlCiBib3VuZGFyeQoKVGhl
IEdlbmVyYXRpb24gSUQgaXMgYSAxNiBieXRlIG9iamVjdCBhdCBhIGd1ZXN0IGNob3NlbiBhZGRy
ZXNzLgoKTGlieGwgb25seSBtYXBzIGEgc2luZ2xlIHBhZ2UgaW4gb3JkZXIgdG8gdXBkYXRlIHRo
ZSBHZW5lcmF0aW9uIElELiAgSWYgdGhlIElECmNyb3NzZXMgYSBwYWdlIGJvdW5kYXJ5LCBsaWJ4
bCB3aWxsIHdyaXRlIHBhcnRpYWxseSBiZXlvbmQgdGhlIGVuZCBvZiB0aGUKbWFwcGluZy4KClRo
aXMgaXMgWFNBLTUzOSAvIENWRS0yMDI2LTExOTc4OC4KCkZpeGVzOiBiZmEzM2FmYTUyZjQgKCJs
aWJ4bDogYWxsb3cgYSBnZW5lcmF0aW9uIElEIHRvIGJlIHNwZWNpZmllZCBhdCBkb21haW4gY3Jl
YXRpb24iKQpSZXBvcnRlZC1ieTogMCA8MTM1MDQzMDY3NkBxcS5jb20+ClNpZ25lZC1vZmYtYnk6
IEFuZHJldyBDb29wZXIgPGFuZHJldy5jb29wZXIzQGNpdHJpeC5jb20+ClJldmlld2VkLWJ5OiBK
dWVyZ2VuIEdyb3NzIDxqZ3Jvc3NAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBKYW4gQmV1bGljaCA8
amJldWxpY2hAc3VzZS5jb20+CgpkaWZmIC0tZ2l0IGEvdG9vbHMvbGlicy9saWdodC9saWJ4bF9n
ZW5pZC5jIGIvdG9vbHMvbGlicy9saWdodC9saWJ4bF9nZW5pZC5jCmluZGV4IDdmNTIzNTZjNjA1
Mi4uNGNmMjQyODA3NGRjIDEwMDY0NAotLS0gYS90b29scy9saWJzL2xpZ2h0L2xpYnhsX2dlbmlk
LmMKKysrIGIvdG9vbHMvbGlicy9saWdodC9saWJ4bF9nZW5pZC5jCkBAIC04OCwxNyArODgsMjMg
QEAgaW50IGxpYnhsX19tc192bV9nZW5pZF9zZXQobGlieGxfX2djICpnYywgdWludDMyX3QgZG9t
aWQsCiAgICAgICovCiAgICAgeGNfaHZtX3BhcmFtX2dldChjdHgtPnhjaCwgZG9taWQsIEhWTV9Q
QVJBTV9WTV9HRU5FUkFUSU9OX0lEX0FERFIsICZwYWRkcik7CiAgICAgaWYgKHBhZGRyKSB7Cisg
ICAgICAgIHVuc2lnbmVkIGludCBvZmZzZXQgPSBwYWRkciAmIH5YQ19QQUdFX01BU0s7CisgICAg
ICAgIHNpemVfdCBzaXplID0gWENfUEFHRV9TSVpFOwogICAgICAgICB2b2lkICp2YWRkcjsKIAot
ICAgICAgICB2YWRkciA9IHhjX21hcF9mb3JlaWduX3JhbmdlKGN0eC0+eGNoLCBkb21pZCwgWENf
UEFHRV9TSVpFLAorICAgICAgICAvKiBEb2VzIHRoZSBHZW5lcmF0aW9uIElEIGNyb3NzIGEgcGFn
ZSBib3VuZGFyeT8gKi8KKyAgICAgICAgaWYgKG9mZnNldCArIHNpemVvZihnZW5pZCkgPiBYQ19Q
QUdFX1NJWkUpCisgICAgICAgICAgICBzaXplICs9IFhDX1BBR0VfU0laRTsKKworICAgICAgICB2
YWRkciA9IHhjX21hcF9mb3JlaWduX3JhbmdlKGN0eC0+eGNoLCBkb21pZCwgc2l6ZSwKICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBQUk9UX1JFQUQgfCBQUk9UX1dSSVRFLAog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBhZGRyID4+IFhDX1BBR0VfU0hJ
RlQpOwogICAgICAgICBpZiAodmFkZHIgPT0gTlVMTCkgewogICAgICAgICAgICAgcmMgPSBFUlJP
Ul9GQUlMOwogICAgICAgICAgICAgZ290byBvdXQ7CiAgICAgICAgIH0KLSAgICAgICAgbWVtY3B5
KHZhZGRyICsgKHBhZGRyICYgflhDX1BBR0VfTUFTSyksIGdlbmlkLCAyICogc2l6ZW9mKCpnZW5p
ZCkpOwotICAgICAgICBtdW5tYXAodmFkZHIsIFhDX1BBR0VfU0laRSk7CisgICAgICAgIG1lbWNw
eSh2YWRkciArIG9mZnNldCwgZ2VuaWQsIHNpemVvZihnZW5pZCkpOworICAgICAgICBtdW5tYXAo
dmFkZHIsIHNpemUpOwogCiAgICAgICAgIC8qCiAgICAgICAgICAqIFRoZSBzcGVjIHJlcXVpcmVz
IGFuIEFDUEkgTm90aWZ5IGV2ZW50IGlzIGluamVjdGVkIGludG8gdGhlCg==

--=separator--

