Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FC1606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=qSC8Uyuj
Received: from list by lists.xenproject.org with outflank-mailman.1534494.1715844 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdq2o-0000t2-Un; Wed, 16 Dec 2026 14:31:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534494.1715844; Wed, 16 Dec 2026 14:31:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdq2o-0000sv-S0; Wed, 16 Dec 2026 14:31:50 +0000
Received: by outflank-mailman (input) for mailman id 1534494;
 Wed, 16 Dec 2026 14:31:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f442f7f00072f0@swg.vates.tech>)
 id 1xdq2n-0000sp-Ki
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:31:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdq2n-003rZ6-1O
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:31:49 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f442f7f00072f0@swg.vates.tech>)
 id 6b22a0c8-2eae-0a2a0a5409dd-0a2a4503d34a-36
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:31:49 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f442f7f00072f0@swg.vates.tech>)
 id 6b22a0d4-fae8-0a2a45030019-b9ff1c12a4db-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:31:48 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f442f7f00072f0.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 14:31:44 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 07C799201DA;
 Wed, 16 Dec 2026 14:31:44 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=ILGQAMIerW2rsRrBJbJC8nR4LeZ6KYwhDEqDoqJzsxs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=qSC8UyujhfSzFplJHq60GOeY/OxcqdqCTmDazxersSVewOU9JrVw9F6dHG+1cSx4dg8JRC9wR
 ClvWf2qLieyb6q1aruRSlaL+sLs+pUhxPJ5GdG8ZhGJG7aVb67ZbcDoy9wz4yXyq9ike0fgHM68
 8aMVNb3PBLpT+mACbSlL6JIRWvF8uiEmFhnT1+lcKv5Siv0ohg08Df5IPf0N2WAYw4accuXixOQ
 a2wsy4Lz/lZG62nsZjP7/4BB8h65CRozwxAqifIB2MGub661YfUhEUvtUtSm6GR0U0E6gjW9n6y
 xtqhL1FLaPZbZlk8c2aOtgQSQAX3Kbcg2XJ25LrhHvSg==
X-Zone-Loop: 95170fc23a19f2c17bcc6c6aba545ee420ab0d7dd289
x-campaign-type: default
x-transaction-id: 0cb20e3b-4dbb-485f-8534-7828b6c1e4d9
x-swg-uid: 01-de45c400-da4d-48f6-9dd9-0cd2cdfbcb3c
X-Mailer: Sweego
Message-ID:
 <1797431504.8631fc262581453bbf619ec5b2062170.1a27f442f7f00072f0@vates.tech>
x-swg-bid: 1797431504.8631fc262581453bbf619ec5b2062170.1a27f442f7f00072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 16 Dec 2026 15:31:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] Fix wrong xcr0 observed by guests
To: Andrew Cooper <andrew.cooper3@citrix.com>, xen-devel@lists.xenproject.org
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Jan Beulich <jan@xenproject.org>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <7fa7ae9b-5f2b-4f0d-b7d3-36334c4ae2fe@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <7fa7ae9b-5f2b-4f0d-b7d3-36334c4ae2fe@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------emCiG84gImAP2eQkYSFmYzT3"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797431504184
X-purgate-ID: tlsNG-33051d/1797431508-768FA4E9-5025D2D1/0/0
X-purgate-type: clean
X-purgate-size: 9757
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------emCiG84gImAP2eQkYSFmYzT3
Content-Type: multipart/mixed; boundary="------------E2VEQOmdbXRb3GmsW8YSd58H";
 protected-headers="v1"; hp="clear"
Message-ID: <3d83d73c-13d3-4829-8fe7-2d633f4cdbb6@vates.tech>
Date: Wed, 16 Dec 2026 15:31:43 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] Fix wrong xcr0 observed by guests
To: Andrew Cooper <andrew.cooper3@citrix.com>, xen-devel@lists.xenproject.org
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Jan Beulich <jan@xenproject.org>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <7fa7ae9b-5f2b-4f0d-b7d3-36334c4ae2fe@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <7fa7ae9b-5f2b-4f0d-b7d3-36334c4ae2fe@citrix.com>

--------------E2VEQOmdbXRb3GmsW8YSd58H
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTYvMTIvMjAyNiDDoCAxNDowNywgQW5kcmV3IENvb3BlciBhIMOpY3JpdMKgOg0KPiBP
biAxNC8xMi8yMDI2IDM6NDkgcG0sIFRlZGR5IEFzdGllIHdyb3RlOg0KPj4gVGhpcyBzZXJp
ZXMgZml4ZXMgc29tZSBpc3N1ZXMgYXJvdW5kIHhjcjAgaGFuZGxpbmcgaW4gWGVuLg0KPj4N
Cj4+IEludGVsIFNETSBhbmQgQU1EIEFQTSBib3RoIGRlZmluZSB4Y3IwPTEgKFg4NykgYXMg
cmVzZXQgdmFsdWVzLA0KPj4gYWx0aG91Z2ggWGVuIHdhcyBpbmNvcnJlY3RseSBjb25zaWRl
cmluZyB4Y3IwPTMgKFg4NyB8IFNTRSkgaW5zdGVhZC4NCj4+IFRoaXMgY2FuIGNhdXNlIGlz
c3VlcyBpbiBjYXNlIHRoZSBndWVzdCBvYnNlcnZlIHRoaXMgaW5jb25zaXN0ZW5jeSBbMV0u
DQo+Pg0KPj4gQW5vdGhlciBpc3N1ZSBpcyB0aGF0IGlmIHRoZSBndWVzdCBoYXNuJ3QgZG9u
ZSB4c2V0YnYgeWV0LCB0aGUgeGNyMA0KPj4gdmFsdWUgcmV0dXJuZWQgYnkgYSBlbXVsYXRl
ZCB4Z2V0YnYgaXMgMCAoYXMgaXQncyBhIHNlbnRpbmVsIHZhbHVlIGZvcg0KPj4gInhjcjAg
aGFzbid0IGJlZW4gc2V0IHlldCIsIGJ1dCBpcyBhY3R1YWxseSBub3QgYSBhcmNoaXRlY3R1
cmFsbHkNCj4+IHZhbGlkIG9uZSkuDQo+Pg0KPj4gWzFdIGh0dHBzOi8vZ2l0aHViLmNvbS91
bmlrcmFmdC91bmlrcmFmdC9wdWxsLzIwMjANCj4+DQo+PiBUZWRkeSBBc3RpZSAoMik6DQo+
PiAgICB4ODY6IFVzZSBYODZfWENSMF9YODcgYXMgeGNyMCByZXNldCB2YWx1ZQ0KPj4gICAg
eDg2ZW11bDogRml4IHg4NmVtdWxfcmVhZF94Y3IwIGluY29ycmVjdGx5IHJlcG9ydGluZyB4
Y3IwPTANCj4gDQo+IEluIG9yZGVyIHRvIGZpeCB0aGlzIG5pY2VseSwgSSB0aGluayB3ZSBu
ZWVkIHRoZSBzYW1lIGh5cGVyY2FsbA0KPiByZWFycmFuZ2VtZW50IHRoYXQgd2UndmUgYmVl
biB3YW50aW5nIGZvciBBTVggdG9vLg0KPiANCj4gV2UgaGF2ZSBhIGdlbmVyYWwgb3JkZXIt
b2Ytc2V0dXAgcHJvYmxlbS7CoCBSaWdodCBub3csIHdoYXQgaGFwcGVucyBpczoNCj4gDQo+
IDEpIFhFTl9ET01DVExfY3JlYXRlZG9tYWluDQo+IDIpIFhFTl9ET01DVExfbWF4X3ZjcHVz
DQo+IA0KPiBhbmQgYXQgc29tZSBwb2ludCBsYXRlciwNCj4gMykgWEVOX0RPTUNUTF9zZXRf
Y3B1X3BvbGljeQ0KPiANCj4gDQo+IEZvciBBTVgsIHRoZSB0aWxlIHN0YXRlIGlzIDhrIGFu
ZCB3ZSByZWFsbHkgd2FudCB0byBrbm93IHdoZXRoZXIgdGhlDQo+IGRvbWFpbiBpcyBnb2lu
ZyB0byBiZSBjb25maWd1cmVkIHRvIHVzZSBpdCwgcmF0aGVyIHRoYW4gaGF2aW5nIHRvDQo+
IGFsbG9jYXRlIHRoZSB3b3JzdCBjYXNlLsKgIFRoZSBwYXRjaCBzZXJpZXMgdXNlcyByZWFs
bG9jKCkgaW4NCj4gc2V0X2NwdV9wb2xpY3kgdG8gbWl0aWdhdGUgdGhpcyBjYXNlLCBidXQg
SSByZWFsbHkgZGlzbGlrZSB0aGUgc2lkZQ0KPiBlZmZlY3QgKGl0J3MgYSBsYXllcmluZyB2
aW9sYXRpb24pLCBhbmQgaW5zdGVhZCBzdWdnZXN0ZWQgdGhhdCB3ZQ0KPiByZW9yZGVyIHNl
dF9jcHVfcG9saWN5IGFoZWFkIG9mIG1heF92Y3B1cy4NCj4gDQo+IEJ1dCBpdCBvY2N1cnMg
dG8gbWUgdGhhdCB0aGUgc2FtZSBpcyB0cnVlIGZvciBYQ1IwLsKgIFdoZXRoZXIgWENSMCBp
cw0KPiBhdmFpbGFibGUgdG8gdGhlIGd1ZXN0IGRlcGVuZHMgb24gd2hldGhlciB0aGUgQ1BV
IHBvbGljeSBvZmZlcnMgWFNBVkUgb3INCj4gbm90LsKgIE1vc3Qgb3RoZXIgIm5ldyByZWdp
c3RlciIgc3RhdGUgaXMgMCBpZiB1bnVzZWQgd2hpY2ggbWVhbnMgeW91IGNhbg0KPiBnZW5l
cmFsbHkgZ2V0IGF3YXkgd2l0aCBzaW1wbHkgbm90IGxldHRpbmcgdGhlIGd1ZXN0IHdyaXRl
IHRvIGl0IChiYXNlZA0KPiBvbiBmZWF0dXJlcykuDQo+IA0KPiBYQ1IwIGlzIG9kZCBpbnNv
ZmFyIGFzIGl0IGFyY2hpdGVjdHVyYWxseSBjYW5ub3QgYmUgbm9uLXplcm8sIHlldCBpdA0K
PiBhbHNvIGRvZXNuJ3QgZXhpc3QgaWYgdGhlIGd1ZXN0IGlzbid0IG9mZmVyZWQgWFNBVkUu
wqAgUmVhbGx5LCBpdCBtdXN0DQo+IG5vdCBiZSAxIGlmIHRoZSBndWVzdCBpc24ndCBvZmZl
cmVkIFhTQVZFLCBhbmQgbXVzdCBub3QgYmUgMCBpZiB0aGUNCj4gZ3Vlc3QgaXMgb2ZmZXJl
ZCBYU0FWRS7CoCBBbmQgd2UgbXVzdCBub3QgY2hhbmdlIGl0IGFzIGEgc2lkZSBlZmZlY3Qg
b2YNCj4gY2FsbGluZyBzZXRfY3B1X3BvbGljeSAocmVhbGxvYygpIGF0IGxlYXN0IHdhcyBh
IGhpZGRlbiBkZXRhaWwgYmVoaW5kDQo+IHRoZSBndWVzdCdzIGJhY2ssIGJ1dCBYQ1IwIGlz
IGd1ZXN0IHZpc2libGUgc3RhdGUpLg0KPiANCg0KUmVnYXJkaW5nIHhjcjAgPSAwIGluIFhl
bi4gRm9yIGNvbnNpc3RlbmN5LCBJIHdvdWxkIHByZWZlciBoYXZpbmcgeGNyMCANCiE9IDAg
ZXZlbiBvbiAhY3B1X2hhc194c3RhdGUgY2FzZXMgKGluIHRoaXMgY2FzZSwgdGhpcyBmaWVs
ZCBpcyBub3QgDQpkaXJlY3RseSB1c2VkLCBhdCBsZWFzdCBub3QgZXhwZWN0ZWQgdG8gYmUp
LiBJIGhhdmUgdGhlIGNoYW5nZSBmb3IgaXQgDQpsb2NhbGx5LCBpdCBoZWxwcyBhdm9pZGlu
ZyBhIGJ1bmNoIG9mIChvdGhlcikgY29ybmVyIGNhc2VzLCBtb3JlIA0Kc3BlY2lmaWNhbGx5
LCB0aGF0IGhlbHBzIG1ha2luZyB0aGUgeGNyMC94Y3IwX2FjY3VtIGNvbXB1dGF0aW9uIG1v
cmUgDQpjb25zaXN0ZW50Lg0KDQpUaGUgaWRlYSBpcyB0aGUgdXNlIHRoYXQgdG8gdGhlbiBy
ZW1vdmUgdGhlIGB4Y3IwX2FjY3VtIHwgWFNUQVRFX0ZQX1NTRWAgDQphbmQgYHYtPmFyY2gu
eGNyMCA/OiBYU1RBVEVfRlBfU1NFYCAiaGFjayIgYnkgYWx3YXlzIGhhdmluZyBhIGNvbnNp
c3RlbnQgDQp2YWx1ZSBpbiBlYWNoLiBUaG91Z2gsIHlvdXIgcHJvcG9zYWwgYXJvdW5kIHVz
aW5nIGZ4c2F2ZS9meHJzdG9yIA0Kd2hlbmV2ZXIgcG9zc2libGUgY2FuIHNpZGVzdGVwcyB0
aGVzZSBjYXNlcyBvZiB4Y3IwKF9hY2N1bSk9PTAgd2hlbiB3ZSANCmRvbid0IGhhdmUgeHNh
dmUgaW4gdGhlIGd1ZXN0Lg0KDQpTbyBpbiBwcmFjdGljZSwgaXQgbWF5IG5vdCBiZSBzdHJp
Y3RseSBuZWNlc3NhcnksIGJ1dCBJIHRoaW5rIGl0IHdvdWxkIA0KYmUgcHJlZmVyYWJsZSB0
byBlbnN1cmUgaXQgaXMgYWx3YXlzIGNvbnNpc3RlbnQuDQoNCj4gDQo+IEFueXdheSwgSSB0
aGluayB3ZSBzaG91bGQgdGFrZSB0aGUgcGx1bmdlIGFuZCByZW9yZGVyIHRoZSBoeXBlcmNh
bGxzLg0KPiBGb3IgZG9tYWluIGNyZWF0aW9uIGl0cyBmYWlybHkgc2ltcGxlLsKgIEZvciBt
aWdyYXRpb24sIGEgbGl0dGxlIG1vcmUNCj4gY29tcGxpY2F0ZWQgYmVjYXVzZSBtYXhfdmNw
dXMgd2lsbCBoYXZlIHRvIG1vdmUgaW50byB0aGUgY2FsbGJhY2sgYXQgdGhlDQo+IGVuZCBv
ZiB0aGUgaGVhZGVyIGJsb2NrLg0KPiANCg0KQUlVSSwgd2Ugd291bGQgd2FudCB0aGUgcG9s
aWN5IHRvIGJlIGtub3duIChhbmQgaW1tdXRhYmxlKSBhdCB0aGUgdGltZSANCm9mIG1heF92
Y3B1czsgd2hpY2ggd291bGQgcmVmYWN0b3IgKG9yIGRyb3ApIHF1aXRlIGEgbG90IG9mIHN0
dWZmIGFyb3VuZCANCiJwb2xpY3lfY2hhbmdlZCIgY2FsbGJhY2tzLg0KDQpJIHRoaW5rIHRo
YXQncyBhIGdvb2QgaWRlYSwgYnV0IEkgd291bGQgcHJlZmVyIHNwbGl0dGluZyBpdCBmcm9t
IA0KeGNyMC1zcGVjaWZpYyBjaGFuZ2VzIChvciBwdXR0aW5nIGl0IGluIHRoZSBvdGhlciBw
YXJ0IG9mIHRoZSBzZXJpZXMpLg0KDQo+IElzIHRoaXMgc29tZXRoaW5nIHlvdSBjb3VsZCBs
b29rIGludG8/DQo+IA0KPiB+QW5kcmV3DQoNCkkgY2FuIHRyeS4NCg0KVGVkZHkNCg==

--------------E2VEQOmdbXRb3GmsW8YSd58H--

--------------emCiG84gImAP2eQkYSFmYzT3
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsioM8FAwAAAAAACgkQZg+p0QLLz9BO
AAv/V+gBrb3glaSQtWBkuBnpRfVs4hlsWr/K0a8hX+kVIckV6ZFZFuAXTwjz9R/yOA4Q6MSFaubX
sxf7VYTTNlbLK8h7+HeeloZMGY1JikL75piOz7rNwaE1vS8hKeIqeaqURtdN68yB9izwgPrR8ov+
iSC2mGeQ5U++GYFCZFHhtayIGenQCsuzYvxN6CmhUolv3/QZskph2Ky2JvvaEzG87HiVmxezh3Hr
lNeTwfYNiIqisYWbm/hssMaxTAR9OuK7JCwwRRu4sEDhTmTQCihUM3gDmC5W627QAxGpt2aE709B
Lysd4ZG6EN9f+c6x0RqOI4UlhQ2iOxTbDTng8uXR0kvb1vawVfo+Sq08DYeS6mbgKJyqo0Qp0KIc
zCjWcPBQ/HAgTsFeox5QVEIrkUoatqszWvvnl3mylEIEUGrMYgTsBjEjftN3qpIOuine87v8Ky1j
YRuFBtiq5eEUWV3AVXFJ9IxqLRr18HpE4MMr6w3NImJExvLiNgXzFJ7jcR8k
=jCOR
-----END PGP SIGNATURE-----

--------------emCiG84gImAP2eQkYSFmYzT3--

