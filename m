Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFF1606A336
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=jFkCjaRm
Received: from list by lists.xenproject.org with outflank-mailman.1522629.1709764 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbif1-0007zo-1B; Thu, 10 Dec 2026 18:14:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522629.1709764; Thu, 10 Dec 2026 18:14:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbif0-0007zh-Ui; Thu, 10 Dec 2026 18:14:30 +0000
Received: by outflank-mailman (input) for mailman id 1522629;
 Thu, 10 Dec 2026 18:14:29 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbiez-0007zb-24
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:14:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbiey-004AwO-2m
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 19:14:28 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1aebf8-e002-0a2a0a5209dd-0a2a4503a93c-18
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:14:28 +0100
Received: from [52.101.66.139]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1aec03-fae8-0a2a45030019-3465428bc630-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:14:27 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by DU4PR03MB10911.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 18:14:25 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 18:14:25 +0000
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
 b=Q2qqZP+52Brd9dQYhfi9GDmvY8oC26qXcQX7j58E3CkpQtbvYWGSOH2G1eh/CXThKVr7TulEh8eOJMFpWUqokxOVcihZL8uRSgjIzNzf2/EzNeR2X9/kC+BGjMtj7MrrPLeMkhRqpYsotDW/6y9Vco9JXD2wm2UfkVFZAaVYzy+DVdD/GNDXcqHmefnjngxIHjF9lPxTnBAsmM/4Wp1aOpTg/3VfUjwxJuPFsS/+XqCClSpdOozrp58ei4HqMxsge54Mqg9KHWn7q4ucQn9+BlNSqlfiYW1V1enx197Ktd9XxzcjARkMvmIubreaDM8qhSdsnIUtVv2+NO9PJozHWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eLmfIeJDQUWIoi15cDIZi7DCxWZk9zDF8ZK5wXli9b0=;
 b=C3Pl1MxTxPSJlVgOWLcLg6492174rCH5Yg6iY0cp5tU/Hu5eQUhEVHWJdLC0pO9vZI2Sm1WJab9AjmgR757yPHtk7HCY3qSgZMNbiijDzJzQ+ypCSVsF3tvlugiKbXEcpUuCyHSlYCSSCySjc5LpPXTjheU/5iMe4wlzk3H+IsZvL2ZjFq9qQVfEioQjlOggH+SaZzzsLSqj5lt7rF69D10mCnXzkQG0P8PyPxNn16tLnMnvdI9Lu1SB4rxwxBh1yGnzezPqRwt+ypooS1KvVRudXCl3+LHeXcNx/pKZXikjRpzQX1fpVVG2kYLv8u99iTdt6Sm+ExnJJLPEcD8z1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eLmfIeJDQUWIoi15cDIZi7DCxWZk9zDF8ZK5wXli9b0=;
 b=jFkCjaRmmi+EKeQ7t1DuWR+EyXfjnInQVyhf6HgziXsODyxdA9zWBZqeBcxRH84wHntM+SfsLtM8Wcu5ChllmwufmUlP0XjxeldGWModm+Uewa9M1TRkr/n0DrxBldfyLufyeLSL9DkP6u1DJnaMYk771R8adzUHegRrnpkYvW6K4nqMcvxuQ8dQ9yt/Rp3YDtw5biMnt8LmuywM7aTCJfvknRaL4OPri1oRtGDnRldmBXCZ0rNltj4nvFbARPHsbrWJY1CU0utRZ95ssR6oj8yhIaDqCde/4g0rDVFrInB7gkcEOyRX1PfYmiHLkyxMos5sFXVIGe3akSxdlNY+gg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: vITS: keep a partially initialized virtual ITS on
 the cleanup list
Thread-Topic: [PATCH] xen/arm: vITS: keep a partially initialized virtual ITS
 on the cleanup list
Thread-Index: AQHdiNJJp3fypshh6ESvD3qt7hQfnA==
Date: Thu, 10 Dec 2026 18:14:25 +0000
Message-ID: <20261210181418.271810-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|DU4PR03MB10911:EE_
x-ms-publictraffictype: Email
client-request-id: b1c8d08a-ea3d-42be-a73f-8627c17d4736
request-id: 4c28c148-b244-4153-4c8a-08df56e96c39
x-ms-office365-filtering-correlation-id: 4c28c148-b244-4153-4c8a-08df56e96c39
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|38070700021|10067099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|18002099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 LBwOj9WR45hra8fxsVp2VZrKUtdj6venSYwYmFLOVIwpJ1dMwJlQX1k/zK+r1nDkJILme6Tb/54taYZlma3NZgUPfDd/EmvpGQmuxuOxVk/MhuRhG2/NOBqqiuEWUaPOMVMk64yKvZHilH/3mlbG4Lotni0xp9AFuYvChjoDHPSWkpRiW3hR4ft3owq/Th40mj/gB+qitI3Rc/qgcgFe/PH989jeks/SVEAAJYDzBA6dg1I5EdBZpcKxRhX2qwyHVAjaLcG4VaoZPoZHc2WzVjO63M4D+/RWw4SZXBboTxudtjzW3Ioo+LQLEx4zUSSVNFv6lGR07VuHURRHA5t5rSMhqx8hkWw9fpjni2jnMU+OrQMo8F5rhKTE6ebhdSzCPHAmSxjT5VrnFWupaji+L2eIrud+Ppbyb7+5YGQrR21DgIl7BNUmeQmZS0UnXXQcEOLcIbnqfUUOyduDrERaQm0Yh1RngXlzLkmzsOAf5sr/2wA7tSgxC5Iwgq927w3zGzT3fkQ+rcUJn4p1oeio5cbr5xUKts32002qpXT4WOFqGZjIkm0AuN8U1cMryX50VgiVkus1qFLAvgRzlEAgAe3fqdKj1jutOnmO/Kkxcsp4S2HFf9VhMq+iOzeQptym5yty+5GQJht5/zGouywIDvbkiDN9hLO+l6frnLXN8O+VRJn1R2tyRwyAuZ177U2QOsW9Tzzg0f2TyDpBoln9LRhYIFXnY8PqU4in2TDL7UA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(38070700021)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?U1NTRGIzeERFMTRYS2lNd2dOc094UnFoM1ZHUlMvN2hvbDlTWTR3anhMWlhN?=
 =?utf-8?B?OWsxKzl3VUE5TldSTUoreDA4ZHVISFpTTHJ6aFRpNk95RXJjMjdvL0ZoMmw2?=
 =?utf-8?B?ZTJOdWJxcEszVm51RE5EZnpJQVlhZGk2TDh0d2lXMzFTVnJrVU4xWWNES0FU?=
 =?utf-8?B?RS9GbmY2Y1RaQ1pqWS9ndmRKWjlNOHR1Qll4V3NHckx1d0lFck9yc0VzZUZl?=
 =?utf-8?B?dTRIbnVWRFNEY0h3Y0xLMkVmeThvbUNmK3VVeGdVcU16Rk5XUDVHQW1DWFhE?=
 =?utf-8?B?Si91QmtjeDB4QlZ2LzJQc2w2RlZPRjljYUd3WnZXNG9QTytidGdjSlJ1VVFv?=
 =?utf-8?B?dGoyWjhadGZnazkzYkVQemRxUWZwVldDbHVVZldPRnhqWml1WHVSekFJZ2Ew?=
 =?utf-8?B?dThycWhwQ09NZ0kyaHIwQjFQamhxdFpkZ3lBc0Rla2pxRkozemxUalpROTh0?=
 =?utf-8?B?U3M2VGlia0tWNnF3NmZtdmZYejJLZ2wzMUl4VEEzVWQ0MHh1MjJTQWt0czRy?=
 =?utf-8?B?Nm4yd1VMTm1tSU9CaUJMR3VLNExGT01zUkg1Y1BodEVlTGJpbjJtclNMb0dt?=
 =?utf-8?B?UzF0dUdJTlBjdXVzNUVBbWx3Y3pTVXorOEh4WlBaaUNicE5GcDA5b0dxWEdv?=
 =?utf-8?B?Y0JoVHRHSStnRmxaSndTdnV0V1lya3RMVUlYU0ZKdlBiWHN4d0ROZ21sVENY?=
 =?utf-8?B?YVFGZkZtWGJUWjU3dVNiTVRBQnVDQTZRQWtSOGN5aFhzR0NFM3VrUXRSZXZC?=
 =?utf-8?B?RGEyQ2Npd3BJYk9Dellza1hiNEhwalRoTEtqV014TkpnY2pYNE1FM0Ryb3RI?=
 =?utf-8?B?TDErWDJZSXpVT2FrOTZwQ3NicTZvOEFia2JlVXJVUEhxWTBXVURFSUh1cm5D?=
 =?utf-8?B?T2ZzMHZTc2tOeG55RStlOWlOcEFON0FPMkM4dmlLekFpR3hKV2dmUjRjNng4?=
 =?utf-8?B?UUVoc2xJajV6WUZOdEp2QzJwMG1GMjNmYUxqQ0dwRlp4KzNyMHVPeTBLTnhl?=
 =?utf-8?B?TTd0cjBlaWJnUGdnUDhuSEs1WWxoRTBIa09YZWdKYUorVlowMVlTNW0vaDVr?=
 =?utf-8?B?Q1JkZFVGbUg5S2N2VUgyRUpTRHkwZ0R1d1NGQ08wQVg1ZXhLM1ErdS9jNDdp?=
 =?utf-8?B?a3dTdWN1VEx3akxvNGVlYTBCQ1NzMVRZVzBBeWJleG04OVIyd0RIdWdPS2tO?=
 =?utf-8?B?bktNRVFqZEExVDdDbnM4QzNqeUVpWFp6V0d5RkFDUVMzS2RhTUhNNDBWVkdO?=
 =?utf-8?B?NzRCTnoyY2FGNnllOTFFOCtnVCtMMzlTWWxVNjgxaE05VWdNOHZSU2VEbnRB?=
 =?utf-8?B?bDhhd3JUd05sSi94ZGJNK0FHV1doL1lCSXFaSWdUMFBnSXlJQUNxUU1NTTN5?=
 =?utf-8?B?bFo5WnU0Wk9UZGJ6V1k0elRmTUM5SmRQL2x1RFBZUVFQdzBtazNkN0xOQlhY?=
 =?utf-8?B?SVh0bG42SEcrN05CS1k5empEamVudS9GeUU2eFBVdjlaSTF5VnU2ZkpTcHNJ?=
 =?utf-8?B?Rno1REllMG9relZOTXhuRmR1L0g0WlhMWVdBQ1lqMVFUcmp2NStCTElPK2VW?=
 =?utf-8?B?SXhhTndSZUszcjQvTmd0Z08zUG03Y1hnb0tYcnRpUzI3TStac0Z3YWhtZVhl?=
 =?utf-8?B?dFBuYjhxdkZuSy9FWXlMVW90WEw3RGRxZkFwaDFPeXdsaENZS2RnVFFFNUIx?=
 =?utf-8?B?V2I1ZEE4ekt2dFdJd3VNS00vcHpsUEFGYXB1SkFqNEw4aGp3VnVCQlVjbm9Z?=
 =?utf-8?B?Wnk1ZnNJQ3k4UlZwM1JPc0RFbXp0dXZVOXBDUWQwMVRNUUVnWTJJQlZvYUpa?=
 =?utf-8?B?MFEzeWZWQTFlamtJMGk0SHVxVm5TVmJkSkd6NFVLUU1JSE1SbTN4YWZHNTRV?=
 =?utf-8?B?YlZaMkthRGVWazJLMnVXcUUzd05RVTdBUTIxcy83WUxyRHBhRVFsMFA4TTVa?=
 =?utf-8?B?WXMrRkpqY05VR0tGUWtWaGVya3FoT000THZqR1BKbUZxRTlrcmE2N2F6VEdp?=
 =?utf-8?B?Vi9FRWxYeTdTUFpvRzlQbTFKNmI4TjZXcCtUWUUwWjR6QUh6RkRqMm1jSkwv?=
 =?utf-8?B?Ky93bVg0Z2dMWVBaS0JHNGJXaVFzRjNna1EvSithN0w4dnV2NmVQWTRiV2tw?=
 =?utf-8?B?c05nU1VKTWE0VHJPK0Y2U0lBWElCZTVXSXNWVE1lNGJUVHVaL2JjWGgycGRG?=
 =?utf-8?B?KzQ2bjdSZTIyQzZMbEdMeDBHM0NlNzNSbnFIWlMxYWFmNjFTRU9qb1YxK1FL?=
 =?utf-8?B?MEc4NTJtcGFneFB5RlBaemYyQml0Zit5L2UzZHhoY0RLeWt2djA0eTNUMThE?=
 =?utf-8?Q?m7//hiIra4yxVHDJma?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c28c148-b244-4153-4c8a-08df56e96c39
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 18:14:25.2248
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 24DnZ6mQzeF0sP+IFYNYbq1zfXDZJVHlqeDAGscAArFP57phYg9qrExFti/fh55S3ilEaoIVtglqIWCBmlhbTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR03MB10911
X-purgate-ID: tlsNG-33051d/1796926468-77AF14E9-FA07A944/0/0
X-purgate-type: clean
X-purgate-size: 2386
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SW4gdmdpY192M19pdHNfaW5pdF92aXJ0dWFsKCksIGRvbWFpbiBjcmVhdGlvbiBjYW4gZmFpbCB3
aGlsZSBtYXBwaW5nDQp0aGUgSVRTIGRvb3JiZWxsIG9yIGZsdXNoaW5nIHRoZSBJT1RMQi4gQmVj
YXVzZSB0aGUgdmlydHVhbCBJVFMgaXMNCm9ubHkgYWRkZWQgdG8gZC0+YXJjaC52Z2ljLnZpdHNf
bGlzdCBhdCB0aGUgZW5kIG9mIHRoZSBmdW5jdGlvbiwNCnZnaWNfdjNfaXRzX2ZyZWVfZG9tYWlu
KCkgbmV2ZXIgZnJlZXMgc3RydWN0IHZpcnRfaXRzIG9uIHRoYXQgZXJyb3INCnBhdGgsIGFuZCBp
dHMgTU1JTyBoYW5kbGVyIGhhcyBhbHJlYWR5IGJlZW4gcmVnaXN0ZXJlZC4NCg0KQWRkIHRoZSB2
aXJ0dWFsIElUUyB0byBkLT5hcmNoLnZnaWMudml0c19saXN0IGJlZm9yZSB0aGUgSU9NTVUNCmRv
b3JiZWxsIHNldHVwIHNvIGRvbWFpbiBjbGVhbnVwIGFsd2F5cyBmcmVlcyBpdCwgYW5kIHJlZ2lz
dGVyIHRoZQ0KTU1JTyBoYW5kbGVyIG9ubHkgYWZ0ZXIgdGhlIHNldHVwIHN1Y2NlZWRzLg0KDQpG
aXhlczogZjlmNmIyMmFiZjFkICgieGVuL2FybTogTWFwIElUUyBkb29yYmVsbCByZWdpc3RlciB0
byBJT01NVSBwYWdlIHRhYmxlcyIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29s
YV9rdmFjaEBlcGFtLmNvbT4NCi0tLQ0KIHhlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jIHwgNiAr
KystLS0NCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0K
DQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRzLmMgYi94ZW4vYXJjaC9hcm0v
dmdpYy12My1pdHMuYw0KaW5kZXggYjIxMDNkODIwZC4uYWVjNjY0ZDI0NCAxMDA2NDQNCi0tLSBh
L3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jDQorKysgYi94ZW4vYXJjaC9hcm0vdmdpYy12My1p
dHMuYw0KQEAgLTE0ODEsNyArMTQ4MSw4IEBAIHN0YXRpYyBpbnQgdmdpY192M19pdHNfaW5pdF92
aXJ0dWFsKHN0cnVjdCBkb21haW4gKmQsIHBhZGRyX3QgZ3Vlc3RfYWRkciwNCiAgICAgc3Bpbl9s
b2NrX2luaXQoJml0cy0+dmNtZF9sb2NrKTsNCiAgICAgc3Bpbl9sb2NrX2luaXQoJml0cy0+aXRz
X2xvY2spOw0KIA0KLSAgICByZWdpc3Rlcl9tbWlvX2hhbmRsZXIoZCwgJnZnaWNfaXRzX21taW9f
aGFuZGxlciwgZ3Vlc3RfYWRkciwgU1pfNjRLLCBpdHMpOw0KKyAgICAvKiBEb21haW4gY2xlYW51
cCBhbHNvIG93bnMgdGhpcyBJVFMgaWYgZG9vcmJlbGwgc2V0dXAgZmFpbHMuICovDQorICAgIGxp
c3RfYWRkX3RhaWwoJml0cy0+dml0c19saXN0LCAmZC0+YXJjaC52Z2ljLnZpdHNfbGlzdCk7DQog
DQogICAgIGlmICggaXNfaW9tbXVfZW5hYmxlZChpdHMtPmQpICkNCiAgICAgew0KQEAgLTE1MDMs
OCArMTUwNCw3IEBAIHN0YXRpYyBpbnQgdmdpY192M19pdHNfaW5pdF92aXJ0dWFsKHN0cnVjdCBk
b21haW4gKmQsIHBhZGRyX3QgZ3Vlc3RfYWRkciwNCiAgICAgICAgICAgICByZXR1cm4gcmV0Ow0K
ICAgICB9DQogDQotICAgIC8qIFJlZ2lzdGVyIHRoZSB2aXJ0dWFsIElUUyB0byBiZSBhYmxlIHRv
IGNsZWFuIGl0IHVwIGxhdGVyLiAqLw0KLSAgICBsaXN0X2FkZF90YWlsKCZpdHMtPnZpdHNfbGlz
dCwgJmQtPmFyY2gudmdpYy52aXRzX2xpc3QpOw0KKyAgICByZWdpc3Rlcl9tbWlvX2hhbmRsZXIo
ZCwgJnZnaWNfaXRzX21taW9faGFuZGxlciwgZ3Vlc3RfYWRkciwgU1pfNjRLLCBpdHMpOw0KIA0K
ICAgICByZXR1cm4gMDsNCiB9DQotLSANCjIuNTMuMA0K

