Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7BD606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=q+V2qvYy
Received: from list by lists.xenproject.org with outflank-mailman.1522821.1709820 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblWB-0001iU-M9; Thu, 10 Dec 2026 21:17:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522821.1709820; Thu, 10 Dec 2026 21:17:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblWB-0001iJ-Gy; Thu, 10 Dec 2026 21:17:35 +0000
Received: by outflank-mailman (input) for mailman id 1522821;
 Thu, 10 Dec 2026 21:17:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xblWA-0001i6-Bc
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 21:17:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xblW9-004WR7-FC
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:17:33 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1b16ca-8faa-0a2a0a5109dd-0a2a4507aa9c-30
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:17:33 +0100
Received: from [52.101.72.85]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1b16ed-b4ea-0a2a45070019-346548555728-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:17:33 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by DU4PR03MB11506.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 21:17:31 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 21:17:31 +0000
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
 b=j6qOkaaGIdO/eoxpxJHb0NJ2wrCA/Cl2ZJCoTRMXLVf5tV7v5w9SgQ7CdQlvtePVVVtHiNAFOxf9HFRcQMs7q5QKTXREH/MP9N+GJB0JEgjA4TgUBB6HowIgrVS6974/uI/opt1tWS+Rx48MjzNY1nJDAAhWqqfgTUCGW1ZaADBPrpyzoXQMymrOSqAZxG7fc/fIVhHNu12Nl8IblvDPxuT04XqW0zy+Ioyir4VJARrxDkosDA+hFgHxgZrE9WCxyxuK7fEcqx2IWJU5gIYX6Kra/3sY+RyYMTzEVH5nkSdLP3ARc/zPjK2zc2RM/u+SxoDaY7p/H2R5mH1/Qi2mGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ve6KB3FCNqDaXoRRcuYDrAxh2cgTlANM2vz0uA7sD74=;
 b=GjJPaTA5HTyL3n5VFUAZtgaWpBlhdpjTu1hQKHotQEEFv3DGlaAU3bXULeQgyGOrbojp4lvAVQKRQi77Z59SamI0bhJIWOFqKahW9GuXcW9onLCgOmANdiWS+HDqGvV5AMPEd6NxbfUAJzStjN2alnGVGsYvNudu8IipcPtWepIfR9YVlV9scsvAVJSCOd4zqVyC5H3lAeh2K1aQaQHP4RDdkgVHTQpe+QtuD3q2XgoHzmMAZMxYNbSHUnIBUo6iPmYyUkHoYXgWsTEx8kBx18eRfNH8njieGjXEY8MoiOYMmxDjt1c+hsHIzC2di3lBAVkdnbmt7PAr381WbADFQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ve6KB3FCNqDaXoRRcuYDrAxh2cgTlANM2vz0uA7sD74=;
 b=q+V2qvYyz7LW1Mf83XLEptasu13rfmFIYyEivzFxHwgnfKC8VZj+1fKuv/M0BgTpAF5VMaT8g9Neqxc/UO8Nf4Y+VT6qdDh2OT/RHisczMxUVT5N5a1FchLCP4Uj6z3AhiJRB9u55M/kVF6knlw34+t/4NfV7iOXYZwjFCxED/AqJUU4+GH95Gtq5g9W6UeTScsqspvtfiEO8i4GVmV4r252v9t6FsCCmW9g5W5jJa0eF2n9/oyDskwM/yEdR4pK5N0qiWuyodJ+YWoivRvk8eggY0hGquktfXXWSIWIoOu4VGX/FxsjqOxVk+aTP44nYOMJjyk0ynS1BBYngeZpyA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 0/2] xen/arm: gic-v3: fix redistributor region bounds and DT
 stride
Thread-Topic: [PATCH 0/2] xen/arm: gic-v3: fix redistributor region bounds and
 DT stride
Thread-Index: AQHdiOvewJM4xul8P02r3BXB94BFrw==
Date: Thu, 10 Dec 2026 21:17:31 +0000
Message-ID: <20261210211712.552861-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|DU4PR03MB11506:EE_
x-ms-publictraffictype: Email
client-request-id: 78de9ccf-be2a-4058-9772-462522a1278b
request-id: 44cd92db-1759-463b-541d-08df57030090
x-ms-office365-filtering-correlation-id: 44cd92db-1759-463b-541d-08df57030090
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|38070700021|261021123027099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261026121527099003|10067099003|261009223027099003|261102123227099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 RVPE3tjWGtOJ4HP3PQNUvLa7f3FgYDjDZ2Y/utjfiyIsu08lu8XOMx9kviVL65jqAlOta2msvfeTzf8kdRoY8gqXwv5jAGKnjLOgEI69PHbUB8Q0ThnXQXBO4twFfkxAKP7xD1Grjk2BhfygJKR6gfB+BO2UxQNUoG6qLSE4Bwbc3YSK4vKERBmHE0egB3ICim3Kqe1yhNMY3gOakjJ8loORCGw4A7b4IGGfAOEOzXSy5GtSPb5BW/D74NUu2dljRWqLpHvyDw9eoPGdtdhBTrjQ6JykqUO29nmmFHJfTk5w9ltYkBpgegGB9/VJvjee8C66o02nVRW8MSJwmglOsqCnzpv4bSnPDEPGnASx6MTjELuQf9pZMIvDhNBqFacgOwBfcQn4feDOUb+lWON6m3gWM0iO63WOJtuQRqrLd2t/4CZJokLDwh5L2thRRR+6b4y98sofuDObzGro/F5UvYyKIZp5oI+TY9BEs4PB3OwQ8VEwOld5Ucm/Mr79i2ajDyz5YRzh6msTDWX1MyjqpzUP351Q1IZsHWG7FJp9SqtQVx5CzYitROeFY6a5XGVNWFVMlhhKswAdEz6k2lwFY/7xWEWn4bPaOWQbF3c/fP3eZrcYOGnKNstPfuHmLpexTl6uxKNjK3HCG3vlwpAaw1akD878ypbStOlyVOAvSDgJK//dSgPIif/SZ1T+/eEkydA+kgQZrSINbu3eTBc3YaXvLbRoZBtGLD0Zg/rZJi0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(261021123027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(10067099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QWxlbDQvVVJJMVJXMGJLcG43UVI4cHdlcENrUTFHaTVhMkFQc1VwcUEyZ0Ny?=
 =?utf-8?B?OWRJRjk0cjB6QjQ5VWpHa0k3Z0pWYStzaEZJc21LY2NCMVcxL3NQTUtWL09o?=
 =?utf-8?B?TkVHMXZTYUI0YkhrN2xLNGdCY2YwdThFa2VuYXFsdGJVMUlpYXRFd2k4aURY?=
 =?utf-8?B?a3hFMlpVaUZOSFYvTVNVNnhLWllHVmprTDB2SjBpcmw3ZUU0MlpzUUUrdW0r?=
 =?utf-8?B?bEhtc3NML1RSSkZvZk1yY0RmRmxTbm5xZ292bUxBWGpmcXY5bDgxcEhaK3Jn?=
 =?utf-8?B?Vm16cVU3Y3JBZFFIUmpZbGJJWWdXc0NaQXNLaUtTdW41Y2c2Y1U0WG1EMmRC?=
 =?utf-8?B?Rm5oaWxYa21FSWNWc3UxaittK1hkQmN0YUNWTGh4UUszRzRYeXJnREFOZUUy?=
 =?utf-8?B?b21qVDZsb0lmVE9jbVM3VmRRUXhXOWszc0o2bk5STmNLNmE3Y2R2TzFoekNG?=
 =?utf-8?B?cFJCZStGbXBVc3dsVXk5cU9tVWJCMFJockkyeEFLbVU5MEg5UHBmLzVNSU1P?=
 =?utf-8?B?RTRqcGpweW9EQ1VxaDhxQU9vZDBZbVg1V0lZMjZCOU1zbzBDQjdpMWdQbldL?=
 =?utf-8?B?NnY4ZnJCeGlPNXQ3SUlCWFZIdVNCS3NFelMrcWM3R1V6UWdmK1QvdHR1MlEx?=
 =?utf-8?B?N2Z3SnlWNGJBeFpmakV1NDU5MTVqS3Mzb1Q1U2tGTzk0aE9iWmxhMkJnT09N?=
 =?utf-8?B?UG1yVXVreE5uYnZkQ2QzcEVXT2VYbGt4MlJob3ZCM284RVNMN3ZYU1h0RXVs?=
 =?utf-8?B?eFVaTTRtako2ak94blBhT0Zpb0lNN3VLRVRtWHlGamVKc1RkVHlrVXlFMkJl?=
 =?utf-8?B?eWhNYzFwOXQyVldhUCs3OFBUQzdhMlM3ak5yaW55U2FnOGg0YXZZR2lrZkpX?=
 =?utf-8?B?eGw4dUNUV3loelhZNkJUdGxRbDRQbCs1dHpDbGJ6ZGQwYTVzZmVGRXMrZVZJ?=
 =?utf-8?B?S3Ixc1U2dGJaQTc2dzd0OUNiTTV1Y3dNYlMrbVFuRkgwdldhZW12cjE5MUZW?=
 =?utf-8?B?VTc2UFZNSm9mblFKWnNGcXBucW1OTWliVGJKb3kyVjVZZXVabUtUcTVUaHRN?=
 =?utf-8?B?WmJxbXc2Y1BVUUxTWi9yS255eWhtZnBQOExZSGorRWw3VWE0NkRrQ2cydnFN?=
 =?utf-8?B?ZmFGTTF4Wi8yVTRSZG9SdXpoZTJlSTMwZnY0MGJuYW1yUVZranhQMjBlZTZQ?=
 =?utf-8?B?N2Y3L0cxWG10VkVTeWpDRll2UzdtMm04TXQ4V2s2SUo2cEQ1YlJFZWE3a2tj?=
 =?utf-8?B?djQ1TnJDZkwrd1NxL3hKVnhTTHhJQk9PL1RkRVNNT3RmVVAwdVhsZjUxOVhs?=
 =?utf-8?B?TERDSVR1dU9mc1dDb014UUYxampoYUZvd2duQWVNRUJlaWs3K1ZXNkhTRFhy?=
 =?utf-8?B?SlNwekpoaXFhcE1LQ3Q5UkpsTllsamppN3dkMkJBTXVUSHFmMzc5ZEZEcjVT?=
 =?utf-8?B?U3ppckJ1Y1FCNUFqWEdVYWY5ZWNIYjBXQmdHanpHR2NKNVByV1pUUFBBZXdK?=
 =?utf-8?B?VzUrV01nRjJ2bktIRnp3anVCUVBxeEVObFQzRWNYM1Y4NHl1aVlPeitVUWc3?=
 =?utf-8?B?YXlma1JLaE5rREZrYmxyVE1JdkdGOEhEN2gzZTk3NlprV3Q3R0x0ZUUzTkNy?=
 =?utf-8?B?MmR4dFRUMGpQWHVPQWVOeXhvczA1S0Rud0VMQnUrSW5XUVFRRTd5YlYrRXlV?=
 =?utf-8?B?TzE2YXZpRVF1aDVlbGthWTlFekZWLzNZR25IaEZWeWZJcWtlc0FOUVVZaGVu?=
 =?utf-8?B?RW5QTkgrNW1yRFBUR0F3RFhycVJLYVlVeUtpV3JyK3N6d1gyakQwY1FveGhi?=
 =?utf-8?B?NlNxSFQ2S09CRExiQXFYT3VvRU1ib09qc0gxM2FsK1VBOU8xSGs1ZUliTTV4?=
 =?utf-8?B?QkpGODYxSWlaSFRIaTNpMUV2Z2pUQVUxTjBWTi9WVldlbTZ2OGwxSVNjTmpX?=
 =?utf-8?B?SnN5Zi9YVXhUalF3dEpHOWpVRHlQZEVzWDZ3U1U1bTRxK2pnMk9GVVl4N2dr?=
 =?utf-8?B?djRTOXA0R3dOb0c0MEtlMGYvK3ExaFgvaWxyQVlVOGlIZWxuVlRhdm50aDhF?=
 =?utf-8?B?NW5HS2Myb0szNWRTajdSVmtjN09tRXdPVTByVTYyeEZRdFR6VE1iSDVwZ05T?=
 =?utf-8?B?YUsxM0lMdzJVN2JYbmIyWVpBc2h6OEpVN056dzE2bmdCQ2dFeFZFSklzNjNi?=
 =?utf-8?B?MFFyVG1yd29XYmg5V3FCdVdVRlUwbm40TWdvQkhuOG9nY01MT2NMd2g2VGhC?=
 =?utf-8?B?TFJjUVhDTk9nVStSa0tvek5lK1BGa3phVHhnRHNhSWlwZXArYk95RFZxSDkx?=
 =?utf-8?Q?tVLiG4VNxUUoQpKLXy?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44cd92db-1759-463b-541d-08df57030090
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 21:17:31.5799
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nAmk3oyIBZly7PQzLefMlY2iSv/8AgvVy9RD2wP8FvuNWtapnFK012kpxTycJ9h80lHVQJrWtlBsTDY9jIOhHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR03MB11506
X-purgate-ID: tlsNG-ef75cf/1796937453-A5AC0AE4-7B37E5DF/0/0
X-purgate-type: clean
X-purgate-size: 3010
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBzZXJpZXMgZml4ZXMgdHdvIHJlbGF0ZWQgYnVncyBpbiBHSUN2MyByZWRpc3RyaWJ1dG9y
IGRpc2NvdmVyeToNCg0KLSBnaWN2M19wb3B1bGF0ZV9yZGlzdCgpIHJlbGllcyBzb2xlbHkgb24g
R0lDUl9UWVBFUi5MYXN0IHRvIHRlcm1pbmF0ZSBpdHMNCiAgd2Fsaywgc28gYSBzaG9ydGVyIHJl
Z2lvbiBjYW4gY2F1c2UgYW4gb3V0LW9mLWJvdW5kcyBNTUlPIHJlYWQsIGFuZCBhbg0KICBleHBs
aWNpdCBzdHJpZGUgc21hbGxlciB0aGFuIHRoZSBjdXJyZW50IHJlZGlzdHJpYnV0b3IncyBhcmNo
aXRlY3R1cmFsDQogIGZyYW1lIHNpemUgKDEyOCBLaUIsIG9yIDI1NiBLaUIgd2hlbiBWTFBJUz0x
KSB3b3VsZCBzdGVwIGludG8gdGhlIFNHSSBvcg0KICBWTFBJIGZyYW1lIG9mIHRoZSBjdXJyZW50
IHJlZGlzdHJpYnV0b3IuDQotIGdpY3YzX2R0X2luaXQoKSByZWFkcyB0aGUgNjQtYml0IERUICJy
ZWRpc3RyaWJ1dG9yLXN0cmlkZSIgcHJvcGVydHkgd2l0aA0KICBkdF9wcm9wZXJ0eV9yZWFkX3Uz
MigpLCByZWFkaW5nIG9ubHkgdGhlIHVwcGVyIDMyLWJpdCBjZWxsICh6ZXJvIG9uDQogIHR5cGlj
YWwgcGFkZGVkIGxheW91dHMpIGluc3RlYWQgb2YgdGhlIGZ1bGwgNjQtYml0IHZhbHVlLg0KDQpQ
YXRjaCAxIGJvdW5kcyByZWRpc3RyaWJ1dG9yIGRpc2NvdmVyeSBieSBlYWNoIG1hcHBlZCByZWdp
b24ncyBzaXplIGFuZA0KY2hlY2tzIGFueSBleHBsaWNpdCBzdHJpZGUgYWdhaW5zdCB0aGUgcmVk
aXN0cmlidXRvciBmcmFtZSBzaXplOyBpdCBpcw0KaW5kZXBlbmRlbnQgYW5kIGNhbiBiZSBhcHBs
aWVkIG9uIGl0cyBvd24uIFBhdGNoIDIgYnVpbGRzIG9uIGl0IGJ5DQp3aWRlbmluZyBnaWN2My5y
ZGlzdF9zdHJpZGUgdG8gdWludDY0X3QsIHJlYWRpbmcgdGhlIGZ1bGwgNjQtYml0IERUDQpwcm9w
ZXJ0eSB3aXRoIGR0X3Byb3BlcnR5X3JlYWRfdTY0KCksIGFuZCByZWplY3Rpbmcgc3RyaWRlcyB0
aGF0IGFyZSBub3QNCjY0IEtpQi1hbGlnbmVkIGFzIHJlcXVpcmVkIGJ5IHRoZSBEVCBiaW5kaW5n
IChyZWx5aW5nIG9uIHBhdGNoIDEgZm9yDQptaW5pbXVtLXN0cmlkZSBhbmQgcmVnaW9uLWJvdW5k
cyBjaGVja3MsIGluY2x1ZGluZyA+NCBHaUIgc3RyaWRlcyBvbg0KQXJtMzIpLg0KDQpUZXN0aW5n
Og0KLSBCdWlsZC10ZXN0ZWQgZWFjaCBwYXRjaCBpbmRpdmlkdWFsbHkgZm9yIEFybTY0IChkZWJ1
Zz15IGFuZCBkZWJ1Zz1uKSBhbmQNCiAgQXJtMzIgKENPTkZJR19HSUNWMz15LCBkZWJ1Zz15KS4N
Ci0gQm9vdC10ZXN0ZWQgb24gQXJtIEZWUCBCYXNlIFJldkMgKEFybTY0LCBkZWJ1Zz15KSBiZWZv
cmUgYW5kIGFmdGVyIHRoZQ0KICBzZXJpZXM6DQogICogNjQtYml0IERUIHJlZGlzdHJpYnV0b3It
c3RyaWRlID0gPDB4MCAweDQwMDAwPiBhY3Jvc3MgY3B1QDAgYW5kDQogICAgY3B1QDIwMCB3aXRo
IGEgMi12Q1BVIGRvbTBsZXNzIExpbnV4IERvbVU7DQogICogdHJ1bmNhdGVkIEdJQ1IgcmVnaW9u
ICgxMjggS2lCIHdpdGggR0lDUl9UWVBFUi5MYXN0PTApLCBjb25maXJtaW5nDQogICAgcGF0Y2gg
MSBwcmV2ZW50cyB0aGUgb3V0LW9mLWJvdW5kcyBIeXAgRGF0YSBBYm9ydCBvbiBDUFUxOw0KICAq
IEdJQ3Y0IFZMUElTPTEgKDI1NiBLaUIgZnJhbWVzKSB3aXRoIERUIHN0cmlkZSA8MHgwIDB4MjAw
MDA+LA0KICAgIGNvbmZpcm1pbmcgdGhlIHRvby1zbWFsbCBzdHJpZGUgaXMgcmVqZWN0ZWQuDQot
IFRlc3RlZCBvbiBhbiBPcmFuZ2UgUGkgNSAoUkszNTg4Uykgd2l0aCBhbmQgd2l0aG91dCBhbiBl
eHBsaWNpdCB0d28tY2VsbA0KICByZWRpc3RyaWJ1dG9yLXN0cmlkZSBvZiAxMjggS2lCLiBYZW4g
cmVwb3J0ZWQgdGhlIGV4cGVjdGVkIHN0cmlkZSBpbiBlYWNoDQogIGNhc2UgYW5kIGJyb3VnaHQg
dXAgYWxsIGVpZ2h0IHBoeXNpY2FsIENQVXMuDQoNCk15a29sYSBLdmFjaCAoMik6DQogIHhlbi9h
cm06IGdpYy12MzogYm91bmQgcmVkaXN0cmlidXRvciBkaXNjb3ZlcnkgYnkgdGhlIG1hcHBlZCBy
ZWdpb24NCiAgeGVuL2FybTogZ2ljLXYzOiByZWFkIHRoZSA2NC1iaXQgRFQgcmVkaXN0cmlidXRv
ciBzdHJpZGUNCg0KIHhlbi9hcmNoL2FybS9naWMtdjMuYyB8IDM4ICsrKysrKysrKysrKysrKysr
KysrKysrKysrKysrLS0tLS0tLS0tDQogMSBmaWxlIGNoYW5nZWQsIDI5IGluc2VydGlvbnMoKyks
IDkgZGVsZXRpb25zKC0pDQoNCi0tIA0KMi41My4wDQo=

