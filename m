Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEAD606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=O1Qlc4ma
Received: from list by lists.xenproject.org with outflank-mailman.1546356.1721299 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgIlx-0002qi-Re; Wed, 23 Dec 2026 09:36:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546356.1721299; Wed, 23 Dec 2026 09:36:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgIlx-0002qb-Or; Wed, 23 Dec 2026 09:36:37 +0000
Received: by outflank-mailman (input) for mailman id 1546356;
 Wed, 23 Dec 2026 09:36:36 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xgIlw-0002qV-Bd
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:36:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgIlv-00Fis0-Oe
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:36:35 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2b9610-e002-0a2a0a5209dd-0a2a450ad5a6-36
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:36:35 +0100
Received: from [52.101.69.75]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2b9623-f2d2-0a2a450a0019-3465454b7fdb-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:36:35 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by DBBPR03MB7148.eurprd03.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 09:36:33 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 09:36:33 +0000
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
 b=KIno7vJ9mFUYTQay4rFH5CjQmJS1t7QFcZ4LFg7jX5kQdGFGF4hnoYMf66yK9xH48CNqhecvO+VnEZmB3iLrCEfPwh16J4Mfy5zo+QfKyaAlaz+B7XCEUS8k0Wf5TH0KzXHwvB7yokvq5yUtLHQ3mIRmj/iBLoGpwLp7O53wzc30URtzgQGWIMBQ1JsfOEV6HgjCOOO8iWn3v+z/4k0PEmaRAJG0V39Ya/NHF4zS8RO0p8mZieBjHgbw9tCxlRtM13qv8JgAlgLFx3NeeFafGaKUF8dVJB7WaWKeUI2ae0VcurPBwz3hf0K4A5OIpjq7ZXKTBmLSctGS4vt0cbC6KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fUDIg5sODyka/DQgJjTAL79INdIO23kobeU25mRx6oE=;
 b=ojyB0FPKlso1Eu51pDrwPPKCPv8/5m3N+lPPG71orsY6rm+cvY2sxD33gQu9DBRew6cc6d8BxCewiq7lgqtNwfaWvHkNQoRkEqeRU9CR+0GJpPHBLa+W2Xx4FteDCMIZRhvBX0d2mJO4lu7t0ocLCYOCOkeNTj6M4xjxi6WNtH0lXZV/51IdMB3hqt63DfcwIw6ORbu+BzyMsObY6bhXUXrJ7mHbKcg+4n4yARPTWlh0V7vTxoYxZY3V+KPGtyE28FP3f6slMaZYZjkhe+IV+glgKlClsFWP+raTtF4LNIrE37SO365DvjL/kK9jJOdqfOc+0lvQ635zp8L5Qkvs5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fUDIg5sODyka/DQgJjTAL79INdIO23kobeU25mRx6oE=;
 b=O1Qlc4maqQ/k7iC9zNI5VweHj5tCFubpv2115BQqA7qp/Xq8og8paMUEcAfigfjXR8CmShkKz6BrG4awlsTvmExdfy5jCQ5wd25KgQUulJwcdhUXESh5FczwOv36ZiekRgS19X+fdC2h5K+PCzCCjM49yfBgCgUPt6L+skUIK+ap7eOd6smXoVMnORbsuHx8RA28MGSBDqCYzqFTHzZWlrvvnnNdNWyWzTj6ZjIUsCcfNhF+gdGwYOSz0CLfsT930f3qzeg9MtbwU/qwYgQhj9lvPf3lCyRvuXIo2RrVAKzNKACdvDNuWe6PBwvZjdPhRgxZHB9wDDEMvlVIvjuSMw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, "ayan.kumar.halder | Guest"
	<ayan.kumar.halder@amd.com>
Subject: [PATCH] xen/arm: Run self-tests only at boot
Thread-Topic: [PATCH] xen/arm: Run self-tests only at boot
Thread-Index: AQHdksEYYVG7TolrukaDr0HMUkHLGw==
Date: Wed, 23 Dec 2026 09:36:33 +0000
Message-ID: <20261223093626.455459-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|DBBPR03MB7148:EE_
x-ms-publictraffictype: Email
client-request-id: 5e658f24-cb99-49f8-a657-75e0f1c64b7b
request-id: c265ab9b-e531-467b-a8ff-08df60d83b77
x-ms-office365-filtering-correlation-id: c265ab9b-e531-467b-a8ff-08df60d83b77
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|38070700021|261022075727099003|10067099003|261102123227099003|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 /jMr62771aNGxABvBN037884Yrj9ssfXvpeJoLPR1h1cGUghGOT5II5jc3+kHKLgH6pBTeQ6xkI7F4se4x/pW+0mqo+k/sWtnF5mD3gCsGh7unl8NJZmdhvxVaGoOZ2jYgpEZzTxAIq66u2s2mNUE4mKGCLomFLbWAOwIHnTnxbSGJIv4JUHoV/7gIZS4nACDsw63FW5v1xmRY/kB59y6dv8UoLCOCt93BiRppUbOGyt+DgCWjwaDUem/snQnaZzez0l83WA9/ufMEpPjLSxs57su63IJhd4VVUBB0uQ1K9uIYcTKmNhGrZr3HhzB5jn7OlsQY0E6cd7R+w7/U874NJd75FCGXb6RzkQ5/ojsFJqvYEPvrdubY0691ScYQOaiHOZOErwGskWSR9twltcTNmXULAfaWDQcrq2BsubtvEjqgjARgHQqT4C2wUCOhZ0RzjJjddQn/hUAsP8eAQBRPNPWJmK4zBoyJx53DS+co4YPMrPHXMWY7zyJJ6ke5L4nMoXfzgWO8BDb4DRBlDBxYVPwqxrS4CksBd8K3EsF0g+iU7iB9jmcozfA84yrClXW1v+yOKbnfZ2nDgSEwQx7Mjkl0bQSR5QAyqmweztQxqEMscAVwuihYRXk6vZ2We89kDDhpNBcb/uXYkiiAR+tuxCWTnonJcDIRvjCaSst96AEV7LAsKp+oS0/CPX43tzNp0lCcZFVcxOQrMBZw4+527LCZcHjC6B6ExgS0KYLUU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(38070700021)(261022075727099003)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YWxNM09oL1ZiSHhzTWVmNnJCdHZTZUw1ZG1DcjZNUDFDYnE0Z0xHUUZGdytI?=
 =?utf-8?B?NE5nY2pHYWpVTklMMjlONG03ZU9sOXBuQXp0NlhMNVlWR0FJdUt5SVlXU3Qw?=
 =?utf-8?B?RExVOUxmWEU3eTJyTlVYTEJNSUpPclhOVCtiQ1p1bkNMcGc5VEQxSTFUWEN1?=
 =?utf-8?B?cHdOSFVHVE1NS01LazhlSmR2QVcvZk5uQkxLSzErRVp5SEtHMEFVbUF4M0Rs?=
 =?utf-8?B?M1RWbWlzUEtCeiszZ0g5b095c0QwTnpuWDRvUVlGQWhPT0U1dEJGN1lISXY1?=
 =?utf-8?B?YVl5VVdYenNIR3dsSnJxeUlRbDlTWWxpZU04NXBVck9zcXlvMk95RndrNnZt?=
 =?utf-8?B?YXRiV29nTU90U0Jmb2Z4VWNKc3BxNUZZd1JtTnJLT2t6RTFGQ1NjYW16N0tp?=
 =?utf-8?B?TGp6WEozRXNydHhPMWhmVnJpYmE4WUhVMmV0UFh5NWpqVWV5Q0RhejZHMnA4?=
 =?utf-8?B?aUhUbnpGSmxTUVp3NkxUOFFUcU1WT043OHY4c0JxeW9uRVVNc0NFSnByN2Nz?=
 =?utf-8?B?amZ4YkJnWWxERVNmc3hyYll0NzhhQmROa0RTaGppdnM0VDdUU2t4WUsyczJB?=
 =?utf-8?B?Rk9hdHZTNFFHalJvYjlpN1pGR0RHQUR5Nkh1ZkFoSHRKT0RkeE01L2tDYmUy?=
 =?utf-8?B?YlEwaWc2Wm51RElSU1JHazVoZkw3b05tM3U5dWliSDBvajhWY1U1K0NQQXVo?=
 =?utf-8?B?OERqbEgxM0s2TUNodnNkWmZXS2xOUFN6REpNVG55MGZlK2N1QU5NZzNLaEtS?=
 =?utf-8?B?QVN2dzQwYlR5NHpRQjRTc3F3eUJsZlJ1cjVWWTZKYjBGU1BGUWVOMWpjN2I4?=
 =?utf-8?B?SDErdnd5R3B2dHl4aHVmQTRmK2FvSFVlc1ZYSmtEdXZNTXlONWg0ckJRZUdv?=
 =?utf-8?B?VUF5clduMUZFWHpVRVZYcFBRcnR3WFVxdXBpTXJJWEMyWXQ4eVgzOXFqbmho?=
 =?utf-8?B?TlBIYld1OVJFaGJNMitOQXJxTGZyUHlEVUJJK0RqZFJpc3R3d04wZkI1ency?=
 =?utf-8?B?NHhueldtZERRRlF1bG9EZEpFK1V0dFhTeFd5YUUyWDdHSGpvNHUwaVhIMWxS?=
 =?utf-8?B?ZnZpZWFIUDNWSEpybTZFSm8wakllQlZIblZ0a00zaVo3UEhEUHQwdkhMMncx?=
 =?utf-8?B?bVBMejh4cGxNNXBaZWQ2RnVMYmxqVllmcmRBazBFK3hFL1dpbldyQXl5aXJT?=
 =?utf-8?B?Sk1VcWg3K0dicE1oYnl1a2VHRHhNa0NIMzQ1YUtjd010LzV3Z3Z2M1E4Tjlr?=
 =?utf-8?B?UjRua2ZwaXVNTjE3L1dPUUxmQlJ4czh5bHBnMUJIOVZWRUppTHdjcGprOGdN?=
 =?utf-8?B?Skl1bFdLRzFua0xOK1VPbVZFbDlPd1pkL3FEeE5rUVN4MUgxK1V4VUdZY1cw?=
 =?utf-8?B?dlZSZE9kVXFkaUM2a2VxRTF5SFBzaUFhd0cvMStINk1qSng2UHRaTU5ZM3Rj?=
 =?utf-8?B?VTF4MElINTZVSFB0emthK1BIMms1b2NHbm44aUl1R3VWWjFmUTY3ZHB4N0NQ?=
 =?utf-8?B?dTJEblgvaE9KOHhpdmp1Vlh5cXo0ektGd25DN0c4Wk9zM1daVUpUYnZhdnpT?=
 =?utf-8?B?YVQ5d2t2MDVDWk5XWVdNeXIxdkdlL1RGeEwvUWhZZXIya3J0WitDRVJPcTBG?=
 =?utf-8?B?SDAzd3pwNHRGeHAzTFFKcmxDeUx3amJYY0lDUWRpZi9OaU5WbndZMEtTSysw?=
 =?utf-8?B?YUEwRDhxM0hXd2EzNUxydTd3U0JXaXBXK1RxRFFUK1FHeHRINndNenNHaWdX?=
 =?utf-8?B?c0Q1djJDb1I5aXp0c1NuNXVIejhGS1lHS1VZdDZSM2NvU3RDaW00cHBFZnND?=
 =?utf-8?B?bjM4UXdZck1OWFNVY1QxZWtITnNKbmxFZkhiSDBvTGJ5QTlSZE03R0RYM2Jk?=
 =?utf-8?B?RklFYnFBVmxSZDZ6OXdyTmFIOXJsU2xNSC9hN3lIR1g4R3dDaTc0SExERTMw?=
 =?utf-8?B?K043dXRkZ3B6dmFLK0tjOHFnVzdRZjV0NzFrL1g3ZXF3VG5rQlBJQkZvUGZq?=
 =?utf-8?B?Ti82VGplTUFTSzluemtsM0trV2owWlBFWWhFSTRkdlovdS9vZUt4UFE4eHRl?=
 =?utf-8?B?dmNJdVkzMG5QdXZueUR2d1FzOGlOY2lRUisxVFMrS2I0TmFvZnYrYmFobnNM?=
 =?utf-8?B?N1ZBNkY2a1dWeFF2M1ppOTFJWkg5Ukx6aXRBMFkxODRDRkVGT1RoY3RXOU1t?=
 =?utf-8?B?VWwyRkdLSGN1MzNSQXYrVlJVT01SVFVVQVNvNVEvV29iNjJNTXRub1Z2MHBp?=
 =?utf-8?B?dU9YbnhaczEvSlo1bkh0REpDVENrMXdNRjIzZTZrOVpuclg4akd2b003eDdy?=
 =?utf-8?B?S00xRDBwSWhIWE8rRnVCMTM0cXhWaU53Yi9rRXF1bnZ2L2FiN0dSUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c265ab9b-e531-467b-a8ff-08df60d83b77
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 09:36:33.6597
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hn65wR095e/fhE/1Bxka6WO5Ghpi37FuBrU+tTOd0NTK8mMczPHmkNCqXgAdnzPDRVRYDKiqTVM123eJ8vVGyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR03MB7148
X-purgate-ID: tlsNG-4011c0/1798018595-4AEDACFC-E925344A/0/0
X-purgate-type: clean
X-purgate-size: 2382
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WGVuIGNhbGxzIHN0YXJ0X3NlY29uZGFyeSgpIGF0IGJvb3QgYW5kIHdoZW4gQ1BVIGhvdHBsdWcg
YnJpbmdzIGEgQ1BVDQpiYWNrIG9ubGluZS4gWGVuIGFsc28gdGFrZXMgc2Vjb25kYXJ5IENQVXMg
b2ZmbGluZSBkdXJpbmcgc3VzcGVuZCBhbmQNCmNhbGxzIHN0YXJ0X3NlY29uZGFyeSgpIGFnYWlu
IHRvIGJyaW5nIHRoZW0gYmFjayBvbiByZXN1bWUuDQoNCldpdGggQ09ORklHX0JPT1RfU0VMRlRF
U1Q9eSwgc3RhcnRfc2Vjb25kYXJ5KCkgYWx3YXlzIGNhbGxzDQpkb19pbml0X2Jvb3R0ZXN0cygp
LiBYZW4gZnJlZXMgdGhlIHRlc3QgdGFibGUgaW4gLmluaXQuZGF0YSBhbmQgdGhlDQp0ZXN0IGNv
ZGUgaW4gLmluaXQudGV4dCBhZnRlciBib290LiBSZWFkaW5nIHRoZSB0YWJsZSBsYXRlciBjYW4g
Y3Jhc2gNClhlbiBldmVuIHdpdGhvdXQgJ2dpYy10ZXN0JyBvbiB0aGUgY29tbWFuZCBsaW5lLiBY
ZW4gcmVhZHMgdGhlIHRhYmxlDQpiZWZvcmUgdGhlIEdJQyB0ZXN0IGNhbiBjaGVjayB0aGlzIG9w
dGlvbi4NCg0KUnVuIHRoZSBzZWxmLXRlc3RzIG9uIHNlY29uZGFyeSBDUFVzIG9ubHkgd2hpbGUg
WGVuIGlzIGJvb3RpbmcuDQoNCkZpeGVzOiAyNGJkMTkwY2Q5OTQgKCJ4ZW4vYXJtOiBnaWM6IEFk
ZCBHSUMgU0dJIGJvb3Qvc2VsZiB0ZXN0cyBpbiBYZW4iKQ0KU2lnbmVkLW9mZi1ieTogTXlrb2xh
IEt2YWNoIDxteWtvbGFfa3ZhY2hAZXBhbS5jb20+DQotLS0NClRoZSBHSUMgY2FuIGxvc2Ugc3Rh
dGUgZHVyaW5nIHN1c3BlbmQuIFNob3VsZCB3ZSB0ZXN0IFNHSSBkZWxpdmVyeQ0KYWdhaW4gYWZ0
ZXIgcmVzdW1lPw0KDQpJZiBhIENQVSBmYWlscyB0byBzdGFydCBhdCBib290LCBzaG91bGQgd2Ug
dGVzdCBpdCB0aGUgZmlyc3QgdGltZQ0KaXQgY29tZXMgb25saW5lPw0KDQpJJ2QgaGFuZGxlIHRo
ZXNlIGNoZWNrcyBpbiBhIHNlcGFyYXRlIHBhdGNoLiBUaGUgY3VycmVudCBTR0kgdGVzdA0KdXNl
cyBpbml0IG1lbW9yeSBhbmQgYXNzdW1lcyBlYWNoIENQVSBydW5zIGl0IG9uY2UuIENQVTAgcmVz
dW1lcw0KdGhyb3VnaCBoeXBfcmVzdW1lKCkgYW5kIHNraXBzIHN0YXJ0X3NlY29uZGFyeSgpLg0K
LS0tDQogeGVuL2FyY2gvYXJtL3NtcGJvb3QuYyB8IDQgKysrLQ0KIDEgZmlsZSBjaGFuZ2VkLCAz
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCg0KZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2Fy
bS9zbXBib290LmMgYi94ZW4vYXJjaC9hcm0vc21wYm9vdC5jDQppbmRleCA5M2UzMjQ1YWU0YzQu
LjdkYThlZmJkMDIyMSAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS9zbXBib290LmMNCisrKyBi
L3hlbi9hcmNoL2FybS9zbXBib290LmMNCkBAIC00NzcsNyArNDc3LDkgQEAgdm9pZCBhc21saW5r
YWdlIG5vcmV0dXJuIHN0YXJ0X3NlY29uZGFyeSh2b2lkKQ0KIA0KICAgICBwcmludGsoWEVOTE9H
X0RFQlVHICJDUFUgJXUgYm9vdGVkLlxuIiwgc21wX3Byb2Nlc3Nvcl9pZCgpKTsNCiANCi0gICAg
ZG9faW5pdF9ib290dGVzdHMoKTsNCisgICAgLyogWGVuIGZyZWVzIHRoZSBzZWxmLXRlc3RzIGFu
ZCB0aGVpciB0YWJsZSBhZnRlciBib290LiAqLw0KKyAgICBpZiAoIHN5c3RlbV9zdGF0ZSA8IFNZ
U19TVEFURV9hY3RpdmUgKQ0KKyAgICAgICAgZG9faW5pdF9ib290dGVzdHMoKTsNCiANCiAgICAg
c3RhcnR1cF9jcHVfaWRsZV9sb29wKCk7DQogfQ0KDQpiYXNlLWNvbW1pdDogN2E1MDJjZGEzNmZh
YzVlNTk0OWViYTJhOTBhY2QzMDczZGZhYjQ2YQ==

