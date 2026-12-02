Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E25606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=YI1YioMs
Received: from list by lists.xenproject.org with outflank-mailman.1510838.1703424 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYo8p-0008Lg-CI; Wed, 02 Dec 2026 17:29:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510838.1703424; Wed, 02 Dec 2026 17:29:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYo8p-0008LZ-9U; Wed, 02 Dec 2026 17:29:15 +0000
Received: by outflank-mailman (input) for mailman id 1510838;
 Wed, 02 Dec 2026 17:29:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a237cd9a050006ba9@swg.vates.tech>)
 id 1xYo8o-0008LT-32
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 17:29:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYo8m-009WID-R8
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 18:29:12 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a237cd9a050006ba9@swg.vates.tech>)
 id 6b10553c-e002-0a2a0a5209dd-0a2a45079a20-34
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 18:29:12 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a237cd9a050006ba9@swg.vates.tech>)
 id 6b105568-b4ea-0a2a45070019-b9ff1c2393bb-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 18:29:12 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a237cd9a050006ba9.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 17:29:10 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 22CCA81B46;
 Wed,  2 Dec 2026 18:29:10 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=60PW2ZA/XlQZuTqFaeUgqMGhDsMRHacRtv4Tlfn1rFE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=YI1YioMsbv8BQjNBt5X5n3nr+ziIjNppMqH9xPdMNEtmWpbXrm+AdnwIvKyg3WsW1msGJxwKa
 kadqj4GnL9P4E0L6Gkbh3rO37vKFZiUniv1ldedbQzP3abEbp1cTXAOtGsLPyYoO0/7Rt5Pw4+L
 DaZEiVayo7S4GpsdJYBJXVCDVMHQyTXY/SKGOhegDjuxD1dh/GILuVq+2HLt/+ZMALdmMmsKIBI
 26GHvw/fhuFeqV+ZiFC9lrrAieygdc8CWvh9ZkQYq//S8GL+xtKHY9UjCAv3UnKId914VeKJgaE
 0FQGZAQotLCfzg1Eu/XaVTVXqaMawgS5YAsQGpPGASgw==
X-Zone-Loop: 7f879b3d6b48ef3bb028e87ebaaabfa579ea736a6bf3
x-campaign-type: default
x-transaction-id: 9100a4ee-ccb4-49a5-a461-742e4f22c37f
x-swg-uid: 01-d6f60876-1132-43ec-ba13-b49c9814405d
X-Mailer: Sweego
Message-ID:
 <1796232550.8631fc262581453bbf619ec5b2062170.1a237cd9a050006ba9@vates.tech>
x-swg-bid: 1796232550.8631fc262581453bbf619ec5b2062170.1a237cd9a050006ba9
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 2 Dec 2026 18:29:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86: Fully remove MPX support
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, George Dunlap <gwd@xenproject.org>
References: <20261202164759.1007512-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261202164759.1007512-1-andrew.cooper3@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------onqdDYWju9lc5E7dXwDmB0Sg"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796232550259
X-purgate-ID: tlsNG-ef75cf/1796232552-374D3AE4-56A76A64/0/0
X-purgate-type: clean
X-purgate-size: 6333
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------onqdDYWju9lc5E7dXwDmB0Sg
Content-Type: multipart/mixed; boundary="------------DvYkjFkHJtVUHuUR3mw1vmPR";
 protected-headers="v1"; hp="clear"
Message-ID: <052de733-3d45-46e0-8099-25530f133e58@vates.tech>
Date: Wed, 2 Dec 2026 18:29:09 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86: Fully remove MPX support
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, George Dunlap <gwd@xenproject.org>
References: <20261202164759.1007512-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261202164759.1007512-1-andrew.cooper3@citrix.com>

--------------DvYkjFkHJtVUHuUR3mw1vmPR
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMDIvMTIvMjAyNiDDoCAxNzo0OCwgQW5kcmV3IENvb3BlciBhIMOpY3JpdMKgOg0KPiBJ
bnRlbCBkcm9wcGVkIE1QWCBmcm9tIGhhcmR3YXJlIHN0YXJ0aW5nIGluIDIwMTkuICBHQ0Mg
OS4xICh0aGUgc2FtZSB5ZWFyKQ0KPiBkcm9wcGVkIHN1cHBvcnQsIGFzIGRpZCBMaW51eCA1
LjYgKDIwMjApLiAgWGVuIGNlYXNlZCBvZmZlcmluZyBNUFggdG8gVk1zIGJ5DQo+IGRlZmF1
bHQgaW4gNC4xNCAoYWxzbyAyMDIwKS4NCj4gDQo+IEFzaWRlIGZyb20gdGhlIHN1YnN0YW50
aWFsIHBlcmZvcm1hbmNlIGhpdCB3aGVuIHR1cm5lZCBvbiwgYW5kIHRoZSBoYXJkd2FyZQ0K
PiBzcGlsbGluZyBtZWNoYW5pc20gYmVpbmcgaW5jb21wYXRpYmxlIHdpdGggQyAoaS5lLiB0
aGUgcHJpbWFyeSB0YXJnZXQgZm9yDQo+IGFkZGl0aW9uYWwgYm91bmRzIGNoZWNraW5nKSwg
b25lIHByb2JsZW0gd2l0aCBNUFggaXMgdGhhdCB0aGUgQk5EQ0ZHVSByZWdpc3Rlcg0KPiBj
YW5ub3QgYmUgYWNjZXNzZWQgYnkgYW55dGhpbmcgZXhjZXB0IFhTQVZFIGluc3RydWN0aW9u
cy4NCj4gDQo+IFRoZSBlbXVsYXRvciBuZWVkaW5nIHRvIGFkanVzdCBCTkRDRkdVIHBsYWNl
cyBhIGJ1cmRlbiBvbiBYZW4ncyBYU0FWRSBjb2RlLA0KPiBhbmQgb24gdGhlIGZvcnRoY29t
aW5nIEFTSSBzZXJpZXMuICBUaGUgdGltZSBoYXMgY29tZSB0byBnZXQgcmlkIG9mIGl0IGZ1
bGx5LA0KPiB3aGljaCBhbHNvIGFsbG93cyB1cyB0byBzdG9wIGFsbG9jYXRpbmcgYW4gWFNU
QVRFIGJ1ZmZlciBmb3IgdGhlIGlkbGUgdkNQVXMsDQo+IGZvciB3aGljaCB0aGUgZW11bGF0
b3IncyBNUFggaGFuZGxpbmcgd2FzIHRoZSBvbmx5IHVzZXIuDQo+IA0KPiBTaWduZWQtb2Zm
LWJ5OiBBbmRyZXcgQ29vcGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29tPg0KPiAtLS0N
Cj4gQ0M6IEphbiBCZXVsaWNoIDxqYmV1bGljaEBzdXNlLmNvbT4NCj4gQ0M6IFJvZ2VyIFBh
dSBNb25uw6kgPHJvZ2VyQHhlbnByb2plY3Qub3JnPg0KPiBDQzogVGVkZHkgQXN0aWUgPHRl
ZGR5LmFzdGllQHZhdGVzLnRlY2g+DQo+IENDOiBHZW9yZ2UgRHVubGFwIDxnd2RAeGVucHJv
amVjdC5vcmc+DQo+IC0tLQ0KDQooLi4uKQ0KDQp4c2F2ZS5jIHN0aWxsIGhhcyBzb21lIGxv
Z2ljIHJlbGF0ZWQgdG8gTVBYDQoNCmlmICggY3B1X2hhc19tcHggKQ0KICAgICBjaGVja19u
ZXdfeHN0YXRlKCZzLCBYODZfWENSMF9CTkRDU1IgfCBYODZfWENSMF9CTkRSRUdTKTsNCg0K
SXMgaXQgaW50ZW5kZWQgb3Igc2hvdWxkIHdlIGRyb3AgaXQgYXMgd2VsbCA/DQoNCkFzaWRl
IHRoaXMgOiBSZXZpZXdlZC1ieTogVGVkZHkgQXN0aWUgPHRlZGR5LmFzdGllQHZhdGVzLnRl
Y2g+DQoNClRlZGR5DQo=

--------------DvYkjFkHJtVUHuUR3mw1vmPR--

--------------onqdDYWju9lc5E7dXwDmB0Sg
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsQVWUFAwAAAAAACgkQZg+p0QLLz9D1
4wv9EW20zamQsben3DlZBj0ns//kJZiEjqw+soobm6CtZOVos5AvezDJNgtA2kkV2kusaecjmtJY
/Q5MI2rjv2+TFk9EhZl0a9b5F14KNk+WUMXEL3jZ+LgMkO7y5da75v8YspkZq5Y31p0TiCcxhKfQ
z9ovvc/7MNGz2I2o5yDlJBLIddod6G/73W7sQgHI4UKi7omyAT0dyBnbSzdUGOtGoGZqLklfNjMQ
mO3rO/8XdJxJkxR7g+03m4KZ+pMNLU1Zmcm+Z7TfTl5PIsKSS3BnssKnxezesTRnVN3nhocH98FC
HlRSAVUq8Qc5T4YogQH8MrvQuzKGkuUOfe++Yeb60lONlJqZP+KiZPpgcRIPy6F3MBK1bVmlj4HN
qEfF3+iCOJl/+6TzKxwzFlWYhTgbj/f1Ij3118ghPYPxzWASpNa85nXa/rfbF0YB+3V0dTvpKerb
zbaRSJh0kFLpEzy+TLGzccf0Vm1ua+ioHry/1xiAdrRQqurRDwqfxyfuB+Cs
=lEyz
-----END PGP SIGNATURE-----

--------------onqdDYWju9lc5E7dXwDmB0Sg--

