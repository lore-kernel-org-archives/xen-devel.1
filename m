Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C548E606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Azv9/L0/
Received: from list by lists.xenproject.org with outflank-mailman.1530653.1713260 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI6-00029m-L4; Mon, 14 Dec 2026 20:04:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530653.1713260; Mon, 14 Dec 2026 20:04:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI6-00028U-FE; Mon, 14 Dec 2026 20:04:58 +0000
Received: by outflank-mailman (input) for mailman id 1530653;
 Mon, 14 Dec 2026 20:04:56 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCI4-0001oY-Bg
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:04:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCI3-00FglX-Of
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:04:55 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bc9-8faa-0a2a0a5109dd-0a2a450ade7e-36
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:55 +0100
Received: from [40.107.159.127]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be7-f2d2-0a2a450a0019-286b9f7f620d-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:55 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by DBBPR03MB6905.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:53 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:53 +0000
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
 b=V99yD75H0s9ZLuH+AqKluQKwpbLBs5n492IPEkPODB4XLgl0obLc5PBFCyUiKCNKzWi1ofX3V/a6yfxiO3G2pHP0HJDKaf5zQGSclSiFMjydXhQGZDxOt28MOatm7wssBXAWd9qPB/G8qV/lVYSbfS9bFFyzUUh0m9t/Vu9yo2udkZYVJ4X31zXhTUJaIUl2b1ki757ikd5YnOa+A9vvatT4uoaazlmWaetYbLNqs+t4I6WmNzfbUIwzIwJWK4+tDg3WpZcMgE1U5H/MDN4ahTWXHxg/g75j6gs2lTqtzystT8v6c6lq8PGs4/KLUKXqCgAXkA44hL+KGk4W5+VkLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bVIUfTnqzaMEfnqnRX0v8PHBEsi4YTHdChqoSVl9u9k=;
 b=bqbNFyiYndyKDtiJS/BHnDO947zph2iMen81l9dOu4qDhAZ2Tgk8Mr4cgPQCdZiEMsfjmLuOauER4Jsa/DP18cO+8wPUQGhLIsZDX0jJX9a6zKBCYfAK7nKYl7eMCkXCKRxh9vt/VLjMl3EdtTutQo8vLhniDTJ2+au68sXBD3DxfEkknPKp5EfgFlGLSME6ZpPZDsgF+/zes7rg3I3ylenDU5TfR2q8xc7FpbuE6+J0MZwe6fKf6SXb0fM8BnvOqhFHQ38JpKZ1a6CzmhlY+acIQn2g4VkuJ5N4RWJF8R5EWK2boe/D4sKNcsRiz/vf69ca2BmhPDKMLLcGmoVXXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bVIUfTnqzaMEfnqnRX0v8PHBEsi4YTHdChqoSVl9u9k=;
 b=Azv9/L0/yjmY2+a5IUad5wSj5FSUKMyF69dItOx3IHwbgqH/jqXyw0nlimIqd5fekCDJ5LinYiUnApblzs839nsqt8OdW3E4eboW6yf7sFj0OhI6UMlHW95uXiRDQTJ/tx2hJbArxuFgNooqrN2i1TQNvvcEFRbDgRuVnhwd9kt094MUCp85ggdAiN1yJUH8z+UIqoqUzSoXGoivo26WNvgT3MSEIzxLY74DH9TFIGw41xSGj0tNW5uhi/qCyqi9tDY4nZW79XaLC154Ig2vKbHFbWMkolZC+kg0sq9nzA7ihboXIvdPu8NiaSbOjDU3kD4NjsIEDfl7pfFoprqAjQ==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Nicola Vetrini <nicola.vetrini@bugseng.com>, Doug Goldstein
	<cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste Le
 Duc <baptiste.le-duc@vates.tech>, Dmytro Prokopchuk1
	<dmytro_prokopchuk1@epam.com>
Subject: [PATCH 03/21] eclair: update the Rule 16.4 enum deviation
Thread-Topic: [PATCH 03/21] eclair: update the Rule 16.4 enum deviation
Thread-Index: AQHdjAZhEutAx7h2FEWN1ufFqHxZOA==
Date: Mon, 14 Dec 2026 20:04:53 +0000
Message-ID:
 <4652d5ba64c21ba250e1de0ea88b300340d94816.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|DBBPR03MB6905:EE_
x-ms-publictraffictype: Email
client-request-id: 196cf84c-dc60-4d89-9303-bd06758034f3
request-id: 220efc2b-9910-41fd-e941-08df5a1d845d
x-ms-office365-filtering-correlation-id: 220efc2b-9910-41fd-e941-08df5a1d845d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|376014|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|38070700021|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261021135927099003|261022105027099003|261026121527099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 t8u1vmsYFdKDB2d9spBRNau2ESm+29UWv6pl0oR68OMlr9ZyaeLOQWl4TjROHSKVdH5nQcsgaMlsCWsqrAt3AGG3tzA+UndzPiz/qYgSIXgcXRY+txLsNFBx4Zmyrx+9PNjghaWHVqk2TNNWB70k5FlOZUbLayLe40xqDQ0d0Es0kt6PLrESkxqExLp6pVeUhVKv5GxtPnwZjWkm2M02zE7lnJ0//NwYy5C+fAQ0011632y/5bTahgKu/Pf6e1nGdg9de+LInmnfkopC+Hrdy85UL2RCL/YQKO9SH54A372kBqSHKQOID+oqBmdo3hJUvk6aLRc2e0Ne2+fglH1IBSINLjpTVED7MdOVZ4HhOt6NenPgk937hrphNE64oklxkhadFCksKZxlXr5n+btWIR5tZXnThua33ijrQ/CWb7bmautS2I5nd6dWlmDr8nEmSziSN3yhgSZj8IZFNXTea8labpRx7BzXU7lGVMGCW7u4sadQ0X18yvCxA3ZqbMXI2wM+rcZVzAFGKKpH23awMtvjtalzkoCnqBTB1DcmBqi2lJJBPQv1HTg472nbYEAjhx4m3qwuPDtED2gTlIppYARzX5FSXBxBtNiauiLAa/YxC/2VlxNSHd5FJa9JnMU5K3x629zvz9UxzfPQL5N28nYf6OtF0Bema30wxyPXorm8Ttao2gncisVN2cC79Y6NpdJFlcDxZk67KkVP1rpzzimPnLcOzyTT/VcsuNMe/fE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021135927099003)(261022105027099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M2tMMWNZZFpFWU5OY0pLcVJ3K2k3N1dlUjcvek9NTFZWdUxJZ0UyM1hkSUNY?=
 =?utf-8?B?eEdTUEFuQ0pYTGJBcWNGZDMvZWFRdDUyalZRcW1WVW5xc0ZldTlEUk54RVVD?=
 =?utf-8?B?STN3a2JoM2QwcmY0akR4L2Nzby8vN3Jibkt0cXRGVk45MDBsQnNKQzVRWVpU?=
 =?utf-8?B?bVdLMVlOUVVCVlpCTVFieFgzZXI4SEZ5cDMvZjlNQ0o3M0ZIQ3ZxUk82Ti9k?=
 =?utf-8?B?Z0V4VTAxTlpveFBLUW1Bd2h2am5qSy93Vk40WXJRM0YyUDRvSzVVWGRNY3pU?=
 =?utf-8?B?akZERUhkOWEwdDUxQXdMZEc1Q0plSzVJSU1Ha0dpRWZYRFZHYmdqejYybEF3?=
 =?utf-8?B?QjUrZTh5YXdHQ1NyZU1NbW4rWmVRMktEblROUldZRGNzQXlETi9wYm5qTEp2?=
 =?utf-8?B?YlZBUUVOVHI1aUsvdkdub2NzbzE1U0JBTW9NamcvdHlyQmtYU0ZRL2ZOUW1n?=
 =?utf-8?B?Zml6Mi9LTWFwYUQySGo3aitXMlNqUjVVa3N3eUxneEx3aVVPOXRUODlsRm9w?=
 =?utf-8?B?eWU3MGJwWVU2emZmbmV2ajdlY1ZZZHFJU3BOV2JKY0pPNUdCckY0RFZvTlZp?=
 =?utf-8?B?amdJWjRrMXZFcWVLWng0UEVOR3Y4aE1MNzF1NWkxVXdseVFDSENHKzJvWEkz?=
 =?utf-8?B?dnRKZkFrN0o0TG5oSmFFeU1vQ1NYUkFPUU8yTmF6cGpWZC8xaEJtTEJMc3B3?=
 =?utf-8?B?VGlKcUsxM2orc0pPUU51bVhMRFlUQWlGeU1xZ0srWnhWOVc1UFNXSDZkN1Y3?=
 =?utf-8?B?QWlDRzVnV2RFRmkydkN4bWlTUkVuYmdGYU5GajVPbzMwcGxOZW9VZ0x1ZWZq?=
 =?utf-8?B?THZpak1aenZSQWFTR3JrL2hmLzdDOWQxZjlIZUJOWkoxUW5UUEp5NVBySDNS?=
 =?utf-8?B?cklIeThLaHFlcTJGMmtYZWw3UTg2NzBzc2dTVjV0eko1MTVKQU9zSGV5dzRq?=
 =?utf-8?B?VkkyemdaZ3dJaldoUi8yTVhQbUQ5VVlUU3NrNm1UK25yYXBMeWFQMm9RU0J0?=
 =?utf-8?B?OEk1NTlzSjBLRUZsVU9pNCtTZXZ0aG41clNqU3hWMUt1dDN1YTJaclI0RUVG?=
 =?utf-8?B?T3NWV1VycXpUZTZFb3lyallCQTBsa2V1VVNqdFA0VHJweFJRbUJiMmlqMnFR?=
 =?utf-8?B?YmozZTVVY0FMKzVNMWQ2WEpkOUJkUVpMUFhkWTJmWjdYRmxDdi9XUC9sM1FC?=
 =?utf-8?B?ZjRldmpSOTZ2aldOU3dBYU44SXB6anlOYWtJMzc1UTUxdFU4a0U5VEowRk9x?=
 =?utf-8?B?cFljVEFTRHBOaGxZYk0rWW4zVlRQYWhTUXl3ZEs3RVJNZS9ubGp6NXpXVjlz?=
 =?utf-8?B?TUk2T3JjODZORllQKytkbE1XcmdjakprYktteGU4VElKS0N1cGM0YlJROTZW?=
 =?utf-8?B?UHNpSSsraDJlNVF1QTNKMzltTm9ZU1lhUVQ2dlFTY3Q0ZjVYcFNvTWRqeGpU?=
 =?utf-8?B?OHFVYkkrbUpoMlFwZzUzaDlsT041RWUzdlVRakdPMlNiMmRqdXp2WldSZlBJ?=
 =?utf-8?B?SHJkTHQrK2YwZzhJUzRLL0NWdWZiZHJ0V0Z2bG1vSFB3b2ZPSm9VUzk3UFVO?=
 =?utf-8?B?a2wvK2RCUExrYlF2dVBQUXdPa0tEcmtiRXk2WS9VaGZjTmhBc3d5OVVqcEc4?=
 =?utf-8?B?MDArYmpSZVF6UDdiRmVRQ0tZOWI2KzRUUmtCL0hGd0xiMkloRWwvb2txTjdp?=
 =?utf-8?B?bGp1SEVwQ3pLMDd1dTJXQ0RJZ1lya3VVTEI1dFdKWkhrMXJQQkdrSmJIUXpY?=
 =?utf-8?B?ZmI5cldON1NYak9FUmkzRkpETGlhMitKT2hYWGIrMkdITHAxU3QrTU1NVW9S?=
 =?utf-8?B?Y3hPSlp5a0VaUjI2N3I3T2VRYXY5L0kvN2JRWXgyTVBvd0tBOHZodWdmWkFR?=
 =?utf-8?B?NS9ObUNPRmdYT3NsNERrcU5McVFJd1RhV3h2YkdUQ0RlRXNoOUR6cmd2SVkr?=
 =?utf-8?B?THdVcTFJK3BNOFdWQXduNGtJeDh5TnNFSjdqaWViRTh2dmd2VGFaZVZsZ01k?=
 =?utf-8?B?bDJ1U3owRnFTdThOc3JDUDhNZGMrUHoxRzlwOUpOUm1nMTdSeHdYZjZIMkdm?=
 =?utf-8?B?U3F2akFVVEYyaXlvMXJieVhaVkhGaFQ2M0JSVG9QUEV5cTZPU0tmN2k5eDJi?=
 =?utf-8?B?RzgwS0ZwRXZ5WC9qcDFYQ0I0enFhYWhpV0NUbWJicW9qay94OHhLMXU4QjI3?=
 =?utf-8?B?SThRR25aaWNSMVRXUGhGaGpHNnMrRDJsaExUcHhlTkRQUDZvMlptcmRCOXlx?=
 =?utf-8?B?NWczVWtocWNQcnJKdCtFZXdvRFZrMmdGWTJhc3p2QksyVlFrQWNOUHJtZ0sr?=
 =?utf-8?B?YnlRWEkvSzdYVENENmxtT0RIZGNDU1NHeUZLd21UdEZ0MzIydWViRFpZQ3hk?=
 =?utf-8?Q?gBodEBNlbSAst7/U=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 220efc2b-9910-41fd-e941-08df5a1d845d
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:53.0698
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nandYJjUg/9VmJr1L330FZ6bkX2rgGx6Lgk6fZdvE9AC3b3ps03JeYA2pnCwZkvELC1+Hvko2HWgR+LA8CXTcPkJJAQ2ev9Zdgqat+pc/oo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR03MB6905
X-purgate-ID: tlsNG-4011c0/1797278695-532D8CFC-737F5434/0/0
X-purgate-type: clean
X-purgate-size: 2230
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTmljb2xhIFZldHJpbmkgPG5pY29sYS52ZXRyaW5pQGJ1Z3NlbmcuY29tPg0KDQpFQ0xB
SVIgMy4xNS4wIG1hdGNoZXMgYW4gZW51bSBzd2l0Y2ggY29uZGl0aW9uIHdpdGggcmVmKCkgcmF0
aGVyDQp0aGFuIHR5cGUoKS4gVXBkYXRlIHRoZSBkZWxpYmVyYXRlIGRldmlhdGlvbiBzbyBzd2l0
Y2hlcyBvbg0KZW51bXMgc3RpbGwgb21pdCB0aGUgZGVmYXVsdCBsYWJlbC4NCg0KU2lnbmVkLW9m
Zi1ieTogTmljb2xhIFZldHJpbmkgPG5pY29sYS52ZXRyaW5pQGJ1Z3NlbmcuY29tPg0KU2lnbmVk
LW9mZi1ieTogRG15dHJvIFByb2tvcGNodWsgPGRteXRyb19wcm9rb3BjaHVrMUBlcGFtLmNvbT4N
Ci0tLQ0KIGF1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRpb25zLmVjbCB8
IDIgKy0NCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkNCg0K
ZGlmZiAtLWdpdCBhL2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRpb25z
LmVjbCBiL2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRpb25zLmVjbA0K
aW5kZXggNmY3NmQzYzU1My4uODkyZDJhNjQ0YSAxMDA2NDQNCi0tLSBhL2F1dG9tYXRpb24vZWNs
YWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRpb25zLmVjbA0KKysrIGIvYXV0b21hdGlvbi9lY2xh
aXJfYW5hbHlzaXMvRUNMQUlSL2RldmlhdGlvbnMuZWNsDQpAQCAtNTg2LDcgKzU4Niw3IEBAIHNh
ZmUuIg0KIC1kb2NfZW5kDQogDQogLWRvY19iZWdpbj0iU3dpdGNoIHN0YXRlbWVudHMgaGF2aW5n
IGEgY29udHJvbGxpbmcgZXhwcmVzc2lvbiBvZiBlbnVtIHR5cGUgZGVsaWJlcmF0ZWx5IGRvIG5v
dCBoYXZlIGEgZGVmYXVsdCBjYXNlOiBnY2MgLVdhbGwgZW5hYmxlcyAtV3N3aXRjaCB3aGljaCB3
YXJucyAoYW5kIGJyZWFrcyB0aGUgYnVpbGQgYXMgd2UgdXNlIC1XZXJyb3IpIGlmIG9uZSBvZiB0
aGUgZW51bSBsYWJlbHMgaXMgbWlzc2luZyBmcm9tIHRoZSBzd2l0Y2guIg0KLS1jb25maWc9TUMz
QTIuUjE2LjQscmVwb3J0cys9e2RlbGliZXJhdGUsJ2FueV9hcmVhKGtpbmQoY29udGV4dCkmJl4u
KiBoYXMgbm8gYGRlZmF1bHQuKiQmJnN0bXQobm9kZShzd2l0Y2hfc3RtdCkmJmNoaWxkKGNvbmQs
c2tpcChfX25vbl9zeW50YWN0aWNfcGFyZW5fc3RtdHMsdHlwZShjYW5vbmljYWwoZW51bV91bmRl
cmx5aW5nX3R5cGUoYW55KCkpKSkpKSkpJ30NCistY29uZmlnPU1DM0EyLlIxNi40LHJlcG9ydHMr
PXtkZWxpYmVyYXRlLCJhbnlfYXJlYShraW5kKGNvbnRleHQpJiZeLiogaGFzIG5vIGBkZWZhdWx0
LiokJiZzdG10KG5vZGUoc3dpdGNoX3N0bXQpJiZjaGlsZChjb25kLHNraXAoX19ub25fc3ludGFj
dGljX3BhcmVuX3N0bXRzLHJlZihlbnVtX3VuZGVybHlpbmdfdHlwZShhbnkoKSkpKSkpKSJ9DQog
LWRvY19lbmQNCiANCiAtZG9jX2JlZ2luPSJBIHN3aXRjaCBzdGF0ZW1lbnQgd2l0aCBhIHNpbmds
ZSBzd2l0Y2ggY2xhdXNlIGFuZCBubyBkZWZhdWx0IGxhYmVsIG1heSBiZSB1c2VkIGluIHBsYWNl
IG9mIGFuIGVxdWl2YWxlbnQgaWYgc3RhdGVtZW50IGlmIGl0IGlzIGNvbnNpZGVyZWQgdG8gaW1w
cm92ZSByZWFkYWJpbGl0eS4iDQotLSANCjIuNDMuMA0K

