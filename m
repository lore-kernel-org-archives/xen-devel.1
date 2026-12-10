Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D5D606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=CPqlzjU3
Received: from list by lists.xenproject.org with outflank-mailman.1522689.1709783 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbjBK-0004wQ-Pg; Thu, 10 Dec 2026 18:47:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522689.1709783; Thu, 10 Dec 2026 18:47:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbjBK-0004wJ-N4; Thu, 10 Dec 2026 18:47:54 +0000
Received: by outflank-mailman (input) for mailman id 1522689;
 Thu, 10 Dec 2026 18:47:53 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbjBJ-0004wD-Ln
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:47:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbjBI-0046x2-RW
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 19:47:52 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1af3d0-2eae-0a2a0a5409dd-0a2a4503d108-12
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:47:52 +0100
Received: from [52.101.83.115]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1af3d8-fae8-0a2a45030019-346553733c2c-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:47:52 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by PA1PR03MB10698.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 18:47:50 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 18:47:50 +0000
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
 b=DfjFhkELHhkSLqwk1+og7zpZclUtWKvfsNTAFyGRHW6xApAlUn7hS1Awz8mqJKUAFpADoZNGxa59xba5mYUCoh4yCaVDWg8WlF/Oq81csP8zZMshjGcYireRSxZx3FGjyVFMVgO6cnt68J/Fuqcf2CRxIpG9TwV36/QkrBLs5GLzHzcS9a7Dum3MKhx8AUPyUcxi8w15Hrv9ASYhc0L/6+uymOgXX4zyb9sp+5wL0MDKlBFXeY2vC3R6VYIZxukW46zwSUQcbwRw0f16sLsacokxCsG07Uq2PWxNFwLHugnIZER+OgQXM9RcdJJS4ThIOAIxQYi+7S2usFksWM0B7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PJO8Ts3l4tx0gkRlc30hVV6aznx3jUuz9ymfdINCXR4=;
 b=g6o+WQ+33oppJ9vk8kZMK9RoNla/rCHMw+L4ipcsSEsoLkaar01f47hBDGcQuNJkpRWB1y5Qcu+jIC/qFvXOTWJEdM5oau6PKUzwQ/XbTzzKajOdNvAqqzu6Rs4jJxeukbBIWToCJLZqyaT5qQIPwN2kcpH0/q8B03VY9/CMNqSyPeurzq2QMExjWRrfyZX7Es7YHz9AkyqVKCdGk0Ry8ZKDXcC2NpwRLEn89adtvmTDP5IK3pWbiBS6xakY+82z/ZLl7nq0m8IUGsqtzzCTB6144ROa+BpBalYImhqP69zHOLMDvN1KyqQvIgJmTiTvAHQg8yh1z/tsLDOdRcQCZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PJO8Ts3l4tx0gkRlc30hVV6aznx3jUuz9ymfdINCXR4=;
 b=CPqlzjU3gomL36lSLCxSUbAcrstHOAzw98i69gyzBV58E25WIdnR3CN2L0fhNwHbRQTHl25cpx55291xNrXcaCQsncKsT79MZTL7n3v1DR36uRXAm++UmmHJiac+IqiGqaWLXku8QC3w8ZWSzdlw2Qagb+B5R9YZmTwn24vrBuRA8JhEliX/uytV46l6Vs/HsSuADDVTOZALMg2gV1oCU4yBF/IsiDTSeaNC1NRd51c3gxFwtQ4H+agAEzaGRHSGyrGXD5N81Na9AdUuLVsuFs0kC69MZg0vj9E4vb7fWXTd9MvZT7fiADT+YpICE5lpefBAaipKi03dADOEFbjbcg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: vgic-v3: report sufficient INTID bits for extended
 SPIs
Thread-Topic: [PATCH] xen/arm: vgic-v3: report sufficient INTID bits for
 extended SPIs
Thread-Index: AQHdiNb0Tz47NY4DqEejqPxSWeyySg==
Date: Thu, 10 Dec 2026 18:47:50 +0000
Message-ID: <20261210184733.329038-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|PA1PR03MB10698:EE_
x-ms-publictraffictype: Email
client-request-id: 9092b25c-580f-4297-9dd0-2b8f435b364e
request-id: 234e2c05-0c2b-480b-f65a-08df56ee1733
x-ms-office365-filtering-correlation-id: 234e2c05-0c2b-480b-f65a-08df56ee1733
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|38070700021|261026140227099003|10067099003|261028144727099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003|18002099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 9GenFJBfcbilOZZVyzz35PKGWB0SiddEnOcdV7jwECwohXnPib42AhqWrrr/29p21hgCrAGxeVHh081kyF/+jVutcX2t3BzdDFaZsP6+kVAaM2wSbkevwoarjCt3OsdJMWPGpRMBnUkfu2OX4ZDIrEMjfLzlt854svN+LtXUBTUHgNfPkZzlgUnOPYGuqLMWrjUhIFOqc+jRMqn+CRslBUxDSWWJF5qgUEZtajYv+j6v6Ucn1l4vOPknWXiQpPQbXQgnn91zI6LsrK3axtQg+NroHambWDINwCTz8mg1yFmCrsUCzP16SRWlzYBj5v/lokcu8K4uxjahvezaOzz1HVNCi3oT93DI53mltOAvsu5ftIF1L026re775WbjFG826q2a6P2I2EC/iu3QNzb0OZh+mByeuyGmTlcxki+VpTHbdt9K7Hi2xWP5Q4u0NaY5HN+Rrpo2pjQM7lOsU3J09HN8H/FCbKg5U2LmMYS9Igyjzij8YWlCg9k857FRrm2GGZtWf46Grwa5oe4wRgEjF6ir+uMzMqiFABdAZiMLPK8M9UU5n/Fg0ILYkPBEVJGdW0JIm9U3109GX0wKEwLAo+1apQvDn/zIKdeMBWnb/ZBRs0xs59JLgd0hjUclsaGvsANlOT3XkKKzsCKoYkVIGHH/J1466LnFMybAQ/5URHBzrbTplV84gkbqYYJjyv871CqcpATFoqcyPUjM/biC3B74FE0t4Q0aEEzRwaTYmYA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(38070700021)(261026140227099003)(10067099003)(261028144727099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cDFtU0FJaFRHWEgwS3RCRXd6Q0ZiOVMrYWVsSVRuYUhvaWxvNnlHSFpLTWpx?=
 =?utf-8?B?VlJ0c0J3a05wNkhOR09BcDJDZUdHN01LNUQzK0RtRjVNdTVMWHFhWnFWTytF?=
 =?utf-8?B?MnM2QlR5aiszNVNLaXA3YkVZdlJEMnl4c0N4aSs1a0E2VnlZbWkyQ0QrcW4w?=
 =?utf-8?B?SklYc3J2Nzg3SHJWUHFINzI5RXBrWWgwK1JYVFM0dXQ2OWppNU02a1ZSYUlv?=
 =?utf-8?B?S1ArZ0IrWDUzQXNVbUxXTmxka21lSWZCNFJrTjNIUGN0STREWUtqVndaZU51?=
 =?utf-8?B?cDJSaHNQSjhMQzVVVG43VGd0Q1FaQ1ExWkJWdkQ3a0FGcysvSkxsUEtEdzN3?=
 =?utf-8?B?REFXMjc1MTU0c2J6Z1krb01vN2dqQkoxNlEvSGV4Z3A3UVZOdk1UU2NEdGov?=
 =?utf-8?B?ekhDZlVwQ1RLR1VaajhrRmd2RFpvano1NnNwc1VSbUkyR3ovUWR2WE51TUNx?=
 =?utf-8?B?Yk5OU1Y5eTIyeURKMDJoZ0RTdGxzcnNZQTF4OVJ4K1huWjljSm5mMjg2b2tW?=
 =?utf-8?B?RVY2UE94TE9RWThnMVFxeDBjbGdmRXN3a1ptWGRNcjlQdXZOek0rVGo1VG9X?=
 =?utf-8?B?M1hjNFplckJZZndCVG9HK01FN0dtUU9xZ3ZyN094cDZUcExqeUcrdFdWcXlX?=
 =?utf-8?B?bkF2eTNMZHVlMDdpRDZnSnREeGxRejByeU9RWUx5UmVOK0lTc0Uzb29CdW9F?=
 =?utf-8?B?UG1PS0tFUTluYjZlakpJQ0IyTEtsUTQrd0JjMllodVJrQjNGMENQbFJPeVdy?=
 =?utf-8?B?M2R5WlhXMGRURmhiQ25IbXM0eXpoYm1GNHRlM2crNm1jL0hkREtmVy9WYklU?=
 =?utf-8?B?c0JmYlRLOWpUSzVBVllzZUNob3YxZVZKU2xwWFlvaW5RRGE4QWNQbU81QSta?=
 =?utf-8?B?S2p5eUppb1lKRElCRjVtTy9TUTczcWhTT0gveURjQTZ3NFdwVGZUdHpWdThF?=
 =?utf-8?B?NnRYWlN2V1ZDQzY3MW1FcTVYRXk5a3BTR3o2Wk1yYkFzMkQvSDVJeGVvc0R3?=
 =?utf-8?B?Qmk2ZW1jaml2Y1FNc05zdGxlVzNpenZ6WnNGS2NSV0k3VnpJQVFaM1JVdWQz?=
 =?utf-8?B?a3QxMm1wbXpMNFF5cGx0M29RQzZPdDJtUlpZem9xdGhzUklzclZqbWFnWnBr?=
 =?utf-8?B?WUtLZHN6R1phVk5JZUxzTjZrcTRLalRSMUxPWWJNMUZTUjBYK0EramQ4UFpU?=
 =?utf-8?B?NW02dEFmN1lQUFNqZGFic0lZN21RVWRrQ1pFUFpBZDI2cVlheUhtZEFIS0cw?=
 =?utf-8?B?NnA0MWlXZHNnMk9uZlRyY0xVTkJENi9sSWhRbnI4VlkxUWx0KzBVY2czQXpD?=
 =?utf-8?B?K0IxMGpXbU90Wk5QdjdHNndBdWtmRkN6amM3eExSYlBqTFJTb1doM2E5bWRl?=
 =?utf-8?B?cDJOWWNqV0RTMzBaYTBFaHRjcm5XMGxVRkZhZGJMQ3Z0RWRVaW5HRmFrc1Y3?=
 =?utf-8?B?eFdsaUY5eEc1UXVXa1cyNk9XdFI5cE1HakVPN0xFdXJZcmpVRXhQYlBPK2Ft?=
 =?utf-8?B?RTRFdGdHTktZYldzNjFwa2xCaTd5ZTRtWHJTTGwwZS9NR3JGeW10T1ExY0Zt?=
 =?utf-8?B?TXdTeW9POGcrR3h5c0VMOVFzS3h6d2c4QkVJakZZSW5mbWpQZGVCOTlhQ1NR?=
 =?utf-8?B?eGtUQ2pwRWdDcmNYc296YmpuUmtLTWNXWGhnWEdwaFhONkxSTkVpRmZhQitl?=
 =?utf-8?B?RHdESGVCQnNON053SEJFaXNPWHQ5eDZRRUxjNEVtcTd1RmV0Zi8wU0l2UDll?=
 =?utf-8?B?OVNVZUdtR2JOSmFLayt0Z2Z2cXFBaE1aYmVXMjdsaHlOSnUrV0Mra1lYNElo?=
 =?utf-8?B?MkdzRVZjR2drTkpxZlBkMGRZTWhqMk5WV3kvUVRBdUErRm85bTJHenNOallO?=
 =?utf-8?B?Q0g5UTF1ekFjWUk3MjJvUXZYS284U3FkLzRoRldNNWxPK2lNUEM5ZVFGY2Q4?=
 =?utf-8?B?eVRJOEdWaXZ0bGVnamNINnFyblUyVDl4Q1djdjQxQ2RIY3dENWdvbWdyRkJP?=
 =?utf-8?B?NXB2Y0UyZ1htQmJacGVLLzVLei8yYmt4UUgyUTJQRXBXUHJubDl6c1V2TXln?=
 =?utf-8?B?dHBYTSt6MnA4QXFRQjdnNkNJdUJ2ZW0xNkxLTGNzZkdRLytjdS93U1JqdnZN?=
 =?utf-8?B?K3NjVm5lRUhIQlpTcmlJQUh5U3Z5YnpJQlVRTncxWklsSnhKNnJLcFcxUTFH?=
 =?utf-8?B?akFoV3dGa2NVSVhIbHNKSFhYRmswSHF1LzBVeG4vRk5uQ3JzU1MwU0NXOFhL?=
 =?utf-8?B?THB0NkFoN3grSnZDSmlyQlhTR1A2ekhpa1ZacTJodmRucVV3UkpXTWk5YXFN?=
 =?utf-8?B?K0drQVBjZXorVklyTFZtQ3VuRmVjSTRnV2RoVmZPOFNNWVZzQWFSQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 234e2c05-0c2b-480b-f65a-08df56ee1733
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 18:47:50.1236
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OwG1G1/D47JT+3cC49A9k1Q/68ouxAcwjt0OItq++YmCAEt2YRcjwvfL0Hs7K4Y2V+7atsBphFIfgsJnnWPQIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR03MB10698
X-purgate-ID: tlsNG-33051d/1796928472-760FE4E9-0A1F6C83/0/0
X-purgate-type: clean
X-purgate-size: 2332
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QSB2aXJ0dWFsLWxheW91dCBkb21haW4gd2l0aCBleHRlbmRlZCBTUElzIGFkdmVydGlzZXMgdGhl
IEVTUEkgcmFuZ2UNCmluIEdJQ0RfVFlQRVIgYnV0IHN0aWxsIHJlcG9ydHMgYSAxMC1iaXQgaW50
ZXJydXB0IGlkZW50aWZpZXIuDQpFeHRlbmRlZCBTUElzIHJlcXVpcmUgYXQgbGVhc3QgMTMgYml0
cyAoQXJtIElISSAwMDY5SC5iIHNlY3Rpb24gMi4yKS4NCg0KU2VsZWN0IHRoZSB3aWR0aCBhY2Nv
cmRpbmcgdG8gd2hldGhlciB0aGUgZmlyc3QgZXh0ZW5kZWQgU1BJIGV4aXN0cw0KaW4gdGhlIGRv
bWFpbi4gT3JkaW5hcnkgU1BJIGRvbWFpbnMgY29udGludWUgdG8gYWR2ZXJ0aXNlIDEwIGJpdHMg
YW5kDQpkb21haW5zIHVzaW5nIHRoZSBob3N0IGxheW91dCByZXRhaW4gdGhlIGhhcmR3YXJlIHZh
bHVlLg0KDQpGaXhlczogOTNlZWNiMmM0Yjg4ICgieGVuL2FybTogdmdpYy12MzogYWRkIGVtdWxh
dGlvbiBvZiBHSUN2My4xIGVTUEkgcmVnaXN0ZXJzIikNClNpZ25lZC1vZmYtYnk6IE15a29sYSBL
dmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KLS0tDQogeGVuL2FyY2gvYXJtL3ZnaWMtdjMu
YyB8IDExICsrKysrLS0tLS0tDQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNiBk
ZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS92Z2ljLXYzLmMgYi94ZW4v
YXJjaC9hcm0vdmdpYy12My5jDQppbmRleCAxNmU5ZDBjYmFkLi5lZWQ2ZDQzNTA1IDEwMDY0NA0K
LS0tIGEveGVuL2FyY2gvYXJtL3ZnaWMtdjMuYw0KKysrIGIveGVuL2FyY2gvYXJtL3ZnaWMtdjMu
Yw0KQEAgLTE4NTEsMTMgKzE4NTEsMTIgQEAgc3RhdGljIGludCB2Z2ljX3YzX2RvbWFpbl9pbml0
KHN0cnVjdCBkb21haW4gKmQpDQogICAgICAgICBkLT5hcmNoLnZnaWMucmRpc3RfcmVnaW9uc1sw
XS5maXJzdF9jcHUgPSAwOw0KIA0KICAgICAgICAgLyoNCi0gICAgICAgICAqIFRPRE86IG9ubHkg
U1BJcyBmb3Igbm93LCBhZGp1c3QgdGhpcyB3aGVuIGd1ZXN0cyBuZWVkIExQSXMuDQotICAgICAg
ICAgKiBQbGVhc2Ugbm90ZSB0aGF0IHRoaXMgdmFsdWUganVzdCBkZXNjcmliZXMgdGhlIGJpdHMg
cmVxdWlyZWQNCi0gICAgICAgICAqIGluIHRoZSBzdHJlYW0gaW50ZXJmYWNlLCB3aGljaCBpcyBv
ZiBubyByZWFsIGNvbmNlcm4gZm9yIG91cg0KLSAgICAgICAgICogZW11bGF0aW9uLiBTbyB3ZSBq
dXN0IGdvIHdpdGggIjEwIiBoZXJlIHRvIGNvdmVyIGFsbCBldmVudHVhbA0KLSAgICAgICAgICog
U1BJcyAoZXZlbiBpZiB0aGUgZ3Vlc3QgaW1wbGVtZW50cyBsZXNzKS4NCisgICAgICAgICAqIE5v
cm1hbCBTUElzIG5lZWQgMTAgSU5USUQgYml0cywgZXh0ZW5kZWQgU1BJcyBuZWVkIDEzLg0KKyAg
ICAgICAgICogSWYgZG9tYWlucyB1c2luZyB0aGUgdmlydHVhbCBsYXlvdXQgZ2FpbiBMUEkgc3Vw
cG9ydCwgYWR2ZXJ0aXNlDQorICAgICAgICAgKiBhdCBsZWFzdCAxNCBJTlRJRCBiaXRzIGhlcmUu
DQogICAgICAgICAgKi8NCi0gICAgICAgIGQtPmFyY2gudmdpYy5pbnRpZF9iaXRzID0gMTA7DQor
ICAgICAgICBkLT5hcmNoLnZnaWMuaW50aWRfYml0cyA9DQorICAgICAgICAgICAgdmdpY19pc192
YWxpZF9saW5lKGQsIEVTUElfQkFTRV9JTlRJRCkgPyAxMyA6IDEwOw0KICAgICB9DQogDQogICAg
IHJldCA9IHZnaWNfdjNfaXRzX2luaXRfZG9tYWluKGQpOw0KLS0gDQoyLjUzLjANCg==

