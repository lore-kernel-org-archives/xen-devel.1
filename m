Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C00606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=QL6rGKmO
Received: from list by lists.xenproject.org with outflank-mailman.1522735.1709801 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbjwH-0003t2-GL; Thu, 10 Dec 2026 19:36:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522735.1709801; Thu, 10 Dec 2026 19:36:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbjwH-0003sv-DQ; Thu, 10 Dec 2026 19:36:25 +0000
Received: by outflank-mailman (input) for mailman id 1522735;
 Thu, 10 Dec 2026 19:36:24 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbjwF-0003so-U7
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 19:36:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbjwF-004L84-AM
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 20:36:23 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1aff2f-8faa-0a2a0a5109dd-0a2a450cd1f8-20
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 20:36:23 +0100
Received: from [40.107.159.120]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1aff36-f479-0a2a450c0019-286b9f78caef-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 20:36:23 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by DU4PR03MB11486.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 19:36:20 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:36:20 +0000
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
 b=OTK7cZc/KIT0bEW7m/gkE4o0nyIHTp+Bgq8Kjg5k8zQtNFZkaJJryTVrZefNXEQqg34MlgI2Umh3qTLyHYDg40YBXfz7LeH9WaO/ytr9ZJBE0g24ZUllaUEZ8C+CX1odtzVbqjJ+1BTq2enfw9jQCOrbofpqH9+bctUh1dvDgog+M7FvVtklvJrm3d6nOqMPqEO2DF/QB4kVTQUYoX6059ujE0xAbnCYUUA0Kjw0z2cRILKqj0PP94Z/gnYZeTQYMs3l46k0f6ofgat1vLIjyM88X8esd42d7TnXgfg33uso61Zh5TkWxrsVqP2c5X4TQ8BgyViO/GgvEe+z1Rr3lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6CX7774Xoz0PKlfDsm382osC90TV5lo3zD6cl0Yx9yI=;
 b=KlHSXrrY66ohV0I0+2XhfDtpXWBj27m6iATTw5Gfx353nQSVH+4uohFY/chDq/6j3ca7k492G5A33ExCqBFM8/sR/njG4PDFhyHbHJHOjlKlfmUfEwvB0r4j5Gje99BZ+tgP+uHcjhyxoPHnnQSCGtUvvQZsXaeHVWdmQWWYeghb2xO+dx6mR7vEPzlBiW3Efs8EI/QTp73YDlYlK3hJjyOOkem1MQLxFNKEbLPNSf7eRWXEgqpLkc+C/mLjUdlEbXJNnOnPRiTROjTxaDIrFPaFsuHwjfru5+eJ1Nh5GpEwccZZBJr+ekodi4h2+quGnqFjK94FpcKa8yKs6VfaYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6CX7774Xoz0PKlfDsm382osC90TV5lo3zD6cl0Yx9yI=;
 b=QL6rGKmO4sx+59suWPTxVu3W/+aXqZHnj1mh0UvObqYxzrFM/EUQoQLW3vteh9HNdqYbNLRg6SgFtnxbgHvnUSR5qdt7kYO2TITrngH8ThzrV/IYTyQk34dPQcukcMGAH/iJkBeWlHblQa0F8UWSSiRk2XCfF7EeLJJUE7ZZlfkjwgSRuxLFfiUAMmscX1jL7W5UPkAtiHL3cQQaFPxxWOvl2irotZy7tk4IPI1bs3eqZBuy/cQRu2v3RQl4DPEktWmpW9CX8PmgU75LLNp4dYYPjpwfnVvWxCxpYGOozC/tcnDz4zQoHoC6Hal4wv1uY6DrC338sauPiZ2NNlb0Tg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: its: avoid truncating BASER table sizes
Thread-Topic: [PATCH] xen/arm: its: avoid truncating BASER table sizes
Thread-Index: AQHdiN270QWn4FPt7kqs2BGStgN1ZA==
Date: Thu, 10 Dec 2026 19:36:20 +0000
Message-ID: <20261210193613.410986-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|DU4PR03MB11486:EE_
x-ms-publictraffictype: Email
client-request-id: d191be9d-0cf4-4272-bf96-9f439a0c92b9
request-id: 2868f801-28a6-4f58-01a9-08df56f4de02
x-ms-office365-filtering-correlation-id: 2868f801-28a6-4f58-01a9-08df56f4de02
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|38070700021|261021121427099003|261021123027099003|261009223027099003|261022075727099003|10067099003|261102123227099003|261026121527099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 w7WSenZA9PBQI08YkYyACGnVeCCvB5NiuiBhoD2QVuKklAX8LU5h/7ldse9FFgSpqxMkXsE4IR0Jsehc6dj/6ydK+e8onZaOjOJb2sVCFlFRwhrnvq7lPoL1n0p6vAuVts0xfmlEktUDZeRVV6/cpZy6niphNHzL4+c5h5b3wIoBY9nOyhTcQ8QXnERB2EHQZvjA8dBl9VyXXpDerqC2Ll9h1Qpp6uJFsVZn8ZGN6SxbEb0SnYd2TAk9tTc8bVSc35Tdcfg5skYjEcj3uAQiAKOcturVtJub3ZN+I+p3jTAG8Mt2nkJD9zXNrkMV9wkb5w4dJv7v4VbZ1hZFW4V8md24vG9Tg3a30DT/499gUXxDqK6JH8YxEOFsngV9otLlf7e2xp17wIjpzP72CQa+ghQxYKzC+agSqBkcSb+/5MsBO24ej0zDIHcA9HeHBsOUZ019f/++GK3oqQbibqtYN2zsuElua7dI/IR1ajsWniC+k+/t8laqmEKogeSTOHQbYN7l755HULFdyv/qDkYBRJJh/uPaTrZcXtJzrjMlTpr54JczAoNrruwDpHhNH0m9qaXQW7nzk39JDEXZZGcAwcMBct7Cv9SrNxdmuTNm9gI2qECTCNbjnjCw5JBnAE/29JVDj4egdf66HHku8vFYuKKss9H2RfIm8gcKvriRYmRYnNBPLA8050E5yDGZj+/1D1zRhdi9jkUWfWKjo6OtLKxEFP6F2jzDCJfc+abnFqc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(38070700021)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(10067099003)(261102123227099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?STBwQVJIOEZkTEIyTUpnLzd5MWJtN3E5MTdjcE1FbDZUTDAvaEdyYjg2MFdj?=
 =?utf-8?B?RTJyVXZ0dGxQcDhDd0N1VFVKVXNtNm1NT0hZZXg4Q1VwbUFaV0wvTFp5Wk92?=
 =?utf-8?B?RDQ0eTVqOHVwVjFTNGZEcnBiY2lsUWpGaU1yM3V3cWFFRlI3OTg1eXIwVm92?=
 =?utf-8?B?OWxmN3dubkNZY0Q4am5sUk1nTzdzbWY4cEFQT3EvbmlIaXJ4djY1aFhjWkQz?=
 =?utf-8?B?RW9oSGlsZjNWN25IWjhLRW9IMGlvZnJXcW9hekhpdGRZV0FSRVQxYXRiMXBw?=
 =?utf-8?B?dlNYenJWeS9HQWprNFRVU3RPQ3JOb0lobUVaSTIySE80N21rYUovSTBZZlZB?=
 =?utf-8?B?d0ZWd0VweUtWMDl2UktxcjhzTXkwaVlZOVdoNDMycE4vS3RvNy9FeVdUZ2ZD?=
 =?utf-8?B?eG04OHVYMW5Sa3hLandGQUpnUnBuaXBSUy9aVFFDemE1WEFxcVJkYjlPOHBh?=
 =?utf-8?B?dTlaWTFUcHZNOVBFdnZjbDN0TEh6VFF4cEZTMFUxaTRJUTVNeHE5RkgvbWRV?=
 =?utf-8?B?ZTBCNlpsS1BFY01vaTgrTmV5aC9IaEI2c0VMVFZYU0ZkV3JUL1pRVjBKTklR?=
 =?utf-8?B?SzVvZE5aZFVtMFphbCtLb3g0U2ZRRmFQcUpCQ1BQc0REVnlRc2o4OWUyWW1N?=
 =?utf-8?B?U01mZVBYMnNNd0drcGdlWFVXbGJQNHRQOE1SaWhPcUZaT1hTWmdkcjNWR3RL?=
 =?utf-8?B?Y2t1czgvdDhmZnlhaHFjL0VNdjdHKy9FRFVxSzhscC9WWU96Zm1kMzFWcWd5?=
 =?utf-8?B?M3grUFNGTWpSN050THJvL1dXUVhSQm5WYzV1bTNFMmtma2VUeFNzbzREVEJn?=
 =?utf-8?B?T0FiblJsbkx5M1NlMzhJK0JYbkN1MWo2cENUd3UrU25GTFgxclA1T1Y2Mndo?=
 =?utf-8?B?NDhETUN2Z3NRaitDRXEzOWNUMlppN0lHMEwyajZsU2dqMVdOUFNUMUlXRWpo?=
 =?utf-8?B?SnBGYUhXTCtvMU1SM3ZuMkg3VXlQcXRFRXFFU1puejZ0dE9Qb1pldjlVNnNx?=
 =?utf-8?B?MHhwclhuWFVSN1c2bVQzdkUvb0Y0NlZjTVNyOG1sQmRZR2Q4eXVDZUxleDBr?=
 =?utf-8?B?NHl4cTBhUlRNUDI4K0Jpd1hXbUo3cHowd0w3YjNqNTdZS3lYcVN4SHlHL0I3?=
 =?utf-8?B?eGJmUVJIMHhHUWgzR3hmTE1iV2JlWVVQZ0xDVGZac2ZhZ3QwakZxa2FIZG5q?=
 =?utf-8?B?Q29VaFFPalRsWDZDL0cvUTAzTWRrbDZWMktsOXNHSER5dXBxbkRmMGNnUzVI?=
 =?utf-8?B?SEhuLytWTG9TQU41elVMV1pvaEdSYmlGa0xjeC93WmxSKzRTbjhiMFQ2UnFr?=
 =?utf-8?B?YWRPeXRnSzk3UHVSNzlpeVp1OWs3a0tzUFZ3L3ZVMEpCWjY1dEY0MUlQZElO?=
 =?utf-8?B?TzR4SFViMnd2YVdCUjgxRUMvZmFOMnI4Sm5FMmVFUmkvbU5wbXFqTHJ0aDlw?=
 =?utf-8?B?YkFaL2JvMERjU3U1SllGZWtRNFV1bm93NDI2SktWbnNKUmpxM28rYzgxSEtB?=
 =?utf-8?B?UFdGSWdyUm5LeGJBajVsL3M2OTAxZjZtQUpCSmRiNDFMQkl4eGgraXlNbHky?=
 =?utf-8?B?RWFTVnJ5SHV3NHBsZnJXbUlLMzhFbkVFM2xiSTVBT3FzZFp3WnJPSnRhTmIz?=
 =?utf-8?B?aEhTc05IWmZaN2NLOEF6dTR6b0VFR0ZPOWdXZDVFUVdKQ2RYYjVwUUl2SXlH?=
 =?utf-8?B?bzJoaXVkME1qbU4yQWg1WERLeC9uZU54QVR1em5UbmVjVHd1T1N4aE9Mdysx?=
 =?utf-8?B?a09ZYXNKWXEvQi92d2EwSCs0VGJSSmtOOGRHVmhqWnJ6aHJDSVRoNlZ2Wkdh?=
 =?utf-8?B?NjE5SFNxQW1IZ0Ftb2NyOGZJam5LeUZOd25jSlpsWXlwRUhTK2syZUQ2c3Fs?=
 =?utf-8?B?Sm1TdVBsUFpSSEZmYXozd2s4M3J6YzdnTi9tcVdVaDN4V1F4TkoxNjNoaU5K?=
 =?utf-8?B?emZNQ0VkK1FSSW5WYWZnRmNvQUw1TkNjUWt4eTE4Y2hoSVF5aFFqWW5CV1Nt?=
 =?utf-8?B?WnNnaWNWQ2VZRUtqdmF5dk9Gd2R5MG0xM1dwQjFjSkcxVlY2RGhudy9NRGF6?=
 =?utf-8?B?TFNlRHpXbmtINUZJWHlQaXpDMnJTSmJxSVJlbjlmb3hZZ1ExaEJ1Ky8yNmhG?=
 =?utf-8?B?NEJqcHRhUmlPOXJVcVlZeWM2dEFQMUp3ajJLZHVmM2NrSlFxVUxNSE96aDNv?=
 =?utf-8?B?ZjF4QWNYcmtPWEFLL3prcmlSMnZObk5hbDBYbmFrWU45eGxJNS9RNUJja25a?=
 =?utf-8?B?SnpDUHQ3YU1ueVJSSkhXcXFWcG5LMzVvUjdBUUxRZlNiRWJGa0MzZUZtb3Ay?=
 =?utf-8?B?b1ZFWEpxRHJsL3JxeXZHTzJFNjZINWY2Rk5CRnIrQ1g3U2d5RWVmdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2868f801-28a6-4f58-01a9-08df56f4de02
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 19:36:20.6020
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zXEkaZSG18so3zgDJ6gJF0mxlsZUKgxKiL7S9wbbJ/xmTyfF893o2tLGnLCayXQKa71XAajTkuB1zHi2CaPkpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR03MB11486
X-purgate-ID: tlsNG-d25034/1796931383-768DDA5B-B94735B4/0/0
X-purgate-type: clean
X-purgate-size: 3100
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW4gSVRTIGNhbiBhZHZlcnRpc2UgdXAgdG8gMzIgRGV2aWNlSUQgYml0cyBhbmQgZW50cnkgc2l6
ZXMgdXAgdG8gMzINCmJ5dGVzLiBTdG9yaW5nIHRoZSBlbnRyeSBjb3VudCBhbmQgYnl0ZSBzaXpl
IGluIHVuc2lnbmVkIGludCBjYW4NCm92ZXJmbG93IGJlZm9yZSB0aGUgMjU2LXBhZ2UgR0lUU19C
QVNFUjxuPiBjYXAgaXMgYXBwbGllZC4NCg0KV2hlbiB0aGUgdHJ1bmNhdGVkIHRhYmxlX3NpemUg
d3JhcHMgdG8gMCwgb25seSBvbmUgcGFnZSBpcyBhbGxvY2F0ZWQsDQpidXQgKHRhYmxlX3NpemUg
Pj4gQkFTRVJfUEFHRV9CSVRTKHBhZ2VzeikpIC0gMSBldmFsdWF0ZXMgdG8gMHhmZmZmZmZmZlUN
CmFuZCBzZXRzIGJpdHMgWzMxOjBdIG9mIEdJVFNfQkFTRVI8bj4sIGNvcnJ1cHRpbmcgU2l6ZSwg
UGFnZV9TaXplLA0KU2hhcmVhYmlsaXR5LCBhbmQgUGh5c2ljYWxfQWRkcmVzc1szMToxMl0uDQoN
ClVzZSB1bnNpZ25lZCBsb25nIGZvciBucl9pdGVtcyBhbmQgdGFibGVfc2l6ZSAoYW5kIG1hdGNo
aW5nIFVMIGNvbnN0YW50cw0KaW4gbWluL21heCkuIFRoZSBBcm02NC1vbmx5IElUUyBkcml2ZXIg
Y2FuIHRoZW4gcmVwcmVzZW50IHVwIHRvIDJeMzINCmVudHJpZXMgb2YgMzIgYnl0ZXMgYW5kIHJv
dW5kIHRoZSBzaXplIHVwIHRvIGFuIElUUyBwYWdlIGJlZm9yZSBjYXBwaW5nDQppdCBhdCAyNTYg
cGFnZXMuDQoNCkZpeGVzOiAwNTIzODAxMmI4NmQgKCJBUk06IEdJQ3YzIElUUzogYWxsb2NhdGUg
ZGV2aWNlIGFuZCBjb2xsZWN0aW9uIHRhYmxlIikNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFj
aCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KLS0tDQogeGVuL2FyY2gvYXJtL2dpYy12My1pdHMu
YyB8IDkgKysrKystLS0tDQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNCBkZWxl
dGlvbnMoLSkNCg0KZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9naWMtdjMtaXRzLmMgYi94ZW4v
YXJjaC9hcm0vZ2ljLXYzLWl0cy5jDQppbmRleCA5NjM2NDc1MDllLi42ZjFiYTJlYjc0IDEwMDY0
NA0KLS0tIGEveGVuL2FyY2gvYXJtL2dpYy12My1pdHMuYw0KKysrIGIveGVuL2FyY2gvYXJtL2dp
Yy12My1pdHMuYw0KQEAgLTQ5NCw4ICs0OTQsOCBAQCBzdGF0aWMgaW50IGl0c19tYXBfYmFzZXIo
Y29uc3Qgc3RydWN0IGhvc3RfaXRzICppdHMsIHZvaWQgX19pb21lbSAqYmFzZXJlZywNCiAgICAg
dWludDY0X3QgYXR0ciwgcmVnOw0KICAgICB1bnNpZ25lZCBpbnQgZW50cnlfc2l6ZSA9IEdJVFNf
QkFTRVJfRU5UUllfU0laRShyZWdjKTsNCiAgICAgdW5zaWduZWQgaW50IHBhZ2VzeiA9IDI7ICAg
IC8qIHRyeSA2NEsgcGFnZXMgZmlyc3QsIHRoZW4gZ28gZG93bi4gKi8NCi0gICAgdW5zaWduZWQg
aW50IG5yX2l0ZW1zOw0KLSAgICB1bnNpZ25lZCBpbnQgdGFibGVfc2l6ZTsNCisgICAgdW5zaWdu
ZWQgbG9uZyBucl9pdGVtczsNCisgICAgdW5zaWduZWQgbG9uZyB0YWJsZV9zaXplOw0KICAgICB1
bnNpZ25lZCBpbnQgb3JkZXI7DQogICAgIHZvaWQgKmJ1ZmZlcjsNCiAgICAgdWludDY0X3QgY2Fj
aGVhYmlsaXR5ID0gZ2ljdjNfbWVtX2dldF9jYWNoZWFiaWxpdHkoaXRzLT5xdWlya19mbGFncyk7
DQpAQCAtNTMzLDkgKzUzMywxMCBAQCByZXRyeToNCiAgICAgdGFibGVfc2l6ZSA9IFJPVU5EVVAo
bnJfaXRlbXMgKiBlbnRyeV9zaXplLA0KICAgICAgICAgICAgICAgICAgICAgICAgICBCSVQoQkFT
RVJfUEFHRV9CSVRTKHBhZ2VzeiksIFVMKSk7DQogICAgIC8qIFRoZSBCQVNFIHJlZ2lzdGVycyBz
dXBwb3J0IGF0IG1vc3QgMjU2IHBhZ2VzLiAqLw0KLSAgICB0YWJsZV9zaXplID0gbWluKHRhYmxl
X3NpemUsIDI1NlUgPDwgQkFTRVJfUEFHRV9CSVRTKHBhZ2VzeikpOw0KKyAgICB0YWJsZV9zaXpl
ID0gbWluKHRhYmxlX3NpemUsIDI1NlVMIDw8IEJBU0VSX1BBR0VfQklUUyhwYWdlc3opKTsNCiAN
Ci0gICAgb3JkZXIgPSBnZXRfb3JkZXJfZnJvbV9ieXRlcyhtYXgodGFibGVfc2l6ZSwgQklUKEJB
U0VSX1BBR0VfQklUUyhwYWdlc3opLCBVKSkpOw0KKyAgICBvcmRlciA9IGdldF9vcmRlcl9mcm9t
X2J5dGVzKG1heCh0YWJsZV9zaXplLA0KKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBCSVQoQkFTRVJfUEFHRV9CSVRTKHBhZ2VzeiksIFVMKSkpOw0KICAgICBidWZmZXIgPSBh
bGxvY194ZW5oZWFwX3BhZ2VzKG9yZGVyLCBtZW1mbGFncyk7DQogICAgIGlmICggIWJ1ZmZlciAp
DQogICAgICAgICByZXR1cm4gLUVOT01FTTsNCi0tIA0KMi41My4wDQo=

