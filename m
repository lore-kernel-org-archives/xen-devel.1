Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF99606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=F4u1rv+e
Received: from list by lists.xenproject.org with outflank-mailman.1530942.1713508 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdF43-00050k-0V; Mon, 14 Dec 2026 23:02:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530942.1713508; Mon, 14 Dec 2026 23:02:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdF42-00050d-UD; Mon, 14 Dec 2026 23:02:38 +0000
Received: by outflank-mailman (input) for mailman id 1530942;
 Mon, 14 Dec 2026 23:02:38 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xdF41-00050I-Tk
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:02:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdF40-0047f9-Ru
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:02:36 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b207572-2eae-0a2a0a5409dd-0a2a4506c19c-34
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:02:36 +0100
Received: from [40.107.130.101]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b20758c-195a-0a2a45060019-286b82652301-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:02:36 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by DU0PR03MB8461.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 23:02:33 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 23:02:33 +0000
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
 b=DPx8x57VgxMUS5yVI/wkudOuZMI7x0b5zZ8OOv5Jy+KbUHaXM7fnDGOHreVXaHVLWu94tRJEYB+LXPgE0uJyybao5HgeWjvYEE54L42wdBT3LsyKlx0gWAbOAZaUaLqP8fvdfhlOuLgt+83SiOh1/UVOBj08euG3SLixajLlG1ISi47x/RxIFtC+vG9MKhqkYiDjwB0zRKa71RBRvC/VHZy1CuB/JWwHG7QUYuWo4HhezscHOi0l/z49KFVCZN1KR5CDTkFMJQZBZdV3/0W/VJZtTl5qOJFT+mW/y2Np3biBU9GJK2KOKE+TOGER6/kF0EGvIYDwPS2XDn1wSjCphg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s5wv5DoQAi9pf4hStHxgUz33rtO92LxWYaPxsXOuJNo=;
 b=bPCOFnS1BGRnJ4txKkYCBPjHUA3eWyqvTjHcQ1DNeVep5DM5IFwKtSNwKFYzd0NCgWVJkmcX4vc9m388uWposzmVsyR6wzhDxzIUhy8gJulx4CsmxvYcBTy0rU5LIvCmkaAFE8CA64QeKl4W22VznpcmoeiByZQUBqdT6ihAt9xjcE9+UaSv5grRIKK1GwbnFCS7BIE6ZLk80r/8Ft4p1tuSNcI481vf1IBOHElOconWQuGlaXXSMbQCjsDAqa3kxX9vZ+0p5vAUjocouxKWhowuYWFAdqn0A297nPVtNWPWo4d89+SQ0frxx58CbvJcDQrH0tCXlpkViiJeve4CZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s5wv5DoQAi9pf4hStHxgUz33rtO92LxWYaPxsXOuJNo=;
 b=F4u1rv+ePlpawVqzggJPYBabgXD1Uimk1zmvGnf3JqQv5Rsh4evNOMDM3o5/xZnE/AFygS5soOf07RgtoKJMbLcAqj7GDp4pkFwHOFrUS0+PTQZMtWhQE2IrcUOrXmNjDQMZOJKph3AVsCyH7w/jGeAfrMNHg6doxoJrpyb9OXOe4KlnhLSLf3cgDKvYqlQFCDucjr5dpv75KVK2i4jTkOf1XBz0/2QF0W65+JUAKWJvJ44px+5k2Z7ZN4cu7nZ0HYSR81MXtJhVXtEZHz445OOrA52GoulN5A06vK0GnF5fVf1eRxFFv2a9fo+QferjTRMJud31CcsG/qY7dDP26Q==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>
Subject: [PATCH v2 3/3] MAINTAINERS: add myself as reviewer for Arm system
 suspend
Thread-Topic: [PATCH v2 3/3] MAINTAINERS: add myself as reviewer for Arm
 system suspend
Thread-Index: AQHdjB8yMOuHbauQjkiHWeEb1X5Osw==
Date: Mon, 14 Dec 2026 23:02:30 +0000
Message-ID: <20261214230142.177925-4-mykola_kvach@epam.com>
References: <20261214230142.177925-1-mykola_kvach@epam.com>
In-Reply-To: <20261214230142.177925-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|DU0PR03MB8461:EE_
x-ms-publictraffictype: Email
client-request-id: 4e2db3cc-135b-464a-837d-ff7b4789ad71
request-id: 54d28a63-0749-4020-a977-08df5a36569f
x-ms-office365-filtering-correlation-id: 54d28a63-0749-4020-a977-08df5a36569f
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 RWLXj/MgaXhiWossLbqnxmvGT+rKe3w6/cKkEKSRfWWups++SkdhOlhqMilKGwEK8t1ZjVBDXDt50Iit/QAuYznCKlfl2rNF+y1VLq0aBTJu1gY6qizwg/wJg4SbRkkchvKI0dB3xZ3w4vPdqjtzecycC/GRQmF5vcjuF3Q59gyug/UNDc1niHJhfrsFr3Fn1zWTRrJIpypgxiKEO2SI+9DG8sxSbluDQUbz1VGqqGF4wRHn6VGWKFCVCzV906niVQSJiKjJN311xoFSH6MWvdcR3QsDhG5fUmd93RuapK8e6YedTU07JKEUPM8VO6XSpt5G+kth41t1p0rqDn3eQxCY+ygfAnyYrT5BsKIU0QnDGC+ozC5R+rBuguFbU6sxaiAbLtGajvvlbq+fVfbn0HmGXDzwF0umuy4XUV+fPU3btDtcHZqIav+5EvWMSmi8Rg8fzhp1yft5E7cyrezBllrErdkBJJnl1Zp1C7boKq6eZMX1m5B6lHQVzpteWyOAL63M0NRaCrW/KLbBP9Ca0Geg1do/Xag6bs/j6cmBRucfKNXwmmFVDv6df3q4c9LtCpEtkjIIM8PIg6qZ/DcXIzRBhvEQNXAnT5LPBQfe2va0E5K5y2oKYs1JzV8YSPGL7rq1iKi1ov0UKzWkIJ8VJXQsCcq4ldGTXLj2UVDmvGR243kl6Tt79zrhb3lm2fOutNLD3stcJuZBRWDts508pxD0QuITKaLodKmsQ16id4M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VmU4YThoR0xkRmZtTGkxNFNyVEtPNDBHVGUxemQwdk04Qy9aa1hWRURGZUZ4?=
 =?utf-8?B?RGNXWUdIRHJrYkFUTkJNbUhaci9kUVo0a3pEZG5LWmg4TjZ2N0N3elpYTlVI?=
 =?utf-8?B?OUJSdVBQdkFwNm4yUzNVTzNlT1ozclI0dEVleHgzVk1ucVRFRmNETWdFWGx2?=
 =?utf-8?B?WVpHZElUNlBWYU40MUwzVXFRbU0vQnRQVnFSclBZSHpDVXZraTgwNnZMT09p?=
 =?utf-8?B?NkcwZjZveDU5RlJteTdJL2M1M21YSmJTei8va0ZpUUNra2RDUy9PTnhteGJ0?=
 =?utf-8?B?cVFzWjFFMkdFZW1xMlF4Q1p6ajJXQTRwRW84dDNnS1A1cityb3VQR1hjNmoz?=
 =?utf-8?B?NnlmdDhJRjIrb1E3TnZnS0dkQmdMcWFZZXFFbTF3N051WXc0dW10R2xaOVVX?=
 =?utf-8?B?NFhueE5OOWVKRlpkRmJBOEg4WVJjbFVzem9OMWN6b1BLc3JJbWdtS3A4bXlt?=
 =?utf-8?B?eWFybmwzMFl0V1ZsVldGUFNadFFmRkU1S2IxTU9HRG54SnlPOW5abjRabXB1?=
 =?utf-8?B?dWd3WDVNcXN5MElFdkdzWXBsZWo3a3NpWHMyOGRxV2UwcFhOVmFjdXNEV1lX?=
 =?utf-8?B?L3NwMHltdEdkRWROVkU5WnFqbWx0bmk0KzZ4SHdVMUJabW1BZGdiM2MvZUho?=
 =?utf-8?B?S1hGOTRPZlZNQXU5NWxJUm1uN1JnN0o3S0hFaUxWWVJueThsck9aWWg2SmxV?=
 =?utf-8?B?NGFJWFNZbGpFTmwwVTdnalpqdG9hVms4dVd5OWRPZ1Z1RzNQVXVKZ3RSeW5n?=
 =?utf-8?B?aE1OVlNBL3VmNlVaV0dlM0ZuNGhqUWVtSFh0eENVVzEvb2lZZEFCS1RjTTY2?=
 =?utf-8?B?V3RIaVdLbHBJTmVocXZzVHFIdjZoZ2NtYlo2MWQvWC9BeW1xbkJaOVhsMGFF?=
 =?utf-8?B?OUhEbnBZM0tNb3F5WndoeFhxYlROSDhjQmxuQ1kva1NRc0w5MHo5RWRwc1BM?=
 =?utf-8?B?OEJXVURITDBmeElFNXVYYVV2TVFLdGs3MUtReDh5TGsyalhhcHB1bWdjeHpn?=
 =?utf-8?B?cHV4bVBuL0NNNXRXVFVIazFNMGs5OTRTNFRPVXpheEZ2SVdTWjV2dkh4N3g4?=
 =?utf-8?B?WW4xbzlhbE56QzJWd2wrdzhPbTRoVXRMb2o4MDNnOXNpTnpWUDNmTUkxVENz?=
 =?utf-8?B?Q2RpQkQ0aXlpUWpYMHB6Rm1xYjM5WjZJY0NrNUFOWWFMNGlYZDZyWnRsZUJt?=
 =?utf-8?B?RXllV3k4ZzZFTkVYUTM0a2g0bk1oR2hxNElzNGE1cTFld1V2S3lkQlBIMlFH?=
 =?utf-8?B?cDN6SDFBaVR1TCtRaGhwLzJoeE4vQUdBNlNNcTlybDlLdno2anJING5GeDNI?=
 =?utf-8?B?ZDJmR0NYeVNmN3pzL1E5dEVyUUd1VVRZbndhVGNWbXlXc0xySlZ3L0tyb0dn?=
 =?utf-8?B?R3VhcFpWbERlN3BwNWhRQmVZOUR5d0pvRHZTZFpWVE5FTENIdzdtSG9nSUpS?=
 =?utf-8?B?Q0w1eEFJU2JHaXBqQmFLZjRPRENRS1pPM2hyOWdtcmN3Q091TGhVZVNQMW42?=
 =?utf-8?B?TEZGV2lwYUJZSXUzZll3U1ZMRnNxQ0Yrb1FPNHJHeG0rc1Z2QUJqZzBtQnpu?=
 =?utf-8?B?eE9hSHI3WTYvV0xrV3g0amlMTExmY2NWSFZrd2s5MHdKU3JUZ2UrODZIZk8v?=
 =?utf-8?B?ZzFudE5uRzYwdG8vQi9DMk9uekhyZTY1cHAzYmVUOHlET2kyQVRoRERVUEY0?=
 =?utf-8?B?TnlJTUc0cDVKWVZiRFpJblZ3T3lsNE90emxhSEErcXFMWC9sZERsYXpuSW1V?=
 =?utf-8?B?SDRvMlFJWTdHbFZ4dmRhRTNQaUw0NG1UWjRwd3MwUWpzTmpLcUhyakZmcjJa?=
 =?utf-8?B?VEJ5V0ltY3NQMEZaSDRZTmxmREZSSDVjUnAwamV1R1lMNy95NWxtSTZ2L1Vv?=
 =?utf-8?B?Wlk1QktHcm1MNW9ENEpCTDNQY1J3VW9qTUFPZjFzUk1iVS9lY3J6OXpGR2ZI?=
 =?utf-8?B?WTZOeUhjdHE0bFJVVGZPMkZ2NTU0OUlvWkl2bHExWkVtMUZQT0x4V0x4QjAy?=
 =?utf-8?B?cDhjMmh2U3B2Z09MY1hKTjFkTytvN2FPMlFXUzJydVh6WnVsRGlJRXlEOWhh?=
 =?utf-8?B?YVZnTGhuRmp2Z2swVU1YS2IrL3hnVCtldDNtbERYSHd6Y0pqeUVMNE5MM3BD?=
 =?utf-8?B?VmhPTmZ3alEzOEtqd1hFNTh1bFpBMHVQSTQwaVI2ZjJSLzZrUERiZmt0SHQ3?=
 =?utf-8?B?SEdTZ2tXMS92ZTdOaUlyN3Z2Z3NYbjhqWldYY05DV0VDYnFhK2dVZmZTMDBz?=
 =?utf-8?B?ZVdWSy9hTzNZemgyN2pFNUR3QzJJcmtCaStKM2lNWjI5VE5VcEdyUVNJbEhy?=
 =?utf-8?B?eEF3MWZIWnN5UTBEYTRJaGY1QkZ0RWNHd1lyTi90TzNBdVhKUzZsQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54d28a63-0749-4020-a977-08df5a36569f
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 23:02:30.5110
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +gEYiWszbvmRjMKsSTggWKIM0nai+KZ7KQhcsVOldFVu7N208WS83+KMuzwDip6+6Eo+8bcqsfUtUgh8gZB1WQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR03MB8461
X-purgate-ID: tlsNG-16d1c6/1797289356-F70C777B-54383A73/0/0
X-purgate-type: clean
X-purgate-size: 1340
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWRkIGFuIEFSTSBTWVNURU0gU1VTUEVORCBlbnRyeSBsaXN0aW5nIG15c2VsZiBhcyBhIGRlc2ln
bmF0ZWQgcmV2aWV3ZXINCmZvciB0aGUgQXJtIHN1c3BlbmQgZmlsZXMuDQoNClNpZ25lZC1vZmYt
Ynk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KQWNrZWQtYnk6IFN0ZWZh
bm8gU3RhYmVsbGluaSA8c3N0YWJlbGxpbmlAa2VybmVsLm9yZz4NCi0tLQ0KQ2hhbmdlcyBpbiB2
MjoNCi0gRHJvcCBhbGwgSzogbGluZXMsIGtlZXBpbmcgb25seSBSOiBhbmQgRjogZW50cmllcyAo
SmFuIEJldWxpY2gsDQogIFN0ZWZhbm8gU3RhYmVsbGluaSkuDQotIFVwZGF0ZSB0aGUgY29tbWl0
IG1lc3NhZ2UgYWNjb3JkaW5nbHkgYW5kIGFkZCBBY2tlZC1ieSBmcm9tIFN0ZWZhbm8NCiAgU3Rh
YmVsbGluaS4NCi0tLQ0KIE1BSU5UQUlORVJTIHwgNSArKysrKw0KIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKykNCg0KZGlmZiAtLWdpdCBhL01BSU5UQUlORVJTIGIvTUFJTlRBSU5FUlMN
CmluZGV4IDRmOTEzOTFmZWMuLmE2NDdkMjdhODggMTAwNjQ0DQotLS0gYS9NQUlOVEFJTkVSUw0K
KysrIGIvTUFJTlRBSU5FUlMNCkBAIC0yOTEsNiArMjkxLDExIEBAIE06CVJhaHVsIFNpbmdoIDxy
YWh1bC5zaW5naEBhcm0uY29tPg0KIFM6CVN1cHBvcnRlZA0KIEY6CXhlbi9kcml2ZXJzL3Bhc3N0
aHJvdWdoL2FybS9zbW11LXYzLmMNCiANCitBUk0gU1lTVEVNIFNVU1BFTkQNCitSOglNeWtvbGEg
S3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCitGOgl4ZW4vYXJjaC9hcm0vaW5jbHVkZS9h
c20vc3VzcGVuZC5oDQorRjoJeGVuL2FyY2gvYXJtL3N1c3BlbmQuYw0KKw0KIENoYW5nZSBMb2cN
CiBNOglPbGVrc2lpIEt1cm9jaGtvIDxvbGVrc2lpLmt1cm9jaGtvQGdtYWlsLmNvbT4NCiBSOglD
b21tdW5pdHkgTWFuYWdlciA8Y29tbXVuaXR5Lm1hbmFnZXJAeGVucHJvamVjdC5vcmc+DQotLSAN
CjIuNTMuMA0K

