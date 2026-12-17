Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958EE606A32D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Qf0e2fhk
Received: from list by lists.xenproject.org with outflank-mailman.1537410.1716981 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCPr-0001dR-PA; Thu, 17 Dec 2026 14:25:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537410.1716981; Thu, 17 Dec 2026 14:25:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCPr-0001dK-MP; Thu, 17 Dec 2026 14:25:07 +0000
Received: by outflank-mailman (input) for mailman id 1537410;
 Thu, 17 Dec 2026 14:25:06 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284645fb2000b29b@swg.vates.tech>)
 id 1xeCPq-0001dC-9b
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:25:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCPp-009Z7a-IU
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:25:05 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284645fb2000b29b@swg.vates.tech>)
 id 6b23f0bc-2eae-0a2a0a5409dd-0a2a4502c0c6-38
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:25:05 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284645fb2000b29b@swg.vates.tech>)
 id 6b23f0c1-4900-0a2a45020019-b9ff1c1285c9-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:25:05 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a284645fb2000b29b.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 14:25:00 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 66A669201DA;
 Thu, 17 Dec 2026 14:24:59 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=IBDhw7KPCcXxaoQif1zF1UoAVwKRg81FYusDzky60ik=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=Qf0e2fhkO1Z6Hg6TJJ3LJm1z4W4LG2NX2cgargC3P0WtWAu/hnX3YWTm/JjpoEpr9lsIYSqOl
 TgDwV78uwXnA0KYr23pZtSylQCKbhYnafoVptu7f/U87QtV8oQwpPRAI0ol1OvCGs356aCx1feL
 Bn0x+cPTr/fGqUK8hUxncF9H970ycfhlwlSPTKSNsWEy3yjDmj5WexVxLQFz/Fu3+mU1aH067bP
 llV6sDnXOIkkN3CVE96GnO2OymqfTfLZrSqu6q6eqAlw36LzxI5HNGj4EJc2dWimGYEPDhZ9Hwm
 WLxHc31SGgaAgxVMQRavelOGzZCFw3ZYyglthprzmz+g==
X-Zone-Loop: 9e083876dbd33fc8c0404c8209b61972ee096f9d9f18
x-campaign-type: default
x-transaction-id: a78bde06-dcec-4b34-9326-a533c6a86bd1
x-swg-uid: 01-e00d804e-6762-428f-b037-232a87fb006d
X-Mailer: Sweego
Message-ID:
 <1797517500.8631fc262581453bbf619ec5b2062170.1a284645fb2000b29b@vates.tech>
x-swg-bid: 1797517500.8631fc262581453bbf619ec5b2062170.1a284645fb2000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 17 Dec 2026 15:24:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] x86: Reorder CPU policy against max_vcpus + FPU
 improvements
To: Andrew Cooper <andrew.cooper3@citrix.com>, xen-devel@lists.xenproject.org
Cc: Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Community Manager <community.manager@xenproject.org>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Tamas K Lengyel <tamas@tklengyel.com>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <a92b40ab-6e3f-4f86-ba7b-eb83e8ab76e7@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <a92b40ab-6e3f-4f86-ba7b-eb83e8ab76e7@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------gtS4Q5RtVCw80U6hWrbXtpwR"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797517499718
X-purgate-ID: tlsNG-720697/1797517505-FA12B6C6-74909DA7/0/0
X-purgate-type: clean
X-purgate-size: 9653
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------gtS4Q5RtVCw80U6hWrbXtpwR
Content-Type: multipart/mixed; boundary="------------X1ZUIvMIVtgzlPfKTxGWcnDJ";
 protected-headers="v1"; hp="clear"
Message-ID: <2c4dd22e-1684-4bfe-bc7e-6f7f7ec79484@vates.tech>
Date: Thu, 17 Dec 2026 15:24:58 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] x86: Reorder CPU policy against max_vcpus + FPU
 improvements
To: Andrew Cooper <andrew.cooper3@citrix.com>, xen-devel@lists.xenproject.org
Cc: Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Community Manager <community.manager@xenproject.org>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Tamas K Lengyel <tamas@tklengyel.com>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <a92b40ab-6e3f-4f86-ba7b-eb83e8ab76e7@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <a92b40ab-6e3f-4f86-ba7b-eb83e8ab76e7@citrix.com>

--------------X1ZUIvMIVtgzlPfKTxGWcnDJ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

Y2MgIkJhbGEgQW5kZWd1ZSBGcmFuw6dvaXMgTGlvbm5lbCIgPGJhbGFhbmRlZ3VlZnJhbmNv
aXNsaW9ubmVsQGdtYWlsLmNvbT4NCg0KTGUgMTcvMTIvMjAyNiDDoCAxNDoxOSwgQW5kcmV3
IENvb3BlciBhIMOpY3JpdMKgOg0KPiBPbiAxNy8xMi8yMDI2IDEyOjUxIHBtLCBUZWRkeSBB
c3RpZSB3cm90ZToNCj4+IEZpcnN0IHBhdGNoIGFtZW5kcyA2MzlkZTJhYWZhNDMgKCJ4ODYv
ZnB1OiBJbml0aWFsaXNlIEZUVyBpbg0KPj4geHN0YXRlX2FsbG9jX3NhdmVfYXJlYSgpIikg
dG8gdXNlIHRoZSBwcm9wZXIgaW50ZW5kZWQgRlRXIHN0YXRlDQo+PiBmb3IgImluaXRpYWwg
c3RhdGUiLg0KPj4NCj4+IFBhdGNoZXMgMi04IG1ha2VzIENQVSBwb2xpY3kgaW1tdXRhYmxl
IG9uY2UgdkNQVXMgYXJlIGNyZWF0ZWQgKGFzDQo+PiBzdWdnZXN0ZWQgYnkgQW5kcmV3KSwg
YWxvbmcgd2l0aCByZWxhdGVkIGNoYW5nZXMgYW5kIHNpbXBsaWZpY2F0aW9ucw0KPj4gKGxp
a2UgYmVpbmcgYWJsZSB0byBzaXplIHhzdGF0ZSBwZXIgZG9tYWluIGRlcGVuZGluZyBvbiBD
UFUgcG9saWN5KS4NCj4+DQo+PiBMYXRlc3QgcGF0Y2hlcyBhcmUgYXJvdW5kIGZpeGluZyBz
b21lIGlzc3VlcyBhcm91bmQgeGNyMCBoYW5kbGluZyBpbiBYZW4uDQo+PiBBbW9uZyB0aGVz
ZSBpcyByZWdhcmRpbmcgaGF2aW5nIHhjcjAgPSAwIGluIFhlbiBjYXVzaW5nIHNldmVyYWwg
Y29ybmVyDQo+PiBjYXNlcyB0aGF0IHdlcmVuJ3QgcHJvcGVybHkgaGFuZGxlZC4NCj4+DQo+
PiBJbnRlbCBTRE0gYW5kIEFNRCBBUE0gYm90aCBkZWZpbmUgeGNyMD0xIChYODcpIGFzIHJl
c2V0IHZhbHVlcywNCj4+IHRob3VnaCwgWGVuIHdhcyB1c2luZyB4Y3IwPTMgKFg4NyB8IFNT
RSkgaW5zdGVhZC4NCj4+IFRoaXMgY2FuIGNhdXNlIGlzc3VlcyBpbiBjYXNlIHRoZSBndWVz
dCBvYnNlcnZlIHRoaXMgaW5jb25zaXN0ZW5jeSBbMV0uDQo+Pg0KPj4gQW5vdGhlciBpc3N1
ZSBpcyB0aGF0IGlmIHRoZSBndWVzdCBoYXNuJ3QgZG9uZSB4c2V0YnYgeWV0LCB0aGUgeGNy
MA0KPj4gdmFsdWUgcmV0dXJuZWQgYnkgYSBlbXVsYXRlZCB4Z2V0YnYgaXMgMCAoYXMgaXQn
cyBhIHNlbnRpbmVsIHZhbHVlIGZvcg0KPj4gInhjcjAgaGFzbid0IGJlZW4gc2V0IHlldCIs
IGJ1dCBpcyBhY3R1YWxseSBub3QgYSBhcmNoaXRlY3R1cmFsbHkNCj4+IHZhbGlkIG9uZSku
DQo+Pg0KPj4gVGhlcmUgYXJlIGFsc28gc29tZSBvdGhlciBjb3JuZXIgY2FzZXMgd2l0aCBz
b21lIFhDUjAgdHJhbnNpdGlvbnMgYmVpbmcNCj4+IGltcHJvcGVybHkgaGFuZGxlZCAoZS5n
IFg4NyB8IFNTRSAtPiBYODcgfCBQS1JVKSwgZm9ydHVuYXRlbHkgd2l0aG91dA0KPj4gc2Vj
dXJpdHkgaW1wbGljYXRpb25zLg0KPj4NCj4+IEZpbmFsbHksIHVzZSBGWFNBVkUvRlhSU1RP
UiBpbnN0ZWFkIG9mIFhTQVZFL1hSU1RPUiB3aGVuZXZlciBwb3NzaWJsZS4NCj4+DQo+PiBB
IG9wZW4gcXVlc3Rpb24gaXMgcmVnYXJkaW5nIHdoZXRoZXIgb3Igbm90IHdlIHdhbnQgdG8g
Zm9yYmlkIHhjcjAgPT0gMA0KPj4gaW4gWGVuLiBCeSByZW9yZGVyaW5nIHRoZSBzZXJpZXMs
IHdlIGNhbiB0cnkgdG8gYWx3YXlzIGhhdmUNCj4+ICh4Y3IwID09IDApID09ICFndWVzdF9o
YXNfeHNhdmUsIGJ1dCB0aGF0IHdvdWxkIGludmFsaWRhdGUgc29tZQ0KPj4gc2ltcGxpZmlj
YXRpb25zLg0KPj4NCj4+IFsxXSBodHRwczovL2dpdGh1Yi5jb20vdW5pa3JhZnQvdW5pa3Jh
ZnQvcHVsbC8yMDIwDQo+Pg0KPj4gVGhpcyBzZXJpZXMgaXMgc2lnbmlmaWNhbnRseSBkaWZm
ZXJlbnQgZnJvbSB2MS4NCj4+IHYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy94ZW4tZGV2
ZWwvMTc5NzI2MzQwOS44NjMxZmMyNjI1ODE0NTNiYmY2MTllYzViMjA2MjE3MC4xYTI3NTNm
NDFiNDAwMGExODJAdmF0ZXMudGVjaC8NCj4gDQo+IFRoaXMgaXMgZ3JlYXQgd29yaywgdGhh
bmt5b3UuDQo+IA0KPiBPbmUgc3R1cGlkIHF1ZXN0aW9uIChhbmQgcmVhbGlzaW5nIGl0IG9u
bHkgYWZ0ZXIgbG9va2luZyBhdCBwYXRjaCAxMSkuDQo+IFdlIHdpbGwgd2FudCBzb21ldGhp
bmcgdG8gYmFja3BvcnQuwqAgRG9lcyB0aGlzIHN1ZmZpY2UgdG8gZml4IHRoZQ0KPiBVbmlr
cmFmdCBpc3N1ZToNCj4gDQo+IGRpZmYgLS1naXQgYS94ZW4vYXJjaC94ODYvY3B1aWQuYyBi
L3hlbi9hcmNoL3g4Ni9jcHVpZC5jDQo+IGluZGV4IGE5YWViMmQyNjhhZC4uMmVlYmEwOTc0
MjU3IDEwMDY0NA0KPiAtLS0gYS94ZW4vYXJjaC94ODYvY3B1aWQuYw0KPiArKysgYi94ZW4v
YXJjaC94ODYvY3B1aWQuYw0KPiBAQCAtNDcwLDEyICs0NzAsMTIgQEAgdm9pZCBndWVzdF9j
cHVpZChjb25zdCBzdHJ1Y3QgdmNwdSAqdiwgdWludDMyX3QgbGVhZiwNCj4gIMKgIMKgIMKg
IMKgIMKgew0KPiAgwqAgwqAgwqAgwqAgwqBjYXNlIDA6DQo+ICDCoCDCoCDCoCDCoCDCoCDC
oCDCoGlmICggcC0+YmFzaWMueHNhdmUgKQ0KPiAtwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
cmVzLT5iID0geHN0YXRlX3VuY29tcHJlc3NlZF9zaXplKHYtPmFyY2gueGNyMCk7DQo+ICvC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCByZXMtPmIgPSB4c3RhdGVfdW5jb21wcmVzc2VkX3Np
emUodi0+YXJjaC54Y3IwID86DQo+IFhTVEFURV9GUF9TU0UpOw0KPiAgwqAgwqAgwqAgwqAg
wqAgwqAgwqBicmVhazsNCj4gICANCj4gIMKgIMKgIMKgIMKgIMKgY2FzZSAxOg0KPiAgwqAg
wqAgwqAgwqAgwqAgwqAgwqBpZiAoIHAtPnhzdGF0ZS54c2F2ZWMgKQ0KPiAtwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgcmVzLT5iID0geHN0YXRlX2NvbXByZXNzZWRfc2l6ZSh2LT5hcmNo
LnhjcjAgfA0KPiArwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgcmVzLT5iID0geHN0YXRlX2Nv
bXByZXNzZWRfc2l6ZSgodi0+YXJjaC54Y3IwID86DQo+IFhTVEFURV9GUF9TU0UpIHwNCj4g
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgdi0+YXJjaC5tc3JzLT54c3MucmF3KTsNCj4gIMKgIMKg
IMKgIMKgIMKgIMKgIMKgYnJlYWs7DQo+ICDCoCDCoCDCoCDCoCDCoH0NCj4gDQo+IA0KPiA/
DQo+IA0KPiBJZiBzbywgd2UgcHJvYmFibHkgd2FudCB0byBoYXZlIHRoaXMgYWRqYWNlbnQg
dG8gcGF0Y2ggMSAoc28gdGhlIDINCj4gYnVnZml4ZXMgY2FuIGJlIGJhY2twb3J0ZWQgY2xl
YW5seSkswqAgYW5kIHRoZW4gdGFrZSBpdCBiYWNrIG91dCBpbiBwYXRjaA0KPiAxMSB3aGVu
IHhjcjAgZ2V0cyBmaXhlZCB0byBuZXZlciBiZSAwLg0KPiANCg0KSSB0aGluayB0aGF0IHNo
b3VsZCBiZSBlbm91Z2ggdG8gZml4IG9uZSBvZiB0aGUgcHJvYmxlbXMgd2l0aCBVbmlrcmFm
dCwgDQpidXQgSSdtIG5vdCBzdXJlIHdoYXQgZWxzZSByZW1haW4gaW4gdGhhdCBhcmVhLg0K
DQo+IH5BbmRyZXcNCg0KVGVkZHkNCg==

--------------X1ZUIvMIVtgzlPfKTxGWcnDJ--

--------------gtS4Q5RtVCw80U6hWrbXtpwR
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsj8LsFAwAAAAAACgkQZg+p0QLLz9DU
Dwv/Vh/4bB6NH7nsbN+C4DTxl1lZdZnVY6XzxY7hbz8YFyw0yAZAoHY0poyN+i6hIqJA6c2a+NTW
hg7QzVPd41iSWlfrTfEp9vGRGBJrtoAQxKoa3k40x3Xv2k8kPASBtt4G4N7GM8kmr9BzD+0Ngkib
lDgkgKyVKYjh11RAr7FTK7fBcaXzGfJoouYDf+GrlbCMzJJBiLTO4AIWQ7z1Sy7Csvo7Gokpp22o
f3NDuuwo4+3V9SF0wcz3fl90YJLeGKBHIt+RV+M7bgx1/YF6urXz62RY6SDHacgM67T3Hz96S8SU
G5jE2ReLo9xdro+DQBgGQnMgPl9koIHH423WNtReOLOktN/2E9ubWvzDhM8I1iJFbTPsoOLPSQHU
/MOI4ppu2AWAo+9vrvpMKWRTvpPAH6w8G5x/T0eVTXgcVKJy6kiLLY8n2ESfX6JhheYmbJ14olnF
2WBjRtCtw3Mm8xj3P5QsYs4rY4dYX1PRgKKUgc+EyDpNzTEqtHxAZGJPJAh7
=nYJd
-----END PGP SIGNATURE-----

--------------gtS4Q5RtVCw80U6hWrbXtpwR--

