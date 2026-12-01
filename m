Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EC5606A6B9
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=mCvTSCxu
Received: from list by lists.xenproject.org with outflank-mailman.1508617.1701517 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYOhO-0005Ak-4T; Tue, 01 Dec 2026 14:19:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508617.1701517; Tue, 01 Dec 2026 14:19:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYOhO-0005Ad-16; Tue, 01 Dec 2026 14:19:14 +0000
Received: by outflank-mailman (input) for mailman id 1508617;
 Tue, 01 Dec 2026 14:19:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231f93ac30008d13@swg.vates.tech>)
 id 1xYOhM-0005AX-RD
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 14:19:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYOhL-00EWg9-WE
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:19:12 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231f93ac30008d13@swg.vates.tech>)
 id 6b0ed75c-e002-0a2a0a5209dd-0a2a4504d652-16
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 15:19:11 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a231f93ac30008d13@swg.vates.tech>)
 id 6b0ed75f-b57f-0a2a45040019-b9ff1c239f17-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 15:19:11 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a231f93ac30008d13.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 14:19:06 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 08E2E8235E;
 Tue,  1 Dec 2026 15:19:06 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=/PVjIhMkdgcK+l5mx+/wyBZ1Zcb1+Y4nk/Gjk72unBQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=mCvTSCxuUmveBD7H54FjuDOGW9LeFd1/pGb3xvELAvn+tgG0HX4UYfGHiIdHngrlXDujET224
 n7qmyTr8YpGSibedv2tdnMtAS3hwM1zsVX+2pvUYZN76XN+S6V6ehTZ7eurdHI7HwjlRmzM/OBr
 y21m82kLn6pX8aTNbbaqeBXBu9qgKZAQdgyfHIh2hfIOkCWcPNM9JSPm6Tj9H+QqnH0iPGUNr8G
 dggD5cIwaPasOwKBcLdL8KpVtrftpdups2hGxCHo3EedVQOm7zsET6HXGjH7ASnC5LmmYhKmtsw
 yq86+FwclZCt3/Wt5pQj4wHLDSpOXoQyshksmv0BcZmw==
X-Zone-Loop: 9d050d305793b016116c4b7a9b1df6de7e3ec2e1cd0d
x-campaign-type: default
x-transaction-id: 0b69b7a8-8460-406d-858f-a1f925b8a753
x-swg-uid: 01-64faee27-567f-452b-8a52-f70467345384
X-Mailer: Sweego
Message-ID:
 <1796134746.8631fc262581453bbf619ec5b2062170.1a231f93ac30008d13@vates.tech>
x-swg-bid: 1796134746.8631fc262581453bbf619ec5b2062170.1a231f93ac30008d13
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 1 Dec 2026 15:19:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] vmx/apicv: APICv and IOMMU posted interrupt
 improvements
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper
 <andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Denis Mukhin <dmukhin@xen.org>
References: <1792504313.8631fc262581453bbf619ec5b2062170.1a1599536d8000f79f@vates.tech>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <1792504313.8631fc262581453bbf619ec5b2062170.1a1599536d8000f79f@vates.tech>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------d3YlsJpXyfP9ZXEjgWVGsI0P"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796134746155
X-purgate-ID: tlsNG-ebf023/1796134751-C1AD0B50-F73B169A/0/0
X-purgate-type: clean
X-purgate-size: 6380
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------d3YlsJpXyfP9ZXEjgWVGsI0P
Content-Type: multipart/mixed; boundary="------------zc9udDNj4j9SaCNcJSa92Rka";
 protected-headers="v1"; hp="clear"
Message-ID: <9867d0b0-6c9a-459f-9dad-b16148414c35@vates.tech>
Date: Tue, 1 Dec 2026 15:19:05 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] vmx/apicv: APICv and IOMMU posted interrupt
 improvements
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper
 <andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Denis Mukhin <dmukhin@xen.org>
References: <1792504313.8631fc262581453bbf619ec5b2062170.1a1599536d8000f79f@vates.tech>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <1792504313.8631fc262581453bbf619ec5b2062170.1a1599536d8000f79f@vates.tech>

--------------zc9udDNj4j9SaCNcJSa92Rka
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMjAvMTAvMjAyNiDDoCAxNTo1NSwgVGVkZHkgQXN0aWUgYSDDqWNyaXTCoDoNCj4gVmFy
aW91cyBpbXByb3ZlbWVudHMgYXJvdW5kIEFQSUN2L2lvbW11LWludHBvc3QgZm91bmQgYnkg
Q2xhdWRlIEZhYmxlDQo+IChhbmQgT3B1cykuDQo+IA0KPiBTb21lIG9mIHRoZSBBUElDdiBi
dWdmaXhlcyBtYWtlcyBBUElDdiBiZWhhdmlvciBhbGlnbiBiZXR0ZXIgd2l0aA0KPiBlbXVs
YXRlZCBsYXBpYy4NCj4gDQo+IFRlc3Rpbmcgc2hvd3MgdGhhdCAiRG9uJ3QgbG9zZSBwb3N0
ZWQgaW50ZXJydXB0cyB3aGlsZSBTTj0xIiB2YXN0bHkNCj4gaW1wcm92ZXMgVlQtZCBpbnRl
cnJ1cHQgcG9zdGluZyByZWxpYWJpbGl0eS4NCj4gSSBndWVzcyB0aGVyZSdzIG1vcmUgc3R1
ZmYgdG8gZml4IChlc3BlY2lhbGx5IGFyb3VuZCBjb21tZW50cyksIGJ1dA0KPiB0aGF0J3Mg
cHJvYmFibHkgYSBnb29kIHN0YXJ0Lg0KPiANCj4gSSdtIG5vdCBzdXJlIGhvdyB0aGUgY3Vy
cmVudCBIVk0gaW5mcmEgYXJvdW5kIGludGVycnVwdCBwb3N0aW5nDQo+IGZpdHMgd2l0aCBB
TUQgQVZJQy4gRmVlZGJhY2sgd2VsY29tZS4NCj4gDQo+IFRlZGR5IEFzdGllICg2KToNCj4g
ICAgdm14L2FwaWN2OiBGaXggdm14X3BpX2hvb2tzX2Fzc2lnbigpIGNvbW1lbnQNCj4gICAg
eDg2L3ZsYXBpYzogRml4IGhhcmR3YXJlIHZpcnR1YWxpemVkIEFQSUMgc3RhdGUgYWZ0ZXIg
cmVzZXQNCj4gICAgdm14L2FwaWN2OiBEb24ndCBsb3NlIHBvc3RlZCBpbnRlcnJ1cHRzIHdo
aWxlIFNOPTENCj4gICAgdm14L2FwaWN2OiBGdWxseSBkZWFzc2lnbiB0aGUgUEkgaG9va3Mg
d2hlbiB0aGUgbGFzdCBkZXZpY2UgaXMgcmVtb3ZlZA0KPiAgICB2bXgvYXBpY3Y6IFJlcGxh
Y2UgdGhlIFBJX0NTV197RlJPTSxUT30gZmxhZ3Mgd2l0aCBhIGJvb2xlYW4NCj4gICAgdm14
L2FwaWN2OiBEb24ndCBkZWZlciBSVkkgdXBkYXRlIHdoZW4gYW4gZXZlbnQgaXMgcGVuZGlu
ZyBpbmplY3Rpb24NCj4gDQo+ICAgeGVuL2FyY2gveDg2L2h2bS92bGFwaWMuYyAgICAgICAg
ICAgICAgfCAgNDMgKysrKysrLQ0KPiAgIHhlbi9hcmNoL3g4Ni9odm0vdm14L2ludHIuYyAg
ICAgICAgICAgIHwgIDExICstDQo+ICAgeGVuL2FyY2gveDg2L2h2bS92bXgvdm14LmMgICAg
ICAgICAgICAgfCAxNTkgKysrKysrKysrKysrKysrKy0tLS0tLS0tLQ0KPiAgIHhlbi9hcmNo
L3g4Ni9pbmNsdWRlL2FzbS9odm0vZG9tYWluLmggIHwgICAzICstDQo+ICAgeGVuL2FyY2gv
eDg2L2luY2x1ZGUvYXNtL2h2bS92bXgvdm14LmggfCAgIDUgKw0KPiAgIDUgZmlsZXMgY2hh
bmdlZCwgMTYwIGluc2VydGlvbnMoKyksIDYxIGRlbGV0aW9ucygtKQ0KPiANCg0KUGluZy4N
Cg==

--------------zc9udDNj4j9SaCNcJSa92Rka--

--------------d3YlsJpXyfP9ZXEjgWVGsI0P
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsO11kFAwAAAAAACgkQZg+p0QLLz9Cv
ZAwAgtpc6UBVzooYBB7qVGmL9AUpujH9acAfYPgfR3a5zGf1XWBF1zL8q0vv4DqSo68by+XAhzNq
iLVpA5qDeayjYU/bbOlVzYKljYJV68QEQcnU/FhpSKq4njD1Y9ohBRR3bn8gQfDaWqe/ogeP8C1R
8+9JEoWMgoFmlIghHHDHAWAAwVeeuQhQamlqAndKuj04zew7sQeVI3B0eI16dLlfT1PXOyWm1VUW
ueh7tfaLnbARzyB76611RfgVKSmXA8j4exTlNbNpmI0UNUf4664f9S+UvKb2WthVrNA+tbM8kIwe
5TQ/C16VHTGoOiWHF0ut8toawmr795IttS0j/gs7nfDUrrWwMmZlgQVBJ1QEDAeSS6s1cJtw+xSQ
3m21Xbp9g462ksn1Bhtc8FUcUGTHKXp9DXmi48XwcXPp04XMqwrUWEQ+AsoPE9K0vaZwslVMDlsO
p4sMFfmGbDLb925x2LSOsWjaXPzPy9zqVDwnhNiqiBxXIxccO+G0TRIJiitX
=J3n1
-----END PGP SIGNATURE-----

--------------d3YlsJpXyfP9ZXEjgWVGsI0P--

