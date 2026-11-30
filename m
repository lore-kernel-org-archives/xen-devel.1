Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9D4606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=qoX2Zy65
Received: from list by lists.xenproject.org with outflank-mailman.1508149.1701128 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY9f0-0006sE-He; Mon, 30 Nov 2026 22:15:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508149.1701128; Mon, 30 Nov 2026 22:15:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY9f0-0006s7-Ed; Mon, 30 Nov 2026 22:15:46 +0000
Received: by outflank-mailman (input) for mailman id 1508149;
 Mon, 30 Nov 2026 22:15:44 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22e872f710002355@swg.vates.tech>)
 id 1xY9ey-0006s1-7I
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 22:15:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY9ew-00Bqiq-Tg
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 23:15:42 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22e872f710002355@swg.vates.tech>)
 id 6b0df54c-2eae-0a2a0a5409dd-0a2a4509e58a-24
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 23:15:42 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22e872f710002355@swg.vates.tech>)
 id 6b0df58e-be1a-0a2a45090019-b9ff1c22809f-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 23:15:42 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a22e872f710002355.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 22:15:41 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 4681982D9C;
 Mon, 30 Nov 2026 23:15:40 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=ppFO3nNmY6JZNYhIL6jNwLGxc4KgT0hFnzQlomEvoUI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=qoX2Zy65tVFKadtalSOufX2xapUxGsX0v6jTXvwpCf9eJmAhLAnIw41eLEWXN+/89H4T8fOwQ
 99J+zClS2rRKPiCwGG43emAb/bPg0wHjYSJbmL9Dm+ov/2Hral3pufFXBSC6Ncq/XsTaBUD+zo0
 GyFsAtFdfQCDL+mjhruHIrqYt7AlZTG850QwGeO6SdafEt8T7sdxmLBj0iVlHbcdz+q918k8MM1
 glzRu95dGHnyd6xAbXST/N/oQlC35jzIoyNoH33TK4wig0fzmi9EfVGQeyT9G3ZFo/HvbA5f37R
 rYISD/BFl0l8hbqP/jTpq060utawbLbnMsxpEsBEVhdQ==
X-Zone-Loop: cc5f35f8916f8a27e14892b501d660e77f91e432f2f9
x-campaign-type: default
x-transaction-id: 73c4b6e8-5e89-4b51-8443-45a7cc0672cf
x-swg-uid: 01-cf0220bf-13b1-4e0d-b42f-ac5d088d77bc
X-Mailer: Sweego
Message-ID:
 <1796076941.8631fc262581453bbf619ec5b2062170.1a22e872f710002355@vates.tech>
x-swg-bid: 1796076941.8631fc262581453bbf619ec5b2062170.1a22e872f710002355
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Mon, 30 Nov 2026 23:15:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/2] x86/cpuid: Hide RDRAND and RDSEED from nested VMX
 guests
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com, andrew.cooper3@citrix.com, roger@xenproject.org
References: <20261130073850.22478-1-chunjie.zhu@citrix.com>
 <20261130073850.22478-3-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261130073850.22478-3-chunjie.zhu@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------X3z0Lq40nSWr0FEGMHtcj0E1"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796076940402
X-purgate-ID: tlsNG-bad1c0/1796076942-BCCCF034-3B7D8CBF/0/0
X-purgate-type: clean
X-purgate-size: 7837
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------X3z0Lq40nSWr0FEGMHtcj0E1
Content-Type: multipart/mixed; boundary="------------q0qh36YC3aTo3Mk97ZigOxDk";
 protected-headers="v1"; hp="clear"
Message-ID: <acf85a1e-54dd-40f2-9dd2-5e6606f7f35f@vates.tech>
Date: Mon, 30 Nov 2026 23:15:39 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/2] x86/cpuid: Hide RDRAND and RDSEED from nested VMX
 guests
To: chunjie.zhu@citrix.com, xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com, andrew.cooper3@citrix.com, roger@xenproject.org
References: <20261130073850.22478-1-chunjie.zhu@citrix.com>
 <20261130073850.22478-3-chunjie.zhu@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 xsDNBGn5sK8BDACuzSrrTjpVf4ay06OYB6yY0J1PqKffihoNMtrQRZjAHxoAPC7LTBVHV/XO
 Zw5HJc+9R71z1JV+iYg6z3jPziGKzX8Fj3ZXlzJPmpf1PuETH3KdbvtJT4ny+OGntnJntUoR
 KRPhTirr6yNeBk/637O3CQXjtqFUPZnko8OI/o1yawIBhJJAWicutjkkUgd28Bh6HV9EIumH
 tCBgn5/1A/fpm9624MMgYLsA8qjC4XsoovQvFCaO8HEhvfzrrTZHjn/nPeB9SigxIxXW8YaT
 VqMdqul07o72m3eA2mf+LMu9a04FX/d4wbxBLtELm+1jIrbtyaFZEMOLv/haSiS/Lj3btJH/
 EoucejoZ5SH49ksmVAmKOLktOaTQ8b2gEvP7iaKiIiszCCtOSRohr+2GvDsDeLvVZnlR3I+S
 PhHar7TPKjFz0G3DPNolyjXywNqOAMpomSPi8lSwjAFsxOtQbcck/qRGRSNk4DAmH70pA+89
 MXfQXZ3qt1Q01B1+sU0I8xsAEQEAAc0kVGVkZHkgQXN0aWUgPHRlZGR5LmFzdGllQHZhdGVz
 LnRlY2g+wsENBBMBCAA3FiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmn5sK8FCQWjmoACGwME
 CwkIBwUVCAkKCwUWAgMBAAAKCRBmD6nRAsvP0ID6DACGOktArFbLKHNzuyOVCskwfUZPla6Z
 pd3GZ8r61SrAKePIr2BnpgPkd0hV3bSRkRLIrgjzR2NRCzfp0x0HfuhcYfAYPR46XHTvjaJE
 v99sT/vGUG1BZguYDOScSEpgSNaNlYum3RKZbMuROxdK8G+YHccJY8PvWSq2K2yiae2KGiAv
 1yjnZxug9/PtDfX8vQFUSg2w1ukRDf50wvDohN1zUQfFtofOP2xCRsDZiHAlQ0pF+aUjXQhP
 eP3IdpfWc8cyRLXF06Rk46YMYCytweGtGdHcqAfrVthl84129ZPN422k/voW0sm14gjYlGcT
 UwgnYlFRk2FLq0QeKEDcS0aj3o3EVAQCrayoGzi1pnlIKE3PRGUcUzjGVvzQ/po24gOjwba9
 Egr/Wmu3MQlx/7A8zT5QBzF/n+RYdLNQ0Eu6YnUwf0Z1uieqNaon+olyIRFiLb/hCZHO6ekN
 f5vrm2clHUbQAYaPQebknujoKBo6ZLHg0WM1gZS01Gz+aUpKsUfOwM0EafmwsAEMAKiQiZa3
 yQMmc/h3sDbfVHPSiBA4IMI/NAB7IotzPHq1GzCpsoVILAhF/INbWjxJ3DbVf+en3/FvdVZg
 2S38xtnth0njNdlVKpyxm054phKjbdoFDwaknWolS4hrddTmetSG5/52AjtmPFtlXAk0NmLv
 fJnW3seXVQbgM7sW/MNXPP5UKDpkGnLhnvej+GU0s3109sJeXT5ImVdphFs9cvyZyBT9t1Pb
 Rowv58EgV0zE4hbAeVkULAbxFV5b/ExTjjGVHoX7CVhWxvCiTqCUoXZRkUE9C3FnkzEFRkKb
 Yu6NCfiHfEyB3Xyg9hfdrRgjMRq907zCof+nDtWxGz1MSEuvTj1g9GZ049Bennqzjc/Q+0ov
 XoK4jm+Py0FiUGUaA6yhexficjH+kCR/xDbVnWrMhSLB4AuTBT9HjfZI6gk3uYLhoT8Pig4/
 eVtR2Q1wZIJsFToR6ofGuyECwFcs+PUXN7fmGRSiPXgjAr/zIUBdW0VWCE3OGPNqtRk2E5s6
 IQARAQABwsD8BBgBCAAmFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmn5sLAFCQWjmoACGwwA
 CgkQZg+p0QLLz9DncQwAg76IehTemLIfrB8T9WIBZrI4kUV7G7a4rjiVoUiHYN5QwhnbZnsa
 JDlt+Ezoqy/510eo2bCSzvW5xXYPgyjcuOPwgQo1Qp764QxyX6rld2f2RcWkDuBHun55ZWXj
 by8o21ginPRwruBVYY5rVf3DV1iBu4NurUeHtyFk/dS0XTOQi2wVUb17sW/+ybCEokdVacZG
 zOqP/OmwHrF8ylXlXnhQq6e3r+J+T8fuoGJelm/CJiMwyP6cEWE8sxVqX/iqwjwUYkuOCpE+
 lOWSvdNHgoEkWR0RXBPQjnGmLKbfTl/QDXLk6NP2/r9uxm2HL6Ei3QJKSEdrp+XZaVnk/Off
 O485NOTKwGOxyWb006cTMh53xPkAJFQu4Tvdj+odsHz88jqw5wfPG0BYWx0I/FspYj7N9kZR
 8ULR9nX0LvpzJ/kB4NgHIUt8YtIL6ZSfM2dbF7fKzvx1UqFfvozJZwFzfEieJLXa4nlGgR6D
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <20261130073850.22478-3-chunjie.zhu@citrix.com>

--------------q0qh36YC3aTo3Mk97ZigOxDk
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMzAvMTEvMjAyNiDDoCAwODo0MSwgY2h1bmppZS56aHVAY2l0cml4LmNvbSBhIMOpY3Jp
dMKgOg0KPiBGcm9tOiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4LmNvbT4NCj4g
DQo+IEh5cGVyLVYgKGh2aXg2NCkgcmVxdWlyZXMgdGhlICJSRFJBTkQgZXhpdGluZyIgc2Vj
b25kYXJ5IFZNLWV4ZWN1dGlvbg0KPiBjb250cm9sIHRvIGJlIGF2YWlsYWJsZSB3aGVuZXZl
ciBDUFVJRCByZXBvcnRzIFJEUkFORCAoYW5kIGxpa2V3aXNlDQo+ICJSRFNFRUQgZXhpdGlu
ZyIgZm9yIFJEU0VFRCkuICBOZXN0ZWQgVk1YIGRvZXMgbm90IG9mZmVyIGVpdGhlciBjb250
cm9sIHRvDQo+IEwxLCBzbyBhIEh5cGVyLVYgTDEgc2VlcyBhbiBpbmNvbnNpc3RlbnQgdmll
dyBhbmQgZmFpbHMgZWFybHkgZHVyaW5nIGJvb3QuDQo+IA0KPiBDbGVhciBDUFVJRC4xW0VD
WF0uUkRSQU5EIGFuZCBDUFVJRC43WzBdLkVCWC5SRFNFRUQgZm9yIEhWTSBndWVzdHMgd2hp
Y2gNCj4gaGF2ZSBuZXN0ZWQgdmlydCBlbmFibGVkIGFuZCBhcmUgZXhwb3NlZCBWTVguDQo+
IA0KPiBTaWduZWQtb2ZmLWJ5OiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4LmNv
bT4NCj4gLS0tDQo+ICAgeGVuL2FyY2gveDg2L2NwdWlkLmMgfCAxMSArKysrKysrKysrKw0K
PiAgIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0
IGEveGVuL2FyY2gveDg2L2NwdWlkLmMgYi94ZW4vYXJjaC94ODYvY3B1aWQuYw0KPiBpbmRl
eCAwZTc5Y2U2N2RkM2YuLmQ4OWZkZTI3YzQ1NCAxMDA2NDQNCj4gLS0tIGEveGVuL2FyY2gv
eDg2L2NwdWlkLmMNCj4gKysrIGIveGVuL2FyY2gveDg2L2NwdWlkLmMNCj4gQEAgLTI4MSw2
ICsyODEsMTQgQEAgdm9pZCBndWVzdF9jcHVpZChjb25zdCBzdHJ1Y3QgdmNwdSAqdiwgdWlu
dDMyX3QgbGVhZiwNCj4gICAgICAgICAgIGlmICggaXNfaHZtX2RvbWFpbihkKSApDQo+ICAg
ICAgICAgICAgICAgcmVzLT5iIHw9ICh2LT52Y3B1X2lkICogMikgPDwgMjQ7DQo+ICAgDQo+
ICsgICAgICAgIC8qDQo+ICsgICAgICAgICAqIEh5cGVyLVYgKGh2aXg2NCkgcmVxdWlyZXMg
dGhlICJSRFJBTkQgZXhpdGluZyIgc2Vjb25kYXJ5IFZNLWV4ZWN1dGlvbg0KPiArICAgICAg
ICAgKiBjb250cm9sIHdoZW5ldmVyIENQVUlEIHJlcG9ydHMgUkRSQU5ELiAgTmVzdGVkIFZN
WCBkb2VzIG5vdCBvZmZlcg0KPiArICAgICAgICAgKiBpdCwgc28gaGlkZSBSRFJBTkQgKGFu
ZCBSRFNFRUQsIGJlbG93KSBmcm9tIG5lc3RlZCBWTVggZ3Vlc3RzLg0KPiArICAgICAgICAg
Ki8NCj4gKyAgICAgICAgaWYgKCBpc19odm1fZG9tYWluKGQpICYmIG5lc3RlZGh2bV9lbmFi
bGVkKGQpICYmIHAtPmJhc2ljLnZteCApDQo+ICsgICAgICAgICAgICByZXMtPmMgJj0gfmNw
dWZlYXRfbWFzayhYODZfRkVBVFVSRV9SRFJBTkQpOw0KPiArDQo+ICAgICAgICAgICAvKiBU
T0RPOiBSZXdvcmsgdlBNVSBjb250cm9sIGluIHRlcm1zIG9mIHRvb2xzdGFjayBjaG9pY2Vz
LiAqLw0KPiAgICAgICAgICAgaWYgKCB2cG11X2F2YWlsYWJsZSh2KSAmJg0KPiAgICAgICAg
ICAgICAgICB2cG11X2lzX3NldCh2Y3B1X3ZwbXUodiksIFZQTVVfQ1BVX0hBU19EUykgKQ0K
PiBAQCAtNDMyLDYgKzQ0MCw5IEBAIHZvaWQgZ3Vlc3RfY3B1aWQoY29uc3Qgc3RydWN0IHZj
cHUgKnYsIHVpbnQzMl90IGxlYWYsDQo+ICAgICAgICAgICAgICAgICAgICAgPyB2LT5hcmNo
LnB2LmN0cmxyZWdbNF0NCj4gICAgICAgICAgICAgICAgICAgICA6IHYtPmFyY2guaHZtLmd1
ZXN0X2NyWzRdKSAmIFg4Nl9DUjRfUEtFICkNCj4gICAgICAgICAgICAgICAgICAgcmVzLT5j
IHw9IGNwdWZlYXRfbWFzayhYODZfRkVBVFVSRV9PU1BLRSk7DQo+ICsNCj4gKyAgICAgICAg
ICAgIGlmICggaXNfaHZtX2RvbWFpbihkKSAmJiBuZXN0ZWRodm1fZW5hYmxlZChkKSAmJiBw
LT5iYXNpYy52bXggKQ0KPiArICAgICAgICAgICAgICAgIHJlcy0+YiAmPSB+Y3B1ZmVhdF9t
YXNrKFg4Nl9GRUFUVVJFX1JEU0VFRCk7DQo+ICAgICAgICAgICAgICAgYnJlYWs7DQo+ICAg
ICAgICAgICB9DQo+ICAgICAgICAgICBicmVhazsNCg0KSSBkb24ndCB0aGluayB0aGlzIGlz
IGEgZ29vZCBpZGVhIHRvIG1hc2sgc29tZSBDUFVJRCBmZWF0dXJlcyBiZWNhdXNlIG9mIA0K
bWlzc2luZyBiaXRzIGluIHRoZSBuZXN0ZWQgdmlydCBjb2RlLCBlc3BlY2lhbGx5IGlmIGl0
J3MgdG8gd29ya2Fyb3VuZCANCkh5cGVyLVYgcmVxdWlyZW1lbnRzLg0KDQpJbiB0aGlzIGNh
c2UsIGV2ZW4gdGhvdWdoIFhlbiBkb2Vzbid0IHVzZSBSRFJBTkQgZXhpdGluZywgd2UgY2Fu
IHN0aWxsIA0KdmlydHVhbGl6ZSBpdCBpLmUgd2hlbiBydW5uaW5nIEwyLCBpbnRlcmNlcHQg
aXQsIGFuZCByZWluamVjdCB0aGUgVk1FWElUIA0KdG8gTDEgbGlrZSB3ZSBkbyBmb3IgcHJl
ZW1wdGlvbiB0aW1lcnMgYW1vbmcgb3RoZXIgdGhpbmdzLg0KDQpUZWRkeQ0K

--------------q0qh36YC3aTo3Mk97ZigOxDk--

--------------X3z0Lq40nSWr0FEGMHtcj0E1
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsN9YsFAwAAAAAACgkQZg+p0QLLz9CY
OgwAgBW4GXK/ZibplW8IwHHYImsFH9juxRWAxLmGuBkXj7yBflSztqU2o4RoTNyWFALKDijTGsHF
/DV/MMm968QnijgaPbLejuL2cR4eOasAVoq6n87XuHbSyofzJ3E5SGFMcYnfDKYbAa6Tmn90BtVM
WgBfXfT+Tu0lvSyl5GPIXV/xMDsRB57iOmgpEgNj5Ac/IcHDl3S0d7uAk2iZn16/LJplbSE+goIO
iR5udvyJ7hGgE2lhChGR6+ayPFLu5xHv/ss6zrXJgOaZq8o6pL1g89jVd9BOcEq03ulrKQxTo0fo
vS0EaHzcoGkbNYRCUE/uy4lbw+FWFqXnZaxKpdo4cKzrrEDRaSflSxxAmYAeUxxSIAJzt6C6ocOX
3TyllSPLlVg8OZSJXr1rpRjtIBXnUeZpIUvSM7JtWZNOsLrONaYEL1sG+EhuN7kudgb5DJI//1QT
IK9Fj2HdFE+fFMTrmDq5XVzJDOzqMoYl72CjrSqNeIHYv0yz2iudR2AfFnzO
=YhX6
-----END PGP SIGNATURE-----

--------------X3z0Lq40nSWr0FEGMHtcj0E1--

