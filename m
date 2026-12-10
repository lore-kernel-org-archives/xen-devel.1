Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A02606A329
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Ei5CN52p
Received: from list by lists.xenproject.org with outflank-mailman.1522590.1709711 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiKw-0002CL-9Y; Thu, 10 Dec 2026 17:53:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522590.1709711; Thu, 10 Dec 2026 17:53:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiKw-0002CE-6y; Thu, 10 Dec 2026 17:53:46 +0000
Received: by outflank-mailman (input) for mailman id 1522590;
 Thu, 10 Dec 2026 17:53:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbiKu-0002C2-JE
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:53:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbiKt-009bIH-WF
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:53:44 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1ae727-bab6-0a2a0a5309dd-0a2a450cbc22-2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:53:43 +0100
Received: from [40.107.162.108]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1ae727-f479-0a2a450c0019-286ba26cf7c0-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:53:43 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by DB9PR03MB7644.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 17:53:41 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:53:41 +0000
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
 b=cDYviROFeauTcKjI5DOLNnhVvpD5KoxdM2CTDtA+1h4mF8jNc8RrcZTm34IAX23LAJWWgQy2a6BUBhQ4NcnnN69RCkapAduHlNsydZC0l1ioTUbLbkvjNTwj5IbDU/O2DUT8/VbPl57diEQ82flRZdxr5C9IoQweN2U4H1Kmxzlvg8LIiE/ip30YQGhuwypL6lMppuY97yUz0cfIiT458KVrsjjXYGhJnnT5w5ikECiacqqymoC0DAeYZEUmuyG2qWIeIShPGB9m/gIP2C7eIJUTiwhGWm2GDYkpD2wE4SoR6o9YGUsdMJ7csmF0SeiZgp5K7QR+y8ytIQPruDlCDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RMhpyWqsTdHNaKEBOICxMF+HyT1iy25C+7fqUml7Sr0=;
 b=tWgrccsMzU5YR+RR0QlvCVW4OlSKeV03s6d5GfXGiFi6j8Srlx8xeBUrnSDIxgw0gbONcxqiaoYucivTk+2mUzw8B30yy1+ii7H8gF/6X/cA2a1vGvTBJZj+7odO1Qit2X5cSsK79tDWjHva/LiYKicqfBhs8i+bYwwNkGu6yLQt0BX1T8b4n54caSrdJk7mFk0k02Z4iHaimTESJvFVlwcy5SoKj3nBTnbfr7CtXGVTIUecoHVDdRFvQTvytvoJSWAzyZhp/1qphuw6SgVrmUUVVj87qToqLF2VOi0vE6m86KkaBe9bEwgy7XyZdf7Ee5ick1FLCJYuQIKUOq/COw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RMhpyWqsTdHNaKEBOICxMF+HyT1iy25C+7fqUml7Sr0=;
 b=Ei5CN52pTNCTCUQZ71szDibIlqPd+fWfbFeBqSAcHOAr2EzrLj8UgnlHMsMPtJgM8A+ibVVkdOtyAgUiKovKw8a2VkIM8ZwF3FN24IlhT4l24IVhi0+7mR9fnbVwgSNl2LoLEEbFfKkmvZmn0Hn42kmooAixOIqqO8amkaw96HaiBhpe5ljseMpoM0dRzgl2mMORiN44xvepUsZlrcgqwCnEpICU5YwUcStnXO/oonPcJCBJaKQ+r5/IMdm5jEtnhBOFdTiqkucMiqBnaZv4bjSp5Vbd2YMjm+3fnI4o8eFOm8PEBQc6YHT9lTN2F/l9wyWNpRTOXb10smsehwZt8w==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/2] xen/arm: vITS: ignore supported writes to the whole
 GITS_TYPER
Thread-Topic: [PATCH 1/2] xen/arm: vITS: ignore supported writes to the whole
 GITS_TYPER
Thread-Index: AQHdiM9kpNPyn5HdckCM+GmTubvnIQ==
Date: Thu, 10 Dec 2026 17:53:41 +0000
Message-ID: <20261210175329.241496-2-mykola_kvach@epam.com>
References: <20261210175329.241496-1-mykola_kvach@epam.com>
In-Reply-To: <20261210175329.241496-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|DB9PR03MB7644:EE_
x-ms-publictraffictype: Email
client-request-id: f2667618-66b7-442e-aa35-9dac1fea82aa
request-id: 7743a2aa-9fc9-48c3-ea4f-08df56e686f2
x-ms-office365-filtering-correlation-id: 7743a2aa-9fc9-48c3-ea4f-08df56e686f2
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|261009223027099003|38070700021|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003;
x-microsoft-antispam-message-info:
 KtN6J3yPHT3fzPxCExCP7wBRBEVkSlsrj9VM9LswTBl+21jKY8nQ3YxuoNdI6JsKBbm6z1ZqEZ6UkVLUHpE48a8Qh4Q6z9GeF1odjnxgy1vbsvvdG/F5HuDu492djx5OjObn8DKSIq+RcM2YFKXQCQ4/tWZ6YYk4cy9Tm42W4NoKnmra0lvRNT50tA06iuiyBzlclcsRLReMISAm9nPv+FhTtbM7VhrvTS7nALMD8ozYb5foovlDDMHD23EngTjIexskSu17H3LOJ9tqhcG1zOLDTBfwDXt6ihHVKvpHwMdkMWXeIpQkYVxh0lWix3RodN9iLxH25Gfk+5BWuJgZfnV5o3ArpuT2xHOa6eLpcmj1gZKRZAsmRlpUUV1FxTQmXAwicm1GhrRjgqXrHkv+DyNhO+dlJNVBwOgzm+s5zEnWMfwYTQnTmAp8nWvXLBr5h1jO0zOA+mE8c6p5z0TGmYhdj+WW7AzZ2u9F0VXZWH+dnQ3+ueOhGtCYs4YtE1Adnl8s93kgb/wceXKGWbWmFix9uQWRYcVrBBjodYJqG3ho+cNyt6/cIMxVMdZ02DNzUwlS/AqxWINwWCkEOCaRD29Au2qOWdFTn14Rmq78cyaZmljhSwICOzgFbI+q2mnWQmLfx7UKZWHHrfksj/7gAz41XI1c8NhfoiZZs+Fet1OkvZQ7c0J3QW7Npc5Kn0lbXKKgZjk2ijslzZ9+F918TOPL9KVUBQEzgh2KlYOax1Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(38070700021)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UGpDbWw3eGFZeXNrMHBoYkw5QkNLWXc1Sk9zQWdCcmZLbU8ra09CM0xkeUJ3?=
 =?utf-8?B?MUdBMVZxdXFRUVBuVDk3enI4OFQ2NjBGMGQ2a2wxdVh5djArSFA1dG5Rc05R?=
 =?utf-8?B?WFVickFlZ2U0R2lFSHZPZTJOaGI3UnA0V1dkQklNQm5zNlp4VUtVYjZ0L0dK?=
 =?utf-8?B?U09kNG03ZmM5OEFJSXlzTGRPZG9sQzVaUzRzVWIwdFNxbkFMTUZVNENabjB0?=
 =?utf-8?B?UG5PYncvbWNITGZtem1oRWlsUDMyVWJZWWtzbkhlUVJ0cXBoMFRwdnlZU0ZI?=
 =?utf-8?B?TmF5Z3hzdmhxTlU3cXdmaUZyQUdLb1M5aTlFT3VSYXhQcmhvOW1CaDYvRE4z?=
 =?utf-8?B?M1I4Yjc5TFYzUXlxUzJ5YTZiR2V6QysxY0JXK1lkR0ZqTzQ4MytpMFNyWldq?=
 =?utf-8?B?bVFia3FXZFBXakttUC9iN09NVHN6ckdoT2V1SjZKNHY3empIMlFyY1Y2Wmp5?=
 =?utf-8?B?ZUFEM2JoMWw0cWhqVjFBL2NpdWs3dkJZUHNUQ2RTMWJtekh4Y1JMTEg0dU50?=
 =?utf-8?B?ai9OWWJpb3dnRE5oZ2l4bFdiQUNHTHd5Q1lTalFpM2hSaDRKbHF2WDlOSE9y?=
 =?utf-8?B?b0pRT2RHVDRqL1FxaEFyUytGamdvRUptQnlEQU0wQ0xNa1dlZ0tUSTVrZEFa?=
 =?utf-8?B?OVN5d1NENUpOWHhGSkI3cGl6b0dLWWh0OTJxaFdPb0lmbk1zTDlMdEk2T3NF?=
 =?utf-8?B?Z3Q0QW9oNFc2bFV5ZHV0RnppSjFOdytLU09PSDZIdmxiWFpuU2xSQzRLc2tX?=
 =?utf-8?B?Y0RaZGd0ZStvUTNCeWIxNVQyViswWWo5L2VhMjNsbklyemZDNnpmbVdXaXlI?=
 =?utf-8?B?ZlFDQ012N3cxckZTNHMvVWd3UWRHbUFKcHIzYmhDb1JyU3hMazRRZlB0NjhL?=
 =?utf-8?B?TDZQRCtrM3U3RUw2Z2kwVE5wdDNoWFZvK2xUMnZOakZKQjhqNkRRNGtPd1pu?=
 =?utf-8?B?c1gyb1BzdG9oVUIrRGFHQnF6QzNpY2ZMeEdCMzh2cHl4bjdlNGptRXd3Z0pS?=
 =?utf-8?B?aTdSTzcyRFA3ekI3OVl1NzExS3VzWU1wTHc3YmdCdWlZQmVtbzdmbEEwbVN6?=
 =?utf-8?B?cDRVdzIrWDhOVnptYXczazdPSFJmdVZjc2ZlQTBwZXpHSnpoOHVQb0NuNXNt?=
 =?utf-8?B?VWhWRkx4dm83OU9iQ1U1b1hDVUF5U2F5djM4VUpDTzR4YzlzOTVNYXBmSW10?=
 =?utf-8?B?Zko2K3d2NXIrMHlYUU9KZFhxMWhHYWFLSnR5UHM3ZEhtOXRVWEJnSFNiMFlx?=
 =?utf-8?B?cS9qeFc1SE91UWRiam1acms1Zkp5YkF0TldxaTByaWV3QVVMYjExZmluK3Yy?=
 =?utf-8?B?VTVzNDZCK1E1QTlXdDJEVW9pb0xjOENZSjdJeHk1eDhWeFRVQmVEelFnc0Vw?=
 =?utf-8?B?VXg4UllnNTc4WVZidmFPQ3VWandyUFRiWTQrRTBWTzh0ZXdYTVRSQ2Y4aE9Q?=
 =?utf-8?B?a3QxcVgvRStaRmQxalNxQytqZHFwOFlObENtWkcrQUN0eU9keEpVZXdYVWVP?=
 =?utf-8?B?YVZvdXljZGY3dW90THJNWk9CbmNSMDR4Vy9jbnl0dGkzdW5hYTZXK2VwMm5w?=
 =?utf-8?B?STdBNVpaTXlvZFQ5ZURleTJnaFlZRHdka09wekFhTy9IM3B1eGJrUk8rS2k4?=
 =?utf-8?B?VThLSStnUGdONUtQSUE2WnBBT1JhSFNPeHJBZWh6VXN5OFJaWVF2U3JialI2?=
 =?utf-8?B?ODd2WVBITmJaRTF5NXpTNXVNUGlLRzVBUE1BT2JmSHBsdU5aQ3NSc0VXSHEv?=
 =?utf-8?B?UTRsYlQ2MU1DWlE0R3oxdkZ6Y0kyQlRvY1phRXBlRGg4RlFhWGIwYU8xOGxM?=
 =?utf-8?B?V2pmVUs2T0ZUVzhDQkhjeVNLZVhXZU4rTVoxUG0xNU9jUnl1SHdTSUMwOEEr?=
 =?utf-8?B?OVUxdE9RRGRuUktDYjJHLzhYSlI3R2cyamdZTW9LSHZLQ05vYUJoc2VpdklI?=
 =?utf-8?B?TFhGdlJDWG14M2JoQ0l3dHUrYm9TV2FzNXVvRnIySzRDS1hNSE96NC8yVklO?=
 =?utf-8?B?a00ranNCbFNLejBjdGRPazFvWmZ4eDlSZk9jM241U0Vhek5GRk1uWmZkVUty?=
 =?utf-8?B?Sy8zTEM2d3ZBWUU0NXFIOXB1Y1FTZCtrTTF1L2QxV2wxSStRRk5Va0c0eXdp?=
 =?utf-8?B?cXplS2FVRmdrc251K1BtSDZuTFNkS01IQ01xSkdaYnhiWFdYSlhMdG1GMHJn?=
 =?utf-8?B?V1Z1QXlGL256RUtIM1QzS1REVTRXM0lGVjZsOFhxemVJVFo0QnhabEdzV2c5?=
 =?utf-8?B?RFFISktWYnZNRWFGTzBMb2Z0QjAwS2k5bzVwUnNyQktoWEdoN2Y4aloyMWlH?=
 =?utf-8?Q?66+giR8TXTJhzdFn1C?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7743a2aa-9fc9-48c3-ea4f-08df56e686f2
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 17:53:41.5955
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WfsPczK6bBxWuX4DNlFC7Oihz2afQH3pKCS9BK54gULpfqcJp7dCpilxWd6Obg2K5Oo1pVomK+Vxm5s/KmtfLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB7644
X-purgate-ID: tlsNG-d25034/1796925223-028DDA5B-DE859929/0/0
X-purgate-type: clean
X-purgate-size: 1622
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

R0lUU19UWVBFUiBpcyBhIDY0LWJpdCByZWFkLW9ubHkgcmVnaXN0ZXIuIFRoZSByZWFkIGhhbmRs
ZXIgY292ZXJzIGJvdGgNCmhhbHZlcywgYnV0IHdyaXRlcyB1c2UgdGhlIDMyLWJpdCByZWdpc3Rl
ciBkZWNvZGVyIGFuZCB3aWR0aCBjaGVjay4NCkNvbnNlcXVlbnRseSBhIHdvcmQgd3JpdGUgdG8g
dGhlIHVwcGVyIGhhbGYgYW5kIGEgZnVsbC13aWR0aCB3cml0ZSBjYW4NCnJhaXNlIGEgZ3Vlc3Qg
ZGF0YSBhYm9ydCBpbnN0ZWFkIG9mIGJlaW5nIGlnbm9yZWQuDQoNClVzZSB0aGUgZXhpc3Rpbmcg
NjQtYml0IHdyaXRlLWlnbm9yZSBoYW5kbGVyLCBtYXRjaGluZyB0aGUgYWNjZXNzIHNpemVzDQph
Y2NlcHRlZCBmb3IgcmVhZHMgYW5kIHNwZWNpZmllZCBieSBBcm0gSUhJIDAwNjlILmIgc2VjdGlv
biAxMi4xLjMuDQoNCkZpeGVzOiA0YWEyZTQyNDA2MWEgKCJBUk06IHZJVFM6IGFkZCBjb21tYW5k
IGhhbmRsaW5nIHN0dWIgYW5kIE1NSU8gZW11bGF0aW9uIikNClNpZ25lZC1vZmYtYnk6IE15a29s
YSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KLS0tDQogeGVuL2FyY2gvYXJtL3ZnaWMt
djMtaXRzLmMgfCA0ICsrLS0NCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRl
bGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRzLmMgYi94
ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYw0KaW5kZXggYjIxMDNkODIwZC4uZjVjZWNlYWJiMCAx
MDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jDQorKysgYi94ZW4vYXJjaC9h
cm0vdmdpYy12My1pdHMuYw0KQEAgLTEyNjQsOCArMTI2NCw4IEBAIHN0YXRpYyBpbnQgdmdpY192
M19pdHNfbW1pb193cml0ZShzdHJ1Y3QgdmNwdSAqdiwgbW1pb19pbmZvX3QgKmluZm8sDQogICAg
IGNhc2UgVlJFRzMyKEdJVFNfSUlEUik6DQogICAgICAgICBnb3RvIHdyaXRlX2lnbm9yZV8zMjsN
CiANCi0gICAgY2FzZSBWUkVHMzIoR0lUU19UWVBFUik6DQotICAgICAgICBnb3RvIHdyaXRlX2ln
bm9yZV8zMjsNCisgICAgY2FzZSBWUkVHNjQoR0lUU19UWVBFUik6DQorICAgICAgICBnb3RvIHdy
aXRlX2lnbm9yZV82NDsNCiANCiAgICAgY2FzZSBWUkFOR0UzMigweDAwMTgsIDB4MDAxQyk6DQog
ICAgICAgICBnb3RvIHdyaXRlX3Jlc2VydmVkOw0KLS0gDQoyLjUzLjANCg==

