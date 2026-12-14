Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D29606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ZJkEyDRn
Received: from list by lists.xenproject.org with outflank-mailman.1530659.1713300 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCID-0003Ja-1m; Mon, 14 Dec 2026 20:05:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530659.1713300; Mon, 14 Dec 2026 20:05:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIC-0003Io-T2; Mon, 14 Dec 2026 20:05:04 +0000
Received: by outflank-mailman (input) for mailman id 1530659;
 Mon, 14 Dec 2026 20:05:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIB-000343-PZ
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIB-00FglX-67
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:03 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bef-8faa-0a2a0a5109dd-0a2a450687cc-0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:03 +0100
Received: from [52.101.66.139]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bee-195a-0a2a45060019-3465428bdb90-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:03 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by BR0PR03MB122677.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:00 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:00 +0000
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
 b=wgA+qI5vQt4RLMncgEqQJF8D5P3UDK2mBKupI7GC5g4VJAFv6tyHPUPz8ufs75GVm5HwTs1a/uuy0uryFl6ogxgCDf3lGLg6DBdKPDqh4MUE+vD7cV3d9/YIGcLHAURy8AfDqb37Alr3S0tdXNvNBwP07TQD4+WuxMbk21n2L4mmxCYPOnsJsASkUp3IhHtiDHDS/jm6cLYs2jPpBYw/AaDKp8rxV3B5e8Nq6/N2rQ5UT0w6PtmD1EOraarIhThRKjD9d6T+HTWZu/yjQSnxGFW5Yf3nEhvJUTvZ0PUwx8bnVsqTXmazW5yGZ9F8xE5ANShEQsWonxuS/Q6/Y0kK3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AT3k4B27xYYTJOrsAU45zsF+iH+Yhx8Ziu7Rgli5uoY=;
 b=wd9Vxy/wx41KxdmL4gIukPtA66g980MJ0jHQMQR4bSe1K04TfF3VsZcmfVgKZI9vYfVOjuwnB2gWcRUk239TEHX8WKqZL02l9W0IEmWo86+dZMBo2wMcq+ovmOp+iqijnJJmX1feXyTxSGAG/rJ+mCJ5rIzgLI4wQ4j0nq+vNKUurS4TJd4puS8HIa/0vhvGuiPX7V7fr4A4LigSXtcc5wGC8lLcEBIOOUxhGRtNss9d07p5auF15j4LAWxqGD5SrZS/1FVgJslJsEReAwJiNIlS9hPKU5o2ecmUKgNDMKg7c6WNndpAlP+nLRPUhtUTvEzxSKPQWXq2h7/zbSxrAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AT3k4B27xYYTJOrsAU45zsF+iH+Yhx8Ziu7Rgli5uoY=;
 b=ZJkEyDRnffj7C9qxLgztqopN2Gy0U44h/RDtQt21CB7OBGOpU7YhA6Udh1sVvEFQ21H50CrDrdcsizeFQcAogF5wjMFqX15YUb2t/WquqShNM0srPoqaoIXoTvESgTTmcyPicRMYQ2GLnir++UbKOBsWvV3dufkRcJqJMO+hwHLfjY6rhv67rMe/cOYJQHaWgRH41ExMEAlJV8ToGNIwN0YzrSgKAGrnci7Y756i9gvJ6VLOTJaNyqmGN81m1sv7L6TvZKyJRlLftOY8lCN+F9Gm/bZIr9qkBwNJGoqR62Mxamgu+QXnYzzH6UmLvNv94na5JqlCz1DcyWv8Rg0wFw==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
	<jan@xenproject.org>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>
Subject: [PATCH 09/21] kernel: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 09/21] kernel: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZmiFrf5NweoUub1r4skI/V5g==
Date: Mon, 14 Dec 2026 20:05:00 +0000
Message-ID:
 <91dd518d3ca7d4be704dc3355dbecfd229145563.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|BR0PR03MB122677:EE_
x-ms-publictraffictype: Email
client-request-id: a3f2190e-5604-4c45-84ee-2e74c2f5a5c5
request-id: dc838fa2-ae37-415a-ab22-08df5a1d88e0
x-ms-office365-filtering-correlation-id: dc838fa2-ae37-415a-ab22-08df5a1d88e0
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|42112799006|1800799024|23010399003|366016|56012099006|11063799006|261009223327099003|261009221727099003|261009220027099003|261009223027099003|261009221227099003|3023799007|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 NJRlCvnD1D6emvMCEdKQrkYVlUlrI7I3SzxK7thaQSvAXfqSDVt/R50xZJ8+Dj5gdQXxstyyn1GdKgbm9veq8Rz3GhsC3YTBhaM6b/EqDcsICUm28YOgpZyUPQnBDxKmJQ3ytgeYk8uzVht1Ltw4Wc4Tw+1oe8M+ozJjn3ISniB4eNhdPy1JPRvk/QyzsWkx2GrszZtyFzjvkCBzW7Arz9xGsj9NfWm8B49vuwqh36aQ5o6LX9Iwp5XQiOyOSlMjBwMyQP2DS5OK0D3GmY/3mRSA+xieyj3ZEgTacAUwTHwy4H+zW8alEmAtdMD/6FYEJFCYausADMTL6Vz7XvVFKp5jpIcRE8+hWeli/3Z0KAbaI7ExnnYPCmuXsd05Qu/jJxC3u6Yp8GaZ01vHYW+rwznjLpa39YATlHnSOPo9zdeYdEVcSeNTChMI8MoavCShNlTfr0x5S+aUwn6ZWTATs8vxVhjph/6CYPFvyrke2qJaT1sFr9V0XGoZ2slq7sL2fFlsSadmE/j3+vAgBCS5oonn3hJWvrgth7BbaL/c8vXlQMXA1aEANgsUXQviic+ZS3ZY1rwYC/SgOe839AnOZ+4J+0oH4VugmYtv84R8UefxoFMa4jxMyJPDlmdJs2GqzDc50cVoUnMfQ7voPgvsLwIfd4q3EjGJk3Va0e8ulY49d0OTIGjpJtm06kLzpdAO4fhqfCtrAsYWG/wmlwL8UIjdKQr7Od3MD+/kAL+Mfhw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(42112799006)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223327099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009221227099003)(3023799007)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YzNXdVowdFFicVozL2lsRmRNSW9vYnplOWNVTjZJeXREdE56MjNNdyswVTls?=
 =?utf-8?B?RG52VnROODdsbGduZUg0REtrM05RcEpnblQ5NnJCRTVNNUhsQjZ5dmFlTGJM?=
 =?utf-8?B?WnNjb0hoRzhvekcwQlRLd1Zta3BkK2cybDUrdkQ1ZWwwZjl6Q2JhekxUZTF1?=
 =?utf-8?B?YURiNmFKcnlReVFJdFFXdjd1R0RZRW9EWjd1dm9EVGo1SkxVZ0VGcS9IVEtJ?=
 =?utf-8?B?UVFWUU5pamZMTG9XM3J3T291TW5NUUJxTjBMZHdITXp6dmhKd1pSc0pzUHdW?=
 =?utf-8?B?ZVR4Rk4ycmp1ZlZ6eEM3Z2lNb1FmOHh4RThjQWsyb3VOR2dSdE9Cbm5rRERr?=
 =?utf-8?B?eENkblhadlgrSFp4Q04yOFJMTE1kWVRnb25xdmZXdTBxTWVWM0hqelN0M2xQ?=
 =?utf-8?B?NW5YSlJsZkhoM3I5VHFaeG9JMUJ4TElENFozeDBCOEFDMUdyU3NQbmR4WTZj?=
 =?utf-8?B?YTEwT0dNOUwrUnE1aHJqT2o5SkF2cExCRHRyQ05NSVhiUENrNlhNZGtmb1Y1?=
 =?utf-8?B?b2tCek85dzVCVWVKQjQyeVJXRDBSTHpuTVY4TW4wdVo3UW5QcGZUYlVjQWor?=
 =?utf-8?B?dmFLdW1CZnQ0QlZhVk5FeTgwWUxnQVNlbzdmdFJuaVoweDIyaGZhMGtYZkY5?=
 =?utf-8?B?c0VQd3RvQ2hkRlZKcVBuK1R4d3FRVjYvbVdWMTMxYmMwYUt1cG1NeXlUTzNN?=
 =?utf-8?B?Mm03Y2ZrNFU2M0IxWkhmMjJvNW1mZzFqN2k4aEdlQm1KRU9QOXlaSm5rQzlh?=
 =?utf-8?B?UC8vaVRKa1drTjdwbkJEVWNWU0RPcW91UEpyM0tqTm5VZXlSOEt5ai9waHZa?=
 =?utf-8?B?STdROEdzUEJBUG1sSVE4VnkrczhDdlRxVXBZY05icE4rNTVTMFhiSERtRTls?=
 =?utf-8?B?TTZqZkYydDBuZXUwb3VKRmhYN29Lc0c0WG8yOVZXKzI5dHBCbExmNmlZVXdS?=
 =?utf-8?B?cll5NmM4RWs1a2g0cW1wRnVRK1pJb2pwNUJwRWpCS3YxQWhGeHBSQW5aY28v?=
 =?utf-8?B?Z1h5amF6Ymd0RmNFa2lEL0J1ODcvTFlYL29ESGlTOURrWHlYa2dab2VsM05p?=
 =?utf-8?B?OVJjQ2hLR010alVOeVljc1dmUHh1UnRDYUlvdUJ6MnFlWDRpSE0yUVl3REZF?=
 =?utf-8?B?dkVLdDl2V2FWQWh0SFdxZ3M2cXlkcThMM0ZqV01RbFdWSWJRUlJsNmE5TlNu?=
 =?utf-8?B?WUlxUFU1MkZNeWxxbkZSL3R3cFF1MFdjSmYyMTBIWjBxekNSQWpmR053L2dw?=
 =?utf-8?B?UmJ1SHMzNHZVZnF5ODVPdXJnSkcvdEMrMFkxK2tSR0lQbU1xQ2pqYjJQTW50?=
 =?utf-8?B?bkd2c1JydExPdFJtMzBSczlaT2JtWnFKUXUrdkMrZmVEbUNmQ1dwZzBKSDZ0?=
 =?utf-8?B?NTBIc1BZY1hIYlNWalI5b2RoYkpjY0l1U3FTTlIrZlRsOEhZblhTUWI0cHVw?=
 =?utf-8?B?dlpPcGNSeDZuVHZ6UFNXNEVsM2o5M3pXS1ZzYUVmVEtOdlZSNkdrTUlaeXVy?=
 =?utf-8?B?TFBlUzJWTjIvb1RVNlQ4d0JoSENRWW1PWC91Vm5udE51UnFFcUxrb0M1Sm1J?=
 =?utf-8?B?NDMzUE5ka0VCTFUwdno1ZjZWUmhRWDZtZXhLUEc2dHRWTmxtaUlnejVUR1pE?=
 =?utf-8?B?elVxRGpjQUZRMHVoZHFiaFZzNUxKcUkrSGJyd0Y2RCsvOXpRZm0zUk84aEVC?=
 =?utf-8?B?Vi9vSVpiSGlPdE0yZDlRR1VnY2NoM0FYbFFnQThYOWw3cVFrM0xDanNkcHg5?=
 =?utf-8?B?VEV0VFRIK1NFbC9IWHhzMWROYkRsOHVmR0FIV2lvdXJjVHVOdnppR2tGQTd5?=
 =?utf-8?B?aGsvQW9WQTY3bi9OUFdlT3UvdEhXS0N1VUNPNkVmYmtVa0hhV3hIRXV2bzhy?=
 =?utf-8?B?MzRFa1E4VlhRdEs1UzRpbU1Qb00zRnhWOE9tY3hXUFFDbkJuNVplOGpQTUlr?=
 =?utf-8?B?SGErdlFCSGZmWVdWc3hXWG4rOWVVRkNaZVUyamZFS1o3S00wS08vZTVZMGFm?=
 =?utf-8?B?OWhQTTlZTmVxaWtVN01Cend2U0tYYkgyRnhoZThnV0ZNaTZBeGlWaHhYb3ZY?=
 =?utf-8?B?WXg0ZU1PV2lxYTRaTjNGMUJHWW1RSWNJZ1pqZldTZXR5Y2U5L3ArY2tTK1Z3?=
 =?utf-8?B?d1hSOWwvQnNHL1NFTWcyUGZZdXJYMis3V0hsK3hrZ3NCdTFmbXpQV1RXMllh?=
 =?utf-8?B?cS96MTNJVkhWRVFQZHA2eTJtemwyZGRkT2dENGNpTjVvUW4xQitvc0lGaFYw?=
 =?utf-8?B?LzRiaHNKSS8zNHhBK2pGK25BTXFrL1hPN3BsdmJ2ZHN1TmZTaTh6WjJYbTB6?=
 =?utf-8?B?Q09vbkloWm5ZajRYYlhJOUg0Vit4L1JxYzNSMEJYM1lhTHB3ck81KzcwOXFR?=
 =?utf-8?Q?EjQmUkkJURA5rW4o=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc838fa2-ae37-415a-ab22-08df5a1d88e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:00.6468
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qr4PCA+cxQuR2lMw391apJFeDvsGNPPcPB080Xd2ZQpcYMPlbTlInG3r+ez6KSSBnlk0EDum/I1aPGPRwQVv6PDdlDcz622jWnsd1s9Rdk4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR03MB122677
X-purgate-ID: tlsNG-16d1c6/1797278703-FD20877B-4F6CB241/0/0
X-purgate-type: clean
X-purgate-size: 2648
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGluaXRpYWxpemVyIGxpc3RzIG9mIHBhcmFtcyBpbiBkb194ZW5fdmVyc2lvbigpJ3MNClhF
TlZFUl9wbGF0Zm9ybV9wYXJhbWV0ZXJzIGhhbmRsaW5nIGNhbGwgaXNfcHZfdmNwdSgpLCB3aGlj
aCBpcw0KY292ZXJlZCBieSBNaXNyYSBDOjIwMTIgcnVsZSAxMy4xICgiSW5pdGlhbGl6ZXIgbGlz
dHMgc2hhbGwgbm90DQpjb250YWluIHBlcnNpc3RlbnQgc2lkZSBlZmZlY3RzIikuIFVzZSBhbiBp
bnRlcm1lZGlhdGUgdmFyaWFibGUgaW4NCmJvdGggdGhlIGNvbXBhdCBhbmQgbmF0aXZlIGJyYW5j
aGVzIHRvIG92ZXJjb21lIHRoaXMuDQoNCk5vIGZ1bmN0aW9uYWwgY2hhbmdlcy4NCg0KU2lnbmVk
LW9mZi1ieTogRG15dHJvIFByb2tvcGNodWsgPGRteXRyb19wcm9rb3BjaHVrMUBlcGFtLmNvbT4N
Ci0tLQ0KIHhlbi9jb21tb24va2VybmVsLmMgfCA2ICsrKystLQ0KIDEgZmlsZSBjaGFuZ2VkLCA0
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS94ZW4vY29tbW9u
L2tlcm5lbC5jIGIveGVuL2NvbW1vbi9rZXJuZWwuYw0KaW5kZXggNDk5MDIzZmFlNi4uNzc3Y2Uz
Zjk1OCAxMDA2NDQNCi0tLSBhL3hlbi9jb21tb24va2VybmVsLmMNCisrKyBiL3hlbi9jb21tb24v
a2VybmVsLmMNCkBAIC02MTcsOCArNjE3LDkgQEAgbG9uZyBkb194ZW5fdmVyc2lvbihpbnQgY21k
LCBYRU5fR1VFU1RfSEFORExFX1BBUkFNKHZvaWQpIGFyZykNCiAjaWZkZWYgQ09ORklHX0NPTVBB
VA0KICAgICAgICAgaWYgKCBjdXJyLT5oY2FsbF9jb21wYXQgKQ0KICAgICAgICAgew0KKyAgICAg
ICAgICAgIGJvb2wgaXNfcHYgPSBpc19wdl92Y3B1KGN1cnIpOw0KICAgICAgICAgICAgIGNvbXBh
dF9wbGF0Zm9ybV9wYXJhbWV0ZXJzX3QgcGFyYW1zID0gew0KLSAgICAgICAgICAgICAgICAudmly
dF9zdGFydCA9IGlzX3B2X3ZjcHUoY3VycikNCisgICAgICAgICAgICAgICAgLnZpcnRfc3RhcnQg
PSBpc19wdg0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICA/IEhZUEVSVklTT1JfQ09NUEFU
X1ZJUlRfU1RBUlQoY3Vyci0+ZG9tYWluKQ0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICA6
IDAsDQogICAgICAgICAgICAgfTsNCkBAIC02MjksNiArNjMwLDcgQEAgbG9uZyBkb194ZW5fdmVy
c2lvbihpbnQgY21kLCBYRU5fR1VFU1RfSEFORExFX1BBUkFNKHZvaWQpIGFyZykNCiAgICAgICAg
IGVsc2UNCiAjZW5kaWYNCiAgICAgICAgIHsNCisgICAgICAgICAgICBib29sIGlzX3B2ID0gaXNf
cHZfdmNwdShjdXJyKTsNCiAgICAgICAgICAgICB4ZW5fcGxhdGZvcm1fcGFyYW1ldGVyc190IHBh
cmFtcyA9IHsNCiAgICAgICAgICAgICAgICAgLyoNCiAgICAgICAgICAgICAgICAgICogT3V0IG9m
IGFuIGFidW5kYW5jZSBvZiBjYXV0aW9uLCByZXRhaW4gdGhlIHVzZWxlc3MgcmV0dXJuDQpAQCAt
NjM4LDcgKzY0MCw3IEBAIGxvbmcgZG9feGVuX3ZlcnNpb24oaW50IGNtZCwgWEVOX0dVRVNUX0hB
TkRMRV9QQVJBTSh2b2lkKSBhcmcpDQogICAgICAgICAgICAgICAgICAqIHRoZSBkZXZlbG9wZXIg
aW1wYWN0ZWQgd2lsbCBiZSB0aGUgb25lIGJlc3Qgc3VpdGVkIHRvIGZpeA0KICAgICAgICAgICAg
ICAgICAgKiB0aGUgY2FsbGVyIG5vdCB0byBpc3N1ZSB0aGlzIGh5cGVyY2FsbC4NCiAgICAgICAg
ICAgICAgICAgICovDQotICAgICAgICAgICAgICAgIC52aXJ0X3N0YXJ0ID0gIUlTX0VOQUJMRUQo
Q09ORklHX0RFQlVHKSAmJiBpc19wdl92Y3B1KGN1cnIpDQorICAgICAgICAgICAgICAgIC52aXJ0
X3N0YXJ0ID0gIUlTX0VOQUJMRUQoQ09ORklHX0RFQlVHKSAmJiBpc19wdg0KICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgID8gSFlQRVJWSVNPUl9WSVJUX1NUQVJUDQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgOiAwLA0KICAgICAgICAgICAgIH07DQotLSANCjIuNDMuMA0K

