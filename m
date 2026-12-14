Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6F2606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=IBpkXTKG
Received: from list by lists.xenproject.org with outflank-mailman.1530804.1713425 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCSm-0005ui-AJ; Mon, 14 Dec 2026 20:16:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530804.1713425; Mon, 14 Dec 2026 20:16:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCSm-0005ua-6v; Mon, 14 Dec 2026 20:16:00 +0000
Received: by outflank-mailman (input) for mailman id 1530804;
 Mon, 14 Dec 2026 20:15:58 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2763282060003d11@swg.vates.tech>)
 id 1xdCSj-0005uU-7T
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:15:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCSi-003nPY-4a
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:15:56 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2763282060003d11@swg.vates.tech>)
 id 6b204e55-e002-0a2a0a5209dd-0a2a4506e236-28
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:15:55 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2763282060003d11@swg.vates.tech>)
 id 6b204e7b-195a-0a2a45060019-b9ff1c228b27-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:15:55 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2763282060003d11.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 20:15:51 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 6A8BD81DB3;
 Mon, 14 Dec 2026 21:15:50 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=xlb7uj73b8NyQeAeT49Dz4QKla2AW37BsNrcQdMfeQ0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=IBpkXTKGabVdZiG1U/eSeqO2HuDJdQDbUFyRDdkW5xqYajPgZVBxnC6PlyPfYuWDINGYP0KVA
 IaaBqgBVfD9Zglg34HVE0kjTMh455KAGyS8AIIGwVbVzR/nKTQoTeh/6xbrHS70UI5SYS7ZWMUo
 azaD4RlaHBc8sk+w61BxMJfuDaPZxZm5t22tRL5YvwMFXQVn71E3BUtUHQlDSR+3RYltGUsN3Y5
 mtONht7ruA81ZPEJO3+qRS1qvVWLkg6YlXpV60C8WW4jQ7o8OrNmftQNvjESv1BbMm6PudJhaVS
 zM9rWE8bn3CwXjJ3HMbCQ8JNwXjq37gTPUPhWUqQiS8Q==
X-Zone-Loop: 2537cc1ac6bed9c6476042bde2d9d730d346e1684155
x-campaign-type: default
x-transaction-id: 9005296c-50fc-41f1-a8f8-85200145967c
x-swg-uid: 01-fd852c77-ccaa-42ba-8086-d2604f392ebb
X-Mailer: Sweego
Message-ID:
 <1797279351.8631fc262581453bbf619ec5b2062170.1a2763282060003d11@vates.tech>
x-swg-bid: 1797279351.8631fc262581453bbf619ec5b2062170.1a2763282060003d11
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Mon, 14 Dec 2026 21:15:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 xen-devel@lists.xenproject.org, Jan Beulich <jbeulich@suse.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
 <8af5df29-3b65-4d2f-9610-3fe43fe70ecb@citrix.com>
 <1797268589.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182@vates.tech>
 <CABqoPO5vH_+iktUJKJuuNF+7zA0Lu87mogQ1Fd_PO89Vukke8w@mail.gmail.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <CABqoPO5vH_+iktUJKJuuNF+7zA0Lu87mogQ1Fd_PO89Vukke8w@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------60VwOksvcuvZa63tmSpWXc6D"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797279350555
X-purgate-ID: tlsNG-16d1c6/1797279355-F627077B-3AA1C102/0/0
X-purgate-type: clean
X-purgate-size: 6990
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------60VwOksvcuvZa63tmSpWXc6D
Content-Type: multipart/mixed; boundary="------------3lNWzJwul26T7eZkYtb0dIJD";
 protected-headers="v1"; hp="clear"
Message-ID: <6907fb93-696e-48a9-b0f3-84636bee3991@vates.tech>
Date: Mon, 14 Dec 2026 21:15:49 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 xen-devel@lists.xenproject.org, Jan Beulich <jbeulich@suse.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
 <8af5df29-3b65-4d2f-9610-3fe43fe70ecb@citrix.com>
 <1797268589.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182@vates.tech>
 <CABqoPO5vH_+iktUJKJuuNF+7zA0Lu87mogQ1Fd_PO89Vukke8w@mail.gmail.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <CABqoPO5vH_+iktUJKJuuNF+7zA0Lu87mogQ1Fd_PO89Vukke8w@mail.gmail.com>

--------------3lNWzJwul26T7eZkYtb0dIJD
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTQvMTIvMjAyNiDDoCAxOToyOCwgQmFsYSBBbmRlZ3VlIEZyYW7Dp29pcyBMaW9ubmVs
IGEgw6ljcml0wqA6DQo+IE9uIE1vbiwgMTQgRGVjIDIwMjYgYXQgMTc6MjAsIEFuZHJldyBD
b29wZXIgd3JvdGU6DQo+PiBUbyBzdGFydCB3aXRoLCB3aGVyZSBkb2VzIHRoZSAzIG1hbmlm
ZXN0Pw0KPiANCj4gSW4gYSBVbmlrcmFmdCBQVkggZ3Vlc3QgYXQgYm9vdCwgYmVmb3JlIGFu
eSBYU0VUQlYsIFhHRVRCVigwKSByZXR1cm5lZA0KPiAweDMgd2hpbGUgQ1BVSUQuKEVBWD0w
eGQsRUNYPTApLkVCWCByZXR1cm5lZCAwLiBVbmlrcmFmdCBzaXplcyBpdHMNCj4gWFNBVkUg
YXJlYSBmcm9tIHRoYXQgRUJYLCBzbyBib290IHN0b3BwZWQgb24gYW4gYXNzZXJ0aW9uLiBX
aXRoIGFuDQo+IFhTRVRCVigweDMpIGFkZGVkIGp1c3QgYmVmb3JlIHRoZSBDUFVJRCwgRUJY
IGJlY2FtZSA1NzYgYW5kIHRoZSBndWVzdA0KPiBib290ZWQuDQo+IA0KPiBUaGlzIHdhcyBh
IGRlYnVnIGJ1aWxkIG9mIHN0YWdpbmcgZnJvbSAyNiBOb3ZlbWJlciAoNDU2NWFmMjE4MjFh
KSwNCj4gcnVubmluZyBuZXN0ZWQgdW5kZXIgUUVNVS9LVk0gd2l0aCAtY3B1IGhvc3Qgb24g
YW4gSW50ZWwgaTctNzgyMEhRLg0KPiANCj4+IEJlaGluZCB0aGUgc2NlbmVzIHdlIG5lZWQg
eGNyMCA9IFg4NyB8IFNTRSBpbiBvcmRlciB0byBnZXQgWFNBVkUgdG8NCj4+IGJlaGF2ZSB0
aGUgc2FtZSBhcyBGWFNBVkUuICBCdXQsIHRoaXMgc2hvdWxkIGJlIGV4cHJlc3NlZCBhcyB4
Y3IwID0gWDg3LA0KPj4geGNyMF9hY2N1bSA9IFg4NyB8IFNTRS4NCj4gDQo+ICBGcm9tIHJl
YWRpbmcgdGhlIHNlcmllcyAoSSBoYXZlbid0IHRlc3RlZCBpdCksIEVCWCB3b3VsZCBzdGls
bCBiZSAwDQo+IHVudGlsIHRoZSBmaXJzdCBYU0VUQlY6IGd1ZXN0X2NwdWlkKCkgY29tcHV0
ZXMgaXQgd2l0aA0KPiB4c3RhdGVfdW5jb21wcmVzc2VkX3NpemUodi0+YXJjaC54Y3IwKSwg
d2hpY2ggcmV0dXJucyAwIHdoaWxlDQo+IHYtPmFyY2gueGNyMCBpcyAwLiBXaXRoIHhjcjAg
PSBYODcgc3RvcmVkIGV4cGxpY2l0bHksIGl0IHdvdWxkIHJlcG9ydA0KPiA1NzYsIGFzIG9u
IGhhcmR3YXJlIGFmdGVyIHJlc2V0Lg0KPiANCg0KSW5kZWVkLCB0aGF0J3MgYW5vdGhlciBj
YXNlIEkgbmVlZCB0byBhZGQgdG8gdGhlIGZpeCwgYWx0ZXJuYXRpdmVseSwgDQptYXliZSB3
ZSBjYW4ganVzdCBzdHJhaWdodCB1cCBzZXQgKGkuZSBPUi1pbmcpIHYtPmFyY2gueGNyMCB0
byBhdCBsZWFzdCANClg4NywgYW5kIGFsc28gc2ltaWxhcmx5IHNldCB2LT5hcmNoLnhjcjBf
YWNjdW0gdG8gYXQgbGVhc3QgWDg3IHwgU1NFOyBzbyANCndlIHdvbid0IGVuZCB1cCBpbiB0
aGVzZSBzdHJhbmdlIHRyaWNreSBjYXNlcyBhbnltb3JlLg0KDQpUaGlzIGFtb25nIG90aGVy
IGlzc3VlcyB0byBmaXggYWxvbmcgd2l0aCB0aGUgcHJvcG9zYWwgdG8gdXNlIGZ4c2F2ZSAN
CnBhdGggd2hlbiBwb3NzaWJsZSB3aGljaCBJIHdpbGwgc2VuZCBmb3IgYSB2Mi4NCg0KPiBJ
IGNhbiB0ZXN0IGEgdjIgd2l0aCB0aGUgc2FtZSBndWVzdC4NCj4gDQo+IEJhbGENCg0KVGVk
ZHkNCg==

--------------3lNWzJwul26T7eZkYtb0dIJD--

--------------60VwOksvcuvZa63tmSpWXc6D
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsgTnYFAwAAAAAACgkQZg+p0QLLz9AH
zwv7B0o7Dbjvo6tWn97hbvkCLP/jDssPl7GFYUdYKDqmNhEuyjC65/G/qeHCvTObUz6x1kl8e4UF
f5Wha5KixPbsZ2i8jUHzdb/A1wfAf3SzGQ4QtRyc0Sc0CdncVFDVruEN4zlipQ4SaSgYw7ZKlamN
bg6dH6tw+cw2G+GCN2zKkk3i/gHpbnXu8Sf2YPnkRRoCbYYnKYUqt5BWNC1SbUw9ucCnNzTwHZMx
/3/Gg+WyomU9ShBbWE+jAEFyzEReV4YQl4kIVphjBxB7PlRbd3aszLzEALl7OYt4w7EWK+1bcU2o
2AECNCPrY0KMBsfLCwKoPLxa/6JrbMFmy7x2p2wZakLpu03d+4OCxNtDJKqwUWykGmBNrO7G7vYJ
yh0lyoJ+6n2kpzIe5dCpYVeKUyoBqgeyCt0eoGRFkiwmqoxOvoW/2KO27Dg9/BRAED68jmo1xP/f
fzrkDnL/zudU6riHVktQNVOINN6rAMor9nd/U5m3fHTZnj6BIyW0UM1CYYW8
=Ke+8
-----END PGP SIGNATURE-----

--------------60VwOksvcuvZa63tmSpWXc6D--

