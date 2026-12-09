Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD81606A684
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=QGpRmr/E
Received: from list by lists.xenproject.org with outflank-mailman.1519236.1707670 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFKF-0002t2-LZ; Wed, 09 Dec 2026 10:55:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519236.1707670; Wed, 09 Dec 2026 10:55:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFKF-0002sv-Io; Wed, 09 Dec 2026 10:55:07 +0000
Received: by outflank-mailman (input) for mailman id 1519236;
 Wed, 09 Dec 2026 10:55:06 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a713d60000b8db@swg.vates.tech>)
 id 1xbFKE-0002so-RI
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 10:55:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbFKD-00GZnP-SO
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:55:05 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a713d60000b8db@swg.vates.tech>)
 id 6b193389-8faa-0a2a0a5109dd-0a2a45078df4-0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:55:05 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a713d60000b8db@swg.vates.tech>)
 id 6b193389-b4ea-0a2a45070019-b9ff1c229d49-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:55:05 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25a713d60000b8db.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 09 Dec 2026 10:55:00 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 95BC18282D;
 Wed,  9 Dec 2026 11:54:59 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=2mxQqjwMsY+XCTF9XAiFF4eh/VtqvXbu2GDymVTlbvc=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=QGpRmr/EDmmWotsewycleC2lbQZZ10HgHlcOX6jhO5DNSSKX5UCbwTeBbjbJjL/pKd7GSeWN/
 3vF53OoCygJlGBPqXcQJpECCe7Ar2rBAS4kaXOdRNh0xGN/x2WGDdipnje2PpjI+ELMrjfSCmkg
 rDf37gpevtwTf66wIEjyr0aJ5kG06YrxLxkzJxDHmYFcW3T11wvkbKp0A+DJOhMkFcA+kfV/sRc
 C05+Tmf5RR/fgFUp6DZlibGSP+9HtoazQ+48Yn+VF/hHMe2phJePwYq61+wdAAYhtTPBVylGm5c
 ATQI2clY1O01FrKDqvupojIcJmT04qi99D6m7E43kAsw==
X-Zone-Loop: 77d96ad96e6834d56571d82b5e5137b0c45112ef526e
x-campaign-type: default
x-transaction-id: 3b11abab-f739-410c-8746-5c19f8fff7f1
x-swg-uid: 01-73b2cdbf-4cc8-49c6-a0a2-134d7d5c9676
X-Mailer: Sweego
Message-ID:
 <1796813700.8631fc262581453bbf619ec5b2062170.1a25a713d60000b8db@vates.tech>
x-swg-bid: 1796813700.8631fc262581453bbf619ec5b2062170.1a25a713d60000b8db
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 9 Dec 2026 11:54:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: make RDRAND/RDSEED actually write their
 destination
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
References: <e8e80d3c-add0-4d94-bb09-e7238842b76f@suse.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <e8e80d3c-add0-4d94-bb09-e7238842b76f@suse.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------z50ft8bd6CdDpoQaCfWAgThi"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796813699706
X-purgate-ID: tlsNG-ef75cf/1796813705-A5EC6AE4-61596E4F/0/0
X-purgate-type: clean
X-purgate-size: 6306
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------z50ft8bd6CdDpoQaCfWAgThi
Content-Type: multipart/mixed; boundary="------------nmqt0H5Nn5MZnYfApRQYs2qs";
 protected-headers="v1"; hp="clear"
Message-ID: <d9fbbd37-88f7-4109-b047-22a80350447a@vates.tech>
Date: Wed, 9 Dec 2026 11:54:59 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: make RDRAND/RDSEED actually write their
 destination
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
References: <e8e80d3c-add0-4d94-bb09-e7238842b76f@suse.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <e8e80d3c-add0-4d94-bb09-e7238842b76f@suse.com>

--------------nmqt0H5Nn5MZnYfApRQYs2qs
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMDkvMTIvMjAyNiDDoCAwODoxOSwgSmFuIEJldWxpY2ggYSDDqWNyaXTCoDoNCj4gV2l0
aCB0aGUgZGVjb2RlX3R3b2J5dGVbXSBlbnRyeSBoYXZpbmcgSW1wbGljaXRPcHMsIHMtPmVh
LmJ5dGVzIHdpbGwNCj4gcmVtYWluIHplcm8uIEZpbGwgZHN0LmJ5dGVzIGZyb20gcy0+b3Bf
Ynl0ZXMuDQo+IA0KPiBGaXhlczogYThmZTRlYzUzMiAoIng4NmVtdWw6IHN1cHBvcnQgUkRS
QU5EL1JEU0VFRCIpDQo+IFJlcG9ydGVkLWJ5OiBSb2dlciBQYXUgTW9ubsOpIDxyb2dlci5w
YXVAYW1kLmNvbT4NCj4gT1NTLVNjYW5uZXItSUQ6IEFOVC0yMDI2LVRLVEVaWjlGDQo+IFNp
Z25lZC1vZmYtYnk6IEphbiBCZXVsaWNoIDxqYmV1bGljaEBzdXNlLmNvbT4NCj4gDQo+IC0t
LSBhL3hlbi9hcmNoL3g4Ni94ODZfZW11bGF0ZS8wZmM3LmMNCj4gKysrIGIveGVuL2FyY2gv
eDg2L3g4Nl9lbXVsYXRlLzBmYzcuYw0KPiBAQCAtMzUsNyArMzUsNyBAQCBpbnQgeDg2ZW11
bF8wZmM3KHN0cnVjdCB4ODZfZW11bGF0ZV9zdGF0DQo+ICAgICAgICAgICAgICAgZ2VuZXJh
dGVfZXhjZXB0aW9uX2lmKHMtPnZleC5wZnggPj0gdmV4X2YzLCBYODZfRVhDX1VEKTsNCj4g
ICAgICAgICAgICAgICB2Y3B1X211c3RfaGF2ZShyZHJhbmQpOw0KPiAgICAgICAgICAgICAg
ICpkc3QgPSBzLT5lYTsNCj4gLSAgICAgICAgICAgIHN3aXRjaCAoIHMtPm9wX2J5dGVzICkN
Cj4gKyAgICAgICAgICAgIHN3aXRjaCAoIGRzdC0+Ynl0ZXMgPSBzLT5vcF9ieXRlcyApDQo+
ICAgICAgICAgICAgICAgew0KPiAgICAgICAgICAgICAgIGNhc2UgMjoNCj4gICAgICAgICAg
ICAgICAgICAgYXNtICggInJkcmFuZCAldzAiIEFTTV9GTEFHX09VVCgsICI7IHNldGMgJTEi
KQ0KPiBAQCAtNzcsNyArNzcsNyBAQCBpbnQgeDg2ZW11bF8wZmM3KHN0cnVjdCB4ODZfZW11
bGF0ZV9zdGF0DQo+ICAgICAgICAgICAgICAgZ2VuZXJhdGVfZXhjZXB0aW9uX2lmKHMtPnZl
eC5wZnggPj0gdmV4X2YzLCBYODZfRVhDX1VEKTsNCj4gICAgICAgICAgICAgICB2Y3B1X211
c3RfaGF2ZShyZHNlZWQpOw0KPiAgICAgICAgICAgICAgICpkc3QgPSBzLT5lYTsNCj4gLSAg
ICAgICAgICAgIHN3aXRjaCAoIHMtPm9wX2J5dGVzICkNCj4gKyAgICAgICAgICAgIHN3aXRj
aCAoIGRzdC0+Ynl0ZXMgPSBzLT5vcF9ieXRlcyApDQo+ICAgICAgICAgICAgICAgew0KPiAg
ICAgICAgICAgICAgIGNhc2UgMjoNCj4gICAgICAgICAgICAgICAgICAgYXNtICggInJkc2Vl
ZCAldzAiIEFTTV9GTEFHX09VVCgsICI7IHNldGMgJTEiKQ0KDQpSZXZpZXdlZC1ieTogVGVk
ZHkgQXN0aWUgPHRlZGR5LmFzdGllQHZhdGVzLnRlY2g+DQoNClRlZGR5DQo=

--------------nmqt0H5Nn5MZnYfApRQYs2qs--

--------------z50ft8bd6CdDpoQaCfWAgThi
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsZM4MFAwAAAAAACgkQZg+p0QLLz9By
+wv9ElECmqkj9OpbVzeIM9JgugWAXgikn8RJL4a6wqE5ToTzcHUrlmABmHQp2jkBPmC6yGXrSKD2
IfMO1XLIjDPzE1cPQ220h15tqqpu4sDLIkxrEBudcReJq1nvuxgvvAbCfWaZDFpR1nyZaFzuyU20
MdpiDR6ZhfTR4K5xXCKdUvMD/W4zb6Vq/i1GM9m77Gi+3XyblwjEtxYHt05yD9j4lTBvF1iIA9+/
4dYrRWWFUx59bGTyxgKuul1Tphx+UUO3vO8VT4FmF4TxuNJgemYY6tb4j5UBx4mBsbSumTR8m164
IWVMdh80MmhKwt9nf9k3KdXMHE3WrhlFv9E6oUWUHOBGNrdzuw3k2luXl51QCc5vh4GfzEwKUIsD
HMQV5Hc9rDkAQc2yGIfhqwjBJcys2poDhSON1QA6vkZMJElLZAWfF3EiOwrazISeUMMtbz7iVLzJ
KxQnMH4rg8loDj4z7+TBZXgR3lr9UXGylcMzdJyxxHIfbYLoz8pxm5AlCTVJ
=W1l4
-----END PGP SIGNATURE-----

--------------z50ft8bd6CdDpoQaCfWAgThi--

