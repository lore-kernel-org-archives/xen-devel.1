Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1B6606A330
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 00:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=MSec5plS
Received: from list by lists.xenproject.org with outflank-mailman.1513383.1705031 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZGyh-0006P7-Aa; Fri, 04 Dec 2026 00:16:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513383.1705031; Fri, 04 Dec 2026 00:16:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZGyh-0006Ow-5N; Fri, 04 Dec 2026 00:16:43 +0000
Received: by outflank-mailman (input) for mailman id 1513383;
 Fri, 04 Dec 2026 00:16:42 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xZGyg-0006Oq-82
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 00:16:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZGyf-00GXDk-J8
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 01:16:41 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b12062d-e002-0a2a0a5209dd-0a2a450ab8dc-40
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 01:16:41 +0100
Received: from [40.107.162.143]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b120669-f2d2-0a2a450a0019-286ba28f8862-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 01:16:41 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by PAXPR03MB8167.eurprd03.prod.outlook.com
 (2603:10a6:102:2bb::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 00:16:38 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 00:16:38 +0000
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
 b=RRfjCuGO9YrCmbxDvuzEMxGl/PuNzglePLbV31WzL4B8nTm3PVo+EM3G7CoRLmXgoCJhi9mIS+8W7Q4szdNnwJ201sUttYykP8X07tanmR9uELajrWH0u6h8FWngY8Qig5tM7kqTCDXfRiMDxz16D4+mw+7rZGJ3s+/M4wEnC0ff8KsfUuJYy+CwCnehmblpLFBnIn9SZjoNrkFhYam0pcCI5u2X2nji1pqRLGV4RcVsI+GgK4QjmnTsaFOq3DGtqkRdTCk8qobUmbex+p3iakFM/lzuE8u1ZsEmljL+X2aZ+1SeTH1C3RkulZ0f+hvha+/AHnogjaySgQKgB44aPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z6wfbydeDRlvfjadw8GDtG/t8i/1xInqjgde9k25jOM=;
 b=aXCiuFzXDMBNoN4dEl98RP5SihnPVSV9zX7tFDZdvcbh9+UX13kYtoaYl/VBZoviTRxe4HrNYm6c8f0YRSmZPi8eqjFgEliqOnugL+zGdg9oLCcvYOalKouo3d4hjKbBl8TGF/4I6t/AZ6TAe7kj91qkM2KtAKFbQ3DL33JtdJD99FYPYDMalzYyGnWeT3x56qMRoCi9v2w+Kpxy045NoZga0NDJ4YhR99QfPUPGgX4khRkOm2iPwiX8rBvJfSumAERyzyDBSrGchW+JsqURrDhuUGVjELLAfLPzjzg4OHGurlxP9Ba8upHM3FwugAc+bWZ+RUWuzusNW3bqudvznA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z6wfbydeDRlvfjadw8GDtG/t8i/1xInqjgde9k25jOM=;
 b=MSec5plSsqR/cK5xzJvSj834QmxKi89X6yHQ9YUyKgHeOVcq+jVwk6A9dsBWSRsODY2mDe1Y9k+aDyRE5Y4ftCqo4RTeEM5sYHDkte6QMst5yfA+tMwEFb0rY275CosMhEoSyyreyivu1h8TBRbMW6F/Q8RT4vr4g5LG65oRtcl2Xu/TWhDEs0f061EWI0ZsLSH2cBwXLhMvjEYGdeaCFpRQB4AqsE/P7dk3nvlF7pyHfJkxmdrCyjJ9zsuXsXiK7FM9W3YVSx02g8Z9MocLEGTl3zP/QKGtZk6R9u9rEwxTe8sdem89Kl08UluBmZQP2cvxAfeQ2+IM2JtKxxmP0Q==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: vgic: ignore SGI bits in GICv2 pending-register
 writes
Thread-Topic: [PATCH] xen/arm: vgic: ignore SGI bits in GICv2 pending-register
 writes
Thread-Index: AQHdg4S6gSMZTPZMQkSFbZlQI85eZg==
Date: Fri, 4 Dec 2026 00:16:38 +0000
Message-ID: <20261204001627.193748-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|PAXPR03MB8167:EE_
x-ms-office365-filtering-correlation-id: 1a8deace-5c49-4a25-f3d5-08df519bdd70
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261026121527099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|38070700021|11063799006|261021121427099003|56012099006|10067099003|261009223027099003|18002099003|6133799003;
x-microsoft-antispam-message-info:
 lJ4jxm5u/bd73zvWnCa6DYfnj0hPIba+hKIw2TIcFU0yP47dHkTjkcMZIechd30RuCPkR8d/m9a7XXjrrezQDRkYRhcn/AB/4bEhIQPignUfXaZzJPRHmzC4fCWfSSDoR2oLw/GrvB4yXxEx6pZHayLz2uHIXSUV084hvKk98BRbs892oxeWSx5TUWiSX8fv1KND+WCtQs4rTQFkJuwjgieDERyvO/4NQpfdr0rcBqY40CFScqINNVT0rLauFD9BI1Vy3cO2Cw7uc+pvfHQF8PETW8x515DHmJQSlwUngpWZQQqFXPdbXecVOGETOQ5ueYKTxSKgnVeddfqxI6oQZwHeeJZw5+39O7zMvVwd0ratT5KDI3btrtKdj1fPncqf0QlqV/ZoGM8e3fR8RKsZByt/lKP3BDSaZ8JVBrzAoRG+1VFpRN72EPjc1ZUbddhrtPSSAXXi8gR8ILjX2ZeEPo10OgdV82kbKyeHC5RKErtf8sCAJMv+1hMgh3aOX966TVPlopv5yMwLuHswWNoqjlVrEZbeTiHy6bNdDvhOKh4Ugku/+P6GQu91dp64r8PrwDOTiqSTVks2zYD0f/irHf6zlwbXrqSYQrc9c79FIuzwt50B9h/ebaTXXMETDx71O43OjfOStwBNvU9Jv5VptdJRvt5og6XIneAboH9EXGt9b2yjiM6XWH15tgMChw8RIe/0gpFgj25M0dm21GmZPudRNKAlvMrlwV1XKwFF5sw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB3PR0302MB9208.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(38070700021)(11063799006)(261021121427099003)(56012099006)(10067099003)(261009223027099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bDE5NUVGNDNnWk5HWGgzbk91SjI0ZHE1MnFheGo0ZUxoQWZhbC9IYTRJcjNZ?=
 =?utf-8?B?YUdlb1cxd1FNSWQ1a1pwV2hvak5sTXFadlBrMUdhWFR2K1k1VEdINi9pdGxl?=
 =?utf-8?B?MXpTRHZZZWFMOEZvbHJHVlU3VWVxUmhWY2EwNkFCS0ZuQUdmS3FJTEZPSG1N?=
 =?utf-8?B?cERFdHpuWUNVMTkwWDBMZE1xVDI5VUpTR29xZldlbXZiTTh5Y0V0T0d0VENO?=
 =?utf-8?B?RVRUVjM1cmVsbDN1VzA4bnVhWC9JdUtYbDA0OU5FMTVYR25LTUU1ckVqaVJJ?=
 =?utf-8?B?WWNlOVNuZnlOVlV5cTFWSHVZdm95TGNyQmZmYTAyazBDRmd3cXRhS1I0WjEr?=
 =?utf-8?B?b2paTUtldGx4Umd2L3FkWjVJN2YzMzhPYWVBYyt4OUcvT1B1S3c2NElZZzFu?=
 =?utf-8?B?TVdyMHFhKy9zRGtoTjNvOVdja05vMGFhL2gvTlUvYW1HNkJIOFpVVHQveStM?=
 =?utf-8?B?VDVRb3RXV0JNUWZGZFM5SHViaUtMVzV6cnpWbzVRSlRIUkp0ME10TkpRZmoy?=
 =?utf-8?B?K2QrbW8rSExPWDMrOUttOC94OTRwdEtrSFZRdG9pSTNZeXNSNFM1ck91QTEx?=
 =?utf-8?B?bFBXZEFqMitrZ0RGb255Q0pqcmZyMXlRVHFtemJmaVhIVUsxVEJweHB3eFNU?=
 =?utf-8?B?cnI1ZHpoTU5ad2dCMms4ajZBY0Q3RU1jaitIbzNTT3VpZkk0SFlHTjZDMGFx?=
 =?utf-8?B?b01seFlPM1ZGWXhjclp2d0wrWDRURXAxd2lQRUIxSGRBLzBWUFUxVFVLZXQ2?=
 =?utf-8?B?MFV4NWdUVklXdi8vaGwvVnFvRDdEbzg0bEZwaWE5alZFa2c2KzczNElNZ1hN?=
 =?utf-8?B?M1JnQVM0WUJSajlMd002NXN3OGF2dElueTB3N3k5T3NNNitZUFFKbXF5a0c5?=
 =?utf-8?B?aS9SR0FVSjUwM0t2cFAxdW1mampPTHdvajNuNVk0V1g5NUFoNEZvUVZBTGlM?=
 =?utf-8?B?Uy9wMFEwR3d3dm83ZFFmMFNFQVBrbFJqZWR4UGFFREtWQ2RUY0s4N1JJS0xC?=
 =?utf-8?B?cjNPSkMrM3ZhamFzZjgrME9wNE5LWHQ1ZnlxNFJvM084QzExTDkxQThvRTVR?=
 =?utf-8?B?S21UTnVCL3lhblk3TGg1dlVFMlRkYlhjUHJDUlBXNmFJeWZWZDJibm43OWpa?=
 =?utf-8?B?QlM2YzJmQ25nZk5VRzk1ZHhHTWI3OE85bnRENGFFMUxBSVRkQmJOOFRaSU1T?=
 =?utf-8?B?NC9SWU1WRGRwd0xSeU5HSG0xRjIxWWFQSWUxdUpKaUQvM3lVWjJKUTJad1dl?=
 =?utf-8?B?dmtMUUZxdmVtV0psdXByNzk4SFVFN0tmOEZLdXlHczRpbndMU0IrNHBYMlFa?=
 =?utf-8?B?NlNVYUJKQUxvM2JQQkF4UjNXSDEveW1vNFdZcy9VQkE1TnkxUTZvR2k3U3pt?=
 =?utf-8?B?c2JkVE1sdXU4NXNqaWNNdVBMZEtqVy9nMTcyV0Y3Q3JZWFJHcmxxRVRrL2ph?=
 =?utf-8?B?TUpZelZmSERKNm9XZm5GaDk1WGxmSWltOTcxZGxiblVlSXlHRFltekdBMUxq?=
 =?utf-8?B?SjFvYWJSbnRlU2ZjZ29NT3E1Y1pETzM3amNJTVhVRXFOMExEZ2twa3hSNDNx?=
 =?utf-8?B?M3V0ZTVwUmlpcTFKMlA2WGs2OGJOZFBMNFZvZ0ZNTVFiU1owaTQwTVU5VkdD?=
 =?utf-8?B?cnRlRk42N3E1eFh4bE9VUVlBTTVLTG56SVZSbUZaUHUwNXVJLy9mdkh2MGNx?=
 =?utf-8?B?czNmQVB1Q3VjWjBlYk84SlBIRkN0UitOVnZkZWxmZGZ4bnByaUdQaFFsaDR1?=
 =?utf-8?B?NjlXaFBzOHRJaVFUQk91andNNlQwU0tjKzBWekFKaEswczJsZUwvcE5HZytl?=
 =?utf-8?B?LzYzNWk5bG5MR3hUUnVLREoyMzN3bEEzd050VTBaMjZmZWhLQkszcGFoZTJj?=
 =?utf-8?B?UUpiQjFuWkZ2S1IxRnB2Yit0anNENC9jNTFOM1pNSFNmeVUxUDJXZUZkSmR1?=
 =?utf-8?B?MjMzWlNEQWhGZ3ZUU2lLVnI1UkdBS1RHSGV6amo1NmJDMUd4UTkwVkpLRnIw?=
 =?utf-8?B?S3E4clRrL1BRdmlyd3ZVWWFqZ3NrOFdhZ2thdk1IMml1b2F1MjlQeHBmNDU3?=
 =?utf-8?B?clJFQXVQK2hmRXBtTjUzRTdRN1hrTWtIdk50VFV0T3kyc1EvZkZlRmMwaTB1?=
 =?utf-8?B?TTNoYzA1eDRWS0dxaG56dnc5TzAybUd5ckQ3T1Fqb1FVWE1KK1pjQ2NBTDV3?=
 =?utf-8?B?SVVaaFlaajY1QkwvRTNJcWc5SnlnNUZLQTNPNzNmNlJ5Rm9Ta2srdXI3UEgz?=
 =?utf-8?B?aU42dEpSazROZ09Pek90R1NMSkY0bTRpK3R4ZlB5cUg0MGlrZE53clp1N2RN?=
 =?utf-8?Q?M53RK9te0ghPeXXlgh?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a8deace-5c49-4a25-f3d5-08df519bdd70
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 00:16:38.6601
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FrrWR2nX3p4ABIv2jII4AvuZNg+4yv9hH/fxJfYk6Jb6ur37W3/WHCuXfiz6cJV7jixNLHu8gAACX+vlReFa8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR03MB8167
X-purgate-ID: tlsNG-4011c0/1796343401-508CDCFC-C43A63AC/0/0
X-purgate-type: clean
X-purgate-size: 2964
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

R0lDdjIgdHJhY2tzIHBlbmRpbmcgU0dJcyBwZXIgc2VuZGVyLiBBcm0gSUhJIDAwNDhCLmIgc2Vj
dGlvbnMgNC4zLjcNCmFuZCA0LjMuOCAoc2VlIGFsc28gc2VjdGlvbiAyLjMuOCkgc3BlY2lmeSB0
aGF0IHdyaXRlcyB0byB0aGUgU0dJIGJpdHMNCmluIEdJQ0RfSVNQRU5EUjAgYW5kIEdJQ0RfSUNQ
RU5EUjAgYXJlIGlnbm9yZWQuDQoNClVwZGF0aW5nIGlycS0+cGVuZGluZ19sYXRjaCB0aGVyZSBs
ZWF2ZXMgaXQgaW5jb25zaXN0ZW50IHdpdGggdGhlIFNHSQ0Kc291cmNlIG1hc2s6IHNldHRpbmcg
YW4gU0dJIGJpdCBpbiBHSUNEX0lTUEVORFIwIHF1ZXVlcyB0aGUgU0dJIHdpdGgNCmlycS0+c291
cmNlID09IDAsIHRyaWdnZXJpbmcgQlVHX09OKCFzcmMpIGluIHZnaWNfdjJfcG9wdWxhdGVfbHIo
KSBhbmQNCmNyYXNoaW5nIHRoZSBoeXBlcnZpc29yLCB3aGlsZSBjbGVhcmluZyBhbiBTR0kgYml0
IGluIEdJQ0RfSUNQRU5EUjANCmRyb3BzIHBlbmRpbmdfbGF0Y2ggd2hpbGUgbGVhdmluZyBpcnEt
PnNvdXJjZSBub24temVyby4NCg0KTWFzayB0aGUgU0dJIGJpdHMgb2YgdGhlIGZpcnN0IHJlZ2lz
dGVyIGJlZm9yZSB1cGRhdGluZyBwZW5kaW5nIHN0YXRlLg0KUFBJIGJpdHMgaW4gdGhlIHNhbWUg
YWNjZXNzIGFuZCBTUEkgYWNjZXNzZXMgcmV0YWluIHRoZWlyIGJlaGF2aW91ci4NCg0KRml4ZXM6
IDRmZWFmODhkMzJiOCAoIkFSTTogbmV3IFZHSUM6IEFkZCBQRU5ESU5HIHJlZ2lzdGVycyBoYW5k
bGVycyIpDQpBc3Npc3RlZC1ieTogQ29kZXg6Z3B0LTYuMi1hc3RyYQ0KU2lnbmVkLW9mZi1ieTog
TXlrb2xhIEt2YWNoIDxteWtvbGFfa3ZhY2hAZXBhbS5jb20+DQotLS0NCiB4ZW4vYXJjaC9hcm0v
dmdpYy92Z2ljLW1taW8uYyB8IDE0ICsrKysrKysrKysrKysrDQogMSBmaWxlIGNoYW5nZWQsIDE0
IGluc2VydGlvbnMoKykNCg0KZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS92Z2ljL3ZnaWMtbW1p
by5jIGIveGVuL2FyY2gvYXJtL3ZnaWMvdmdpYy1tbWlvLmMNCmluZGV4IGQyYmNiMzJjZDcuLjg2
NjU4YTVlNzcgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vdmdpYy92Z2ljLW1taW8uYw0KKysr
IGIveGVuL2FyY2gvYXJtL3ZnaWMvdmdpYy1tbWlvLmMNCkBAIC0xODUsNiArMTg1LDEzIEBAIHZv
aWQgdmdpY19tbWlvX3dyaXRlX3NwZW5kaW5nKHN0cnVjdCB2Y3B1ICp2Y3B1LA0KICAgICB1bnNp
Z25lZCBsb25nIGZsYWdzOw0KICAgICBpcnFfZGVzY190ICpkZXNjOw0KIA0KKyAgICAvKg0KKyAg
ICAgKiBJbiBHSUN2Miwgd3JpdGVzIHRvIFNHSSBiaXRzIGluIEdJQ0RfSVNQRU5EUjAgYXJlIGln
bm9yZWQgKEFybSBJSEkNCisgICAgICogMDA0OEIuYiwgNC4zLjcpOyB1c2UgR0lDRF9TR0lSIG9y
IEdJQ0RfU1BFTkRTR0lSbiBpbnN0ZWFkLg0KKyAgICAgKi8NCisgICAgaWYgKCAhaW50aWQgJiYg
dmNwdS0+ZG9tYWluLT5hcmNoLnZnaWMudmVyc2lvbiA9PSBHSUNfVjIgKQ0KKyAgICAgICAgdmFs
ICY9IH5HRU5NQVNLKFZHSUNfTlJfU0dJUyAtIDEsIDApOw0KKw0KICAgICBmb3JfZWFjaF9zZXRf
Yml0ICggaSwgdmFsICkNCiAgICAgew0KICAgICAgICAgc3RydWN0IHZnaWNfaXJxICppcnEgPSB2
Z2ljX2dldF9pcnEodmNwdS0+ZG9tYWluLCB2Y3B1LCBpbnRpZCArIGkpOw0KQEAgLTIzMiw2ICsy
MzksMTMgQEAgdm9pZCB2Z2ljX21taW9fd3JpdGVfY3BlbmRpbmcoc3RydWN0IHZjcHUgKnZjcHUs
DQogICAgIHVuc2lnbmVkIGxvbmcgZmxhZ3M7DQogICAgIGlycV9kZXNjX3QgKmRlc2M7DQogDQor
ICAgIC8qDQorICAgICAqIEluIEdJQ3YyLCB3cml0ZXMgdG8gU0dJIGJpdHMgaW4gR0lDRF9JQ1BF
TkRSMCBhcmUgaWdub3JlZCAoQXJtIElISQ0KKyAgICAgKiAwMDQ4Qi5iLCA0LjMuOCk7IHVzZSBH
SUNEX0NQRU5EU0dJUm4gaW5zdGVhZC4NCisgICAgICovDQorICAgIGlmICggIWludGlkICYmIHZj
cHUtPmRvbWFpbi0+YXJjaC52Z2ljLnZlcnNpb24gPT0gR0lDX1YyICkNCisgICAgICAgIHZhbCAm
PSB+R0VOTUFTSyhWR0lDX05SX1NHSVMgLSAxLCAwKTsNCisNCiAgICAgZm9yX2VhY2hfc2V0X2Jp
dCAoIGksIHZhbCApDQogICAgIHsNCiAgICAgICAgIHN0cnVjdCB2Z2ljX2lycSAqaXJxID0gdmdp
Y19nZXRfaXJxKHZjcHUtPmRvbWFpbiwgdmNwdSwgaW50aWQgKyBpKTsNCi0tIA0KMi41My4wDQo=

