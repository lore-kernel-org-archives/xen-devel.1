Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1A2606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Bp+5PORw
Received: from list by lists.xenproject.org with outflank-mailman.1517783.1706499 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xajnk-0003Wd-Pm; Tue, 08 Dec 2026 01:15:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517783.1706499; Tue, 08 Dec 2026 01:15:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xajnk-0003WV-Ml; Tue, 08 Dec 2026 01:15:28 +0000
Received: by outflank-mailman (input) for mailman id 1517783;
 Tue, 08 Dec 2026 01:15:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xajnj-0003WP-DX
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 01:15:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xajni-009Vlg-Fd
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:15:26 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b17596c-e002-0a2a0a5209dd-0a2a4505e0cc-46
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:15:26 +0100
Received: from [52.101.66.107]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b175a2d-4cb1-0a2a45050019-3465426b9c72-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:15:26 +0100
Received: from GV1PR03MB788477.eurprd03.prod.outlook.com
 (2603:10a6:150:805::10) by PAVPR03MB9575.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 01:15:23 +0000
Received: from GV1PR03MB788477.eurprd03.prod.outlook.com
 ([fe80::c759:686b:939a:1544]) by GV1PR03MB788477.eurprd03.prod.outlook.com
 ([fe80::c759:686b:939a:1544%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 01:15:22 +0000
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
 b=AbKdLUkPAz5Xx7NY9ZuNkuUyGo33Qx7gBBDFQYFmnBK9OylflUwdHf+yIAnPlUTNm3+IuY/idAUHZQH9KqP62/JK+pb5F8A9HG6Dn+E2uznqnmVL7sq4QA6ShMS4w4OXMlYJaOOjggsittr7xKn6BqUrXM9RJeyyBJGNzm+mzuwadac/iR2iNDC4QkfktxpQM04g7yyFr/yY58lVYVoinYnv3WeT0riBKkX8CDGgj42mTt1v+1rjA+o+vPBoGZVTzcZ/yWufJpGw7zo9m/oqzVMiO8pwpzUJIYUvapD59siPPqsNv/KR1z3FRURAZxAUrtu8mbwTjZyN/LQ4p4+kZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cb8dWh9Hx7om1T/c9MoS2MDwyWqJnm1SCvf8GUPi/vY=;
 b=MYnvo5RwQ8dQzWz/QTEAB+aCQxedbJ/yNnpWbRfML7bjvVw0xmBgwo+A1P4jwIg77g1v4mgdECQ2saNkhWB99qGovl3zW16ZdY7UTV9k4jGqQ7oGdNQyyBokygekYYxOI+IR89WL/lhYZ5FmLeUdgQiY2/UyHe0QQmc7gT45Fe/nLwokILktaKbpSv7NWnYuppbpBXg5d8G4WPtt24uD1UHiv1r4zEq7dBrDeVuiFyey9QYkjXCgAnoPh8u+C0Ctk433Xqupz4FfBGP3giJnokWJ+rUpcBhT/nSLDihWJw7aXxzWff39byt1/0DSR66spXN4SZMvN5FcOqxV4oGzLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cb8dWh9Hx7om1T/c9MoS2MDwyWqJnm1SCvf8GUPi/vY=;
 b=Bp+5PORwT10Hf5BYwLBZRzke4TfOGCQmMXTBsptEjLBXBDGzREUDq0z97Q9HX6+5wVPcz7gFZaPmdxu9Y7CdDZfxAGEXCjEeYHJWwn8aAHkf8vR349ObQ2lbUhUpcO3cYFrivoq82a633G4XUtFwU1fY8YVF2Xo5cvwrBuL2m5eezK+expbXwfvpPbzlpS9YHMR3wDMqvgRFD6Ht1wwKaj2+eSDfeiKNA2LnEJllCvdfJOZTH0iY2jX6cOe+wRvdi0UWXsB36lMS6QrYU3F73LkaZJdQvEGuvqbFgQNZaHjAzykR+QpZPtZKFJWAnpdPQX+wVYBlRlXRsZQl7YxBig==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Mykola Kvach <Mykola_Kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand
 Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest"
	<michal.orzel@amd.com>
Subject: Re: [PATCH] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Topic: [PATCH] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Index: AQHdg3v3KVKDQl8bs0yyJClwupyYUrdSXDcA
Date: Tue, 8 Dec 2026 01:15:22 +0000
Message-ID: <87qzfsfu8n.fsf@epam.com>
References: <20261203231314.165183-1-mykola_kvach@epam.com>
In-Reply-To: <20261203231314.165183-1-mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GV1PR03MB788477:EE_|PAVPR03MB9575:EE_
x-ms-publictraffictype: Email
client-request-id: c257180e-7966-45ca-a5e3-b20fcc76b852
request-id: 3eca2cf0-2535-45ce-cf72-08df54c8bb7b
x-ms-office365-filtering-correlation-id: 3eca2cf0-2535-45ce-cf72-08df54c8bb7b
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|376014|1800799024|366016|23010399003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 eB6UNBBTG8K4V30NwkJHd2Y6Tx6vN5PItOnQVzHvGe4Ngtm55BIFUI5gjfExptkhPdy3NsdQRhMQTtv6iOVHRxrYxe6Z71z75+RsFmhuCocPzKBNU6nwPGyz/gFd2khBe0xDx+ojFaUE+4isbclxRKpcrI/0qwBHmt76GYMPi7FZxWt3Zj7OtXBhIC7EpfQOygfmQt80kzCyUS2t/CCwPBA2jD6o3FU83ITwTawD3Gt7wQeY1HOlDeQuq/qh1/v56fm5IeWU5ssHiExtn33dZi/nw7yrVMqXkHTxrsMWAN0dOB7/UfT0hp/iysVSnn2ougyEUfiGPlaM3wDKkwVjXjqXzCn9Vx/QR6/gIrkvrrr/ipvbTb1ruiVjoYkyaqljjLDoZ5aERcuX0Yi88ZgKkorKqtwERaSr9qkyTzP5mt/rDew8MzNz/C9d2RMitIA5DTuooK+Lg6uf9lM48U6qzAP3OjyrvfoG6buOPZy5wAQUWxt3+tEKVaANl9Ug340ULWdTZ80xmlbyLTym5Logs86IZ0yScXbKbEthRPZDIGIHxhZ8XP8+fUvKkyCOcdv8ZdEttvBVaVGTkZMOx5A7ulRcgfomAEafqgHQtngbupzc1OWWGE844+gQ4S9EMZEudoTq3riE3nNxNAIRJTW7hftKOQgFomCs/UEuDSbng334iS9lwxMAvDUqvWcRvCc+ElC1bCx23q89HI9T5eKRJqPZa9WkhixGc7xxuZLqd1Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WFNXRWNiaGZsbWVKRUVXQ25LRDFwTndEeTFSc2E3WHFKR2NUZmNZRFB6MEYz?=
 =?utf-8?B?b21zbkNoSzduMTBvQzkvZlJwZDQ1d25rMHlaT0JXU1RSNGpkbGJoRTMzT2t1?=
 =?utf-8?B?TC9tNUFHYWh3VjdiYmxnZWpsRWdCU1ptNTJZK2JqWC81UitvT2YzVGQyL1Zl?=
 =?utf-8?B?VnhFRENFQTFQQi95Y2p1YVFBZmp2YXJCaEFYU2dJSlNHZ1duMUtPdndlUmQy?=
 =?utf-8?B?NnVVMzRrbXZCdUI3Tkc1TEJUY1VoVlhHMDNrKzJQL1NDS3VZNWxmQWZ5SG11?=
 =?utf-8?B?Zm5udHFNSTVGNk5UVFZwZy9IVjVNRVQwcXlaa1JJYUtTYU1vZWhadlJFdjZ4?=
 =?utf-8?B?ZTBnS3FlNTdmRFBWK3BjYWxuM1d3a1RmRjBOODNUM2FWa09JRCttdm9uUXU5?=
 =?utf-8?B?Z014cHIzejBLTEY4M2dVR1p6UkhkK1NQQVlBY29qM2lyWERtdVduT0NzYlFL?=
 =?utf-8?B?V3JHMTVIOS9Eblo2SW4xLzNDRlVBZ2NBSUZwME0xVk9ISkNZYU9CMU9SL05x?=
 =?utf-8?B?R3ljaFdDaG5iakdweEdZNUJhKzlGOENFaWJzQ0g0THpDM0pGVUNhT3JDRlNN?=
 =?utf-8?B?NHJHaFRHUDZlcmFCNFBCWE9ndFBELzJvR05Bc0ZNc2h1MmcwSkJjYjkwV29o?=
 =?utf-8?B?a2x0NjVmeWRabzROS1paNjU1RkVXVkdRSHdOTkhENGEvMmVyUjlFYVA4czFC?=
 =?utf-8?B?M0N6ZldQeUJHbjh0NUo3akZHMDZ2eW0wR0FIVkxrU25kdVppWUpUN1hGMWdV?=
 =?utf-8?B?ME9DcFJPL3Z0SGQyZmhXRGFLR0NTcEZXdE1GTUYxbXc0SVZrYllhMklHVExP?=
 =?utf-8?B?SEFWb1JuWXFFRHdnV0p1K1FxZFhaeDBJdFVlRm1mSlFXMTAwTTVYbi9ha2ty?=
 =?utf-8?B?NW1BUlpXM1R3M1NCNHVDNk9wMU5maVZzenFlK1J4SWlYV0w5YzBsQy9rM0JH?=
 =?utf-8?B?bkg2Vm9JMEw1L3RHNkdEbm5jT01Kb01QVjYyS0lydFFxLzdENG5UcnpvSXAx?=
 =?utf-8?B?VUViVmVSZm1lS0JLNVlZOWtlUFRpcG0vak5SVENJa29VWGdRcWsrTEpieGwr?=
 =?utf-8?B?VDNkZ2lBMXMrV0llSE1UR0M3SFpudzJFQm53WHVFTW1HeVRuNEFTekVRam9X?=
 =?utf-8?B?dkNvRXozZzlrajVFRlZ2cGNKMzVrSHArd2Uydkt2cTRmcUZ6SUlQL2lwcUVY?=
 =?utf-8?B?eHlRVnVBYk1oZWhCL3pTYTlkS2wvd3hsYndNYTZhalhkNkcxbnlrTHZ6b2E2?=
 =?utf-8?B?NXI5T0pvbk1JUk9BZVFzVDgvOWxOUGd0ajBIb2pQaHQrRmFJRCtkMXdSbnlW?=
 =?utf-8?B?YTN1ei81TkV6OUkzVlVUZVFnejdZZ3JVUndEbWk5T082YUd2aDdNVitRVHND?=
 =?utf-8?B?TVJHRjZCT25GeWhsQlpKbGl5R0IzaUNXZHhhQTZ3a2ozdWhaOTYwdDBkTUtU?=
 =?utf-8?B?K29KQTJPRjlySmdkSEc5blpvdUM2b1hMZmhZaGVtOFRMaGt3NW9ROUc2UW9k?=
 =?utf-8?B?REw3SUlyR3dUdStkVWVxOEFFeDFNVkEyYVZITDZ2anorVzduVmNpMkswdExs?=
 =?utf-8?B?aXNJNHFoRXFHblc4V3plZmlWUloxYkhGcHNQSnhnaTM4T1R4UVU3WU03a3R2?=
 =?utf-8?B?QXFBaThpcWtJdC9MQlBRWlcvWmtLN3hZdzVXc244RmthQmdCQTgvM01OTnpq?=
 =?utf-8?B?RVJUbEd5a0hIc2twMWUyUGdxdXFJWXpOdGg5dHRoZ3lwY1ZNcVd1a1Q1WFpJ?=
 =?utf-8?B?VlovcWdkYUdLay9xR3JnRVVoSkx0UGk1ek5BN2lOalhsbVorMk1iT1ljd0do?=
 =?utf-8?B?SnI2YnozZkNFTTdpT3BKTXZTSmRGRUQ2N0hsUElKVnJlRTM5aGFac2h5QjhZ?=
 =?utf-8?B?RWZsSVZTbzk1NFJ1akl6bUNhdW03dEJpL3JDSkhZZmJTaC9weUN4eE04T2oz?=
 =?utf-8?B?WG5FVXBXaElwdDFGcHBnM3QrcEkvcUxBYmp2dTJ4STNVWGZ4MWpmV0FNcElH?=
 =?utf-8?B?Wm42K09saXQ5SjhBTjhzSGNnQTc5bzdsZSt6WkgzSGt4TUlNMUk5OVZMdmhi?=
 =?utf-8?B?enZjUVliWERlSUQzUS9hWjUweFFDa0hCTFdteGEydzAvVDI5SEI0T1ZCREQy?=
 =?utf-8?B?OUhvRFB0K3JMRlFuSWpTdW5XRjdKQWVkQStiY2NUbXp3WktlWlpvOE5PQ051?=
 =?utf-8?B?RFdPUFljTExPdVM1T3RQdmxnMFJZa0Z5c0FZRU9HNDU0QXoycHFaeTNzcys2?=
 =?utf-8?B?OTcrME9kNTRuQmdLdlBxSVF2U090VURhS2lud3BRYjJEck1LbGpHVEZnNDA4?=
 =?utf-8?B?aTVwanptZEhMYlgwZytPd0xWREFFZDArRjNLUVZKSE1lSzFTemFaVEhWc0RX?=
 =?utf-8?Q?GBPGLzNW3s+6WdQk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV1PR03MB788477.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3eca2cf0-2535-45ce-cf72-08df54c8bb7b
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 01:15:22.4353
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vOgt0MbhcxozYogJ/M7UQ4QrXJ/gcYLvn5u/su8NP552TUd4bJSN3QXi0WqvZf3ynwpP7svSsZamFmmDbox3HpjzODyiye4U+My3KvvZ52I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR03MB9575
X-purgate-ID: tlsNG-c201ff/1796692526-243112A1-1F24B816/0/0
X-purgate-type: clean
X-purgate-size: 3376
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTXlrb2xhLA0KDQpUaGlzIGlzIGEgZ29vZCBjYXRjaCBhbmQgSSBkb24ndCBoYXZlIGNvbW1l
bnRzIGFib3V0IHlvdXIgYXBwcm9hY2gsIGJ1dA0KSSB3YW50IHRvIHN1Z2dlc3QgYSBmZXcgY2hh
bmdlcyB0byBpbXByb3ZlIHRoZSBjb2RlIHJlYWRhYmlsaXR5Lg0KDQpNeWtvbGEgS3ZhY2ggPE15
a29sYV9LdmFjaEBlcGFtLmNvbT4gd3JpdGVzOg0KDQo+IE1BUEQgYWxsb2NhdGVzIHplcm9lZCBw
ZW5kaW5nX2lycSBzdG9yYWdlIGZvciBldmVyeSBldmVudCBvZiBhIGRldmljZSwNCj4gbGVhdmlu
ZyB0aGUgaW5mbGlnaHQgYW5kIGxyX3F1ZXVlIGxpc3QgaGVhZHMgYXMgTlVMTCBwb2ludGVycyB1
bnRpbA0KPiBNQVBUSSBvciBNQVBJIGluaXRpYWxpemVzIHRoZSBzbG90IGFuZCBhc3NpZ25zIGFu
IExQSS4gSWYgY29sbGVjdGlvbiAwDQo+IGlzIG1hcHBlZCwgYSBDTEVBUiBmb3IgYW4gdW5ib3Vu
ZCBldmVudCBwYXNzZXMgcmVhZF9pdHRlKCkgd2l0aA0KPiBJTlZBTElEX0xQSSAoMCkgYW5kIGRl
cmVmZXJlbmNlcyBOVUxMIGluIHZnaWNfcmVtb3ZlX2lycV9mcm9tX3F1ZXVlcygpDQo+ICh2aWEg
bGlzdF9kZWxfaW5pdCgpKSwgY3Jhc2hpbmcgdGhlIGh5cGVydmlzb3IuDQo+DQo+IENoZWNrIHRo
YXQgdGhlIHRhYmxlIGVudHJ5IGNvbnRhaW5zIGFuIExQSSBhbmQgdGhhdCB0aGUgc2xvdCBiZWxv
bmdzIHRvDQo+IHRoYXQgc2FtZSBMUEkgYmVmb3JlIGFjY2Vzc2luZyBpdHMgcXVldWUgc3RhdGUu
IFRoaXMgYWxzbyBjb3ZlcnMgYSBzbG90DQo+IHRoYXQgaGFzIGJlZW4gcmVzZXQgYnkgRElTQ0FS
RC4gQXJtIElISSAwMDY5SC5iIHNlY3Rpb24gNS4zLjMgc3BlY2lmaWVzDQo+IGEgY29tbWFuZCBl
cnJvciBmb3IgYW4gdW5tYXBwZWQgZXZlbnQuDQo+DQo+IEZpeGVzOiA3MGE3ZmUzYTU1ZGEgKCJB
Uk06IHZJVFM6IGhhbmRsZSBDTEVBUiBjb21tYW5kIikNCj4gQXNzaXN0ZWQtYnk6IENvZGV4Omdw
dC02LjItYXN0cmENCj4gU2lnbmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxteWtvbGFfa3ZhY2hA
ZXBhbS5jb20+DQo+IC0tLQ0KPiAgeGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRzLmMgfCA2ICsrKy0t
LQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4N
Cj4gZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jIGIveGVuL2FyY2gvYXJt
L3ZnaWMtdjMtaXRzLmMNCj4gaW5kZXggYjIxMDNkODIwZC4uYjI3NzRlZGIxMSAxMDA2NDQNCj4g
LS0tIGEveGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRzLmMNCj4gKysrIGIveGVuL2FyY2gvYXJtL3Zn
aWMtdjMtaXRzLmMNCj4gQEAgLTM0NiwxMyArMzQ2LDEzIEBAIHN0YXRpYyBpbnQgaXRzX2hhbmRs
ZV9jbGVhcihzdHJ1Y3QgdmlydF9pdHMgKml0cywgdWludDY0X3QgKmNtZHB0cikNCj4gICAgICBz
cGluX2xvY2soJml0cy0+aXRzX2xvY2spOw0KPiAgDQo+ICAgICAgLyogVHJhbnNsYXRlIHRoZSBE
ZXZJRC9FdklEIHBhaXIgaW50byBhIHZDUFUvdkxQSSBwYWlyLiAqLw0KPiAtICAgIGlmICggIXJl
YWRfaXR0ZShpdHMsIGRldmlkLCBldmVudGlkLCAmdmNwdSwgJnZscGkpICkNCj4gKyAgICBpZiAo
ICFyZWFkX2l0dGUoaXRzLCBkZXZpZCwgZXZlbnRpZCwgJnZjcHUsICZ2bHBpKSB8fCAhaXNfbHBp
KHZscGkpICkNCg0KWW91ciBjaGFuZ2UgbWFrZXMgdGhlIGNvbW1lbnQgYWJvdmUgc2xpZ2h0bHkg
aW5jb3JyZWN0LiBJIHdhbnQgdG8NCnN1Z2dlc3QgdG8gZm9sbG93IHRoZSBzYW1lIGFwcHJvYWNo
IGFzIG90aGVyIGZ1bmN0aW9ucyAoc2VlDQppdHNfZGlzY2FyZF9ldmVudCgpIGFzIGFuIGV4YW1w
bGUpIGFuZCBqdXN0IHB1dCBzZXBhcmF0ZSBjaGVjazoNCg0KPiAgICAgICAgICBnb3RvIG91dF91
bmxvY2s7DQoNCisNCisgICAgaWYgKCB2bHBpID09IElOVkFMSURfTFBJICkNCisgICAgICAgIHJl
dHVybiAtRU5PRU5UOw0KDQoNCj4gIA0KPiAgICAgIHAgPSBnaWN2M19pdHNfZ2V0X2V2ZW50X3Bl
bmRpbmdfaXJxKGl0cy0+ZCwgaXRzLT5kb29yYmVsbF9hZGRyZXNzLA0KPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRldmlkLCBldmVudGlkKTsNCj4gLSAgICAvKiBQ
cm90ZWN0IGFnYWluc3QgYW4gaW52YWxpZCBMUEkgbnVtYmVyLiAqLw0KPiAtICAgIGlmICggdW5s
aWtlbHkoIXApICkNCj4gKyAgICAvKiBNQVBEIGFsbG9jYXRlcyBhIHNsb3QgZm9yIGVhY2ggZXZl
bnQ7IE1BUFRJL01BUEkgYmluZHMgaXQgdG8gYW4gTFBJLiAqLw0KDQpUaGlzIGNvbW1lbnQgcmVh
bGx5IGRvZXMgbm90IGNsYXJpZnkgYW55dGhpbmcuIE1heWJlIGp1c3Qgc2F5ICJDaGVjayBpZg0K
cGVuZGluZyBpcnEgaXMgYm91bmQiPw0KDQo+ICsgICAgaWYgKCAhcCB8fCBwLT5pcnEgIT0gdmxw
aSApDQo+ICAgICAgICAgIGdvdG8gb3V0X3VubG9jazsNCj4gIA0KPiAgICAgIC8qDQoNCi0tIA0K
V0JSLCBWb2xvZHlteXI=

