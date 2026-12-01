Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED38B606A33B
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=bv6eUX64
Received: from list by lists.xenproject.org with outflank-mailman.1508386.1701299 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYK9t-0000Oy-Tb; Tue, 01 Dec 2026 09:28:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508386.1701299; Tue, 01 Dec 2026 09:28:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYK9t-0000Or-Qy; Tue, 01 Dec 2026 09:28:21 +0000
Received: by outflank-mailman (input) for mailman id 1508386;
 Tue, 01 Dec 2026 09:28:21 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230eee3b80004629@swg.vates.tech>)
 id 1xYK9s-0000Nb-Vu
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:28:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYK9r-008Uef-SZ
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:28:19 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230eee3b80004629@swg.vates.tech>)
 id 6b0e9333-8faa-0a2a0a5109dd-0a2a45058db2-6
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:28:19 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a230eee3b80004629@swg.vates.tech>)
 id 6b0e932e-4cb1-0a2a45050019-b9ff1c129f5f-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:28:14 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a230eee3b80004629.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 09:28:11 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 49CE682BEC;
 Tue,  1 Dec 2026 10:28:11 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=1twisiGIu7ZvanuQ5SNNeQoNz0rn2D+i0eHgMGluOFk=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=bv6eUX643+ZMPkx5qcUE8K1wZqm/rIqm2sdWYis1KJkqaFNVelNL8L4fTe5PUZWHVZHzP3U1J
 /WdLMJrnhYhcxxcoEvYNxlMHD1PA2/BpkqMppHki85DdY8XEKGv94BF7I5rUD4ietsngir1/tdo
 zTZfeP3loI0St8JqZZFULbBzOyOZVB3FXyfw83POG58Hwu0YY32tV2L9RcKGZtau7iZONCwLCoC
 sP/E6wJahzeYUvzVkma+10f5VdhPBKUfanFFf0JclaT/ivp4La1dNforrAIYShjWdjD7kw+cIR3
 oMaIAnvLG6TpHd7lFVv2LpjdKbp7H4uzlcpoIf1xWlvg==
X-Zone-Loop: 77cb2fd3ee56baa7dbf4feee1676cc9b8806c02c8202
x-campaign-type: default
x-transaction-id: acbf7a8f-8f82-42ba-a3cf-6b938832d3e8
x-swg-uid: 01-59d4b499-9715-4829-a11f-ff88995304a1
X-Mailer: Sweego
Message-ID:
 <1796117292.8631fc262581453bbf619ec5b2062170.1a230eee3b80004629@vates.tech>
x-swg-bid: 1796117292.8631fc262581453bbf619ec5b2062170.1a230eee3b80004629
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 1 Dec 2026 10:28:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/nested-vmx: Only log L0-handled PIO in debug builds
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com, andrew.cooper3@citrix.com, roger@xenproject.org,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>
References: <20261130085749.26213-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261130085749.26213-1-chunjie.zhu@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------5yfB0jEFNOvuJHd7ktGEiwgz"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796117291426
X-purgate-ID: tlsNG-c201ff/1796117294-F74BC2A1-6C24748B/0/0
X-purgate-type: clean
X-purgate-size: 6483
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------5yfB0jEFNOvuJHd7ktGEiwgz
Content-Type: multipart/mixed; boundary="------------hWcW5kWZ3qeNP8VEOJ5m64FB";
 protected-headers="v1"; hp="clear"
Message-ID: <17aa4fec-badf-4bda-b34d-bbba4a9ac32b@vates.tech>
Date: Tue, 1 Dec 2026 10:28:10 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/nested-vmx: Only log L0-handled PIO in debug builds
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com, andrew.cooper3@citrix.com, roger@xenproject.org,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>
References: <20261130085749.26213-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261130085749.26213-1-chunjie.zhu@citrix.com>

--------------hWcW5kWZ3qeNP8VEOJ5m64FB
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMzAvMTEvMjAyNiDDoCAxMDowMCwgY2h1bmppZS56aHVAY2l0cml4LmNvbSBhIMOpY3Jp
dMKgOg0KPiBGcm9tOiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4LmNvbT4NCj4g
DQo+IG52bXhfbjJfdm1leGl0X2hhbmRsZXIoKSBwcmludHMgIkwwIFBJTyA8cG9ydD4iIHdo
ZW5ldmVyIGFuIEwyIHBvcnQgSS9PDQo+IGV4aXQgaXMgbm90IGludGVyY2VwdGVkIGJ5IEwx
J3MgSS9PIGJpdG1hcCBhbmQgaXMgdGhlcmVmb3JlIGhhbmRsZWQgYnkNCj4gTDAuICBUaGlz
IGlzIGFuIGV4cGVjdGVkIHBhdGgsIGJ1dCB3aGVuIHJ1bm5pbmcgSHlwZXItViBvbiBYZW4g
aXQgZmlyZXMNCj4gc28gb2Z0ZW4gZHVyaW5nIGJvb3QgdGhhdCBpdCBmbG9vZHMgdGhlIGNv
bnNvbGUuDQo+IA0KPiBVc2UgZHByaW50aygpIHNvIHRoZSBtZXNzYWdlIGlzIG9ubHkgZW1p
dHRlZCBpbiBkZWJ1ZyBidWlsZHMuDQo+IA0KPiBObyBmdW5jdGlvbmFsIGNoYW5nZSBpbiBy
ZWxlYXNlIGJ1aWxkcy4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IENodW5qaWUgWmh1IDxjaHVu
amllLnpodUBjaXRyaXguY29tPg0KPiAtLS0NCj4gICB4ZW4vYXJjaC94ODYvaHZtL3ZteC92
dm14LmMgfCAyICstDQo+ICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRl
bGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L2h2bS92bXgvdnZt
eC5jIGIveGVuL2FyY2gveDg2L2h2bS92bXgvdnZteC5jDQo+IGluZGV4IDc0YWI5YmZkMDk4
Ni4uMzhmMzZmNGFjZWZlIDEwMDY0NA0KPiAtLS0gYS94ZW4vYXJjaC94ODYvaHZtL3ZteC92
dm14LmMNCj4gKysrIGIveGVuL2FyY2gveDg2L2h2bS92bXgvdnZteC5jDQo+IEBAIC0yNzcw
LDcgKzI3NzAsNyBAQCBpbnQgbnZteF9uMl92bWV4aXRfaGFuZGxlcihzdHJ1Y3QgY3B1X3Vz
ZXJfcmVncyAqcmVncywNCj4gICAgICAgICAgICAgICAgICAgICAgIG52Y3B1LT5udl92bWV4
aXRfcGVuZGluZyA9IDE7DQo+ICAgICAgICAgICAgICAgfSB3aGlsZSAoICFudmNwdS0+bnZf
dm1leGl0X3BlbmRpbmcgKTsNCj4gICAgICAgICAgICAgICBpZiAoICFudmNwdS0+bnZfdm1l
eGl0X3BlbmRpbmcgKQ0KPiAtICAgICAgICAgICAgICAgIHByaW50ayhYRU5MT0dfR19XQVJO
SU5HICJMMCBQSU8gJTA0eFxuIiwgcG9ydCk7DQo+ICsgICAgICAgICAgICAgICAgZHByaW50
ayhYRU5MT0dfV0FSTklORywgIkwwIFBJTyAlMDR4XG4iLCBwb3J0KTsNCj4gICAgICAgICAg
IH0NCj4gICAgICAgICAgIGVsc2UgaWYgKCBjdHJsICYgQ1BVX0JBU0VEX1VOQ09ORF9JT19F
WElUSU5HICkNCj4gICAgICAgICAgICAgICBudmNwdS0+bnZfdm1leGl0X3BlbmRpbmcgPSAx
Ow0KDQpTaG91bGQgaXQgYmUgZ2RwcmludGsoKSBpbnN0ZWFkICh0byBrZWVwIHRoZSBwZXIt
Z3Vlc3QgYXNwZWN0KSA/DQoNCldpdGggdGhhdA0KDQpSZXZpZXdlZC1ieTogVGVkZHkgQXN0
aWUgPHRlZGR5LmFzdGllQHZhdGVzLnRlY2g+DQo=

--------------hWcW5kWZ3qeNP8VEOJ5m64FB--

--------------5yfB0jEFNOvuJHd7ktGEiwgz
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsOkyoFAwAAAAAACgkQZg+p0QLLz9AU
mgv/Yfct7QU7RQWKFOtkojQrfrlaaIKXj65T6NNHIh2i6KGmgdtPLfGjBF347fWFQ4OlnFMv2+Bk
up3ULCZNXFsnntGKmisitAI/pAhPBSS87xns0krtdIPSP6MH5LPFq4sH2PzBZ8aHgFPsE7Z7ZjPB
1G8GkL/1tz73HIn1OtZ0b3c+AN1fnjzJipSyrHThoBY/kEq3KcZ4bMgDYJ9yOQ1XDMpgoRJySXLh
Yjie3qSsi/R3a5z2OH7c86Mk58xDnDSitIUxO56NhJlw3LZJd3jR55ZWC16qOMw5Mmi2jQ2Eh1OX
ogWPLQRobsjMyQPVsnxsw60bSAPXmXsf8Dbid22iFTCKD5ahP8dLj62W2LttKhIgWYulj3CKPJLW
T/k7BF6b6X2n0KPTO2m5eEmD4r1Zn1TGknmMjLaYQSgKQ8Jd+G5ZlbqOpR6PoNnYCyF3ZnvZblNV
Si4mYf9vsZYRooUkX+Sr6KLtD/SBfZi6dPb5gnkKeId+orxFaA3hm/fXS+uM
=U8iX
-----END PGP SIGNATURE-----

--------------5yfB0jEFNOvuJHd7ktGEiwgz--

