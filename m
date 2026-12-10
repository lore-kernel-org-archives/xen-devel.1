Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8955606A686
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=rA706IzB
Received: from list by lists.xenproject.org with outflank-mailman.1521751.1709312 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbfPy-0005Xm-E6; Thu, 10 Dec 2026 14:46:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521751.1709312; Thu, 10 Dec 2026 14:46:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbfPy-0005Xf-Af; Thu, 10 Dec 2026 14:46:46 +0000
Received: by outflank-mailman (input) for mailman id 1521751;
 Thu, 10 Dec 2026 14:46:45 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2606bba530002bdb@swg.vates.tech>)
 id 1xbfPx-0005XZ-Ql
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:46:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbfPw-003ZT6-SK
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:46:44 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2606bba530002bdb@swg.vates.tech>)
 id 6b1abb52-bab6-0a2a0a5309dd-0a2a4506d8ac-8
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 15:46:44 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2606bba530002bdb@swg.vates.tech>)
 id 6b1abb54-195a-0a2a45060019-b9ff1c228789-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 15:46:44 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2606bba530002bdb.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 14:46:42 +0000
Received: from [192.168.1.18] (88-188-240-210.subs.proxad.net [88.188.240.210])
 (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 8C02B80DE8;
 Thu, 10 Dec 2026 15:46:41 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=AvXP2WMiepU+Be9jTo+TTbHMkjzZQoUtaghf/PizYjs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=rA706IzBI8ea9SQOyTt0MVTXc9DGB11AH8LRsnJS3SS8r2m5TAjaidM0exXyzwESgen8JAz/s
 8hrMkL2F++Y/1rONsbHb3stJrs+bt4j0dC1J3Od8EEKO/3PVkNQGfZ6248JWg4zXSvvAC+tqYqv
 Kz6yFgr1g8vwRl83CzpJ4NUfvtMcoLH2EABaKbbSHbP6ixAb70lVovtBjO87CXYYKax/Qmi8EEs
 oKye1oBmqhvePFKBpriH+xRPMA5aqr0YX7dCdLOTV6V21WTehrvyBUfwpxpsOVfbn1DNI6WbFGX
 B7ZKT9pFW5AjWUMmyduOsa2L+qzDL5YZzeDWxfDT/2XQ==
X-Zone-Loop: f357168096acb8bcf4d36daa8b6878b200b6d9c1099c
x-campaign-type: default
x-transaction-id: c28ed4d6-00c7-45b2-b378-1889c8c9d6ce
x-swg-uid: 01-0a78ffd4-fc8a-4590-9935-ec08d5ec1f65
X-Mailer: Sweego
Message-ID:
 <1796914002.8631fc262581453bbf619ec5b2062170.1a2606bba530002bdb@vates.tech>
x-swg-bid: 1796914002.8631fc262581453bbf619ec5b2062170.1a2606bba530002bdb
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 10 Dec 2026 15:46:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] tools/libs/guest: Keep HVM guest TSC counting
 during live migration
To: Tu Dinh <ngoc-tu.dinh@vates.tech>, xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>
References: <1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@vates.tech>
 <1796910562.8631fc262581453bbf619ec5b2062170.1a260373d0e0002bdb@vates.tech>
 <1796911097.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@vates.tech>
Content-Language: en-US
From: Teddy Astie <teddy.astie@vates.tech>
Autocrypt: addr=teddy.astie@vates.tech; keydata=
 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
 x9fhaZEsniw8/bYgC3igkk5YJiOa
In-Reply-To: <1796911097.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@vates.tech>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------d7BQiJb0HaioQ2oMxqu6hOV9"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796914001700
X-purgate-ID: tlsNG-16d1c6/1796914004-FDE0E77B-529E305B/0/0
X-purgate-type: clean
X-purgate-size: 8063
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------d7BQiJb0HaioQ2oMxqu6hOV9
Content-Type: multipart/mixed; boundary="------------wM0ZG2bauxu1woBkZBNUNBfc";
 protected-headers="v1"; hp="clear"
Message-ID: <a99673b7-e77a-46ad-8093-0d3325bae2bb@vates.tech>
Date: Thu, 10 Dec 2026 15:46:40 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] tools/libs/guest: Keep HVM guest TSC counting
 during live migration
To: Tu Dinh <ngoc-tu.dinh@vates.tech>, xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>
References: <1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@vates.tech>
 <1796910562.8631fc262581453bbf619ec5b2062170.1a260373d0e0002bdb@vates.tech>
 <1796911097.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@vates.tech>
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
In-Reply-To: <1796911097.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@vates.tech>

--------------wM0ZG2bauxu1woBkZBNUNBfc
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTAvMTIvMjAyNiDDoCAxNTowMCwgVHUgRGluaCBhIMOpY3JpdMKgOg0KPiBPbiAxMC8x
Mi8yMDI2IDE0OjUyLCBUZWRkeSBBc3RpZSB3cm90ZToNCj4+IE9uIGxpdmUgbWlncmF0aW9u
LCBlbWl0IGFuIFg4Nl9UU0NfSU5GT19WMiByZWNvcmQgcmlnaHQgYWZ0ZXIgdGhlDQo+PiBI
Vk1fQ09OVEVYVCByZWNvcmQsIHRpbWVzdGFtcGluZyAoQ0xPQ0tfUkVBTFRJTUUpIHRoZSBn
dWVzdCBUU0MgdmFsdWVzDQo+PiBzYW1wbGVkIGJ5IFhlbiBpbiB0aGUgY29udGV4dC4NCj4+
DQo+PiBPbiByZXN0b3JlLCByaWdodCBiZWZvcmUgbG9hZGluZyB0aGUgSFZNIGNvbnRleHQs
IGFkdmFuY2UgdGhlIFRTQyBvZiBldmVyeQ0KPj4gdkNQVSBmb3VuZCBpbiBpdCBieSB0aGUg
d2FsbGNsb2NrIHRpbWUgZWxhcHNlZCBzaW5jZSB0aGF0IHNuYXBzaG90LiAgQXMgWGVuDQo+
PiBsb2FkcyB0aGUgZ3Vlc3QgVFNDIHJlbGF0aXZlIHRvIGEgaG9zdCBUU0Mgc2FtcGxlIHRh
a2VuIGluDQo+PiBYRU5fRE9NQ1RMX3NldGh2bWNvbnRleHQsIGFuZCBrZWVwcyBpdCBydW5u
aW5nIGFsb25nc2lkZSB0aGUgaG9zdCBUU0MgZnJvbQ0KPj4gdGhlbiBvbiAoZXZlbiB3aGls
ZSB0aGUgZG9tYWluIGlzIHN0aWxsIHBhdXNlZCksIHRoZSBndWVzdCBvYnNlcnZlcyBhIFRT
Qw0KPj4gd2hpY2gga2VwdCBjb3VudGluZyBkdXJpbmcgdGhlIG1pZ3JhdGlvbiBkb3dudGlt
ZS4NCj4+DQo+IA0KPiBUaGlzIHNpbXBseSBicmVha3Mgd2hlbmV2ZXIgdGhlIHJlY2lwaWVu
dCdzIHRpbWUgaXMgYmVoaW5kIHRoZSBzZW5kZXIuDQo+IA0KDQpOb3RoaW5nIGdvb2QgdG8g
ZXhwZWN0IGlzIGJvdGggaG9zdHMgYXJlIG91dCBvZiBzeW5jIHJlZ2FyZGxlc3Mgb2YgdGhp
cyANCmNoYW5nZS4NCg0KSW4gYWxsIGNhc2VzIChwYXRjaGVkIGFuZCBjdXJyZW50LCBwdmNs
b2NrIG9yIG5vdCksIHlvdSB3aWxsIGhhdmUgdGltZSANCnByb2JsZW1zIGluIHRoZSBndWVz
dC4gSW4gTGludXgsIHRoYXQgd2lsbCBlLmcgdHJhbnNsYXRlIHRvIE1PTk9UT05JQyANCmFu
ZCBSRUFMVElNRSBjbG9ja3MgZGl2ZXJnaW5nLg0KDQo+PiBBZGp1c3RpbmcgdGhlIHBlci12
Q1BVIHZhbHVlcyByYXRoZXIgdGhhbiBzZXR0aW5nIGEgc2luZ2xlIG9uZSBwcmVzZXJ2ZXMg
YW55DQo+PiBza2V3IHRoZSBndWVzdCBtYXkgaGF2ZSBpbnRyb2R1Y2VkIGJldHdlZW4gaXRz
IHZDUFVzIChlLmcuIGJ5IHdyaXRpbmcNCj4+IE1TUl9UU0Mgb3IgTVNSX1RTQ19BREpVU1Qp
Lg0KPj4NCj4+IElmIHRoZSByZWNlaXZlcidzIHdhbGxjbG9jayBpcyBiZWhpbmQgdGhlIHNu
YXBzaG90LCBvciB0aGUgcmVjb3JkIGRvZXNuJ3QNCj4+IG1hdGNoIHRoZSBjb250ZXh0LCB3
YXJuIGFuZCBrZWVwIHRoZSBwcmV2aW91cyBiZWhhdmlvdXIuDQo+Pg0KPj4gVGhlIHJlY29y
ZCBpc24ndCBlbWl0dGVkIHdoZW4gc2F2aW5nIHRvIGEgZmlsZSwgYXMgdGhlIHJlc3RvcmUg
bWF5IHRoZW4NCj4+IGhhcHBlbiBhcmJpdHJhcmlseSBsYXRlci4NCj4+DQo+IA0KPiBXb3Vs
ZG4ndCB0aGlzIGltcGx5IHRoYXQgVk1zIHdpdGggdmlydHVhbCBJVFNDIGNhbm5vdCBiZSBz
dXNwZW5kZWQNCj4gKGFuZC9vciB2aWNlIHZlcnNhKSB3aXRob3V0IGJyZWFraW5nIHRoZSBp
bnZhcmlhbmNlIHByb3BlcnR5Pw0KPiANCg0KSSB0aGluayB0aGF0J3Mga2luZCBvZiBhIG9w
ZW4tcXVlc3Rpb24sIHN1c3BlbmQgKFMzLWxpa2UpIGJlaGF2aW9yIGlzIA0Kbm90IGNvbXBs
ZXRlbHkgY2xlYXIuIE9uIHJlYWwgaGFyZHdhcmUsIFRTQyBtYXkgZnJlZXplLCByZXNldCBv
ciANCmNvbnRpbnVlIHRvIGNvdW50IChTM19OT05TVE9QKS4NCg0KV2UgY2FuIGRlY2lkZSB0
byBwcm9jZXNzIHRoZSAic3VzcGVuZCIgY2FzZSBsaWtlIHRoZSBsaXZlIG1pZ3JhdGlvbiAN
CmNhc2UsIGFzc3VtaW5nIHRoZSB0aW1lc3RhbXAgaXMgc3RpbGwgbWVhbmluZ2Z1bC4gVGhh
dCB3b3VsZCBlbXVsYXRlIGEgDQpTM19OT05TVE9QLWxpa2UgYmVoYXZpb3IuIEFuZCB3b3Vs
ZCBrZWVwIHRoZSBpbnZhcmlhbmNlIGFjcm9zcyANCmxvbmdlci10ZXJtIHN1c3BlbmQuDQoN
Cj4+IFNpZ25lZC1vZmYtYnk6IFRlZGR5IEFzdGllIDx0ZWRkeS5hc3RpZUB2YXRlcy50ZWNo
Pg0KPj4gLS0tDQo+PiAgICB0b29scy9saWJzL2d1ZXN0L3hnX3NyX2NvbW1vbi5oICAgICAg
ICAgIHwgICA0ICsNCj4+ICAgIHRvb2xzL2xpYnMvZ3Vlc3QveGdfc3JfY29tbW9uX3g4Ni5j
ICAgICAgfCAgMzcgKysrKysrKw0KPj4gICAgdG9vbHMvbGlicy9ndWVzdC94Z19zcl9jb21t
b25feDg2LmggICAgICB8ICAxNCArKysNCj4+ICAgIHRvb2xzL2xpYnMvZ3Vlc3QveGdfc3Jf
cmVzdG9yZV94ODZfaHZtLmMgfCAxMjEgKysrKysrKysrKysrKysrKysrKysrKysNCj4+ICAg
IHRvb2xzL2xpYnMvZ3Vlc3QveGdfc3Jfc2F2ZV94ODZfaHZtLmMgICAgfCAgNzcgKysrKysr
KysrKysrKysrDQo+PiAgICA1IGZpbGVzIGNoYW5nZWQsIDI1MyBpbnNlcnRpb25zKCspDQo+
Pg0KVGVkZHkNCg==

--------------wM0ZG2bauxu1woBkZBNUNBfc--

--------------d7BQiJb0HaioQ2oMxqu6hOV9
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEGAIew9LzHY3pdrqtZg+p0QLLz9AFAmsau1EFAwAAAAAACgkQZg+p0QLLz9C9
Jgv/XN5crvOUaYq+3IzEah5St6vOCk6m8TAMmgOY/bLa/JEjMZNBNt0d6b2KbWuFRrbvW6I9dfXW
Mw6wnTGdvNiOgIGCf/xnO4Zua4uh+RgRue2aFLYW089R/VGveNEtvJHG4LSM1vv9uMZ6Im0OFPBd
5Um15mlX5Qd5Uy3tQtUII5z8GA14D8hrNuoDeV0yUYiRf+Rf9IcDZpbLvviaYtDZpprBPQ14eZ2O
FNq8sR2Q9ATEWvMS7HDkajgseyql6HC05snoxjDK+1MYgbPxnZy4Uy1TZZ0RrylrcGcVZmEWJDjV
It77PNTz49pOpHCB0QHx8DQFtuMD1EIbscil07lEGuoMLGf7mo7dhM3TSmsArHftv4n8DFxECtui
CnLQb+TgOusMOjwvzN7m+W5WI+QbVh5nZps95a/RJpgvPePe+0ICoXrVxO1VLAEtUKrexzo0R/kw
ELvJjJnlZEd02njA5AYE5jpfT/4Dnw/JSnWwiQ+628DUwPNAxLv4xqzh3rQY
=WTWh
-----END PGP SIGNATURE-----

--------------d7BQiJb0HaioQ2oMxqu6hOV9--

