Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C9C606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ZtsTfe2T
Received: from list by lists.xenproject.org with outflank-mailman.1519151.1707592 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbEXR-0002el-VM; Wed, 09 Dec 2026 10:04:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519151.1707592; Wed, 09 Dec 2026 10:04:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbEXR-0002ee-Sd; Wed, 09 Dec 2026 10:04:41 +0000
Received: by outflank-mailman (input) for mailman id 1519151;
 Wed, 09 Dec 2026 10:04:41 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a43154b000b8db@swg.vates.tech>)
 id 1xbEXQ-0002eX-Gz
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 10:04:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbEXP-004MW6-Gr
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:04:39 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a43154b000b8db@swg.vates.tech>)
 id 6b1927ab-bab6-0a2a0a5309dd-0a2a4507a686-24
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:04:39 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25a43154b000b8db@swg.vates.tech>)
 id 6b1927b6-b4ea-0a2a45070019-b9ff1c23ab5d-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:04:39 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25a43154b000b8db.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 09 Dec 2026 10:04:35 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id C91E2808DB;
 Wed,  9 Dec 2026 11:04:34 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=J85zaHmMu8T3toRAw8jWa9m3gUHZ0eP83agw1bhL5wo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=ZtsTfe2Tz1EhxErlcpkT7YLlKUmywH0tDNOctbu0tTZGNU1+ZXg3ryJY6yasujW/cMVi4Q6x+
 v4CSKNk0DavdVB5SeJT/+aikaRuJzjflOPHfgyFPgdIkhcm3Pb2FLvzuGLmP0IAKuYqUfjhkFVP
 c4PhgV+aMfLz8ge5k59wP8EXWbcmEo6h5rjQ+MPwJtmGP3U+5k6XIiRkebUvJK+5s+udWqWcPGc
 fGdOl63p8UtB6LOe1pyfTQTlvMnT9RKdB2GFuC/lPJjJSm7+3Z+rpoArXCbsfBVieLBmQHMhqzc
 gqez9zOBu0niYmpHVsGxUznsTGviOmDJItV5RBS4FMrA==
X-Zone-Loop: 39536709c4bcecd96925cb636b6389bced590d3fbcc2
x-campaign-type: default
x-transaction-id: c46baaf3-4889-436b-a2bb-d88cd5706428
x-swg-uid: 01-17170755-72bb-4c68-8b6d-b1f548908315
X-Mailer: Sweego
Message-ID:
 <1796810675.8631fc262581453bbf619ec5b2062170.1a25a43154b000b8db@vates.tech>
x-swg-bid: 1796810675.8631fc262581453bbf619ec5b2062170.1a25a43154b000b8db
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 9 Dec 2026 11:04:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/vvmx: offer RDRAND, RDSEED exiting to L1
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com, jbeulich@suse.com, roger@xenproject.org
References: <20261209094426.437559-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261209094426.437559-1-chunjie.zhu@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ZbVnJ5gtcgXPRht8n5WVVR0z"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796810674954
X-purgate-ID: tlsNG-ef75cf/1796810679-A7ED6AE4-A57D37E9/0/0
X-purgate-type: clean
X-purgate-size: 11122
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ZbVnJ5gtcgXPRht8n5WVVR0z
Content-Type: multipart/mixed; boundary="------------G6LPvGvbBhWy0EhWM4O09CWd";
 protected-headers="v1"; hp="clear"
Message-ID: <92321f81-bd1f-493b-b376-474028d9a1d5@vates.tech>
Date: Wed, 9 Dec 2026 11:04:34 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/vvmx: offer RDRAND, RDSEED exiting to L1
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com, jbeulich@suse.com, roger@xenproject.org
References: <20261209094426.437559-1-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261209094426.437559-1-chunjie.zhu@citrix.com>

--------------G6LPvGvbBhWy0EhWM4O09CWd
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMDkvMTIvMjAyNiDDoCAxMDo0NCwgY2h1bmppZS56aHVAY2l0cml4LmNvbSBhIMOpY3Jp
dMKgOg0KPiBGcm9tOiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4LmNvbT4NCj4g
DQo+IEh5cGVyLVYgcmVmdXNlcyB0byBsYXVuY2ggdW5sZXNzIGl0IHNlZXMgZWFjaCBDUFVJ
RCBmZWF0dXJlcyBpcw0KPiBjb25zaXN0ZW50IHdpdGggVk0tRVhFQ1VUSU9OIGNvbnRyb2wu
DQo+IA0KPiBPZmZlciBSRFJBTkQgYW5kIFJEU0VFRCBleGl0aW5nLCBhbmQgcmVmbGVjdCB0
aGUgcmVzdWx0aW5nIGV4aXRzIHRvIEwxLg0KPiA+IFNpZ25lZC1vZmYtYnk6IENodW5qaWUg
Wmh1IDxjaHVuamllLnpodUBjaXRyaXguY29tPg0KPiAtLS0NCj4gdjEgLT4gdjI6DQo+ICAg
KiBEcm9wcGVkIHRoZSBDUFVJRCBtYXNraW5nIG9mIFhTQVZFUy9SRFJBTkQvUkRTRUVELiAg
WFNBVkVTIGlzIG5vdyBoaWRkZW4NCj4gICAgIGJ5IGRlZmF1bHQgYnkgOGZiZDhlYjdhMDA1
ICgieDg2L2NwdS1wb2xpY3k6IEhpZGUgWFNBVkVTIGZyb20gZ3Vlc3RzIGJ5DQo+ICAgICBk
ZWZhdWx0IikuDQo+ICAgKiBJbnN0ZWFkLCBvZmZlciBSRFJBTkQvUkRTRUVEIGV4aXRpbmcg
dG8gTDEsIGdhdGVkIG9uIHRoZSBDUFVJRCBwb2xpY3ksIGFuZA0KPiAgICAgcmVmbGVjdCB0
aGUgZXhpdHMgdG8gTDEuDQo+IA0KPiB2MSB3YXMgIltQQVRDSCB2MSAwLzJdIHg4Ni9jcHVp
ZDogSGlkZSBYU0FWRVMvUkRSQU5EL1JEU0VFRCBmcm9tIG5lc3RlZCBWTVgNCj4gZ3Vlc3Rz
Ii4NCj4gDQo+ICAgeGVuL2FyY2gveDg2L2h2bS92bXgvdnZteC5jICAgICAgICAgICAgIHwg
MTQgKysrKysrKysrKysrKysNCj4gICB4ZW4vYXJjaC94ODYvaW5jbHVkZS9hc20vaHZtL3Zt
eC92bWNzLmggfCAgMiArKw0KPiAgIHhlbi9hcmNoL3g4Ni9pbmNsdWRlL2FzbS9odm0vdm14
L3ZteC5oICB8ICAyICsrDQo+ICAgMyBmaWxlcyBjaGFuZ2VkLCAxOCBpbnNlcnRpb25zKCsp
DQo+IA0KPiBkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L2h2bS92bXgvdnZteC5jIGIveGVu
L2FyY2gveDg2L2h2bS92bXgvdnZteC5jDQo+IGluZGV4IDhkNzMwZDdiZTg1My4uMWI2ZjYz
MjNhNjQ4IDEwMDY0NA0KPiAtLS0gYS94ZW4vYXJjaC94ODYvaHZtL3ZteC92dm14LmMNCj4g
KysrIGIveGVuL2FyY2gveDg2L2h2bS92bXgvdnZteC5jDQo+IEBAIC0yMjc2LDYgKzIyNzYs
MTAgQEAgaW50IG52bXhfbXNyX3JlYWRfaW50ZXJjZXB0KHVuc2lnbmVkIGludCBtc3IsIHU2
NCAqbXNyX2NvbnRlbnQpDQo+ICAgICAgICAgICAgICAgICAgU0VDT05EQVJZX0VYRUNfRU5B
QkxFX1ZQSUQgfA0KPiAgICAgICAgICAgICAgICAgIFNFQ09OREFSWV9FWEVDX1VOUkVTVFJJ
Q1RFRF9HVUVTVCB8DQo+ICAgICAgICAgICAgICAgICAgU0VDT05EQVJZX0VYRUNfRU5BQkxF
X0VQVDsNCj4gKyAgICAgICAgaWYgKCBkLT5hcmNoLmNwdWlkLT5iYXNpYy5yZHJhbmQgKQ0K
PiArICAgICAgICAgICAgZGF0YSB8PSBTRUNPTkRBUllfRVhFQ19SRFJBTkRfRVhJVElORzsN
Cj4gKyAgICAgICAgaWYgKCBkLT5hcmNoLmNwdWlkLT5mZWF0LnJkc2VlZCApDQo+ICsgICAg
ICAgICAgICBkYXRhIHw9IFNFQ09OREFSWV9FWEVDX1JEU0VFRF9FWElUSU5HOw0KDQpJIGRv
bid0IHRoaW5rIGl0J3Mgd29ydGggZmlsdGVyaW5nIHdoYXQgd2UgZXhwb3NlIHRvIHRoZSBn
dWVzdCBiYXNpbmcgb24gDQpjcHVpZCBmb3IgdGhlIG5hdGl2ZSBmZWF0dXJlLg0KDQpJbiBw
YXJ0aWN1bGFyLCBpZiB0aGUgaG9zdCBoYXMgU0VDT05EQVJZX0VYRUNfUkRSQU5EX0VYSVRJ
TkcgKG9yIA0KU0VDT05EQVJZX0VYRUNfUkRTRUVEX0VYSVRJTkcpLCBpdCB3aWxsIGJlIHVz
YWJsZSBieSB0aGUgZ3Vlc3QgDQpyZWdhcmRsZXNzIG9mIHdoYXQgd2UgZmlsdGVyIGhlcmUu
IElkZWFsbHksIHdlIHdhbnQgYSBkZWRpY2F0ZWQgQ1BVIA0KcG9saWN5IGZvciB0aGVzZSBu
ZXN0ZWQgdmlydCBmZWF0dXJlcyAoc2VwYXJhdGUgdG8gdGhlaXIgbmF0aXZlIA0KY291bnRl
cnBhcnRzKSwgYnV0IHRoYXQncyBub3QgYSB0aGluZyB5ZXQuDQoNClNvIEkgd291bGQganVz
dCBkcm9wIHRoZXNlIDIgaWYgY2xhdXNlcyBhbmQgYWRkIHRoZXNlIDIgU0VDT05EQVJZX0VY
RUNfKiANCndpdGggdGhlIG90aGVyIG9uZXMuDQoNCj4gICAgICAgICAgIGRhdGEgPSBnZW5f
dm14X21zcihkYXRhLCAwLCBob3N0X2RhdGEpOw0KPiAgICAgICAgICAgYnJlYWs7DQo+ICAg
ICAgIGNhc2UgTVNSX0lBMzJfVk1YX0VYSVRfQ1RMUzoNCj4gQEAgLTI1NjgsNiArMjU3Miwx
NiBAQCBpbnQgbnZteF9uMl92bWV4aXRfaGFuZGxlcihzdHJ1Y3QgY3B1X3VzZXJfcmVncyAq
cmVncywNCj4gICAgICAgICAgIGlmICggY3RybCAmIFNFQ09OREFSWV9FWEVDX0RFU0NSSVBU
T1JfVEFCTEVfRVhJVElORyApDQo+ICAgICAgICAgICAgICAgbnZjcHUtPm52X3ZtZXhpdF9w
ZW5kaW5nID0gMTsNCj4gICAgICAgICAgIGJyZWFrOw0KPiArICAgIGNhc2UgRVhJVF9SRUFT
T05fUkRSQU5EOg0KPiArICAgICAgICBjdHJsID0gX19uMl9zZWNvbmRhcnlfZXhlY19jb250
cm9sKHYpOw0KPiArICAgICAgICBpZiAoIGN0cmwgJiBTRUNPTkRBUllfRVhFQ19SRFJBTkRf
RVhJVElORyApDQo+ICsgICAgICAgICAgICBudmNwdS0+bnZfdm1leGl0X3BlbmRpbmcgPSAx
Ow0KPiArICAgICAgICBicmVhazsNCj4gKyAgICBjYXNlIEVYSVRfUkVBU09OX1JEU0VFRDoN
Cj4gKyAgICAgICAgY3RybCA9IF9fbjJfc2Vjb25kYXJ5X2V4ZWNfY29udHJvbCh2KTsNCj4g
KyAgICAgICAgaWYgKCBjdHJsICYgU0VDT05EQVJZX0VYRUNfUkRTRUVEX0VYSVRJTkcgKQ0K
PiArICAgICAgICAgICAgbnZjcHUtPm52X3ZtZXhpdF9wZW5kaW5nID0gMTsNCj4gKyAgICAg
ICAgYnJlYWs7DQo+ICAgICAgIGNhc2UgRVhJVF9SRUFTT05fVk1YX1BSRUVNUFRJT05fVElN
RVJfRVhQSVJFRDoNCj4gICAgICAgICAgIGN0cmwgPSBfX24yX3Bpbl9leGVjX2NvbnRyb2wo
dik7DQo+ICAgICAgICAgICBpZiAoIGN0cmwgJiBQSU5fQkFTRURfUFJFRU1QVF9USU1FUiAp
DQo+IGRpZmYgLS1naXQgYS94ZW4vYXJjaC94ODYvaW5jbHVkZS9hc20vaHZtL3ZteC92bWNz
LmggYi94ZW4vYXJjaC94ODYvaW5jbHVkZS9hc20vaHZtL3ZteC92bWNzLmgNCj4gaW5kZXgg
MGJmOTc3MzNjZGI2Li5jM2ViNjhhYWQ4M2IgMTAwNjQ0DQo+IC0tLSBhL3hlbi9hcmNoL3g4
Ni9pbmNsdWRlL2FzbS9odm0vdm14L3ZtY3MuaA0KPiArKysgYi94ZW4vYXJjaC94ODYvaW5j
bHVkZS9hc20vaHZtL3ZteC92bWNzLmgNCj4gQEAgLTI2Miw5ICsyNjIsMTEgQEAgdm9pZCB2
bXhfdm1jc19yZWxvYWQoc3RydWN0IHZjcHUgKnYpOw0KPiAgICNkZWZpbmUgU0VDT05EQVJZ
X0VYRUNfQVBJQ19SRUdJU1RFUl9WSVJUICAgICAgIDB4MDAwMDAxMDBVDQo+ICAgI2RlZmlu
ZSBTRUNPTkRBUllfRVhFQ19WSVJUVUFMX0lOVFJfREVMSVZFUlkgICAgMHgwMDAwMDIwMFUN
Cj4gICAjZGVmaW5lIFNFQ09OREFSWV9FWEVDX1BBVVNFX0xPT1BfRVhJVElORyAgICAgICAw
eDAwMDAwNDAwVQ0KPiArICNkZWZpbmUgU0VDT05EQVJZX0VYRUNfUkRSQU5EX0VYSVRJTkcg
ICAgICAgICAgIDB4MDAwMDA4MDBVDQo+ICAgI2RlZmluZSBTRUNPTkRBUllfRVhFQ19FTkFC
TEVfSU5WUENJRCAgICAgICAgICAgMHgwMDAwMTAwMFUNCj4gICAjZGVmaW5lIFNFQ09OREFS
WV9FWEVDX0VOQUJMRV9WTV9GVU5DVElPTlMgICAgICAweDAwMDAyMDAwVQ0KPiAgICNkZWZp
bmUgU0VDT05EQVJZX0VYRUNfRU5BQkxFX1ZNQ1NfU0hBRE9XSU5HICAgIDB4MDAwMDQwMDBV
DQo+ICArI2RlZmluZSBTRUNPTkRBUllfRVhFQ19SRFNFRURfRVhJVElORyAgICAgICAgICAg
MHgwMDAxMDAwMFUNCj4gICAjZGVmaW5lIFNFQ09OREFSWV9FWEVDX0VOQUJMRV9QTUwgICAg
ICAgICAgICAgICAweDAwMDIwMDAwVQ0KPiAgICNkZWZpbmUgU0VDT05EQVJZX0VYRUNfRU5B
QkxFX1ZJUlRfRVhDRVBUSU9OUyAgIDB4MDAwNDAwMDBVDQo+ICAgI2RlZmluZSBTRUNPTkRB
UllfRVhFQ19YU0FWRVMgICAgICAgICAgICAgICAgICAgMHgwMDEwMDAwMFUNCj4gZGlmZiAt
LWdpdCBhL3hlbi9hcmNoL3g4Ni9pbmNsdWRlL2FzbS9odm0vdm14L3ZteC5oIGIveGVuL2Fy
Y2gveDg2L2luY2x1ZGUvYXNtL2h2bS92bXgvdm14LmgNCj4gaW5kZXggYjdiOGJjMGM4NDgw
Li5hMTlhZDkwMjhmMzggMTAwNjQ0DQo+IC0tLSBhL3hlbi9hcmNoL3g4Ni9pbmNsdWRlL2Fz
bS9odm0vdm14L3ZteC5oDQo+ICsrKyBiL3hlbi9hcmNoL3g4Ni9pbmNsdWRlL2FzbS9odm0v
dm14L3ZteC5oDQo+IEBAIC0xOTQsOCArMTk0LDEwIEBAIHN0YXRpYyBpbmxpbmUgdm9pZCBw
aV9jbGVhcl9zbihzdHJ1Y3QgcGlfZGVzYyAqcGlfZGVzYykNCj4gICAjZGVmaW5lIEVYSVRf
UkVBU09OX1dCSU5WRCAgICAgICAgICAgICAgNTQNCj4gICAjZGVmaW5lIEVYSVRfUkVBU09O
X1hTRVRCViAgICAgICAgICAgICAgNTUNCj4gICAjZGVmaW5lIEVYSVRfUkVBU09OX0FQSUNf
V1JJVEUgICAgICAgICAgNTYNCj4gKyNkZWZpbmUgRVhJVF9SRUFTT05fUkRSQU5EICAgICAg
ICAgICAgICA1Nw0KPiAgICNkZWZpbmUgRVhJVF9SRUFTT05fSU5WUENJRCAgICAgICAgICAg
ICA1OA0KPiAgICNkZWZpbmUgRVhJVF9SRUFTT05fVk1GVU5DICAgICAgICAgICAgICA1OQ0K
PiArI2RlZmluZSBFWElUX1JFQVNPTl9SRFNFRUQgICAgICAgICAgICAgIDYxDQo+ICAgI2Rl
ZmluZSBFWElUX1JFQVNPTl9QTUxfRlVMTCAgICAgICAgICAgIDYyDQo+ICAgI2RlZmluZSBF
WElUX1JFQVNPTl9YU0FWRVMgICAgICAgICAgICAgIDYzDQo+ICAgI2RlZmluZSBFWElUX1JF
QVNPTl9YUlNUT1JTICAgICAgICAgICAgIDY0DQoNCldpdGggdGhpcyBjaGFuZ2VkLA0KDQpS
ZXZpZXdlZC1ieTogVGVkZHkgQXN0aWUgPHRlZGR5LmFzdGllQHZhdGVzLnRlY2g+DQoNClRl
ZGR5DQo=

--------------G6LPvGvbBhWy0EhWM4O09CWd--

--------------ZbVnJ5gtcgXPRht8n5WVVR0z
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsZJ7IFAwAAAAAACgkQZg+p0QLLz9Bp
/QwAgu7X1iQSu6I9FUg9/4bAaZIzbq2DmmUMNnxk11YYY2euUZhhIoDkSWJJw68lQb9zx/6emklY
l7TSd042kjbCvmAGjYRxoGrtfPJA9I67SyLKaRSchgMb40oriEl8MRiLn0igEkKlpd+4Rmiw9mCP
dciyDNY81AnCEHON1+RsTT18582e1nElddqSLgYTQdUQoQVdJ4p7/pPOhQ/m7UVIhEhn/lETbEsT
wWt8S77bLH6LaQzxzV/gW1h28OHwBOqLEZZS7pvg4tsOX334Lh+Gw53KACkw45AU5zmDPQhdAh5C
mMEy7EVJxSV6FG/qhTO4uTWtRWOe60w61u9GbVmTBQVzLiRGS7cTov706x9Ah8TQcTZy3FHQa4LS
ylJcCe4lDPX3cId6a5fETApvIPqQ9rB/nEOgbTJgUwzXRCwJ6DcEgmfBmH2OW9S1UNEQZ8mpzcs0
iQWc81Tmwd61cGL9qFmHpTY7U9lKU+tXXVjetOJ8g/daA7L09bOh2nXlk17b
=0IYn
-----END PGP SIGNATURE-----

--------------ZbVnJ5gtcgXPRht8n5WVVR0z--

