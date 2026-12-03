Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40860606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=iGGFKHVy
Received: from list by lists.xenproject.org with outflank-mailman.1511733.1704119 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1kc-00029V-Ne; Thu, 03 Dec 2026 08:01:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511733.1704119; Thu, 03 Dec 2026 08:01:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1kc-00029O-Kn; Thu, 03 Dec 2026 08:01:10 +0000
Received: by outflank-mailman (input) for mailman id 1511733;
 Thu, 03 Dec 2026 08:01:09 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xZ1kb-00029E-AI; Thu, 03 Dec 2026 08:01:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1ka-00B8Yy-AJ; Thu, 03 Dec 2026 09:01:08 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b1121c1-e002-0a2a0a5209dd-0a2a4507ede0-16
 for <multiple-recipients>; Thu, 03 Dec 2026 09:01:08 +0100
Received: from [40.107.159.141]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b1121be-b4ea-0a2a45070019-286b9f8d4bc7-3
 for <multiple-recipients>; Thu, 03 Dec 2026 09:01:07 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by PAWPR03MB9215.eurprd03.prod.outlook.com (2603:10a6:102:343::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:00:56 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:00:55 +0000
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
 b=DIJPsxx7RJpaFtjOJRaI4DaHFdDOVXLUQNBdQ+8hUBwgmUNWQKDwO9RZpshSnRn9p934tO9jR1aMuNi82iPjYSu0ITlEvekJenG1qWAYGcYs+Ancf+RklqO06/YvWvprJtbkPVXsqTl3+/t0CJMf8G4P8UjR1cOF/4ttrO/b77Ogn6sNo0FhFwgKZlR0C1ipyP6TDS+yRN7MAI3z4LLgpQWx9+oYmgEF+tN4lCqZERVP5Givpm59oucWBXhoBv8FBOx8FhfFNOh58kG5jom8FFTA1Q2isPFnW17p0QrVOTW7tZfpkQRL5NVyGcIqUUPxm5LBmUycNYJ1tzj900ehOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pogJ0GqKTp6wIB5Kd1cEJWFqwfoeqeI4z+T6+fm7UpM=;
 b=Zh0E/p1OoCuqO8SDfVe2eX427x5b0pZogpRWBJoTrCeeWPWGQ2NtsXJnc5rQf7sGEwEEr02NL15u61GUZ3xJEOtidArzkpAT1JuISSfTsayivf98bwKqcxHAV66PiZ0j8MZtbuiE0jbCHg84N952U734t75fzt9OHaMHEH/hTI4yiea8RSZFl3TPLbQgMBjKXvrwGrAiKRfc759KztbC1CaPQ7ww5qQAI4j93BKSDSqv2i4dSl7LHJI3OjqgpoVUxVDuIpLjGf1QLm/PK60jAkyR5chL2OXEqxoarH1P1cIJPeu22UjWLBbd7e2osq5v2MExN+VcLOnOE2yx7OZMWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pogJ0GqKTp6wIB5Kd1cEJWFqwfoeqeI4z+T6+fm7UpM=;
 b=iGGFKHVyU210vFvrRm19y95W6OOxgmWkL3YVOyugAvkQQiTvmgBOkZ34/L0v6Jnf1UixpaicTILi1/KzEzVMgFOIx+n4lBy3ImiwzEETTdwYsZxaK4sIriipbe/B5QkftW+4kgHdDSRLrUzdv3/GTEUumIYrLA7IlgZ0A2vwZEDiy/p7NI8Gr1wM+qn01zZTNKjDZGGCQ9OKdlK4rZAEkDhYg02dsvIOv7XyuEBQDYZ0FxVx1dEEpI2Lpe1JJAPILDcfiF+icA+r9LyRLRx5U7S10MvwNsOXkMxeEeChPPWvuwM+6iCDOfCNnzTrj2A61bS59ucfZQZyJ9y3TMY7/Q==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, John
 Ernberg <john.ernberg@actia.se>, Xen-devel
	<xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmit
Thread-Topic: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmit
Thread-Index: AQHdgvHepBPH+4z8Ck6P1/2DDWGQn7dK8vKA
Date: Thu, 3 Dec 2026 08:00:54 +0000
Message-ID: <DNAXU5FKQ3EB.15UW2AWSC6DF8@epam.com>
References:
 <PN1PPFAD8E819240FB132FD32571E662DE3EC4B2@PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <PN1PPFAD8E819240FB132FD32571E662DE3EC4B2@PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|PAWPR03MB9215:EE_
x-ms-office365-filtering-correlation-id: 4d2e7c05-d9c5-4850-0543-08df51138eaa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 sALdLXGTP8UBNaodRnIwz0PwIrQ2B/6rLozXs5aTgGZc8fGQ7AzuDUdpC4eb8iqbUjA0c82b+2LknQkB4d5Ync/ZijzWotEqKuRpCYYrtNP4AXMkkLwc+JP073U5UtEjHl6kAd6AklK/UhZd+UTpQXA+SW78mB7MCrpPQGTdzaSsvj47B/s8xVOMr7geU74SmWtzmahB+IcwTLoYXFbsY8EJXEXxSw+5ywSpXPWeJFyZi0YMxIMEYXJDDvXPj2rApM0uMHlDRmucvw8vpAiCyiDph5XCBZ/c2dfUj7ax2NgCfu+0f7OeT4qfK4ASAY+rhjg8iy0kn16862YwfJDFATHHN/rUcb164PJXO2hePhw8hCiEcS2WOo88L6lmbv7+ybDOxODpL/6fvSM4V1bq3sD/IB1D9kV17z745P/aVZwv3xjDPCgICSLChezr1PBxFpVYXogzKd4sJSHJMo+3qF52S6yzjxSeEp4V3tKj3BURibKe0Qu8nsXrvFFC+ozvifknkowHAvAv5WzxZjTLuXj076ZYNKMSEeUJYNFtNRwix11F4g4VOhyG9avJl7fbIHo49EXy0B4z09xBhQM0Pdao4MpuVX9ZUmyjyG7iXW/ku2zYaFZcGGUyL13nvl8E91AIqtM/WtaDJkilZmO75jonGDtokyC8nOHfm31J4TJ6y3qQeo8Dw7XUdtW62dwC3krfd8fcbmWHMtDTzzC0tS21BRkcGed8gYMvFPriCo8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR03MB9076.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WUJZSlBOa0tCMFVqemZJckJpbU83cFFUK2pXTzNWN2FIdk5ieWk0TzluY2xz?=
 =?utf-8?B?aVJTWUJHbUhMMXRESmZtQzJEYTBoQWgyUk1NQi9mVWlEMDNpbWtIZHFNRS9C?=
 =?utf-8?B?Y3piZUtIK0ZTR29tZVY3TjBLV1FyaThKR0xuUHV4a3hOL3dvRElETlZ6ZWUw?=
 =?utf-8?B?MkhhakhMc2JxbTdpc0VmS1BTWWlzSWdSb0NPeGxKT2JtNU05QXk2VHZSK3F2?=
 =?utf-8?B?OHRoRldyZzllZ2QrSGxRRm8wS3AwSTRUTndQaHRML2phcERPQWlEREwxRFhP?=
 =?utf-8?B?clc5Ly9oaHNXc3NnN0dHMzhManYxZHp2Unh2cTE1V1ArYmFSZGNTby9MOGNp?=
 =?utf-8?B?VklUc2xYbm56ZnpCNWMvUXBnS2hPS25HdUFyVk9WN3lzWjZtV3o0eVZFUkQw?=
 =?utf-8?B?N1ZJOFk5OEJhOTA1WEhXeVN1V2lvazhyVTd0MXRRa1ZvS1RpNmRrL1d0d2ln?=
 =?utf-8?B?U3loOUFubS9oSXJyYlhVMm14UHpuRzFldHQ2VTdxaHF3OHFFVFRDdEw2TXhp?=
 =?utf-8?B?MStqcmdwNFU2RXNsMHhiWFhQSUhaYXh4NUtxNkVIZ0kyUCszU05pbE5xcGFJ?=
 =?utf-8?B?M2NJYzNMWk9KSDlqUXI0UE1rdjBYcTdBQWViNWNjR2RIRW83WFBQMlpWMFdQ?=
 =?utf-8?B?OXdXSnJ3OHZCK0kyN0JwUEdZTXpHNEVrYnZCUkpGTG9iUDFTTURENVBlVFN3?=
 =?utf-8?B?emczRHZqZU5kZ2ZJT3VQOFJicnpGTDZEYS9BRzhMeG40WjJ4UXMyUjQrenFU?=
 =?utf-8?B?cUtxckJ0VHcrSHJITUNEczUwMDJlbE44c1Q2SUZFUm41NHU2REI4b0I1TWMv?=
 =?utf-8?B?T0lKVWxaaTlFbWp2VXRMbXIvRDN5Y2drek5VeHJicDFTeTB1eWpjUUl5RzBN?=
 =?utf-8?B?RVhIRnZDeEd1bVROQjZtMys0MlJpM3JxT2dOb3NaTzZIa3d1d2EvbG56VGxM?=
 =?utf-8?B?cll3dmNVMnNpSGRaTjl0aFRUNkNkaGRDRG4vL3lHT1hneWVkWTk5UVp3OTVy?=
 =?utf-8?B?dit3OXF2b0pDS3NJU2hyeVMxd25OK0xUWmozcGE2YUtBT2F5N3o5TUpadTcw?=
 =?utf-8?B?YWpBd3U3aG0zLzlXQ1ViVlRhck9UMERpeW1GUFNzcEo3Z3dzYnZzSkkrdjMy?=
 =?utf-8?B?aXNwV3krc1RpdFJyMWg1ZTcxUHREZ1ZZVk9SWkVzaGZJWEg4NVE2QS80eC94?=
 =?utf-8?B?UTJlNDIweEo2Y3hBdFF3VjdxbXdQeGJXNDhmbHBNZncxZGVkMEJnbmNhMDRN?=
 =?utf-8?B?aDhUQlhyWUtBajRHQzM0eHZHNDhRcWdBblJGbXhjWVJpaEdYcUV6Z0M2MkhV?=
 =?utf-8?B?bUJrQjZhU01nYzI3UWorT2V1UDBrenQrL0JiZVlYbHAwMGhnUzlkYkQ5ZUhF?=
 =?utf-8?B?OXhZdEc0VHRiU0gvUVhSM0ZsZi94dHppa0p0bnJFeFUwbGlBUUhyMklrWVcy?=
 =?utf-8?B?dUlNcGxlV0lWQXZyZ1N6YVdobGlEckF0dHFhY3FBL1BidkJHMTFzQ3ZjWlJF?=
 =?utf-8?B?NUkzVlBVU2hqM1E2L1JiNnhWbkF3TlBqZDQyTjN5TWdwZ2c4Q1Q5ZG1lS3Jm?=
 =?utf-8?B?YzJvWVN4VXhDVmpTUFNXUnE5S0o2NDdGRlQ2bmw5UlZxbTR5ZEczUysyQklp?=
 =?utf-8?B?ZXRWVndLcDU4eHY2dW4xc0gvc0FoTTlTQXZ2RDlSU1pVbVgxWCtVRWl4WVJB?=
 =?utf-8?B?b3cyR3g4eTc1TExPMW0rOERoNnp1NGVHeUdMek9URnBMaWI0OTQ0TmdMdjdr?=
 =?utf-8?B?U0x0WkFVUm84L05jL0daK3JWTWVSazZpQTkrV2NrN3JOa29wTUVvZDRFaFNZ?=
 =?utf-8?B?TDRBRTc0S1NQR3hiem8yczB3WUt6YWJoZVV2dml5MWNwcitxZktsM04rZmtW?=
 =?utf-8?B?VkxqVjhMaDA2aUpiNHNya1RxejBqS05QLzQ2U3BUVS9YT0trY3JELzIrSDha?=
 =?utf-8?B?N2d1OFlSakd2a0xXMW5MUnpFYUNieTZ2UFM4bkpPSnpWK3RMbmVDdTRmUldq?=
 =?utf-8?B?UDFraEFKYWsyOU1IRERDR01UWnh0Q1gxVlZla0l4SVpWcHVISWQrZVZ4RW1U?=
 =?utf-8?B?UEc1cjVicUF1VkZkUFdveGluNjZqMWE4bmNIZWErQ0VmZ21Fc3crcHJiQVQ2?=
 =?utf-8?B?VDMxY0EyNkVlbGRjeENpd2s2Q3RkQ2g3OGw3UW9RbXk4U2xPYjRwdzdseVZ0?=
 =?utf-8?B?UFZGV3pyZ0szNC8yZ3Q0MllwTTh3NklLOTg3b0Yzd0pCNjJndERzREN0aG5U?=
 =?utf-8?B?YTRkWmxrckNmeHA0MkVwQk5BTk9uNUtPKzZHZGlRN0ZJUU1wUEYvQmlTV3E0?=
 =?utf-8?B?Um5mdXpaemVqUVExWVVidnluWFZvYTFuZkZPS1E5QkhsOWg0dkVTQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <447DAE25AD5E7E48A7DC2733495E35AA@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d2e7c05-d9c5-4850-0543-08df51138eaa
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:00:54.9135
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KqL8UIEAxv/+0Qd7YMChSEdhND0ex8UJcQrSom7jeh6U5d88GwQI+MDdiVoxlAyslL/J/KPwwZ8mRfbQJditFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR03MB9215
X-purgate-ID: tlsNG-ef75cf/1796284868-378D1AE4-0E12BEFE/0/0
X-purgate-type: clean
X-purgate-size: 3704
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1IERlYyAzLCAyMDI2IGF0IDg6NDUgQU0gRUVULCBFZHdpbiBUaGFua2FjaGFuIHdyb3Rl
Og0KPiBUaGUgZHJpdmVyIGhhbmRsZXMgdGhlIFRYIGludGVycnVwdCBidXQgbmV2ZXIgY2FsbHMN
Cj4gc2VyaWFsX2FzeW5jX3RyYW5zbWl0KCksIHNvIGV2ZXJ5IGNvbnNvbGUgY2hhcmFjdGVyIGlz
IHdyaXR0ZW4NCj4gc3luY2hyb25vdXNseS4gc2VyaWFsX3B1dHMoKSBob2xkcyB0aGUgcG9ydCdz
IHR4X2xvY2sgd2l0aCBpbnRlcnJ1cHRzDQo+IGRpc2FibGVkIG1lYW53aGlsZS4gRWFjaCBjb25z
b2xlIGxpbmUgdGhlcmVmb3JlIGtlZXBzIGEgQ1BVIHNwaW5uaW5nDQo+IHdpdGggaW50ZXJydXB0
cyBvZmYgdW50aWwgaXQgaGFzIGJlZW4gdHJhbnNtaXR0ZWQsIHdoaWNoIHRha2VzIGFib3V0DQo+
IDUgbXMgZm9yIGEgNjAtY2hhcmFjdGVyIGxpbmUgYXQgMTE1MjAwIGJhdWQuDQo+DQo+IENhbGwg
c2VyaWFsX2FzeW5jX3RyYW5zbWl0KCkgb25jZSB0aGUgaW50ZXJydXB0IGlzIHNldCB1cCwgYXMg
bnMxNjU1MA0KPiBkb2VzLCBzbyBwcmludGsoKSBvbmx5IHF1ZXVlcyBjaGFyYWN0ZXJzIGFuZCB0
aGUgVFggaW50ZXJydXB0IGRyYWlucw0KPiB0aGUgYnVmZmVyLg0KPg0KPiBUaGlzIHJlcXVpcmVz
IC0+dHhfcmVhZHkoKSB0byByZXR1cm4gdGhlIG51bWJlciBvZiBjaGFyYWN0ZXJzIHRoZSBwb3J0
DQo+IGNhbiBhY2NlcHQsIGFzIHRoZSBzZXJpYWwgY29yZSBleHBlY3RzLiBJdCByZXR1cm5zIHRo
ZSByYXcgVUFSVFNUQVRfVEMNCj4gYml0IGluc3RlYWQsIHdoaWNoIHNlcmlhbF90eF9pbnRlcnJ1
cHQoKSB3b3VsZCB0YWtlIGFzIGEgY291bnQgb2YNCj4gNDE5NDMwNCBjaGFyYWN0ZXJzLiBSZXR1
cm4gMSB3aGVuIFREUkUgaXMgc2V0LCB3aGljaCBpcyBhbHNvIHdoYXQNCj4gLT5wdXRjKCkgd2Fp
dHMgZm9yLg0KPg0KPiBGaXhlczogNDRlMTdhYTYwZDQ3ICgieGVuL2FybTogQWRkIGkuTVggbHB1
YXJ0IGRyaXZlciIpDQo+IFNpZ25lZC1vZmYtYnk6IEVkd2luIFRoYW5rYWNoYW4gPGVkd2luLnRo
YW5rYWNoYW5AZWxlY3RyaWZleC5jb20+DQo+IC0tLQ0KPiBUZXN0ZWQgb24gYW4gaS5NWDk1IGJv
YXJkIChYZW4gNC4yMSBiYXNlZCB0cmVlLCB3aGljaCBhZGRzIGFuIGkuTVg5NQ0KPiBjb21wYXRp
YmxlIGVudHJ5KTogWGVuLCBkb20wIGFuZCB0aHJlZSBkb21VcyBib290Lg0KPiBCdWlsZC10ZXN0
ZWQgb24gc3RhZ2luZyBmb3IgYXJtNjQuDQo+DQo+IEV4YW1wbGUgb2YgdGhlIHN0YWxsOiB3aXRo
IGd1ZXN0X2xvZ2x2bD1hbGwsIGVhY2gNCj4gWEVOX0RPTUNUTF9tZW1vcnlfbWFwcGluZyBjYWxs
IGxvZ3Mgb25lIGxpbmUuIFRpbWluZyB0aGUgZG9tMCBwcml2Y21kDQo+IGlvY3RsIG92ZXIgMTYg
cywgdGhlIGNhbGwgdG9vayA1LjY2IG1zIChtZWRpYW4pIGJlZm9yZSB0aGlzIHBhdGNoIGFuZA0K
PiAwLjA3MSBtcyBhZnRlci4NCj4NCj4gT25lIGludGVycnVwdCBwZXIgY2hhcmFjdGVyIGlzIGVu
b3VnaCBmb3IgYSBjb25zb2xlOyB1c2luZyB0aGUgVFggRklGTw0KPiBkZXB0aCBpbiAtPnR4X3Jl
YWR5KCkgY291bGQgZm9sbG93IHNlcGFyYXRlbHkuIFdoZW4gdGhlIHRyYW5zbWl0IGJ1ZmZlcg0K
PiBvdmVyZmxvd3MsIGNoYXJhY3RlcnMgYXJlIGRyb3BwZWQgaW5zdGVhZCBvZiBzdGFsbGluZyB0
aGUgQ1BVLCBhcyB3aXRoDQo+IHRoZSBvdGhlciBpbnRlcnJ1cHQtZHJpdmVuIFVBUlQgZHJpdmVy
czsgInN5bmNfY29uc29sZSIga2VlcHMgdGhlIG9sZA0KPiBiZWhhdmlvdXIuDQo+DQo+ICB4ZW4v
ZHJpdmVycy9jaGFyL2lteC1scHVhcnQuYyB8IDQgKysrLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDMg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPg0KPiBkaWZmIC0tZ2l0IGEveGVuL2RyaXZl
cnMvY2hhci9pbXgtbHB1YXJ0LmMgYi94ZW4vZHJpdmVycy9jaGFyL2lteC1scHVhcnQuYw0KPiBp
bmRleCBjZjAzNGQ3ZWQwNjIuLjQ2OWQ3OTE4OTRiZCAxMDA2NDQNCj4gLS0tIGEveGVuL2RyaXZl
cnMvY2hhci9pbXgtbHB1YXJ0LmMNCj4gKysrIGIveGVuL2RyaXZlcnMvY2hhci9pbXgtbHB1YXJ0
LmMNCj4gQEAgLTk4LDEzICs5OCwxNSBAQA0KPiAgICAgIHRlbXAgfD0gKFVBUlRDVFJMX1JJRSB8
IFVBUlRDVFJMX1RJRSk7DQo+ICAgICAgdGVtcCB8PSBVQVJUQ1RSTF9JTElFOw0KPiAgICAgIGlt
eF9scHVhcnRfd3JpdGUodWFydCwgVUFSVENUUkwsIHRlbXApOw0KPiArDQo+ICsgICAgc2VyaWFs
X2FzeW5jX3RyYW5zbWl0KHBvcnQpOw0KPiAgfQ0KPiAgDQo+ICBzdGF0aWMgaW50IGlteF9scHVh
cnRfdHhfcmVhZHkoc3RydWN0IHNlcmlhbF9wb3J0ICpwb3J0KQ0KPiAgew0KPiAgICAgIHN0cnVj
dCBpbXhfbHB1YXJ0ICp1YXJ0ID0gcG9ydC0+dWFydDsNCj4gIA0KPiAtICAgIHJldHVybiBpbXhf
bHB1YXJ0X3JlYWQodWFydCwgVUFSVFNUQVQpICYgVUFSVFNUQVRfVEM7DQo+ICsgICAgcmV0dXJu
ICEhKGlteF9scHVhcnRfcmVhZCh1YXJ0LCBVQVJUU1RBVCkgJiBVQVJUU1RBVF9URFJFKTsNCj4g
IH0NCj4gIA0KPiAgc3RhdGljIHZvaWQgaW14X2xwdWFydF9wdXRjKHN0cnVjdCBzZXJpYWxfcG9y
dCAqcG9ydCwgY2hhciBjKQ0KPg0KPiBiYXNlLWNvbW1pdDogMGY1MDM3YjQ2NWI2NDc0MjhiNjZi
YTJkNDEzZjQ0MzE1ZDViOTdkMA0KDQpMR1RNDQpSZXZpZXdlZC1ieTogTXlreXRhIFBvdHVyYWkg
PG15a3l0YV9wb3R1cmFpQGVwYW0uY29tPg==

