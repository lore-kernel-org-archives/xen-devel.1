Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02D9606A685
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=J3SX/Qf8
Received: from list by lists.xenproject.org with outflank-mailman.1530102.1712841 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd7Qv-00034F-0S; Mon, 14 Dec 2026 14:53:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530102.1712841; Mon, 14 Dec 2026 14:53:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd7Qu-000348-Sy; Mon, 14 Dec 2026 14:53:44 +0000
Received: by outflank-mailman (input) for mailman id 1530102;
 Mon, 14 Dec 2026 14:53:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>) id 1xd7Qt-00033w-9g
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:53:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd7Qs-00DBLf-75
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:53:42 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b2002f4-2eae-0a2a0a5409dd-0a2a4502d1ca-8
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:53:42 +0100
Received: from [40.107.162.83]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b2002f5-4900-0a2a45020019-286ba253c3db-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:53:41 +0100
Received: from BR0PR03MB177214.eurprd03.prod.outlook.com
 (2603:10a6:2c8:63::23) by MRWPR03MB11467.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 14:53:39 +0000
Received: from BR0PR03MB177214.eurprd03.prod.outlook.com
 ([fe80::5a47:cc65:91db:ea54]) by BR0PR03MB177214.eurprd03.prod.outlook.com
 ([fe80::5a47:cc65:91db:ea54%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 14:53:39 +0000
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
 b=QKOArujj5SDZHW+DG5TDRsI1UmlOK2mqsODLBeZiTQxcWpJdo+lTnTZQFsJgEFWuHIEq6+FpZt6L/HzZBKbcGxQVL/syqqsROX1mDKNdb0GtNQUmZuPHsaqVt98heVjIipZ/wTgLAg6/WzhfR5tOv1sDX7ZVayoHRF7nlJRu7tq01YD4jqSB4DohNEpdt2OKri0CAg6mkF1Aaxs0fcBlzUALBjQqJhYWF4rgAsD201QtXGR0DaiX8Uxs1J+pUUR1QIl8DCwI9AqxnnW0avdU8PwsJxVYf2MG5dxz5CSaB1zN2baxHjoE3c6lnjUBbWvQwFqvlM04KIyt/uHVe1V+EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=COvbqOtpbPvRNofCqJXR4nY/9KNSUiVTQOuyQMmG1wI=;
 b=orolW5aVPi9TMwFfx6En35lbwni0/cmux/QYbzMiu2AOtGL6rk+55me9OS7nBj//vN/EiqxUs985DH1DqmZAccindF/YAysVahn2GfJ9B64igrO168xhAyZunFYxSQ1d+DPL8+rm5/pGBHO0op2RE1MDG319YqMcDu6NLx2XDWh9OvLCVJ6HL4lL/rGZQI142W+E+iGSm54/pc3tPx7fzOl/yaj4CegqqJJnzhx55OK5fEWQeA2Wr+cxzQMdWZVUoz/o+cxqRLuhW5D95QNhfM/DcQTXqEVsqn6bmZOW+12yaUcpzqiPu7RTETQnXxMrYB+gp0f92DCV2gBKlgFg4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=COvbqOtpbPvRNofCqJXR4nY/9KNSUiVTQOuyQMmG1wI=;
 b=J3SX/Qf8bQHgJ4tgyGzMa7+euY1pZgiP1DLIam2G6k3sFspm2dkBON9DO42KuDNcbS2xuIDKKnpCG435eEGdiR2FImgYZ8KmoLMCFgfRjZ1/chfnZJuAypfLJ6ejNxREZb8l912q8FhKxi3yEoRt2ycRan0K8ZJjkxvDFXmq0a2YZhQxBsd6TvQxNnJBA85Mlf+ISEl3iYfk3ykCDpG5P5DaMJP6rP7tMXumBUWvOFL0zyCc6J4ZR2RA8c+s50v47tvVBKA6yNFe4rPdNZMHAY7G0KKynGbR7H4Zx2GX4L6UnvVm64LDa/QwOxkdsVpCMd4opr+4V0y9Z1Uervaf4Q==
From: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Bertrand Marquis <bertrand.marquis@arm.com>, Rahul Singh
	<rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/2] xen/arm: smmuv3: Fix ioremap failure detection
Thread-Topic: [PATCH 1/2] xen/arm: smmuv3: Fix ioremap failure detection
Thread-Index: AQHdi9rmMqDBd7OZv0mdOj69HZNAWQ==
Date: Mon, 14 Dec 2026 14:53:37 +0000
Message-ID: <20261214145336.2173339-2-oleksandr_tyshchenko@epam.com>
References: <20261214145336.2173339-1-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214145336.2173339-1-oleksandr_tyshchenko@epam.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: BR0PR03MB177214:EE_|MRWPR03MB11467:EE_
x-ms-publictraffictype: Email
client-request-id: 859d31e8-a30f-494d-a128-d0a4170edbe4
request-id: da23a901-334b-49fd-70a8-08df59f20a24
x-ms-office365-filtering-correlation-id: da23a901-334b-49fd-70a8-08df59f20a24
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|42112799006|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 9/JUB/D9hRQiWwuM90H2sSzVyk2rQCk897KnD9myMwnFbQ6tSqsuhiZB+rQfsUWhnyaMhn7HKhSV7GKjUSgkxWCTpfI7YkZiP4JJHHCWKzljpOkI8sDThP+g1VPJZwXGRImztssFqwYCUNTBX4BCmZb/Ui7ubnY4SpfApnfmvriM8Y5m1+I5NMHQka+OF89h+QER483DzjFu1X/+Ezr2CwuX/AJv8/y1mQ9jv6IPadgcZb+k2t14ryR1xceII6ut5q7tdQ5jYxBF7YxgLkpw8+MA+7L3Igpp/Xc9zr5cb+sYbrsxsvV6gVBgsH9m+GRePaCf4UN1dBKi5Mn7ierowBJlZMK+vi7PD+O0cUo+h9OLfRmpr3fJfxR94HGQsQnUmyWHtX0pgxCV9GXUiiVbU7PtxgQpbMpuYJNfC2FgdV0fkWEwL4LgNDGxUXbjcEbjLFuPPwsrmvyCDOesYtwCdt5txisc/3m4W06zYlGWHYEXqHGyYYObK2gbR24c7fcjbQM83UXM89MVi144dg0JH3hZhdCi9NE532x5CX0wzyp5ZqvDJfklkZN6/OkM/xAQdXQCFMVMMEPn2GEvsQurTb/A+YoBbu9KcIE0aiTlJji0x2xSNIg7K1TkO3kzoUY/HZgODSRS3FVRwe140baZomS6RHi3wAqJ4utgTo18uskFFmo8NW155Y69ryp9fRpMBgwXXkKNj2NWMR3Xc/2+OaDUFcjPFZZL8fgCxJ8Gloc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(42112799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TS82ZGhpZWp2dEx5alBkOXdxcnVDWDliN0Y5Wkc4bTE2VUE2RGZFRXZwbk9u?=
 =?utf-8?B?M0YvZ0dsUkpZSUlmdkNkc2I3YzhWT0NSOE5WY2h1cS9Ld1h4dUFwbXlBQWRL?=
 =?utf-8?B?YzdTNWtLK0pvMENLblJTTXF2UEo5UWNpMmQ2YklKQWxZMXlSQUlpNjkvVFVt?=
 =?utf-8?B?cWdXQnY0aWlUbUMwMGM4dEtwa3M5MVdiNWVNN1pBR0NXWjAzY3pUaW9EaWl3?=
 =?utf-8?B?R1BFaWpHSmZqTFZ3eHprZlBJcUZJT1BpUy95WEJCWFJVOVhmZ2NzRk1WOHc4?=
 =?utf-8?B?cWp3Q1NCakVPVmlTMUk3UFEwc21CZTl2Yno3cDlJZTJsU2dPbTIvblRUVzdG?=
 =?utf-8?B?RExocnRUWlhtWmcxR0VCVXZmUWp6Uk9lK2lxZVR1Y2x6dFMvTnU4Q0NpbnlI?=
 =?utf-8?B?NzJYMW1JMHd1OS9SWTNZL0QyQithRW9mMEVhNm1SRnVNMDFId21ZZDlhY2Fx?=
 =?utf-8?B?WUlITEZKVG1zMVhmdGt5TlJ3d1pjR2lJMks1KzJQOWMxU1JGOFBzcUt3dG43?=
 =?utf-8?B?U1UzOUVRQ0I5NmQ0c1lVNGNGdzJGM3B0M2NGVDF4VVhmcFZPS0pmZzlKWEpx?=
 =?utf-8?B?azdLYWNpM01ucVdLMzh3dmJqNnM0N0ZBaUZsalg0OS81RHEyR0E5SWw4aC85?=
 =?utf-8?B?aEMxeHp2MHBVa1FwODVLR2dsYjJKRjF0akVCTDY4eUxUY3ZGWlR1VUxCcjlH?=
 =?utf-8?B?aUdUVHltYUplZnYxL0FSWHVsMnFPWGN2aGtmVkJtM1FZQ1pXa0JPd0owMEhG?=
 =?utf-8?B?ZTNySHhESHFUbFR4bGJIejBUWkhVNGpVMjQ1ZmEycWdqck5XN0FqVjc0OTJW?=
 =?utf-8?B?VVRyaEdLcC91NHJ5dlhLc3FlbWtVMUVmeVhGUEN3Zzc0dDJUaUJ4RGFqc0w2?=
 =?utf-8?B?VlRtWHRwQVdselMzTGhCUVU4U1VRNjdub0FyVlpYamF5TWl3Ym9MNkdqVG8r?=
 =?utf-8?B?aC9BMFBpYjZhOG4xWS9zdDhUY1d0cHJ0VU85NWRSbkl1QmtEUGVSaEkzOUxY?=
 =?utf-8?B?YjhwVy9paFc2dlpldjRFNU5rUnI2eDZTSU04RUxoV3h0SnBBc3VmMzNIZi9Q?=
 =?utf-8?B?R1pLdmFrU1FSY0poT1hqYUt5ZHFiam1GdkE2NHErcTJSV2VBUEJFTFkzSm51?=
 =?utf-8?B?MlE3UkJDZ0YrN2R0VDdWMHF2OVVOdFBlSysxSmpWeGJyVXhHbzJqMno1YjRH?=
 =?utf-8?B?WnMwL0IvNUNydWFuSm00U1JTZUtrMWYxcU8xR2gvRjlVTWF2Mm9UR0JPNFQ1?=
 =?utf-8?B?TjBXTGxjN3g1UDVPbHQ0WElyY2g5SG9EYWNHZUlleGZOaUNuRE5rWE5pVXhT?=
 =?utf-8?B?K3Q2ajNTd2ZYT3JwU1kvVFhjbnJUNWxsWk1rd2NuampmQXg2blR0YmVSK1lx?=
 =?utf-8?B?SEhaUm0rZHhqVnVQUVBEMHh3MUtyc3d2c0pqZDJsaExXa0oxL2FlOW5lMmc0?=
 =?utf-8?B?Mi9JelNzbXlLendBdTBMOFkxcWFGRjkwRjBUeHY5dFltVTRSVVNwRFc1OXZa?=
 =?utf-8?B?TzNCa2Zvc1M2WnJHYXBSMmNXMUY3UTNHOFVKN3NVZVlmRlk4enVhVW5zY0dZ?=
 =?utf-8?B?cURpRXB0UEVwbVRSK3M1b3h4M3hSYm1oa0JuSVdwQWFlNXRabmt5T0VYMkxs?=
 =?utf-8?B?QzR3ckszMlJabCtEM2lCRkYyNVRSNnJsQzVHeTZiSGFoKzdJWEdWUzVwZlQw?=
 =?utf-8?B?K2hsbjBpdTVybDltN0h3bWxpajZETGZQQUZwdHNXbnR1OUFqaWJ5YkZQa21S?=
 =?utf-8?B?Ylpnb0J1a1lIM1FWeUxXTkxoazVuVHpFa3ExT3dpN20yVnB6OXJkd1M5d2NC?=
 =?utf-8?B?N1IwU0ZkNGNIMFZrK3hXSjBIbXVVMEJlLzZNa2ZSTDFiUGVzbDkyTE5COUFO?=
 =?utf-8?B?dDc5eWRMVzJxZE1nSlhxeFZIdzBlMWZNUTY4US9pR1Y3NEZhMkNwUHd0c0gz?=
 =?utf-8?B?N3FSMlFCQTVvbDhsZWZTdmlJaXVmbXlKTVorYnlOa0NtQmZIRGU2WGFVc04r?=
 =?utf-8?B?dzAwbitJQTQzT3hGdlpCZkxKTWFVNVFWRVdVa292YlF3WW1WNmUxZTRCVVpJ?=
 =?utf-8?B?QmF4cVhtNlRCUnVwLys1UHhQV2pkZWgxbk1mYXpidENMY2YyTzZWWGJ2dU5O?=
 =?utf-8?B?NFBPTGc2OUdLcHFjWGJNUmovOCtiWEs5aGt0eW9hMWxyaDVOOGFvVWs0bmd1?=
 =?utf-8?B?aXovaTZ0RGttNUswaXhoMzdvMEQ1bHpJaVdDUjJPL2tQZURSMkN2MmxEUGZR?=
 =?utf-8?B?ZU1raFAxOEoyNjQvQkRoaGphSmNrQ1VxNFRmNm96SDYxYVZvRmttMjZKMzdo?=
 =?utf-8?B?TGVwUlZpTEpSZTlGWUh3QzdaOHlSSlhUZk1LQ3lTSnlRQnArR0pjTGpLK3pK?=
 =?utf-8?Q?Df89w2MRDsYmPwT1TCAmLhpiTf7iF9r7HGu7H?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BR0PR03MB177214.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da23a901-334b-49fd-70a8-08df59f20a24
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:53:37.5786
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7sJzFGDmGxjfREsqgVjP/8PyG7ViP7hGdYiZDA8qcrFSCB6wc/n9yR4qPdvXNcprEbk+LBzF8+GpWOrBcmJXVJUJK3cDONGIbOjd6qv6bfc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR03MB11467
X-purgate-ID: tlsNG-720697/1797260021-F972E6C6-C4FC0F1A/0/0
X-purgate-type: clean
X-purgate-size: 1786
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aW9yZW1hcF9ub2NhY2hlKCkgcmV0dXJucyBOVUxMIG9uIGZhaWx1cmUsIG5vdCBhbiBFUlJfUFRS
LCBzbyB0aGUNCklTX0VSUigpIGNoZWNrcyBpbiBhcm1fc21tdV9kZXZpY2VfcHJvYmUoKSBuZXZl
ciB0cmlnZ2VyIGFuZCBwcm9iaW5nDQpjb250aW51ZXMgd2l0aCBhIE5VTEwgcmVnaXN0ZXIgYmFz
ZS4gQ2hlY2sgZm9yIE5VTEwgaW5zdGVhZC4NCg0KRml4ZXM6IDQ1MmRkYmUzNTkyYiAoInhlbi9h
cm06IHNtbXV2MzogQWRkIHN1cHBvcnQgZm9yIFNNTVV2MyBkcml2ZXIiKQ0KU2lnbmVkLW9mZi1i
eTogT2xla3NhbmRyIFR5c2hjaGVua28gPG9sZWtzYW5kcl90eXNoY2hlbmtvQGVwYW0uY29tPg0K
LS0tDQogeGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYXJtL3NtbXUtdjMuYyB8IDggKysrKy0tLS0N
CiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQ0KDQpkaWZm
IC0tZ2l0IGEveGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYXJtL3NtbXUtdjMuYyBiL3hlbi9kcml2
ZXJzL3Bhc3N0aHJvdWdoL2FybS9zbW11LXYzLmMNCmluZGV4IGM1YzhjOTAzNzUuLmViOGNlZDYz
NmYgMTAwNjQ0DQotLS0gYS94ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9hcm0vc21tdS12My5jDQor
KysgYi94ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9hcm0vc21tdS12My5jDQpAQCAtMjY0MywxNiAr
MjY0MywxNiBAQCBzdGF0aWMgaW50IF9faW5pdCBhcm1fc21tdV9kZXZpY2VfcHJvYmUoc3RydWN0
IHBsYXRmb3JtX2RldmljZSAqcGRldikNCiAJICogdGhlIFBNQ0cgcmVnaXN0ZXJzIHdoaWNoIGFy
ZSBvcHRpb25hbCBhbmQgY3VycmVudGx5IG5vdCBzdXBwb3J0ZWQuDQogCSAqLw0KIAlzbW11LT5i
YXNlID0gaW9yZW1hcF9ub2NhY2hlKGlvYWRkciwgQVJNX1NNTVVfUkVHX1NaKTsNCi0JaWYgKElT
X0VSUihzbW11LT5iYXNlKSkgew0KLQkJcmV0ID0gUFRSX0VSUihzbW11LT5iYXNlKTsNCisJaWYg
KCFzbW11LT5iYXNlKSB7DQorCQlyZXQgPSAtRU5PTUVNOw0KIAkJZ290byBvdXRfZnJlZV9zbW11
Ow0KIAl9DQogDQogCWlmIChpb3NpemUgPiBTWl82NEspIHsNCiAJCXNtbXUtPnBhZ2UxID0gaW9y
ZW1hcF9ub2NhY2hlKGlvYWRkciArIFNaXzY0SywNCiAJCQkJCSAgICAgICBBUk1fU01NVV9SRUdf
U1opOw0KLQkJaWYgKElTX0VSUihzbW11LT5wYWdlMSkpIHsNCi0JCQlyZXQgPSBQVFJfRVJSKHNt
bXUtPnBhZ2UxKTsNCisJCWlmICghc21tdS0+cGFnZTEpIHsNCisJCQlyZXQgPSAtRU5PTUVNOw0K
IAkJCWdvdG8gb3V0X2ZyZWU7DQogCQl9DQogCX0gZWxzZSB7DQotLSANCjIuMzQuMQ0K

