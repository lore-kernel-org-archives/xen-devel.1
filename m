Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F386606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=md8XLNQV
Received: from list by lists.xenproject.org with outflank-mailman.1540039.1717968 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWav-0000pD-EB; Fri, 18 Dec 2026 11:57:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540039.1717968; Fri, 18 Dec 2026 11:57:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWav-0000oc-Av; Fri, 18 Dec 2026 11:57:53 +0000
Received: by outflank-mailman (input) for mailman id 1540039;
 Fri, 18 Dec 2026 11:57:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xeWat-0000l3-TQ; Fri, 18 Dec 2026 11:57:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeWat-00C5mt-9s; Fri, 18 Dec 2026 12:57:51 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b251fac-2eae-0a2a0a5409dd-0a2a4505d476-48
 for <multiple-recipients>; Fri, 18 Dec 2026 12:57:51 +0100
Received: from [52.101.66.117]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b251fbe-4cb1-0a2a45050019-34654275bbad-3
 for <multiple-recipients>; Fri, 18 Dec 2026 12:57:51 +0100
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com (2603:10a6:10:471::7)
 by AS2PR03MB9395.eurprd03.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 11:57:48 +0000
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e]) by DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 11:57:48 +0000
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
 b=E+R5rCj/L/kwlCNVOC6FmZ7BuZvJ9tOU4Djr+MQdBNtr3GqCBxU9Rf3ozPqIkmxykObtKAc8jziqElDVPCIwi+h1PSZq9QdG7v5apK8wz2WaEUzUgNTWRG0V14vx1pXbS4IsW4q8flzmqKeG4U6DSA+rbaeqca62xzDxaBGtVEEovBzPxoYxe8FhBxnt27QKfpduGhCIYiehgzemhaHNPJ7BhCfSByafOdGEPausZL4LIahAti/tr8tVE1/6UAi8GuMxQs9LGzsPwcMjZ0aeJrUwKaq1H3svw6gZYzL6E98GcRYPSt5G0NYYxiQi3kjJcbGTZcCS1h7w/vvpQjxD8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GlVy0FixSAK6w6wlhKwW6hpLfBDlln8qml9fquVF6+M=;
 b=E2vFYVHTNv8E2NxmStMTscUa5K/zczFfImpaBgoqpAxzCAJG5Iq+JbECx7+VIf1MwPp1LdKJYkTEIrJ8ezzgPJT13I2+KIhOsOMP/1BdLFCVwQyqOO0YWbSJSJ21QDPb4CvkYuL07u9h1FFq2ArFlO+AjIcpIEGr7SM+//eoejKPFwyF661Cum6t/huEI0dgUmvxG8esPVFHS1sgOFeydvdQwjt77DmZTY5DAHns+nvPlDuw+EwcqEfG+GKS/edKlZIcSqS2S4UmEJp8OxD70WTZgaYuQSM7f/+o7yDhraoZhkvsB6qZAIofZKZ115hufy/ljVgrJzOHu/CK8EaVRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GlVy0FixSAK6w6wlhKwW6hpLfBDlln8qml9fquVF6+M=;
 b=md8XLNQV6I2soBeqfdTjoLjM+cItdaEHB72HDWo6i14MlRDh+Xt7YW4WO0fUpKxAxmPVrAqAXX8NpKlX8LmCmSRYqc3XKWW1/U9JtvtBWNM0FOIZqEwpxSPv3a3cYKFsqC93HkatC1fRnyVBGlXKZkp/iV1nwtPhLS6jHGd6lfQNDc/MDS9ZzIGRlF9NGe78lncW9MVBYoZ6EAGTaaSU+EzoyGhoefxaehT5zosHJjBkHAs2BZbsCIoTh4BRntgD2R+3/Ljn7/e0N6zszLZjeSWP/kW5QkRRJcEncV3cV2AKMldrynT0FTBzbNOQ9ovu9818uhRLBwaF/CTM6ayLVw==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Xen-devel
	<xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH 1/3] arm/pci-designware: Return negative errno on ioremap
 failure
Thread-Topic: [PATCH 1/3] arm/pci-designware: Return negative errno on ioremap
 failure
Thread-Index: AQHdi6vqkUSSZM4QD0KbcdPbETRKvLditqeA
Date: Fri, 18 Dec 2026 11:57:48 +0000
Message-ID: <DNNU9PLQS30L.Q48F9519A0DV@epam.com>
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
 <20261214091715.2026622-2-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214091715.2026622-2-oleksandr_tyshchenko@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU0PR03MB9173:EE_|AS2PR03MB9395:EE_
x-ms-publictraffictype: Email
client-request-id: cee21b06-2645-40a7-a918-2de109d66a29
request-id: 7fde383c-fd8c-424a-4579-08df5cfe22f1
x-ms-office365-filtering-correlation-id: 7fde383c-fd8c-424a-4579-08df5cfe22f1
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|18002099003|38070700021|22082099003|10067099003|261028144727099003|261026140227099003|261022105027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 3DVBTtOj1Rn3mXZy4ib7/fnpsW3zdJrDoC2K8X6d9GJqJacxfsHXdSrVPv+spJgxRUnQxINfGsIE4t5K6zqHU1enyI5+wySuVt8TTxiJf3b1M3m6GHoiX1/sLNeW2vR/AQv5w708Q+eUaL/3zHGX1xjBd2giOzL3MRQY5sSj6EZpUnmaR4yvXcJSYMy+l7KgJbljRiMVNU/AtV87+ohBpsfTDBPPQC2IUFdepBuxc+Wk/hOUGoIeuEwG8JZTdCTOFYut2hTyY/h1C8KAZ4qXiBlx9da0J+jl8K5wZ1uwozoJnVfNlRUkhhBGVs6uvaKVpAUq3x//m+jlcxKT49ZthhHRRm2tGBKc27agsECr8s9iomk0VwoVJMbmKpN0NwBoaENBBXtHSYxdKHVZkv4ZX6EFBGeEKZSa7HO/pGsR9eusQV//ymiq5ypuJHVEpjqYideGrh0xonCbjh63rXYu9szJ+LrdG+7xEI0PrJcW9+sAPh8yu29Plz/fwIx9CsOviuw4gjxbaNsxF5QrGYfZ2ZZ5Jx0Yyk2aIfqKRuztMtG308FLmPij6JPdNHVvOhpPl5VvmapKcOm/MA/uZG4BJDCK/CnaDOfOXWsIYUiJu0bJT4hIvOdMp7xQWO36+dGzkXb5Yw9PPZ3oZyCu4CCKT4P/vleaeDJfzwdOoiuPWc/q3ZbgOCEHy9tQLTk2FATg3cjY2Y03azOofW4FvqiqxcXuLc5E6Qf6PPDCaXhYo8s=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(38070700021)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Y0hHVzFSWEJGcEQ1YmZZVFAwaWJjK0w0bWVHR1Ric3hZMDkwVzdaZ21hT1RG?=
 =?utf-8?B?WnlPOUxFbGsyK0dJWkRrVzU4S1JySGlneVVyR0wwK1lyY1NzeUg5YXFTQVZP?=
 =?utf-8?B?cmV1SHFzL0pBRXhGSThseDMwT1Y1Y09ORHQzemJla29weWFSRnNLZ0R2S2Qy?=
 =?utf-8?B?M21uc3c2L3RSTURwUnhYMlU3dXlsSnVKQVJHNjB1TFltQzlCcllvTitZVklB?=
 =?utf-8?B?OFhzY3JaekdmZWlBc25vY0xZWkEzeFJCelVxeEErTmE1WnZMQ1ROUVl0QkVj?=
 =?utf-8?B?dHgwdFNlNHg4VmtUUzVNa1hiL2FoUnB3VU0xNjdPbzlMNmVHMGdMNE5HSU15?=
 =?utf-8?B?YUNFdm93djFSbUlEU2F0RHlHWmNQZmt0cDVybzFjL2k5Tk1RYVJ1OGxPZEhL?=
 =?utf-8?B?cGowdEYvbkluTUcvekVua2FsSXY0Z2xDSnRiTWVjNFAwU3JXRC9ZcC95UGdr?=
 =?utf-8?B?bEdYQWZ6VmFwbmszZEtYNFJkNU9admpPekY5MWdoVnhITjdDQzJKajNDbXVR?=
 =?utf-8?B?TENHRVZ5Wm9sSzN0c0lEV3JIcXArVTcybXlrVnh3bFcxUndEaXh6azZHcUZq?=
 =?utf-8?B?WmZ3R2NlNTNVUFlmcUlCekMrenlhY0c5ckR1OVhtb0x2L0lGeWhkRmw3azhT?=
 =?utf-8?B?TEpGUkNwTXFTeVNqa0trM2t4ejBjWEFxQi9PQ1pPVXRuVEl4eS9BbVRPdU9Q?=
 =?utf-8?B?N3ZBZnU2ai9KTko0bWJ5MCtYNDBPWVMzWlgzZEZUTUwwS1RSNDk5TllsaTVB?=
 =?utf-8?B?SW9ZMHhaZGNSNXJqd0tGT29CRmlSOElHdWQzN3VOT2hBQ2VORlVTcGRtcStV?=
 =?utf-8?B?S2FVNmx6dytVS2RleFFXbzZndXJwTlZXVi96dXBzTFkyUENGZnY5REw0cHlN?=
 =?utf-8?B?TUVUaUg3OFFSbjNkZVBhcktJOXdqK0dGalYwNUs5a1RUZGFSLzJ2Vmt5bmIw?=
 =?utf-8?B?cngvaHhjaHFIZEtZZmxETHh4L251QVk4bFE1endCUkFVZTZJQkxYcndVL0Va?=
 =?utf-8?B?R1BoZ3I0YWRIUmhxZ3F2K2FiVzluMWUwbnhack9ueVdqVUtSNjhLSDNrU2pq?=
 =?utf-8?B?Myt6eDZHQjBkc3ZXVEVCVEpvUHJ6S3BtNGJmZkF0REVnQU0yL1NtbFhSclhy?=
 =?utf-8?B?d1hYSlMxYkR1TUF2QTFXOTJHNnhmRTNkaHExazV5cnlIbHlmb1ZkS2RzK2pK?=
 =?utf-8?B?bUJ3ZXM0YlkrVmNpNnNlUEFrM2xxczVlMVJ1YjF0ZkpUcDQzOHVORVlyNktN?=
 =?utf-8?B?ekZMNlVISHNvaWtIVFdNSWlERUZzQmxNMmZNZTJxZTZKSTVMZkt6U2lXY2Yz?=
 =?utf-8?B?aGdPSmF0R0hvSWxpOGZOWWQ0ZzRhd2pLb2N1bHlzTkVuNGE3NHp5cGpkaWtR?=
 =?utf-8?B?ZzVaWmpZTmdQcGdJelNRSVlsdXZrMHVrcXBoM09KRHFSNnJPamxLT1FpMXpG?=
 =?utf-8?B?NHBYMHYwYkF0MTZNWHJzZFhoZ1BIMktzT29nODU5S1VEVGRLVlV5blRIOHVT?=
 =?utf-8?B?eFBuV3FzUlBDbjdiaW9EOHFwU3k3a2c2cGJtYUhzbEIzZi94VVgzUDRhQWI4?=
 =?utf-8?B?dUdYQ2pVMnBHZXdRQnFMdFBmVjRhUENNZ3NsQU5yYlNUTlFrcEpoZy93aHhG?=
 =?utf-8?B?OFF5bWMybmc4ZGlVeU4xSzNHVlpLZ3N2SHJucDN4RlVVcnBrRDRLNGN5WHZa?=
 =?utf-8?B?S1Q0b1hrMTVLcEZoMTd2OGE2VFJSZzI5WXUxYXZDN2hhbGJONGhsNFRpS20r?=
 =?utf-8?B?SmJJQjV6ODNuWEc4TFB0WWx2YmZZcjU3K2J4dEQzem5vMXU5SFpMY016elph?=
 =?utf-8?B?TEJJRzNsc1BQb2N4dnNNSm9LR0hYZ0swekhGeXFNUE12Y01sSmhBc0paYzZK?=
 =?utf-8?B?THRmeWVoY3ZUS1ZJZDM0T21oUDY3a200dnErRWxKM2FpdGhIN0VaTjBEUnFh?=
 =?utf-8?B?Mk91bTh1QTdsN1pDaWFneEpDZExNWjVTSlk5d2JLMDAwdkFFaVJWcitSUVFB?=
 =?utf-8?B?dUh0bGhCd1BYTE1Xa3RvOU9uWDB4KzAwUUdVUUdURlpObUMxVS9oend4RE1j?=
 =?utf-8?B?UFVCZjRDUmh5b0tkQkVXUHRabjRiejhmaUgyVFZ4UnNBUGpjUlowV0EwYmRT?=
 =?utf-8?B?eWhFcGNkc2JPMzFneFFlQ09yaDh6eWRmWDZCN3JJRnRrZkhhaCthUlQ3QU8y?=
 =?utf-8?B?V08rR3dSVEhjMFNzQ0RoK1ZzTzJaSWp1dnNFMjNib2YrQ3d3a0NoTmNHMWJ1?=
 =?utf-8?B?NVRROUEwZVdaQzQ4bzZNTGRjRVpUMXZxY3JSMlBjMVNRV01sMlNkUEkvWWZq?=
 =?utf-8?B?OWZnMDNERlJFWEx0V0FwQjRoMFh0K1ZJQkJkRHNVOG8wVkltV3NCZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <11002903153B0F4C944C982A47BBEF1A@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0PR03MB9173.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fde383c-fd8c-424a-4579-08df5cfe22f1
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:57:48.7489
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LI7xQQZZhAJqed4PEUowcGMHke4G+QGoKvTNZQ11FJMNyZ9Bvcru19VcbA0Rx7yQp2yRBU/ze7CJIRHqKfnqsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR03MB9395
X-purgate-ID: tlsNG-c201ff/1797595071-F4AA72A1-8FF1D3A8/0/0
X-purgate-type: clean
X-purgate-size: 572
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uIERlYyAxNCwgMjAyNiBhdCAxMToxNyBBTSBFRVQsIE9sZWtzYW5kciBUeXNoY2hlbmtv
IHdyb3RlOg0KPiBFUlJfUFRSKEVOWElPKSBpcyBub3QgcmVjb2duaXNlZCBieSBJU19FUlIoKSwg
c28gY2FsbGVycyB0cmVhdCB0aGUNCj4gZmFpbHVyZSBhcyBhIHZhbGlkIGJyaWRnZSBwb2ludGVy
LiBSZXR1cm4gRVJSX1BUUigtRU5YSU8pIGluc3RlYWQuDQo+DQo+IEZpeGVzOiBkM2QzNmJiNDk0
YTYgKCJ4ZW4vYXJtOiBhZGQgc3VwcG9ydCBmb3IgUi1DYXIgR2VuNCBQQ0kgaG9zdCBjb250cm9s
bGVyIikNCj4gU2lnbmVkLW9mZi1ieTogT2xla3NhbmRyIFR5c2hjaGVua28gPG9sZWtzYW5kcl90
eXNoY2hlbmtvQGVwYW0uY29tPg0KDQpBY2tlZC1ieTogTXlreXRhIFBvdHVyYWkgPG15a3l0YV9w
b3R1cmFpQGVwYW0uY29tPg==

