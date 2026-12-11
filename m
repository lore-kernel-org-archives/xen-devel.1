Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A103606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=5a/LLH6B
Received: from list by lists.xenproject.org with outflank-mailman.1524720.1710900 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7QV-0001Tr-Da; Fri, 11 Dec 2026 20:41:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524720.1710900; Fri, 11 Dec 2026 20:41:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7QV-0001TC-5w; Fri, 11 Dec 2026 20:41:11 +0000
Received: by outflank-mailman (input) for mailman id 1524720;
 Fri, 11 Dec 2026 20:41:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <security@xen.org>)
 id 1xc7QS-0001N7-Uj; Fri, 11 Dec 2026 20:41:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc7QS-006AvC-Be; Fri, 11 Dec 2026 21:41:08 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <security@xen.org>)
 id 6b1c5fd7-8faa-0a2a0a5109dd-0a2a4504ae3a-24
 for <multiple-recipients>; Fri, 11 Dec 2026 21:41:08 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <security@xen.org>)
 id 6b1c5fe3-b57f-0a2a45040019-6882d725bf76-3
 for <multiple-recipients>; Fri, 11 Dec 2026 21:41:08 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xc7QO-00000007vq2-2tcU;
 Fri, 11 Dec 2026 20:41:04 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <security@xen.org>) id 1xc7QO-00000004aSe-2gt5;
 Fri, 11 Dec 2026 20:41:04 +0000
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
	bh=AWpVoTGwKvlGQKSVUY7L6ftcYzEbLQ72sLz7FwDn+OM=; b=5a/LLH6BBT5D5JP8l5qCRpCj3M
	19kLUxLFKp86qU1oCKZAJUd9bb2qoVrGaX1AIEm4B7d8D3zUrcwtjwIWMh/w0VulYSDJ+jLUwC8u6
	Ai+ZVDocMhcMWMO3bUPTamW1esDYLabyqHxOcDSmgn0wdBfHtxhcx9q+8NwpyOUu/sEY=;
Content-Type: multipart/mixed; boundary="=separator"; charset="utf-8"
Content-Transfer-Encoding: binary
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: MIME-tools 5.515 (Entity 5.515)
To: xen-announce@lists.xen.org, xen-devel@lists.xen.org,
 xen-users@lists.xen.org, oss-security@lists.openwall.com
From: Xen.org security team <security@xen.org>
CC: Xen.org security team <security-team-members@xen.org>
Subject: Xen Security Advisory 550 v1 (CVE-2026-142567) - x86: Compat
 XENMEM_increase_reservation can hit BUG()
Message-Id: <E1xc7QO-00000004aSe-2gt5@xenbits.xenproject.org>
Date: Fri, 11 Dec 2026 20:41:04 +0000
X-purgate-ID: tlsNG-ebf023/1797021668-583C0B50-AEB785D8/0/0
X-purgate-type: clean
X-purgate-size: 7361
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

           Xen Security Advisory CVE-2026-142567 / XSA-550

         x86: Compat XENMEM_increase_reservation can hit BUG()

ISSUE DESCRIPTION
=================

Logic in compat_memory_op() takes the guest 32bit data format, converts
it to the 64bit format to pass to the native do_memory_op() hypercall,
then converts the results back to the guest's 32bit format.  One check
it makes is to confirm that no truncation has occurred.

Usage of the XENMEM_increase_reservation in 32bit HVM or PVH mode can
hit a stale check inside of Xen.

IMPACT
======

A buggy or malicious HVM or PVH guest can crash Xen, leading to a host
DoS.

VULNERABLE SYSTEMS
==================

Xen versions 4.9 and onwards are vulnerable.  Xen versions 4.8 and older
are not vulnerable.

Only x86 systems are vulnerable.  Arm systems are not vulnerable.

Only HVM and PVH guests can leverage the vulnerability.

MITIGATION
==========

There are no mitigations.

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

xsa550.patch           xen-unstable - Xen 4.17.x

$ sha256sum xsa550*
c1b738351cc326f203c0b0b12a228df715b7899ea0d580f70d3e48e57067b3bb  xsa550.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

The issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmscX6QMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZLbMH/2NTiZykkGYj1KK6+cJZyA0C33gETcSl8u2xu3Pd
BHVkbxXw5kQnw1h0tGu69PI2VgCWCFKLfn22neIUo7mVPsQhB+GbcNo3twbI3OMx
mrtMyO1Ybf5+zv4JaQ3F5yV2/IleJPq4VDE1/QrEJSkJg9G8Pc3dYunQOlfsJ9yc
MHOnzmVPj8fRMDvCXyl4n9qHyYexhxzMEeqOTDgFFg5LZb4DonIdGKUHaRXnmLrF
afA+MYZ5bs99X6VgrIV/YBXMX+zrVvXWBIIf4wGn+JjLk5Knv92te9xBJl4V1T6X
KVuQvhZcgimKqFytDXZKcP4tVkuYgUDzew2t4xd5y+SOJYI=
=xCdX
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa550.patch"
Content-Disposition: attachment; filename="xsa550.patch"
Content-Transfer-Encoding: base64

RnJvbSAzY2E4NTE1Y2MxNTdlODEyZGI5NGI0Njg5MWRiZTI4MGNkYjRkNjM4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBUZWRkeSBBc3RpZSA8dGVkZHkuYXN0aWVAdmF0ZXMudGVjaD4K
RGF0ZTogVGh1LCAxMCBEZWMgMjAyNiAxNzowMzo1MCArMDEwMApTdWJqZWN0OiBjb21wYXQvbWVt
b3J5OiBTa2lwIGNvcHktb3V0IGZvciB0cmFuc2xhdGVkIGd1ZXN0cyBpbgogWEVOTUVNX2luY3Jl
YXNlX3Jlc2VydmF0aW9uCgpGb3IgWEVOTUVNX2luY3JlYXNlX3Jlc2VydmF0aW9uLCBjb21wYXRf
bWVtb3J5X29wKCkgcG9pbnRzIHRoZSBuYXRpdmUKZXh0ZW50X3N0YXJ0IGhhbmRsZSBpbnRvIHRo
ZSBwZXItdkNQVSBhcmd1bWVudCB0cmFuc2xhdGlvbiBhcmVhLCBidXQgc2tpcHMKY29weWluZyB0
aGUgZ3Vlc3QncyBsaXN0IHRoZXJlOiB0aGUgbGlzdCBpcyBvdXRwdXQgb25seSAoYW5kIG9ubHkg
Zm9yCm5vbi10cmFuc2xhdGVkIGd1ZXN0cyksIGluY3JlYXNlX3Jlc2VydmF0aW9uKCkgc3Rvcmlu
ZyBhbiBNRk4gZm9yIGV2ZXJ5CmV4dGVudCBpdCBhbGxvY2F0ZXMuCgpTaW5jZSBkMTg2Mjc1ODNk
ZjIgKCJtZW1vcnk6IGRvbid0IGhhbmQgTUZOIGluZm8gdG8gdHJhbnNsYXRlZCBndWVzdHMiKSwK
aW5jcmVhc2VfcmVzZXJ2YXRpb24oKSBubyBsb25nZXIgd3JpdGVzIHRvIHRoZSBsaXN0IGZvciB0
cmFuc2xhdGVkCmRvbWFpbnMuICBUaGUgY29tcGF0IGNvcHktYmFjayBsb29wIGhvd2V2ZXIgc3Rp
bGwgcmVhZHMgZXZlcnkgY29tcGxldGVkCnNsb3QsIGFuZCBzbyBwaWNrcyB1cCB3aGF0ZXZlciBh
biBlYXJsaWVyIGNvbXBhdCBoeXBlcmNhbGwgb24gdGhpcyB2Q1BVCmxlZnQgaW4gdGhlIHRyYW5z
bGF0aW9uIGFyZWEuICBJZiB0aGF0IHZhbHVlIGRvZXNuJ3QgZml0IGluIDMyIGJpdHMsIHRoZQpC
VUdfT04oKSB0aGVyZSBmaXJlcy4gIEEgMzItYml0IEhWTSBvciBQVkggZ3Vlc3Qga2VybmVsIGNh
biBhcnJhbmdlIGZvcgp0aGlzLCBlLmcuIHdpdGggYSBwcmVjZWRpbmcgemVyby1leHRlbnQgWEVO
TUVNX2V4Y2hhbmdlLCB3aG9zZSBuYXRpdmUKb3V0LmV4dGVudF9zdGFydCBoYW5kbGUgbGFuZHMg
aW4gc2xvdCAwLCBhbmQgc28gY3Jhc2ggdGhlIGhvc3QuICBTbWFsbGVyCnZhbHVlcyBhcmUgY29w
aWVkIGludG8gdGhlIGd1ZXN0J3MgYXJyYXksIHdoaWNoIHRoZSBuYXRpdmUgaHlwZXJjYWxsCmxl
YXZlcyB1bnRvdWNoZWQuCgpGaXggaXQgYnkgc3VwcHJlc3NpbmcgdGhlIGNvcHktb3V0IGZvciB0
aGUgWEVOTUVNX2luY3JlYXNlX3Jlc2VydmF0aW9uCmNhc2UgaWYgdGhlIHN1YmplY3QgZG9tYWlu
IGlzIGEgdHJhbnNsYXRlZCBvbmUsIGJ5IHBhc3NpbmcgYSBudWxsIGhhbmRsZQp0byBkb19tZW1v
cnlfb3AoKSwgd2hpY2ggdGhlIGNvcHktb3V0IGNvZGUgYWxyZWFkeSByZWNvZ25pemVzLiBUaGlz
IHRoZW4KbWF0Y2hlcyB0aGUgY2hlY2sgaW4gbmF0aXZlIGluY3JlYXNlX3Jlc2VydmF0aW9uKCku
CgpUaGlzIGlzIFhTQS01NTAgLyBDVkUtMjAyNi0xNDI1NjcuCgpGaXhlczogZDE4NjI3NTgzZGYy
ICgibWVtb3J5OiBkb24ndCBoYW5kIE1GTiBpbmZvIHRvIHRyYW5zbGF0ZWQgZ3Vlc3RzIikKU2ln
bmVkLW9mZi1ieTogVGVkZHkgQXN0aWUgPHRlZGR5LmFzdGllQHZhdGVzLnRlY2g+ClNpZ25lZC1v
ZmYtYnk6IEphbiBCZXVsaWNoIDxqYmV1bGljaEBzdXNlLmNvbT4KQWNrZWQtYnk6IEFuZHJldyBD
b29wZXIgPGFuZHJldy5jb29wZXIzQGNpdHJpeC5jb20+CgpkaWZmIC0tZ2l0IGEveGVuL2NvbW1v
bi9jb21wYXQvbWVtb3J5LmMgYi94ZW4vY29tbW9uL2NvbXBhdC9tZW1vcnkuYwppbmRleCAyZWMz
YTNhMWRiMmMuLmFmZjc5MzQ1NDllNyAxMDA2NDQKLS0tIGEveGVuL2NvbW1vbi9jb21wYXQvbWVt
b3J5LmMKKysrIGIveGVuL2NvbW1vbi9jb21wYXQvbWVtb3J5LmMKQEAgLTg2LDYgKzg2LDggQEAg
aW50IGNvbXBhdF9tZW1vcnlfb3AodW5zaWduZWQgaW50IGNtZCwgWEVOX0dVRVNUX0hBTkRMRV9Q
QVJBTSh2b2lkKSBhcmcpCiAgICAgICAgICAgICBzdHJ1Y3QgY29tcGF0X21lbV9hY2Nlc3Nfb3Ag
bWFvOwogICAgICAgICAgICAgc3RydWN0IGNvbXBhdF9tZW1fYWNxdWlyZV9yZXNvdXJjZSBtYXI7
CiAgICAgICAgIH0gY21wOworICAgICAgICBzdHJ1Y3QgZG9tYWluICpkOworICAgICAgICBib29s
IHRyYW5zbGF0ZWQ7CiAKICAgICAgICAgc2V0X3hlbl9ndWVzdF9oYW5kbGUobmF0LmhuZCwgQ09N
UEFUX0FSR19YTEFUX1ZJUlRfQkFTRSk7CiAgICAgICAgIHNwbGl0ID0gMDsKQEAgLTEwNyw2ICsx
MDksMTIgQEAgaW50IGNvbXBhdF9tZW1vcnlfb3AodW5zaWduZWQgaW50IGNtZCwgWEVOX0dVRVNU
X0hBTkRMRV9QQVJBTSh2b2lkKSBhcmcpCiAgICAgICAgICAgICAgICAgICFjb21wYXRfaGFuZGxl
X29rYXkoY21wLnJzcnYuZXh0ZW50X3N0YXJ0LCBjbXAucnNydi5ucl9leHRlbnRzKSApCiAgICAg
ICAgICAgICAgICAgcmV0dXJuIHN0YXJ0X2V4dGVudDsKIAorICAgICAgICAgICAgZCA9IHJjdV9s
b2NrX2RvbWFpbl9ieV9hbnlfaWQoY21wLnJzcnYuZG9taWQpOworICAgICAgICAgICAgaWYgKCAh
ZCApCisgICAgICAgICAgICAgICAgcmV0dXJuIHN0YXJ0X2V4dGVudDsKKyAgICAgICAgICAgIHRy
YW5zbGF0ZWQgPSBwYWdpbmdfbW9kZV90cmFuc2xhdGUoZCk7CisgICAgICAgICAgICByY3VfdW5s
b2NrX2RvbWFpbihkKTsKKwogICAgICAgICAgICAgZW5kX2V4dGVudCA9IHN0YXJ0X2V4dGVudCAr
IChDT01QQVRfQVJHX1hMQVRfU0laRSAtIHNpemVvZigqbmF0LnJzcnYpKSAvCiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mKCpzcGFjZSk7CiAgICAgICAgICAg
ICBpZiAoIGVuZF9leHRlbnQgPiBjbXAucnNydi5ucl9leHRlbnRzICkKQEAgLTExNiw3ICsxMjQs
OCBAQCBpbnQgY29tcGF0X21lbW9yeV9vcCh1bnNpZ25lZCBpbnQgY21kLCBYRU5fR1VFU1RfSEFO
RExFX1BBUkFNKHZvaWQpIGFyZykKICNkZWZpbmUgWExBVF9tZW1vcnlfcmVzZXJ2YXRpb25fSE5E
TF9leHRlbnRfc3RhcnQoX2RfLCBfc18pIFwKICAgICAgICAgICAgIGRvIFwKICAgICAgICAgICAg
IHsgXAotICAgICAgICAgICAgICAgIGlmICggIWNvbXBhdF9oYW5kbGVfaXNfbnVsbCgoX3NfKS0+
ZXh0ZW50X3N0YXJ0KSApIFwKKyAgICAgICAgICAgICAgICBpZiAoICFjb21wYXRfaGFuZGxlX2lz
X251bGwoKF9zXyktPmV4dGVudF9zdGFydCkgJiYgXAorICAgICAgICAgICAgICAgICAgICAgKG9w
ICE9IFhFTk1FTV9pbmNyZWFzZV9yZXNlcnZhdGlvbiB8fCAhdHJhbnNsYXRlZCkgKSBcCiAgICAg
ICAgICAgICAgICAgeyBcCiAgICAgICAgICAgICAgICAgICAgIHNldF94ZW5fZ3Vlc3RfaGFuZGxl
KChfZF8pLT5leHRlbnRfc3RhcnQsIHNwYWNlIC0gc3RhcnRfZXh0ZW50KTsgXAogICAgICAgICAg
ICAgICAgICAgICBpZiAoIG9wICE9IFhFTk1FTV9pbmNyZWFzZV9yZXNlcnZhdGlvbiApIFwK

--=separator--

