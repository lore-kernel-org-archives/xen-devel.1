Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B3A606A32C
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=oiWtZGUd
Received: from list by lists.xenproject.org with outflank-mailman.1529662.1712419 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2BQ-0006W9-PI; Mon, 14 Dec 2026 09:17:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529662.1712419; Mon, 14 Dec 2026 09:17:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2BQ-0006W2-Kz; Mon, 14 Dec 2026 09:17:24 +0000
Received: by outflank-mailman (input) for mailman id 1529662;
 Mon, 14 Dec 2026 09:17:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>) id 1xd2BP-0006J0-BC
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:17:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2BO-00BzFB-Nb
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:17:22 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b1fb417-8faa-0a2a0a5109dd-0a2a45049ea2-44
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:17:22 +0100
Received: from [52.101.66.89]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b1fb422-b57f-0a2a45040019-34654259942e-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:17:22 +0100
Received: from GV1PR03MB120935.eurprd03.prod.outlook.com
 (2603:10a6:150:3be::18) by DB9PR03MB7354.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 09:17:19 +0000
Received: from GV1PR03MB120935.eurprd03.prod.outlook.com
 ([fe80::8c9b:9115:4b59:274a]) by GV1PR03MB120935.eurprd03.prod.outlook.com
 ([fe80::8c9b:9115:4b59:274a%7]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:17:18 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M77V2hFoYZg9Rko3azEHoywKizEUX2UgSrOnccv5hr8459cgIQj1jF21ASeyggzgxbwS0BlX6v/u1Ads14UG98c2raqlVsbEZshTHGBXwBIuu2wfBRqfeP4JfrK0H6mO2zqlZWhc4SHDTC39pgHSzaJRySluIC053hUqFonJmuY2KYrGIq4wS52g91MKwh8GlZ5qK3a+9PJ6MZ5IqNWbrqlB4oABFj0Mxv4uHkjPlsLSy8ncE2rAeErpG4HJM6UkpLayF7MVS8LsKi2r4KRxyvQe8vKRZNFqMOVzMK3y+HwtLF/j5PWDuWC9JrYBF51G2TssIUqs9XF2qxTrXILtow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uq8stTFl06ZpE/6KuRvxpu5gySZlX27RVZuu4D+JWMU=;
 b=e1SzzN+1zxEz0LvsQISI06Kj/LGR0voTlosiuYI17wYLpr5S2gpFeR+/t70BmF0G8wmgkbc2v9WCYhxZUaS5VaeOA5iMlf4hPmlKlqhqfYze1qGasTy6ZnwYAA8kwcu5boUk3z1gAgKsjk5UJZ1QxWzhIFEIBYsrAAym0BwqujVTBpTYfQ3oPNJc2tzJqs02aahPklyq6iisSUbz0kiF2CQGARuGILQmPD4By98T0eBn89z5E9GAxTp2p/Y7C/bc5/Y5m8pnTKA3s4Y1MCObAB5jo4pmqRFJV0j5vxp210/TTnIj2krJZ2OZB/tBY1I9F4frhuTQxc1hLidX+6ZqhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uq8stTFl06ZpE/6KuRvxpu5gySZlX27RVZuu4D+JWMU=;
 b=oiWtZGUdARIsy6TiCAdomo/lxEiBrtnXO4VtjMurZCzSE+t01sDDM3HAh3dBpe9/oiGSrdKsbwk+4mE3KMxofZXib5soUZGTOnjxUjmmf5NNlubFHFWoIP4uPjLoIEeGfsnj7cAVhtPO3CgtVuUYEF1Tsk8sRwTg37fRR2kjMfd/CiF00rJUMMWjZR0soK02kew1wD6/gbTQdF94PNVxmiXntstNtDy7ZpNtthtNGplZnVExBrYil0oLOIYFNBivlLbr9LCVjkDUdIqhEvWMag2MXpKoU23QTLZj7o/m08+i0crjhCIAkmR6D6zCvBjDGBsnR0OxayX56ox/Pec99Q==
From: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 3/3] arm/pci: Unmap root ECAM window on child init failure
Thread-Topic: [PATCH 3/3] arm/pci: Unmap root ECAM window on child init
 failure
Thread-Index: AQHdi6vqXE6S0yKLsEqGVt00RUOp7w==
Date: Mon, 14 Dec 2026 09:17:18 +0000
Message-ID: <20261214091715.2026622-4-oleksandr_tyshchenko@epam.com>
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GV1PR03MB120935:EE_|DB9PR03MB7354:EE_
x-ms-publictraffictype: Email
client-request-id: cca8ddff-7f12-46a4-b09f-fd292321317a
request-id: eda358ca-bb4b-4bf4-a9d0-08df59c30d33
x-ms-office365-filtering-correlation-id: eda358ca-bb4b-4bf4-a9d0-08df59c30d33
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|376014|1800799024|23010399003|366016|56012099006|11063799006|261009223027099003|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 uJxFbTSNDEzFOqJ674nKpwV2KdVBROEGFUsBIen3JRztxDp4N0+7VYjujhslTqlyXx9BiA3bzDGKr27RCYmvsO3OcbIYxUkrWziNhBofr2sxSTp60eqXFotFq+y1VmB3+iGu4F95Tn1mJKHU4rfJnGmwkY4FjxhuAtl5CvVLnrqSA4YXlxKZSvzd8x/5NCpPsIXNR1s6QzYvqhwCpcGNBFvc949nW10LSIdhH2z0e6LpVC7IRw1fKlxdYclKztij8F1Ww5VbwiSnd5DAziRPIM6VvaWh1+q9ZKLRUAzDY6RFrv62NAs+InSPwAPcxoUKYArPFP8GDOKv3WgZe7lS9m17+vRE6VOiS04tzIHka8cEXqgz9ssbiiyfvXpz9ixa86RPRietWgDcU7yunFzDWl9Ss3otutefNQAI3VvojvCX3kLIgGiatqk4kkjij5EH22eh/QX841p5ea0g4YKWZ6+Bd5WXi/AzrQYEuhJP4maW3sQ8tCBJUZJ64L2bX1+S98nJ3UnrLTCeOt4FcQFxmmY3RNxzzRzh2GLYruLULN8jEwlWeNdUewCLaEj2hbB3+ekUYKAp/oqBYA8SjSWwJx7CMZ8JP12/K4XG2R2324FpSOVgTvvltTCIwm2PO6r0WZ8dBUK5qYukBhMmSMM/vTD2d5j8LO+bicHJ5dWdCkhgdZrMdCSJiPnUTQ8RAJu4ImZljxf2NsP9g/rl7MWGN6Ew5YxmLccx6D+UsFZprCo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?V093WDBaK3lmK3pBNDZ0U3R4VlVIWkVEUFJhWkxFQWtjTmhMckgxTmF6TDFB?=
 =?utf-8?B?WFZHZWVJWkpHeUFHei9pTmZObW5XOGxMaHAvOVlHUUFqdEdhRmk0SnNQYXdn?=
 =?utf-8?B?bnE5b3ovSkJwVzA1TkFiallwd1JnaFkwVkdlQnppL2FCeDNtdVVoaWVQVGdS?=
 =?utf-8?B?a09KU3lJSXg0Z1VNMktab2FQWGRVL2NORlV0bVE2RllHamxOdnhkYksvYzkv?=
 =?utf-8?B?UVoxWHJ4OTBudnJpZzBPRDAyY1kreEh1VlNTdWNuT1MvS01mUG84d0h0b2Iy?=
 =?utf-8?B?STFIOXE0N1hNMFhJNXhSQUtub2ZaYWtydDBtNStZQVBVNlBicjFldS9GRWdH?=
 =?utf-8?B?ZnpzV2tMUWw4eW44NmdsMXczRTJWT0FOOHFDQ050ZUFDbXZDbjFhU1UxQkJM?=
 =?utf-8?B?L3o4SHdKTkp1MVYvQzgzUERVbjRsbzFkTjdoUVZQSlh0bjFHM05hcGloOGNn?=
 =?utf-8?B?Rk9aQWMvcjV2KzNvLy9MSmtjaXBlMmVnR2tqWUUwaEU2ei93OXB6VDAzRmd4?=
 =?utf-8?B?MXJ6RDBieHJrckJ4Q3lGc1VrN1NJWTlZZHZZanl5L0lua2krbEpIZW9aelZP?=
 =?utf-8?B?dkdPc1NvYTNqVWtzYklXMTBONHpxV240NUFyT1ZqYzNiMUpoOGdNM1dJNEdj?=
 =?utf-8?B?NGg4N3VCR0didnBsLzhNdHN5WGFJK2EreUR0TWhOOG03dzN4RzR6SEY5ZXVu?=
 =?utf-8?B?bnhpOGpxQ3BCZkkwYmVseFBicHRPY3pFZmxTV2w2SXdwOElTZVhiUXliQTlL?=
 =?utf-8?B?aDVXNlJTb0ZKdE95czVJSTJpUG9JbGQ1L1UzQlJwcHFkempIa1FrcDFyZ29O?=
 =?utf-8?B?aW5lM0RSSXVHdjd2Rk5nU3VzOTFKdTY0Y3YzS0NHTHUrc3JlcGU2NlVQMlZl?=
 =?utf-8?B?ZFFBTVR6M2x5WU1aazdpVE15d3R4eFQxblF0VWFUTERZRndyMUFTczBCeUhq?=
 =?utf-8?B?M0lKbDNZdGxQNjQrSDI4SWxxeENJZ3ZmU0NlRm5DcGFiUWdNaUVIMko0YTIr?=
 =?utf-8?B?UXZPNWxOZDFFbkdGWTNrK1B2d1lPV2U4RkxxQ2xQSWJGS0lCRlU4SmRPOG5s?=
 =?utf-8?B?aEs0WFdZTzRXbTlTaUd3U3dMSzVhUlVmNGdsb2lqZHljZGVSaTNTWHJMcjJI?=
 =?utf-8?B?S01XZmF3NkhvUlZ1ZjhWS005WndKNUVQMW16VDl6Vi9yai9XTVMzbExmN3VG?=
 =?utf-8?B?UGl4R3gxV08vL1BXMzI5SDA2SGlHMjYya3BHL1I4WXhFd3RHanM3MytsTnFD?=
 =?utf-8?B?bW1CRkc1SjF4azJjWE9sRU00YkdqSTlHRDRXekdMNzBWRDVodTJFc2Vta2Zm?=
 =?utf-8?B?NDBpY0dYamRnMlZ3VmpKb05ZTXVMdEdFQlcrZzVQeFRQa3F2c3NyMzh1VlpJ?=
 =?utf-8?B?SnNUU3VVRVBtaGVZTkt2cUJwMVBlMzJLU3BBMlg5dXZ3bXVLWDYxd1JjZCtn?=
 =?utf-8?B?aW1EdzJreTVuK0ZYZUxOcDVyY1RlSkkvTGgxeml4d1NRTEtqUU5yM0pIalhP?=
 =?utf-8?B?bUNidTRMQmt1N3JVRDlaeHNJQnJYQ09icnFQTG44WUdZVEd3NVppY2YvNk8x?=
 =?utf-8?B?OFJiTUx3OUx3aE9USVBGQ2pQa2xMTnc5Z2J6L01KMS9wRk5XNnBoNU4vU0pw?=
 =?utf-8?B?Ly9QbVJzclZ1TVhteXdyNUsyeEpQcUZ2ZVR6NHlxVmUzYU1CU2Z4SkVPL2th?=
 =?utf-8?B?bXJGeDFoaDVQVHVDdHEwVFZEMStkREM4WHNHZ3BnMm1rMjdzOU80bDU2OWln?=
 =?utf-8?B?MVlqb2g5Q1hTa1JVMU1oTnVXc2t4TDJ2bkJSRkYwVVpIM3ArWVlKQyt5YTg0?=
 =?utf-8?B?WjRjZmtwWi8rUVN4cDBzaEpRcDNZdzBDbHFWcUtlOGx2VW5Qb2RsMWIzSVIz?=
 =?utf-8?B?UmJqZkdVY0t6ZGdHYUNkQ1NUbkIrWFQ0U0g2cjczRitSM1R5UkcvQjkrSnlV?=
 =?utf-8?B?WGZCYTUrTkp0MldOYm1MWC9aK1Y3ODhkSmwzTmlITEpxTkhSZzlzSlJsYjRS?=
 =?utf-8?B?YW9zWGoyd0x6Wi8wMExOa0I5QzhpNEdrakEvUVpTS0JVdjQrbHBCbmVrN0ow?=
 =?utf-8?B?NW5ZT1BWbEJ4N01KSE02SG9WWXBQcjByRXZ2L0VzRitRc25iNFZ6YWRVYk5h?=
 =?utf-8?B?NmluUjJtNFlNT2dKeHMzK3NwOFhBMGFKM2dQaXF2aGZKK2hRMnpLMXQ4dnIz?=
 =?utf-8?B?bW44YndhZDUwVHMwOWZFcHg4SExwT3ZaY0l2VE13cUl0ZGk3RGYya0dnRFp2?=
 =?utf-8?B?eVlYK0NGNlBXMTdUeUZ6YnZaN3FwTXNadFh1cWJuQjdOS0lDVG1kVk91eVZS?=
 =?utf-8?B?STNSTGQrTXRoWitEWlRRRExjTEs2T0xpQWhFTGpmblJjWFB2QzhVMEJZdk56?=
 =?utf-8?Q?Flh5DUwF2pnNP8/0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV1PR03MB120935.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eda358ca-bb4b-4bf4-a9d0-08df59c30d33
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:17:18.0354
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2c3UHRHAFfkIl6sni7g20ZLDk8Y61XCzReD+XeCWrNpVh4Ky+SjTkbx6iUbkkDlofDyFufEYweije7PBDO4iRyoQAKjL64/FSpV/y6li4lE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB7354
X-purgate-ID: tlsNG-ebf023/1797239842-C1AD0B50-DD18F578/0/0
X-purgate-type: clean
X-purgate-size: 1220
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SWYgZ2VuX3BjaV9pbml0KCkgZmFpbHMgZm9yIHRoZSBjaGlsZCB3aW5kb3csIGl0IGZyZWVzIHRo
YXQgd2luZG93DQppdHNlbGYuIHBjaV9ob3N0X2NvbW1vbl9wcm9iZSgpIHRoZW4gcmVsZWFzZXMg
dGhlIGFscmVhZHkgbWFwcGVkIHJvb3QNCndpbmRvdyB3aXRoIHhmcmVlKCksIHdoaWNoIGxlYWtz
IHRoZSBpb3JlbWFwLg0KDQpVc2UgcGNpX2VjYW1fZnJlZSgpLCB3aGljaCBhbHNvIHVubWFwcyBp
dC4NCg0KRml4ZXM6IGZlNGNhNTYzMGIxZiAoInhlbi9hcm06IGFkZCBzdXBwb3J0IGZvciBQQ0kg
Y2hpbGQgYnVzIikNClNpZ25lZC1vZmYtYnk6IE9sZWtzYW5kciBUeXNoY2hlbmtvIDxvbGVrc2Fu
ZHJfdHlzaGNoZW5rb0BlcGFtLmNvbT4NCi0tLQ0KIHhlbi9hcmNoL2FybS9wY2kvcGNpLWhvc3Qt
Y29tbW9uLmMgfCAyICstDQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0
aW9uKC0pDQoNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vcGNpL3BjaS1ob3N0LWNvbW1vbi5j
IGIveGVuL2FyY2gvYXJtL3BjaS9wY2ktaG9zdC1jb21tb24uYw0KaW5kZXggNDZmMzZhYTUzYS4u
ZjM3ZDg1NTMyMyAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS9wY2kvcGNpLWhvc3QtY29tbW9u
LmMNCisrKyBiL3hlbi9hcmNoL2FybS9wY2kvcGNpLWhvc3QtY29tbW9uLmMNCkBAIC0yODgsNyAr
Mjg4LDcgQEAgcGNpX2hvc3RfY29tbW9uX3Byb2JlKHN0cnVjdCBkdF9kZXZpY2Vfbm9kZSAqZGV2
LA0KICAgICByZXR1cm4gYnJpZGdlOw0KIA0KIGVycl9jaGlsZDoNCi0gICAgeGZyZWUoYnJpZGdl
LT5jZmcpOw0KKyAgICBwY2lfZWNhbV9mcmVlKGJyaWRnZS0+Y2ZnKTsNCiANCiBlcnJfZXhpdDoN
CiAgICAgeGZyZWUoYnJpZGdlKTsNCi0tIA0KMi4zNC4xDQo=

