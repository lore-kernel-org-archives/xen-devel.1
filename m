Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC93606A33E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=oANFsftn
Received: from list by lists.xenproject.org with outflank-mailman.1540471.1718113 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeanH-0006hy-I8; Fri, 18 Dec 2026 16:26:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540471.1718113; Fri, 18 Dec 2026 16:26:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeanH-0006hr-Er; Fri, 18 Dec 2026 16:26:55 +0000
Received: by outflank-mailman (input) for mailman id 1540471;
 Fri, 18 Dec 2026 16:26:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a289fa38e0000b203@swg.vates.tech>)
 id 1xeanE-0006hl-PW
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 16:26:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeanD-00FWDf-GJ
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 17:26:51 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a289fa38e0000b203@swg.vates.tech>)
 id 6b255ec3-8faa-0a2a0a5109dd-0a2a4505e926-6
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 17:26:51 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a289fa38e0000b203@swg.vates.tech>)
 id 6b255ecb-4cb1-0a2a45050019-b9ff1c238e85-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 17:26:51 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a289fa38e0000b203.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 16:26:46 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id EFD819201DA;
 Fri, 18 Dec 2026 16:26:45 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=FrnhzmNjGUX1JQHBqxicHvAgTToboYHegoz2zGvU8wc=;
 h=from:subject:date:message-id:to:mime-version:content-type:in-reply-to:references:feedback-id;
 b=oANFsftnxdLQ4FvLPL5a8BpvaYstW7t1u7uMgyJKn8OKazf8jdyRW5hI9nkdwn3pyY9UwljrZ
 2EAaKpslJTRLvhJdqGw9cOpDKAY/xOI9mqSyG9W9k2Yi+z3KB+zohLmkTgZpiIczHUtejKjzk9M
 KzJSNYQhh1qZurSNqqHPU2f9pgKSMVicupdHBXsCMR3Axe5l0HIjH7ekr9e55hp0r9ZKiw+PkJ/
 x00+lge+mva/gaL8R6vFUTToV2SeXQUWYsSaKmK7MMLwbqMXVRWXA0v1OJsL5h7KGCmeKpzyMO/
 fgg2fz3SBYr/zB4vgJOX2GU3gY1ZDVWafHRIdBdF6FVA==
X-Zone-Loop: e73d08130b6c53827f36a8817568dbdfc84b992e1693
x-campaign-type: default
x-transaction-id: 81517886-0122-4fe9-89e8-5dddc7f1b65f
x-swg-uid: 01-3765bcef-1dc7-4cca-8219-52a89fbbd153
X-Mailer: Sweego
Message-ID:
 <1797611206.8631fc262581453bbf619ec5b2062170.1a289fa38e0000b203@vates.tech>
x-swg-bid: 1797611206.8631fc262581453bbf619ec5b2062170.1a289fa38e0000b203
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Fri, 18 Dec 2026 17:26:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rombios: fix the LBA CHS geometry of large disks
To: Emmanuel Varagnat <emmanuel.varagnat@vates.tech>,
 xen-devel@lists.xenproject.org
References: <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------0nRNKAlsAIUz9b88WqOxxGns"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797611206082
X-purgate-ID: tlsNG-c201ff/1797611211-F6CB02A1-4CAB162F/0/0
X-purgate-type: clean
X-purgate-size: 7754
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------0nRNKAlsAIUz9b88WqOxxGns
Content-Type: multipart/mixed; boundary="------------l0jJ6nuwJlWoD8lramKqlaJ3";
 protected-headers="v1"; hp="clear"
Message-ID: <5ffe13d5-5468-4fa6-83ef-52537533c13c@vates.tech>
Date: Fri, 18 Dec 2026 17:26:45 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] rombios: fix the LBA CHS geometry of large disks
To: Emmanuel Varagnat <emmanuel.varagnat@vates.tech>,
 xen-devel@lists.xenproject.org
References: <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>

--------------l0jJ6nuwJlWoD8lramKqlaJ3
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTgvMTIvMjAyNiDDoCAxNTozOCwgRW1tYW51ZWwgVmFyYWduYXQgYSDDqWNyaXTCoDoN
Cj4gQW4gSFZNIGd1ZXN0IGJvb3Rpbmcgd2l0aCBST01CSU9TIGZyb20gYSBkaXNrIG9mIGV4
YWN0bHkgMiBUaUINCj4gKDJeMzIgPSA0Mjk0OTY3Mjk2IHNlY3RvcnMgb2YgNTEyIGJ5dGVz
KSBmYWlscyB3aXRoOg0KPiANCj4gICAgICBCb290IGZyb20gSGFyZCBEaXNrIGZhaWxlZDog
Y291bGQgbm90IHJlYWQgdGhlIGJvb3QgZGlzaw0KPiANCj4gVGhlIHNhbWUgZGlzayB3aXRo
IG9uZSBzZWN0b3IgbGVzcyAoMl4zMiAtIDEgc2VjdG9ycykgYm9vdHMuDQo+IA0KPiBXaXRo
IExCQSB0cmFuc2xhdGlvbiwgYXRhX2RldGVjdCgpIGNvbXB1dGVzIHRoZSBsb2dpY2FsIENI
UyBnZW9tZXRyeSBvZg0KPiBhbiBBVEEgZGlzayBpbiB0d28gc3RlcHMgdGhhdCBjYW4gYm90
aCBnaXZlIDAgY3lsaW5kZXJzLiBBIGRpc2sgY2Fubm90DQo+IGhhdmUgMCBjeWxpbmRlcnM6
IGludDEzX2hhcmRkaXNrKCkgY2hlY2tzIGV2ZXJ5IENIUyBhZGRyZXNzIGFnYWluc3QgdGhl
DQo+IGxvZ2ljYWwgZ2VvbWV0cnksIGFuZCByZWplY3RzIGFsbCBvZiB0aGVtIGFzICJwYXJh
bWV0ZXJzIG91dCBvZiByYW5nZSIsDQo+IGJlZm9yZSBhbnkgQVRBIGNvbW1hbmQ6DQo+IA0K
PiAtIHRoZSBzZWN0b3IgY291bnQgb2YgYW4gTEJBNDggZGlzayBpcyBhIDQ4LWJpdCB2YWx1
ZSAoSURFTlRJRlkgd29yZHMNCj4gICAgMTAwLTEwMyksIGJ1dCB0aGUgZ2VvbWV0cnkgaXMg
Y29tcHV0ZWQgZnJvbSBpdHMgbG93IDMyIGJpdHMgb25seS4NCj4gICAgQSBkaXNrIG9mIGV4
YWN0bHkgMl4zMiBzZWN0b3JzIGdldHMgdGhlIGdlb21ldHJ5IG9mIDAgc2VjdG9ycywgTENI
Uw0KPiAgICAwLzE2LzYzLiBXaXRoIERFQlVHX1JPTUJJT1M6DQo+IA0KPiAgICAgIGF0YTAt
MDogUENIUz0xNjM4My8xNi82MyB0cmFuc2xhdGlvbj1sYmEgTENIUz0wLzE2LzYzDQo+ICAg
ICAgaW50MTNfaGFyZGRpc2s6IGZ1bmN0aW9uIDAyLCBwYXJhbWV0ZXJzIG91dCBvZiByYW5n
ZSAwMDAwLzAwMDAvMDAwMSENCj4gDQo+IC0gdGhlIGN5bGluZGVyIGNvdW50IGlzIGNvbXB1
dGVkIGluIGEgMTYtYml0IHZhcmlhYmxlLiBBIGRpc2sgb2YNCj4gICAgNjU1MzYgeCAyNTUg
eCA2MyA9IDEwNTI4MzU4NDAgc2VjdG9ycyAoNTAyIEdpQiksIG9yIGEgbXVsdGlwbGUgb2Yg
aXQsDQo+ICAgIGFsc28gZ2V0cyAwIGN5bGluZGVycyBhbmQgZmFpbHMgdG8gYm9vdCB0aGUg
c2FtZSB3YXkuDQo+IA0KPiBUaGUgQm9jaHMgQklPUywgd2hlcmUgdGhpcyBjb2RlIGNvbWVz
IGZyb20sIHN0aWxsIGhhcyB0aGUgYnVnLiBTZWFCSU9TLA0KPiB3aGljaCBzdGFydGVkIGZy
b20gdGhlIEJvY2hzIEJJT1MsIGZpeGVkIGl0IGluIGNvbW1pdCAxYmIzYjVjMg0KPiAoIkFk
ZCBmdWxsIHN1cHBvcnQgZm9yIGRyaXZlcyB3aXRoIG1vcmUgdGhhdCAyPDwzMiBzZWN0b3Jz
IikuIFRha2UgdGhlDQo+IHNhbWUgYXBwcm9hY2g6IGdpdmUgYSBkaXNrIG9mIG1vcmUgdGhh
biA2MyB4IDI1NSB4IDEwMjQgc2VjdG9ycyB0aGUNCj4gYmlnZ2VzdCBnZW9tZXRyeSwgTENI
UyAxMDI0LzI1NS82MywgYmVmb3JlIHRoZSBjb21wdXRhdGlvbi4NCj4gDQo+IFNpZ25lZC1v
ZmYtYnk6IEVtbWFudWVsIFZhcmFnbmF0IDxlbW1hbnVlbC52YXJhZ25hdEB2YXRlcy50ZWNo
Pg0KPiAtLS0NCj4gICB0b29scy9maXJtd2FyZS9yb21iaW9zL3JvbWJpb3MuYyB8IDUgKysr
KysNCj4gICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0t
Z2l0IGEvdG9vbHMvZmlybXdhcmUvcm9tYmlvcy9yb21iaW9zLmMgYi90b29scy9maXJtd2Fy
ZS9yb21iaW9zL3JvbWJpb3MuYw0KPiBpbmRleCA1Y2RhMjI3ODVmLi4xNDljNTlmZThlIDEw
MDY0NA0KPiAtLS0gYS90b29scy9maXJtd2FyZS9yb21iaW9zL3JvbWJpb3MuYw0KPiArKysg
Yi90b29scy9maXJtd2FyZS9yb21iaW9zL3JvbWJpb3MuYw0KPiBAQCAtMjczNyw2ICsyNzM3
LDExIEBAIHZvaWQgYXRhX2RldGVjdCggKQ0KPiAgICAgICAgICAgICBicmVhazsNCj4gICAg
ICAgICAgIGNhc2UgQVRBX1RSQU5TTEFUSU9OX0xCQToNCj4gICAgICAgICAgICAgc3B0ID0g
NjM7DQo+ICsgICAgICAgICAgaWYgKHNlY3RvcnNfaGlnaCB8fCBzZWN0b3JzX2xvdyA+IDYz
TCAqIDI1NSAqIDEwMjQpIHsNCj4gKyAgICAgICAgICAgIGhlYWRzID0gMjU1Ow0KPiArICAg
ICAgICAgICAgY3lsaW5kZXJzID0gMTAyNDsNCj4gKyAgICAgICAgICAgIGJyZWFrOw0KPiAr
ICAgICAgICAgIH0NCj4gICAgICAgICAgICAgc2VjdG9yc19sb3cgLz0gNjM7DQo+ICAgICAg
ICAgICAgIGhlYWRzID0gc2VjdG9yc19sb3cgLyAxMDI0Ow0KPiAgICAgICAgICAgICBpZiAo
aGVhZHM+MTI4KSBoZWFkcyA9IDI1NTsNCg0KUmV2aWV3ZWQtYnk6IFRlZGR5IEFzdGllIDx0
ZWRkeS5hc3RpZUB2YXRlcy50ZWNoPg0K

--------------l0jJ6nuwJlWoD8lramKqlaJ3--

--------------0nRNKAlsAIUz9b88WqOxxGns
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmslXsUFAwAAAAAACgkQZg+p0QLLz9CD
ogv9FblKy0bMd1kdY4uFPafqK0r5qLV0MwC0ZBKDMzbkv0ngJg019sba/9eIvDet61wyvqvJ+dbG
W2Bmh3ufQnCKbKO3hHWRbmMKNqvhveyaWZBvdgkXK89ym770EXv85NdsymhL1r382lTUj3OmCWdU
uTtjm1Qi4gZ585AJqAhGtb4sT6MCFGAf0YWGmhuwsG7vb5KfQB7DK2xJu/SgXkaOzzad9fgElm+D
mjEWmlHm7Aqf7KeEm27+CvKZkCIO9BdSu23sXyZMw9X3VXf1K8d2bUeeITCeUgC++1EmfSPi3kfT
GqR7J4r55jGO0IH5qRLI8Xgn2lA7splfjcDX1cHiBsw481VH2wruRjQOJOtI62HPJQHTH0TlFwXx
s0KnsThfznScXu/b/0i7KuXBBWvP+8wS5YJ5nDu9U7il7aZUXRR3HnReUXnRnQg4Qbt9kI6a8yf3
7oLPksLmZiFpa+QWVS3KfJB04aJF4DyZl+3yHBBuwzdVgx19SzxC2M3tnRws
=LOkM
-----END PGP SIGNATURE-----

--------------0nRNKAlsAIUz9b88WqOxxGns--

