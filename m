Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83106606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=pGSeNYFZ
Received: from list by lists.xenproject.org with outflank-mailman.1508370.1701282 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYK4u-0007X3-2G; Tue, 01 Dec 2026 09:23:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508370.1701282; Tue, 01 Dec 2026 09:23:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYK4t-0007Ww-Vw; Tue, 01 Dec 2026 09:23:11 +0000
Received: by outflank-mailman (input) for mailman id 1508370;
 Tue, 01 Dec 2026 09:23:10 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230ea3e5f0004629@swg.vates.tech>)
 id 1xYK4s-0007Wq-Fo
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:23:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYK4r-00BrJI-O5
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:23:09 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230ea3e5f0004629@swg.vates.tech>)
 id 6b0e91f6-8faa-0a2a0a5109dd-0a2a450ac488-24
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:23:09 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230ea3e5f0004629@swg.vates.tech>)
 id 6b0e91fd-f2d2-0a2a450a0019-b9ff1c239349-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:23:09 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a230ea3e5f0004629.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 09:23:07 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 7EC7982B61;
 Tue,  1 Dec 2026 10:23:06 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=7eXSl+kwrur+xHmNd51HSH2dFc31vfiaiSety2SusTM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=pGSeNYFZ76jDlfKgBoQ2+QetPurOHvw3JKgivsKUWI/VALxaCLRgJfXRs9m9PEAf4Z0ydy4CA
 k+3XWY4B4P4NPjtrqrK5ye9yUVn65j3Hi66R1tUzkJB7/FDfZftNOSJRWoYU1xHGp81gYDZaNPl
 24TiqfPbrufywsnEnx5wRMlcoKOei1ASWxlOhbl0g5Rws488yOXUvdxVH84bUgDLDfSyd0PSz52
 ZmEruMCKBlXeG12+JVmP1g23wGXBGsufcXQILuRHrEgc+7C6KGGUElyVToCC9RDXMYgVvlPa6Hb
 /L+hj0jnd2W7VXIJfYba53kTPJ6S5xOvJgxawpg2sk9w==
X-Zone-Loop: 9e5fa20b1f218f97a7eb6a7e9eb2caeff89a8c63520c
x-campaign-type: default
x-transaction-id: d826ba59-47b3-4196-8c2e-e8a46963bc9d
x-swg-uid: 01-60543ad1-8b38-44a1-930c-1af32c5f963c
X-Mailer: Sweego
Message-ID:
 <1796116987.8631fc262581453bbf619ec5b2062170.1a230ea3e5f0004629@vates.tech>
x-swg-bid: 1796116987.8631fc262581453bbf619ec5b2062170.1a230ea3e5f0004629
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 1 Dec 2026 10:23:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/vvmx: Advertise virtual NMI support to L1
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com, andrew.cooper3@citrix.com, roger@xenproject.org,
 Xentrigued <xentrigued@comcast.net>
References: <20261130041047.17741-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261130041047.17741-1-chunjie.zhu@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------09gakkfi9JNXzR6lGFsSHQF1"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796116986652
X-purgate-ID: tlsNG-4011c0/1796116989-4B6D6CFC-6F568394/0/0
X-purgate-type: clean
X-purgate-size: 6721
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------09gakkfi9JNXzR6lGFsSHQF1
Content-Type: multipart/mixed; boundary="------------McqQdtVoRx1LRFpf5nEuVAEr";
 protected-headers="v1"; hp="clear"
Message-ID: <e6feec65-b9fb-4f22-bf65-9449b41c93af@vates.tech>
Date: Tue, 1 Dec 2026 10:23:05 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/vvmx: Advertise virtual NMI support to L1
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com, andrew.cooper3@citrix.com, roger@xenproject.org,
 Xentrigued <xentrigued@comcast.net>
References: <20261130041047.17741-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261130041047.17741-1-chunjie.zhu@citrix.com>

--------------McqQdtVoRx1LRFpf5nEuVAEr
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMzAvMTEvMjAyNiDDoCAwNToxNSwgY2h1bmppZS56aHVAY2l0cml4LmNvbSBhIMOpY3Jp
dMKgOg0KPiBGcm9tOiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29t
Pg0KPiANCj4gVmlydHVhbCBOTUlzIGFyZSBhdmFpbGFibGUgdG8gYSBuZXN0ZWQgaHlwZXJ2
aXNvciwgYXMNCj4gdm14X3ZtZXhpdF9oYW5kbGVyKCkgYW5kIHRoZSB2aXJ0dWFsIFZNQ1Mg
aGFuZGxpbmcgYWxyZWFkeSBjb3BlIHdpdGgNCj4gUElOX0JBU0VEX1ZJUlRVQUxfTk1JUyBi
ZWluZyBzZXQgYnkgTDEsIGJ1dCBudm14X21zcl9yZWFkX2ludGVyY2VwdCgpDQo+IGRvZXMg
bm90IGFkdmVydGlzZSBpdCBpbiB0aGUgSUEzMl9WTVhfUElOQkFTRURfQ1RMUyAoYW5kIFRS
VUVfDQo+IHBpbi1iYXNlZCkgTVNSLg0KPiANCj4gTW9zdCBoeXBlcnZpc29ycywgSHlwZXIt
ViBpbmNsdWRlZCwgcmVmdXNlIHRvIHJ1biB3aXRob3V0IHZpcnR1YWwgTk1JDQo+IHN1cHBv
cnQgYW5kIGZhaWwgZWFybHkgZHVyaW5nIGJvb3Qgd2hlbiB0aGV5IGZpbmQgaXQgYWJzZW50
LiAgQWRkDQo+IFBJTl9CQVNFRF9WSVJUVUFMX05NSVMgdG8gdGhlIGFsbG93ZWQgMS1zZXR0
aW5ncy4NCj4gDQo+IFJlcG9ydGVkLWJ5OiBYZW50cmlndWVkIDx4ZW50cmlndWVkQGNvbWNh
c3QubmV0Pg0KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy94ZW4tZGV2ZWwvNGM0
NmYyNDUtYWJlYi1jNmQ3LTk2NTEtNjBlYWYzNmFkYzFiQGNpdHJpeC5jb20vDQo+IFtUT0RP
OiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXgu
Y29tPiAtIHBlbmRpbmcgQW5kcmV3J3MgY29uZmlybWF0aW9uXQ0KPiBTaWduZWQtb2ZmLWJ5
OiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4LmNvbT4NCj4gVGVzdGVkLWJ5OiBD
aHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4LmNvbT4NCj4gLS0tDQo+ICAgeGVuL2Fy
Y2gveDg2L2h2bS92bXgvdnZteC5jIHwgMSArDQo+ICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L2h2bS92bXgvdnZt
eC5jIGIveGVuL2FyY2gveDg2L2h2bS92bXgvdnZteC5jDQo+IGluZGV4IDI5ZTQ4Mzg3YTEx
MC4uZjM0ZDE0OGYxMWY0IDEwMDY0NA0KPiAtLS0gYS94ZW4vYXJjaC94ODYvaHZtL3ZteC92
dm14LmMNCj4gKysrIGIveGVuL2FyY2gveDg2L2h2bS92bXgvdnZteC5jDQo+IEBAIC0yMjMx
LDYgKzIyMzEsNyBAQCBpbnQgbnZteF9tc3JfcmVhZF9pbnRlcmNlcHQodW5zaWduZWQgaW50
IG1zciwgdTY0ICptc3JfY29udGVudCkNCj4gICAgICAgICAgIC8qIDEtc2V0dGluZ3MgKi8N
Cj4gICAgICAgICAgIGRhdGEgPSBQSU5fQkFTRURfRVhUX0lOVFJfTUFTSyB8DQo+ICAgICAg
ICAgICAgICAgICAgUElOX0JBU0VEX05NSV9FWElUSU5HIHwNCj4gKyAgICAgICAgICAgICAg
IFBJTl9CQVNFRF9WSVJUVUFMX05NSVMgfA0KPiAgICAgICAgICAgICAgICAgIFBJTl9CQVNF
RF9QUkVFTVBUX1RJTUVSOw0KPiAgICAgICAgICAgZGF0YSA9IGdlbl92bXhfbXNyKGRhdGEs
IFZNWF9QSU5CQVNFRF9DVExTX0RFRkFVTFQxLCBob3N0X2RhdGEpOw0KPiAgICAgICAgICAg
YnJlYWs7DQoNClJldmlld2VkLWJ5OiBUZWRkeSBBc3RpZSA8dGVkZHkuYXN0aWVAdmF0ZXMu
dGVjaD4NCg==

--------------McqQdtVoRx1LRFpf5nEuVAEr--

--------------09gakkfi9JNXzR6lGFsSHQF1
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsOkfkFAwAAAAAACgkQZg+p0QLLz9Cn
Rgv/dIApwg/TMkL/FyHXs6P00WFBsUXsuIorQNX1GZJoWMp5w8R86GkQyScCVbJy52wdXjuIFFvi
oFjrK+8hMoR03UUdlSd0RTI67pC2gImgyJXJN9ZDD26xU0gVDGoh/mw3cmI7Wdp6+7sXYqyAbeod
BrdxS8V16S38W6RbyMk7jjv36wyrSJttqWnmrjQBhWFbC5efkrHw5jW998ctUWsVuYow6i00Ste7
pih9dv8TnQy/Pf66RNSmGDOTX8BiHAiJIMz+QTYzWxuqywPrfly0rFiWeFZLBf9zwXJwdiT2HAfW
HmvhcltL5osxuy7c49HjQ1ZMsspknW1+qA5Ht38ALDH1Br+OCYTW4mxp/VLacYmaYVjsqDEMWx/0
V0XYGwvImIHrSg2mhKfy6YFUkN7ucTWMLYYakdSfA+3VY1rsqR0DMUV0EzTB5OceJW29XCLmlB4S
pgWHeKVQ2gV8L6WbLGz0mvMXlSplxikmZsEdHtlAdNdjGLHZsteXqcmjhtVb
=r8Oh
-----END PGP SIGNATURE-----

--------------09gakkfi9JNXzR6lGFsSHQF1--

