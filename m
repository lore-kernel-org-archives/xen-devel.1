Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1625606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ekTYToyu
Received: from list by lists.xenproject.org with outflank-mailman.1517223.1706047 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWe0-0006iy-PN; Mon, 07 Dec 2026 11:12:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517223.1706047; Mon, 07 Dec 2026 11:12:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWe0-0006hu-Gx; Mon, 07 Dec 2026 11:12:32 +0000
Received: by outflank-mailman (input) for mailman id 1517223;
 Mon, 07 Dec 2026 11:12:31 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xaWdz-0006Pk-3v
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:12:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWdy-00A34Q-Gl
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:12:30 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b16948c-2eae-0a2a0a5409dd-0a2a450889d0-24
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:30 +0100
Received: from [40.107.130.125]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b16949e-f659-0a2a45080019-286b827d9360-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:30 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by GVXPR03MB8305.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 11:12:25 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:12:25 +0000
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
 b=dZyOsNJPpljrJkcku4Exmgqf6CcfrzD5ci6FfhH+SBFoY2wR9d7Sl0ADC/msdjGolME2aQCS7Itkw+I5QORHAT+0fIbVHPNDPBLmcZrqh7GIhSUDfec3QBqL8Xj6om0uB3bl5KVpGLS1MgiTHQcmcLnOla6lbAJVDke/EbroaWb5yBiaNQ+qESGVst5y30DFtNJ2KYLOu26d9IT8j9wv7S74b05XZH2Lx7z8FKp/DHiT2bxYIxzJxve0dVOUpf9Pfwi3R2nhdnOk5qeF8gR9QTlI0kgV2WGCUONhBgtHFMhNWdh6oLSJ9VVMtTib60phEi08ZcRSr+mWH3P+xRy4Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XCArjUmzNOiOp6zyOZn8I72ksulMgb9hRJgcIjStqvw=;
 b=bEGzcaPWuei6MqNMGbcSUHpOIv4t8pfoQR/kF+IMtDshb98dx8sRPb4kUYEzM+N1KOpE8BnM08qmXrfBJiwO/E1U1HzU7+hQ32vDOF9BMvdayf2gjBHT78U8YOVMYdYM/0GKl+O0kJs07cfoG6CRTzPgxZBFtvBVCtBesgxDbPZgu6L9vE8oguq2c0XJ4k0iPIZ+wEnMTIm/TysWMPsMVJCYjNXVkyypgiCXSNGb6wDxUvgjbTwgqIIxQmeQHmelS/WasXpZhdBT7hpUioT9V/7o6yTLvFmXgA/E1QgoXUvetg0X5TZZNRQw5syYNiz/XMFMKA9D/vWCWGZ6cfVv4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XCArjUmzNOiOp6zyOZn8I72ksulMgb9hRJgcIjStqvw=;
 b=ekTYToyuDre9jFoNotN/MiIwiiXpIf9mGgajf3LhWqoTmbKJbtKFgrVgMTk/h9mx4D+dPU9Nj6XA/trRtynkpLfkwfAJwBmN22AfllidbQ8GmwQgbuQ8dFSsAnqfpyCZRT40YWUbLC2FPXlxWEp51NEyvqYq9JYG/xQ5z0K5QN9rkSnZ50ljfdPaARdYPU7qQynYt4nGWfVcWB7XF+HZTq/3zDU6Vj8qejb6Tcfxk2/5YTtv75CX08AkOrvaN92Ecc23SKAAJ38WnYxtOK8YnzQLRIqNH0s3A+n+q9QyxkhPrRPPy1foZ+ulB45usPR9QgdoBNXF0f1j1J27CdaLPQ==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykola Kvach <Mykola_Kvach@epam.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Jens Wiklander <jenswi@kernel.org>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, "michal.orzel |
 Guest" <michal.orzel@amd.com>, Luca Fancellu <luca.fancellu@arm.com>
Subject: [PATCH v15 07/15] xen/arm: tee: keep init_tee_secondary() for hotplug
 and resume
Thread-Topic: [PATCH v15 07/15] xen/arm: tee: keep init_tee_secondary() for
 hotplug and resume
Thread-Index: AQHdhjvVVXVjwvlrBEWeDgAik+L5sQ==
Date: Mon, 7 Dec 2026 11:12:23 +0000
Message-ID: <20261207111141.115311-8-mykola_kvach@epam.com>
References: <20261207111141.115311-1-mykola_kvach@epam.com>
In-Reply-To: <20261207111141.115311-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|GVXPR03MB8305:EE_
x-ms-publictraffictype: Email
client-request-id: be6d709e-cdb2-45e1-bbec-922318acbf4e
request-id: 3bd20d00-0df4-41b9-dac1-08df5452f90c
x-ms-office365-filtering-correlation-id: 3bd20d00-0df4-41b9-dac1-08df5452f90c
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|6133799003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|10067099003|38070700021;
x-microsoft-antispam-message-info:
 mKg5vN4gOoafHsSz0sb6DlX3/vsj0XZ6d9yxNuJuvJgeuTGQ9l2FX+BI/jfJBJnnGDcpH1aRYK8cvtvctD8gIuCiP7Le7dljW8+x86mA3VzE5QVMzWgUraG+AG2tGYqOoBERlK42icc0OgOeQmhp+5O52nTqG4110fW3eGTb9AIDLgTASAvPpGyl6D7qoJE7T0PHjxkyfaK7IhJulFgJXzjlSlCOiXY+RDRbze6dSP/vYOtfqOlbLC2pr/1c1FVntuAYytDezL23pn9rblVkIRA4wSmGvmF109A0Vdrhwm2I350tCHaX3rR8u6+kmN2Th5UvH1DBixJdm/EpLCDBFYr9Icpmr8fHEV2c7LbOijGBH/0Bj95V5Bumc+uEZNucd64sF8evx5IuVBbFx/c58ysdabSt6xIwOQSsTdzj6Cd5P/b9jYno6xPRY71Uu2fQiaJKyFgd6eKv3Al9mrHRokU6VdC6woLaLYmoBQhttcVPJdODY7ZFrGS41xU0Cy4mPpmgWPYYX/JvCvK4cgctGLwDzwDIVyWJfsJIqNMhGDvsXDm4ruIAQb+XwzKCFVpIXFamk/H93lQEMDtrT+351eqsHXHpDa/M9oMDtQw3w82ULb+QHzr8HQXsVUb22Zr82g44NQgOUMtbobqUqZVmhxML3pnS6IVxkbDf+hhomk3tM0pRLQTQki5Xq6vujU2BGtwnGVmKy+/GuhX2eRzgwaWex0tswEgK4yzn2toX0Bk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QXdGMFpkcDdNZ3FScXJ6RlNaM01oU21YMC9hc0dMSWdWYnpjVGYwOWhJaUJV?=
 =?utf-8?B?NUIvUnRKc25GSFFaSzZsQ3RuL0lLRlpqMmZwN3ZPcGwxL3RNVWM1YTJPZXda?=
 =?utf-8?B?VDRVVGsvQjRyMllHL2w4ZkIvSytLWFVJc3JubFl4MzB1KzllVWdCV3JTU2Uv?=
 =?utf-8?B?LzRrWFhlQ2Y5ZmF4MkpOaHRGb2FhRksrYjBMai9XRE01N1Z3d0lMaTIyVm51?=
 =?utf-8?B?U0xJKytOQUF4aXJ0UC9CN3Z1dzc4ZzJ4dTZQZG9VVStSVnhBczlZQTFJY1JB?=
 =?utf-8?B?WkNPZnhzZVRBSjR3N05JeE45UUcyMDIrMXZBTXJJLzVaeWdHa0d2NmdEVmhr?=
 =?utf-8?B?R1ZTdHYzdHNGa0toL0NMTGZWZzhYZlFlc0g0SEhSZkN4VFlya000VlJMdnVl?=
 =?utf-8?B?cDNnRDlEYWJKUEFJY0VWeklmN3gyTzZJMzZPbTZBTjRaaTlUU0NvcXBQN0J1?=
 =?utf-8?B?RElTUkxPcm56Z1BSNTZZSldJMU5rUWZvU3pWK0VIVnh3a3JPZEVKcmxxUVZI?=
 =?utf-8?B?cXhtRzZnb0o1blJzVGFUK1JtWkdQTlZyS2pTTmVaZTFIRlZpMWxSaU9DQWZo?=
 =?utf-8?B?UHJha0s1U3BpTWQyUXJ6S1BUQVpvMnpsZllCYjYvamZUUW81VkdNRHRlNm5D?=
 =?utf-8?B?NnZ4UEhZVzNNRkZuWUErU1Zwb1ZkSXFHM2hJYkRzdHAyK016b1Z1dkNIcVkw?=
 =?utf-8?B?MW1uKzlTOElnQnpLcVRTSGlObXA1UnhEYTcvRnhSWit4TFUyR1R1UVZFcGJU?=
 =?utf-8?B?SzJGdUFRSFM5M1BsaWtDR1JFUUloVWRSUFl4T3ZSNUNQYm9lNk5aUFk5cmJC?=
 =?utf-8?B?NExIQTZzQmhxcHBNWWttOXhacjlRRTZlY3NFS3NLbjlBUUxscEJHNTVwb0lv?=
 =?utf-8?B?ZFJZV05rUnRPZ0F2Uk8rQkVqeTY1amNNUTNlbnd2bVpCM2xpeHhBSkIzZmxu?=
 =?utf-8?B?U0NnUGh5dmV5MFFKMW5meWNwcHU1VUg2WkpNVVpvOXFlREZHM20zZlRtMzdK?=
 =?utf-8?B?RGgwWk9kZkswK3Q2UHgxZlkrbzB1bFBBN3FFN1lJVTBQekk3S0F6bGliL1Y5?=
 =?utf-8?B?aVZON0liZ0lhVlJwaW1sL01OeHlFdDdVOHFmYXBGaGxhYWo2TG1LSHZ0VTlF?=
 =?utf-8?B?a2c4c0JndVlyTkE1TU9McUliQmtGOHVsNWxQajB0VEJMRkpsOVFpSkFkRDJy?=
 =?utf-8?B?c2dGSXk3cit3V1p6ZXRGWFl5VU4vcHY4L2Y4S1ZFSS9YZDBUa3RSWjNwN2VI?=
 =?utf-8?B?ZGkwRE1DYVpaRDZmUGlOOVR5N09sRVgvN09tMjgwK2VvTnU5UHpiaVV0b01n?=
 =?utf-8?B?ZHF4OWJ6KzR6dTRBR1RUSEdUNFN4U0Z4Q3ZCUm1LZjIrMUs2eFg0WUhMSE1s?=
 =?utf-8?B?QkxNWHl2eFhJMlhQaU1sWXBJaXV1ZFltUlBqNGZqZHhpS2Jab3UxQ2ltMS90?=
 =?utf-8?B?UEtqckFqdjJGMmt2a3U3TG5ET1NlY29wcVRLVmJIYjdhUmNIN0JmVEhXeWRB?=
 =?utf-8?B?RnBNY0hON0RuamEycnRSTmdXR21CakxNeGZmaFQxUFhpM2YySm1pNXI4K1Rp?=
 =?utf-8?B?TzFqbUsrc1hKYkE2VUxrR2JCc0toY053dkZkamRXeGcrYmlQQmlJWm9RU3d4?=
 =?utf-8?B?OXE5TWdFa1htVkZRRnI4THVncmZqWTRDQnFuMExDRmtRNk83WXRmdkJNa2Rz?=
 =?utf-8?B?dys1REp4TWdjcHlSeWhIN00zK1lXMHBHZ20vL1JZMFpRSUp0TmVPSXdPa3Nr?=
 =?utf-8?B?enU4VGN2amluUTR4Z2ZOY0wrd01FYnYzZ3BEWEJBcVdWdjFqemR4a0hWNDB3?=
 =?utf-8?B?dit2aGg0VmF0Y3BhbStwZDA3UkNHTVYyZWtFbEdiVUcvRHJhZ1FOVWNiVkVl?=
 =?utf-8?B?dmdmUGpzd3dkdVQ3eXhmdGRxVzJLdG90a0pSbFlVMDlyZTUyZEZBa1pPOVps?=
 =?utf-8?B?Z0JrTE9mcXZ6cldwVXZQZlFFemJLNlBTbUpEaVJwZ0FZS25tMDQ5SnJDNFE1?=
 =?utf-8?B?ODZ5d2tkbG9wc2N6WFUvazFDdGtmSG5LNk82VzVZbmhVczlwcS9kcnRLOXhz?=
 =?utf-8?B?TFExbGZnS3g2R05Id0o0UzZoWkluRzB5Zk5YOXVRdUtrRG1wMkQ3ZXJJYmRi?=
 =?utf-8?B?WFM5ZnhmWjZaVmZoNmFjbk5TSUFnNHFOZW5QQ3NPWWVpcXZ0RmF3UnZjUXJt?=
 =?utf-8?B?WXQxTVJSOXJibXUzbkh6MmVKM0VpeUZ5S1NKVEVJUjFOWDhnYzZzR3dXRmc0?=
 =?utf-8?B?R1JaUXZyMmpoTVE5ck9pNHRZdktCL2dTKzJyZmRFK1IwRXAwellhSlEzaC9I?=
 =?utf-8?Q?aTTSxiSrLrgcGi3Aad?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bd20d00-0df4-41b9-dac1-08df5452f90c
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:12:23.3872
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fKM7OI3ChqtDtnRQ3/H0yBPknigl+1Q5dvnqnbPrC2bbpwKntN0v/5hx7iQbYo6UOW7NeRZFLizfVdYxryHiXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR03MB8305
X-purgate-ID: tlsNG-c1860d/1796641950-D735D87B-532812CC/0/0
X-purgate-type: clean
X-purgate-size: 1392
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aW5pdF90ZWVfc2Vjb25kYXJ5KCkgd2FzIG1hcmtlZCBfX2luaXQgYW5kIGZyZWVkIGFmdGVyIGJv
b3QuIENhbGxpbmcgaXQNCmZyb20gdGhlIENQVSBob3RwbHVnL3Jlc3VtZSBwYXRoIHRoZW4gZXhl
Y3V0ZWQgZGlzY2FyZGVkIGNvZGUsIHdoaWNoDQpjb3VsZCBjcmFzaCBYZW4uIERyb3AgX19pbml0
IHNvIHRoZSBURUUgbWVkaWF0b3Igc2Vjb25kYXJ5IGluaXQgY2FuIHJ1bg0Kc2FmZWx5IG9uIGhv
dHBsdWdnZWQgYW5kIHJlc3VtZWQgQ1BVcy4NCg0KU2lnbmVkLW9mZi1ieTogTXlrb2xhIEt2YWNo
IDxteWtvbGFfa3ZhY2hAZXBhbS5jb20+DQpSZXZpZXdlZC1ieTogTHVjYSBGYW5jZWxsdSA8bHVj
YS5mYW5jZWxsdUBhcm0uY29tPg0KUmV2aWV3ZWQtYnk6IEJlcnRyYW5kIE1hcnF1aXMgPGJlcnRy
YW5kLm1hcnF1aXNAYXJtLmNvbT4NClJldmlld2VkLWJ5OiBWb2xvZHlteXIgQmFiY2h1ayA8dm9s
b2R5bXlyX2JhYmNodWtAZXBhbS5jb20+DQotLS0NCiB4ZW4vYXJjaC9hcm0vdGVlL3RlZS5jIHwg
MiArLQ0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQ0KDQpk
aWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3RlZS90ZWUuYyBiL3hlbi9hcmNoL2FybS90ZWUvdGVl
LmMNCmluZGV4IDg1MDE0NDNjOGUuLjAwZTU2MWZjNzggMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9h
cm0vdGVlL3RlZS5jDQorKysgYi94ZW4vYXJjaC9hcm0vdGVlL3RlZS5jDQpAQCAtMTI4LDcgKzEy
OCw3IEBAIHN0YXRpYyBpbnQgX19pbml0IHRlZV9pbml0KHZvaWQpDQogDQogcHJlc21wX2luaXRj
YWxsKHRlZV9pbml0KTsNCiANCi12b2lkIF9faW5pdCBpbml0X3RlZV9zZWNvbmRhcnkodm9pZCkN
Cit2b2lkIGluaXRfdGVlX3NlY29uZGFyeSh2b2lkKQ0KIHsNCiAgICAgaWYgKCBjdXJfbWVkaWF0
b3IgJiYgY3VyX21lZGlhdG9yLT5vcHMtPmluaXRfc2Vjb25kYXJ5ICkNCiAgICAgICAgIGN1cl9t
ZWRpYXRvci0+b3BzLT5pbml0X3NlY29uZGFyeSgpOw0KLS0gDQoyLjUzLjANCg==

