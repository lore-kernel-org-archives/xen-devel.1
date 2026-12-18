Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19433606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=kmkCz2DX
Received: from list by lists.xenproject.org with outflank-mailman.1540900.1718264 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeewy-0006MR-UB; Fri, 18 Dec 2026 20:53:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540900.1718264; Fri, 18 Dec 2026 20:53:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeewy-0006MK-QJ; Fri, 18 Dec 2026 20:53:12 +0000
Received: by outflank-mailman (input) for mailman id 1540900;
 Fri, 18 Dec 2026 20:53:11 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28aee0877000b174@swg.vates.tech>)
 id 1xeeww-0006ME-Kq
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 20:53:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeewv-00E3gd-TS
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 21:53:09 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28aee0877000b174@swg.vates.tech>)
 id 6b259d0b-8faa-0a2a0a5109dd-0a2a4503e0c2-24
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:53:09 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28aee0877000b174@swg.vates.tech>)
 id 6b259d35-fae8-0a2a45030019-b9ff1c22a89b-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 21:53:09 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a28aee0877000b174.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 20:53:05 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 4C8919201DA;
 Fri, 18 Dec 2026 20:53:04 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=oipMWyvCm5q5pFBKLuKlJmI9MMlBqhciFD1HpbXJ3fA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=kmkCz2DXBkPtpu6YfFSoLhJoUTuJFCNtwwSdPFaQuwWyYLAdgIui1412l6P98VEE7drp9cTe1
 /wYsa3lPbkcuP2sBQpqHNT/9982SBVRY4xYlGjWuZzVTAmECIeCC5+bP0zxMdzXGtIKVgmueR64
 rddJQ5Xg0ZA1mFPlKv4MPEcXS/j9yVSR0TtVy3JH9UXN1HEiqiUvMJoJcK9QoRfNSaTPeAwSFb7
 eNdKnEDnmwqUTrTmqU4eXi1caEvrVlO9qCSfZQZWLtmYqmmXxm2I4SnkiaiV7BtYR5WEI9nCKKf
 yL6TWHnbvq+kbp5LD8VlaV4wRg+/En/l9zb4PsX1fuwg==
X-Zone-Loop: a3d137fb6f4a7ebadd30d186cff5951cf08f7a66f98a
x-campaign-type: default
x-transaction-id: 49210af5-9a98-4e97-8f16-7e262edc64ef
x-swg-uid: 01-33f782e3-344d-4084-8c89-c3d268ca31c6
X-Mailer: Sweego
Message-ID:
 <1797627185.8631fc262581453bbf619ec5b2062170.1a28aee0877000b174@vates.tech>
x-swg-bid: 1797627185.8631fc262581453bbf619ec5b2062170.1a28aee0877000b174
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Fri, 18 Dec 2026 21:53:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1.5/12] x86: Don't report 0 in dynamic XSTATE leaves
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
References: <6909908c-4a0c-49b0-b6e4-523e6f558951@citrix.com>
 <20261218175255.10816-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261218175255.10816-1-andrew.cooper3@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------TzpHIDHRk3YiBuOlh8vq0G61"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797627184417
X-purgate-ID: tlsNG-33051d/1797627189-6C6DE4E9-B0966BC0/0/0
X-purgate-type: clean
X-purgate-size: 7541
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------TzpHIDHRk3YiBuOlh8vq0G61
Content-Type: multipart/mixed; boundary="------------ZT9b001cMd3AMHD1eGM0kvol";
 protected-headers="v1"; hp="clear"
Message-ID: <81f51f24-11ab-4862-a55f-8c85cd366650@vates.tech>
Date: Fri, 18 Dec 2026 21:53:03 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1.5/12] x86: Don't report 0 in dynamic XSTATE leaves
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
References: <6909908c-4a0c-49b0-b6e4-523e6f558951@citrix.com>
 <20261218175255.10816-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261218175255.10816-1-andrew.cooper3@citrix.com>

--------------ZT9b001cMd3AMHD1eGM0kvol
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTgvMTIvMjAyNiDDoCAxODo1NCwgQW5kcmV3IENvb3BlciBhIMOpY3JpdMKgOg0KPiAu
Li4gd2hlbiBYU0FWRSBpcyBhdmFpbGFibGUgdG8gdGhlIFZNLg0KPiANCj4gQmVmb3JlIGEg
Z3Vlc3Qgd3JpdGVzIHRvIFhDUjAgZm9yIHRoZSBmaXJzdCB0aW1lLCBYZW4ncyByZWNvcmQg
b2YgdGhlIHJlZ2lzdGVyDQo+IGlzIDAuICBUaGlzIGlzIGJ1Z2d5LiAgU2VwYXJhdGVseSwg
eHN0YXRlX3t1bix9Y29tcHJlc3NlZF9zaXplKCkgYm90aCB0b2xlcmF0ZQ0KPiBhbiBpbnB1
dCBvZiAwIGJlY2F1c2Ugb2YgaG93IHRoZXkncmUgdXNlZCBpbiB0aGUgbWlncmF0aW9uIGxv
Z2ljLg0KPiANCj4gVGhlIGNvbWJpbmF0aW9uIG9mIHRoZXNlIHR3byBtZWFucyB0aGF0LCBw
cmlvciB0byB0aGUgZmlyc3QgWENSMCB3cml0ZSwgYW4NCj4gWFNBVkUtZW5hYmxlZCBWTSBy
ZXBvcnRzIDAgcmF0aGVyIHRoYW4gNTc2IChpLmUuIFhTVEFURV9BUkVBX01JTl9TSVpFKSBp
biB0aGUNCj4gZHluYW1pYyBsZWF2ZXMuICBVbmlrcmFmdCB0cmlwcyBvdmVyIGFuIEFTU0VS
VCgpIGJlY2F1c2Ugb2YgdGhpcy4NCj4gDQo+IERvIHRoZSBtaW5pbWFsbHkgaW52YXNpdmUg
Y2hhbmdlIHRvIGZpeCB0aGlzLCBzbyBpdCBjYW4gYmUgYmFja3BvcnRlZC4NCj4gUmV3b3Jr
aW5nIFhlbiB0byBoYW5kbGUgWENSMCBpbiBhbiBhcmNoaXRlY3R1cmFsbHkgY29ycmVjdCB3
YXkgaXMgaW4gcHJvZ3Jlc3MsDQo+IGJ1dCB3aWxsIG5vdCBiZSBhIHZpYWJsZSBiYWNrcG9y
dCBjYW5kaWRhdGUuDQo+IA0KPiBSZXBvcnRlZC1ieTogQmFsYSBBbmRlZ3VlIEZyYW7Dp29p
cyBMaW9ubmVsIDxiYWxhYW5kZWd1ZWZyYW5jb2lzbGlvbm5lbEBnbWFpbC5jb20+DQo+IEZp
eGVzOiA3MWNhY2ZiMDM1ZjQgKCJ4ODYvY3B1aWQ6IEZpeCBoYW5kbGluZyBvZiBYU0FWRSBk
eW5hbWljIGxlYXZlcyIpDQo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBDb29wZXIgPGFuZHJl
dy5jb29wZXIzQGNpdHJpeC5jb20+DQo+IFRlc3RlZC1ieTogQmFsYSBBbmRlZ3VlIEZyYW7D
p29pcyBMaW9ubmVsIDxiYWxhYW5kZWd1ZWZyYW5jb2lzbGlvbm5lbEBnbWFpbC5jb20+DQo+
IC0tLQ0KPiAgIHhlbi9hcmNoL3g4Ni9jcHVpZC5jIHwgNyArKysrLS0tDQo+ICAgMSBmaWxl
IGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYg
LS1naXQgYS94ZW4vYXJjaC94ODYvY3B1aWQuYyBiL3hlbi9hcmNoL3g4Ni9jcHVpZC5jDQo+
IGluZGV4IGE5YWViMmQyNjhhZC4uMGQ2MGEwZWJkMjA5IDEwMDY0NA0KPiAtLS0gYS94ZW4v
YXJjaC94ODYvY3B1aWQuYw0KPiArKysgYi94ZW4vYXJjaC94ODYvY3B1aWQuYw0KPiBAQCAt
NDcwLDEzICs0NzAsMTQgQEAgdm9pZCBndWVzdF9jcHVpZChjb25zdCBzdHJ1Y3QgdmNwdSAq
diwgdWludDMyX3QgbGVhZiwNCj4gICAgICAgICAgIHsNCj4gICAgICAgICAgIGNhc2UgMDoN
Cj4gICAgICAgICAgICAgICBpZiAoIHAtPmJhc2ljLnhzYXZlICkNCj4gLSAgICAgICAgICAg
ICAgICByZXMtPmIgPSB4c3RhdGVfdW5jb21wcmVzc2VkX3NpemUodi0+YXJjaC54Y3IwKTsN
Cj4gKyAgICAgICAgICAgICAgICByZXMtPmIgPSB4c3RhdGVfdW5jb21wcmVzc2VkX3NpemUo
DQo+ICsgICAgICAgICAgICAgICAgICAgIHYtPmFyY2gueGNyMCA/OiBYU1RBVEVfRlBfU1NF
KTsNCj4gICAgICAgICAgICAgICBicmVhazsNCj4gICANCj4gICAgICAgICAgIGNhc2UgMToN
Cj4gICAgICAgICAgICAgICBpZiAoIHAtPnhzdGF0ZS54c2F2ZWMgKQ0KPiAtICAgICAgICAg
ICAgICAgIHJlcy0+YiA9IHhzdGF0ZV9jb21wcmVzc2VkX3NpemUodi0+YXJjaC54Y3IwIHwN
Cj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHYt
PmFyY2gubXNycy0+eHNzLnJhdyk7DQo+ICsgICAgICAgICAgICAgICAgcmVzLT5iID0geHN0
YXRlX2NvbXByZXNzZWRfc2l6ZSgNCj4gKyAgICAgICAgICAgICAgICAgICAgKHYtPmFyY2gu
eGNyMCA/OiBYU1RBVEVfRlBfU1NFKSB8IHYtPmFyY2gubXNycy0+eHNzLnJhdyk7DQo+ICAg
ICAgICAgICAgICAgYnJlYWs7DQo+ICAgICAgICAgICB9DQo+ICAgICAgICAgICBicmVhazsN
Cj4gDQo+IGJhc2UtY29tbWl0OiBhYmZhYzY3Y2VkZGNkNTVlYTJjNjA4MGU0MGZiZGM3Nzk0
MWY0ZmFlDQoNClJldmlld2VkLWJ5OiBUZWRkeSBBc3RpZSA8dGVkZHkuYXN0aWVAdmF0ZXMu
dGVjaD4NCg==

--------------ZT9b001cMd3AMHD1eGM0kvol--

--------------TzpHIDHRk3YiBuOlh8vq0G61
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmslnS8FAwAAAAAACgkQZg+p0QLLz9A/
awwApN0tszNLJlot3e2EZSDux5cqsfgFVeXwFV6Wr6ZPzjuvyjUOgAKkfh/1ADOafy1IPC2lWbT5
gy6RXIVvpYLFJBgMzU8/3vdv8sXwvUicIJIeZ7oVx7C7lKm0xv78PFE4kH02dYjXtMoTLNUnqWeF
xj1depmtxPrvHzU5RlOCJRzl6voc/J7mEpA+7i1Wk9ifJEtmo/ArFjYjgqoQ8xQX4n5oDC3X7KGx
PJ+SRurd9P9G/tzYWdmfdp7ecU5X6VsGaoAkSkOrRFg2T54CYwzyDzxrr23gY9mU98Y15o65WEvE
LRon4wxOMNqcXau13A92UgrvM8xMutNyGnkK2xbO0MaFkCCAKh80cSFBxTW2XXqNy5+fs2mosdZj
ua3PihvsWx6YoU94ifcc0mhrqCTr/KWEc0/hedX3h5glGhd8IuHKRpV9hUXmUj2czJPxP5c1eSRZ
Ibgp4KbWTZV1opaeXdvAXw7ZAWQQCniWZfFwlbZhwbYBmYvyA6AQTXSHtFm4
=PSqk
-----END PGP SIGNATURE-----

--------------TzpHIDHRk3YiBuOlh8vq0G61--

