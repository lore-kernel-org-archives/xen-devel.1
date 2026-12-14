Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA52F606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=oiyBisqG
Received: from list by lists.xenproject.org with outflank-mailman.1530702.1713362 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIX-0006Hg-MT; Mon, 14 Dec 2026 20:05:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530702.1713362; Mon, 14 Dec 2026 20:05:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIX-0006F5-06; Mon, 14 Dec 2026 20:05:25 +0000
Received: by outflank-mailman (input) for mailman id 1530702;
 Mon, 14 Dec 2026 20:05:22 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIU-0005l9-IA
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIT-00EeLX-Rv
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:21 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be6-e002-0a2a0a5209dd-0a2a45049da4-34
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:21 +0100
Received: from [52.101.83.137]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204c01-b57f-0a2a45040019-34655389f2cc-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:21 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by AM9PR03MB7849.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:18 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:18 +0000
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
 b=gIvvg0VxdEJYVuNhGSrmhg7HCEwfXZrqjI77ouoE6/Oz4nq1p49/+/MhAbnIGreyyrB8TC7arpAui+mMpi1OqDLR4G7lsvgCZhtay0PKkfhcHf+VSRiQiI0zWxDgsyhYO+PpiRFPJtkZveJQueZPf5QBhUKj6jf5pLE/0mfIeh41KfNja1qtls+mu23fO9BpPEkD3DM1Nbx2vCHFLaPCn7iSoA7L5E0rkPreytfbn3c7uGqrzQV6g2s4MhZZnefcl0pkg/MOqsQMKfRDV4qIO+tCPF6gxPU3ENp449/u632DI31ZEJcnu4zYLmyYcRHbH48csH3Ys55Kmtc+4n3V2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hht9wF5GGyrgEaUb0cuXIzOnxUai9XTP5JKsRHi28e0=;
 b=MB2hYOKXrPSFdNDvCMpOF5y07GTCrM5rxBbjwnlZx2hOPc2C4zXgJryGyMbnLlTZiANs/skjW3RrocTYy1c/oO8WYSi0SaT66ZEBQIHv0Z4fQ0YuKtyP7B5OOaZNkWD0ekftB6g5RRzeFVQ6gZuqPfYdimIuMyOlHbE0tFWLa5T4+4Otkw08c2Xq5g/JlMmzFuDV05nmtt+MgEy8swWrVQxgL68UL0Ly52EXvBIwWW6y+b+sRpoOR7+IuyXUKtktrOo91zq8ZgE7h4CMjGYs4fg0kfTt/A4ahPr5Z2w4ivvF5D5jlrCe1bRW0VkB5HXxPKR24pdcUBxxqJafEBsRug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hht9wF5GGyrgEaUb0cuXIzOnxUai9XTP5JKsRHi28e0=;
 b=oiyBisqGvI7+JMZL3y9CmLK6E+hNP9HhrMUjw67BLI2unShj/17Md8YBzcLwEc6r0BvikAe9TR8R/QEX+9WbgEfalpk7UHSuUtavWKvOxfxrwQQ+E3x0AVQts24sP5sqywv2zhCpLkRg0CfizA35rX4E8ADXzHj6X6ZHZPcCG+QbW5dgMfg53zgshNxKqISoEtDI22URAuhmzIuY6PDLx3+weBl53qYiUYQU73pPaYmNHxZ2y4v96hwevtL16iDx2JM+l0qrqq3LpYmBTSJ5GqdxTlfYDR3d4E6bz7czcZpv74E1gsOeIts5JnM8n8bijsRHOFCTGr3/vvC+35u1iA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Jan Beulich
	<jan@xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: [PATCH 16/21] x86/hvm: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 16/21] x86/hvm: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZr8sQJhirYhEeYv1+mECh4kQ==
Date: Mon, 14 Dec 2026 20:05:08 +0000
Message-ID:
 <bd52727a5d7272adbe9f38be1e3766118e2f06f5.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|AM9PR03MB7849:EE_
x-ms-publictraffictype: Email
client-request-id: 30c19009-ae40-4c11-bc0f-b2e4241af53c
request-id: 55780ac9-8ef3-42ab-b882-08df5a1d93c0
x-ms-office365-filtering-correlation-id: 55780ac9-8ef3-42ab-b882-08df5a1d93c0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|42112799006|23010399003|1800799024|56012099006|11063799006|261009223027099003|38070700021|18002099003|22082099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 tRPUPSTo/PWPxxmMrHp/i96y4iqozYlUCY0LfZKcCHowwF35RYhQG0G7LWPN4p/N6pj3j3UNeGknwfXBC+i93jEF0QkNcn1317ysGCIAXIKnte487ui/+rJYpQkdw8JM0tf8vAbyUvWPsTRDE4eEOTmRM3XDBk1z1yvnoDb9NH1YhL/2jGBaTdL2p0Uwm2LKgOen2SvAnIV6Bg2WhBSp3dQZay5+J1pz9a/K9QcjEr1U/GaIJZwtZ6Sjlioe3DgeTgq7RIW80mv1mzUwB5S1nGo+ulw1uAWajbMHs7pji1ejrZtB53adbg/9u5qFdt7ZcHD2KhUzMruBekDEhxxcAv4PwY3Zde1fJLL9uC5L0VPxrFa86DOuRvNEPp4Nx81ZUSkMIYeyuiRdo5Q6e4K4lo7ISHghQ0GmXfUDhTs6lr+YrFXG6qlpg9CyxI2sbmE2jENeIh+d/+0yyqIPb3cVL8d+INngoSRUDrbPSXd8kmtQj6oJNo38K5mAjntkNN/cZ5hEHL3aAWHH+a7yF0b1MHk3nH6MDcYjR1PMcf1hXMSTLdSbDTM5cozoHaxkbo9+7EjUNb/Uh4UlSPBSpFhfH2tTElRIASc4fPlC3CqNbIuoWCCl1ArFy1aMDA0KnZ9IFKYzmNl4IfH9R9lXnoE7kQcT4IvrBe2M1SmGiiTqiDCpmKkBxF0lsc+6XnkSINbwKgg7kjJofU9yVKy47FYZvsr02eMarprNF7BgFdd0K7A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(42112799006)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SzA1bkRnL05CZHg0TndtaUtUMWRWZnFzMlZoeklUNXBkUUxwb3JCblo3SnpR?=
 =?utf-8?B?aWptVzByWWxmd0UrSG5maDFyY1lHRGYwQ2tyb05UcC9iUDdJa2hEbyt0WkNM?=
 =?utf-8?B?T1VPSXo2Wm4zeG55VG4wTXBQWnNLR1NCQk5JN3Zkd0VjYmM5V1RXZ0VJWVFU?=
 =?utf-8?B?czFJME01eUNtQmtwak91TDVDazFsUEQ0MCtNSDRuL2dZY215OVhST0tVbUEw?=
 =?utf-8?B?QjdhQ3JGY3YyekxJSUxaM2dSUTFvdEdaY1V3S08rQWVYS1FqUUYwSFRQaU5C?=
 =?utf-8?B?MWRBK1lwRm5xS1AvN2ZCYXFmSjRiL0hnaENoSDdPdmlheGc4bkMxTVJYRXhC?=
 =?utf-8?B?WEdpcGhaVXJ6UEljVDFRUHdMSW51WDBSVWJRREZCQStDN0wzejRKeUx2aklV?=
 =?utf-8?B?dkgwL29Jb0k5enZnSSswSW1iVDNvYTJqMmw5MHUvYmF0dEpxYUJzeXp5c0Vo?=
 =?utf-8?B?RFJ3OFhLUzR1bENjUVcwU2czQVJQSmMrVmRQWFBZTDQyVFNpd2Vmdi9UZE5D?=
 =?utf-8?B?TlB2TXUzZDRpSzlWKzVQSzhTUkhpaGVVK0VSSU1Id2FrZHJxUVJoZEF6UGIv?=
 =?utf-8?B?WjBEbExoSlpWOTkwdzlpbk5nR3NHM28vdlNkcmVNTjI4dU1EV29QYlBGS1Ix?=
 =?utf-8?B?RFdkckZUYlhnY1picmZyQjhDV290UVNPU2FHMDRNd3Nka0MreUk0NWZJeHhk?=
 =?utf-8?B?NHJ2MWw5WGFrTyt2bEcxK2YzMGVDczFKQ21LYm9GOGhiY1VmZXhLQVpEdEhG?=
 =?utf-8?B?a3RoWEtvamhKVms2cVhFTG1FNTd2RFZHQ1JUYUU3SmhUYnhXcGFZNWI2U3VZ?=
 =?utf-8?B?c1RkbDNVQnJ1aDNWUzlVVkRZUERxaEpwMncwZkZ4K3JZaG9PSHBOanBteE1C?=
 =?utf-8?B?Uit5QnJscGNHZnF5cTFjb1Y1d3p4WkNWSE10ejllTlgxY3Z6ek82S0ZLUE4w?=
 =?utf-8?B?ZW51Zk9Hem9DYVd4Nmk3Z2FmZVhxV0dIZWdjVFEwaksyM2JCb05SZlhFSzdq?=
 =?utf-8?B?QmFKMWpaL1R6bjNnTkxhTmNaRXdlL1ljRDJBV3pKQVpjdC9SUnNvNElqRVVV?=
 =?utf-8?B?WWwxSlE0MEhKS1IxNzRLNDRERlYvZ3VFWW45TkU3Y1ZLQzgyclMzTGZKUFQx?=
 =?utf-8?B?dUkvRmRDdjBnRGMvdUk4cUI3Zm9aMnNCN205d1ByaVM1K0lzdFZtdTdSR1g5?=
 =?utf-8?B?QVdKUnRzWlZmUXpueWRWTk1KcXJYMjV2ZlozOERvN1l3cC9WV3NXa1pqSjdy?=
 =?utf-8?B?ZHV2dnppQktmRVNkMXZqam9xTTFlSnEvR3kwb09jK1pnbGFOTGxoQkR4ZGtu?=
 =?utf-8?B?TWJtZ09xK1MxZWlrSE9WNW1QdWdYTDFNUkUwZUtNUEFVWjZ0ZnRPaGZxSUds?=
 =?utf-8?B?bXpFMnQ4S2Z3aXlkWVQxbDVLWmNsWno2UlRTRDJNS3VZQ2Zlbk1vVm56Sjl4?=
 =?utf-8?B?MjJpaGFvWFkzOTYxcVEzbW9hRlR2dTVWSms2eEpibGNxSUFUSVFKWkhpeDRi?=
 =?utf-8?B?SnNNUktLWUVWTnNyVC96b1FhWTIwb1p6UUtISGRVdVFrZHRBZUpiSjU1L1BQ?=
 =?utf-8?B?QlpNajZyK3dRZVMzeVNwMkhzLzJKVXFOUDBJT2VZM1pZempwNDZqZEl2RjVa?=
 =?utf-8?B?QzVFcmlUaG1lekhkYTNna2dyWWlldlM3T0t4bXFWalhpKzcvNlMyWVJoMlBF?=
 =?utf-8?B?bEhqR3BHR1JJdHhPSENUVjBWY2h3SjNPN0FNODNES3RHTHlLYngwS092Q1BE?=
 =?utf-8?B?VGN2dUo2NmFLT1UzUnYxaHJCY2RPZ2hZS2ljWS80RWFZS1llYVNCQlpBSkk2?=
 =?utf-8?B?UFhqalZvMkVKeWVkSG1yZlgzSll5dnZlMDlMbXljeFBVbmFaRHhRaUd6RlBN?=
 =?utf-8?B?ZERSTUkrMU45SnZaWWlDZEdhZ3NwelBTTlcreDNFcU40RzFnRHJoWjRSNjJn?=
 =?utf-8?B?eXZrQWRyWm9UR0lnQnJyUTJvMmZmR0lnTy8yVVE2MERXbVVZZThBSlViWE5T?=
 =?utf-8?B?Vm10cVJNSERMMCtxSXEweFB6WHBHUVNuMEhFZWptNkc4UVdmZk0wSFdUdWlx?=
 =?utf-8?B?OHF6RWE4cGV2ckZwL2lmdm5XUlJrcVFVMGZkWXZONWpxbHlway9EeWlxVUJN?=
 =?utf-8?B?WkdsdENBeThENXkxZFpKR2dpRFJUV3EwM204R3JaRFpwRzRTZEJUOWdNMmpV?=
 =?utf-8?B?WmxhaWFYdXErVlhVRUJZcHArQWlOYXNERjgyRm5PTFBIbk5RVkU4aUNvOTF6?=
 =?utf-8?B?eUNiNVNROC9RUnBJQ2hZTWw4NmhrZlZJOXZaaHIyelc1MnhzanRZZVRldWZs?=
 =?utf-8?B?dFlMYnIyOWtrODNMZllTK1JxQ3RoRVNSZWdPQjVyZ3JtNFFnNm9RVkdISlNN?=
 =?utf-8?Q?1t4Atua/6ATkgsLo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55780ac9-8ef3-42ab-b882-08df5a1d93c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:08.4163
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yvB+l4WNZQLaeP0ay0zDGYJeCRLsFP41iZIYxCDDIQD9tLCZSd7PiqL6XBkxs12YdyFUq5BSG8axGRhDRmTg5keoGZPkh1p3mIkdEVudqZU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR03MB7849
X-purgate-ID: tlsNG-ebf023/1797278721-52AC8B50-CA80A6B4/0/0
X-purgate-type: clean
X-purgate-size: 1396
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aHZtX2NvcHlfY29udGV4dF9hbmRfcGFyYW1zKCkgY2FsbHMgaHZtX3NhdmVfc2l6ZSgpIGZyb20g
dGhlDQppbml0aWFsaXplciBvZiBhbiBodm1fZG9tYWluX2NvbnRleHQuIE1pc3JhIEM6MjAxMiBy
dWxlIDEzLjENCmZvcmJpZHMgdGhhdCBwZXJzaXN0ZW50IHNpZGUgZWZmZWN0LiBaZXJvIHRoZSBj
b250ZXh0LCB0aGVuDQphc3NpZ24gdGhlIHNpemUuDQoNCk5vIGZ1bmN0aW9uYWwgY2hhbmdlLg0K
DQpTaWduZWQtb2ZmLWJ5OiBEbXl0cm8gUHJva29wY2h1ayA8ZG15dHJvX3Byb2tvcGNodWsxQGVw
YW0uY29tPg0KLS0tDQogeGVuL2FyY2gveDg2L2h2bS9odm0uYyB8IDQgKysrLQ0KIDEgZmlsZSBj
aGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCg0KZGlmZiAtLWdpdCBhL3hl
bi9hcmNoL3g4Ni9odm0vaHZtLmMgYi94ZW4vYXJjaC94ODYvaHZtL2h2bS5jDQppbmRleCBmYjRi
OTA2ZWE3Li5jNDY4YzY0NGVkIDEwMDY0NA0KLS0tIGEveGVuL2FyY2gveDg2L2h2bS9odm0uYw0K
KysrIGIveGVuL2FyY2gveDg2L2h2bS9odm0uYw0KQEAgLTU0MjYsMTAgKzU0MjYsMTIgQEAgdm9p
ZCBodm1fc2V0X3NlZ21lbnRfcmVnaXN0ZXIoc3RydWN0IHZjcHUgKnYsIGVudW0geDg2X3NlZ21l
bnQgc2VnLA0KICNpZmRlZiBDT05GSUdfTUVNX1NIQVJJTkcNCiBpbnQgaHZtX2NvcHlfY29udGV4
dF9hbmRfcGFyYW1zKHN0cnVjdCBkb21haW4gKmRzdCwgc3RydWN0IGRvbWFpbiAqc3JjKQ0KIHsN
Ci0gICAgc3RydWN0IGh2bV9kb21haW5fY29udGV4dCBjID0geyAuc2l6ZSA9IGh2bV9zYXZlX3Np
emUoc3JjKSB9Ow0KKyAgICBzdHJ1Y3QgaHZtX2RvbWFpbl9jb250ZXh0IGMgPSB7IDAgfTsNCiAg
ICAgaW50IHJjOw0KICAgICB1bnNpZ25lZCBpbnQgaTsNCiANCisgICAgYy5zaXplID0gaHZtX3Nh
dmVfc2l6ZShzcmMpOw0KKw0KICAgICBpZiAoIChjLmRhdGEgPSB2bWFsbG9jKGMuc2l6ZSkpID09
IE5VTEwgKQ0KICAgICAgICAgcmV0dXJuIC1FTk9NRU07DQogDQotLSANCjIuNDMuMA0K

