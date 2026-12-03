Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D231B606A32F
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:21:18 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1513004.1704776 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEEY-0004tU-TO; Thu, 03 Dec 2026 21:20:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513004.1704776; Thu, 03 Dec 2026 21:20:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEEY-0004sz-NV; Thu, 03 Dec 2026 21:20:54 +0000
Received: by outflank-mailman (input) for mailman id 1513004;
 Thu, 03 Dec 2026 21:20:53 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xZEEX-0004oP-35; Thu, 03 Dec 2026 21:20:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZEEW-00FI7G-Fd; Thu, 03 Dec 2026 22:20:52 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b11dd33-e002-0a2a0a5209dd-0a2a4501dbe0-2
 for <multiple-recipients>; Thu, 03 Dec 2026 22:20:52 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b11dd32-5bcc-0a2a45010019-6882d725d23c-3
 for <multiple-recipients>; Thu, 03 Dec 2026 22:20:52 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xZEES-000000091cm-0Vuu; Thu, 03 Dec 2026 21:20:48 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xZEES-0000000CqW3-0GNJ; Thu, 03 Dec 2026 21:20:48 +0000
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
Subject: Xen Security Advisory 542 v1 (CVE-2026-142563) - x86: VCVTPS2PH
 used by a guest to crash Xen
Message-Id: <E1xZEES-0000000CqW3-0GNJ@xenbits.xenproject.org>
Date: Thu, 03 Dec 2026 21:20:48 +0000
X-purgate-ID: tlsNG-d62444/1796332852-4C7545FD-4C927612/0/0
X-purgate-type: clean
X-purgate-size: 7755
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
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

           Xen Security Advisory CVE-2026-142563 / XSA-542

              x86: VCVTPS2PH used by a guest to crash Xen

ISSUE DESCRIPTION
=================

The emulation of VCVTPS2PH failed to set up suitable exception handling.
As a result, Xen may crash with an unhandled exception.

IMPACT
======

A malicious guest may be able to crash Xen, causing Denial of Service
(DoS) affecting the entire host.

VULNERABLE SYSTEMS
==================

Xen versions 4.11 and later are vulnerable.  Xen versions 4.10 and
earlier are not vulnerable.

Only x86 systems are affected.  Arm systems are not affected.

MITIGATION
==========

There is no known mitigation.

CREDITS
=======

This issue was discovered by an automated scan run by AMD.

RESOLUTION
==========

Applying the attached patch resolves this issue.

Note that patches for released versions are generally prepared to
apply to the stable branches, and may not apply cleanly to the most
recent release tarball.  Downstreams are encouraged to update to the
tip of the stable branch before applying these patches.

xsa542.patch           xen-unstable
xsa542-4.22.patch      Xen 4.22.x - Xen 4.18.x
xsa542-4.17.patch      Xen 4.17.x

$ sha256sum xsa542*
b42749398880642566f2854e0d12af136fd45bd5d81dfca249b6bbb2ed9c5871  xsa542.patch
ff8577d7176f8df4e77792d1def09294b97339b846d13e3e93d4cc189f9c14e5  xsa542-4.17.patch
67338c34663d224cf3aa6dc78b404f9cc63d76717e6d7db5c4898b4616a6b7ee  xsa542-4.22.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

The issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsR3RkMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZZhcH/3uTTnps1Vyz9sFBFoa1fqad9O74Vk3EY9jR7GYe
1i+UmnGlXtMKEl4g0u57+eBDr4llcfQFgBhHiR7L694BepMu5zBiQKW7VMhwMuGd
BVhVX9lrNK3WSDavFOAjyOSqhvoWKo7YTVhcjgznRarj4S2gt+JZwfy5L2oBkJ3q
IPybMNeQdDHhBoeVOYNWTSAIOsFKzFlu5uBHNWTpTMtfPzbOudIlMEiT2jjmhKpC
Ttv1Z+x5CwTCWV7shvs7SAJNuzpe9ZZoH8JVoE4b6ivEA2fPIi9UacKjODHJZBb2
+MnIrOksudkQ7SWa5z917Pmxx7b8ZdN3TkLo1MvL5W58DFo=
=p9E/
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa542.patch"
Content-Disposition: attachment; filename="xsa542.patch"
Content-Transfer-Encoding: base64

RnJvbTogSmFuIEJldWxpY2ggPGpiZXVsaWNoQHN1c2UuY29tPgpTdWJqZWN0OiB4ODZlbXVsOiBh
ZGQgZ2V0X2ZwdSgpIHRvIFZDVlRQUzJQSCBoYW5kbGluZwoKTGlrZSBhbGwgb3RoZXIgU0lNRCBp
bnNucyBiZWluZyBlbXVsYXRlZCwgd2Ugb2YgY291cnNlIG5lZWQgdG8gaW52b2tlCmdldF9mcHUo
KSBpbiBhY2NvcmRhbmNlIHdpdGggdGhlIGV4dGVuZGVkIHN0YXRlcyBpbiB1c2UuCgpUaGlzIGlz
IENWRS0yMDI2LTE0MjU2MyAvIFhTQS01NDIuCgpGaXhlczogMGFmMGU3NjQ4NTI2ICgieDg2ZW11
bDogc3VwcG9ydCBGMTZDIGluc25zIikKRml4ZXM6IDQwMzdhNjJlZjkzZSAoIng4NmVtdWw6IHN1
cHBvcnQgQVZYNTEyRiBmbG9hdGluZy1wb2ludCBjb252ZXJzaW9uIGluc25zIikKUmVwb3J0ZWQt
Ynk6IE1hcmVrIE1hcmN6eWtvd3NraS1Hw7NyZWNraSA8bWFybWFyZWtAaW52aXNpYmxldGhpbmdz
bGFiLmNvbT4KUmVwb3J0ZWQtYnk6IFJvZ2VyIFBhdSBNb25uw6kgPHJvZ2VyLnBhdUBhbWQuY29t
PgpTaWduZWQtb2ZmLWJ5OiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+ClJldmlld2Vk
LWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29tPgoKLS0tIGEveGVu
L2FyY2gveDg2L3g4Nl9lbXVsYXRlL3g4Nl9lbXVsYXRlLmMKKysrIGIveGVuL2FyY2gveDg2L3g4
Nl9lbXVsYXRlL3g4Nl9lbXVsYXRlLmMKQEAgLTczNjgsMTIgKzczNjgsMTQgQEAgeDg2X2VtdWxh
dGUoCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgWDg2X0VYQ19VRCk7CiAgICAg
ICAgICAgICB2Y3B1X211c3RfaGF2ZShhdng1MTJmKTsKICAgICAgICAgICAgIGF2eDUxMl92bGVu
X2NoZWNrKGZhbHNlKTsKKyAgICAgICAgICAgIGdldF9mcHUoWDg2RU1VTF9GUFVfem1tKTsKICAg
ICAgICAgICAgIG9wYyA9IGluaXRfZXZleChzdHViKTsKICAgICAgICAgfQogICAgICAgICBlbHNl
CiAgICAgICAgIHsKICAgICAgICAgICAgIGdlbmVyYXRlX2V4Y2VwdGlvbl9pZih2ZXgudyB8fCB2
ZXgucmVnICE9IDB4ZiwgWDg2X0VYQ19VRCk7CiAgICAgICAgICAgICB2Y3B1X211c3RfaGF2ZShm
MTZjKTsKKyAgICAgICAgICAgIGdldF9mcHUoWDg2RU1VTF9GUFVfeW1tKTsKICAgICAgICAgICAg
IG9wYyA9IGluaXRfcHJlZml4ZXMoc3R1Yik7CiAgICAgICAgIH0KIAo=

--=separator
Content-Type: application/octet-stream; name="xsa542-4.17.patch"
Content-Disposition: attachment; filename="xsa542-4.17.patch"
Content-Transfer-Encoding: base64

RnJvbTogSmFuIEJldWxpY2ggPGpiZXVsaWNoQHN1c2UuY29tPgpTdWJqZWN0OiB4ODZlbXVsOiBh
ZGQgZ2V0X2ZwdSgpIHRvIFZDVlRQUzJQSCBoYW5kbGluZwoKTGlrZSBhbGwgb3RoZXIgU0lNRCBp
bnNucyBiZWluZyBlbXVsYXRlZCwgd2Ugb2YgY291cnNlIG5lZWQgdG8gaW52b2tlCmdldF9mcHUo
KSBpbiBhY2NvcmRhbmNlIHdpdGggdGhlIGV4dGVuZGVkIHN0YXRlcyBpbiB1c2UuCgpUaGlzIGlz
IENWRS0yMDI2LTE0MjU2MyAvIFhTQS01NDIuCgpGaXhlczogMGFmMGU3NjQ4NTI2ICgieDg2ZW11
bDogc3VwcG9ydCBGMTZDIGluc25zIikKRml4ZXM6IDQwMzdhNjJlZjkzZSAoIng4NmVtdWw6IHN1
cHBvcnQgQVZYNTEyRiBmbG9hdGluZy1wb2ludCBjb252ZXJzaW9uIGluc25zIikKUmVwb3J0ZWQt
Ynk6IE1hcmVrIE1hcmN6eWtvd3NraS1Hw7NyZWNraSA8bWFybWFyZWtAaW52aXNpYmxldGhpbmdz
bGFiLmNvbT4KUmVwb3J0ZWQtYnk6IFJvZ2VyIFBhdSBNb25uw6kgPHJvZ2VyLnBhdUBhbWQuY29t
PgpTaWduZWQtb2ZmLWJ5OiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+ClJldmlld2Vk
LWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29tPgoKLS0tIGEveGVu
L2FyY2gveDg2L3g4Nl9lbXVsYXRlL3g4Nl9lbXVsYXRlLmMKKysrIGIveGVuL2FyY2gveDg2L3g4
Nl9lbXVsYXRlL3g4Nl9lbXVsYXRlLmMKQEAgLTEwNzg3LDEyICsxMDc4NywxNCBAQCB4ODZfZW11
bGF0ZSgKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBFWENfVUQpOwogICAgICAg
ICAgICAgaG9zdF9hbmRfdmNwdV9tdXN0X2hhdmUoYXZ4NTEyZik7CiAgICAgICAgICAgICBhdng1
MTJfdmxlbl9jaGVjayhmYWxzZSk7CisgICAgICAgICAgICBnZXRfZnB1KFg4NkVNVUxfRlBVX3pt
bSk7CiAgICAgICAgICAgICBvcGMgPSBpbml0X2V2ZXgoc3R1Yik7CiAgICAgICAgIH0KICAgICAg
ICAgZWxzZQogICAgICAgICB7CiAgICAgICAgICAgICBnZW5lcmF0ZV9leGNlcHRpb25faWYodmV4
LncgfHwgdmV4LnJlZyAhPSAweGYsIEVYQ19VRCk7CiAgICAgICAgICAgICBob3N0X2FuZF92Y3B1
X211c3RfaGF2ZShmMTZjKTsKKyAgICAgICAgICAgIGdldF9mcHUoWDg2RU1VTF9GUFVfeW1tKTsK
ICAgICAgICAgICAgIG9wYyA9IGluaXRfcHJlZml4ZXMoc3R1Yik7CiAgICAgICAgIH0KIAo=

--=separator
Content-Type: application/octet-stream; name="xsa542-4.22.patch"
Content-Disposition: attachment; filename="xsa542-4.22.patch"
Content-Transfer-Encoding: base64

RnJvbTogSmFuIEJldWxpY2ggPGpiZXVsaWNoQHN1c2UuY29tPgpTdWJqZWN0OiB4ODZlbXVsOiBh
ZGQgZ2V0X2ZwdSgpIHRvIFZDVlRQUzJQSCBoYW5kbGluZwoKTGlrZSBhbGwgb3RoZXIgU0lNRCBp
bnNucyBiZWluZyBlbXVsYXRlZCwgd2Ugb2YgY291cnNlIG5lZWQgdG8gaW52b2tlCmdldF9mcHUo
KSBpbiBhY2NvcmRhbmNlIHdpdGggdGhlIGV4dGVuZGVkIHN0YXRlcyBpbiB1c2UuCgpUaGlzIGlz
IENWRS0yMDI2LTE0MjU2MyAvIFhTQS01NDIuCgpGaXhlczogMGFmMGU3NjQ4NTI2ICgieDg2ZW11
bDogc3VwcG9ydCBGMTZDIGluc25zIikKRml4ZXM6IDQwMzdhNjJlZjkzZSAoIng4NmVtdWw6IHN1
cHBvcnQgQVZYNTEyRiBmbG9hdGluZy1wb2ludCBjb252ZXJzaW9uIGluc25zIikKUmVwb3J0ZWQt
Ynk6IE1hcmVrIE1hcmN6eWtvd3NraS1Hw7NyZWNraSA8bWFybWFyZWtAaW52aXNpYmxldGhpbmdz
bGFiLmNvbT4KUmVwb3J0ZWQtYnk6IFJvZ2VyIFBhdSBNb25uw6kgPHJvZ2VyLnBhdUBhbWQuY29t
PgpTaWduZWQtb2ZmLWJ5OiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+ClJldmlld2Vk
LWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29tPgoKLS0tIGEveGVu
L2FyY2gveDg2L3g4Nl9lbXVsYXRlL3g4Nl9lbXVsYXRlLmMKKysrIGIveGVuL2FyY2gveDg2L3g4
Nl9lbXVsYXRlL3g4Nl9lbXVsYXRlLmMKQEAgLTczMDcsMTIgKzczMDcsMTQgQEAgeDg2X2VtdWxh
dGUoCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgWDg2X0VYQ19VRCk7CiAgICAg
ICAgICAgICBob3N0X2FuZF92Y3B1X211c3RfaGF2ZShhdng1MTJmKTsKICAgICAgICAgICAgIGF2
eDUxMl92bGVuX2NoZWNrKGZhbHNlKTsKKyAgICAgICAgICAgIGdldF9mcHUoWDg2RU1VTF9GUFVf
em1tKTsKICAgICAgICAgICAgIG9wYyA9IGluaXRfZXZleChzdHViKTsKICAgICAgICAgfQogICAg
ICAgICBlbHNlCiAgICAgICAgIHsKICAgICAgICAgICAgIGdlbmVyYXRlX2V4Y2VwdGlvbl9pZih2
ZXgudyB8fCB2ZXgucmVnICE9IDB4ZiwgWDg2X0VYQ19VRCk7CiAgICAgICAgICAgICBob3N0X2Fu
ZF92Y3B1X211c3RfaGF2ZShmMTZjKTsKKyAgICAgICAgICAgIGdldF9mcHUoWDg2RU1VTF9GUFVf
eW1tKTsKICAgICAgICAgICAgIG9wYyA9IGluaXRfcHJlZml4ZXMoc3R1Yik7CiAgICAgICAgIH0K
IAo=

--=separator--

