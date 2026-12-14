Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAF5606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=C3Lbugin
Received: from list by lists.xenproject.org with outflank-mailman.1530652.1713254 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI6-00027G-Bd; Mon, 14 Dec 2026 20:04:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530652.1713254; Mon, 14 Dec 2026 20:04:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI6-000271-8Y; Mon, 14 Dec 2026 20:04:58 +0000
Received: by outflank-mailman (input) for mailman id 1530652;
 Mon, 14 Dec 2026 20:04:56 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCI4-0001m1-9T
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:04:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCI3-000y6O-MF
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:04:55 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be5-bab6-0a2a0a5309dd-0a2a4505d0ac-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:55 +0100
Received: from [52.101.70.129]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be7-4cb1-0a2a45050019-346546811998-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:55 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by AS8PR03MB7509.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:54 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:54 +0000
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
 b=fsw8wCsTTI4V3nTrA2/zW1ety1sFql7EEyxuI4q2sbJ/HLpVOdntZgXSCUUjOzA3ieSijt82sw6zfVo+eBp37PxWaFRVLuIjcCR8bwnl+Vg7M21Ra+g7jyv38i80m7yjGJJITEM515TkNehOIZaTpz67oTyWD3DiXQnfsnBY1iWoxYzuuH3Sx+VYiJKOHTOu61PBMcg7/4W7PaJLxPDyUf66PIzIolvCIwsfv9Wr5eDBOJE5+oHpW9cJUQoWT2fQroK/Dj1aLSP/M5/XaRQItTjwqXRE/95MZo6ZWjpFoBon84aag0kPiHsuzEoSQJulxgBpx1Qspq4HI9w/P+9Kmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xzNhBoi4YU7GhSeMGYu7WgTJ1MqxUYFyOkRwf+pTkvc=;
 b=DgM9qCVjAU017dgjlYbIrOX5fLXMDqPtWbMH0N84Ph/w5T9yC1ahEo38+0+1Ytuh2/7Uck8wNn7fo40lg0IiZY6+Lo+yYK2bz5/F0jlOYjF1Bjax4KQZEGAoaU8goGGVGgHCPcUk1wVi6vMPdsTa0wA/C7DR65UGmjL8kMX59pQOsCiX2bWsfJ4hvJymVtzo8ycFHbaH1jbdRp1d9SoJr4SSaZNYUWoIACubEbPnAoShdWbnbn/m2LTRygQccxBByyKTRIYxw1L8cjlcIoq2NO31Zwn5xXwCriu00Kh9tDoChvntsA0cHSrpWKAvmS5DN6u2cD+rYKQ3dkvQ6Btdjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xzNhBoi4YU7GhSeMGYu7WgTJ1MqxUYFyOkRwf+pTkvc=;
 b=C3Lbuginc7uKPdnKqNf5H76ffXl1NfR7TF84/kdYS1KRwepjixFutK/H8OpKjx7V2D4CGTZvjLcwUncBAfjlJpyClt48uP0ALLN2rgF0hg6TBMPhipETGcCjHnN/3tvWAcXpxEnZ3VEuXHgOPClBZO4jYniJpL6A6HXzSC7uKn3q/i7EbJsH98Nhq8rvceIxoHQxQKaQ2DWJH+dANTcC6RPeXzEH5ikndR8uKBHjV+hbacIv3ex4pXGIqXlmlH8nj0Dr4iQktZE/2eWry3SRVlLePopk4AoDrCs3WbayoZYlFxgTvxnZsrHEKlDhtkPbOhudHPdY/tYxWbz+HJ6Yjg==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Nicola Vetrini <nicola.vetrini@bugseng.com>, Doug Goldstein
	<cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste Le
 Duc <baptiste.le-duc@vates.tech>, Dmytro Prokopchuk1
	<dmytro_prokopchuk1@epam.com>
Subject: [PATCH 04/21] eclair: update the Rule 20.7 deviation matchers
Thread-Topic: [PATCH 04/21] eclair: update the Rule 20.7 deviation matchers
Thread-Index: AQHdjAZiPDbTAQmsoEi5KGLLwCINZQ==
Date: Mon, 14 Dec 2026 20:04:54 +0000
Message-ID:
 <0743798e5734c893d5255bc084f0941661df0d49.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|AS8PR03MB7509:EE_
x-ms-publictraffictype: Email
client-request-id: 677c82b4-e1b4-4a76-87f4-a294cd38cf4c
request-id: 7695a9b6-ef70-4d84-b03b-08df5a1d8516
x-ms-office365-filtering-correlation-id: 7695a9b6-ef70-4d84-b03b-08df5a1d8516
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|42112799006|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 RdR2SliKaOdeJNXcV+Z9h7RGcpkbNxWT8gie+BSKs/D+KhAy4kslCOuwIys+P8PWEuaOsTpPKnwCvkW1Sz6JFl8BPUCV8MXHrSckqEGGPTOrdO3vLDkdwuSE18abu5ycvSE6vWh4Gd2BPPfLRKtMvz9ARvcMU0bFF6BnxDK4z619CMilEBZNUyyEaB85Geu4KnVD5UOpybMIR2d9siNFHWSI4XbyTQOyUyJxZV357TZvrWoqOw7am5Dpb/5OS0IE+uKn4L4QokFjHcV7SoAxZG8eAOYzC/vJQFmUsqSFaeYtIutuhngkolNRER7hUbifq21IhrBTWbIY9PcC2MmoX6hr9/liTtJFrjGIV03A+9Q3BmwiFbEUzgAo8qMQl16gWKCVmo4/je7CJt5RZYpHu9pVr5+ihKK0ZsQL1tYX4r43wI/l8DoDWz1qNhzhmWGtPrmjBDQR2IH5KHwht0VeDglOXA+/KPSpswRo2QDfXeMn1OKXclQf54/DNRsI2LtdCvXaA4nE9fvMhn2SYfV6f3PRd/WryKW87B0v8Gqe9rqOL9z21vAbNxMjpvDoQNXJCd1wfB1iQNOxHyNFEMCrmcfry9xVRXVW3pGEtABzcaan8lMUwHW4oadx0kTqOPVUWsQi65jiA7w7c5vQz1KyYpumtgegKXiT4ywO/7IzhfFmT0fiseHx3AKz+UGuIT14sl6jZEiOTSs3VpcoNChlsVczt4iZ1M9b+e1x9oSFQA8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(42112799006)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZlJHTktTL1FlRWs1SGdlSFM3VFlIRnRNNGFDVUhCRjJVQXVGTmdxWGtHTy9h?=
 =?utf-8?B?R2x5c1FPdjNBcVZDRm8wcXBVYitYSjBqR1JjSjFRbDNYMmxaRGNXVzlxZUVV?=
 =?utf-8?B?akp4RjJueWk4VjZFOE5pZS8rczZMWHlLeWhjMktSWXhobExvK3VmKzdXNm9S?=
 =?utf-8?B?ZnJsQ01IWTlSL3RTTEtaUDdCN0gxTVN1QU9aK0JnOXdPRDErc3NjVXV2K0Zz?=
 =?utf-8?B?NE1WYzNPWWNhaXBFWVFVSmtJbHI3a3Z0RFZYTVVuMk9yVG93dzRyZEVVS3R3?=
 =?utf-8?B?NS9Dc0tHd2N5NUxQMVJ6M0NLQkJsMSthdWpLVmNRckd1WE1zM3NYRzNCSTUx?=
 =?utf-8?B?NVg4VkpMR0NLT1RZR1UyQmpUWHV3YWljRlQvckR0MTdIWjAyREozVzVTTWQ3?=
 =?utf-8?B?cStkSEU1Y3B6NWVEUzNzZHg1VGQ3bG1GcVk3VmFnVHp4Rkxta2JySk1FdGtq?=
 =?utf-8?B?TjFQanVxR0NQdnkwMytvN09PbzhtY3JKNUJkME50MTQ4ZjFSN29rKzIxVFlR?=
 =?utf-8?B?aURqVUFjYVRhazNaN0o3QVgvYk1xSVBHK3p5TzgzWlRVaDZKU1paZlVRakF1?=
 =?utf-8?B?OWUyMWhoQmhOemRxM3d6R3hudGVGZHVUQnI4N2F5WGhLcVFGUFFEbnBZcnNC?=
 =?utf-8?B?TE5GQzRwS0JkVmt1ZWd3aWpTdzJUM3I4bU5jdk1vVzdoZDVKWHhIaW52WkJY?=
 =?utf-8?B?UU9SWGdOdGp2SXM5WU1mSFVUSmw5K1U3ZHFxSU1jUjhoek8vNmdpUlRGdGpW?=
 =?utf-8?B?dnVFenl0Q1gyTldMYWFNNnVnYTZnODFUOFZTNkhaYzVRTmhuMndibkxQTEZl?=
 =?utf-8?B?YlVlYXpXcXlRWC9qTjBIYnUyRDRvQmNxaWFZU2lFQjAzYW9uR2Zad3NQR0J5?=
 =?utf-8?B?TEJNOGo2V2hJTU9xM0M1dWdqT0tSTGg3QS82dVdyS2hQMXVManFPZ3pqd3hL?=
 =?utf-8?B?NzhKczUxUE04K01FcDRHVSszbDRvMlJKZ1FyL1JYSVdDTEU5VW0vc0pwSCtD?=
 =?utf-8?B?U3lmS1IveVNIbDBsWldjc1QvVTFNN2JNbUNXY1ZkWFBpVGJXMTdPWnFlMXZx?=
 =?utf-8?B?ZVRzczlEVXAzR0ZJSHIyRXhYU09YQkJLRzczZ1MrckFwS0RoOThDd3lpZStD?=
 =?utf-8?B?NFN0OUo4R3h2ZHAwbUp5STAyK2hnek5nT3dsV0JoZWJTTVVwSS9yV3hKaTlw?=
 =?utf-8?B?SGlJY2lReng3ZVNJRFZkM2pPMm1Zem1tbCtYWEk4Z0kvNktUQ1d3TnA5Zzgy?=
 =?utf-8?B?b2hzOUQrOGZtVUoxQ05CREpmMFovcWlSdWloR2s0anVBdzUyZzh4RlFueSt2?=
 =?utf-8?B?Z3BGdW5IVFRhNTR6OEVtVlJQaUR4YnNkb1grSGxGc1BEVkxXam1UUUVYL2Zi?=
 =?utf-8?B?VVBSU0VUTVl1T0ZYVGg3d0R5MlhhYUpucHNtOStvN3c1Lyt0TC95dGFlZ25N?=
 =?utf-8?B?L0wvK1JXaXF3NDQzQVdQZzlmelMydE5RdmNpZGlnVi9wRzhQZHZINFNSQU5n?=
 =?utf-8?B?enhvRFdYVmFDcml6VlU3V3IxNDU2RXBweUhubHdqRUZhUEY4THFsVnMyT1pm?=
 =?utf-8?B?RUdyUzFvb3M3bGNNRVpKRit1eHhnZjAzWVF5d2JDdDN4L3hxSWlzSnJrNDVa?=
 =?utf-8?B?TzU2V005VXFDY2U0d3Y0VnVHeWpLaTJWbDMwZ2QrUVgzYmV5c0RpZjNMWXRZ?=
 =?utf-8?B?TW8zZmR6T0loMHJ4N2NyYXorVkQ0L1ZsUE11WFFyY25XQlpkQ3cxOUFEVWFZ?=
 =?utf-8?B?OVQ4Ti9tT2xKL0ZySlNTQmM3Y3ZqREdIUjduUHVQeFVKcHVuSVF5YjV1VlEr?=
 =?utf-8?B?a3d2K3dvRnduREQ2RVhFVzZ1MFljT0Y0TUxSVVZOT3ZzQ3NxVmhJdjZVNVBC?=
 =?utf-8?B?T0Nwc0R1bU83UzRza3hOOUdHUDVmdjBGWUF2Q2paQm5yaVN4UmJWSXlzZTJ0?=
 =?utf-8?B?MVYwZ3J0S3czUmdTeHpxeVBPSkFwUzdhU3JXUmd1WWRORHZHc2VnWTVZenpR?=
 =?utf-8?B?V2I5MUY2NGZLalQrQm5YV3VSZ2JydlBEM3NpVDhhYXYwa1RTRVFvRTg5Qjls?=
 =?utf-8?B?Q09aeFo4Y0s3NldWVmhISCtyaWNKY3dmZkFHcHNibmxBMFNlWnNjL3d1S2xi?=
 =?utf-8?B?M3o3R2VGeHFScitGV0Via3Nra1hGcXBOQjVtSWQzNm9kUEhneStJY2pkQ1JU?=
 =?utf-8?B?NkFJaEtHakVsL2puTUtHdkxlc0NCWWhIRUxzc1ZzTm5JemFqVTZvUUZQd1Va?=
 =?utf-8?B?WmFFUGpoYkFCQUkwNWduMkt3ZkE3Q0dYaUpYa2ozVnJKN2xJR3VnSGVDWEJP?=
 =?utf-8?B?enpBYStDK0RGOFRSc00yS0toTFhXWVdoNUZQY3ZNcTQ3bHoyVnJNRW1RbWFX?=
 =?utf-8?Q?XhafW/n6DbaYfiT4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7695a9b6-ef70-4d84-b03b-08df5a1d8516
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:54.2554
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SJLf9DBr1EeELfnzh8pmSeGOFIRV0TLMKlHxOfNqb5JZBONfuOeaVL4GoWCakfoUB8mJgjdKfTRi8CR3cLpZX/TzweWT6+4WWid++/+atiA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB7509
X-purgate-ID: tlsNG-c201ff/1797278695-F46A52A1-255E3E48/0/0
X-purgate-type: clean
X-purgate-size: 2666
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTmljb2xhIFZldHJpbmkgPG5pY29sYS52ZXRyaW5pQGJ1Z3NlbmcuY29tPg0KDQpSZXBs
YWNlIHNraXBfdG8oKSBhbmQgc3RtdF9jaGlsZCgpIHdpdGggc2tpcCgpLCBpcygpIGFuZCBwYXJl
bnQoKQ0Kc28gbWFjcm8gYXJndW1lbnRzIHVzZWQgYXMgc3Vic2NyaXB0cywgYXNzaWdubWVudCB0
YXJnZXRzLA0KaW5pdGlhbGl6ZXJzIGFuZCBjYXNlIGxhYmVscyBzdGF5IGNvdmVyZWQuDQoNClNp
Z25lZC1vZmYtYnk6IE5pY29sYSBWZXRyaW5pIDxuaWNvbGEudmV0cmluaUBidWdzZW5nLmNvbT4N
ClNpZ25lZC1vZmYtYnk6IERteXRybyBQcm9rb3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFAZXBh
bS5jb20+DQotLS0NCiBhdXRvbWF0aW9uL2VjbGFpcl9hbmFseXNpcy9FQ0xBSVIvZGV2aWF0aW9u
cy5lY2wgfCA4ICsrKystLS0tDQogMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBk
ZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdpdCBhL2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VD
TEFJUi9kZXZpYXRpb25zLmVjbCBiL2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9k
ZXZpYXRpb25zLmVjbA0KaW5kZXggODkyZDJhNjQ0YS4uMjhmZWFlNmQ0NCAxMDA2NDQNCi0tLSBh
L2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRpb25zLmVjbA0KKysrIGIv
YXV0b21hdGlvbi9lY2xhaXJfYW5hbHlzaXMvRUNMQUlSL2RldmlhdGlvbnMuZWNsDQpAQCAtNjQz
LDEwICs2NDMsMTAgQEAgaW4gYXNzaWdubWVudHM7ICg1KSBhcyBpbml0aWFsaXplcnMsIHBvc3Np
Ymx5IGRlc2lnbmF0ZWQsIGluIGluaXRhbGl6ZXIgbGlzdHM7DQogLWNvbmZpZz1NQzNBMi5SMjAu
NyxleHBhbnNpb25fY29udGV4dD0NCiB7c2FmZSwgImNvbnRleHQoX19jYWxsX2V4cHJfYXJnX2Nv
bnRleHRzKSJ9LA0KIHtzYWZlLCAibGVmdF9yaWdodCheWygsXFxbXSQsXlspLFxcXV0kKSJ9LA0K
LXtzYWZlLCAiY29udGV4dChza2lwX3RvKF9fZXhwcl9ub25fc3ludGFjdGljX2NvbnRleHRzLCBz
dG10X2NoaWxkKG5vZGUoYXJyYXlfc3Vic2NyaXB0X2V4cHIpLCBzdWJzY3JpcHQpKSkifSwNCi17
c2FmZSwgImNvbnRleHQoc2tpcF90byhfX2V4cHJfbm9uX3N5bnRhY3RpY19jb250ZXh0cywgc3Rt
dF9jaGlsZChvcGVyYXRvcihhc3NpZ24pLCBsaHMpKSkifSwNCi17c2FmZSwgImNvbnRleHQoc2tp
cF90byhfX2V4cHJfbm9uX3N5bnRhY3RpY19jb250ZXh0cywgc3RtdF9jaGlsZChub2RlKGluaXRf
bGlzdF9leHByfHxkZXNpZ25hdGVkX2luaXRfZXhwciksIGluaXQpKSkifSwNCi17c2FmZSwgImNv
bnRleHQoc2tpcF90byhfX2V4cHJfbm9uX3N5bnRhY3RpY19jb250ZXh0cywgc3RtdF9jaGlsZChu
b2RlKGNhc2Vfc3RtdCksIGxvd2VyfHx1cHBlcikpKSJ9DQore3NhZmUsICJjb250ZXh0KHNraXAo
X19leHByX25vbl9zeW50YWN0aWNfY29udGV4dHMsIGlzKHN1YnNjcmlwdCkmJnBhcmVudChub2Rl
KGFycmF5X3N1YnNjcmlwdF9leHByKSkpKSJ9LA0KK3tzYWZlLCAiY29udGV4dChza2lwKF9fZXhw
cl9ub25fc3ludGFjdGljX2NvbnRleHRzLCBpcyhsaHMpJiZwYXJlbnQoc3RtdChvcGVyYXRvcihh
c3NpZ24pKSkpKSJ9LA0KK3tzYWZlLCAiY29udGV4dChza2lwKF9fZXhwcl9ub25fc3ludGFjdGlj
X2NvbnRleHRzLCBpcyhpbml0KSYmcGFyZW50KG5vZGUoaW5pdF9saXN0X2V4cHJ8fGRlc2lnbmF0
ZWRfaW5pdF9leHByKSkpKSJ9LA0KK3tzYWZlLCAiY29udGV4dChza2lwKF9fZXhwcl9ub25fc3lu
dGFjdGljX2NvbnRleHRzLCBpcyhsb3dlcnx8dXBwZXIpJiZwYXJlbnQobm9kZShjYXNlX3N0bXQp
KSkpIn0NCiAtZG9jX2VuZA0KIA0KIC1kb2NfYmVnaW49IlZpb2xhdGlvbnMgaW52b2x2aW5nIHRo
ZSBfX2NvbmZpZ19lbmFibGVkIG1hY3JvcyBjYW5ub3QgYmUgZml4ZWQgd2l0aG91dA0KLS0gDQoy
LjQzLjANCg==

