Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED22606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Pcyb8kwD
Received: from list by lists.xenproject.org with outflank-mailman.1530706.1713373 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIZ-0006hg-CP; Mon, 14 Dec 2026 20:05:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530706.1713373; Mon, 14 Dec 2026 20:05:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIY-0006fv-Oj; Mon, 14 Dec 2026 20:05:26 +0000
Received: by outflank-mailman (input) for mailman id 1530706;
 Mon, 14 Dec 2026 20:05:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIU-0005m2-HL
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIT-003mAz-U4
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:21 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bea-2eae-0a2a0a5409dd-0a2a4508e340-22
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:21 +0100
Received: from [40.107.159.74]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204c01-f659-0a2a45080019-286b9f4adecd-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:21 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by AS8PR03MB7800.eurprd03.prod.outlook.com with HTTP via P2P;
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
 b=jMQClBmRM3/28hC2Zvhhv1paackZaJdBkMatZGz164imNhV7Pb+nIoy6Ykf4jjKJ6kB6kYueDJ5p5xGc7NqYhSejQjdHoy/zkS6G5PXBcyXRm2defjoby4DjczXELNEXk0qkwF62am+DkyhyA4l1FOv6Zg1Pr7ZOK/eNsKILCERuR8NdENK9lL6pXMCCNQDp94csKDgTVPVtXLjqRnPGa8Lo6RFFCoK2VhskrU0WN9oqeud2rwYGL/asiJ5Y5ToDdAOHoXRZFJlv9feQhmyKEw3TMo0yvioS9FkzDp8oD7OBy/qtJyXFYfHIMoA+DG45/39vfBSOuFlCVlBohYYwFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wg23U/gWA2spEjGWW1mHTFWYQ+B4/fF2owVhhcX7P+s=;
 b=ddKiVWmis0iS8ss9XALvt6Xa4FTscg/Z5Ajkcs1WtYiiLSeqcpybcBCEbYPVOWtFZR1fsOwcKd+KyosXQmt2sfbCS+2M7P7LlOsM6tPbNqQNIWHWkQYlDMkASHT7kBl0R9fV1GeIAiymW9keSHMXaUj9+vuQtQ+po8EIp99ZXP2i5i0XvTn0JZCWcGkZv0dmKMlT3O50R4aovyjeKRU3kf87Msb/sk8Ez3ykoHpfyZa62UiCOtwz+UZnQ8kQFtE+4HFD4E9Wqjd+C4vvsnGKdOGOE224Z0kxsBlIkZ/dlTYrrrm2szHbqpDggI3YmkXumoGN1mVzqEjFP/nzIcaudw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wg23U/gWA2spEjGWW1mHTFWYQ+B4/fF2owVhhcX7P+s=;
 b=Pcyb8kwD/u7VYyG2lSa/xdzPV9DelGtFmDJvxyNQLezHGDYkReeYustwOgCNDJ1dypMWdZO516tLAxs1mW9172L3ujDIraJLPqLV4kBdUjhk14jwrAStaVrWppTDYpVKuIPVnEtaDY3rF+VuopRiu+iPHoz3gSMoaBt06/MnPHbY3CCkExBl+qG1yB9gDpkQ3YdhwBWrYmV4oqlNAJLhX+1N3G5D9N6ho04FYweddcxBn5wqDR52WyTp2jrseiyNawGAbwq6lE8xL7nkRvHfDS3gCVA7NATDA+18kJkVaFlXP6w33VabEMeOa0/O0y9dLIf6gSrdHognj7qSEn2AeA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Jan Beulich
	<jan@xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: [PATCH 14/21] x86/ept: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 14/21] x86/ept: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZpcJ0EQGHAn0eBHLVlUUzAyA==
Date: Mon, 14 Dec 2026 20:05:06 +0000
Message-ID:
 <0a08f7f92185f842dc716d32f3c773b383ea2759.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|AS8PR03MB7800:EE_
x-ms-publictraffictype: Email
client-request-id: 9b6bb567-7353-41bb-bcea-47a7ebd7d486
request-id: 76c7b645-d3aa-473d-2519-08df5a1d936b
x-ms-office365-filtering-correlation-id: 76c7b645-d3aa-473d-2519-08df5a1d936b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|42112799006|18002099003|22082099003|38070700021|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 cvmHJtOL74qGSngdKkPGB4BvbbqKMaIPpms8736xcW7+GesosnMNZ/MMgXUzzgdRNbQ/lHrb/iYriZKoz2kVLbdv76IwwFjik8pOAc40igpu7dNkERV6JP42KGCRSyrOVQf6DZS+WcbXLJYf3laqjsAAsVoETz12t7A3+anPdeXg6KW/vGGkKp4SjI/b15W3zhPjKPO2C8FE7/5S83xMY1ECpt2uQGyoHGNhOso366eUcbNeGAwCS9C724cgBy5f9J+oZAuCP46b69yrK01XR6V/w9I31kQfJGHIVxQxnpLjMbtt6W/pzzi1d+asjM74QSwa8UslgHxcX38Erm1MWc6qJaslwIQDHuik2wvnzu0FLSEXWn1CSJeQbB0AFdLREKVgW9rFVtcWelRAx4/QkKOF7pjYzd6PNgLd8aPj0WJByItXhD1bLuiQEfOMWlpzOgOPcjpG9u59dnIHhiAa4fyXeQbcOTn3fCxH8DNp5FzVC1ZuDydlZyTHw3hL4/Lcw8ICW0ajfxr6hmQ+ThrfvjFVpXOlGakd/7L7QjxamVPaVb3hz3dpvqC7XXdA+EscQYxNoiqRdR1XSZXj6QX47Yzai06YzM+5lNEdKgq/GjqJMmordgS7+bCdnf4F9sEPP6/0qP+2wioDUnMQKw4sih/W4Pt1vFAN3JDJshzgXFwH/7M8l7joMQklv3v6ch8+tish0AALm+7FDP24uREgRg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(42112799006)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?U2oxVWQwcmt5R3dqaEFWOVFkdyt1T09hMGpqZC9nZlUvcFZCdnBhYnQ1ZVdz?=
 =?utf-8?B?d1FiM2NpOEJJbmV2UkpXR3lwejJmZGFneDRQQ1pwS2NlMHAxN09XdUZYcG1M?=
 =?utf-8?B?a1ZKMytnanVGV2ZxbVFkc21saE5DbmxtYS95bDFVSlNMVWxnTWRtaWZ5REJu?=
 =?utf-8?B?cExJWFdBckNvOCtBSGtDbFRLUFFrY2FwVTRNQlIvbVdZUWlUS0ZtUWxkQ0F4?=
 =?utf-8?B?KzFLdTJocENQL0k3MU0wd1RDWmduT1l6aUlSWTh3elVBWTZZRG9TRUVqeWdw?=
 =?utf-8?B?dkFRM1J4akZHRlpGQmV4K2ozQ0NYN09mQTJ1OXdaSzk5SUkzQk9yN1R0dnE1?=
 =?utf-8?B?L2lnaVVFU1N4TmpEbHBDMjE0cmNoc1Q5OVpyY3Q5QTVEQ09HVHdmUjB2NVVT?=
 =?utf-8?B?VmFEZ0RMc1Rua09HWGdxeGF5TmRubDJIbWI4OWJoOElZZisyZmVNSFIrYzlN?=
 =?utf-8?B?QmVDTm5uamtqSEtxcjFpNEp5dllKc3FwM1dGQmREZGQxMUpxTjJiaEpweUh6?=
 =?utf-8?B?Q216cjhWRFNDS0Y0UW5OeDBMOUV2VTE4TmdaOGw5Q1ZwQ1lia2VhZi9sYWoy?=
 =?utf-8?B?NXJsa2tNZ1FKK2lDWWRuckZkL2lrRVVPMEJOYm5Ib25mb3RoQnEvMWlvMkVv?=
 =?utf-8?B?TlRGRUQ5aFVadlVNTXlUUjJsTXJxM0RXSUtZcEJTVWd4T2tXNTB6cUNPY3Ur?=
 =?utf-8?B?RjdqQ1Q2UDJPQUNXdmR0VlpCSXB2SVp2MWFUdmJrKzJKak1vMDBPUVFHMDBE?=
 =?utf-8?B?QVgzeEl5MXVQL2tXWVdVNE1FMGF4dGdoemRBVEZDWm5LdGgzbDNlRlE3dEc4?=
 =?utf-8?B?UG5zT2J1UWdIRVZtcjFMaWtwUWszbklDcTlZNlJsT2xGMTVJd0pxdFFWU0R3?=
 =?utf-8?B?bTJLdENTSFVvUTA0cmc0RGp1WVZHZGdoN1hiSjlVelgzQkVLT3QwaFF3MEdm?=
 =?utf-8?B?NWVGd3VxNzlteGtrQzBHYXh0RVNjQkdlemlOQWdyeVRWSXBmeG9IZ2pxbmZ3?=
 =?utf-8?B?bFJjNjdzUjAxemNDRVZHK0J2czlRZUxWU0UycDhmMkIzSDJ0OUVNc2ViUXNN?=
 =?utf-8?B?azV5M3FiSUYxVE9iWk9xeG9xZ2hVZDc2WGp3NmhYRU95c0E2aHR4RE5jRnl2?=
 =?utf-8?B?blNvQ1pCREd6STkzV0NVbkZNc09pN2RwSU9YUnhpNnI3R0N2Nkt1SDNFSWFT?=
 =?utf-8?B?Y2xOc1dRZk9ya2Y4Zmc0aDdHMHdPeWdJUzJMeTJnWElIYjRSU3B4eENxbHln?=
 =?utf-8?B?MGE0QmtFRFN0K3NXc2M2WmpQVXZRVzJuSWhZTS9jZGE2VWE2ai9zVDNHM3A5?=
 =?utf-8?B?SVdOUVhwOTRuSnBxZlk5aUZpUXNxSHF3RVR0cHU2Y1RvaVpoOVZES3phcjFL?=
 =?utf-8?B?bllPaXNtYkl2Z2c3UTRaalBSOEo3Z0E0aXZvajU3dG95SHh4UGw0cmN3MEcx?=
 =?utf-8?B?Ui9VdkwyNThKSm5DVVM3TGZiOTF2R2hpOGpVQkhISGUvQllObHpqaTBhTDMy?=
 =?utf-8?B?VlhhWlNNa1hZVjJwblVMQWh0azFSUENDZFVaTTZ6cjVOR3Zqb3QzRTJsOEtO?=
 =?utf-8?B?MDR4V2J4YmQxQXd2OVJlTVNLOTgvdm90Y0ZsNUl2TGVZMlhTYlJYNk1RSWUx?=
 =?utf-8?B?VmlTTko4cDdaUHZMelZCZkNTaXZDT1BsR1dUVHErcEtWcHJpbW1LS1A5clRw?=
 =?utf-8?B?NkhWWXVsOHhOVURsNnJPU1lzYlVpT1FxZ2pwYTdVbGFHaDVrNERnUEVrN2w5?=
 =?utf-8?B?a3FXOU10S2tpVjB2bld2U09jSTBzNWVhVXdRSHlXblJZcFFGeHZHN1FUaWtX?=
 =?utf-8?B?Y09ZZStmc3F0Z2RMeVp2ckFNTFdkUmZkRUpZSFVobWtOalFRcFg3VG93S2hQ?=
 =?utf-8?B?N1JtUDA5dU11SnJVVDFOdTlLd0x0Tk9DaDREWTZicm1VUEdFdTFYaUYxQXRF?=
 =?utf-8?B?dklyK3Y3eDFPbG9vTUJjSStHTE1hQ1kvZmd1RTRVVVE2T3ViOU11bFc3ZlFo?=
 =?utf-8?B?UHZiQ3BKVUhoSDgzdkR4eDhCTHZ6Y0U3bi8zWENMSDVJNEI2Z09UVUZHN2o2?=
 =?utf-8?B?VmEzZlhkWXVzNCt6bWlYNzJxZWdDa1VhZ2lIeHJ4QVdGZGdha20vZTNGbjlv?=
 =?utf-8?B?K0JiVmc5L3FVZkg4UnlBYmFCbHpqY2s3UUhJbTNsdkhqZ1lTdDRtYlZRekg5?=
 =?utf-8?B?OE5JWlhTKzBDUXprdXYyck4wUkZFaExZSnpQeTkzdkU3VVQyWU1kRVJNN1px?=
 =?utf-8?B?ekExVE9KSmpyVE53THovdUFlejFwU09VOWdNeXFlSWROZEhob1M5STY3SndZ?=
 =?utf-8?B?UGRaMzR3UG9KNEVpUkwrTEt2emJmUmgzNnlBZW9QWEtYMTcwSDNscGM0YUdh?=
 =?utf-8?Q?3GlDG21r6pfLp4q4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c7b645-d3aa-473d-2519-08df5a1d936b
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:06.2530
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CG8n7VllZGXLhn1ajGI0ZRgrJ0RNWmD+8NkvmMvccFGNkoO+H8CjZwTzbLpY9I1KySuouFnle/6ujdV4Lr1R4rUMoEesAFd39EQ988vDAlA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB7800
X-purgate-ID: tlsNG-c1860d/1797278721-D5D4887B-6357B3C3/0/0
X-purgate-type: clean
X-purgate-size: 1540
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

YXRvbWljX3JlYWRfZXB0X2VudHJ5KCkgYnVpbGRzIGEgY29tcG91bmQgbGl0ZXJhbCB3aG9zZQ0K
aW5pdGlhbGl6ZXIgY2FsbHMgcmVhZF9hdG9taWMoKS4gVGhhdCBleHBhbnNpb24gcmVhY2hlcw0K
X19iYWRfYXRvbWljX3NpemUoKSwgd2hpY2ggTWlzcmEgQzoyMDEyIHJ1bGUgMTMuMSBmb3JiaWRz
DQppbnNpZGUgYW4gaW5pdGlhbGl6ZXIgbGlzdC4gUmVhZCB0aGUgRVBUIGVudHJ5IGludG8gYSBs
b2NhbA0KYW5kIHJldHVybiBpdC4NCg0KTm8gZnVuY3Rpb25hbCBjaGFuZ2UuDQoNClNpZ25lZC1v
ZmYtYnk6IERteXRybyBQcm9rb3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFAZXBhbS5jb20+DQot
LS0NCiB4ZW4vYXJjaC94ODYvbW0vcDJtLWVwdC5jIHwgOSArKysrKysrLS0NCiAxIGZpbGUgY2hh
bmdlZCwgNyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVu
L2FyY2gveDg2L21tL3AybS1lcHQuYyBiL3hlbi9hcmNoL3g4Ni9tbS9wMm0tZXB0LmMNCmluZGV4
IDIwNGJkYjA1NGEuLjU2NWIwYWM0MWEgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC94ODYvbW0vcDJt
LWVwdC5jDQorKysgYi94ZW4vYXJjaC94ODYvbW0vcDJtLWVwdC5jDQpAQCAtMjcsOCArMjcsMTMg
QEANCiAjaW5jbHVkZSAibW0tbG9ja3MuaCINCiAjaW5jbHVkZSAicDJtLmgiDQogDQotI2RlZmlu
ZSBhdG9taWNfcmVhZF9lcHRfZW50cnkoX19wZXB0ZSkgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBcDQotICAgICggKGVwdF9lbnRyeV90KSB7IC5lcHRlID0gcmVhZF9hdG9taWMoJihfX3Bl
cHRlKS0+ZXB0ZSkgfSApDQorc3RhdGljIGlubGluZSBlcHRfZW50cnlfdCBhdG9taWNfcmVhZF9l
cHRfZW50cnkoY29uc3QgZXB0X2VudHJ5X3QgKmVudHJ5KQ0KK3sNCisgICAgZXB0X2VudHJ5X3Qg
ZTsNCisNCisgICAgZS5lcHRlID0gcmVhZF9hdG9taWMoJmVudHJ5LT5lcHRlKTsNCisgICAgcmV0
dXJuIGU7DQorfQ0KIA0KICNkZWZpbmUgaXNfZXB0ZV9wcmVzZW50KGVwdF9lbnRyeSkgICAgICAo
KGVwdF9lbnRyeSktPmVwdGUgJiAweDcpDQogI2RlZmluZSBpc19lcHRlX3N1cGVycGFnZShlcHRf
ZW50cnkpICAgICgoZXB0X2VudHJ5KS0+c3ApDQotLSANCjIuNDMuMA0K

