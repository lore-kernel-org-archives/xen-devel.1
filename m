Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE004606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 12:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=JLs9mRmY
Received: from list by lists.xenproject.org with outflank-mailman.1553569.1724859 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjF9O-0006fX-Tz; Thu, 31 Dec 2026 12:20:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553569.1724859; Thu, 31 Dec 2026 12:20:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjF9O-0006fQ-RM; Thu, 31 Dec 2026 12:20:58 +0000
Received: by outflank-mailman (input) for mailman id 1553569;
 Thu, 31 Dec 2026 12:20:58 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xjF9N-0006fK-Rg
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 12:20:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjF9N-009UHx-8K
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 13:20:57 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b364883-2eae-0a2a0a5409dd-0a2a450ab154-26
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 13:20:56 +0100
Received: from [52.101.229.111]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b3648a6-f2d2-0a2a450a0019-3465e56fa0be-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 13:20:56 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY4P286MB091337.JPNP286.PROD.OUTLOOK.COM (2603:1096:403:708::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 12:20:45 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 12:20:45 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kiekXj8Tx5K8I+W1fVtBVnqGWqkwO1jKa+7jKMVW8JwCRuV3NsDdXlfuj+nRxdC66lfuYii7ZW0i1Irir6k1TDAUZ1NEgskLGyqTuacBoPVwyuQEZF1U+xivVz35WkBsOaNLkKVH2QU1Il9s8RkESaC7X0PDV760U7XiNMvMMxPn77TIvTBXNw6JsQLeDlkeLAtkaGFZA9HMwMQ74gyNR0jMRKg39GvhG4YH72OqKBvAO1kwsIWu4VI5/8XLPwrf5L/7AxMavpgS6BJT5BblAbEDATlOiD/2X4KsJmiu2w8T5YVrk5CAJ5TZ47Uvd980NK2WxJ5S3ZzfNnkb/xTJww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6YnSAzI/jplklheU2OICqxGBHgz3k2jbq2TJaA2Am30=;
 b=Z4qg2PcUBhLeoMgkfW4VDconbno2ck2xJQUFTDcZHggmTTBHhT1CWR1eAfo0BUfD+BEolXaPAshagHUxy84A9hZ6KyBsxByQs3wVLpQW/PkjBBBPkY0iNXTVSS3UK/Kvq4O2MBYp5u3mWohEha2/UAu1u6PVR/6t18CcpT/laVpoSYYlL0ytT7YgicpBPpe9sKBsSPQbeqih5E1e0VRMCO209wBD06JBJo/Ykt9vcY+E4smF6rHW/RKK0UVECyGvdjPc/blBTeDgsOu6lA0TS/9gi3NtNNbG/Mqb5IXsOKsD51bMKpE8JmmZw9VMVNM6dim5NqXTN9Hon3tJuvegHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6YnSAzI/jplklheU2OICqxGBHgz3k2jbq2TJaA2Am30=;
 b=JLs9mRmYBjebTMqmoS9J/w7t7JAjzNVnq1DWJY7RxQgBFGyX2Kh5LzjxvxMMwI4InTQCWmJMt8WGNCin07Qndy9q6MYSuospQCavyLOJEBG88PFQ0Iu7pvlhGMjbMJ8+PPp+zcHGcjx0tGAPl2u2c4A5fgZlHPRSwXkn1O/DVBg=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
Thread-Topic: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
Thread-Index: AQHdkT15CRb7nXQkaEiA5rse1EuNdLdq3SKAgAud11CAAExxAIAAV8/A
Date: Thu, 31 Dec 2026 12:20:45 +0000
Message-ID:
 <OS9P286MB72228B16C6BF7E046A564022822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-11-taka@valinux.co.jp>
 <83a433a1-eaa5-4d51-8690-218c92a27fb6@aol.com>
 <OS9P286MB722250889217E42FE0E4D544822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
 <cb4a4755-5539-492e-875b-d78723b6c5e3@aol.com>
In-Reply-To: <cb4a4755-5539-492e-875b-d78723b6c5e3@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY4P286MB091337:EE_
x-ms-office365-filtering-correlation-id: d33f92aa-68f4-497b-72b7-08df67387ec2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|261223233116899003|56012099006|4143699003|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 WHwiisuU05XtE0CQFnGUO5E6xLOAe4jBgepqZd/vQg6yHouDkLxcsDF3SF/MzeyFt07vvIg9hibMR89bQHepMFFK8u4d7cWLZ2NOi7ZiV8umZhujCKT5CXPErPREHN/95XR48eA5osH3TamcxwRHmMSUXXh30eE5evQpZLLPJ7hjKgAMGt1jQIIuu5BP+2yC5MgBaIJ8MvNrUUVRqbKA0tujqe5Htw6fCtjy5msXd8rcvWTRiI5htKYGj3kK5T/yYonfBMplnHRuqDbxehP+HhVMWBDeSNpvM2banZYOyEZTujSuph7fGXnKs4+cRVdSKwtdk9gh7XW7KmYL3j+Mi7DmB54OmG8nYi9WtkbquGw6AhluCILT9nY5Za0ePtN5qa1tZEQuUBINn/o8PbS9EXoUGEEHjRUanTpuqzJhqCmjPXVnD1EXyzFgYE+XJ227ypLoG/bOd9hB7FPVgbl298RmhLnsgvwKKtW/3Hg9bnCKpzxY/rE5ezL3CzxM756xd7x/FI36OqiyTqvKiRkcSSfvNqyqj7otQ+bbOP+0E0/VGidPsg/jxlltqLttdWvCGnODsWTtXN2fcNCEBPs4siNM6XwNLZlwlVs2bb/M4gesMKPQZBK07iP8EuIP0stjkOCd8A55cROuB5ryM5Dyj1bkAZzssgv1NpgKiApqD5qdYXutB9XebaYqYzH53tG/oC4KOAN3KGmyMuDookwW9JimXrqo1erdrtkhbXuh/FM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(261223233116899003)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TWVRcDlVUnd5enJBWDZzWUg4ZDNRMWFuU3h3WTRBcDRwVnFrYWd2UTZSU2hs?=
 =?utf-8?B?YmxuWXFYaVJhL1RzYVZuZDlSUnhJMlVWWkJrZzROVVcwdlBDQkdZd0Qwam5H?=
 =?utf-8?B?ZzdoMk1YZnhteXlkTmlzeHhwbTJzTHErdW9Qd2Zod1VEUFNsdHJ2bDlMSnR4?=
 =?utf-8?B?S0V1L0M5NnpGb2d4ZnN1eXA1U1ZzOWxONW5CTTVTd3IwQkVFL015QmJqZWZX?=
 =?utf-8?B?eHRmU2tiYkdxVk1KRzhMdERCUkp2WCsvYUVEdy9HUFZ0SFRNM2JYUnlZVzdC?=
 =?utf-8?B?dXJuaFkxU2NxVVdLcGI0MDMyUXpCVGtSekdyUlRZdGRYK05RVHY3OUk1eWV4?=
 =?utf-8?B?L3dLd1FDL3hwaElpMlZoeW14M0czcFRFV3FXRkJIOUw3SGxyTng0TEtUZmVZ?=
 =?utf-8?B?MmR3TitBd0x0a2NCOEtvVDc3a1dQek9mdjQ3MFJZK0NiWUZ3WGxsTEYzQ3RD?=
 =?utf-8?B?OWFvS2FGNzdFckd6VEkzRG9aV2kva3FpWUtibjlhQWVaZUVvTEY2bEsvWlBY?=
 =?utf-8?B?WjBHMVRvOTArY2VSYnFjckJQT1h4cDM1QTRXcTBXaSt6aWtLSTJzeUJQVUhr?=
 =?utf-8?B?ZDVPNHRUK1NBM3BPM0dDQ3p4dmFKc09XWUZqcHFoejNpa21JSFZucEVHbWRL?=
 =?utf-8?B?Y1FFU2NWNmRDdHlHMVJIREJsU1pVVzhuY1pUNlBwaEw2SVhWN0d2TVBMSVY4?=
 =?utf-8?B?bjV4N2F3bmdKU1Buc3A2eXJiRWU1ME9ORGYvWUpOZndWb0xvQVdoVFhmM0lq?=
 =?utf-8?B?OCt6MXV5ZnhRREJ3RXdDZHFmdUoxdlliRzIwYWw4cjJiSWlEZGlvem1DTXc5?=
 =?utf-8?B?dU4yRDh6RjRhRjh5RWtWUmNWMm01OEdaSzYxNUE0b3BNT3prS3lGTFlMb0V1?=
 =?utf-8?B?a3VOMTIwWld5RDZnKzVENVJtWTdLcW4vVXB3U0o2VHN1RmRWMGpJWEJnN1hy?=
 =?utf-8?B?aHRtL3J6UXNqMFRJY2VOYWtmZWozVnloV0l3cXpFaGNSUUJkLzRQRnlxMXlW?=
 =?utf-8?B?cS9iRmRGWW9FOWk1cUwyb09PU1pmd1FtbEdZbHkxTlplK0JlL1hRcUZYOC8w?=
 =?utf-8?B?M1RDWkN5S240NUVyS3pFZmQ0eEg0RlhqWlJCSE1tdDczdlBuSFBJMnRaZDRD?=
 =?utf-8?B?U0dIOE9UTlA2MGw5b3E2MUo5L0Zzak9TdTd0dTMxMDNIMXFyM1B2aGE0Ymt4?=
 =?utf-8?B?b1I3QXFFU09ld29xUkEvYzZ6bnFvVW92YnBDbHdJT0RDcURNQS90YTlpS3Zn?=
 =?utf-8?B?WGlzczZuS0VCQ3RKR0hZeURtVXFmeWQrd0V5Vk5vN3N3SjRtL1ZoVjduS3A3?=
 =?utf-8?B?MXc3WlZmdXZoU3hhcXFtSEQvN1FzNmh6ZnN0ODVGMndOSXhmcWZQZFg5dVo5?=
 =?utf-8?B?NGlQWWdaUFdVUVAxeTlrM2JSSi9LMHAyRjJPMmRiNnpnZzVxdkpPUVFlNk1S?=
 =?utf-8?B?TVBHZ1ZWRFlsVUQreitXYVY3UlpCL3lZV3RueXBCeHRtQWNIdFRCYVEvUkZ2?=
 =?utf-8?B?OGVrKzJvL1hrR3lxNU1VSWp5Y0dmZ1BaMEJzRjZzbGUzb2UwMXdKM2oybktM?=
 =?utf-8?B?OTJQUERFai9pa3J4NzkrVGtVQ1VWbkgzWlV4MUFJRHlua2JDQXNsazhONXJj?=
 =?utf-8?B?OThjRDFtK1VLRmp3c2hPaEFCRE9FeFRXdzhDTEI1dHJqQUJSZHpleG1hQlpS?=
 =?utf-8?B?c2xGRmt1NHBrT2JLNjBMTlZGV216NjVkam5ZRHp4bHZyMVhBYm4wVlpCOTk1?=
 =?utf-8?B?b1o5TXFUSDFkdEdJeGtmV2RwSEcxTTdFSUZaRUwwbVliTkxOTkpDbzd1UVhu?=
 =?utf-8?B?Z0h6dFFMbjVBZmlrVjRWMnhCcERpWmR4QW5ZcTVaUkhiVGRNQUU0WVRsY3l5?=
 =?utf-8?B?S2VYRjBjaDdqT1cvNExxRzJLamVSM0VtbHYzT3hmVGtaR0dEMXAvT3hqcllv?=
 =?utf-8?B?bWhLSUpxaDJwUlZFSHF3dHBKSVA5TnUvY1Q1NzNqa29NRGYyVEZXMjhCVTBj?=
 =?utf-8?B?dUJoR0dCNjBXeTlpN2Qrb0IwZ2FHUXBhSjIxMzRIc3FDTDVKaXBsSnVpZDFS?=
 =?utf-8?B?a0JHZ3hYbVdwTGZkUlNaQzZGakZDc3ZEd2lSVmx4MitCck9sSmphZHhFbVRY?=
 =?utf-8?B?aVJWYVJ4T3lMYXhMTUs5TlNlVGdkRXBjSXJDMWpIejJ0azNyLzlHMFZJYzdK?=
 =?utf-8?B?UWpYRkFlZTVpRnNHdHV3RG9wcG1TaldNQktIRkRXdnIxOENtWVo0MkZBdGNz?=
 =?utf-8?B?OGp1dSs2a2s5MWxIQktoRm9mRlpaUEgrYXJEWXQ4L0c4OEdaMUhCRzNEcm5D?=
 =?utf-8?Q?CAVe0iOG/+hNIiJUhb?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d33f92aa-68f4-497b-72b7-08df67387ec2
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 12:20:45.1846
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rVedZYD8x/WgBOqq3WrdXiopZAmRrwrRXUhNUp+XL5Xt7kJN/Mau0h8o70jvAMktP5KjdLmYR87J67yIb2CArw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB091337
X-purgate-ID: tlsNG-4011c0/1798719656-508CDCFC-21E8A6F2/0/0
X-purgate-type: clean
X-purgate-size: 2670
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+ID4+PiArdm9pZCBfX2luaXQNCj4gPj4+ICthY3BpX251bWFfbWVtb3J5X2Fm
ZmluaXR5X2luaXQoY29uc3Qgc3RydWN0IGFjcGlfc3JhdF9tZW1fYWZmaW5pdHkgKm1hKQ0KPiA+
Pj4gK3sNCj4gPj4+ICt9DQo+ID4+PiArDQo+ID4+PiArdm9pZCBfX2luaXQgYWNwaV9udW1hX2Fy
Y2hfZml4dXAodm9pZCkge30NCj4gPj4+ICsNCj4gPj4+ICt2b2lkIF9faW5pdA0KPiA+Pj4gK2Fj
cGlfbnVtYV9wcm9jZXNzb3JfYWZmaW5pdHlfaW5pdChjb25zdCBzdHJ1Y3QgYWNwaV9zcmF0X2Nw
dV9hZmZpbml0eSAqcGEpDQo+ID4+PiArew0KPiA+Pj4gK30NCj4gPj4NCj4gPj4gVGhlc2UgYXJl
IGFsbCBnZW5lcmljLCB5ZXMsIGJ1dCAuLi4NCj4gPj4NCj4gPj4+ICt2b2lkIF9faW5pdA0KPiA+
Pj4gK2FjcGlfbnVtYV94MmFwaWNfYWZmaW5pdHlfaW5pdChjb25zdCBzdHJ1Y3QgYWNwaV9zcmF0
X3gyYXBpY19jcHVfYWZmaW5pdHkgKnBhKQ0KPiA+Pj4gK3sNCj4gPj4+ICt9DQo+ID4+DQo+ID4+
IC4uLiB0aGlzIG9uZSdzIGNsZWFybHkgYW4geDg2LW9ubHkgb25lLg0KPiA+DQo+ID4gYWNwaV9u
dW1hX3Byb2Nlc3Nvcl9hZmZpbml0eV9pbml0IGlzIGFsc28geDg2IHNwZWNpZmljLg0KPiANCj4g
UmlnaHQsIHRoZSBuYW1lcyBzaW1wbHkgZG9uJ3QgbWFrZSB0aGlzIGNsZWFyLiBXaGVuIG1ha2lu
ZyB0aGlzDQo+IChvciBpdHMgdXNlKSBjb25kaXRpb25hbCAoc2VlIGJlbG93KSwgYSBicmllZiBj
b21tZW50IG1heSB3YW50IGFkZGluZywNCj4gdG8gaW5kaWNhdGUgdGhhdCB0aGUgb3Zlcmx5IGdl
bmVyaWMgbmFtaW5nIGlzIGFuIGFydGlmYWN0IChvZiBob3cgQUNQSQ0KPiBoYXMgZ3Jvd24pLg0K
DQpPay4NCg0KPiA+IEkgbm90aWNlZCB0aGF0IHRoZSBDT05GSUdfQUNQSV9OVU1BIGZyYW1ld29y
ayBoYXMgeDg2LXNwZWNpZmljIHBhcnRzLA0KPiA+IGJ1dCBmb3IgdGhpcyBzZXJpZXMgSSBhdm9p
ZGVkIG1vZGlmeWluZyB0aGUgZXhpc3RpbmcgZnJhbWV3b3JrLiBXb3VsZCBpdA0KPiA+IGJlIGJl
dHRlciB0byByZWZhY3RvciB0aGUgQ09ORklHX0FDUElfTlVNQSBmcmFtZXdvcmsgYXQgdGhpcyBw
b2ludCB0bw0KPiA+IG1vdmUgdGhlIHg4Ni1zcGVjaWZpYyBjb2RlIG91dCBvZiB0aGUgY29tbW9u
IGNvZGU/DQo+IEkgdGhpbmsgaXQgd2FudHMgdG8gYmUgcmF0aGVyIHRoZSBvdGhlciB3YXkgYXJv
dW5kLiBUaGUgbmV3IHNyYXQuYyB0aGF0DQo+IHlvdSBpbnRyb2R1Y2UgaGVyZSBzaG91bGRuJ3Qg
YmUgbmVlZGVkLiBXaGF0IHlvdSBuZWVkIHRvIGFkZCBwYXJzaW5nLQ0KPiB3aXNlIHdhbnRzIHRv
IGdvIGludG8gbnVtYS5jLCB3aXRoIGV4aXN0aW5nIHg4Ni1zcGVjaWZpYyBsb2dpYyBhcyB3ZWxs
IGFzDQo+IG5ldyBub24teDg2IGxvZ2ljIHN1aXRhYmx5IGNvbmRpdGlvbmFsaXplZC4gUHJlZmVy
YWJseSB3aXRob3V0IGEgbG90IG9mDQo+ICNpZmRlZi1hcnksIGJ1dCByYXRoZXIgd2l0aCBhcyBm
ZXcgYXMgcG9zc2libGUgSVNfRU5BQkxFRCgpIChwZXJoYXBzIGFsbA0KPiB0aGF0J3MgbmVlZGVk
IGlzIGhhdmluZyBzdWNoIGluIGFjcGlfbnVtYV9pbml0KCkuIEF0IGxlYXN0IGZyb20gYW4NCj4g
YWJzdHJhY3QgcG92IGFsbCBvZiB0aGF0IHNob3VsZCBjb250aW51ZSB0byBiZSB0aWVkIHRvIG9u
bHkgQUNQSV9OVU1BDQo+IChpLmUuIGFzIGZhciBhcyBkcml2ZXJzL2FjcGkvTWFrZWZpbGUgZ29l
cykuDQoNCk1lcmdpbmcgZHJpdmVycy9hY3BpL3NyYXQuYyBpbnRvIGRyaXZlcnMvYWNwaS9udW1h
LmMgd291bGQgcmVxdWlyZQ0KI2lmZGVmcyB0byBzZXBhcmF0ZSB0aGUgYXJjaGl0ZWN0dXJlcywg
c28gSSB3b3VsZCBsaWtlIHRvIGF2b2lkIHRoYXQgaWYNCnBvc3NpYmxlLiBJIHdpbGwgdGhpbmsg
YWJvdXQgYSBjbGVhbmVyIHdheSB0byB3cml0ZSBpdC4NCg0KVGhhbmsgeW91LA0KSGlyb2thenUg
VGFrYWhhc2hpLg0K

