Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA126606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=mjN9Gm+X
Received: from list by lists.xenproject.org with outflank-mailman.1544063.1719437 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfcmO-0002R3-KH; Mon, 21 Dec 2026 12:46:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544063.1719437; Mon, 21 Dec 2026 12:46:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfcmO-0002QZ-GS; Mon, 21 Dec 2026 12:46:16 +0000
Received: by outflank-mailman (input) for mailman id 1544063;
 Mon, 21 Dec 2026 12:46:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xfcmM-0002On-CP
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:46:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfcmL-00CidZ-P6
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:46:13 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b291f6d-bab6-0a2a0a5309dd-0a2a45019030-40
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 13:46:13 +0100
Received: from [40.107.130.141]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b291f95-5bcc-0a2a45010019-286b828d0a78-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 13:46:13 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by AS8PR03MB6742.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 12:46:10 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:46:10 +0000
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
 b=Mhzc5hfYoYcaRS8KqcYA1mGAEJVsxoRwH5feym8DOIhc7HZZqszEev6fC/5qihSH3XsiQ/XQIEtrGZRNo+hhJBKd6/cyqeJAG0FeUTggGaTtQKEbtur2QrgCcZVRCt6BuEJCPTVLoFQQAfJozK1mRa+LGmq5jIN86+Gpq5OCU27iFimHs04CLvXZh+ywfF3ItTfL5XE3SFsnZJo+c6khCzlQ0VOPwqBLAVzZS344aXjNrAWko0yEQzhAZlY4oD0IxMHq8DRz21CCE33/rW5ZkR8kXQT8f6m4C5Wo/I97vmpffD8bYkhabpA1zbgwjk1D6pjpwqqiEXzeNms+9VG1kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tYjEqzOSglqijaXLYjjAQ5U+CQo4a/CPnt8eJHhjhcE=;
 b=M2Jq8WRSBK1ez2EaKrHW0eXrpqzkzUxxmNmJTw6mwcwRN+WQr1c2/g/ksQTIFLCvLfOn6z3wPLMR5QRc7aOiGyZLpzVh+E1eyajkXxUOav426hmUc2I88ePRjkBoHxv6N3yyGDeP+O4V28HGJwHkk/+5Am2mXrdi6ZMkOHvRahXyUF4IKPwXuuTITKjV/eaztKONpG2GtKvqSR4BmeIiOwhx1oH1uclln3g2JMGKC7piN2xmmZmcbFT8ZEx/5fje3ZbU7+/nVraA1IvNHo3/YtQ1xnEahtg5QModJ962aw9FTu6FIQq7tYKCvg+dFH3SHDM5IRUBJNECMBUnGJkW5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tYjEqzOSglqijaXLYjjAQ5U+CQo4a/CPnt8eJHhjhcE=;
 b=mjN9Gm+X28LZ/iWAFy4pFzcX6Df0WQzhp9J6K4OhVWi7Tl0QjR51vj+ciOeuM0lJ1KVCP0MK/A1zRNVCkU/rW5ru5mokWGWZHdGm3xoQjeltsj1GKtmqH46om+xNqS8XJtTGIrsv2AecI9BLzaa+3WtuilSjhbEIIcLpe22/LS1CTdv5diVBevaTa4Z4vrKPmw33faibO+h1/TjnO5QZsIs5lJEjBHZcweig6yPtF2ToysfjO7cAnNDBKt4jmK2SUtouHdqyXoHbz0faoxcPZo1pdNSQxk/mHA3Z0u33vus+7FybIEyFwsyB6tl/9L279eTasm0KgVj2o1xy00+oLA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 0/3] xen/arm: fix IRQ affinity locking deadlocks and races
Thread-Topic: [PATCH 0/3] xen/arm: fix IRQ affinity locking deadlocks and
 races
Thread-Index: AQHdkUlA2PWtlMvuVkqHbSvFP9NS8Q==
Date: Mon, 21 Dec 2026 12:46:10 +0000
Message-ID: <20261221124603.131497-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|AS8PR03MB6742:EE_
x-ms-publictraffictype: Email
client-request-id: fa976303-46e4-47ad-b6cf-3aaf9cdc5c3e
request-id: 0dc7cb95-7da5-4aed-e0fc-08df5f60638d
x-ms-office365-filtering-correlation-id: 0dc7cb95-7da5-4aed-e0fc-08df5f60638d
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 3mxo2jw+LZwwBIAdTgpiucM26Art8CaRPcjgFMnjEpG4ZkUERLqwjt8tEDpVJzf36rVOFkGNCKX44cr2FE+47d4+qg+IrbX+sr9/sn+dvsMNPWAriohxXGpJamoklN9/ckSdfnK5zmvfnHvNbwqd4d2Q8kqJ1Zd9Zg18A7Ncu3XoV2Jayo/BwiHm3Aots99J+4xA8hxsMVjHDqrEz6BYhlK3r/hberlK/40zjzsVR/V5nuYA7CMqehzSTqfVI7nHOYRQHwO7DUBJK9zHxvRy0G0O9wUl8ZuJDoivqRtRa0U6XLL1g7XA0w24Y8PV2mjjjOU0hfLUFOn3sAz4I5tK/Ct2ujhbt8sxJQKRatiPqWzOXfmnG4RgAlVhRl7Je4ApSeDBWezyz5C+tHjybxElTumNVsPxWCkwIgqaNOYPhoaN4q4VzeK526UVX6GMrqMVCfMs9ddqg+k1j9n7uGwVECOW5YgmaDfRjeBhXp3jnT/yg/p8TlFdI05Y4+gW/Cl1ehWYJfg4st+SHNG4xyxWkk6hufsrjqvmIXm2lhnMbfQR9GAuvLHXF/1cC5+DEfvqAtCcjgccjVisyG7KdKTczGKsE5pTyDe7Sfoedd8jCX4U8gBFqWybO+ObWUFoIUAYMIdIb2hiAtTckZR6a4fZIRESIVIZjnze8W+swWVWaSKAM4rzWtUmK4bGqu34LNtFo930VOipWZcZVqJfHsXE0RwazaOzvF5B8ezQlQp1yMc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(38070700021)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RGpNMVNxNkd6OTRYSkFvQnNlRXcxRUErYVVodFFNTkcva0duUnhaeGg1R08w?=
 =?utf-8?B?VkNqTW5yK2pNYjlYRGVHTFVMUEtZZk95ZEhyY2t3b2RhTzZCU1NOSlNha0Zp?=
 =?utf-8?B?OXBkNmFOdXhaT1Iza2toL0VKL1lBcndueWdHQzdQMEdyYlBoUXRwOWVHK1lh?=
 =?utf-8?B?cUdTalpSTnNETStwZjY2YklNSjltQlhQTWpyb1pUU09NbWtUdGJMRjhxMVZm?=
 =?utf-8?B?REFVREVDT0ZVYVNSam9JMGJLV054SjRWcWVPaVVIM1pyaUxsQ1RmbC9MV292?=
 =?utf-8?B?VXlURWM0T1hkbDFvT1hUbFhCSGovMklWTGJZb2h5QS9TSWd6V3N6eGZmYlVL?=
 =?utf-8?B?WU1tV09wVkxxUzNxYVZZd2EwdElLWHJFU0pKMStNTmpFN2dCdlhvMWtIVGlL?=
 =?utf-8?B?aDZOVHFnQ3U4dGRnTGVBVVV3Z056ZGNyby80aEQ3OVAydVN2NUJTL2dYMkt2?=
 =?utf-8?B?c2orQy9iU0ZkNHdYMVpKdjhXR002aG90THpreVM4T3YxSDRyNUxzMldpYXAw?=
 =?utf-8?B?K2V4S1JtSjJkUEJTTTRqMmlTb0htSE9PT0hseTJKQURmeGUzWE91cGdXVkVV?=
 =?utf-8?B?eE5oZlRObk9Bb2hpYmd5SHpTSVRNTWNSZGljVDJBT1YzdU1jRmxPMERlNWdP?=
 =?utf-8?B?VUgydHJsV1VCMFB3bEUrSGN0SUg0eXNPb2dQNE1Lay9PRGtaNkU0T2lnd3Ur?=
 =?utf-8?B?R1FMMGRNOFd1TXp4VGpzWVpwUDljWHpFbmNwWkxadUN3d0k0ZVYyUnZySllW?=
 =?utf-8?B?Z1EyZ2diMld4R2pBS0xMcklIK0tCMDNvbmMvZUpWZXB5cGdGYWQrTllhMUFP?=
 =?utf-8?B?UE03a05wY1d2aEM0NkNXY3V1MkNxV0lWVUdiVG1iWTZ4SFZrZDhNcW9IZGNN?=
 =?utf-8?B?alpQVUI2dkR1YTE4MlJ6L3VadmFtdjZ4b0FFZFFVNi81SFNhMDVnZ0h6dzNu?=
 =?utf-8?B?OEx3ZXdxTlRjdlkwZzhydDBmOXF5NmpGYTVPMjZpV2s5cEZEdFAvMWxDZElr?=
 =?utf-8?B?b1BBelhHdS9IS2RKbmZsM2dxbFZyWnhiWWJ5S0JXM0poSTY2b2NNa01pWjF3?=
 =?utf-8?B?cURWeWFPbjdHN1FqMmRqTHVHTkoveHF6a3pPWUhXRUNrQ2FXYU41enpoZUNi?=
 =?utf-8?B?L0ZLUW5OVTNlbE9YNndvUUtER0NzRThGbkY5c012WlVWRFJGaUl4aEZNL05Y?=
 =?utf-8?B?NDg0ZXBYUm9yeGduN3kvV2xLeDZDUDJQUHE2MHBPSGtyNEk5VnpuY2JtSHpP?=
 =?utf-8?B?RG15eVltSnVBTGZZcXVOUmd6b1RSeGE2WS96VWp0Mi81SmFLU1E1K2VKbTYv?=
 =?utf-8?B?UFVxNEhXd244UHY1WXBtSlR5cHBVVytzYkt2MDZnejNRcWhBSTA1US8rUlJa?=
 =?utf-8?B?UGs3b25BcjlFa0xTR3QvcEdFeVpReTFMT2lYd09MQURzZ2VoSTVmNUZPdFYv?=
 =?utf-8?B?Y1REeXl3WktOTnRJYXhHMGpGWXhyT1dPVlZ3S0NkZzUvMk9wU29kVFc0OGl5?=
 =?utf-8?B?Z1YxaWQyM3JaQlBqbkgwbGMxa3ZnZlJoU2dZdlJjVVR5amVvWnByRlVTaGh5?=
 =?utf-8?B?a0psSUFUOVN3empzVEZSZnlTMXovbkdKVTY2a2ZVRkZRR01hQ0ZRSnN6SXY1?=
 =?utf-8?B?WU9kS3JIUERBL1M1VENTbDg1YlNrNm8xdzFiN0ZWRStDd0t6RGNkLzBPODBS?=
 =?utf-8?B?RmRFbGFReWs2UTlrZFFXM05Cd1lHUlVYT0txdjd4cXBqSm1QWjBzR0UvT0pC?=
 =?utf-8?B?SVZmUUxFbHhoWERSOVJrM29vS083b3ZTNmJaZysrcFRsejhlNVg1K2FseWdv?=
 =?utf-8?B?ejdUeis2SFJxUWhVTFJ6ZFFkTjVCdHRYc05HV0EvNnVZOVJuT2dPMkNNeVpH?=
 =?utf-8?B?UVBjdUNleFY1cWprSWdHb2lWWnNvWEhNTzRFTG52RVJETkRvNmdEUDB6N25i?=
 =?utf-8?B?aTNtdXcvRm1rTDdRMk95STFWRVU2WFNtL2szMlkrVmErK09GUHVSNXZyWHE0?=
 =?utf-8?B?L0VsSVU4MlVYT0dRdGwzMERKVHBHRXBzMDNOQ3lCbStkeXc2djhsaTJFK1dw?=
 =?utf-8?B?MDBkcUFXZ3ZKUDcyWG1DVk5qaEd2TzAxSU1hSHYyclBJTUxpUlFZaFF0bkx4?=
 =?utf-8?B?eHZkLzJCcEs3TnZ4TXlpRk9aVWJiZ1ZXMnZ6aS9tNWxYWkxwN05hTWU4b3Ft?=
 =?utf-8?B?NnNTdGJoZThmaktyUWJqOE16NkVQRnhRMDF0K0FuUTZtVCt4WTNSd1RzMVpU?=
 =?utf-8?B?akFjWVNsbWlCSUtpRlNwQkFqeWl1NktpbXVjUERtVDhyYWxhRjdrTzFVMVNa?=
 =?utf-8?Q?vY1wVB03jzAj/P4K0s?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dc7cb95-7da5-4aed-e0fc-08df5f60638d
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:46:10.1286
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: F9u/MU7XLvS/LwHEfOSZ0n5ndXurWYWGozKsSIpE4mxGQsU4h2TaVauwqzcAsvvWr9xn3euylyEDs1TgEY/qxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB6742
X-purgate-ID: tlsNG-d62444/1797857173-4E9475FD-63744653/0/0
X-purgate-type: clean
X-purgate-size: 2932
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q29tbWl0IDk5ZTEwMmIwNmQ4YyAoImFybS9pcnE6IEtlZXAgdHJhY2sgb2YgaXJxIGFmZmluaXRp
ZXMiKSBtYWRlDQppcnFfc2V0X2FmZmluaXR5KCkgcmVxdWlyZSBkZXNjLT5sb2NrLCBhbmQgYWRk
ZWQgZGVzYy0+bG9jayBhcm91bmQNCmlycV9zZXRfYWZmaW5pdHkoKSBjYWxscyBpbiBib3RoIGNs
YXNzaWMgYW5kIG5ldyB2R0lDLg0KDQpJbiBjbGFzc2ljIHZHSUMsIHRoaXMgY2F1c2VzIGFuIEFC
QkEgbG9jayBvcmRlciBidWcgYmV0d2VlbiBkZXNjLT5sb2NrDQphbmQgdi0+YXJjaC52Z2ljLmxv
Y2sgZHVyaW5nIElSUSBpbmplY3Rpb24gYW5kIG1pZ3JhdGlvbi4gSXQgY2FuIGFsc28NCnRha2Ug
ZGVzYy0+bG9jayByZWN1cnNpdmVseSBpbiBnaWNfdXBkYXRlX29uZV9scigpLg0KDQpJIHJlcHJv
ZHVjZWQgdGhlIEFCQkEgZGVhZGxvY2sgaW4gdW5kZXIgMSBzZWNvbmQgb24gYSAyLXBDUFUgUUVN
VSB2aXJ0DQptYWNoaW5lIHdpdGggR0lDdjIgYnkgdG9nZ2xpbmcgL3Byb2MvaXJxLzxOPi9zbXBf
YWZmaW5pdHkgaW4gRG9tMCB1bmRlcg0KdmlydGlvLW5ldCB0cmFmZmljLiBUaGUgc2FtZSB0ZXN0
IHBhc3NlZCB3aXRob3V0IGhhbmdpbmcgb24gdGhlIHBhcmVudA0Kb2YgOTllMTAyYjA2ZDhjLg0K
DQpUaGlzIHNlcmllcyBtb3ZlcyBzaGFyZWQtSVJRIGFmZmluaXR5IGxvY2tpbmcgaW50byB0aGUg
R0lDIGRyaXZlcnMsIHNvDQpib3RoIHZHSUMgaW1wbGVtZW50YXRpb25zIGNhbiB1cGRhdGUgYWZm
aW5pdHkgd2l0aG91dCB0YWtpbmcgZGVzYy0+bG9jay4NCg0KLSBQYXRjaCAxIHNldHMgZGVzYy0+
aGFuZGxlciBiZWZvcmUgZXhwb3NpbmcgdGhlIGhhcmR3YXJlIElSUSBtYXBwaW5nDQogIHRvIHZH
SUMuDQotIFBhdGNoIDIgbW92ZXMgc2hhcmVkLUlSUSBhZmZpbml0eSB1cGRhdGVzIHVuZGVyIHRo
ZSBHSUMgbG9ja3MsIGRyb3BzDQogIGRlc2MtPmxvY2sgZnJvbSB2Z2ljX21pZ3JhdGVfaXJxKCkg
YW5kIGdpY191cGRhdGVfb25lX2xyKCksIGFuZCB1c2VzDQogIHJhbmstPmxvY2sgaW4gY2xhc3Np
YyB2R0lDJ3MgYXJjaF9tb3ZlX2lycXMoKSB0byBwcm90ZWN0IHRoZSBJUlENCiAgbWFwcGluZyBh
bmQgdGFyZ2V0IHZDUFUuDQotIFBhdGNoIDMgZHJvcHMgZGVzYy0+bG9jayBmcm9tIG5ldy12Z2lj
J3MgdmdpY19tbWlvX3dyaXRlX3RhcmdldCgpIGFuZA0KICBhcmNoX21vdmVfaXJxcygpLCBrZWVw
aW5nIHRoZSBsb29rdXAgYW5kIGFmZmluaXR5IHVwZGF0ZSB1bmRlcg0KICBpcnEtPmlycV9sb2Nr
Lg0KDQpUZXN0ZWQgb24gUUVNVSBBcm02NCB3aXRoIEdJQ3YyIGFuZCBHSUN2My4gQWxsIHJ1bnMg
ZmluaXNoZWQgd2l0aG91dA0KYSBYZW4gaGFuZyBvciBDSEVDS0xPQ0sgZmFpbHVyZS4NCg0KTXlr
b2xhIEt2YWNoICgzKToNCiAgeGVuL2FybTogZ2ljOiBzZXQgZGVzYy0+aGFuZGxlciBiZWZvcmUg
Y29ubmVjdGluZyBodyBJUlEgdG8gdkdJQw0KICB4ZW4vYXJtOiBnaWM6IHByb3RlY3QgZGVzYy0+
YWZmaW5pdHkgd2l0aCBHSUMgbG9jayBpbg0KICAgIGlycV9zZXRfYWZmaW5pdHkoKQ0KICB4ZW4v
YXJtOiBuZXctdmdpYzogZHJvcCBkZXNjLT5sb2NrIGFyb3VuZCBpcnFfc2V0X2FmZmluaXR5KCkg
Y2FsbHMNCg0KIHhlbi9hcmNoL2FybS9naWMtdjIuYyAgICAgICAgICAgIHwgIDYgKysrKy0tDQog
eGVuL2FyY2gvYXJtL2dpYy12My5jICAgICAgICAgICAgfCAxNSArKysrKysrKysrKy0tLS0NCiB4
ZW4vYXJjaC9hcm0vZ2ljLXZnaWMuYyAgICAgICAgICB8ICAyIC0tDQogeGVuL2FyY2gvYXJtL2dp
Yy5jICAgICAgICAgICAgICAgfCAxMiArKysrKysrKysrKy0NCiB4ZW4vYXJjaC9hcm0vaXJxLmMg
ICAgICAgICAgICAgICB8IDE1ICsrKysrKysrLS0tLS0tLQ0KIHhlbi9hcmNoL2FybS92Z2ljLXYz
LmMgICAgICAgICAgIHwgIDIgKysNCiB4ZW4vYXJjaC9hcm0vdmdpYy5jICAgICAgICAgICAgICB8
IDE1ICsrKysrLS0tLS0tLS0tLQ0KIHhlbi9hcmNoL2FybS92Z2ljL3ZnaWMtbW1pby12Mi5jIHwg
MTEgKysrKysrLS0tLS0NCiB4ZW4vYXJjaC9hcm0vdmdpYy92Z2ljLmMgICAgICAgICB8IDIxICsr
KysrKysrLS0tLS0tLS0tLS0tLQ0KIDkgZmlsZXMgY2hhbmdlZCwgNTUgaW5zZXJ0aW9ucygrKSwg
NDQgZGVsZXRpb25zKC0pDQoNCi0tIA0KMi41My4wDQo=

