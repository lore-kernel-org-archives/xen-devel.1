Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077D5606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=OJo/fXU3
Received: from list by lists.xenproject.org with outflank-mailman.1508627.1701526 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYOnL-0006ks-Qf; Tue, 01 Dec 2026 14:25:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508627.1701526; Tue, 01 Dec 2026 14:25:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYOnL-0006kl-NV; Tue, 01 Dec 2026 14:25:23 +0000
Received: by outflank-mailman (input) for mailman id 1508627;
 Tue, 01 Dec 2026 14:25:22 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231fee6d40008d13@swg.vates.tech>)
 id 1xYOnK-0006kM-3O
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 14:25:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYOnJ-0086fV-7M
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:25:21 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231fee6d40008d13@swg.vates.tech>)
 id 6b0ed8c4-e002-0a2a0a5209dd-0a2a450a9c4e-24
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 15:25:21 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231fee6d40008d13@swg.vates.tech>)
 id 6b0ed8d0-f2d2-0a2a450a0019-b9ff1c22b0ab-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 15:25:21 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a231fee6d40008d13.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 14:25:18 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id C447982811;
 Tue,  1 Dec 2026 15:25:17 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=6xNs5/yUy5h0TrBZk5HFTNlUPWJXeA+lYOrvgs1MgLE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=OJo/fXU3migjk12um/qV+BDA8BSy1Je1ud8Xl/ePc5cFABaQZDR2o2D+aKdJX6b+1pZtxsC+R
 LURWXgUPZoIDDrKCoYLev1pOfDCD7bQATltNJGpy+mHtoVDFcGgI0iXtF+irbcPMSvSBbXjPP+B
 QgW5D+7B+OMmeNNXY37l9whwYk2A1dws+LVUPEfSMOL7EKPWhq0ILBmTuiitZHVnVpAMNVNSuCR
 UQo0XzPbJnEQBqnix1CidwjillnnSvDpMYy1Ok/FYAy/vt67ZHCYVFjD5mRANtJpl/MM8IQVKZc
 dyVRTqFcLbyEU4+57K/larHdF6GOT7oXjMW9ynL+AZMw==
X-Zone-Loop: f7a1d4c823cce12154e2e17ecfaa483f076288641ae5
x-campaign-type: default
x-transaction-id: 9c409596-4578-430b-97aa-793da77aa5d0
x-swg-uid: 01-e1d1d61b-86db-469f-b7f1-288125dbcc18
X-Mailer: Sweego
Message-ID:
 <1796135118.8631fc262581453bbf619ec5b2062170.1a231fee6d40008d13@vates.tech>
x-swg-bid: 1796135118.8631fc262581453bbf619ec5b2062170.1a231fee6d40008d13
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 1 Dec 2026 15:25:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/4] Introduce a interface to query cpu status map
To: xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
 "Daniel P. Smith" <dpsmith@apertussolutions.com>
References: <20261007154048.117536-2-teddy.astie@vates.tech>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261007154048.117536-2-teddy.astie@vates.tech>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------NrsibOYe6P30SnmpZi0q0t41"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796135118053
X-purgate-ID: tlsNG-4011c0/1796135121-5A7DACFC-B95CA324/0/0
X-purgate-type: clean
X-purgate-size: 7883
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------NrsibOYe6P30SnmpZi0q0t41
Content-Type: multipart/mixed; boundary="------------0r9yekOze1NzDjsKMF0gBJXR";
 protected-headers="v1"; hp="clear"
Message-ID: <11363db1-6de5-41e6-b50b-7b69697aaba1@vates.tech>
Date: Tue, 1 Dec 2026 15:25:17 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/4] Introduce a interface to query cpu status map
To: xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
 "Daniel P. Smith" <dpsmith@apertussolutions.com>
References: <20261007154048.117536-2-teddy.astie@vates.tech>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261007154048.117536-2-teddy.astie@vates.tech>

--------------0r9yekOze1NzDjsKMF0gBJXR
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMDcvMTAvMjAyNiDDoCAxNzo0MywgVGVkZHkgQXN0aWUgYSDDqWNyaXTCoDoNCj4gSGVs
bG8sIHRoaXMgaXMgb3JpZ2luYWxseSBtZWFudCB0byBtYWtlIHhlbnBtIGdldC1jb3JlLXRl
bXAgbW9yZQ0KPiByb2J1c3QsIGJ1dCBoYXBwZW5zIHRvIGFsc28gYmUgdXNlZnVsIGluIG90
aGVyIGNhc2VzLg0KPiANCj4gQ1BVcyBjYW4gb2ZmbGluZSBmb3IgdmFyaW91cyByZWFzb25z
IGluY2x1ZGluZyBob3QtcGx1Z2dhYmxlIENQVXMNCj4gKHBvc3NpYmxlIENQVXMpIG9yIHRo
cm91Z2ggZXhwbGljaXQgb2ZmbGluaW5nIHdpdGggeGVuLWhwdG9vbA0KPiAocHJlc2VudCBi
dXQgb2ZmbGluZSkuIEhvd2V2ZXIsIHRoZXJlIGlzIG5vIHdheSB0byBwcm9iZSB3aGljaCBD
UFUNCj4gaXMgaW4gd2hpY2ggc3RhdGUgb3V0c2lkZSBvZiBYZW4gaXRzZWxmIChjcHVfb25s
aW5lX21hcCBhbmQgb3RoZXINCj4gbWFwcykuDQo+IA0KPiBUaGF0IGxlYWRzIHRvIHByb2Js
ZW1zIGluIHNvbWUgY2FzZXMgYXMgeGVucG0gZ2V0LWNvcmUtdGVtcCBtYXkgdHJ5DQo+IHRv
IHF1ZXJ5IENQVSB0ZW1wZXJhdHVyZSBvZiBvZmZsaW5lIENQVXMgKGxlYWRpbmcgdG8gRU5P
REVWKSBvcg0KPiBvYnNlcnZlIGEgaW5jb3JyZWN0IGNvcmVzX3Blcl9zb2NrZXQgKGlmIG9m
ZmxpbmUgQ1BVcyBhcmUgYSBwYXJ0IG9mDQo+IHRoZSBmaXJzdCBzb2NrZXQpLCBsZWFkaW5n
IHRvIGluY29uc2lzdGVudCBwYWNrYWdlIHRlbXBlcmF0dXJlcw0KPiByZXBvcnRpbmcuDQo+
IA0KPiBUaGUgZmlyc3QgY29tbWl0IGV4cG9zZSBhIG5ldyBzeXNjdGwgdG8gcXVlcnkgdGhl
IGNwdV9vbmxpbmVfbWFwLA0KPiBjcHVfcHJlc2VudF9tYXAgYW5kIGNwdV9wb3NzaWJsZV9t
YXAgYml0bWFwcy4NCj4gDQo+IFRoZSAyIGZvbGxvd2luZyBjb21taXRzIGFkZCBhIG1hdGNo
aW5nIGludGVyZmFjZSBpbiB4bCBhbmQgbmV3DQo+IGB4bCBpbmZvIC1tYCB0byBnZXQgdGhl
IENQVSBzdGF0dXMgbWFwIChPbmxpbmUvT2ZmbGluZSBzdGF0dXMNCj4gb2YgZWFjaCBwQ1BV
KS4NCj4gDQo+IEFuZCB0aGUgbGF0ZXN0IGNvbW1pdCByZXdvcmtzIHhlbnBtIGdldC1jb3Jl
LXRlbXAgY29yZS9zb2NrZXQNCj4gc2VsZWN0aW9uIGxvZ2ljIHRvIHByb3Blcmx5IGhhbmRs
ZSBjYXNlcyB3aGVuIENQVXMgYXJlIGJyb3VnaHQNCj4gb2ZmbGluZSBhbmQgYmUgbW9yZSBy
b2J1c3QgYWdhaW5zdCBzb21lIGNvbXBsaWNhdGVkIENQVSB0b3BvbG9naWVzLg0KPiANCj4g
VGhpcyBjYW4gYmUgdHJpdmlhbGx5IHRlc3RlZCB1c2luZyBgeGVuLWhwdG9vbCBjcHUte29u
LG9mZn1saW5lIE5gIHRvDQo+IGJyaW5nIGEgQ1BVIG9mZmxpbmUgYWxvbmcgd2l0aCBgeGwg
aW5mbyAtbWAgYW5kIGB4ZW5wbSBnZXQtY29yZS10ZW1wYA0KPiB0byBvYnNlcnZlIGl0Lg0K
PiANCj4gVGVkZHkgQXN0aWUgKDQpOg0KPiAgICBzeXNjdGw6IEludHJvZHVjZSBYRU5fU1lT
Q1RMX2dldF9jcHVfc3RhdHVzX21hcA0KPiAgICBsaWJ4bDogSW50cm9kdWNlIENQVSBzdGF0
dXMgbWFwIGludGVyZmFjZQ0KPiAgICB4bDogRXhwb3NlIENQVSBzdGF0dXMgbWFwIHdpdGgg
J3hsIGluZm8gLW0nDQo+ICAgIHhlbnBtOiBSZXdvcmsgZ2V0LWNvcmUtdGVtcCBhcm91bmQg
Q1BVIHN0YXR1cyBtYXAgYW5kIHRvcG9sb2d5DQo+IA0KPiAgIHRvb2xzL2luY2x1ZGUvbGli
eGwuaCAgICAgICAgICAgIHwgMTEgKysrKysrDQo+ICAgdG9vbHMvaW5jbHVkZS94ZW5jdHJs
LmggICAgICAgICAgfCAgNCArKw0KPiAgIHRvb2xzL2xpYnMvY3RybC94Y19taXNjLmMgICAg
ICAgIHwgNDUgKysrKysrKysrKysrKysrKysrKysrDQo+ICAgdG9vbHMvbGlicy9saWdodC9s
aWJ4bC5jICAgICAgICAgfCAzOSArKysrKysrKysrKysrKysrKysrDQo+ICAgdG9vbHMvbGli
cy9saWdodC9saWJ4bF90eXBlcy5pZGwgfCAgNiArKysNCj4gICB0b29scy9taXNjL3hlbnBt
LmMgICAgICAgICAgICAgICB8IDY3ICsrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0t
DQo+ICAgdG9vbHMveGwveGxfY21kdGFibGUuYyAgICAgICAgICAgfCAgNCArLQ0KPiAgIHRv
b2xzL3hsL3hsX2luZm8uYyAgICAgICAgICAgICAgIHwgNDYgKysrKysrKysrKysrKysrKysr
KystLQ0KPiAgIHhlbi9jb21tb24vc3lzY3RsLmMgICAgICAgICAgICAgIHwgMzQgKysrKysr
KysrKysrKysrKw0KPiAgIHhlbi9pbmNsdWRlL3B1YmxpYy9zeXNjdGwuaCAgICAgIHwgMTMg
KysrKysrKw0KPiAgIHhlbi94c20vZmxhc2svaG9va3MuYyAgICAgICAgICAgIHwgIDEgKw0K
PiAgIDExIGZpbGVzIGNoYW5nZWQsIDI1OCBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMo
LSkNCj4gDQoNClBpbmcuDQo=

--------------0r9yekOze1NzDjsKMF0gBJXR--

--------------NrsibOYe6P30SnmpZi0q0t41
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsO2M0FAwAAAAAACgkQZg+p0QLLz9CS
rQv/Xt1iEW7Svmr4L85dwUtsLCHn8bsIgz2ZYTCdfPuLmVYGl11yMkwpFrBNd4kvv9ZyIBJVSxnJ
Vj34QNNxZo28i5GHtFovmeREpiPoiC3R/cJ3mBCufpd9wah5NSW5ezlgm03TB19xSVOVU5bQFb/r
pcGKx4bgi8v7oQ9bWKqQJ5LyFLhDkP2xUgdPOcAFTmOVLmyI1TmWV0UtwdVYxlK5deWoOlLtJLzS
c9F2bhPoPF9eTWvcDE3oESzGiBjzAuWvJsCh2F1g1TYscR7AH0U8/k0yzWkZEr1XpYsm6rzHMDRM
n8pG5EbBBBDo8r+tBwgeO0R6wcNv5+4Z3oBbajcFA1ckJX3YoLDTP0RZvKQhKKjNnGnEEpSDbYXk
Ju82eql8g35Tor0O3m//60YQe3h+91G5tPQL+/OGr2LPwGLRlncIqS9XFPcxw0T4oJS8NSEigfNk
kNM+95DQB8Cuj3aOL76puaJYHnX6D1lCtJZtL2FZuE/gK/gESaeW4/XN752n
=f53G
-----END PGP SIGNATURE-----

--------------NrsibOYe6P30SnmpZi0q0t41--

