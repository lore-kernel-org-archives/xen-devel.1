Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EA3606A681
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:48 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1521982.1709490 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhB6-0003ua-En; Thu, 10 Dec 2026 16:39:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521982.1709490; Thu, 10 Dec 2026 16:39:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhB6-0003uT-Bx; Thu, 10 Dec 2026 16:39:32 +0000
Received: by outflank-mailman (input) for mailman id 1521982;
 Thu, 10 Dec 2026 16:39:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhB4-0003cN-4S; Thu, 10 Dec 2026 16:39:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhB3-003xux-AG; Thu, 10 Dec 2026 17:39:29 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b1ad59e-8faa-0a2a0a5109dd-0a2a4504e8c0-40
 for <multiple-recipients>; Thu, 10 Dec 2026 17:39:29 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b1ad5bf-b57f-0a2a45040019-6882d725a260-3
 for <multiple-recipients>; Thu, 10 Dec 2026 17:39:29 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhAy-00000005cjE-1KH9; Thu, 10 Dec 2026 16:39:24 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhAy-0000000HPFK-13KX; Thu, 10 Dec 2026 16:39:24 +0000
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
Subject: Xen Security Advisory 544 v2 (CVE-2026-145923,CVE-2026-145927) -
 Linux: frontends and backends can trigger UAF in each other
Message-Id: <E1xbhAy-0000000HPFK-13KX@xenbits.xenproject.org>
Date: Thu, 10 Dec 2026 16:39:24 +0000
X-purgate-ID: tlsNG-ebf023/1796920769-538C1B50-B62016E1/0/0
X-purgate-type: clean
X-purgate-size: 7965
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

   Xen Security Advisory CVE-2026-145923,CVE-2026-145927 / XSA-544
                              version 2

      Linux: frontends and backends can trigger UAF in each other

UPDATES IN VERSION 2
====================

CVEs assigned.

ISSUE DESCRIPTION
=================

The fix of XSA-332 introduced delayed handling of events in order to
avoid continuous event handling in the kernel in case of event storms.

In case a frontend or a backend sets its connection state to "0", the
other side will normally react with removing the connected device.

In case an event has been delayed, handling it might access memory
which has been freed when the device was removed. Accesses include
writing to such memory, which might be in other use already
(CVE-2026-145923).

Additionally the xen-blkback driver has a delayed handling of tearing
down some data, which might access the same memory area as the delayed
event handling, potentially causing the same problems (CVE-2026-145927).

IMPACT
======

The frontends and backends of the Linux kernel PV device drivers can
trigger a use after free (UAF) in each other, resulting in potential
crashes of the driver. This can cause Denial-of-Service either on the
guest side or on the host side.

Data leaks and privilege escalations cannot be ruled out.

VULNERABLE SYSTEMS
==================

All Linux systems (guest and host) with a kernel 5.10 or newer or with
the fix of XSA-332 are affected. Linux systems with a kernel 3.16 ...
5.9 and without the fix of XSA-332 are affected by the issue in the
xen-blkback driver only.

Linux systems with a kernel 3.15 or older are not affected. Linux
guests with a kernel 5.9 or older and without the fix of XSA-332 are
not affected.

MITIGATION
==========

There is no known mitigation.

RESOLUTION
==========

Applying the set of attached patches resolves this issue.

xsa544-linux-?.patch   Linux

$ sha256sum xsa544*
f9033bd6d93695b5e6c9413950898a06a18c8ab754502e740303f64d2ac7338c  xsa544-linux-1.patch
7b0ce616eab546775ac098ffe943766386582c61e34c4037efd180f74c719c5e  xsa544-linux-2.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

This issue was disclosed in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsa1aYMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZcRIH/1i1weutAfThh2LQps5MA8BgcngJZV+s/v7t3kPQ
T8/9VKtWr8b/1EzFVUttb4HtApiRBh4fnO23la8L0jsnFFDc1RS1zk/AeyVvBwHS
/RlTIQQNJ3Mi560pRmgVZ5/rZcdou31n8tgOFlaQeCTIlmeiklrfv/WreAYFS9Mi
gSkoGWlTtpTbd4Jr1vSMxLs01iSWX/rON3Y+uthODMFIHOqnzW6Phz5SLiYHSO7C
9LTV4Mqxugt0yvYg6SKonF1fi0a4oG7rjw+QbiT0fjQ+G+9PH9iuUSeEZj3daUqY
eZB68qgYPG0I7Z5ckJULetpSg5kSFV2gbR8wdR5v01uJXhg=
=Zd2D
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa544-linux-1.patch"
Content-Disposition: attachment; filename="xsa544-linux-1.patch"
Content-Transfer-Encoding: base64

RnJvbTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPgpEYXRlOiBUaHUsIDMgRGVjIDIw
MjYgMDk6NDQ6NDcgKzAxMDAKU3ViamVjdDogW1BBVENIIDEvMl0geGVuL2V2ZW50czogdGFrZSB4
ZW5idXMgZGV2aWNlIHJlZmVyZW5jZSBmb3IgZXZlbnRzCgpBIGNvbmN1cnJlbnQgc3B1cmlvdXMg
ZXZlbnQgZm9yIGEgZGV2aWNlIHdoaWNoIGlzIGp1c3QgYmVpbmcgdG9ybiBkb3duCm1pZ2h0IGFj
Y2VzcyB0aGUgYWxyZWFkeSBmcmVlZCBwZXItZGV2aWNlIGRhdGEgd2hlbiBpbmNyZW1lbnRpbmcg
dGhlCnNwdXJpb3VzIGV2ZW50IGNvdW50ZXIuCgpJbiBvcmRlciB0byBhdm9pZCBVQUYsIHRha2Ug
YSBkZXZpY2UgcmVmZXJlbmNlIHdoZW4gYWxsb2NhdGluZyBhIHhlbmJ1cwpldmVudCBhbmQgcHV0
IHRoZSByZWZlcmVuY2Ugb25seSB3aGVuIGZyZWVpbmcgdGhlIGV2ZW50LgoKVGhpcyBpcyBwYXJ0
IG9mIFhTQS01NDQuCgpGaXhlczogMDZmNDVmZTk2ZmNkICgieGVuL2V2ZW50czogYWRkIHBlci14
ZW5idXMgZGV2aWNlIGV2ZW50IHN0YXRpc3RpY3MgYW5kIHNldHRpbmdzIikKU2lnbmVkLW9mZi1i
eTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogQW5kcmV3IENv
b3BlciA8YW5kcmV3LmNvb3BlcjNAY2l0cml4LmNvbT4KLS0tCiBkcml2ZXJzL3hlbi9ldmVudHMv
ZXZlbnRzX2Jhc2UuYyB8IDExICsrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMveGVuL2V2ZW50cy9l
dmVudHNfYmFzZS5jIGIvZHJpdmVycy94ZW4vZXZlbnRzL2V2ZW50c19iYXNlLmMKaW5kZXggZmQx
NmQ2NTJjODFmLi5hNDQyZTU5NmQ0NjEgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMveGVuL2V2ZW50cy9l
dmVudHNfYmFzZS5jCisrKyBiL2RyaXZlcnMveGVuL2V2ZW50cy9ldmVudHNfYmFzZS5jCkBAIC0z
MjAsNiArMzIwLDEzIEBAIHN0YXRpYyB2b2lkIGRlbGF5ZWRfZnJlZV9pcnEoc3RydWN0IHdvcmtf
c3RydWN0ICp3b3JrKQogCS8qIFJlbW92ZSB0aGUgaW5mbyBwb2ludGVyIG9ubHkgbm93LCB3aXRo
IG5vIHBvdGVudGlhbCB1c2VycyBsZWZ0LiAqLwogCXNldF9pbmZvX2Zvcl9pcnEoaXJxLCBOVUxM
KTsKIAorCWlmIChpbmZvLT50eXBlID09IElSUVRfRVZUQ0hOKSB7CisJCXN0cnVjdCB4ZW5idXNf
ZGV2aWNlICpkZXYgPSBpbmZvLT51LmludGVyZG9tYWluOworCisJCWlmIChkZXYpCisJCQlwdXRf
ZGV2aWNlKCZkZXYtPmRldik7CisJfQorCiAJa2ZyZWUoaW5mbyk7CiAKIAl4ZW5faXJxX2ZyZWVf
ZGVzYyhpcnEpOwpAQCAtMzU4LDggKzM2NSwxMCBAQCBzdGF0aWMgaW50IHhlbl9pcnFfaW5mb19l
dnRjaG5fc2V0dXAoc3RydWN0IGlycV9pbmZvICppbmZvLAogCiAJcmV0ID0geGVuX2lycV9pbmZv
X2NvbW1vbl9zZXR1cChpbmZvLCBJUlFUX0VWVENITiwgZXZ0Y2huLCAwKTsKIAlpbmZvLT51Lmlu
dGVyZG9tYWluID0gZGV2OwotCWlmIChkZXYpCisJaWYgKGRldikgewogCQlhdG9taWNfaW5jKCZk
ZXYtPmV2ZW50X2NoYW5uZWxzKTsKKwkJZ2V0X2RldmljZSgmZGV2LT5kZXYpOworCX0KIAogCXJl
dHVybiByZXQ7CiB9Ci0tIAoyLjU2LjAKCg==

--=separator
Content-Type: application/octet-stream; name="xsa544-linux-2.patch"
Content-Disposition: attachment; filename="xsa544-linux-2.patch"
Content-Transfer-Encoding: base64

RnJvbTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPgpEYXRlOiBUaHUsIDMgRGVjIDIw
MjYgMTI6MzY6MzQgKzAxMDAKU3ViamVjdDogW1BBVENIIDIvMl0geGVuL2Jsa2JhY2s6IGF2b2lk
IGZyZWVpbmcgeGVuYnVzLWRldmljZSBiZWZvcmUgZW5kIG9mCiB1c2UKClRoZSBzdHJ1Y3QgeGVu
X2Jsa2lmIG1lbW9yeSBpcyBmcmVlZCBieSB4ZW5fYmxraWZfZnJlZSgpIHZpYSBhIHdvcmtlcgp0
aHJlYWQuIHhlbl9ibGtpZl9mcmVlKCkgY2FsbHMgeGVuX2Jsa2lmX2Rpc2Nvbm5lY3QoKSwgd2hp
Y2ggbWlnaHQKdXNlIHRoZSB4ZW5idXMtZGV2aWNlLgoKQXZvaWQgdG8gZnJlZSB0aGUgeGVuYnVz
LWRldmljZSBiZWZvcmUgeGVuX2Jsa2lmX2ZyZWUoKSBpcyBiZWluZwpjYWxsZWQgYnkgbGV0dGlu
ZyBjb25uZWN0X3JpbmcoKSB0YWtlIGEgcmVmZXJlbmNlIHRvIHRoZSBkZXZpY2UgYW5kCmRyb3Ag
dGhhdCByZWZlcmVuY2UgaW4geGVuX2Jsa2lmX2Rpc2Nvbm5lY3QoKS4KClRoaXMgaXMgcGFydCBv
ZiBYU0EtNTQ0LgoKRml4ZXM6IDgxNGQwNGU3ZGZjNCAoInhlbi1ibGtiYWNrOiBkZWZlciBmcmVl
aW5nIGJsa2lmIHRvIGF2b2lkIGJsb2NraW5nIHhlbndhdGNoIikKU2lnbmVkLW9mZi1ieTogSnVl
cmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPgotLS0KIGRyaXZlcnMvYmxvY2sveGVuLWJsa2Jh
Y2sveGVuYnVzLmMgfCA5ICsrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvYmxvY2sveGVuLWJsa2JhY2sveGVuYnVzLmMgYi9kcml2
ZXJzL2Jsb2NrL3hlbi1ibGtiYWNrL3hlbmJ1cy5jCmluZGV4IDhkMGZmOGZjYWMyMi4uNjNiOGQ1
Yjc0M2QyIDEwMDY0NAotLS0gYS9kcml2ZXJzL2Jsb2NrL3hlbi1ibGtiYWNrL3hlbmJ1cy5jCisr
KyBiL2RyaXZlcnMvYmxvY2sveGVuLWJsa2JhY2sveGVuYnVzLmMKQEAgLTI1LDYgKzI1LDcgQEAg
c3RydWN0IGJhY2tlbmRfaW5mbyB7CiAJdW5zaWduZWQJCW1ham9yOwogCXVuc2lnbmVkCQltaW5v
cjsKIAljaGFyCQkJKm1vZGU7CisJYm9vbAkJCWRldmljZV9yZWY7CiB9OwogCiBzdGF0aWMgc3Ry
dWN0IGttZW1fY2FjaGUgKnhlbl9ibGtpZl9jYWNoZXA7CkBAIC0zNDAsNiArMzQxLDExIEBAIHN0
YXRpYyBpbnQgeGVuX2Jsa2lmX2Rpc2Nvbm5lY3Qoc3RydWN0IHhlbl9ibGtpZiAqYmxraWYpCiAJ
aWYgKGJ1c3kpCiAJCXJldHVybiAtRUJVU1k7CiAKKwlpZiAoYmxraWYtPmJlLT5kZXZpY2VfcmVm
KSB7CisJCXB1dF9kZXZpY2UoJmJsa2lmLT5iZS0+ZGV2LT5kZXYpOworCQlibGtpZi0+YmUtPmRl
dmljZV9yZWYgPSBmYWxzZTsKKwl9CisKIAlibGtpZi0+bnJfcmluZ19wYWdlcyA9IDA7CiAJLyoK
IAkgKiBibGtpZi0+cmluZ3Mgd2FzIGFsbG9jYXRlZCBpbiBjb25uZWN0X3JpbmcsIHNvIHdlIHNo
b3VsZCBmcmVlIGl0IGluCkBAIC0xMDg0LDYgKzEwOTAsOSBAQCBzdGF0aWMgaW50IGNvbm5lY3Rf
cmluZyhzdHJ1Y3QgYmFja2VuZF9pbmZvICpiZSkKIAogCXByX2RlYnVnKCIlcyAlc1xuIiwgX19m
dW5jX18sIGRldi0+b3RoZXJlbmQpOwogCisJYmUtPmRldmljZV9yZWYgPSB0cnVlOworCWdldF9k
ZXZpY2UoJmRldi0+ZGV2KTsKKwogCWJsa2lmLT5ibGtfcHJvdG9jb2wgPSBCTEtJRl9QUk9UT0NP
TF9ERUZBVUxUOwogCWVyciA9IHhlbmJ1c19zY2FuZihYQlRfTklMLCBkZXYtPm90aGVyZW5kLCAi
cHJvdG9jb2wiLAogCQkJICAgIiU2M3MiLCBwcm90b2NvbCk7Ci0tIAoyLjU2LjAKCg==

--=separator--

