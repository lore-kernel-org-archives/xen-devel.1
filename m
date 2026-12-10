Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4DC606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=LbMoHieU
Received: from list by lists.xenproject.org with outflank-mailman.1522591.1709717 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiKw-0002EZ-Hj; Thu, 10 Dec 2026 17:53:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522591.1709717; Thu, 10 Dec 2026 17:53:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiKw-0002Dn-CN; Thu, 10 Dec 2026 17:53:46 +0000
Received: by outflank-mailman (input) for mailman id 1522591;
 Thu, 10 Dec 2026 17:53:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbiKu-0002C1-Gc
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:53:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbiKt-00484s-C3
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:53:43 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1ae6ec-2eae-0a2a0a5409dd-0a2a4504e752-48
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:53:43 +0100
Received: from [52.101.65.140]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1ae726-b57f-0a2a45040019-3465418cc0a3-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:53:43 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by DB9PR03MB7401.eurprd03.prod.outlook.com with HTTP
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
 b=mqLSw4uRT8+GAWNOluQE9Nrr98Qt9OETJpTK1MHjYk0bcUFrxDgOgjcAXyqNc8Ai+r3YznuxJSpujQS0DfnGKYjGH4jwMY4QfxuJq5pFeTO9aVya97ZcBPLh54M5iCSWw16Sf2K63V1ar9n0bA+rdhh2FvQ3ugrJzecGvqDZMWActtoJLkb5/8RwOl/W0tC02gaYGNdm2upxRoKW0zCGWwJlME4poaO1r/Zt8QZO3u7XtZ81a4hUKqfF5D28ACYVZkwDGnAj9EgiYVilY7PJ2knRqRlABXWzzhLLJ2lrT7yrHW3B6VRqbPtvJCHsl6Hi4xML+8WJ3rP3y5iW/zkLbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b2b3R9XMVUHZXgCkp2dRGyiL/BiIoUHCXtimNkk38mw=;
 b=LdQiQ6r6Q27EqCXwSzWMh8B4oPdBOiYDK6RHP8LM/UfX7wbzSrgBSGG+NWCrjXARIt7MmzjkL+MJ8zphDiKeYZzgUUiC3vqLM4m6PitMpD93xOxe5lOXRxUIIwNWwto2UTNdeBF9TciD5CNaKiYgeuaD4hgAvK5wjRfdPEJz9M7Rkp++v2v7a4hNecKZyndJ4AkffhXCtrXI4q1qFZwjaezSTRlN+S1RO+fxXY5yABOIYMZvDMLF5aQTQWjZ+DN2byR/weHt0RfrUArivhTZDPpj/b1ZkYRtLZjEvZWhVroBkUloEVzbfVLtMd/PCn6l63QwQASvw3u8o8ysCvJMcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b2b3R9XMVUHZXgCkp2dRGyiL/BiIoUHCXtimNkk38mw=;
 b=LbMoHieUeX/UbOEIz7KVh92WhOaT8Lna8Oh1TTH3O/CKhZWnbg9PWbxpj1vacj8yP16Annuk5y+Z1GCACzqKzm12zvawQlc3XC1y5Ga2M81W5kC8/F/4ogkYN7kMvaZqAOsTje0+ULz/1F8pCiwppHtUC0GjW7Pl3fCMoRYeDfMcUZ9HEXNgqYv20+mW13u4iH0C3I1BgHQGJ7BDtS1UbivGcdgMJs44qzm1jPLmbLNB6DyaBHM/jT2hK+HepZ2mwc44pdSM5Dfk90k77bkKScTFepJY9WVCdeMQ5IvKjDcDFWgmXNic9wmPV6YlgvmAohjxzWqLE/gLIB9nHViYdA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 0/2] xen/arm: vITS: fix GITS_TYPER and MPAM MMIO handling
Thread-Topic: [PATCH 0/2] xen/arm: vITS: fix GITS_TYPER and MPAM MMIO handling
Thread-Index: AQHdiM9kWjyPimhKZ0Cr9nBxqnup8Q==
Date: Thu, 10 Dec 2026 17:53:41 +0000
Message-ID: <20261210175329.241496-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|DB9PR03MB7401:EE_
x-ms-publictraffictype: Email
client-request-id: 16cb039e-707f-462b-ad80-4212364c9aa2
request-id: ed71a0af-f9ff-4ca0-d99d-08df56e686b3
x-ms-office365-filtering-correlation-id: ed71a0af-f9ff-4ca0-d99d-08df56e686b3
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|261009223027099003|38070700021|18002099003|56012099006|261102123227099003|261021121427099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 kde1iwgfWIdm2EmxA8TsUb14Xgu5kUq+tE8Z4d/thaI1oE2wrcvfS48olftemHl3GgBG1JNGHBvc2i1xxH6GlKtyTmjn7uj03Va15fYSXotPdttPon6jnXiO6xEQnUqnsuTNwHf5c4mMR4dYMDcRBG4HXX6AF6PzMS00X8QDcr47DDv59Om2ohotaZrGFchfTg0BabdydOEt95RnBj4zBPTzOMpBa9x/et6MpFOE7ZDgvnJ1oI+7C6GH6iF7IORtrlKrOozV5nR/6ltEm0GZXI3yChEk5FiCuSKK7Tc9XUOj9murg3VDna91MfH9ghcBl+V/fdbLO6dPEm07GpZ3n8cEryzN1L7S+nO4p9y2oBOcgQUPQQqxQVTKJAs1xMZuXhI7jfwOi00HNne6Vsj8iFeCsSe1ANlrql3bwzNMlf5PBJae5QAnP6nfzgV08YV199PqdldX38pxKgPMRRgq2WGnnZT1a3Lhpm2k+wfmdW9vtjR3VCC4PsDbPYF+rhwLNij4LNO81kxnKo90d4NolwMvGhkrWiFsJj1i8xhE2u2xk7CFCs4zmvCHSi/4th0fYNXr/GACjNjj+V4bSID+hW/dtRaSozPF0v2P0WeOXZ0BGBCgSWasLffNrX084icy2kOhaemWDBn7HVblUN4Qt+0SqzWrKCruj61dfViZfVD3esqYwYSL0dU4xCUp4rRPg6c2rrK7F+WyprQShLmr9VOs36WFcB4m78z5nMtQ9Q4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(38070700021)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UUFXb1ZZQ1ZDaHZPZCsrQ21yMWNOb2pzRFVTek9zQ2tBYzl5T01kUElpWXdC?=
 =?utf-8?B?Z1Z2SmsxaytnTjYzMHRHSzV3eFNtTG9ST04rREgxMWV1bUNacitlMi9peWEy?=
 =?utf-8?B?NXVuVkYvdUI0bkErMnNOUGdYV2lGdnVQdzVCVDFlRzBkUld5QmNSMTBEMkQ2?=
 =?utf-8?B?NzhDbmhQWnIwaUxHNi9lSzQvQXorZzBaT0MyVCtVL2k2KzVZY25kMzY1N3JJ?=
 =?utf-8?B?QTVoVXZneGNpY0FxSmpIWHU1R0RWQ1JaZUFYeFVtVm1ZQjJYQUdIWUhzZE1r?=
 =?utf-8?B?ZzFUbGlUckhpQWZoT2lpTzlKV2ozL2IzcW9vRkU3WU8yRWpEU3dER1NtYTJy?=
 =?utf-8?B?d1hmWVZUS2MyL1ljVEpXWEJuYVl2aUVtNWhTUUZOUU5kVHhpcWJVeEVmUUNz?=
 =?utf-8?B?M3kyc1ZYRmk4UXVWTUhveTUySXVKSk9Zdzl4K0hoemRVTnAreE5UV0lwTDV5?=
 =?utf-8?B?TzB2V0IzNUZWbkEwcjZPb3JObEc3eGZrOWJuQk94N0RQWVVQZ3kvK29sYnpW?=
 =?utf-8?B?UVBYbnVocEhhei90dTVtTzloajlEWXBWUWdoMjhJbjNHRVJIZFY2NHdRNmdp?=
 =?utf-8?B?bGFxMFRleUxPTGNISTZOdkkvWnk5RmhuWVpRMHFLb1FwYUFVV2FCV0J6Q2hh?=
 =?utf-8?B?Q1krUFU3ZTNzZVEwcHZnWEw0QktNWnlTQmRLNHB5dnRpRVVCdjR6WU9jdHFw?=
 =?utf-8?B?eGxsOWsrd0xNODFUb3o0Yi82ZDVDNVBTVkRlNzZ5UTBJM3h6QThVTDhsOVlJ?=
 =?utf-8?B?MHV1RDQ1NFJCNk9lWXk5bzVESThlZGRyaXB0dEYzWFJZR0pMWnpZTE9CRm5r?=
 =?utf-8?B?aXFib1U3eVpEMW9pYVZrV1hrOXN0SVE5bTd2QkNQb0QwL2RQNHgwY3lrYnRz?=
 =?utf-8?B?Snh2bWdtNVROYyt0WUZ0VGpTQVV6NnZkQjkraFdTME1LL1dZL0xwKzFGZUhG?=
 =?utf-8?B?cVdqdndOQzNpTElhV2tnc0V6eUVHOHQ3c0drL084Y2U4ZW9CdFpqQlpzOHFu?=
 =?utf-8?B?VXJFbTlGT1QyL1pTdUhQTGt3dEdoMDYyS1lnR3NnV0lGSHhiMXdvNU1wRGRI?=
 =?utf-8?B?ZnRkUzJWcXdRdzgyNXhlR3h6VnNMQ1lwWElVcUswZDNpZlZ6Skp2RDV5d1JS?=
 =?utf-8?B?ekpXby96T2x5SWp5NlhENWFpUHQ0bTM4MHB3aW5hL2VoV293THF6SE51K2p2?=
 =?utf-8?B?Z05MU1JOR0NXR3lIN0F1MWpsNGloclkvazZ6WVdFNlhwSy9GeHk3UVB0NU1q?=
 =?utf-8?B?Ym5hdzZwWlQveU1MTjV0Q21ZZDNNMmpEWTQvVjJsTHF4K1Q2UTRpMmQ2UTEv?=
 =?utf-8?B?VGtIcUR4VEY4eFBLQ1JoRmtpd3FPK09KWTFNbFJ1S0g2YjAvenlYS1R2V3Ix?=
 =?utf-8?B?aU8yd1V2R1o0ekszYW1LbTZOWkpHd0hVOFgrZlYwOXJ6UkRMdEZXbEdHSCtD?=
 =?utf-8?B?anRpZm4vdHdwbWF4TVkzbThPc0pLM0xIQ1FnaE5CcVlOMVpRbDlsN09CUkJ0?=
 =?utf-8?B?YmhBdUErODJDUUQyWTlQaWUzeTl6QjQ0TUhaNGlFRUJmK0dWcklYS3d2NTNx?=
 =?utf-8?B?bjFBTXJvMGVPd2tZQ0VwNVJuQ3Q1UUJ5eEdxYlJ0RnE2S0RTRHRqcHFYeUw5?=
 =?utf-8?B?MVFWNzhBaElhM2k2RnlnaHVUV3BVNmxubjdCU0lQejVrSTFIbmg5aFdpR3pR?=
 =?utf-8?B?UlE0SENpcGZSZU1vL1g3MzhSUmlIeHEwT2VjUkhyNjVRTUp5RUd3L045cENR?=
 =?utf-8?B?cG1IQTJHRjM2c0J5YWNtdE5mZW5DeGFyWU5CZXRQTDV0bHNTTGpIbkNvNDFQ?=
 =?utf-8?B?NDQwYTZQcHd6Nlk3WGtTa3JyZTFvWFdBU0c5RWgwS2drMWl6OGhSU1NBNTVR?=
 =?utf-8?B?R05yclhQYWVTbEVEMTh0Tk90c0gxWFBPbWNxWlB1ZzVWNlJicU9KRnJwdVFl?=
 =?utf-8?B?M3lJSW1YaGJQQlB6RHl4U1RVZnVqNllMamZacDNKU1NzUjdRQkpqUHZEY01H?=
 =?utf-8?B?WU1YTGNJSmZJUWtYQThBdmpTRDQwZXJOWjBNU0g2dXQ2Z3JJR2ZveE14Y2xw?=
 =?utf-8?B?UGtlb0VoVjNET2ZNbXZuVzBFZm1KSkUwc01yWWdxQTVNTGF5RkZZdWlDaUVa?=
 =?utf-8?B?R1hoWElKWVhGVk1TUmRpM3ZhQkt4UWZtSkk4c1Buc2J4QUhmeHBMeGFuQitQ?=
 =?utf-8?B?dFZ5NXNvVnEyaUs1ZEhQMGU1Ylp2UkNEc1hKYi9WUXBzZ2p1djJTWVZseW5B?=
 =?utf-8?B?WUEyRWdvVVRFOHo2QUtwZFVlbzkvWWNndnlRdjBybTZzTXZVdjFNUHBZTHNp?=
 =?utf-8?Q?YQbNTIrHhsE7ELH1bk?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed71a0af-f9ff-4ca0-d99d-08df56e686b3
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 17:53:41.2011
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zviQZFdgEBvT4/BFl8guRaJKm1aINOzhqGJTe92OafxJtuE1RFZ0Y5pu7VYG2iX2JqC4sGHoRj80qJeByaZexw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB7401
X-purgate-ID: tlsNG-ebf023/1796925223-C1AD0B50-63B11248/0/0
X-purgate-type: clean
X-purgate-size: 1024
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBzZXJpZXMgZml4ZXMgdHdvIHNtYWxsIE1NSU8gZW11bGF0aW9uIGdhcHMgaW4gdGhlIHZp
cnR1YWwgR0lDdjMNCklUUyBjb250cm9sIGZyYW1lOg0KDQotIEhhbmRsZSA2NC1iaXQgd3JpdGVz
IGFuZCAzMi1iaXQgd3JpdGVzIHRvIHRoZSB1cHBlciBoYWxmIG9mIHRoZQ0KICByZWFkLW9ubHkg
R0lUU19UWVBFUiByZWdpc3RlciBhcyB3cml0ZS1pZ25vcmVkIGluc3RlYWQgb2YgaW5qZWN0aW5n
DQogIGEgZGF0YSBhYm9ydC4NCi0gRW11bGF0ZSBHSVRTX01QQU1JRFIgKDB4MDEwKSBhbmQgR0lU
U19QQVJUSURSICgweDAxNCkgYXMgUkVTMCBmb3INCiAgMzItYml0IGFjY2Vzc2VzIHdoZW4gR0lU
U19UWVBFUi5NUEFNIGlzIGNsZWFyLg0KDQpUaGUgdHdvIHBhdGNoZXMgYXJlIGluZGVwZW5kZW50
IGFuZCBjYW4gYmUgYXBwbGllZCBpbiBhbnkgb3JkZXIuDQoNCk15a29sYSBLdmFjaCAoMik6DQog
IHhlbi9hcm06IHZJVFM6IGlnbm9yZSBzdXBwb3J0ZWQgd3JpdGVzIHRvIHRoZSB3aG9sZSBHSVRT
X1RZUEVSDQogIHhlbi9hcm06IHZJVFM6IGVtdWxhdGUgTVBBTSByZWdpc3RlcnMgYXMgUkVTMA0K
DQogeGVuL2FyY2gvYXJtL2luY2x1ZGUvYXNtL2dpY192M19pdHMuaCB8ICAyICsrDQogeGVuL2Fy
Y2gvYXJtL3ZnaWMtdjMtaXRzLmMgICAgICAgICAgICB8IDEzICsrKysrKysrKysrLS0NCiAyIGZp
bGVzIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQoNCi0tIA0KMi41
My4wDQo=

