Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3E6606A336
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=cU9Dib0S
Received: from list by lists.xenproject.org with outflank-mailman.1512472.1704565 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ73i-0006R1-LQ; Thu, 03 Dec 2026 13:41:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512472.1704565; Thu, 03 Dec 2026 13:41:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ73i-0006Qu-I5; Thu, 03 Dec 2026 13:41:14 +0000
Received: by outflank-mailman (input) for mailman id 1512472;
 Thu, 03 Dec 2026 13:41:13 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23c232cae000c7df@swg.vates.tech>)
 id 1xZ73h-0006Qo-FI
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 13:41:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ73g-00GDKD-Rd
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 14:41:12 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23c232cae000c7df@swg.vates.tech>)
 id 6b117168-8faa-0a2a0a5109dd-0a2a4504a630-48
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:41:12 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23c232cae000c7df@swg.vates.tech>)
 id 6b117178-b57f-0a2a45040019-b9ff1c2286fb-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:41:12 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23c232cae000c7df.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 13:41:07 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 22831834D6;
 Thu,  3 Dec 2026 14:41:07 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=ivXMqbaCJw08W3aRY5HIhfDlK987RCS0/cj3uWWJ1ao=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=cU9Dib0S+up7l9MeehhgRlpn5jEUjfzcVya5GtsXoDN8hS0isHRmZF9L88jsoP9wHcgUOPkDy
 PhHA7NLR6caeqbL1K1TjO2+k3bUpir0+hidy86w8kWXUmc4lr79ka6V5tPq9MqVuQmbuLW/jIle
 MfrnGA9aKw3Y91l5GHRtrw9BYeFmlSkgZWw5MS3Huet0bx9lg8B8n96MC3QZLonP2RgxcUSDOHn
 zUK51n3tMpFMpnCnu+LRHxKVzPNWzSbzvVveh7jo/xWHi3anVpJn7xcmf7+zSFSPcf6jYlSyIAJ
 7FgcGZj2ConwfYuervMzFpjUszEn9kG9pf6XqO3U/CXw==
X-Zone-Loop: 8b8b1813b2d265c6240f87fd5d4404befe3581bad152
x-campaign-type: default
x-transaction-id: 4f4c6cdc-d2f6-474b-9323-281e796b54ea
x-swg-uid: 01-bb14d11a-2763-4b67-a290-f2d04fcfe348
X-Mailer: Sweego
Message-ID:
 <1796305267.8631fc262581453bbf619ec5b2062170.1a23c232cae000c7df@vates.tech>
x-swg-bid: 1796305267.8631fc262581453bbf619ec5b2062170.1a23c232cae000c7df
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 3 Dec 2026 14:41:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/5] x86/mm/kaslr: Allow memory regions to be
 randomized before setup_arch()
To: Borislav Petkov <bp@alien8.de>
Cc: xen-devel@lists.xenproject.org, x86@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Juergen Gross <jgross@suse.com>, Boris Ostrovsky <boris.ostrovsky@oracle.com>
References: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
 <20261130143650.113116-2-teddy.astie@vates.tech>
 <1796049448.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157@vates.tech>
 <20261203065338.GCaxER8oPY2PHBAmv5@fat_crate.local>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261203065338.GCaxER8oPY2PHBAmv5@fat_crate.local>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------YzDMx07zmtNawN2K01029hH5"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796305267332
X-purgate-ID: tlsNG-ebf023/1796305272-510DDB50-A9AEDB69/0/0
X-purgate-type: clean
X-purgate-size: 7512
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------YzDMx07zmtNawN2K01029hH5
Content-Type: multipart/mixed; boundary="------------CTxYmivz80AB6gHqRdU0Pzyv";
 protected-headers="v1"; hp="clear"
Message-ID: <e3c312bd-53ef-467a-8220-0dbf1b2b1231@vates.tech>
Date: Thu, 3 Dec 2026 14:41:06 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/5] x86/mm/kaslr: Allow memory regions to be
 randomized before setup_arch()
To: Borislav Petkov <bp@alien8.de>
Cc: xen-devel@lists.xenproject.org, x86@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Juergen Gross <jgross@suse.com>, Boris Ostrovsky <boris.ostrovsky@oracle.com>
References: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
 <20261130143650.113116-2-teddy.astie@vates.tech>
 <1796049448.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157@vates.tech>
 <20261203065338.GCaxER8oPY2PHBAmv5@fat_crate.local>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261203065338.GCaxER8oPY2PHBAmv5@fat_crate.local>

--------------CTxYmivz80AB6gHqRdU0Pzyv
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMDMvMTIvMjAyNiDDoCAwNzo1NSwgQm9yaXNsYXYgUGV0a292IGEgw6ljcml0wqA6DQo+
IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDAzOjM2OjQ3UE0gKzAxMDAsIFRlZGR5IEFzdGll
IHdyb3RlOg0KPj4ga2VybmVsX3JhbmRvbWl6ZV9tZW1vcnkoKSBpcyBjYWxsZWQgZnJvbSBz
ZXR1cF9hcmNoKCksIHdoaWNoIHdvcmtzDQo+PiBiZWNhdXNlIG9uIGJhcmUgbWV0YWwsIHRo
ZSBkaXJlY3QgbWFwIGlzIG9ubHkgcG9wdWxhdGVkIG9uIGRlbWFuZCBieQ0KPj4gdGhlIGVh
cmx5IHBhZ2UgZmF1bHQgaGFuZGxlciB1bnRpbCBpbml0X21lbV9tYXBwaW5nKCkuDQo+Pg0K
Pj4gVGhpcyBpc24ndCB0aGUgY2FzZSBmb3IgWGVuIFBWLCB3aGVyZSB0aGUgZGlyZWN0IG1h
cCBpcyBidWlsdCBlYXJseQ0KPj4gaW4geGVuX3N0YXJ0X2tlcm5lbCgpIGFuZCB1c2VkIHJp
Z2h0IGF3YXksIHNvIHRoZSByZWdpb25zIG5lZWQgdG8gYmUNCj4+IHJhbmRvbWl6ZWQgYmVm
b3JlIHRoYXQuDQo+Pg0KPj4gTWFrZSBrZXJuZWxfcmFuZG9taXplX21lbW9yeSgpIGEgbm8t
b3Agb25jZSB0aGUgcmVnaW9ucyBoYXZlIGJlZW4NCj4+IHJhbmRvbWl6ZWQsIHNvIHRoYXQg
YW4gZWFybHkgY2FsbGVyIGlzbid0IG92ZXJyaWRkZW4gYnkgc2V0dXBfYXJjaCgpLg0KPj4g
V2FybiBpZiB0aGUgZGlyZWN0IG1hcCByZWdpb24gdHVybnMgb3V0IHRvIGJlIHRvbyBzbWFs
bCBmb3IgdGhlIGZpbmFsDQo+PiBtYXhfcGZuLg0KPiANCj4gRG8gbm90IGV4cGxhaW4gdGhl
IGRpZmYgaW4geW91ciBjb21taXQgbWVzc2FnZS4NCj4gDQo+PiBTaWduZWQtb2ZmLWJ5OiBU
ZWRkeSBBc3RpZSA8dGVkZHkuYXN0aWVAdmF0ZXMudGVjaD4NCj4+IEFzc2lzdGVkLWJ5OiBM
TE0NCj4gDQo+IFdlIGRvbid0IHVzZSB0aGF0IHRhZyBhbnltb3JlLg0KPiANCg0KT2ssIGxv
b2tzIGxpa2UgSSBtaXNzZWQgdGhlICJkb2NzOiByZW1vdmUgQXNzaXN0ZWQtYnkgcmVmZXJl
bmNlcyIgY2hhbmdlLg0KDQo+IEFuZCBzaW5jZSB5b3UncmUgdXNpbmcgQUksIGFzayBpdCB0
byB0aHJvdyB0aGlzIGNsdW1zeSB2ZXJzaW9uIHdpdGggYSBzdGF0aWMNCj4gYm9vbCBpbnRv
IGl0cyB2aXJ0dWFsIHRyYXNoIGNhbiBhbmQgdG8gdHJ5IGFnYWluLg0KPiANCj4gSXQgY2Fu
IHRyeSBhZ2FpbiBhbmQgYmUgbW9yZSBlbGVnYW50LiBEdW5ubywgcGVyaGFwcyBnYXRlIHRo
ZQ0KPiBrZXJuZWxfcmFuZG9taXplX21lbW9yeSgpIGNhbGwgaW4gc2V0dXBfYXJjaCgpIHVz
aW5nIFg4Nl9GRUFUVVJFX1hFTlBWIG9yDQo+IHdoYXRldmVyIGVsc2UgQ09ORklHIGd1bmsg
d2UgdXNlIG5vd2FkYXlzIGZvciB0aGlzIHR5cGUgb2YNCj4gWGVuLXNvbWV0aGluZy1ndWVz
dC10eXBlIGFuZCBwdXQgYSBjb21tZW50IG9udG9wIHdoeSB3ZSdyZSBkb2luZyB0aGF0Lg0K
PiANCg0KV2hpbGUgdGhpcyB2ZXJzaW9uIGlzIG5vdCBncmVhdCwgSSdtIG5vdCBjb252aW5j
ZWQgZ2F0aW5nIHRoZSB1c2VyIChpbiANCnNldHVwX2FyY2goKSkgd2l0aCBgWDg2X0ZFQVRV
UkVfWEVOUFZgIGlzIGEgZ29vZCBpZGVhIChldmVuIHRob3VnaCBpdCANCm1heSBiZSB0aGUg
bGVhc3Qgd29yc3Qgb3B0aW9uIHVudGlsIEkgZmlndXJlIG91dCBhIGJldHRlciBzb2x1dGlv
bikuDQogIGV4YW1wbGUuDQo+IA0KPiBBbmQgSSdtIG9wZW4gdG8gZXZlbiBiZXR0ZXIgc3Vn
Z2VzdGlvbnMuIFdobyBrbm93cywgaXQgbWlnaHQgc3VycHJpc2UgdXMuDQo+IA0KDQpPbmUg
c3VnZ2VzdGlvbiBvZiB0aGUgTExNIGlzDQogPiBtYWtlIGtlcm5lbF9yYW5kb21pemVfbWVt
b3J5KCkgdGFrZSB0aGUgZW5kIG9mIHBoeXNpY2FsIG1lbW9yeSBhcyBhbiANCmFyZ3VtZW50
LiBzZXR1cF9hcmNoKCkgd291bGQgcGFzcyBtYXhfcGZuLCBhbmQgWGVuIFBWIFBGTl9ET1dO
KE1BWE1FTSkuDQoNClRoYXQgc3RpbGwgbG9va3MgYSBiaXQgbGlrZSBhIGhhY2sgdGhvdWdo
Lg0KDQo+IFRoeC4NCj4gDQoNClRlZGR5DQo=

--------------CTxYmivz80AB6gHqRdU0Pzyv--

--------------YzDMx07zmtNawN2K01029hH5
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsRcXIFAwAAAAAACgkQZg+p0QLLz9AF
qwwAiWZaqTXVtW9QtP/rGXmvg3ZZkJAlaD02KGwHB/GeWBlAbj2o6bijl4oAozkdQuDuVh2k1DxY
A0AejT79ecNqDvmor40Omu6FNZjR85LuekCht6wIiUOizjBRq3/0m4P/FTBu/lUCE422TO0/irFL
SldaH/dah1orx3dCs03yKINDmbtD9iPw3GsFtB6oiBxwtyPGjnXrpfu3n/3Ccz9UyQjtG4u/9/WQ
Pg+f36aPjh/RCpldELvQZBIo5Ntoh80qNyMxV03Lqt49p5nd2+k3tVXCzuZ+bCzuGoJYFD5obh09
ycjpjAG4LnAICYqU9+nZ5r5v9f1XN7vh1HGvd/mksi8JebSkboz7bVAnzX1pQurwAwrjB9EzWDHc
tOfsi9vvd+dRQw4Jh0cZH04iQ4GDQ2WwF6bUqtauIc4X3hBB7pD8+gZR4SrqrJqe5cuc92rMXsMg
kWUlvhsp3X5c+R1v7tzHlUiXgNT5Qz95AM2Yaax0MhOMqnn2TF/eczvCSUYv
=CgSa
-----END PGP SIGNATURE-----

--------------YzDMx07zmtNawN2K01029hH5--

