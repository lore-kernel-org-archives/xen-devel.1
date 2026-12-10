Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEABB606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Wc0/v1QL
Received: from list by lists.xenproject.org with outflank-mailman.1522823.1709834 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblWD-0001xB-6v; Thu, 10 Dec 2026 21:17:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522823.1709834; Thu, 10 Dec 2026 21:17:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblWD-0001x1-1S; Thu, 10 Dec 2026 21:17:37 +0000
Received: by outflank-mailman (input) for mailman id 1522823;
 Thu, 10 Dec 2026 21:17:36 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xblWC-0001kb-5k
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 21:17:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xblWB-001TDS-BU
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:17:35 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1b16d2-bab6-0a2a0a5309dd-0a2a4501a9c0-30
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:17:35 +0100
Received: from [52.101.66.94]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1b16ee-5bcc-0a2a45010019-3465425e4cb8-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:17:35 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by MMZPR03MB445881.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 21:17:32 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 21:17:32 +0000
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
 b=jVWw/jyLiSRz2SzvVxhx0llxP8Gzt/8tu64QAckZyl2MCgCTQuW+aMYq4V8PbQ7R8qRaYW1lLN8vp4NJ/c2V/6+JQuyCMt9LVWOW1Vgknm0LOw9xL+a8s25wtQ3TdNfzWY6US+/KNoNt+ER44MXrIDXtaDsCleR6x4hFYdhN+H4C4pF/iRs/eWZIR+93c1u3643os4Q+Y7rUrASvyOo20mu+JsdAcIOR84IlFAk87//lNBxtrcXti8YJHUKpJiR0PppuLgI3wW7GPQlpiRktnajVQyrGMdEA4vMuuVgt9m+fUh8CneVgsYgYcgDRB5t1c5ctLE+YTSAiTjM7yUiOAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2eUoR9zZlERV9KvRCgpOMz6J7fy+EibekyEvznsXP0E=;
 b=Fpqzt5e939cYpWn2SEL9bS7AvO0fhqUjJKUeT5x08LTlXRu15l/PtYJf/zwmRB6mVycpLxM1LbQNvuj35kkVJrz2ALUDJtIod07scNZD2rWCTW6JEYXSp/NB/UWCHxQNK3Y4NbpJsLEf+juCLcUjdwI/uleHaKe+fu54AbAOkWEBQwl9HWYhcYfLt2ug1IuI/fm2EI9QVjRcza0nAEJ1TMAux6rlPW8pHEJiS8N6EdxvSHiFvumjjqq9Ok1//KheLd/GdkZwvskPD4bV9PlFi2HZgoqvJwO8pE9J03lGSne8NQO7GZThXNfsNRDVFq9XwlTPJbgCVYTluaTxeXCGoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2eUoR9zZlERV9KvRCgpOMz6J7fy+EibekyEvznsXP0E=;
 b=Wc0/v1QL5hbbuH97a5Y+FCFQDT0peLvh3rRVrulQR8sFIzxzxmHweroMs+XVCyGUtZOZJbBC9mbNXQF8kDPHpc0xiDXmn7/CBsCE8nAc28XSxVZ6T8r5bXkgoSvgyv8Vi8KtcXBEmzKwNWNLkusy6hDlDv1k/Q+btKPq9lP3bPgJMpU2KjEwbsWNmk//N4zisA+qySEMk5pTNlt0yNO/9/IPJ9a3e/fvONsX+S+KP7pAJ1PDilx7xOBEjSm2Up4Lyuz6fTHozQvDcXQ9t2yY0+NMxZUyQATt42r9sh87o+oLe7huJzyyH2D13N+Mk2xYjKlQXZEszczhGH9r82QuCg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 2/2] xen/arm: gic-v3: read the 64-bit DT redistributor stride
Thread-Topic: [PATCH 2/2] xen/arm: gic-v3: read the 64-bit DT redistributor
 stride
Thread-Index: AQHdiOve6felFNcrQUKdKmNm6yrkOw==
Date: Thu, 10 Dec 2026 21:17:32 +0000
Message-ID: <20261210211712.552861-3-mykola_kvach@epam.com>
References: <20261210211712.552861-1-mykola_kvach@epam.com>
In-Reply-To: <20261210211712.552861-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|MMZPR03MB445881:EE_
x-ms-publictraffictype: Email
client-request-id: 2c572fd9-c9d4-4e6a-93e8-a9d114312064
request-id: c41ee601-d81d-45c4-cc43-08df5703011e
x-ms-office365-filtering-correlation-id: c41ee601-d81d-45c4-cc43-08df5703011e
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|56012099006|11063799006|18002099003|6133799003|38070700021|22082099003|261026140227099003|261028144727099003|261021123027099003|261021135927099003|10067099003|261021121427099003|261102123227099003|261022105027099003;
x-microsoft-antispam-message-info:
 Urx+5w93TGxUlkJexGtwqn3gROJCMr8Pch5dlqHtK3ggcJTYZcv2Aj+AbmC5otH6lzo6OOvgrz78DwW7aXtRl5OI8qBqRFJoyctK+zxIRCA1PGMSiHlT+8XBhSfyGwHrLqd4LmN3So3suJYIIdrgeNpmzS1sAC4ZxXM6yu1Ru0YZTQK2ORxursLJ0Tl8nqnAVkoAoMfqeJEX/YPuKAk+KDbA9zlAcVYdNpuPYGJ+hS2UCRi6m0nWfggeqDYvKKv9reRrbUqglJ33CC3oRa5kEVLLiQDsULq4Tf8484ZZ/pD4TtMDw7Hmy6dMb+iNdXJqWtamTLQN2Ter7CmJLBJAm9fp0ZizPnw3VBonA3ZhmU/atZ6iIyEjWutCZifFb51ZLoxyPlGz91coXV6ylSfCRdgm0VRgesPZEtwNnO4F+ckvnH0pjRBZMkiUx2QWFU6FcyJSBWijfMwJ78uHM+4wmhoCpfbvEITivqyavHgTVKw2QX7i1f8lDnIiOY94O2cNF3ZtN1dOnFbP+YODg/DcRu+nONslTnBCNpXtLtxN8Ik6CbTpdVUcB8R764gYfxHIheZgqfPpEne2o2rA2Nvq9BBpgtkB+Kd3sRPTNOgK7hElLtbYUnhQqYHtKhTGnJN2Vn/FUop/qa89inhI7V7MKp9Y6sOTpdNfBtYbWPHlPyHPGgNZWTQu4bSZDP/GnJ2Wp2kOyRTqHaR2P7/G1grfvzmC8BjjAvTWc3x8STTWIo4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(18002099003)(6133799003)(38070700021)(22082099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021135927099003)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VHdiOG9HQXF0OU01VnhqeXNvRXIzR3VkTDE1cWRua3VaOEhzVlFGdVZlbkZU?=
 =?utf-8?B?NFVvZllMdFU5WEN3bmg0a2RRQ1pEOEhoZUZCVUR1blNvaW1NMGNTb3lzUEkw?=
 =?utf-8?B?cGlBSlJVV0tJWFRkamROdmpWekd4ZStDY1FNOW4wcmRXSHAvMEZvM0JHd0pK?=
 =?utf-8?B?SC9jY3JNK1UySnZGMzFQWWMxMEUvTWlNZXVxKzFrZ3FlU3RDSlFDbmMzRjRi?=
 =?utf-8?B?TytGY00yRDNJTFY5R2NCWWM1cTdkNVorTnZPSWUxOEVyeUR5Z2dOYUNDS1pY?=
 =?utf-8?B?NnhkVnRVTkd1b1lpM1FZR0lkQWlaN1E2WVUwdnpKSHlxaFJKemhJWFZtNWcv?=
 =?utf-8?B?Q3lSRHUwdkVpbU80bm15U09HNnV4R3RLY045a2g3VGFiQXZrZE1pWkw1VTdF?=
 =?utf-8?B?NDQ1VFF0RmE5MlhxUURGYXFHS0hNY1lsNk1IMkpEclI5MlhKTmVQU3RDa210?=
 =?utf-8?B?TisyUWxManNSend6ZHNxTWxGUEY2eFRFanFzaEpNWlhOMXpqV0pxOHpyNG43?=
 =?utf-8?B?QVhaMEtkTjNBTi9TYUV5YUtoS1lJeDlRcFlzdGY2Ry9MRzRrZ3IyKzNiMXpv?=
 =?utf-8?B?VUZickhUb1JZR0VjSU1acE1LUW1wbE9ZbUpVWDNsbzh5b01RY3R1MFdiZXlB?=
 =?utf-8?B?dWllTmY4WEhJMUU2M3EzbEVyNzYrbDU2MnEvcVRmTUVMeWRIcWVpbHF3bUxU?=
 =?utf-8?B?ajgvcTI2MEw4Umt1dHZlRkJiTHIvQmdzdlVtT3B0bnlYZmZVN1RsZHc5VVJQ?=
 =?utf-8?B?d3NoZFEwTmdWMWl2RTl4Mi90TVhiN244ekxLSmtUeU91WU9kd2tyaXZMMXRo?=
 =?utf-8?B?aW5pTllMdk1SbS9IV0lTQ0U4bzAxOENtUXVDbEh5eGd1dTlwL25yVWQvNWpC?=
 =?utf-8?B?andpWDN3WjhsSGVIUzRPOXg0WEE4RkdUcHdKWWNGNmNVRUtJWDMrRG8yT0hk?=
 =?utf-8?B?ZlZ2QU9GVzhzUDlSak1Mby85VDNvTURLMUxlL3F3MHpPMUIwcUpIanNWMTAw?=
 =?utf-8?B?bmtJKzYvOFNFSjVwcXZiaVpoYTcyL2Q0SjhWSlVoYnZBNkx6SXhreWk3UjJz?=
 =?utf-8?B?Nk41UDZmZnd6M2R2eEZyZlBEeWU5Z2Jwd0NYeWpPQ2xGNDZXbEhQaVpqT1dw?=
 =?utf-8?B?VlZpMytNY2E4Qi82M2dOWEoyNWJ3THlMaE05eDdJTlJOdVFXVTZ1SUVwdU9r?=
 =?utf-8?B?T2Y3eVI5eXMwV1lzWjFram5WVXVMN2UrMFE1emJYMEp6bTF0cU5ySmRObG54?=
 =?utf-8?B?enJkTCsvWTJ5OWhEa1pmRXBUZEt3NW44MWp2OS83U3ViNzhKeEhsci9lNWMr?=
 =?utf-8?B?WlNJUFN0Yk1maDIwMDhNQnRrSHhuSURHc0FoU2g5K29hNVVjaFEzZWFlekFp?=
 =?utf-8?B?dmF6cmw4TENuNndWVXlQQ1VBVThUZ09VRTdZNGVDckZoZkUzOTRFYXU0TXpJ?=
 =?utf-8?B?WXcrTmZlbE9meDd6NkJpYXY3NWkwRnUxSmFnZGhUK29Xa3B6U2t3OXIrRFJs?=
 =?utf-8?B?TXFmMUF2dFl5cDB4QUdLbm5vd241MmlSZnpxc01lRzZ1QXVsQlg4VE1EQVJo?=
 =?utf-8?B?Mm5leXU1RDVRbmF3aUxzaHU0d0tzZUpQbzI2Q1pQL0hNalM5S1dYczVJb3ox?=
 =?utf-8?B?SmtFbEVseHJFdEZIeWdYbXVqUWR4RG43N1AwMnhVcmNMeHdMd1YzNVJlUGQ2?=
 =?utf-8?B?VUh6VllLU3VYRnRmcGwwQmxORXkwOTlhcTdFV3ZrQnJGek9IY1MxNHlYQzND?=
 =?utf-8?B?eTJ6UHVuUmd1bFVnYnBkazYwazVRa1Yxc2pHOHIvRXhTM2pQNjFiMjdsekRz?=
 =?utf-8?B?SWp5Z2NJNWNoSThWRHQrUmRqTjdYcys1ankrL0ExbitEVTF3MjE4N09zSllD?=
 =?utf-8?B?TjJPMmRjSHZCT24zcUNmYk4rK0FaWFdFcHo0dlhSTElneVRYUXhFdlV5Qjd6?=
 =?utf-8?B?VUhBcDAyZW9Ld1JxSUQzVVNLVkJRMGpyZHYwYUxlVnloWlJETzV4RFlMK1Vw?=
 =?utf-8?B?cFJhK2dOMkJOTDJod05YSE50YXZrOUhlZnRMU1B5ZXlVZytITE11OXNHd3RN?=
 =?utf-8?B?ekpSWldUN0NzbFU0YWd1Z0hGdEp4U29idE5MR2lMaTFaUDhHQUNBZnpPYzhv?=
 =?utf-8?B?QmV1bFo4WlNadVRaNDQzRkJFQlE3dmhSZ3l6Z2ZuaWJuNXd6cE0wQmpyZllQ?=
 =?utf-8?B?QjNORWxraGFrL2dHRDhOV3d5RzZENU5tRmlwNElGV01mVTRUYVQwcHd4dlpn?=
 =?utf-8?B?aXNabjFOZ2RGSzNzNml1amlZaTY3VW9vaTNGMjI0ZTg0TGJmYjZUcGR6UldP?=
 =?utf-8?B?ZFVMYktiMzZ6V2kxZVZNYjJaZm5ldmVRWS9RSzBOZzVEZWhubHA0Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c41ee601-d81d-45c4-cc43-08df5703011e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 21:17:32.1233
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uZ2/2cI38v8EcNYb9bL89tMxkfLA4XwrNtYyLJ3fmllScWViPtFM354qnzJs1FzB+CYrYYHAIlN3pcUNTQdndQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR03MB445881
X-purgate-ID: tlsNG-d62444/1796937455-BC2E45FD-E9FDE2FF/0/0
X-purgate-type: clean
X-purgate-size: 3068
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIEdJQ3YzIERUIGJpbmRpbmcgZW5jb2RlcyByZWRpc3RyaWJ1dG9yLXN0cmlkZSBhcyBhIDY0
LWJpdCB2YWx1ZSBpbg0KdHdvIDMyLWJpdCBjZWxscyBhbmQgcmVxdWlyZXMgaXQgdG8gYmUgYSBt
dWx0aXBsZSBvZiA2NCBLaUIuIFJlYWRpbmcgaXQNCndpdGggZHRfcHJvcGVydHlfcmVhZF91MzIo
KSBvbmx5IHJlYWRzIHRoZSB1cHBlciBjZWxsLCB3aGljaCB5aWVsZHMgemVybw0Kb24gdHlwaWNh
bCBwYWRkZWQgbGF5b3V0cyBzbyBkaXNjb3ZlcnkgZmFsbHMgYmFjayB0byB0aGUgYXJjaGl0ZWN0
dXJhbA0KZnJhbWUgc3BhY2luZyBhbmQgY2FuIG1pc3Mgc2Vjb25kYXJ5IENQVXMuDQoNCldpZGVu
IGdpY3YzLnJkaXN0X3N0cmlkZSB0byB1aW50NjRfdCwgcmVhZCB0aGUgcHJvcGVydHkgd2l0aA0K
ZHRfcHJvcGVydHlfcmVhZF91NjQoKSwgcmVqZWN0IHN0cmlkZXMgdGhhdCBhcmUgbm90IDY0IEtp
Qi1hbGlnbmVkLCBhbmQNCnVwZGF0ZSB0aGUgaW5pdGlhbGl6YXRpb24gbG9nIGZvcm1hdCBhY2Nv
cmRpbmdseS4NCg0KRml4ZXM6IGJjMTgzYTAyMzVlMCAoInhlbi9hcm06IEFkZCBzdXBwb3J0IGZv
ciBHSUMgdjMiKQ0KU2lnbmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxteWtvbGFfa3ZhY2hAZXBh
bS5jb20+DQotLS0NCiB4ZW4vYXJjaC9hcm0vZ2ljLXYzLmMgfCAxMCArKysrKysrLS0tDQogMSBm
aWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdp
dCBhL3hlbi9hcmNoL2FybS9naWMtdjMuYyBiL3hlbi9hcmNoL2FybS9naWMtdjMuYw0KaW5kZXgg
MzIyYjkyOThkYy4uNWM3NmIyMWU1YyAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS9naWMtdjMu
Yw0KKysrIGIveGVuL2FyY2gvYXJtL2dpYy12My5jDQpAQCAtMzcsNyArMzcsNyBAQA0KIHN0YXRp
YyBzdHJ1Y3Qgew0KICAgICB2b2lkIF9faW9tZW0gKm1hcF9kYmFzZTsgIC8qIE1hcHBlZCBhZGRy
ZXNzIG9mIGRpc3RyaWJ1dG9yIHJlZ2lzdGVycyAqLw0KICAgICBzdHJ1Y3QgcmRpc3RfcmVnaW9u
ICpyZGlzdF9yZWdpb25zOw0KLSAgICB1aW50MzJfdCAgcmRpc3Rfc3RyaWRlOw0KKyAgICB1aW50
NjRfdCByZGlzdF9zdHJpZGU7DQogICAgIHVuc2lnbmVkIGludCByZGlzdF9jb3VudDsgLyogTnVt
YmVyIG9mIHJkaXN0IHJlZ2lvbnMgY291bnQgKi8NCiAgICAgdW5zaWduZWQgaW50IG5yX3ByaW9y
aXRpZXM7DQogICAgIHNwaW5sb2NrX3QgbG9jazsNCkBAIC0xNjUxLDggKzE2NTEsMTIgQEAgc3Rh
dGljIHZvaWQgX19pbml0IGdpY3YzX2R0X2luaXQodm9pZCkNCiAgICAgICAgIHJkaXN0X3JlZ3Nb
aV0uc2l6ZSA9IHJkaXN0X3NpemU7DQogICAgIH0NCiANCi0gICAgaWYgKCAhZHRfcHJvcGVydHlf
cmVhZF91MzIobm9kZSwgInJlZGlzdHJpYnV0b3Itc3RyaWRlIiwgJmdpY3YzLnJkaXN0X3N0cmlk
ZSkgKQ0KKyAgICBpZiAoICFkdF9wcm9wZXJ0eV9yZWFkX3U2NChub2RlLCAicmVkaXN0cmlidXRv
ci1zdHJpZGUiLA0KKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAmZ2ljdjMucmRpc3Rf
c3RyaWRlKSApDQogICAgICAgICBnaWN2My5yZGlzdF9zdHJpZGUgPSAwOw0KKyAgICBlbHNlIGlm
ICggIUlTX0FMSUdORUQoZ2ljdjMucmRpc3Rfc3RyaWRlLCBTWl82NEspICkNCisgICAgICAgIHBh
bmljKCJHSUN2MzogSW52YWxpZCByZWRpc3RyaWJ1dG9yLXN0cmlkZSAlIyJQUkl4NjQiXG4iLA0K
KyAgICAgICAgICAgICAgZ2ljdjMucmRpc3Rfc3RyaWRlKTsNCiANCiAgICAgZ2ljdjMucmRpc3Rf
cmVnaW9ucz0gcmRpc3RfcmVnczsNCiANCkBAIC0yNDg2LDcgKzI0OTAsNyBAQCBzdGF0aWMgaW50
IF9faW5pdCBnaWN2M19pbml0KHZvaWQpDQogICAgIHByaW50aygiR0lDdjMgaW5pdGlhbGl6YXRp
b246XG4iDQogICAgICAgICAgICAiICAgICAgZ2ljX2Rpc3RfYWRkcj0lIyJQUklwYWRkciJcbiIN
CiAgICAgICAgICAgICIgICAgICBnaWNfbWFpbnRlbmFuY2VfaXJxPSV1XG4iDQotICAgICAgICAg
ICAiICAgICAgZ2ljX3JkaXN0X3N0cmlkZT0lI3hcbiINCisgICAgICAgICAgICIgICAgICBnaWNf
cmRpc3Rfc3RyaWRlPSUjIlBSSXg2NCJcbiINCiAgICAgICAgICAgICIgICAgICBnaWNfcmRpc3Rf
cmVnaW9ucz0lZFxuIiwNCiAgICAgICAgICAgIGRiYXNlLCBnaWN2M19pbmZvLm1haW50ZW5hbmNl
X2lycSwNCiAgICAgICAgICAgIGdpY3YzLnJkaXN0X3N0cmlkZSwgZ2ljdjMucmRpc3RfY291bnQp
Ow0KLS0gDQoyLjUzLjANCg==

