Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12FA606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=f0UHQdyi
Received: from list by lists.xenproject.org with outflank-mailman.1531780.1714278 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRFt-0002Gg-Jk; Tue, 15 Dec 2026 12:03:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531780.1714278; Tue, 15 Dec 2026 12:03:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRFt-0002Fr-EA; Tue, 15 Dec 2026 12:03:41 +0000
Received: by outflank-mailman (input) for mailman id 1531780;
 Tue, 15 Dec 2026 12:03:39 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xdRFr-000296-4M; Tue, 15 Dec 2026 12:03:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRFq-003Ine-Gn; Tue, 15 Dec 2026 13:03:38 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b212c94-8faa-0a2a0a5109dd-0a2a45059aa4-26
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:38 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b212c99-4cb1-0a2a45050019-6882d725bfd0-3
 for <multiple-recipients>; Tue, 15 Dec 2026 13:03:38 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFm-0000000GZJu-2bkr;
 Tue, 15 Dec 2026 12:03:34 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xdRFm-0000000CiN3-2Py7;
 Tue, 15 Dec 2026 12:03:34 +0000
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
	bh=t5cuyOJN5yBJr9UffL851ukREcOcQfqCEwoseU/zNwo=; b=f0UHQdyiGLfa28nRgncEBainoQ
	vdbtEW94B1QN1Pdg4ZEmEjkrW09XQXFNZANv0IWvjWA9NdyXzxEf2m7PZexEmpTyW7vhKDDW1qsiL
	TsHOcgQPEf9zr1OTgCh4QxdHyF9a11Rqo3ilMaMDgOC2/yLHC5p4//7sHPBJbAwvMxy4=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 536 v2 (CVE-2026-119784) - init-dom0less:
 Xenstore entries written with wrong permissions
Message-Id: <E1xdRFm-0000000CiN3-2Py7@xenbits.xenproject.org>
Date: Tue, 15 Dec 2026 12:03:34 +0000
X-purgate-ID: tlsNG-c201ff/1797336218-F58AE2A1-BB42C229/0/0
X-purgate-type: clean
X-purgate-size: 13082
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

           Xen Security Advisory CVE-2026-119784 / XSA-536
                              version 2

    init-dom0less: Xenstore entries written with wrong permissions

UPDATES IN VERSION 2
====================

Public release.

ISSUE DESCRIPTION
=================

The init-dom0less helper is used to write Xenstore entries related to
domUs which have been started via the dom0less feature at system boot
directly by the hypervisor.

The Xenstore entries beneath the /local/domain path are all written
with the respective domain as the owner, resulting in those entries
being writable by the domUs owning them.  When a domain is created via
Xen tools, those entries will partially be owned by dom0, in order to
avoid the domUs being able to modify them.

The wrong permissions enable the domUs to modify entries which the Xen
tools rely on to be correct, e.g. the /local/domain/<domid>/name entry,
which is used by Xen tools to translate a domain name into a domid.

IMPACT
======

A domU started via the dom0less feature is able to make other domains
unmanageable via normal administration commands, or to gain access to
resources (e.g. disks) of other domains.

VULNERABLE SYSTEMS
==================

All Xen systems with version 4.17 or newer using the dom0less feature
to start domains are vulnerable.  Systems with Xen 4.16 or older are
not vulnerable.

Only Arm systems are vulnerable, as the dom0less feature is available
on Arm only.  x86 systems are not vulnerable.

MITIGATION
==========

There is no mitigation available.

CREDITS
=======

This issue was discovered by Roger Pau Monné of AMD.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa536.patch           xen-unstable - Xen 4.17

$ sha256sum xsa536*
a438cd86463a95308891602856bae07f0b1cd84deae441c9ade3296beefe1817  xsa536.patch
$

DEPLOYMENT DURING EMBARGO
=========================

Deployment of patches or mitigations is NOT permitted (except where
all the affected systems and VMs are administered and used only by
organisations which are members of the Xen Project Security Issues
Predisclosure List).  Specifically, deployment on public cloud systems
is NOT permitted.

This is because the patch is causing a guest visible change.

Deployment is permitted only AFTER the embargo ends.


(Note: this during-embargo deployment notice is retained in
post-embargo publicly released Xen Project advisories, even though it
is then no longer applicable.  This is to enable the community to have
oversight of the Xen Project Security Team's decisionmaking.)

For more information about permissible uses of embargoed information,
consult the Xen Project community's agreed Security Policy:
  http://www.xenproject.org/security-policy.html
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmshLGkMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZ7ggH/1Ap598yO5D4EKstg/lv5Y+NAq+BUIsoJ8kd/sLv
BBr9x5QLC67K8SRimhtBIjqo309U/mIbmiOuDtMR+c2uQqKNb4oxYv+jbnZo9DQZ
KjtSNiN10W3x8KLn0gHd8FBpTmCi8ieSw7Axq8WJ3cLaPgg5kTPJg9G6emsMQRVs
v48cYbPBaIkVgWO+q3H4RzzYlKlHrHudS6OO2ADXBxijiCUbQwJ3CvJUQdAIQcbj
/VAORPBoEUpf8xftTTXqhI/G8JAvqej51ZPC80GddOF+0mfj10K0HiaXnd8Xh1af
+eP+yDG1jT9qK8aosy26B+eYOb4aMIn3crYIlJjDbvJE9A0=
=ensH
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa536.patch"
Content-Disposition: attachment; filename="xsa536.patch"
Content-Transfer-Encoding: base64

RnJvbTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPgpEYXRlOiBUaHUsIDI2IE5vdiAy
MDI2IDE3OjI2OjI5ICswMTAwClN1YmplY3Q6IHRvb2xzL2luaXQtZG9tMGxlc3M6IGZpeCBvd25l
cnMgb2YgWGVuc3RvcmUgZW50cmllcwpNSU1FLVZlcnNpb246IDEuMApDb250ZW50LVR5cGU6IHRl
eHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdAoK
VG9kYXkgaW5pdC1kb20wbGVzcyB3aWxsIGNyZWF0ZSBhbGwgWGVuc3RvcmUgZW50cmllcyBiZWxv
dwovbG9jYWwvZG9tYWluLzxkb21pZD4gd2l0aCB0aGUgcmVzcGVjdGl2ZSBkb21pZCBhcyBvd25l
ci4gVGhpcyBpcyBhCnByb2JsZW0sIGFzIHRoZSBkb21haW4gY2FuIGp1c3QgbW9kaWZ5IHRob3Nl
IFhlbnN0b3JlIGVudHJpZXMsCnJlc3VsdGluZyBpbiBwb3RlbnRpYWwgaW5jb25zaXN0ZW5jaWVz
IHdpdGggdGhlIFhlbiB0b29scy4KClVzZSB0aGUgc2FtZSBwZXJtaXNzaW9ucyBhcyBsaWJ4bCB3
b3VsZCBoYXZlIGRvbmUuCgpOb3RhYmx5LCB0aGlzIHByZXZlbnRzIHRoZSBndWVzdCBmcm9tIG1v
ZGlmeWluZyBpdHMgbmFtZSBhbmQgVVVJRAprZXlzLCB3aGljaCB3b3VsZCBpbnRlcmZlcmUgd2l0
aCB0aGUgbWFuYWdlYWJpbGl0eSBvZiB0aGlzIGFuZCBvdGhlcgpndWVzdHMgaW4gdGhlIHN5c3Rl
bS4KCkFsc28gZHJvcCB0aGUgdHJhaWxpbmcgIi8iIG9mIHRoZSBjcHUvPG4+L2F2YWlsYWJpbGl0
eSBub2RlLCBhcyB0aGlzCmlzIGFuIGlsbGVnYWwgcGF0aCB3aGljaCBpcyByZWplY3RlZCBieSBY
ZW5zdG9yZS4KClRoaXMgaXMgWFNBLTUzNiAvIENWRS0yMDI2LTExOTc4NC4KCkZpeGVzOiBlYzUz
ZTBjNGVhOTQgKCJ0b29sczogYWRkIGV4YW1wbGUgYXBwbGljYXRpb24gdG8gaW5pdGlhbGl6ZSBk
b20wbGVzcyBQViBkcml2ZXJzIikKUmVwb3J0ZWQtYnk6IFJvZ2VyIFBhdSBNb25uw6kgPHJvZ2Vy
LnBhdUBhbWQuY29tPgpTaWduZWQtb2ZmLWJ5OiBKdWVyZ2VuIEdyb3NzIDxqZ3Jvc3NAc3VzZS5j
b20+ClJldmlld2VkLWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29t
PgoKZGlmZiAtLWdpdCBhL3Rvb2xzL2hlbHBlcnMvaW5pdC1kb20wbGVzcy5jIGIvdG9vbHMvaGVs
cGVycy9pbml0LWRvbTBsZXNzLmMKaW5kZXggYTE4MmRjZTU2MzUzLi4wMmZjYzA0YjVjMTkgMTAw
NjQ0Ci0tLSBhL3Rvb2xzL2hlbHBlcnMvaW5pdC1kb20wbGVzcy5jCisrKyBiL3Rvb2xzL2hlbHBl
cnMvaW5pdC1kb20wbGVzcy5jCkBAIC01NywxOCArNTcsMjMgQEAgc3RhdGljIGludCBnZXRfeHNf
cGFnZShzdHJ1Y3QgeGNfaW50ZXJmYWNlX2NvcmUgKnhjaCwgbGlieGxfZG9taW5mbyAqaW5mbywK
ICAgICByZXR1cm4gMDsKIH0KIAotc3RhdGljIGJvb2wgZG9feHNfd3JpdGVfZG9tKHN0cnVjdCB4
c19oYW5kbGUgKnhzaCwgeHNfdHJhbnNhY3Rpb25fdCB0LAotICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGRvbWlkX3QgZG9taWQsIGNoYXIgKnBhdGgsIGNoYXIgKnZhbCkKK3N0YXRpYyBib29s
IGRvX3hzX3dyaXRlX2RvbXgoc3RydWN0IHhzX2hhbmRsZSAqeHNoLCB4c190cmFuc2FjdGlvbl90
IHQsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRvbWlkX3QgZG9taWQsIGNoYXIgKnBh
dGgsIGNoYXIgKnZhbCwgYm9vbCBkb20wKQogewogICAgIGNoYXIgZnVsbF9wYXRoW1NUUl9NQVhf
TEVOR1RIXTsKICAgICBzdHJ1Y3QgeHNfcGVybWlzc2lvbnMgcGVybXNbMl07CiAgICAgaW50IHJj
OwogCi0gICAgcGVybXNbMF0uaWQgPSBkb21pZDsKICAgICBwZXJtc1swXS5wZXJtcyA9IFhTX1BF
Uk1fTk9ORTsKLSAgICBwZXJtc1sxXS5pZCA9IDA7CiAgICAgcGVybXNbMV0ucGVybXMgPSBYU19Q
RVJNX1JFQUQ7CiAKKyAgICBpZiAoZG9tMCkgeworICAgICAgICBwZXJtc1swXS5pZCA9IDA7Cisg
ICAgICAgIHBlcm1zWzFdLmlkID0gZG9taWQ7CisgICAgfSBlbHNlIHsKKyAgICAgICAgcGVybXNb
MF0uaWQgPSBkb21pZDsKKyAgICAgICAgcGVybXNbMV0uaWQgPSAwOworICAgIH0KICAgICByYyA9
IHNucHJpbnRmKGZ1bGxfcGF0aCwgU1RSX01BWF9MRU5HVEgsCiAgICAgICAgICAgICAgICAgICAi
L2xvY2FsL2RvbWFpbi8ldS8lcyIsIGRvbWlkLCBwYXRoKTsKICAgICBpZiAocmMgPCAwIHx8IHJj
ID49IFNUUl9NQVhfTEVOR1RIKQpAQCAtNzgsNiArODMsMTggQEAgc3RhdGljIGJvb2wgZG9feHNf
d3JpdGVfZG9tKHN0cnVjdCB4c19oYW5kbGUgKnhzaCwgeHNfdHJhbnNhY3Rpb25fdCB0LAogICAg
IHJldHVybiB4c19zZXRfcGVybWlzc2lvbnMoeHNoLCB0LCBmdWxsX3BhdGgsIHBlcm1zLCAyKTsK
IH0KIAorc3RhdGljIGJvb2wgZG9feHNfd3JpdGVfZG9tKHN0cnVjdCB4c19oYW5kbGUgKnhzaCwg
eHNfdHJhbnNhY3Rpb25fdCB0LAorICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRvbWlkX3Qg
ZG9taWQsIGNoYXIgKnBhdGgsIGNoYXIgKnZhbCkKK3sKKyAgICByZXR1cm4gZG9feHNfd3JpdGVf
ZG9teCh4c2gsIHQsIGRvbWlkLCBwYXRoLCB2YWwsIGZhbHNlKTsKK30KKworc3RhdGljIGJvb2wg
ZG9feHNfd3JpdGVfZG9tMChzdHJ1Y3QgeHNfaGFuZGxlICp4c2gsIHhzX3RyYW5zYWN0aW9uX3Qg
dCwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZG9taWRfdCBkb21pZCwgY2hhciAqcGF0
aCwgY2hhciAqdmFsKQoreworICAgIHJldHVybiBkb194c193cml0ZV9kb214KHhzaCwgdCwgZG9t
aWQsIHBhdGgsIHZhbCwgdHJ1ZSk7Cit9CisKIHN0YXRpYyBib29sIGRvX3hzX3dyaXRlX2xpYnhs
KHN0cnVjdCB4c19oYW5kbGUgKnhzaCwgeHNfdHJhbnNhY3Rpb25fdCB0LAogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgZG9taWRfdCBkb21pZCwgY2hhciAqcGF0aCwgY2hhciAqdmFsKQog
ewpAQCAtMTc4LDI5ICsxOTUsMjkgQEAgc3RhdGljIGludCBjcmVhdGVfeGVuc3RvcmUoc3RydWN0
IHhzX2hhbmRsZSAqeHNoLAogICAgIGlmICghZG9feHNfd3JpdGVfdm0oeHNoLCB0LCB1dWlkLCAi
c3RhcnRfdGltZSIsIHN0YXJ0X3RpbWVfc3RyKSkgZ290byBlcnI7CiAKICAgICAvKiAvZG9tYWlu
ICovCi0gICAgaWYgKCFkb194c193cml0ZV9kb20oeHNoLCB0LCBkb21pZCwgInZtIiwgdm1fdmFs
X3N0cikpIGdvdG8gZXJyOwotICAgIGlmICghZG9feHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQs
ICJuYW1lIiwgZG9tX25hbWVfc3RyKSkgZ290byBlcnI7Ci0gICAgaWYgKCFkb194c193cml0ZV9k
b20oeHNoLCB0LCBkb21pZCwgImNwdSIsICIiKSkgZ290byBlcnI7CisgICAgaWYgKCFkb194c193
cml0ZV9kb20wKHhzaCwgdCwgZG9taWQsICJ2bSIsIHZtX3ZhbF9zdHIpKSBnb3RvIGVycjsKKyAg
ICBpZiAoIWRvX3hzX3dyaXRlX2RvbTAoeHNoLCB0LCBkb21pZCwgIm5hbWUiLCBkb21fbmFtZV9z
dHIpKSBnb3RvIGVycjsKKyAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbTAoeHNoLCB0LCBkb21pZCwg
ImNwdSIsICIiKSkgZ290byBlcnI7CiAgICAgZm9yIChpID0gMDsgaSA8IGluZm8tPnZjcHVfbWF4
X2lkOyBpKyspIHsKLSAgICAgICAgcmMgPSBzbnByaW50ZihjcHVfc3RyLCBTVFJfTUFYX0xFTkdU
SCwgImNwdS8ldS9hdmFpbGFiaWxpdHkvIiwgaSk7CisgICAgICAgIHJjID0gc25wcmludGYoY3B1
X3N0ciwgU1RSX01BWF9MRU5HVEgsICJjcHUvJXUvYXZhaWxhYmlsaXR5IiwgaSk7CiAgICAgICAg
IGlmIChyYyA8IDAgfHwgcmMgPj0gU1RSX01BWF9MRU5HVEgpCiAgICAgICAgICAgICBnb3RvIGVy
cjsKICAgICAgICAgcmMgPSAtRUlPOwotICAgICAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbSh4c2gs
IHQsIGRvbWlkLCBjcHVfc3RyLAotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAoaW5mby0+
Y3B1cG9vbCAmICgxIDw8IGkpKSA/ICJvbmxpbmUiIDogIm9mZmxpbmUiKSkKKyAgICAgICAgaWYg
KCFkb194c193cml0ZV9kb20wKHhzaCwgdCwgZG9taWQsIGNwdV9zdHIsCisgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAoaW5mby0+Y3B1cG9vbCAmICgxIDw8IGkpKSA/ICJvbmxpbmUiIDog
Im9mZmxpbmUiKSkKICAgICAgICAgICAgIGdvdG8gZXJyOwogICAgIH0KIAotICAgIGlmICghZG9f
eHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQsICJtZW1vcnkiLCAiIikpIGdvdG8gZXJyOwotICAg
IGlmICghZG9feHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQsICJtZW1vcnkvc3RhdGljLW1heCIs
IG1heF9tZW1rYl9zdHIpKSBnb3RvIGVycjsKLSAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbSh4c2gs
IHQsIGRvbWlkLCAibWVtb3J5L3RhcmdldCIsIHRhcmdldF9tZW1rYl9zdHIpKSBnb3RvIGVycjsK
LSAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbSh4c2gsIHQsIGRvbWlkLCAibWVtb3J5L3ZpZGVvcmFt
IiwgIi0xIikpIGdvdG8gZXJyOworICAgIGlmICghZG9feHNfd3JpdGVfZG9tMCh4c2gsIHQsIGRv
bWlkLCAibWVtb3J5IiwgIiIpKSBnb3RvIGVycjsKKyAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbTAo
eHNoLCB0LCBkb21pZCwgIm1lbW9yeS9zdGF0aWMtbWF4IiwgbWF4X21lbWtiX3N0cikpIGdvdG8g
ZXJyOworICAgIGlmICghZG9feHNfd3JpdGVfZG9tMCh4c2gsIHQsIGRvbWlkLCAibWVtb3J5L3Rh
cmdldCIsIHRhcmdldF9tZW1rYl9zdHIpKSBnb3RvIGVycjsKKyAgICBpZiAoIWRvX3hzX3dyaXRl
X2RvbTAoeHNoLCB0LCBkb21pZCwgIm1lbW9yeS92aWRlb3JhbSIsICItMSIpKSBnb3RvIGVycjsK
IAotICAgIGlmICghZG9feHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQsICJkZXZpY2UiLCAiIikp
IGdvdG8gZXJyOwotICAgIGlmICghZG9feHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQsICJkZXZp
Y2Uvc3VzcGVuZCIsICIiKSkgZ290byBlcnI7CisgICAgaWYgKCFkb194c193cml0ZV9kb20wKHhz
aCwgdCwgZG9taWQsICJkZXZpY2UiLCAiIikpIGdvdG8gZXJyOworICAgIGlmICghZG9feHNfd3Jp
dGVfZG9tMCh4c2gsIHQsIGRvbWlkLCAiZGV2aWNlL3N1c3BlbmQiLCAiIikpIGdvdG8gZXJyOwog
ICAgIGlmICghZG9feHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQsICJkZXZpY2Uvc3VzcGVuZC9l
dmVudC1jaGFubmVsIiwgIiIpKSBnb3RvIGVycjsKIAotICAgIGlmICghZG9feHNfd3JpdGVfZG9t
KHhzaCwgdCwgZG9taWQsICJjb250cm9sIiwgIiIpKSBnb3RvIGVycjsKKyAgICBpZiAoIWRvX3hz
X3dyaXRlX2RvbTAoeHNoLCB0LCBkb21pZCwgImNvbnRyb2wiLCAiIikpIGdvdG8gZXJyOwogICAg
IGlmICghZG9feHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQsICJjb250cm9sL3NodXRkb3duIiwg
IiIpKSBnb3RvIGVycjsKICAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbSh4c2gsIHQsIGRvbWlkLCAi
Y29udHJvbC9mZWF0dXJlLXBvd2Vyb2ZmIiwgIjEiKSkgZ290byBlcnI7CiAgICAgaWYgKCFkb194
c193cml0ZV9kb20oeHNoLCB0LCBkb21pZCwgImNvbnRyb2wvZmVhdHVyZS1yZWJvb3QiLCAiMSIp
KSBnb3RvIGVycjsKQEAgLTIwOSwxNCArMjI2LDE0IEBAIHN0YXRpYyBpbnQgY3JlYXRlX3hlbnN0
b3JlKHN0cnVjdCB4c19oYW5kbGUgKnhzaCwKICAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbSh4c2gs
IHQsIGRvbWlkLCAiY29udHJvbC9wbGF0Zm9ybS1mZWF0dXJlLW11bHRpcHJvY2Vzc29yLXN1c3Bl
bmQiLCAiMSIpKSBnb3RvIGVycjsKICAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbSh4c2gsIHQsIGRv
bWlkLCAiY29udHJvbC9wbGF0Zm9ybS1mZWF0dXJlLXhzX3Jlc2V0X3dhdGNoZXMiLCAiMSIpKSBn
b3RvIGVycjsKIAotICAgIGlmICghZG9feHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQsICJkb21p
ZCIsIGlkX3N0cikpIGdvdG8gZXJyOworICAgIGlmICghZG9feHNfd3JpdGVfZG9tMCh4c2gsIHQs
IGRvbWlkLCAiZG9taWQiLCBpZF9zdHIpKSBnb3RvIGVycjsKICAgICBpZiAoIWRvX3hzX3dyaXRl
X2RvbSh4c2gsIHQsIGRvbWlkLCAiZGF0YSIsICIiKSkgZ290byBlcnI7CiAgICAgaWYgKCFkb194
c193cml0ZV9kb20oeHNoLCB0LCBkb21pZCwgImRyaXZlcnMiLCAiIikpIGdvdG8gZXJyOwogICAg
IGlmICghZG9feHNfd3JpdGVfZG9tKHhzaCwgdCwgZG9taWQsICJmZWF0dXJlIiwgIiIpKSBnb3Rv
IGVycjsKICAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbSh4c2gsIHQsIGRvbWlkLCAiYXR0ciIsICIi
KSkgZ290byBlcnI7CiAKLSAgICBpZiAoIWRvX3hzX3dyaXRlX2RvbSh4c2gsIHQsIGRvbWlkLCAi
c3RvcmUvcG9ydCIsIHhlbnN0b3JlX3BvcnRfc3RyKSkgZ290byBlcnI7Ci0gICAgaWYgKCFkb194
c193cml0ZV9kb20oeHNoLCB0LCBkb21pZCwgInN0b3JlL3JpbmctcmVmIiwgcmluZ19yZWZfc3Ry
KSkgZ290byBlcnI7CisgICAgaWYgKCFkb194c193cml0ZV9kb20wKHhzaCwgdCwgZG9taWQsICJz
dG9yZS9wb3J0IiwgeGVuc3RvcmVfcG9ydF9zdHIpKSBnb3RvIGVycjsKKyAgICBpZiAoIWRvX3hz
X3dyaXRlX2RvbTAoeHNoLCB0LCBkb21pZCwgInN0b3JlL3JpbmctcmVmIiwgcmluZ19yZWZfc3Ry
KSkgZ290byBlcnI7CiAKICAgICBpZiAoIWRvX3hzX3dyaXRlX2xpYnhsKHhzaCwgdCwgZG9taWQs
ICJ0eXBlIiwgInB2aCIpKSBnb3RvIGVycjsKICAgICBpZiAoIWRvX3hzX3dyaXRlX2xpYnhsKHhz
aCwgdCwgZG9taWQsICJkbS12ZXJzaW9uIiwgInFlbXVfeGVuIikpIGdvdG8gZXJyOwo=

--=separator--

