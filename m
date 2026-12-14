Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06017606A690
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=hSi7YnFy
Received: from list by lists.xenproject.org with outflank-mailman.1530415.1713064 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9fA-0001RL-6J; Mon, 14 Dec 2026 17:16:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530415.1713064; Mon, 14 Dec 2026 17:16:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9fA-0001RD-3e; Mon, 14 Dec 2026 17:16:36 +0000
Received: by outflank-mailman (input) for mailman id 1530415;
 Mon, 14 Dec 2026 17:16:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182@swg.vates.tech>)
 id 1xd9f9-0001R7-EX
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:16:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9f8-00EJ1g-IW
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:16:34 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182@swg.vates.tech>)
 id 6b202443-bab6-0a2a0a5309dd-0a2a4509b198-46
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:16:34 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182@swg.vates.tech>)
 id 6b202472-be1a-0a2a45090019-b9ff1c22a979-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:16:34 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2758e4c9f000a182.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 17:16:29 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id BF82383550;
 Mon, 14 Dec 2026 18:16:28 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=/a/PGLDw9G8TFR1uIDyNhpkc5sdfYqRp+cgCd7ieTIQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=hSi7YnFyuANsb1cCN+4iJDr6emRaIMRCSkh4rE1ulkdgAxKxNC6LpXZRF+CRB7+BWbQFWGVz2
 0mX+4uaXNEXGAh18l5TwPxhJeRgp9PRXiIiMZ5f6bDxHAjNRAWU4471SrSoDfcIaHPXsQjjRcmj
 wU3IPlpHnBl2e9vS3ZAFhA1ihAz42bgYFWBgtiqyJO0wTY1URomfMuMimj8aMv6o9Ex8FaPfdbo
 S96XaV0JFzvn4ey2pPMZ3L9OxMeICa2vR6ATA3zRVfNBfSNblzeCT+3gsl96d6xLGVvK2oUmhBU
 tXbwktK8ck9qTY4DGMWyllA1NAo0Jb5wwyuHHQCny7rQ==
X-Zone-Loop: c6254c74d42f2998bab6d18600123c8fe9f94167425a
x-campaign-type: default
x-transaction-id: c4b2ba34-7159-43a2-8f7a-6dd9fe956464
x-swg-uid: 01-33b56beb-642f-4177-9669-89a39843f91d
X-Mailer: Sweego
Message-ID:
 <1797268589.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182@vates.tech>
x-swg-bid: 1797268589.8631fc262581453bbf619ec5b2062170.1a2758e4c9f000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Mon, 14 Dec 2026 18:16:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: Andrew Cooper <andrew.cooper3@citrix.com>, xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
 <8af5df29-3b65-4d2f-9610-3fe43fe70ecb@citrix.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <8af5df29-3b65-4d2f-9610-3fe43fe70ecb@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------yrillom3QTfwdfCniZyyuoBe"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797268588898
X-purgate-ID: tlsNG-bad1c0/1797268594-BE4DB034-FF6F5DE2/0/0
X-purgate-type: clean
X-purgate-size: 6904
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------yrillom3QTfwdfCniZyyuoBe
Content-Type: multipart/mixed; boundary="------------0wiltvB4bWOza16xBPNK3P9q";
 protected-headers="v1"; hp="clear"
Message-ID: <5911b83d-0bef-488e-96fd-cee687cd0f90@vates.tech>
Date: Mon, 14 Dec 2026 18:16:28 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: Andrew Cooper <andrew.cooper3@citrix.com>, xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
 <8af5df29-3b65-4d2f-9610-3fe43fe70ecb@citrix.com>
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
In-Reply-To: <8af5df29-3b65-4d2f-9610-3fe43fe70ecb@citrix.com>

--------------0wiltvB4bWOza16xBPNK3P9q
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTQvMTIvMjAyNiDDoCAxNzoyMywgQW5kcmV3IENvb3BlciBhIMOpY3JpdMKgOg0KPiBP
biAxNC8xMi8yMDI2IDM6NTEgcG0sIFRlZGR5IEFzdGllIHdyb3RlOg0KPj4gWGVuIHdhcyBp
bmNvcnJlY3RseSBjb25zaWRlcmluZyB4Y3IwID0gMyAoWDg3IHwgU1NFKSBhcyByZXNldCB2
YWx1ZQ0KPj4gd2hpbGUgaGFyZHdhcmUgb25lIGlzIGFjdHVhbGx5IDEgKFg4NykuDQo+Pg0K
Pj4gRml4IHRoaXMgYnkgdXNpbmcgeGNyMCA9IDEgKFg4NykgaW5zdGVhZC4NCj4+IEludHJv
ZHVjZSB2Y3B1X3hjcjAoKSB0byBhdm9pZCBvcGVuLWNvZGluZyB0aGUgaW50ZXJuYWwgeGNy
MCA9PSAwIGNhc2UuDQo+Pg0KPj4gUmVwb3J0ZWQtYnk6IEJhbGEgQW5kZWd1ZSBGcmFuw6dv
aXMgTGlvbm5lbCA8YmFsYWFuZGVndWVmcmFuY29pc2xpb25uZWxAZ21haWwuY29tPg0KPj4g
Rml4ZXM6IGZiNzkyNTUxOGYyMiAoInZteDogYWRkIHRoZSBzdXBwb3J0IG9mIFhTQVZFL1hS
U1RPUiB0byBWTVggZ3Vlc3QiKQ0KPj4gU2lnbmVkLW9mZi1ieTogVGVkZHkgQXN0aWUgPHRl
ZGR5LmFzdGllQHZhdGVzLnRlY2g+DQo+IA0KPiBJIGFncmVlIHRoZSBiZWhhdmlvdXIgaXMg
d3JvbmcsIGJ1dCBJIGRvbid0IGxpa2UgdGhpcyBkaXJlY3Rpb24gZm9yIHRoZSBmaXguDQo+
IA0KPiBUbyBzdGFydCB3aXRoLCB3aGVyZSBkb2VzIHRoZSAzIG1hbmlmZXN0Pw0KPiANCj4g
QmVoaW5kIHRoZSBzY2VuZXMgd2UgbmVlZCB4Y3IwID0gWDg3IHwgU1NFIGluIG9yZGVyIHRv
IGdldCBYU0FWRSB0bw0KPiBiZWhhdmUgdGhlIHNhbWUgYXMgRlhTQVZFLsKgIEJ1dCwgdGhp
cyBzaG91bGQgYmUgZXhwcmVzc2VkIGFzIHhjcjAgPSBYODcsDQo+IHhjcjBfYWNjdW0gPSBY
ODcgfCBTU0UuDQo+IA0KPiBUaGUgZG93bnNpZGUgaXMgdGhhdCB0aGVyZSdzIG5vdyBhIGRv
dWJsZSBYQ1IwIHdyaXRlIG9uIHRoZSBjb250ZXh0DQo+IHN3aXRjaCBwYXRoIGZvciBldmVy
eSB2Q1BVIHdoaWNoIGRvZXNuJ3QgZW5hYmxlIFhDUjAuU1NFLsKgIEkgaGF2ZQ0KPiBwZW5k
aW5nIHJlcXVlc3RzIHdpdGggSW50ZWwgYW5kIEFNRCB0byBmaW5hbGx5IGdpdmUgdXMgYSBz
cGxpdA0KPiBob3N0L2d1ZXN0IFhDUjAsIGJ1dCBpdCBkb2Vzbid0IGV4aXN0IGluIGFueSBo
YXJkd2FyZSB0b2RheS4NCj4gDQoNCkludGVyZXN0aW5nbHksIHN1Y2ggdGhpbmcgZXhpc3Qg
b24gQU1EIGJ1dCBvbmx5IHdpdGggU0VWLUVTIChhbmQgDQpwcm9iYWJseSBURFgpLCBidXQg
bm90IG91dHNpZGUgb2YgaXQuDQoNCj4gQXMgYW4gYWx0ZXJuYXRpdmUsIHdlIGNvdWxkIHVz
ZSB0aGUgRlhTQVZFIHBhdGggZm9yIHRoZSBub24tU1NFIGNhc2UuDQo+IFRoYXQgd291bGQg
YXQgbGVhc3QgYXZvaWQgdGhlIGRvdWJsZSBYQ1IwIHdyaXRlLg0KPiANCg0KQ291bGQgYmUg
aW50ZXJlc3RpbmcsIGJ1dCBJIGRvbid0IHRoaW5rIGl0J3MgYXMgc2ltcGxlIGFzIHJlcm91
dGluZyANCnZjcHVfc2F2ZV9mcHUoKSBpbnRvIGNhbGxpbmcgZnB1X2Z4c2F2ZSgpIGluIHRo
aXMgc3BlY2lmaWMgY2FzZS4gR2l2ZW4gDQp0aGF0IHdlIHdvdWxkIG5lZWQgdG8gbWFrZSBm
eHNhdmUvZnhyc3RvciBiZWhhdmUgImxpa2UiIHhzYXZlL3hyc3Rvci4NCg0KPiB+QW5kcmV3
DQoNClRlZGR5DQo=

--------------0wiltvB4bWOza16xBPNK3P9q--

--------------yrillom3QTfwdfCniZyyuoBe
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsgJGwFAwAAAAAACgkQZg+p0QLLz9BP
KAv/cWD9fzIuUJJQ3JfFlWnXj47dPySAGiiE/JzQFj1ocIAsMegrvPts7ctJKicuxOmNs/sgQgKx
Aj2WEqgD4b3b+2ITv1wpEsQ8N7rCC8pWR1PRJfvX4jawRXmvbqnIQD9K0Vza8IhzMQq5qqmPmpJg
9aeC8W6U5CHTQERQVZlVnEgqNl2C1/CZCdQLofnh+vf3EFfCAQm8nNkmRHSihgOjyM9M2FYn+XiP
YuXXirGYBrxZFTmjCFkaY+OTPe802CpD1ZUQM4Xpt/IASIqvnlneSPj6ysHP1upoxnQDRYpSZo70
CviR473SVQOHE5cC9H8CSuzgDe0+TJ7bsI8BDjLcoF+dy7KnzE7oBhKoai+f2hc+9UT+rA/jAvfG
3L/PbLpJw90WMsaJXpLq56NjCwnYLB4oZXYKSdtH4i02N6svcXHDo2Epgp64n0+7LzhyaXwW4ET7
GsPhEh/pB/k/wQ6r+6iNcqpZhLdj4QW9YH96wGtleCe8ApMC5AWml1XZXlBy
=iPFK
-----END PGP SIGNATURE-----

--------------yrillom3QTfwdfCniZyyuoBe--

