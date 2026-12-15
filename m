Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD62A606A33B
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=fwRb6jG6
Received: from list by lists.xenproject.org with outflank-mailman.1531654.1714118 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdPJi-0001xz-37; Tue, 15 Dec 2026 09:59:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531654.1714118; Tue, 15 Dec 2026 09:59:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdPJh-0001xs-W8; Tue, 15 Dec 2026 09:59:29 +0000
Received: by outflank-mailman (input) for mailman id 1531654;
 Tue, 15 Dec 2026 09:59:28 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2792474f4000ad00@swg.vates.tech>)
 id 1xdPJf-0001x0-Qn
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:59:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdPJf-00Gbs9-4I
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 10:59:27 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2792474f4000ad00@swg.vates.tech>)
 id 6b210f77-bab6-0a2a0a5309dd-0a2a4501bfa6-16
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:59:27 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2792474f4000ad00@swg.vates.tech>)
 id 6b210f7e-5bcc-0a2a45010019-b9ff1c2292c7-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:59:26 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2792474f4000ad00.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 15 Dec 2026 09:59:22 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 31B6292003B;
 Tue, 15 Dec 2026 09:59:21 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=vXFEZVci92f4V/vgf5mV7AxrhfDRixV8ra/mQp131N0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=fwRb6jG6S3taySEjmSoA6F87XyHBi2JkjKSqnw+hwKIfwwWQkgXR8MhI1ohRNyXt5iNnEmlrP
 PZvmpXSr17Ec4Du2YXIlPfuKsT8W+bAVyOt/DEvXEg1vcJnB0nVMaocWQm3tklUO1HmCwIg6LNY
 rp3Rc4nVqN3Scauh3Ss0RDT8wLgdTadd7eiJljBGhUpCU7aua6crPpvPYKpYwnCxACoZzmgcg9d
 kEppzWDGvhywpTsaAk5AHfcTkw5YcN/pInet5jFV7w2dr5Np4mvOOiRmVFRWSchRt9VBEWywNWj
 hiacR5PI1Kmf9c0eRbV/W72SX+TGKzdZnPuvOhM/UOag==
X-Zone-Loop: e7b481365ce488a571168880fff9f606ed00ff006817
x-campaign-type: default
x-transaction-id: 98887045-c373-475e-8bf3-99f5c4726a6e
x-swg-uid: 01-1bd627ef-d1fb-485e-9b8c-2408d5f117d9
X-Mailer: Sweego
Message-ID:
 <1797328762.8631fc262581453bbf619ec5b2062170.1a2792474f4000ad00@vates.tech>
x-swg-bid: 1797328762.8631fc262581453bbf619ec5b2062170.1a2792474f4000ad00
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Tue, 15 Dec 2026 10:59:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>, xen-devel@lists.xenproject.org
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
 <ebfdf715-89e9-443b-90f5-792f8481f4bc@suse.com>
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
In-Reply-To: <ebfdf715-89e9-443b-90f5-792f8481f4bc@suse.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------iN0WSBIB48i0trR9jfmDJDtC"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797328761353
X-purgate-ID: tlsNG-d62444/1797328767-BE0D55FD-203DA465/0/0
X-purgate-type: clean
X-purgate-size: 7328
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------iN0WSBIB48i0trR9jfmDJDtC
Content-Type: multipart/mixed; boundary="------------kpOzaXBH0qiPh3yNGJc2yaZz";
 protected-headers="v1"; hp="clear"
Message-ID: <e2e601de-934a-42f9-90b7-6f37d6f86803@vates.tech>
Date: Tue, 15 Dec 2026 10:59:20 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>, xen-devel@lists.xenproject.org
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
 <ebfdf715-89e9-443b-90f5-792f8481f4bc@suse.com>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <ebfdf715-89e9-443b-90f5-792f8481f4bc@suse.com>

--------------kpOzaXBH0qiPh3yNGJc2yaZz
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTUvMTIvMjAyNiDDoCAwOTo1OCwgSmFuIEJldWxpY2ggYSDDqWNyaXTCoDoNCj4gT24g
MTQuMTIuMjAyNiAxNjo1MSwgVGVkZHkgQXN0aWUgd3JvdGU6DQo+PiAtLS0gYS94ZW4vYXJj
aC94ODYvaTM4Ny5jDQo+PiArKysgYi94ZW4vYXJjaC94ODYvaTM4Ny5jDQo+PiBAQCAtMjcs
MTEgKzI3LDEzIEBAIHN0YXRpYyBpbmxpbmUgdm9pZCBmcHVfeHJzdG9yKHN0cnVjdCB2Y3B1
ICp2LCB1aW50NjRfdCBtYXNrKQ0KPj4gICAgICAgLyoNCj4+ICAgICAgICAqIFhDUjAgbm9y
bWFsbHkgcmVwcmVzZW50cyB3aGF0IGd1ZXN0IE9TIHNldC4gSW4gY2FzZSBvZiBYZW4gaXRz
ZWxmLA0KPj4gICAgICAgICogd2Ugc2V0IHRoZSBhY2N1bXVsYXRlZCBmZWF0dXJlIG1hc2sg
YmVmb3JlIGRvaW5nIHNhdmUvcmVzdG9yZS4NCj4+ICsgICAgICogeDg3IGFuZCBTU0Ugc3Rh
dGUgYXJlIGFsd2F5cyBoYW5kbGVkOiB0aGUgZ3Vlc3QgY2FuIHVzZSB0aGVtDQo+PiArICAg
ICAqIHdoYXRldmVyIGl0cyBvd24gWENSMCBzYXlzLg0KPj4gICAgICAgICovDQo+PiAgICAg
ICBvayA9IHNldF94Y3IwKHYtPmFyY2gueGNyMF9hY2N1bSB8IFhTVEFURV9GUF9TU0UpOw0K
Pj4gICAgICAgQVNTRVJUKG9rKTsNCj4+ICAgICAgIHhyc3Rvcih2LCBtYXNrKTsNCj4+IC0g
ICAgb2sgPSBzZXRfeGNyMCh2LT5hcmNoLnhjcjAgPzogWFNUQVRFX0ZQX1NTRSk7DQo+PiAr
ICAgIG9rID0gc2V0X3hjcjAodmNwdV94Y3IwKHYpKTsNCj4+ICAgICAgIEFTU0VSVChvayk7
DQo+PiAgIH0NCj4+ICAgDQo+PiBAQCAtMTE2LDExICsxMTgsMTMgQEAgc3RhdGljIGlubGlu
ZSB2b2lkIGZwdV94c2F2ZShzdHJ1Y3QgdmNwdSAqdikNCj4+ICAgICAgIC8qDQo+PiAgICAg
ICAgKiBYQ1IwIG5vcm1hbGx5IHJlcHJlc2VudHMgd2hhdCBndWVzdCBPUyBzZXQuIEluIGNh
c2Ugb2YgWGVuIGl0c2VsZiwNCj4+ICAgICAgICAqIHdlIHNldCB0aGUgYWNjdW11bGF0ZWQg
ZmVhdHVyZSBtYXNrIGJlZm9yZSBkb2luZyBzYXZlL3Jlc3RvcmUuDQo+PiArICAgICAqIHg4
NyBhbmQgU1NFIHN0YXRlIGFyZSBhbHdheXMgaGFuZGxlZDogdGhlIGd1ZXN0IGNhbiB1c2Ug
dGhlbQ0KPj4gKyAgICAgKiB3aGF0ZXZlciBpdHMgb3duIFhDUjAgc2F5cy4NCj4+ICAgICAg
ICAqLw0KPj4gICAgICAgb2sgPSBzZXRfeGNyMCh2LT5hcmNoLnhjcjBfYWNjdW0gfCBYU1RB
VEVfRlBfU1NFKTsNCj4+ICAgICAgIEFTU0VSVChvayk7DQo+PiAgICAgICB4c2F2ZSh2LCBY
U1RBVEVfQUxMKTsNCj4+IC0gICAgb2sgPSBzZXRfeGNyMCh2LT5hcmNoLnhjcjAgPzogWFNU
QVRFX0ZQX1NTRSk7DQo+PiArICAgIG9rID0gc2V0X3hjcjAodmNwdV94Y3IwKHYpKTsNCj4+
ICAgICAgIEFTU0VSVChvayk7DQo+PiAgIH0NCj4gDQo+IEFyZW4ndCB5b3UgZW5kaW5nIHVw
IHJ1bm5pbmcgYW4gWFNBVkUtdW5hd2FyZSBndWVzdCB3aXRoIFNTRSBkaXNhYmxlZCB0aGlz
IHdheT8NCj4gDQoNCnhjcjAgZG9lc24ndCBoYXZlIGltcGxpY2F0aW9ucyBvbiBndWVzdCBh
YmlsaXR5IHRvIHVzZSBTU0UuDQoNCkludGVsIFNETSBkZWZpbmUgdGhpcyBwYXJ0aWN1bGFy
IGNhc2UgKDEzLjMgVm9sIDEgSnVuZSAyMDI2KQ0KID4gVGhlIHZhbHVlIG9mIFhDUjBbMV0g
aW4gbm8gd2F5IGRldGVybWluZXMgd2hldGhlciBzb2Z0d2FyZSBjYW4gDQpleGVjdXRlIFNT
RSBpbnN0cnVjdGlvbnMgKHRoZXNlIGluc3RydWN0aW9ucyBjYW4gYmUgZXhlY3V0ZWQgZXZl
biBpZiANClhDUjBbMV0gPSAwKQ0KDQpIb3dldmVyLCBmb3IgdGhlIFhlbiBjb250ZXh0IHN3
aXRjaCBjYXNlLCB3ZSBuZWVkIHRvIGVuc3VyZSB0aGF0IHhzYXZlIA0KY29uc2lkZXIgU1NF
IHN0YXRlLCB3aGljaCBpcyB3aGF0IFhDUjBbMV0gaXMgYWJvdXQsIGJ1dCB0aGF0J3Mgb25s
eSBhIA0KWGVuIGltcGxlbWVudGF0aW9uIGFzcGVjdC4NCg0KPiBKYW4NCg0KVGVkZHkNCg==


--------------kpOzaXBH0qiPh3yNGJc2yaZz--

--------------iN0WSBIB48i0trR9jfmDJDtC
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmshD3gFAwAAAAAACgkQZg+p0QLLz9CB
6gv/UrlAGRwV84/ZfW5RJA25O1ISmd16/u4RNVSq6taEbl+fyrCpQKcdIAu8w8KfBaeFukbDZaEG
oFJBrfuMMOjEdhUqor6SU6Q078dzVZ2raeLndkwGDVqFjMEv4AEc6dnwNTfg4MoSXGNqg2HZckD4
AXpaf+V63Qhk3v2KxyvChgc1pgJxEXWwPGmVUvaZPVu5KeAJsUgqzboivtx/Rv5Dv0/0KP4DN9qC
H7JydaWmlWjJzkSRdV7G1ZTfPsqUjdUIPGt2CxbYBGIfnHSYH80Uq9K3quj+FHscrtZMQVoHkBPo
merlCAAIow4P0SWcF6Yb0V6kN2G07rbjU3ClSiF/dFpyLdhALLwcUPPshmE9ub5N3OL2THA6yX+x
qMfAmHmq/mF18bb2MwSBtVqscc/VphP/oYoGf4SlR52W0fuL71Z35rt4+mkvjzGx+assceSvFwyU
vE1/zaR6onO+QAoOQl/F1fnWu5+16DzfUOu/Ft2glsA93L/e27tDYXVdtBsY
=lcF8
-----END PGP SIGNATURE-----

--------------iN0WSBIB48i0trR9jfmDJDtC--

