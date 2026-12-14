Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A71606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=H1/Uh2Qe
Received: from list by lists.xenproject.org with outflank-mailman.1530674.1713335 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIM-0004hU-0S; Mon, 14 Dec 2026 20:05:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530674.1713335; Mon, 14 Dec 2026 20:05:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIL-0004hG-QF; Mon, 14 Dec 2026 20:05:13 +0000
Received: by outflank-mailman (input) for mailman id 1530674;
 Mon, 14 Dec 2026 20:05:12 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIK-0004XM-5K
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIJ-0085Zo-I9
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:11 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be3-8faa-0a2a0a5109dd-0a2a4507db5e-22
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:11 +0100
Received: from [52.101.83.129]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bf7-b4ea-0a2a45070019-34655381ace8-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:11 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by DB9PR03MB8185.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:02 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:02 +0000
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
 b=gy30TrBKaY3f1u5xicYJJJjm190WOMTMA8+IUYP70GcuDeKMJIZ2MQUhImXZ93BPj/S2eQrxt2mmcCUieJPS3FtGokbgeMqmmvVeqWobr1GmF/606r7+UdfPCq+h6+NlTholDLQmccC5s39oF3ExkIYECX1V1RP7j9yu8P5mw3dYMU42hnJ+7+FQm0hpy6rWov0z5VnotbB8xGNMzDwaVGE4F05CPQQH4Ggw7OryGfQkyZAPIn81pI1cDx3f8jxr98X/xyiTc7Kgifqnbza592o3RN3ttd+zomaxe3+shpWCvikRSLh3PAPscNRXWwIejAIy0FtbNZYRTsJO7K1M/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=07/+FdcKQsvBwSClm1bWjhGpurZBjKoa79g17NtXcsI=;
 b=Yj9Vfz4F8GFHypNV2xj6VHgYbKaFI6W/f6Z+1qtsLd1Rn8tL6A3TXWaNgGylribLufSGyhJLHj8BM6KM5sHkvUc+Buu2+ar4uBH5oewkv54XkQD3HXlNO7A3sYlWnzT0jL6gbtpYrpKwI7QDkNvceUjKROYF+jp9/BU1ENnEv3/ilVaq4SbmajExxifiyiV6jQpbscE3M6nF/F6vjNxNOslSOWXfOljqiEKIlDfHRga3c7ErWQlvpgCQfubh8ShwQrR/CZMChUE64zZY6rGZoECVL8D0vr8UToJoI0MFP/aR3aKhKzv5mGFDt3hxKVtSDO/IN2J3i/1l1dNCnSFbMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=07/+FdcKQsvBwSClm1bWjhGpurZBjKoa79g17NtXcsI=;
 b=H1/Uh2Qe9/BBM503tZDimhNYBLlw5qVfH7u4g16RgNe65+EQIYOAqsMOvu3jUuM47UuRGgR0LgiZIbVjICJxTbaI6mNClaw6rog9WMiVh586iG42ootk320FcpBnCND71SOtsRuBADwAiaMJpNNH/A3C0tjOMN4aKuwRbKzPAf5YK2NwYGeZXm8FxZiLynjk3Z5UWx+my5B9Pu1oSNkC1K1s/WsTMar92tcok+S5uRzuftusEbJZDx1TgRdch9aqTS5dRznidzG6GDdQKOLwdxv0uBHVgQRosQW9nQ6nhackiOc+QzKUOpGA6t+k3LzZ9MtRqwl51zvC3arDt7AFGw==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>
Subject: [PATCH 11/21] device-tree/domain-build: address Misra C:2012 rule
 13.1
Thread-Topic: [PATCH 11/21] device-tree/domain-build: address Misra C:2012
 rule 13.1
Thread-Index: AQHdjAZnghRxv1ks4EG0NGnlY2jBaA==
Date: Mon, 14 Dec 2026 20:05:02 +0000
Message-ID:
 <de81fa5c908c661de3caa2cf286e1c4ec34ea21b.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|DB9PR03MB8185:EE_
x-ms-publictraffictype: Email
client-request-id: 4a472383-3db6-4914-a5c2-5ae554263a19
request-id: 82f86452-31a0-4375-07c9-08df5a1d8a28
x-ms-office365-filtering-correlation-id: 82f86452-31a0-4375-07c9-08df5a1d8a28
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|42112799006|376014|22082099003|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 00BPf3lOIsLC7jvOnCFdc3Ictkxt3d5KVl1aRMKVrAOggZuoWido40ceevMNVUcbYjBiR5IKGMeQFr1w9ydp6W4GG64rk6YbBYRZanrK2GP7JrFNQ2jYpbH0w3I8bRxPV6KBGW/tFhuDVRBZ4FYI2jf1Eu05M6N6vq8Wv/83IVHZUWZrIn1ltrCMwyjptzowJWULNAaK/O3vr+eu2jzl08oeYTEznJ6H7n7No9aJ1cqrBmWg8XFyvtcv9ssnWbmEahaOUT1EBa6gjDh69zInGmH3YYVQzOS0kWug9QWB2U9qYcREBxvBribKcbPwU09EgBo1QSdVBD7NPKFVE18xvtteq8bautUtEVnv4oPrN5vmoMz5psu81RpdEDDPp0OBx6aL6MF8CvKpTip90eBR+8Jyha8QVq6eynclBy5XctkAKaqvB3LAY87S0rgw2sIiNr+daZJ8i0Pjwqa//YvfC/wSiYgWLN2eVSQq96CJTM6QdMThJwhH2e1hMZRWGlMAryAib0H6lvk4zojmRpdlmY1HHcYvptiENz9P0JN6szHjSYvL3/XMalfjk+YVxiLDCXp4kzQkjfCt9E3QZK9QUe0sYlybKfIfOVpYAfcjKxwtZd1+LqocMcE8+7XPeRg+fYFIK2VC4AFOgd76sE1TZoTTgmNQEGruk4uUmAt+21ikSBErDxXn1wOMbqJ3lvN7Rl8I4Y/wQyVGDtha/+UvZC9EqScOfEhO6DcmNH9danI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(42112799006)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bUdqSmg2VGVZQlpmcDJtekdTNVdkT3AwVUFDbytVTEg5a0JGWVJvSDVkeFRl?=
 =?utf-8?B?dVBqVW15dThseVorSkIrT09BRm5KRHFybUlNUmhLMjYyazNGenIxeFB0RzNl?=
 =?utf-8?B?RnFBRlBHSW5GaTVCODhHbjhaWjFUeHh1SHBhYWg2YmpLVElPdGp4UGJVZndC?=
 =?utf-8?B?QzlGZi95WW52NGVIRXFHZ3N6cHRZWkNHZCtzeUsreWFWbVpVR05yaDFKZXBw?=
 =?utf-8?B?TUxuUjVTMHNFa0FOUVhtSXpaaVBHNjZjTHZ2TTFEWExPQXBnSzU1NEl0WmMy?=
 =?utf-8?B?RlRkSllTWEZWcmNNZ2tjTlVEbE9kVllHaFVRSjczcGFaTDF1SWV1dDBOMyth?=
 =?utf-8?B?N2Qzei9VV1ZaT2hIY2x0b2R6M1l6cHNUKzBkWjdTWmUvZGdOamxHaFMxaU5o?=
 =?utf-8?B?UndKbnRJN3J0cFRnaGsyVS9tOGdkeXpRRVpzeDBmbHNVNjFXcU1hR0VaeWVM?=
 =?utf-8?B?WmtGUmptNmVLRnRpOUlyNmpPYVdRUmlGRkdEMUNpbXZvRFBZdEw4Ums4ZjNo?=
 =?utf-8?B?R0k5UmVvdUVPYzhUazN1T1k1Uks2bW9MY2ZNS2tkcWIvL2pFQmNoamtaOFRq?=
 =?utf-8?B?dUh4eU84NzNyN3ZlVlBtdElNWnVuNzRPbmkvcDdJcE5WRlhBcmRGQmpObURN?=
 =?utf-8?B?Q1dTZnA3SW1pT3pXZVlyc2kzZlR2czdjalRtNE5XZDUxb1VUNFNVc3d6MEp4?=
 =?utf-8?B?WEVaMklnRy9qeGdUdlhOYVg1NXJmcDVnRTRHYWlvbDk4WjNDRVAxaDNYNGYw?=
 =?utf-8?B?WGsydlFaK0xvTzJPNy9UUnY3Y3lBSG1lSnJtKzNLcjFTM3Z1L2Y5emRRQXhZ?=
 =?utf-8?B?MTB1NHkyNVQ4M3B1SVIxQ3RVUWVhYkYrSDd5OGUwYjdnaVZuSUJwdWt3V2RG?=
 =?utf-8?B?dEVuenlNU1pnQjJDVHM4RERtVXhuSEVIM1YrQU13K21YZDlzQW54MjVHeXNS?=
 =?utf-8?B?YTk3UUxwbkM5WS85d0lZaldrd25xY2xub3Z0ZWFxZU5HckRkOUhBSS9VdHNY?=
 =?utf-8?B?Ry9Rb1gzYkdLSFlTSUZhTjBTdXk2cjJ1RkNHYmc0NnZhVE9CZW9Qb0dBQTk5?=
 =?utf-8?B?SjZGWjBCNEZtNzVyYVE4cDdPdEFkdlhoeUI2aEkrM2w3UVdOZUEyalhDSGxU?=
 =?utf-8?B?di9ISU80VERjWXlKTDFOVnU2aEp5eVlzNHBvZkxGeXNyajNFL09mcFhDUmYx?=
 =?utf-8?B?d2FHd0xGY1JBT1pCdi82Y3ZwTjFiVGRXRWRGN3lmMTN6L1loMW81eVVvZ0Fl?=
 =?utf-8?B?UlpMSkQvSFhhMi8vTURLUkhHWEdYNHZxZnpsdlcrcjhaMStJVUZ6VVBYbHl1?=
 =?utf-8?B?ZmIwR2M4OGlDMVBVcVpDR1FWZERjY1IvTHVsSlRuWE5ST09lNE1YbEttbmY5?=
 =?utf-8?B?WkNBYXJVdzdVVjBnOUw3cUpZZ3lweWVYeGcrbXdwL1JXS0pQVEZObGlod0Zj?=
 =?utf-8?B?VDZEZkpITGpXakpDWVM4QisyMUFGbk42dXRHeGF6KzFjNUoxK1hYNjdNT3Ns?=
 =?utf-8?B?UEl2dkk3ZXdmZE1xR3duL0hEZVY5OVE3MFJhbmxUdjlRWEgzNkd2ZnZGbWR2?=
 =?utf-8?B?VTFVWTZ4RjY2VFRDNXM4aGI5VVc0dktPMkV2dmdXRncvV3BHaE9FUzNQd1ls?=
 =?utf-8?B?YTRhcGc2aVV5dVorcFhNUHYydUR4LysyL29WM3ZNazE3R1BDSnpKZ2hUYTRG?=
 =?utf-8?B?VVVId2YxVmtxbDBXaUs0S1BjRWpqR1N6eTJDQ1NuTEZKdjBiM2xFdmg4a2Y5?=
 =?utf-8?B?NUZtMFpoNTNCYnRHazhyZXBvUEVOL1ZaT0VpUUN3bU5kd2NzNGhMWUJUQW9v?=
 =?utf-8?B?eWFqOWFFdDQ2Y0RoTHZ4SzRVSHRpdURuTk5ZYmdMTlFmZ2RQMGxidWVmZWxM?=
 =?utf-8?B?NzFOaks2TW5QY0dSN3RBTkxlalEzODhRTjhlRVdVYW01VXA5ejF5M2Y5TFcv?=
 =?utf-8?B?alExbFZBdmxCUFcwRWlSNkNFNm02VnRQMmF2d2xEWXdQaXorNlg4L29VY3ls?=
 =?utf-8?B?eGhWNHJpbkhVL2cyZkNqRDl4ay9DSitkL3NCaXUvS1JGWHZ0c3Q5SE1LZkt0?=
 =?utf-8?B?RVJ0WmtvK1lJNzJpQ0dRRk5qa2NFYzlSU1N5SmY1NFhhcVovSWl0UzF3YmV0?=
 =?utf-8?B?TnZqUEljK1JlY2JDMVpXblRXUDNlcVFRNVM4UlQ0Uys3eHVtdWt1VHd4NGRi?=
 =?utf-8?B?R1dqVTRYUG9maVlpYnVrRll1SkpkV1NtMzhkWFFrNzl4ays0aGJuam5JVjZa?=
 =?utf-8?B?bW1rQURVeGthaTNZL2d0djJUVjBLSG95ZGNmWEQzL0hmdEJvbnFHZ3RhMHdq?=
 =?utf-8?B?OWZhVXVSZTVzZWcvLzJXRmd3SjloNkgraGgzMXpZbkdoWjdXV3F2ZFpCMWNq?=
 =?utf-8?Q?N09B1VlFRvfiqtN0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82f86452-31a0-4375-07c9-08df5a1d8a28
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:02.7787
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gPdo9jLDDmfJ0yEbQ0YFGFxIindlfzhvLRRh0Hx2MCisfKK7YqxzT08CVwUYKZ431KUgAV9ZGc7kikKnCgEy/TuYiCi19TE8J9QgOTQIfJ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB8185
X-purgate-ID: tlsNG-ef75cf/1797278711-36AD8AE4-4B70B948/0/0
X-purgate-type: clean
X-purgate-size: 1466
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGluaXRpYWxpemVyIGxpc3Qgb2YgbWVtX2JhbmtzIGluIGFsbG9jYXRlX2h3ZG9tX21lbW9y
eSgpIGNhbGxzDQpib290aW5mb19nZXRfcmVzZXJ2ZWRfbWVtKCksIHdoaWNoIGlzIGNvdmVyZWQg
YnkgTWlzcmEgQzoyMDEyIHJ1bGUNCjEzLjEgKCJJbml0aWFsaXplciBsaXN0cyBzaGFsbCBub3Qg
Y29udGFpbiBwZXJzaXN0ZW50IHNpZGUgZWZmZWN0cyIpLg0KVXNlIGFuIGludGVybWVkaWF0ZSB2
YXJpYWJsZSB0byBvdmVyY29tZSB0aGlzLg0KDQpObyBmdW5jdGlvbmFsIGNoYW5nZXMuDQoNClNp
Z25lZC1vZmYtYnk6IERteXRybyBQcm9rb3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFAZXBhbS5j
b20+DQotLS0NCiB4ZW4vY29tbW9uL2RldmljZS10cmVlL2RvbWFpbi1idWlsZC5jIHwgMyArKy0N
CiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQoNCmRpZmYg
LS1naXQgYS94ZW4vY29tbW9uL2RldmljZS10cmVlL2RvbWFpbi1idWlsZC5jIGIveGVuL2NvbW1v
bi9kZXZpY2UtdHJlZS9kb21haW4tYnVpbGQuYw0KaW5kZXggZTU4YzM0MDc0Ni4uZWQyMjI2OTYz
MyAxMDA2NDQNCi0tLSBhL3hlbi9jb21tb24vZGV2aWNlLXRyZWUvZG9tYWluLWJ1aWxkLmMNCisr
KyBiL3hlbi9jb21tb24vZGV2aWNlLXRyZWUvZG9tYWluLWJ1aWxkLmMNCkBAIC0yNjYsOCArMjY2
LDkgQEAgc3RhdGljIGJvb2wgX19pbml0IGFsbG9jYXRlX2h3ZG9tX21lbW9yeShzdHJ1Y3Qga2Vy
bmVsX2luZm8gKmtpbmZvKQ0KICAgICAgKiAxKSBSZW1vdmUgcmVzZXJ2ZWQgbWVtb3J5DQogICAg
ICAqIDIpIEdyYW50IHRhYmxlIGFzc2lnbmVkIHRvIGh3ZG9tDQogICAgICAqLw0KKyAgICBjb25z
dCBzdHJ1Y3QgbWVtYmFua3MgKnJlc2VydmVkX21lbSA9IGJvb3RpbmZvX2dldF9yZXNlcnZlZF9t
ZW0oKTsNCiAgICAgY29uc3Qgc3RydWN0IG1lbWJhbmtzICptZW1fYmFua3NbXSA9IHsNCi0gICAg
ICAgIGJvb3RpbmZvX2dldF9yZXNlcnZlZF9tZW0oKSwNCisgICAgICAgIHJlc2VydmVkX21lbSwN
CiAgICAgICAgIGdudHRhYiwNCiAgICAgfTsNCiANCi0tIA0KMi40My4wDQo=

