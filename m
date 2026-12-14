Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CAE606A32C
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=b03tJKlD
Received: from list by lists.xenproject.org with outflank-mailman.1530943.1713523 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdF43-0005CJ-MA; Mon, 14 Dec 2026 23:02:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530943.1713523; Mon, 14 Dec 2026 23:02:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdF43-0005Al-IO; Mon, 14 Dec 2026 23:02:39 +0000
Received: by outflank-mailman (input) for mailman id 1530943;
 Mon, 14 Dec 2026 23:02:38 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xdF41-00050H-Th
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:02:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdF40-0047f9-4C
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:02:36 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b207572-2eae-0a2a0a5409dd-0a2a4506c19c-28
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:02:36 +0100
Received: from [52.101.83.107]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b20758b-195a-0a2a45060019-3465536bae37-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:02:36 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by GVXPR03MB8307.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 23:02:32 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 23:02:29 +0000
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
 b=L9j6u9jP8HByzDEh4Yz/AuWHh5lu+iqdhGAAFcrAu2+ApbvJTgZSqnB5H+zRKa++gtjs5CcB7u23uY44FTwejSSTW9c3CKA0yb9LPbbJv6YlqN/X6ejIqiACVh3t5UBbf8tb540dx1Wp0Nx8KWgzI09fvO9bxDhf5Btag6O3mkqYDY/NcgmlJL+OBaOzjOfddoG4lIhGiWNR5xOBX27D70uaQycwKevSRmkTSdnJAWP1vBeIhDZGJ9GEJciYVZDHe8K2XjWVFZB00eGHs03byK/n1NanKZ8wzCXvQaaCbiW1kfFnrvSgH4QEsAIrjf6AW6iGHvlPg6sMSPGTmlIAuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=22hvl+yda+8X79rDwTF4d0mvCNTvZaw72UQGBQU4X5o=;
 b=up8lycAWQ8FcRVGGt46vOGI8/nMBYQ2MGogb3RFUdhb3Lon4+T4pToI6OH0w1ddXMqaPKMN9cJey3MO6nbvMjXgQGZgAdM7wtLQNtogaEMaUlqyUSD0yG5DykhY3TQ6UyzyMEyO3dCPfV+zRu0NnozPwfjO/GwZk6jszMfvJUp1t3a43A6RV9A3JWWbhBFiI17J5LvMgUlzQ9pw6xF8evMmlmdHA4+tWtM/WmQXVMI6PCgWht1MV1KOq1tSYsF/7gWYiVOAAnGe1+pHhCH/orQuC8ULvCyl4wE0Qwvbn3lbia3p641IpIvbT5UtpXf0RaSF73gDO9bAM/cAkHOVgqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=22hvl+yda+8X79rDwTF4d0mvCNTvZaw72UQGBQU4X5o=;
 b=b03tJKlDeimAm31e/MLjA8wIJxBrMmVwjX2tLZPtVYHpxAOFjfw8+wMi4TYdqykGxLPUX1UMwyb8jChmuIzlfqcan5p3OvdrglXK1ggNFjp4Huq8YXx4hYveFM7qQBGnHC6SXpdQb3pta2HGwpIdbnaFvLNF2wb4AWPlwk+J7IAakUsFyQtuttXfGzk0jXrNFYueTJFGBG7QBMVYIGtdgVI5aQ1gwxjXubUDhOB6D8tVVapmk6N/xJwODXEZotZ+yBTtUFV0YBxfSW9IpDw5IsdVBtgM8wnXWfnEDnU64Hc1QBe0GRUtRzSxqP9Io/QrHwHeD6PMcXsXXY9XhzBNvw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>, Community Manager
	<community.manager@xenproject.org>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
	<jan@xenproject.org>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>
Subject: [PATCH v2 0/3] Document Arm Suspend-to-RAM support and add reviewer
Thread-Topic: [PATCH v2 0/3] Document Arm Suspend-to-RAM support and add
 reviewer
Thread-Index: AQHdjB8x7iLCb/IIMEG6IINtidSleQ==
Date: Mon, 14 Dec 2026 23:02:29 +0000
Message-ID: <20261214230142.177925-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|GVXPR03MB8307:EE_
x-ms-publictraffictype: Email
client-request-id: 234513d9-c8d8-46ad-8d49-b361de6f9158
request-id: efa82fdd-eccc-4219-0f89-08df5a3653f3
x-ms-office365-filtering-correlation-id: efa82fdd-eccc-4219-0f89-08df5a3653f3
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|38070700021|18002099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 VaDjl8CEXRzkJu+Hk3wv+NjfAP4FCFuWJ05PUgaH5hwNx/5wM8iTfCi63PT9dvrFCzZULBFTjIU5HPdTm7kfi2eiwTuVvc/pabqjJ3jzM8aOs3yyMMw5zgrFVadKDhbjJTPJiq8/ZZA8V0AEn7YnO9Z0Ez3x6X+Xq9Q0EinwVy8puG2s01La+NMHCEVlMrPGBpik1CQ/rI2gMakhmuliAmIH78EAFPAOqXK9lqt6KYg9mXCVY1CowAXEqo/TijQnBqA2LEKB9V1t6UQbBFtZ2CbidDqp9sdHzcKY4FaTQlrMo9QMDqszmxRBe6SH8HO0k4+OUS/RSAyFLNfDNVMOu1UUCQGKq10iNE2vxypJKyGQ/VZnClB2EwoQbOaE2tNwj6oXY8o9HHKNDU777xpYnJ43/ZCM6lpzdFgphswqi3leFQapCoWNj1B5dK7gt+bt1HivFY6dd9eXzyogTQzd1ahhkoYlBGZ5hN8urPWMJ36iIT/ZsdSbwsjrTh/JiKIP7zGaJmNaL7ZkUCXvEvwFa6O7C01o6PM2aWKgFwWeVuBdUe0Ivl6dkT2P6NF+h7sKLCLH4IRKQMcHcBYzIKF6J4EgnifKbVWi6w/3sKmDwowIzN++6Mvy56woXu7eVSt6z3ZfKc3r9oWkbDp+C6sPdx32sZF7zSMVK64721+znnPUBaH7/SrtCJe5D4GH/OLPhxIX8egOPLtFnNw5vnbs1D/ka9O6a9/aPd8GCNb9ol0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(38070700021)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZXFNN1l3dFUreVY0a0xQd2dzNXcwU01sQkdIOFJaekpXUzdWWTQ2SmVRbzRu?=
 =?utf-8?B?NHUzT3dJR1dsME1Db1Uwc1VMdUEvRllRRHg2QWRySkRxQVhNSzZoM3ZKRUdP?=
 =?utf-8?B?bG93NjZIekJmcHlnR00rU1BwQjliNlRvM1hjUVJRaEJZM0lvR3BxMWsyUUVJ?=
 =?utf-8?B?UjQwbytGWXBzNXh5Q0hPY2NZREdoV1RDQmdheDRDYWR0ZzNoczRNZFhQd0kz?=
 =?utf-8?B?N3BrNmg4S0U0R0ZtTDJGSy9yNXdUVEZoZzYxYUhGaFZ6ekNENDFnQ3lxb2JK?=
 =?utf-8?B?MENiVDdNMUJXN0R3UFZrYVo3Q2QxaGtUdklpRmxFOUJsNm8rNzB3Tk1UaUxy?=
 =?utf-8?B?NHlURmRNN0pselB5TkxwbU1VL0RUS3VocjNFQU5NWS9rbFdJZHNQSGY1Rm9Z?=
 =?utf-8?B?MVYzNEJRMzZhb1FWU2l2WGFBdGJlc3h2ei8rOHZwUW9GazJScjJuMkVSY3FQ?=
 =?utf-8?B?dzdmdEk3TW1TU0ZieElmWHVzcWZrZFJXSW9lOHV1Z21KRmp6K2w1YkJvZnc0?=
 =?utf-8?B?VFdjUXJaTm9UZyt4Q0pSOXhiSUFnbWRQR3pham1wdGozUE9tcUNmTUNIZnZT?=
 =?utf-8?B?T29UNHVaMHFzbldZMnVva0JTelBTODN0VXVZOFhPVkpkWHo2TnMrMGZ6cVVM?=
 =?utf-8?B?YXRMajYraGxZdjVKNlhIK1huV1JiM1VNVGl0Njg1K2x1MUtTbXRMeDZlSVlW?=
 =?utf-8?B?eVpWcVFqWEpmTzFRRm1rVis5dXRDeGtNeXkrcE9pVGVqQ3FKRnZESlVKbjlh?=
 =?utf-8?B?RzVsZWFMSkRSSFFrbjdDdFRFRzMxeTMzL1BYbFJCR1dJZCttcTZtMXdMWDhM?=
 =?utf-8?B?WENXUXVhakkyZHNFazBPV3pnc2dSakxQZEFmUS9sSkwxVXRkZWpQYU1zd0t5?=
 =?utf-8?B?RWIyNVprVGtxMU84RjIxWFRYQlFjSy92eUZXb1YwRlNydnYrNFRWdFdJRm9v?=
 =?utf-8?B?Rlp0V1NqM3EzNlNLb1YveUF6RHMzQ0cvYy8rSG8wMEFOcjQzWnlJeGtHU3VL?=
 =?utf-8?B?cG84S3lra0I5dlRTR1pJUUlGY0dOQUhHUVBlcVNEUzRkLzA2aGFtQ1NuZzBi?=
 =?utf-8?B?RGpsb3dkWGp4dXM3WWk4NnAzK0VCS1B5UUNaMXVEdUdXdlBaZHBVUUJqVmJa?=
 =?utf-8?B?VGEzTUE5TWVRZkdCbFZ4Ty9hVmVOMFNUbGtqZUJGOWdvclp3S0hHSzBiSnBs?=
 =?utf-8?B?RDliNnh4TVRZUDM5QzFLU2p6UVE2SE1ZbVkxdnFLSTB2cWZBZFBqMEwrYk5C?=
 =?utf-8?B?T2M5SzA1VktRZHU4RlJJRE01Q1cyMGNhTUgxTFIraGI2K3BJbnAvVXpyWkhK?=
 =?utf-8?B?WHJpK1FhTUZlb1pLOUxCMmVQSUtsM1E1aHd1d0MvM2xoNEEvaW94MWRXOTUr?=
 =?utf-8?B?TE44MmluSEZBZVpaMGFBcUUvQ1dXOWc3TUFwRHN5aW05YVE5YVE5ekhZM1BH?=
 =?utf-8?B?ZjZiM0pPcm1TTEEvZFljT0lMVkdaMlBQQytlUHZUVjFkK3p6c1pMakpMcGFI?=
 =?utf-8?B?Nmc1a3JHaUIzaXJxUCtOYVhkUWw0aDhaaHFIemlHanVKNklDVFpwZk9lcEww?=
 =?utf-8?B?djN5OU5pUGxrUVowSThWMERlNzFlNTI1S0dnZStRenJLMjRxMnBZU2FlYXZN?=
 =?utf-8?B?MWh6ZTNDc0t6YVdEenBqOEFpV2tPMHIwZ0RpaVZBQVdtbzJNWkRJY0RjbFly?=
 =?utf-8?B?NXhCZTVlb0ZSOERUTHhQbVdHbXJ1WWEwVlp1SjNsTDlJTUpYWk9Qa2hHaDI2?=
 =?utf-8?B?TVIyZW56ektRZWsvTHY3YkdWbzl1bUFIdTNSVGdnTEVsVktXVXQxVFFMNWdM?=
 =?utf-8?B?d0c4YnB3SC9WTytqdkozYUp2Vjhad2dWMWNGNThLcnROb254NndYMU8vNC9W?=
 =?utf-8?B?WG9xa3I2WTlnN3lqVjJnelNnbUFyc3VZVS9tZ2FvT1V6R1ZjdkVoaFN3Zkwy?=
 =?utf-8?B?ZTI5VEgrSUdGczhNNVJGdk44YmcrY3BwMXNEKytVcG9pcDl6SVRCVUVNWmNp?=
 =?utf-8?B?Y1ZvV3FrbnBtejFpeGdqWjk3NE0xZnpOVys4Q1BFUzBzVWFYNFZaWmJsalZJ?=
 =?utf-8?B?Y1dXNUlyaVk2UUJWWnh2bkZ3VnphUVlHUnc4TEFKWGJMOFBxNGo2cGN2WVNv?=
 =?utf-8?B?eUg4UU9wRVNEWWM0ZHJQWEIzWjl1TnpKV3JLV3RUK3RUdGFPUURuQ0xrMkJM?=
 =?utf-8?B?c25ENVJUYzloUzcyV29oSUkxeGZtSzlqSmlkRVN4eUVWQ0ZiVXBoeXc0R2px?=
 =?utf-8?B?cXV1WmRuN2UycDJxcndLZUh5VHc0QjU5c2hmbnQ1MmVxUmF0YlZ2em9UUHlY?=
 =?utf-8?B?VGRrdENrN1FxYWd0dDdwZmdmNUdyOUh2ak9iTWROUk90bHVMQVduUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efa82fdd-eccc-4219-0f89-08df5a3653f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 23:02:29.2188
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: M6z93lye12VIMv/e5c2YH+VwT/Xq5rkG7++Md2aMshsDy8+h5lmUczDrScR33lYIGlfSEYeHPlwGoT1k4Kj6sA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR03MB8307
X-purgate-ID: tlsNG-16d1c6/1797289356-FD20877B-02038CE5/0/0
X-purgate-type: clean
X-purgate-size: 1400
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rm9sbG93LXVwIHBhdGNoZXMgYWZ0ZXIgQXJtNjQgaG9zdCBTdXNwZW5kLXRvLVJBTSBhbmQgaGFy
ZHdhcmUtZG9tYWluDQp2UFNDSSBTWVNURU1fU1VTUEVORCBzdXBwb3J0IGxhbmRlZCBpbiBzdGFn
aW5nOg0KLSBVcGRhdGUgQ0hBTkdFTE9HLm1kIHdpdGggaGFyZHdhcmUtZG9tYWluIHZQU0NJIHN1
c3BlbmQgb24gTU1VIHN5c3RlbXMNCiAgYW5kIGV4cGVyaW1lbnRhbCBBcm02NCBob3N0IFN1c3Bl
bmQtdG8tUkFNIHN1cHBvcnQuDQotIEFkZCBhbiBFeHBlcmltZW50YWwgZW50cnkgZm9yIEFybTY0
IGhvc3QgU3VzcGVuZC10by1SQU0gdG8gU1VQUE9SVC5tZC4NCi0gQWRkIGFuIEFSTSBTWVNURU0g
U1VTUEVORCByZXZpZXdlciBlbnRyeSB0byBNQUlOVEFJTkVSUy4NCg0KQWxsIHRocmVlIHBhdGNo
ZXMgYXJlIGluZGVwZW5kZW50IGFuZCBjYW4gYmUgY29tbWl0dGVkIHNlcGFyYXRlbHkuDQoNCkNo
YW5nZXMgaW4gdjI6DQotIFBhdGNoIDMvMzogRHJvcCBhbGwgSzogbGluZXMgZnJvbSBNQUlOVEFJ
TkVSUywga2VlcGluZyBvbmx5IFI6IGFuZCBGOg0KICBlbnRyaWVzIChKYW4gQmV1bGljaCwgU3Rl
ZmFubyBTdGFiZWxsaW5pKSwgYW5kIHVwZGF0ZSB0aGUgY29tbWl0DQogIG1lc3NhZ2UgYWNjb3Jk
aW5nbHkuDQotIENvbGxlY3QgQWNrZWQtYnkgdGFncyBmcm9tIFN0ZWZhbm8gU3RhYmVsbGluaSBv
biBhbGwgdGhyZWUgcGF0Y2hlcy4NCg0KTXlrb2xhIEt2YWNoICgzKToNCiAgQ0hBTkdFTE9HOiBh
ZGQgQXJtIFN1c3BlbmQtdG8tUkFNIGVudHJpZXMNCiAgU1VQUE9SVC5tZDogZG9jdW1lbnQgQXJt
NjQgaG9zdCBTdXNwZW5kLXRvLVJBTSBzdXBwb3J0DQogIE1BSU5UQUlORVJTOiBhZGQgbXlzZWxm
IGFzIHJldmlld2VyIGZvciBBcm0gc3lzdGVtIHN1c3BlbmQNCg0KIENIQU5HRUxPRy5tZCB8IDUg
KysrKysNCiBNQUlOVEFJTkVSUyAgfCA1ICsrKysrDQogU1VQUE9SVC5tZCAgIHwgNiArKysrKysN
CiAzIGZpbGVzIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKykNCg0KLS0gDQoyLjUzLjANCg==

