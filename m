Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44FF606A33A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:49 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1521990.1709565 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhBE-0005Ym-Pw; Thu, 10 Dec 2026 16:39:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521990.1709565; Thu, 10 Dec 2026 16:39:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhBE-0005YB-Dr; Thu, 10 Dec 2026 16:39:40 +0000
Received: by outflank-mailman (input) for mailman id 1521990;
 Thu, 10 Dec 2026 16:39:38 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhBC-0005Ip-Ci; Thu, 10 Dec 2026 16:39:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhBB-000x52-PX; Thu, 10 Dec 2026 17:39:37 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b1ad5ae-2eae-0a2a0a5409dd-0a2a4508e362-48
 for <multiple-recipients>; Thu, 10 Dec 2026 17:39:37 +0100
Received: from [104.130.215.37] (helo=mail.xenproject.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 6b1ad5c8-f659-0a2a45080019-6882d725c43c-3
 for <multiple-recipients>; Thu, 10 Dec 2026 17:39:37 +0100
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhB8-00000005ck4-1YUs; Thu, 10 Dec 2026 16:39:34 +0000
Received: from andrewcoop by xenbits.xenproject.org with local (Exim 4.98.2)
 (envelope-from <andrewcoop@xenbits.xen.org>)
 id 1xbhB8-0000000HPYf-1JCU; Thu, 10 Dec 2026 16:39:34 +0000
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
Subject: Xen Security Advisory 546 v2 (CVE-2026-145925) - Linux: possible
 memory corruption via multicast filter addresses
Message-Id: <E1xbhB8-0000000HPYf-1JCU@xenbits.xenproject.org>
Date: Thu, 10 Dec 2026 16:39:34 +0000
X-purgate-ID: tlsNG-c1860d/1796920777-CD94A87B-270CBBC5/0/0
X-purgate-type: clean
X-purgate-size: 8333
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

           Xen Security Advisory CVE-2026-145925 / XSA-546
                              version 2

   Linux: possible memory corruption via multicast filter addresses

UPDATES IN VERSION 2
====================

CVE assigned.

ISSUE DESCRIPTION
=================

The Linux kernel xen-netback driver allows the frontend to add or
remove multicast addresses to a filter list.

Adding or removing entries to or from the list is not protected by a
lock, so in a configuration with multiple queues for one interface
concurrent add/remove multicast address entries can result in a
corrupted list.

IMPACT
======

A guest can cause crashes of the xen-netback driver, causing a
Denial-of-Service (DoS) of the host. Data leaks and privilege
escalations cannot be ruled out.

VULNERABLE SYSTEMS
==================

Systems running Linux 4.3 or newer using the Linux kernel's xen-netback
driver as the network backend for guests are vulnerable.

Systems running Linux 4.2 or older are not vulnerable. Systems not
using the Linux kernel's xen-netback driver are not vulnerable.

MITIGATION
==========

Using another network backend (e.g. the qemu based qnic backend) or a
per-guest network driver domain will prohibit the vulnerability.

Configuring the network interfaces of the guests to use only a single
queue will prohibit the vulnerability.

CREDITS
=======

This issue was discovered by Jiwoo Kim.

RESOLUTION
==========

Applying the attached patch resolves this issue.

xsa546-linux.patch     Linux

$ sha256sum xsa546*
003e6480f3c82992ee29b8cb075db6b7de899b4b922a9dec2727381459cdd8ea  xsa546-linux.patch
$

NOTE REGARDING LACK OF EMBARGO
==============================

This issue was (also) reported in public.
-----BEGIN PGP SIGNATURE-----

iQFABAEBCAAqFiEEI+MiLBRfRHX6gGCng/4UyVfoK9kFAmsa1aoMHHBncEB4ZW4u
b3JnAAoJEIP+FMlX6CvZAx4H/iQMeN19aRkHb8R1DkApQw8/hYppKWiZl0RKLH65
0OvK2RjJ7I5qUfF+5WqpUd8qfXX11njZtAT7VTYhJ5E2MyXMt3kvarE21+DEYlfj
joYHjLNIe+wf8/VIngpyU30hig1G0G5MWNvA8TaFtoNAhdfplCE3yOkWQ9Ll7n1s
xUBLTFxR2czU5tFp3oGjfHRRruGPO261MsCmXclaQEZtHtByl8dgFL36JO0OpDG9
lucQfeQvq+bFusPFcX3Ydq9Ig/Jzwkf9RK1kUQoA6abjti16NIoKVhPN4QYfmPyS
2xqKO/EI2xE6DUMcmQyO7qZFM0HXz83P/xocppegFX8Zd/Y=
=QoQ9
-----END PGP SIGNATURE-----

--=separator
Content-Type: application/octet-stream; name="xsa546-linux.patch"
Content-Disposition: attachment; filename="xsa546-linux.patch"
Content-Transfer-Encoding: base64

RnJvbTogSml3b28gS2ltIDxhcnBlMTYxOEBnbWFpbC5jb20+CkRhdGU6IEZyaSwgNCBEZWMgMjAy
NiAxNjowODoyMiArMDEwMApTdWJqZWN0OiBbUEFUQ0hdIHhlbi1uZXRiYWNrOiBzZXJpYWxpc2Ug
bXVsdGljYXN0IGZpbHRlciBsaXN0IHVwZGF0ZXMgYWNyb3NzCiBxdWV1ZXMKClRoZSBmcm9udGVu
ZCBhZGRzIGFuZCByZW1vdmVzIG11bHRpY2FzdCBmaWx0ZXIgYWRkcmVzc2VzIHdpdGgKWEVOX05F
VElGX0VYVFJBX1RZUEVfTUNBU1RfQUREL0RFTCBleHRyYSBpbmZvIHNlZ21lbnRzLCB3aGljaCBp
dCBjYW4Kc2VuZCBvbiBhbnkgb2YgaXRzIHRyYW5zbWl0IHF1ZXVlcy4geGVudmlmX3R4X2J1aWxk
X2dvcHMoKSBoYW5kbGVzIHRoZW0KYnkgY2FsbGluZyB4ZW52aWZfbWNhc3RfYWRkKCkgYW5kIHhl
bnZpZl9tY2FzdF9kZWwoKS4gVGhlc2UgdXBkYXRlIHRoZQpwZXItdmlmIGZlX21jYXN0X2FkZHIg
bGlzdCBhbmQgZmVfbWNhc3RfY291bnQgd2l0aG91dCBhIGxvY2ssIGJhc2VkIG9uCnRoZSBhc3N1
bXB0aW9uIHRoYXQgdGhleSAiYXJlIG9ubHkgZXZlciBpbnZva2VkIGZyb20gTkFQSSBwb2xsIi4K
CldpdGggYSBtdWx0aS1xdWV1ZSBmcm9udGVuZCwgZWFjaCBxdWV1ZSBoYXMgaXRzIG93biBOQVBJ
IGluc3RhbmNlLCBhbmQKdGhlIHBvbGxzIG9mIGRpZmZlcmVudCBxdWV1ZXMgY2FuIHJ1biBhdCB0
aGUgc2FtZSB0aW1lIG9uIGRpZmZlcmVudApDUFVzLiBUd28gcXVldWVzIGNhbiB0aGVuIHVwZGF0
ZSB0aGUgc2hhcmVkIGxpc3QgY29uY3VycmVudGx5OiB0d28KZGVsZXRpb25zIG9mIHRoZSBzYW1l
IGFkZHJlc3MgY2FuIGJvdGggdW5saW5rIHRoZSBlbnRyeSBhbmQgcXVldWUgaXQKZm9yIGtmcmVl
X3JjdSgpLCBjb25jdXJyZW50IGFkZGl0aW9ucyBhbmQgZGVsZXRpb25zIGNhbiBjb3JydXB0IHRo
ZQpsaXN0LCBhbmQgc2V2ZXJhbCBjb25jdXJyZW50IGFkZGl0aW9ucyBjYW4gYWxsIHBhc3MgdGhl
ClhFTl9ORVRCS19NQ0FTVF9NQVggY2hlY2suCgpTZXJpYWxpc2UgdGhlIHVwZGF0ZXMgd2l0aCBh
IHBlci12aWYgc3BpbmxvY2suIHhlbnZpZl9tY2FzdF9tYXRjaCgpCnN0aWxsIHdhbGtzIHRoZSBs
aXN0IHVuZGVyIFJDVS4gQm90aCB1cGRhdGUgZnVuY3Rpb25zIG9ubHkgcnVuIGZyb20KTkFQSSBw
b2xsLCBzbyBhIHBsYWluIHNwaW5fbG9jaygpIGlzIHN1ZmZpY2llbnQuCgpUaGlzIGlzIFhTQS01
NDYuCgpGaXhlczogMjEwYzM0ZGNkOGQ5ICgieGVuLW5ldGJhY2s6IGFkZCBzdXBwb3J0IGZvciBt
dWx0aWNhc3QgY29udHJvbCIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClNpZ25lZC1vZmYt
Ynk6IEppd29vIEtpbSA8YXJwZTE2MThAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogSnVlcmdlbiBH
cm9zcyA8amdyb3NzQHN1c2UuY29tPgpTaWduZWQtb2ZmLWJ5OiBKdWVyZ2VuIEdyb3NzIDxqZ3Jv
c3NAc3VzZS5jb20+Ci0tLQogZHJpdmVycy9uZXQveGVuLW5ldGJhY2svY29tbW9uLmggICAgfCAg
MSArCiBkcml2ZXJzL25ldC94ZW4tbmV0YmFjay9pbnRlcmZhY2UuYyB8ICAxICsKIGRyaXZlcnMv
bmV0L3hlbi1uZXRiYWNrL25ldGJhY2suYyAgIHwgMTUgKysrKysrKysrKystLS0tCiAzIGZpbGVz
IGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9uZXQveGVuLW5ldGJhY2svY29tbW9uLmggYi9kcml2ZXJzL25ldC94ZW4tbmV0YmFj
ay9jb21tb24uaAppbmRleCAxNzQyMWRhMTM5ZjIuLmUzM2I5MzhkYzNlZiAxMDA2NDQKLS0tIGEv
ZHJpdmVycy9uZXQveGVuLW5ldGJhY2svY29tbW9uLmgKKysrIGIvZHJpdmVycy9uZXQveGVuLW5l
dGJhY2svY29tbW9uLmgKQEAgLTI4NCw2ICsyODQsNyBAQCBzdHJ1Y3QgeGVudmlmIHsKIAl1OCAg
ICAgICAgICAgICAgIGZlX2Rldl9hZGRyWzZdOwogCXN0cnVjdCBsaXN0X2hlYWQgZmVfbWNhc3Rf
YWRkcjsKIAl1bnNpZ25lZCBpbnQgICAgIGZlX21jYXN0X2NvdW50OworCXNwaW5sb2NrX3QgICAg
ICAgZmVfbWNhc3RfbG9jazsgLyogc2VyaWFsaXNlcyBsaXN0IHVwZGF0ZXMgKi8KIAogCS8qIEZy
b250ZW5kIGZlYXR1cmUgaW5mb3JtYXRpb24uICovCiAJaW50IGdzb19tYXNrOwpkaWZmIC0tZ2l0
IGEvZHJpdmVycy9uZXQveGVuLW5ldGJhY2svaW50ZXJmYWNlLmMgYi9kcml2ZXJzL25ldC94ZW4t
bmV0YmFjay9pbnRlcmZhY2UuYwppbmRleCBiMjMzODM0ZWM2Y2MuLmVhNTg0Y2M1ODFjNiAxMDA2
NDQKLS0tIGEvZHJpdmVycy9uZXQveGVuLW5ldGJhY2svaW50ZXJmYWNlLmMKKysrIGIvZHJpdmVy
cy9uZXQveGVuLW5ldGJhY2svaW50ZXJmYWNlLmMKQEAgLTUyMyw2ICs1MjMsNyBAQCBzdHJ1Y3Qg
eGVudmlmICp4ZW52aWZfYWxsb2Moc3RydWN0IGRldmljZSAqcGFyZW50LCBkb21pZF90IGRvbWlk
LAogCiAJc3Bpbl9sb2NrX2luaXQoJnZpZi0+bG9jayk7CiAJSU5JVF9MSVNUX0hFQUQoJnZpZi0+
ZmVfbWNhc3RfYWRkcik7CisJc3Bpbl9sb2NrX2luaXQoJnZpZi0+ZmVfbWNhc3RfbG9jayk7CiAK
IAlkZXYtPm5ldGRldl9vcHMJPSAmeGVudmlmX25ldGRldl9vcHM7CiAJZGV2LT5od19mZWF0dXJl
cyA9IE5FVElGX0ZfU0cgfApkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQveGVuLW5ldGJhY2svbmV0
YmFjay5jIGIvZHJpdmVycy9uZXQveGVuLW5ldGJhY2svbmV0YmFjay5jCmluZGV4IGRjMjI5NzU2
YmRjMi4uMzgwMjQ1ZjNlZjc5IDEwMDY0NAotLS0gYS9kcml2ZXJzL25ldC94ZW4tbmV0YmFjay9u
ZXRiYWNrLmMKKysrIGIvZHJpdmVycy9uZXQveGVuLW5ldGJhY2svbmV0YmFjay5jCkBAIC04Mzks
MTUgKzgzOSwyMCBAQCBzdGF0aWMgYm9vbCB0eF9jcmVkaXRfZXhjZWVkZWQoc3RydWN0IHhlbnZp
Zl9xdWV1ZSAqcXVldWUsIHVuc2lnbmVkIHNpemUpCiAJcmV0dXJuIGZhbHNlOwogfQogCi0vKiBO
byBsb2NraW5nIGlzIHJlcXVpcmVkIGluIHhlbnZpZl9tY2FzdF9hZGQvZGVsKCkgYXMgdGhleSBh
cmUKLSAqIG9ubHkgZXZlciBpbnZva2VkIGZyb20gTkFQSSBwb2xsLiBBbiBSQ1UgbGlzdCBpcyB1
c2VkIGJlY2F1c2UKLSAqIHhlbnZpZl9tY2FzdF9tYXRjaCgpIGlzIGNhbGxlZCBhc3luY2hyb25v
dXNseSwgZHVyaW5nIHN0YXJ0X3htaXQuCisvKiB4ZW52aWZfbWNhc3RfYWRkL2RlbCgpIGFyZSBp
bnZva2VkIGZyb20gTkFQSSBwb2xsIG9mIHRoZSBxdWV1ZSB0aGUKKyAqIHJlcXVlc3QgYXJyaXZl
ZCBvbi4gV2l0aCBtdWx0aXBsZSBxdWV1ZXMsIHRoZSBwb2xscyBvZiBkaWZmZXJlbnQgcXVldWVz
CisgKiBjYW4gcnVuIGNvbmN1cnJlbnRseSBvbiBkaWZmZXJlbnQgQ1BVcywgc28gdXBkYXRlcyB0
byB0aGUgcGVyLXZpZiBsaXN0CisgKiBhbmQgaXRzIGNvdW50IGFyZSBzZXJpYWxpc2VkIGJ5IGZl
X21jYXN0X2xvY2suIEFuIFJDVSBsaXN0IGlzIHVzZWQKKyAqIGJlY2F1c2UgeGVudmlmX21jYXN0
X21hdGNoKCkgaXMgY2FsbGVkIGFzeW5jaHJvbm91c2x5LCBkdXJpbmcKKyAqIHN0YXJ0X3htaXQu
CiAgKi8KIAogc3RhdGljIGludCB4ZW52aWZfbWNhc3RfYWRkKHN0cnVjdCB4ZW52aWYgKnZpZiwg
Y29uc3QgdTggKmFkZHIpCiB7CiAJc3RydWN0IHhlbnZpZl9tY2FzdF9hZGRyICptY2FzdDsKIAor
CWd1YXJkKHNwaW5sb2NrKSgmdmlmLT5mZV9tY2FzdF9sb2NrKTsKKwogCWlmICh2aWYtPmZlX21j
YXN0X2NvdW50ID09IFhFTl9ORVRCS19NQ0FTVF9NQVgpIHsKIAkJaWYgKG5ldF9yYXRlbGltaXQo
KSkKIAkJCW5ldGRldl9lcnIodmlmLT5kZXYsCkBAIC04NzAsNyArODc1LDkgQEAgc3RhdGljIHZv
aWQgeGVudmlmX21jYXN0X2RlbChzdHJ1Y3QgeGVudmlmICp2aWYsIGNvbnN0IHU4ICphZGRyKQog
ewogCXN0cnVjdCB4ZW52aWZfbWNhc3RfYWRkciAqbWNhc3Q7CiAKLQlsaXN0X2Zvcl9lYWNoX2Vu
dHJ5X3JjdShtY2FzdCwgJnZpZi0+ZmVfbWNhc3RfYWRkciwgZW50cnkpIHsKKwlndWFyZChzcGlu
bG9jaykoJnZpZi0+ZmVfbWNhc3RfbG9jayk7CisKKwlsaXN0X2Zvcl9lYWNoX2VudHJ5KG1jYXN0
LCAmdmlmLT5mZV9tY2FzdF9hZGRyLCBlbnRyeSkgewogCQlpZiAoZXRoZXJfYWRkcl9lcXVhbChh
ZGRyLCBtY2FzdC0+YWRkcikpIHsKIAkJCS0tdmlmLT5mZV9tY2FzdF9jb3VudDsKIAkJCWxpc3Rf
ZGVsX3JjdSgmbWNhc3QtPmVudHJ5KTsKLS0gCjIuNTYuMAoK

--=separator--

