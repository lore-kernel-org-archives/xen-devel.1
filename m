Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1D1606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=nbtjDcrW
Received: from list by lists.xenproject.org with outflank-mailman.1530660.1713304 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCID-0003Me-CW; Mon, 14 Dec 2026 20:05:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530660.1713304; Mon, 14 Dec 2026 20:05:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCID-0003ML-4z; Mon, 14 Dec 2026 20:05:05 +0000
Received: by outflank-mailman (input) for mailman id 1530660;
 Mon, 14 Dec 2026 20:05:04 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIC-0003AG-5Q
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIB-000y6O-IL
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:03 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bd7-bab6-0a2a0a5309dd-0a2a450cc354-28
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:03 +0100
Received: from [52.101.84.82]
 (helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bef-f479-0a2a450c0019-34655452ee32-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:03 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by DBBPR03MB6905.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:01 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:01 +0000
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
 b=D65EaeDVDuSo4J01q4QU3SdL0u62rQ22uGbNck3EdFHmYa6IVmluequ7bG3nSI+1xd+gOzbX7nu4CVGfeBqxjAUJbBR0BcHqtbYyIvOviVhbLbeZipiyLIT1kyqbDnOVJroChOD/f3hTfxk6KgpYsC2zhIs23VxyBA/FxTp+2A5nWuh7L7v45pM4LFqcMbczfMNOym/LbwZcj00yUM38UOMHk3tGk8C5eirDpthaceR2mrzT/pjajIh8EHYCPcw6xyeWBS0+DUo+MYHn36ouI9782k2HzdpKb54kYnswvadDH9RXUDmwkJy8S7aKb1Aygrw0UQs6mhvLeeI9nSEd8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sycstk7/n6MsuLeVhpxXJvHYirNUag1Zu4SLCc9Y35A=;
 b=UuqgDlgLcSijcH659CIdFtqaFfQJTQQk6Hv9pk95rZy9p83dZiAx34kkqDzPQGzo1AgQUz2Q/EgobjM4QgnS15ftvu2y9F8o364rD3I8GyyrHthbcAGfRXzIy8MmVpox3LWhMN3OHZPvAtVDmXPmj87NAmDNhFn4TpwToNYtih8wvMND6u3+v+U0uUOSjtaYukaVNbLLl/qH6MwHnziSZFGAWCkBA3d+av1tiWlJ2+ZxrW4E5NT5tBIeSBcVU25rnOkxclHZeu9J6k0qF6AKiU297+FbWUArcTzX4BCwLvt5XhjigVX256fAA4ZzTzQ3/2PIYuZLEhaDKA8G8vGMww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sycstk7/n6MsuLeVhpxXJvHYirNUag1Zu4SLCc9Y35A=;
 b=nbtjDcrWw16d6s7Zwl4mn/7rWGZcWziQrNaPgMufZ19p45HHuro+c4iASCloT/GLphvP8cGx60hH398c51cufb1uf4tRpmqwDxOPWsTl+snpdAZHUaqhHQ1y9uy+VqmqFsy0MOxj7ZfSCyZWmKloE+WkBhb1gNvvpeicOmpuCav30HU071Bvz42hwv43ARuO60iHSvOTxBOyjX/Z62SBh9erXbRp3nfXVfmj0ghowbwarWhfCZ2MOJJeDcuaqxZvR5XuAPyDq7owqb4Oed0YqDJDfS7m7a8smm7xuMOpupyHg6xBCS25c2qlND1orj2hZa6UB72XuNCumfpJmVNyJA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>
Subject: [PATCH 10/21] device-tree/bootinfo: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 10/21] device-tree/bootinfo: address Misra C:2012 rule
 13.1
Thread-Index: AQHdjAZm9dgKI6ahhkeNjj2v1EQtEw==
Date: Mon, 14 Dec 2026 20:05:01 +0000
Message-ID:
 <75e39d46a8e519d42b8930d028ed0d5e9f9c68c6.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|DBBPR03MB6905:EE_
x-ms-publictraffictype: Email
client-request-id: 0d7a5f6c-9e9c-4a72-863f-541bbca5105b
request-id: 9ba0b294-93e0-490f-daa0-08df5a1d8984
x-ms-office365-filtering-correlation-id: 9ba0b294-93e0-490f-daa0-08df5a1d8984
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|376014|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|38070700021|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 KaLKg3rEw8O1OXQhGxdF4P3IONxeGDNkH78Qgrjn6YbiiLbjn99xO2E2sw+lFW5bQkJcyPARPQaqFA//MPuRa2HStDm68uCDcXXhk3ZaMWsXyaWTjIKhygHk+TFFGup0WSU8PNhH8L57WcKcuPz0AiGZk/f0eTUnANkz8ir4xBj46/59zjYs0lORREqS3A8i1Q0XZn6Mp7rDgy+r/qAAJzVCprxoUZJGQOUOSnv9+lG/f6GeMnx+JQdlg2WaMX7iWan2YYY9KE6C5TV0kYUDODe6QAkPrN3X++G1yzbB7v1CYx8Y3Sifew/cX7ommXZG/bUpO9rfKPoOy1qS62OPB/lz0M4npeG1G09w0gMuX4jquVA+TzqUr6le84MSLt0MVEghZs0RQaME5FxUGp66kWVdYezrrKwG0Nasegf9gSOJg3AH2mBLLR+DczNAMr7recmr5QZOFojAp2VYVuH+S7xkcL6oZZNA42+QYp7oE0VELHJKtTHm+KfuivCsyzafMEsrNb8hIAc0E0UrPKwYGJ0Dj2q53IzHMioloxaiqiDLxsNi8G+gstg7Sf4gc/tVnJYUrqpjkGYs6mkqv2FbgjZ6qbHzkdBU4LAz0nZ1fhdhHvG+b+66fDCo/6pO7UylrridtY4HJXOU9bALUqbDjqSMiVU2Zam5s5PUssJrzl89Vl3HEX66+lMwJZIFE/p0b0H+9elbjeafbhZf2dxXICBMcrLiHoaWyZYDLApSSoM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZVhzWnVzTGRSQmJpbkdRUGk2Mlk4eEx3Sk5WL3NSSndzQkRtMERBRUc1elov?=
 =?utf-8?B?NXVxQkJRWEpJSmVlR1ExNC9MSVlua2FFM3BvVmtmekx4WisxbHBrUnk4TkhY?=
 =?utf-8?B?REUrNm43TVRuMXhUSzhvcmxScnBjb1IrYzRMcGh2bGxCaWh2dFFwWFY1L1V2?=
 =?utf-8?B?cy9JTDdNYUdHVG4xNUVlNGNwb1VtbWdzWEJEZGk3S25LUzFzVmwrMnpQaCtT?=
 =?utf-8?B?YksvcmJ1ZXlFendUZGVNaWNEODNEcGZkL20yNHFzcGNwL2dNMWpicFJHVUFR?=
 =?utf-8?B?eWN5c241WnlIUmo5YkVjWFZFcXhJTEVnRXg1eWRhSVpwSm84YnR6c2ZJMGlD?=
 =?utf-8?B?MXo5V2FYN0U5amlKUU9wL1BJL25MK3ZYOHZ6UmdJUmp6SGtLYnBWTVZDQ3Ja?=
 =?utf-8?B?eElWallFa242NDZ1c1YyOWxPTk5VTDhyNVdZMFdxQXdqb2pEZlBmTUxTTDhl?=
 =?utf-8?B?THBpcVJ2NEdocjcvRjNreFBCdUJVRVpiS0FXUWp3MUwvVzJ2a2loTlcxS2pq?=
 =?utf-8?B?ZFVSL2lXcWNiTW84NSs5bDBNRnlrc2RndDJjQU9qRlp0UUdKSkRlbiswV3hP?=
 =?utf-8?B?RjJyQ1pQTXFQTHgxdTUyRTZxOGZjU0s3QkdzbUJIY0tPVHRTNTAzOVRHWm4x?=
 =?utf-8?B?WWRFTnY5cWhnbXZvN3ZhZ0hiSVgvdGg4SmZ6Qm1HR0xNZUNvU29hdVptZkpX?=
 =?utf-8?B?K28rVm0rTW9ybUlROVdoYm0yQXJ5ODM5eVB4VG9OYVJHN1ZGYlc2elU5NzNs?=
 =?utf-8?B?dzdpaEtqbEZFL0VyN1hhSnVqVXVmMk1DOGFZcThsZVV6OUJaSWY4TWlFRDNw?=
 =?utf-8?B?Sy9LVWxzWmpzWmI4MlZuZzlTL1Z3N0xzclZiMEp1V1B2S0pDMVFxVVc1WnRY?=
 =?utf-8?B?clA5eENVaVlkOUxzTjdjUWtwMm1vbVM2M2NvWnBzS2diVmQrNHkveHRjRm5F?=
 =?utf-8?B?YUJMZkRqM1MrbjcxanpDa0U0WWRjVGJoWUphSklESERlbjJaNFFJeldhNFJp?=
 =?utf-8?B?bDQxOUsvU2htTXU4WHJCUW51cXpDK0hWYkVUbGlTQlcxOEhCRjJ6ZzhDNmxC?=
 =?utf-8?B?aG10dmZBU2F0R3I3SWdneGNoUnBzaExVUkZ3R0N4TS9hR3IrMm9ybTN2Z1BX?=
 =?utf-8?B?OThvRXJNdmQ2T1A1c0ZiVU9pTlBTMGljUWZ3Mk5UOVBiUWVWNzFyZnJRVGJw?=
 =?utf-8?B?RWhYZkpQYnVQUFJxNDdxSks0SkR4cVV6NXRIZDJLRTREOVlmVkhmdUFjQTlT?=
 =?utf-8?B?aFhWTGdIMUVtN1VFakh4c2NpKzZXdHVGT29xSWlZdVhqMVNmc0lZcmVuVktm?=
 =?utf-8?B?NFlRVW1yVERaWEdxUFZwb0ovUlhJYUVQZXE5QXdNOWRKdTFzUDI1YTFZU3Qz?=
 =?utf-8?B?MWxJMGJuaFNrWXlRRE1kNXZWdlBTWUdJNGlocTdzUFhXTjdySGNDMlpmaDln?=
 =?utf-8?B?VUFOdnM0akFzVDJqL0lBYTRoVHFtVjBOdWFnL0FuTmdxTG5BQ1hzM0MyQm1Y?=
 =?utf-8?B?WFQ1YkN6cC9wRXFaMmRjcklIT3hJMW12cHNhdmxaT1NLb0Y2MnVjR25jaWhi?=
 =?utf-8?B?NDNlNWJDaFQvZlVLdzNlVndydXE2T2JGV2sxU2M1NUQ4V0hSSStmL0Zveldm?=
 =?utf-8?B?YTM1Mm9rSSswY0EvYWJtdnUyYjhPNk40SVZWbXdMbXhIR0k3QXZQdGJwWVJ0?=
 =?utf-8?B?cHVLOC9wSlgvV3RsTU1iUUp0Y2d5blpVdk9qUkV2dm0vOEpNNHB5SVBhdytH?=
 =?utf-8?B?UEpHenJzejA0NTdYd3o1T0VBeEV0RmIzT0NuUklSeW1HS1A3Z1FhMnpHMUlr?=
 =?utf-8?B?QmpHUzlhNGtHdWxiMzNaeExPTzlOTEp1a0ZWdEsyc3JOQ01LOFREVC9UVDU4?=
 =?utf-8?B?RkdodHUrRDRkUkR0bXQrbXgzRFY2STNZcGYrY2VuUmJodDBneVI1TVFDclR1?=
 =?utf-8?B?aWtXR0tvUVYzWDhSa0o0eTZXZjVTWGJWdE56bkdhbWowY3VQN2NucU9sNlhj?=
 =?utf-8?B?UFZHRUN6ZS9pWXU2N0NSazhVbjI2eHlpVG1lSUFqYUdEd0ZuQXJyOEl3azRv?=
 =?utf-8?B?Sm5qNS92b0p4V0FVWkJTV2tLOVJaMnZVWTFYNnpxTXdtblJZbzNBazF3T2V6?=
 =?utf-8?B?SysvUmFLZDV2b1Q3V3ozRGxVd0Y4dkJEREJldXJHdFQzNi95KzlXRU52Y3E3?=
 =?utf-8?B?cDREYUprSGczb2xiQXliRG9MdnZNUTFqWE5nLzZEbmE5VlA5MDhpUGIveURp?=
 =?utf-8?B?L0FmNVRJNFVMUUQ1c3loeGdUV3AzdU9BZ2lVaTc1U0NKbjVpWCs2OHEwWVNZ?=
 =?utf-8?B?VndyQmZobU45SFVydVJOS2VrdXRDWVZlK0VRS3Y5TGs4czZjckpSR2d6clZa?=
 =?utf-8?Q?1yPNu9VwPndzno2o=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ba0b294-93e0-490f-daa0-08df5a1d8984
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:01.6909
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e66VxLruNlrWB7ZpqykZoTz+IhFsNJoNpp6NQIAnR8+YTBmYcWeftqjmAdIsqXEESd6O0Gd3vKbpV3BnUKhdEZxyCUvIn6n4iYE6R3f/G3U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR03MB6905
X-purgate-ID: tlsNG-d25034/1797278703-50B3DA5B-1485A6A6/0/0
X-purgate-type: clean
X-purgate-size: 2094
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGluaXRpYWxpemVyIGxpc3Qgb2YgbWVtX2JhbmtzIGluIGNoZWNrX3Jlc2VydmVkX3JlZ2lv
bnNfb3ZlcmxhcCgpDQpjYWxscyBib290aW5mb19nZXRfcmVzZXJ2ZWRfbWVtKCksIGJvb3RpbmZv
X2dldF9hY3BpKCksIGFuZA0KYm9vdGluZm9fZ2V0X3NobWVtKCksIHdoaWNoIGlzIGNvdmVyZWQg
YnkgTWlzcmEgQzoyMDEyIHJ1bGUgMTMuMQ0KKCJJbml0aWFsaXplciBsaXN0cyBzaGFsbCBub3Qg
Y29udGFpbiBwZXJzaXN0ZW50IHNpZGUgZWZmZWN0cyIpLiBVc2UNCmludGVybWVkaWF0ZSB2YXJp
YWJsZXMgdG8gb3ZlcmNvbWUgdGhpcy4NCg0KTm8gZnVuY3Rpb25hbCBjaGFuZ2VzLg0KDQpTaWdu
ZWQtb2ZmLWJ5OiBEbXl0cm8gUHJva29wY2h1ayA8ZG15dHJvX3Byb2tvcGNodWsxQGVwYW0uY29t
Pg0KLS0tDQogeGVuL2NvbW1vbi9kZXZpY2UtdHJlZS9ib290aW5mby5jIHwgMTMgKysrKysrKysr
Ky0tLQ0KIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0K
DQpkaWZmIC0tZ2l0IGEveGVuL2NvbW1vbi9kZXZpY2UtdHJlZS9ib290aW5mby5jIGIveGVuL2Nv
bW1vbi9kZXZpY2UtdHJlZS9ib290aW5mby5jDQppbmRleCA2NzcyYmYyZGYwLi5jMWZhNjliMTQ2
IDEwMDY0NA0KLS0tIGEveGVuL2NvbW1vbi9kZXZpY2UtdHJlZS9ib290aW5mby5jDQorKysgYi94
ZW4vY29tbW9uL2RldmljZS10cmVlL2Jvb3RpbmZvLmMNCkBAIC0xODksMTMgKzE4OSwyMCBAQCBi
b29sIF9faW5pdCBjaGVja19yZXNlcnZlZF9yZWdpb25zX292ZXJsYXAocGFkZHJfdCByZWdpb25f
c3RhcnQsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBhZGRy
X3QgcmVnaW9uX3NpemUsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGJvb2wgYWxsb3dfbWVtcmVzZXJ2ZV9vdmVybGFwKQ0KIHsNCisgICAgY29uc3Qgc3RydWN0
IG1lbWJhbmtzICpyZXNlcnZlZF9tZW0gPSBib290aW5mb19nZXRfcmVzZXJ2ZWRfbWVtKCk7DQor
I2lmZGVmIENPTkZJR19BQ1BJDQorICAgIGNvbnN0IHN0cnVjdCBtZW1iYW5rcyAqYWNwaV9tZW0g
PSBib290aW5mb19nZXRfYWNwaSgpOw0KKyNlbmRpZg0KKyNpZmRlZiBDT05GSUdfU1RBVElDX1NI
TQ0KKyAgICBjb25zdCBzdHJ1Y3QgbWVtYmFua3MgKnNobWVtID0gYm9vdGluZm9fZ2V0X3NobWVt
KCk7DQorI2VuZGlmDQogICAgIGNvbnN0IHN0cnVjdCBtZW1iYW5rcyAqbWVtX2JhbmtzW10gPSB7
DQotICAgICAgICBib290aW5mb19nZXRfcmVzZXJ2ZWRfbWVtKCksDQorICAgICAgICByZXNlcnZl
ZF9tZW0sDQogI2lmZGVmIENPTkZJR19BQ1BJDQotICAgICAgICBib290aW5mb19nZXRfYWNwaSgp
LA0KKyAgICAgICAgYWNwaV9tZW0sDQogI2VuZGlmDQogI2lmZGVmIENPTkZJR19TVEFUSUNfU0hN
DQotICAgICAgICBib290aW5mb19nZXRfc2htZW0oKSwNCisgICAgICAgIHNobWVtLA0KICNlbmRp
Zg0KICAgICB9Ow0KICAgICB1bnNpZ25lZCBpbnQgaTsNCi0tIA0KMi40My4wDQo=

