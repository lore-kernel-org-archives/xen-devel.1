Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A671F606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=DTP8BPsj
Received: from list by lists.xenproject.org with outflank-mailman.1537693.1717127 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeECq-0006rq-Sb; Thu, 17 Dec 2026 16:19:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537693.1717127; Thu, 17 Dec 2026 16:19:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeECq-0006rj-O1; Thu, 17 Dec 2026 16:19:48 +0000
Received: by outflank-mailman (input) for mailman id 1537693;
 Thu, 17 Dec 2026 16:19:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284cd6b12000b29b@swg.vates.tech>)
 id 1xeECp-0006rW-Ox
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:19:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeECp-00BseQ-5k
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 17:19:47 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284cd6b12000b29b@swg.vates.tech>)
 id 6b240b81-2eae-0a2a0a5409dd-0a2a450ce5c8-38
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:19:47 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284cd6b12000b29b@swg.vates.tech>)
 id 6b240ba2-f479-0a2a450c0019-b9ff1c22906f-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:19:46 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a284cd6b12000b29b.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 16:19:44 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 805459201DA;
 Thu, 17 Dec 2026 16:19:43 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=jIRsuEnnQTI67qS2xlXad0I/zXa265fLC5icE1xVjFo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=DTP8BPsjyElWlSlyOlK2PsDLvNWMeQWJM8BlEsUVfIZRoH2YhJ1Ql8A/CXo0X/tESJ+EWkv7n
 K0sibdX+gMyOaRx7sLRG2e95n1iesa54yT84JpCyZAYCU1k39KbWNkD08EzIZiq2gDDARRZwnGu
 cU9yrN+FDqj6G2CKCRP4Lt/qO2xDh43W6DxF+uucS6BsEH+dfD2/qIDCPeYPKVDOj4y4vB1yW4C
 VnhKyq3Z8CHoVZYFzrddV9sJjld02qeLxUdJh3HshEsTY0DfJFwTvM5iKSC9tVuRX5IQ1hHr1tN
 PbA3Bb5lPqnPUQImh71jAf9T3cUq0thN52byvme0b3TA==
X-Zone-Loop: 17f39e29a494e883bd65bc7f91512ab203792ee4d73e
x-campaign-type: default
x-transaction-id: 91bd43f4-33d6-4824-b11d-c3ed735da516
x-swg-uid: 01-c9b8198e-b070-4269-a9b6-f5470c816037
X-Mailer: Sweego
Message-ID:
 <1797524384.8631fc262581453bbf619ec5b2062170.1a284cd6b12000b29b@vates.tech>
x-swg-bid: 1797524384.8631fc262581453bbf619ec5b2062170.1a284cd6b12000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 17 Dec 2026 17:19:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/12] x86/fpu: Correct FTW initial state
To: Jan Beulich <jbeulich@aol.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
 <4a410eda-9996-4c6d-bf4e-ad90bf930728@aol.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <4a410eda-9996-4c6d-bf4e-ad90bf930728@aol.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------UbyvOD9002aKHcg7MhOSW80y"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797524383646
X-purgate-ID: tlsNG-d25034/1797524387-5093EA5B-8E850DB1/0/0
X-purgate-type: clean
X-purgate-size: 7520
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------UbyvOD9002aKHcg7MhOSW80y
Content-Type: multipart/mixed; boundary="------------4zbIPR87C87a2PLyw1ArIeg2";
 protected-headers="v1"; hp="clear"
Message-ID: <dfb03150-8003-4e28-8a72-3eba732ee7fa@vates.tech>
Date: Thu, 17 Dec 2026 17:19:42 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/12] x86/fpu: Correct FTW initial state
To: Jan Beulich <jbeulich@aol.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
 <4a410eda-9996-4c6d-bf4e-ad90bf930728@aol.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <4a410eda-9996-4c6d-bf4e-ad90bf930728@aol.com>

--------------4zbIPR87C87a2PLyw1ArIeg2
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTcvMTIvMjAyNiDDoCAxNToxOSwgSmFuIEJldWxpY2ggYSDDqWNyaXTCoDoNCj4gT24g
MTcuMTIuMjAyNiAxMzo1MiwgVGVkZHkgQXN0aWUgd3JvdGU6DQo+PiAoRilYU0FWRSBkb2Vz
bid0IHVzZSB0aGUgc2FtZSBGVFcgZm9ybWF0IGFzIHRoZSAiZnVsbCIgb25lLiBJdA0KPj4g
dXNlcyBhICJhYnJpZGdlZCIgZm9ybSB3aGljaCBpcyBzaG9ydGVyIGFuZCBoYXMgYSBkaWZm
ZXJlbnQgZm9ybWF0Lg0KPj4gSW4gcGFydGljdWxhciwgImZ1bGwiIEZUVyBpbml0aWFsIHN0
YXRlIGlzIDB4RkZGRiwgYnV0DQo+IA0KPiBVbmZpbmlzaGVkIHNlbnRlbmNlPw0KPiANCg0K
WWVzLCBJIHRoaW5rIHdlIG5lZWQgdG8gYWRkICJ0aGUgImFicmlkZ2VkIiBmb3JtIGlzIDB4
MDAiLg0KDQo+PiBUaGUgaW50ZW50IG9mIDYzOWRlMmFhZmE0MyBpcyB0byBwcmVmZXIgdXNp
bmcgdGhlIGluaXRpYWwgc3RhdGUNCj4+IHJhdGhlciB0aGFuIHRoZSAjUkVTRVQgb25lLiBI
b3dldmVyLCB0aGUgY3VycmVudGx5IHVzZWQgRlRXIHZhbHVlDQo+PiAoMHhGRikgaXNuJ3Qg
dGhlIGludGVuZGVkIGluaXRpYWwgc3RhdGUgb25lICh3aGljaCBpcyAweDAwKS4NCj4+DQo+
PiBJbnRyb2R1Y2UgRlhTQVZFX0ZUV19JTklUIGFzIHRoZSAoRilYU0FWRSBpbml0aWFsIHN0
YXRlIHZhbHVlIGZvcg0KPj4gRlRXIHRvIGJlIHVzZWQgaW4geHN0YXRlX2FsbG9jX3NhdmVf
YXJlYSgpIGFzIGluaXRpYWwgc3RhdGUuDQo+IA0KPiBXaHkgIihGKVhTQVZFIj8gRlhTQVZF
L0ZYUlNUT1IgZG9uJ3QgaGF2ZSBhIGNvbmNlcHQgb2YgImluaXRpYWwgc3RhdGUiLCBkbw0K
PiB0aGV5Pw0KDQpZZXMsIGJ1dCBub3QgZXhwbGljaXRseSB3cml0dGVuIGZvciBmeHNhdmU7
IHhzYXZlIChhdCBsZWFzdCBpbiBTRE0pIGhhcyANCmEgZGVmaW5pdGlvbiBvZiAiaW5pdGlh
bCBzdGF0ZSIsIGFuZCB0aGVyZSBpcyBhIEZQVSAiaW5pdGlhbCBzdGF0ZSIgDQpjb25jZXB0
IGluIHZhcmlvdXMgcGxhY2VzIChGKE4pSU5JVCIgaW4gU0RNIEp1bmUgMjAyNiBWb2wgM0Eg
Q2hhcHRlciAxMiANClRhYmxlIDEyLTEsIC4uLikuDQoNCj4gDQo+PiAtLS0gYS94ZW4vYXJj
aC94ODYvaW5jbHVkZS9hc20veHN0YXRlLmgNCj4+ICsrKyBiL3hlbi9hcmNoL3g4Ni9pbmNs
dWRlL2FzbS94c3RhdGUuaA0KPj4gQEAgLTE0LDYgKzE0LDcgQEANCj4+ICAgDQo+PiAgICNk
ZWZpbmUgRkNXX0RFRkFVTFQgICAgICAgICAgICAgICAweDAzN2YNCj4+ICAgI2RlZmluZSBG
Q1dfUkVTRVQgICAgICAgICAgICAgICAgIDB4MDA0MA0KPj4gKyNkZWZpbmUgRlhTQVZFX0ZU
V19JTklUICAgICAgICAgICAweDAwIC8qIEFicmlkZ2VkIFRhZyBXb3JkOiBhbGwgcmVnaXN0
ZXJzIGVtcHR5ICovDQo+PiAgICNkZWZpbmUgRlhTQVZFX0ZUV19SRVNFVCAgICAgICAgICAw
eEZGIC8qIEFicmlkZ2VkIFRhZyBXb3JkIGZvcm1hdCAqLw0KPj4gICAjZGVmaW5lIE1YQ1NS
X0RFRkFVTFQgICAgICAgICAgICAgMHgxZjgwDQo+PiAgIA0KPj4gQEAgLTU1LDYgKzU2LDEx
IEBAIHN0cnVjdCBfX2F0dHJpYnV0ZV9fKChhbGlnbmVkICg2NCkpKSB4c2F2ZV9zdHJ1Y3QN
Cj4+ICAgICAgICAgICBzdHJ1Y3Qgew0KPj4gICAgICAgICAgICAgICB1aW50MTZfdCBmY3c7
DQo+PiAgICAgICAgICAgICAgIHVpbnQxNl90IGZzdzsNCj4+ICsgICAgICAgICAgICAvKg0K
Pj4gKyAgICAgICAgICAgICAqIChGKVhTQVZFIGlkZWEgb2YgRlRXIChhbHNvIG5hbWVkICJB
YnJpZGdlZCBGVFciIG9yICJmZW1wdHkiKQ0KPj4gKyAgICAgICAgICAgICAqIHdoaWNoIHVz
ZXMgYSBkaWZmZXJlbnQgZm9ybWF0IHRvICJmdWxsIiBGVFcuDQo+PiArICAgICAgICAgICAg
ICogRWFjaCBiaXQgaW5kaWNhdGUgd2hldGhlciBhIEZQVSByZWdpc3RlciBpcyAiZW1wdHki
ICgxKSBvciBub3QuDQo+IA0KPiBFbXB0eSBpcyBpbmRpY2F0ZWQgYnkgdGhlIGJpdCBiZWlu
ZyBjbGVhciwgbm90IHNldCAoYXMgdGhlICIoMSkiIHN1Z2dlc3RzKS4NCj4gKEFsc28gbml0
OiAiaW5kaWNhdGVzIiBhbmQsIGFpdWksICJhbiBGUFUgcmVnaXN0ZXIiLikNCg0KQWggeWVz
IGluZGVlZC4NClRoYXQgc2FpZCwgRlhTQVZFX0ZUV19JTklUIGFuZCBGWFNBVkVfRlRXX1JF
U0VUIGFyZSBzdGlsbCBjb3JyZWN0Lg0KDQo+IA0KPiBKYW4NCg0KVGVkZHkNCg==

--------------4zbIPR87C87a2PLyw1ArIeg2--

--------------UbyvOD9002aKHcg7MhOSW80y
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmskC58FAwAAAAAACgkQZg+p0QLLz9AM
BQv+JM7MYRHkkbFHc3jTJlNNwjxSg2oNMD0+MfR37RNp6z1r0ptPGFMrbYg7FhWJepQmgqOq6n0v
qpz2qo2W4WkVxrinkR0JYm2BZZ5PddhE6NnOsZYk5QSsHP8/kGovdIdAZJiJ8CCrgnhVH+rXTgja
m+qcKSSBfts7hD8diYmAxV4ap4JD8otRwT40JYBt6LQabrFGO+NigNIV91jnlyF+T1DvRSJdtDDQ
jQVfSudUOEvbdKtLjoSUlmI3szxdeFmKq39Xf3PP/GZwNMLWbsFU0KEaYoMaZ77+4Rxp0KHA6Wst
6H/lh3IoYUYK2PBQzRRfXTy/mOaw0F+yQtmJUwJQQh9E3NcuY98PcGxOTtnhsRVY5z35Fh3e6Z1s
BO6k39cQ3rDuoxUAmSqocLPRWuoDVwJ1xuZdYxVgGG5QOeH2xEXms0J54Va04dyDzuF0oZl6MMGu
84C8PqBg7hJiJftfQkkNWSK6ENqb564DimWV4PT3WHm10YDwF/+hKr70diGC
=q79M
-----END PGP SIGNATURE-----

--------------UbyvOD9002aKHcg7MhOSW80y--

