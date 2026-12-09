Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4BA606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ccHPlde8
Received: from list by lists.xenproject.org with outflank-mailman.1519215.1707652 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFCu-0000Za-Ka; Wed, 09 Dec 2026 10:47:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519215.1707652; Wed, 09 Dec 2026 10:47:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFCu-0000ZT-HB; Wed, 09 Dec 2026 10:47:32 +0000
Received: by outflank-mailman (input) for mailman id 1519215;
 Wed, 09 Dec 2026 10:47:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a6a5570000b8db@swg.vates.tech>)
 id 1xbFCs-0000Yt-OU
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 10:47:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbFCs-00GrWz-4z
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:47:30 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a6a5570000b8db@swg.vates.tech>)
 id 6b1931ad-2eae-0a2a0a5409dd-0a2a45058038-48
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:47:30 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a6a5570000b8db@swg.vates.tech>)
 id 6b1931c1-4cb1-0a2a45050019-b9ff1c12a28f-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:47:30 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25a6a5570000b8db.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 09 Dec 2026 10:47:27 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id D11CC81F4D;
 Wed,  9 Dec 2026 11:47:26 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=nbs57DzY4vABTFYp/bHKEk4MRPxxMNzu4vBVoOAEQ/8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=ccHPlde8rshrSGFzY5AiIqe6B3wsfON7gMjujkt6M2sZvAPyQkmza261uHjpZN7Ib6JJUwtjv
 +F+pqUboKLeCyreqPS9HDxpUeYMtr4919EIzyYsdDfem6Pz/mphUeGI2g51T+LrFWHdDEbRUyLz
 THfujVIHLZ6z1X70+kROjgR8IVAGKAbENG33kI1b400xs99/PtX5UiPRfs0UrFFR3WWDAzM1fxI
 rfb2jKUrzQFv3rZTroXs6/uEstBBoJCsaSGAEDVl1i5O7B/51UoPSInBTtg60+Mg6NVBdoCs623
 I4g6EdCi5aTgE/hLlrZERY2cNVRAXU9/kZrbCM7AMacA==
X-Zone-Loop: ea746eac52f2b004799f60e8cce2cfde1b620004d6ba
x-campaign-type: default
x-transaction-id: 5feb082a-2e94-4609-9d09-64ecfa8e42bc
x-swg-uid: 01-e98100a6-6cf1-4dff-be2f-dca49326b8da
X-Mailer: Sweego
Message-ID:
 <1796813247.8631fc262581453bbf619ec5b2062170.1a25a6a5570000b8db@vates.tech>
x-swg-bid: 1796813247.8631fc262581453bbf619ec5b2062170.1a25a6a5570000b8db
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 9 Dec 2026 11:47:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: correct FNSTSW %ax
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
References: <86d84e99-fd5d-4210-b2e1-832ff63da612@suse.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <86d84e99-fd5d-4210-b2e1-832ff63da612@suse.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------p0Qlwgpgtl9PD64BwoNJbgMv"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796813246957
X-purgate-ID: tlsNG-c201ff/1796813250-F78BE2A1-5425DDCA/0/0
X-purgate-type: clean
X-purgate-size: 7537
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------p0Qlwgpgtl9PD64BwoNJbgMv
Content-Type: multipart/mixed; boundary="------------cgpu5Ac0aqj5ArQ730ky68Fp";
 protected-headers="v1"; hp="clear"
Message-ID: <4858865c-4c9b-4db9-8ade-d87733e4f6e0@vates.tech>
Date: Wed, 9 Dec 2026 11:47:26 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: correct FNSTSW %ax
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
References: <86d84e99-fd5d-4210-b2e1-832ff63da612@suse.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <86d84e99-fd5d-4210-b2e1-832ff63da612@suse.com>

--------------cgpu5Ac0aqj5ArQ730ky68Fp
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMDkvMTIvMjAyNiDDoCAxMDowMCwgSmFuIEJldWxpY2ggYSDDqWNyaXTCoDoNCj4gSXRz
IG1lbW9yeSBmb3JtLCB3aGljaCB3ZSB1c2UgaGVyZSwgaGFzIGJvdGggYSBkaWZmZXJlbnQg
bWFqb3Igb3Bjb2RlIGFuZA0KPiBhIGRpZmZlcmVudCBNb2RSL00ucmVnLg0KPiANCj4gRml4
ZXM6IDNmOWIwMWQ2NTEgKCJ4ODZlbXVsOiBtYWtlIGFsbCBGUFUgZW11bGF0aW9uIHVzZSB0
aGUgc3R1YiIpDQo+IE9TUy1TY2FubmVyLUlEOiBBTlQtMjAyNi1VNEkxNklGRA0KPiBTaWdu
ZWQtb2ZmLWJ5OiBKYW4gQmV1bGljaCA8amJldWxpY2hAc3VzZS5jb20+DQo+IC0tLQ0KPiBU
aGUgdGVzdCBoYXJuZXNzIGFkZGl0aW9uIGlzIHRha2VuIChzbGlnaHRseSBzaW1wbGlmaWVk
KSBmcm9tIEFudGhyb3BpYydzDQo+IHJlcG9ydC4gSSBoYXZlIG5vIGlkZWEgaG93IHRvIGlu
ZGljYXRlIHN1Y2ggYnkgd2hhdGV2ZXIgdGFnLg0KPiANCj4gLS0tIGEvdG9vbHMvdGVzdHMv
eDg2X2VtdWxhdG9yL3Rlc3RfeDg2X2VtdWxhdG9yLmMNCj4gKysrIGIvdG9vbHMvdGVzdHMv
eDg2X2VtdWxhdG9yL3Rlc3RfeDg2X2VtdWxhdG9yLmMNCj4gQEAgLTI3MTYsNiArMjcxNiwz
MCBAQCBpbnQgbWFpbihpbnQgYXJnYywgY2hhciAqKmFyZ3YpDQo+ICAgICAgIGVsc2UNCj4g
ICAgICAgICAgIHByaW50Zigic2tpcHBlZFxuIik7DQo+ICAgDQo+ICsgICAgcHJpbnRmKCIl
LTQwcyIsICJUZXN0aW5nIGZuc3RzdyAlYXguLi4iKTsNCj4gKyAgICBpZiAoIHN0YWNrX2V4
ZWMgJiYgY3B1X2hhc19mcHUgKQ0KPiArICAgIHsNCj4gKyAgICAgICAgdWludDE2X3QgZnN3
WzJdOw0KPiArDQo+ICsgICAgICAgIGFzbSB2b2xhdGlsZSAoICJmbmluaXRcblx0Ig0KPiAr
ICAgICAgICAgICAgICAgICAgICAgICAiZmxkelxuXHQiDQo+ICsgICAgICAgICAgICAgICAg
ICAgICAgICJmbnN0c3cgJTAiDQo+ICsgICAgICAgICAgICAgICAgICAgICAgIDogIj1tIiAo
ZnN3WzBdKSApOw0KPiArICAgICAgICBpbnN0clswXSA9IDB4ZGY7IGluc3RyWzFdID0gMHhl
MDsNCj4gKyAgICAgICAgcmVncy5laXAgPSAodW5zaWduZWQgbG9uZykmaW5zdHJbMF07DQo+
ICsgICAgICAgIHJlZ3MuZWF4ID0gMHgxMjM0NTY3ODsNCj4gKyAgICAgICAgcmMgPSB4ODZf
ZW11bGF0ZSgmY3R4dCwgJmVtdWxvcHMpOw0KPiArICAgICAgICBhc20gdm9sYXRpbGUgKCAi
Zm5zdHN3ICUwIiA6ICI9bSIgKGZzd1sxXSkgKTsNCj4gKyAgICAgICAgaWYgKCByYyAhPSBY
ODZFTVVMX09LQVkgfHwNCj4gKyAgICAgICAgICAgICBmc3dbMV0gIT0gZnN3WzBdIHx8DQo+
ICsgICAgICAgICAgICAgcmVncy5lYXggIT0gKDB4MTIzNDAwMDAgfCBmc3dbMF0pIHx8DQo+
ICsgICAgICAgICAgICAgcmVncy5laXAgIT0gKHVuc2lnbmVkIGxvbmcpJmluc3RyWzJdICkN
Cj4gKyAgICAgICAgICAgIGdvdG8gZmFpbDsNCj4gKyAgICAgICAgcHJpbnRmKCJva2F5XG4i
KTsNCj4gKyAgICB9DQo+ICsgICAgZWxzZQ0KPiArICAgICAgICBwcmludGYoInNraXBwZWRc
biIpOw0KPiArDQo+ICAgICAgIHByaW50ZigiJS00MHMiLCAiVGVzdGluZyBmbnN0ZW52IDQo
JWVjeCkuLi4iKTsNCj4gICAgICAgaWYgKCBzdGFja19leGVjICYmIGNwdV9oYXNfZnB1ICkN
Cj4gICAgICAgew0KPiAtLS0gYS94ZW4vYXJjaC94ODYveDg2X2VtdWxhdGUvZnB1LmMNCj4g
KysrIGIveGVuL2FyY2gveDg2L3g4Nl9lbXVsYXRlL2ZwdS5jDQo+IEBAIC00MzAsNyArNDMw
LDggQEAgaW50IHg4NmVtdWxfZnB1KHN0cnVjdCB4ODZfZW11bGF0ZV9zdGF0ZQ0KPiAgICAg
ICAgICAgICAgIGRzdC0+Ynl0ZXMgPSAyOw0KPiAgICAgICAgICAgICAgIGRzdC0+dHlwZSA9
IE9QX1JFRzsNCj4gICAgICAgICAgICAgICBkc3QtPnJlZyA9ICh2b2lkICopJnJlZ3MtPmF4
Ow0KPiAtICAgICAgICAgICAgZW11bGF0ZV9mcHVfaW5zbl9tZW1kc3QoYiwgcy0+bW9kcm1f
cmVnICYgNywgZHN0LT52YWwpOw0KPiArICAgICAgICAgICAgLyogTWVtb3J5IGZvcm0gaXMg
b3Bjb2RlIERELzcuICovDQo+ICsgICAgICAgICAgICBlbXVsYXRlX2ZwdV9pbnNuX21lbWRz
dCgweGRkLCA3LCBkc3QtPnZhbCk7DQo+ICAgICAgICAgICAgICAgYnJlYWs7DQo+ICAgICAg
ICAgICBjYXNlIDB4ZTggLi4uIDB4ZWY6IC8qIGZ1Y29taXAgJXN0TiAqLw0KPiAgICAgICAg
ICAgY2FzZSAweGYwIC4uLiAweGY3OiAvKiBmY29taXAgJXN0TiAqLw0KDQpSZXZpZXdlZC1i
eTogVGVkZHkgQXN0aWUgPHRlZGR5LmFzdGllQHZhdGVzLnRlY2g+DQoNClRlZGR5DQo=

--------------cgpu5Ac0aqj5ArQ730ky68Fp--

--------------p0Qlwgpgtl9PD64BwoNJbgMv
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsZMb4FAwAAAAAACgkQZg+p0QLLz9AF
9wv+JHTnxudKJfmd7pYOe5r6dJbVIcO3ERGegrAkQYkVEMjAvios04LSZW6hfTnUw91CIZORQN1N
diit263IAtQ2Za7ubfkkYt3UoYetq8rIOx2mFmdHmWmpMf5HZXpF1y/1RzanvVXKaAlHgw020lEz
BWB9LbS0It0r9LRQ+z13U7Vc0uInMFLpvGw8Tu9IcrJHMX0wOPieReHua2wlhr28im+ok+/Cnpxo
9JGMWYkjQUQ7ujj244oEDMI2jxlJyO+GH2lqIatu5AT6JUMNjxt6PigbVQZLf6Q0ErQWNc4zFEVt
IVf/lsLLpGteVPQ1CRT1XvSpeNCtbIh4wrhqJYcP55XywcdKzUq4FdyPzDpwh+8cZwOZlLcHvqXz
uTlHOrJKN+D/A1zWMHSpn3RS0kRFDeBhJrzajlYHQcQG6o0eVI56wIgOMKXtLii8+WRaYw91RqBY
pt2ILSSuAOYE5L2fBmUFasdr7kPFJ+Dn1cvG4uR9/DfD4qYggSGREqm4WZ5n
=wcyP
-----END PGP SIGNATURE-----

--------------p0Qlwgpgtl9PD64BwoNJbgMv--

