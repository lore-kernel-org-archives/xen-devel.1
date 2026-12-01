Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C248C606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=tMMdauQr
Received: from list by lists.xenproject.org with outflank-mailman.1508975.1701830 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgp-0006ZF-Tb; Tue, 01 Dec 2026 17:30:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508975.1701830; Tue, 01 Dec 2026 17:30:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgp-0006Z2-QX; Tue, 01 Dec 2026 17:30:51 +0000
Received: by outflank-mailman (input) for mailman id 1508975;
 Tue, 01 Dec 2026 17:30:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a232a8b9420008d13@swg.vates.tech>)
 id 1xYRgo-0006Rk-0E
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgn-00A1VY-Ch
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:49 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a232a8b9420008d13@swg.vates.tech>)
 id 6b0f0424-e002-0a2a0a5209dd-0a2a4508a8ae-36
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:49 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a232a8b9420008d13@swg.vates.tech>)
 id 6b0f0449-f659-0a2a45080019-b9ff1c12aad7-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:49 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a232a8b9420008d13.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 17:30:48 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 37F0C81B9B;
 Tue,  1 Dec 2026 18:30:47 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=M6+SYXILwYOA02Zogje55nJDCfLAfZgvamN5ymQ4Jl8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=tMMdauQrcd9x3y9F+8BP4RWTR46hGQQ/dSVViNaQMjIglrAGCBe6FGYSGI8tTRyqOQHcLLC43
 42nDuzGAEEDhSApeJmKZBHK6jjk5x7qXnidoEEwqRKF6yeRF5as3efnC0QqRq9z+JmlWZSuQx6M
 TbYPHVvE6PESDdzFsb1X0uqhRRUH7pml/2FRou0+4t4KblEdIfAVRRXH306oAUQJMd1vEObjFUP
 hjxKY1jBo8ZMSspsakhYwPOcLTbnETK7JtWVFb3PIpKkHTjIKeH7TEMMYXW6CYbuKKTLz6VLEzY
 d/C0CIRrwMwY8Cu1XTTuigrGihwl3gvmAKD1xXvdo7HA==
X-Zone-Loop: 3bb2dbabe9d6489567c1106586d4721d19a61eec8ed2
x-campaign-type: default
x-transaction-id: 7fedd5a7-d36d-4e5a-a481-e18030b32028
x-swg-uid: 01-18222d0e-4f9c-4484-a415-3f66b9686ff1
X-Mailer: Sweego
Message-ID:
 <1796146248.8631fc262581453bbf619ec5b2062170.1a232a8b9420008d13@vates.tech>
x-swg-bid: 1796146248.8631fc262581453bbf619ec5b2062170.1a232a8b9420008d13
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 1 Dec 2026 18:30:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpu-policy: Hide XSAVES from guests by default
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Chunjie Zhu <chunjie.zhu@citrix.com>, Jan Beulich <jbeulich@suse.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
References: <20261201154139.953722-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261201154139.953722-1-andrew.cooper3@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------LJgCyLmGws0c03des0eE04Uv"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796146247350
X-purgate-ID: tlsNG-c1860d/1796146249-CE94287B-663CD913/0/0
X-purgate-type: clean
X-purgate-size: 7390
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------LJgCyLmGws0c03des0eE04Uv
Content-Type: multipart/mixed; boundary="------------m32ZObeKo8yKbtSzWwtGy1yA";
 protected-headers="v1"; hp="clear"
Message-ID: <732d8f46-7f1e-4311-b3be-4bc2bea42409@vates.tech>
Date: Tue, 1 Dec 2026 18:30:46 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpu-policy: Hide XSAVES from guests by default
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Chunjie Zhu <chunjie.zhu@citrix.com>, Jan Beulich <jbeulich@suse.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
References: <20261201154139.953722-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261201154139.953722-1-andrew.cooper3@citrix.com>

--------------m32ZObeKo8yKbtSzWwtGy1yA
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMDEvMTIvMjAyNiDDoCAxNjo0MywgQW5kcmV3IENvb3BlciBhIMOpY3JpdMKgOg0KPiBU
aGVyZSBpcyBhIGxvdCBvZiB3b3JrIHN0aWxsIHJlcXVpcmVkIGZvciBYZW4gdG8gc3VwcG9y
dCBzdXBlcnZpc29yIHhzdGF0ZXMsDQo+IGFuZCBYZW4gZG9lcyBub3QgcGVybWl0IGFueSBi
aXRzIHRvIGJlIHNldCBpbiBNU1JfWFNTLiAgVGhpcyBtYWtlcyBYU0FWRVMNCj4gZXF1aXZh
bGVudCB0byBYU0FWRUMuDQo+IA0KPiBJbiBwcmluY2lwbGUgdGhpcyBpcyBzYWZlIChhbmQg
aXMgaG93IEFNRCBaZW4xLzIgQ1BVcyBtYW5pZmVzdCBpbiBwcmFjdGljZSksDQo+IGJ1dCBI
eXBlci1WIG9iamVjdHMgdG8gc2VlaW5nIFhTQVZFUyB3aXRob3V0IHRoZSAiZW5hYmxlIFhT
QVZFUy9YUlNUT1JTIg0KPiBzZWNvbmRhcnkgZXhlY3V0aW9uIGNvbnRyb2wgb24gSW50ZWwg
c3lzdGVtcy4gIFRoZSBvYmplY3Rpb24gaXMgbGVnaXRpbWF0ZSwNCj4gYW5kIGFyaXNlcyBi
ZWNhdXNlIG5lc3RlZCB2aXJ0dWFsaXNhdGlvbiBoYXMgc2VlbiBubyByZWFsIHdvcmsgaW4g
bW9yZSB0aGFuIGENCj4gZGVjYWRlLg0KPiANCj4gV2UgY2Fubm90IHZpYWJseSBmaXggdGhl
IG5lc3RlZCB2aXJ0IGFzcGVjdCBiZWZvcmUgaGF2aW5nIHJlZ3VsYXIgc3VwcG9ydCBpbg0K
PiBwbGFjZSwgc28gaGlkZSBYU0FWRVMgaW4gdGhlIHNob3J0IHRlcm0gdW50aWwgc3VwcG9y
dCBpcyBpbiBhIGJldHRlciBzdGF0ZS4NCj4gDQo+IFJlcG9ydGVkLWJ5OiBDaHVuamllIFpo
dSA8Y2h1bmppZS56aHVAY2l0cml4LmNvbT4NCj4gU2lnbmVkLW9mZi1ieTogQW5kcmV3IENv
b3BlciA8YW5kcmV3LmNvb3BlcjNAY2l0cml4LmNvbT4NCj4gLS0tDQo+IENDOiBKYW4gQmV1
bGljaCA8amJldWxpY2hAc3VzZS5jb20+DQo+IENDOiBSb2dlciBQYXUgTW9ubsOpIDxyb2dl
ckB4ZW5wcm9qZWN0Lm9yZz4NCj4gQ0M6IFRlZGR5IEFzdGllIDx0ZWRkeS5hc3RpZUB2YXRl
cy50ZWNoPg0KPiAtLS0NCj4gICB4ZW4vaW5jbHVkZS9wdWJsaWMvYXJjaC14ODYvY3B1ZmVh
dHVyZXNldC5oIHwgMiArLQ0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwg
MSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL3hlbi9pbmNsdWRlL3B1YmxpYy9h
cmNoLXg4Ni9jcHVmZWF0dXJlc2V0LmggYi94ZW4vaW5jbHVkZS9wdWJsaWMvYXJjaC14ODYv
Y3B1ZmVhdHVyZXNldC5oDQo+IGluZGV4IGZiNjU1NDgzODFhYi4uMTY0MjNkMThmNTMzIDEw
MDY0NA0KPiAtLS0gYS94ZW4vaW5jbHVkZS9wdWJsaWMvYXJjaC14ODYvY3B1ZmVhdHVyZXNl
dC5oDQo+ICsrKyBiL3hlbi9pbmNsdWRlL3B1YmxpYy9hcmNoLXg4Ni9jcHVmZWF0dXJlc2V0
LmgNCj4gQEAgLTE4MSw3ICsxODEsNyBAQCBYRU5fQ1BVRkVBVFVSRShBRERSX01TS19FWFQs
ICAzKjMyKzMwKSAvKkEgIEFkZHJlc3MgTWFzayBFeHRlbnRpb25zICovDQo+ICAgWEVOX0NQ
VUZFQVRVUkUoWFNBVkVPUFQsICAgICAgNCozMisgMCkgLypBICBYU0FWRU9QVCBpbnN0cnVj
dGlvbiAqLw0KPiAgIFhFTl9DUFVGRUFUVVJFKFhTQVZFQywgICAgICAgIDQqMzIrIDEpIC8q
QSAgWFNBVkVDL1hSU1RPUkMgaW5zdHJ1Y3Rpb25zICovDQo+ICAgWEVOX0NQVUZFQVRVUkUo
WEdFVEJWMSwgICAgICAgNCozMisgMikgLypBICBYR0VUQlYgd2l0aCAlZWN4PTEgKi8NCj4g
LVhFTl9DUFVGRUFUVVJFKFhTQVZFUywgICAgICAgIDQqMzIrIDMpIC8qUyAgWFNBVkVTL1hS
U1RPUlMgaW5zdHJ1Y3Rpb25zICovDQo+ICtYRU5fQ1BVRkVBVFVSRShYU0FWRVMsICAgICAg
ICA0KjMyKyAzKSAvKnMgIFhTQVZFUy9YUlNUT1JTIGluc3RydWN0aW9ucyAqLw0KPiAgIFhF
Tl9DUFVGRUFUVVJFKFhGRCwgICAgICAgICAgIDQqMzIrIDQpIC8qICAgTVNSX1hGRHssX0VS
Un0gKGVYdGVuZGVkIEZlYXR1cmUgRGlzYWJsZSkgKi8NCj4gICANCj4gICAvKiBJbnRlbC1k
ZWZpbmVkIENQVSBmZWF0dXJlcywgQ1BVSUQgbGV2ZWwgMHgwMDAwMDAwNzowLmVieCwgd29y
ZCA1ICovDQo+IA0KPiBiYXNlLWNvbW1pdDogMDkxZDNjMjAwMjgxZWE0NDg0NmNjZGYxZTVk
Mzk5ODUzMjFjNjQzZQ0KDQpSZXZpZXdlZC1ieTogVGVkZHkgQXN0aWUgPHRlZGR5LmFzdGll
QHZhdGVzLnRlY2g+DQo=

--------------m32ZObeKo8yKbtSzWwtGy1yA--

--------------LJgCyLmGws0c03des0eE04Uv
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsPBEYFAwAAAAAACgkQZg+p0QLLz9Ar
oQwAg9QcxmH+/xg4ZhCHyJLj6f7UKn51lQNjf1B7aA9/h1WLLYKRUOxaI5K2PcLLmDiE95KeOJDt
4LI6NwItqWrPFRplld1MK7lk96NBiumqfk6wm0pQKydeiOfrR5t1/2m7EqlRFKqRbFwnkUqeATY6
U8XHZaS6x5lSzf6PibFtVUo0NVLAiX06PlBCMxPUeH4PolLhHqXFDQo9pb897J9jKvtmGxBF1M0U
kPEUxbHRXP5pzxJWeWnx8uB+U/85ZcjWiYApeKU+fI0Px2eFm5O4dtphPslPhXlpjv3ew+55qLnA
Z3NXd2f3V7DPOZX6rMscJukIWAc5wavPjqHXKsrRVARKzeFy4ZWMTFWEf7HRmT0CPiKUMfhxxww9
Igft4Yv13nPDsRLZBRMXPDMX4L7QAsRHfrggIo8WvfCUVp/O6oocrHXUoFhfGR60NuVhs9FwZDW/
XbwRCwBj49QDMoWmVutnYys4euqJyzju7j6jDH0MqQJZdzGDzhZAwYeInaUt
=5Z+B
-----END PGP SIGNATURE-----

--------------LJgCyLmGws0c03des0eE04Uv--

