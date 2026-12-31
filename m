Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE50606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=X7/zBotp
Received: from list by lists.xenproject.org with outflank-mailman.1553187.1724678 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj7ay-00011E-VK; Thu, 31 Dec 2026 04:16:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553187.1724678; Thu, 31 Dec 2026 04:16:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj7ay-000117-Rz; Thu, 31 Dec 2026 04:16:56 +0000
Received: by outflank-mailman (input) for mailman id 1553187;
 Thu, 31 Dec 2026 04:16:55 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xj7av-000111-Jp
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 04:16:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj7at-004jBs-U1
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 05:16:51 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35d714-e002-0a2a0a5209dd-0a2a4509bab0-12
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 05:16:51 +0100
Received: from [52.101.229.108]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35d72f-be1a-0a2a45090019-3465e56c409b-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 05:16:50 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB821475.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:507::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 04:16:45 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 04:16:45 +0000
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
 b=JVAomeb/eh4Qb60EcOz82K7LL5CCgoSyccilxT7fzQzO0gtVHbW+T6FfCI4WCDAAZYs6hB6WB58VHAdAjTlvnYmF7yBMC9LyxzvNbX+nV8dCw3g7KZ6202h3x37BGgcG93GurSLZQWDINV6lBhmUMtpbjcYhxRvI1i8I9N3EWReib+nD66ryFpxgH6VaD1fG7ON525nFaVh+qB8NE761Hb+/arqPJfzVFRarC8N1EYiVV1KgHYkDKGSDSxnV/NehN8aVWEG9MOgC3yVBi+xla4DDo8rlIkQ9H4OZvHnbjVOYZJieMr3Ro/VeASsnghg1okqBr8/452FNELqJuSm3rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JmdVyzpPIRUoxfNrtlAeLnq+TjAFyUXsS7R7CduGkQU=;
 b=bRUItbzl4rOOVPU874b70h4C5I5c+iSPe88GQtZbO6u+PYhw57JEzt3btQm5Pcm8o9xk19shn1fXOqQofNxX54NuG7WdqfJj0LDWVaybQmY+Oq2BaFyHIAn6h1W9ftbLd/7KTDiDZ4BdevgiuO1R7mucm53h+a5nWYTizQefCzY0nF03uzDCTtaPmRjmk1RzlWAdE38fcgC4pwrs5Tash0uNG9YYOd1R1GAVRJIHiSS+oCBCg9qRFHC4rPPD1XaP1Z4ufzHfL/wGF23v3N+AK6xedMh+BHWAvTrzDGe89tklSmaVddjnEr8TdNtEssZuUHXX0E/LRe2R41qbay1Amg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JmdVyzpPIRUoxfNrtlAeLnq+TjAFyUXsS7R7CduGkQU=;
 b=X7/zBotpfJYPUiDO9SFs7alzdvpU1f+v+bOfHPxAkJAo1QV09YXNUXWzUFfYejfkU8+1GSkuMbzWa48GZic91UKsEbvDxEXhscAeF9wLlHjDvKDm49D4EOYqHue25uL2q8L00HqIe/EyIBhQhVZBCNrzILnjEbQY31BpGwIJtBo=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 11/30] xen/arm: acpi: Apply SRAT memory affinity
 information to membanks
Thread-Topic: [PATCH v4 11/30] xen/arm: acpi: Apply SRAT memory affinity
 information to membanks
Thread-Index: AQHdkT16Bn98JvJ/C0OVKP4Qcj8/o7dq4cyAgAup+zA=
Date: Thu, 31 Dec 2026 04:16:45 +0000
Message-ID:
 <OS9P286MB722269E185AE23A7245057E2822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-12-taka@valinux.co.jp>
 <5f872816-4ce8-4954-9d8c-0a137b5f15ad@aol.com>
In-Reply-To: <5f872816-4ce8-4954-9d8c-0a137b5f15ad@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS9P286MB821475:EE_
x-ms-office365-filtering-correlation-id: 75d38cd8-59eb-41d2-ac44-08df66f4e1ae
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|7416014|366016|261223233116899003|1800799024|22082099003|18002099003|10067099003|38070700021|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|261028144727099003|6133799003|5023799004|4143699003|56012099006;
x-microsoft-antispam-message-info:
 +9uDOVvHKjIimcUGnR06QyA3Uwchw61U45Nf7EFOfbcBaIJKxA8m1/AuA9kR/EIxZrhtVeEGDeyEJ16fnN5HIr0v88L2fJ3tI4j0kSvlioMRaWVJoNmiykpzXDhxt9J52KJFU/Ey0W6WReWJtDJfb3XERyKoamDMPKzY2VwPovrWA4wJzWVOETyDhVn8Yemw5Oi6XeffbUdBiiTsMHT93ZuJqNykcN80z/crk6+bxFQL/UTiycNXgr8a+DI/cBsisb5Q1xGgmKLfzaPTWnvGGmMkXmUYjyeDgBgPRpqo2/hTbgRVx+JiB67uaxNsGOPZeau2OYnWWKveRGoFySm12JG59jd9clbPx3VrztCGxZs65Eg+Os15Y65vjjwOlWQhi3mWtyMLOMkPu1R151Z7etTBmlxmBpAQVbjJkqDLMYQh4g96zkqXS3rLFcmJlqbmY9QhdjdKoaKgWc/kVKc4V3ckgclbqEULBzch7zuc+QIYZVsHrDMrzU8m8Sk+pBNw3xJCBczYLr34InDj6GUb+YlXWQPUb8iODQqGa7WKRPFs4P5oVP3FGjmJPTtuClD+FSLsxH7a3m+uaiMC8rATckR1fPD69PzU0ouKwTpVR31BNULgvqEynh/0EskPCHcrmb+HkM/GKWnxMvZ+I/+30hvJV0qjdtOScs+McC+/+RoeFMbUlKCQcXCHHVb684bKcySAqbO21Nf1wfCnsfNPkAJMvm2mWcBPpP+s7F2Vo7U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(261223233116899003)(1800799024)(22082099003)(18002099003)(10067099003)(38070700021)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(5023799004)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WVM4SVkrdHQrTUYzOXkxS2RxZkFsL0lXTk9OdVlVWVNSazhodU1sOGZUdEE4?=
 =?utf-8?B?a21wMWZ2M1NXRGNmZEEwVHVOKzlLdW1YdkI5eXdienFESTJFZzkvSXZ1a2hB?=
 =?utf-8?B?Y1lzaGZCZWdPajh1ZUxzbXJSN1hxYTJjU1VkbmI0WU5jZjdnWlVraDFDZ1dZ?=
 =?utf-8?B?bXBrUmtreDVNVEt5SXlWSHg5NHk4ME84SHBkaVFIUGgxc0NCQWV4aXF2bGsy?=
 =?utf-8?B?dCt0VjZON0xjblUwb05MVS9weWtNZGFHSkZRRjV0Q0pheUJGbXI4TFBHTFJ5?=
 =?utf-8?B?dE00Y0NwZmJaMzJ0MUd0bGZXeko0QUM3cHcrbzJDNTVmZzBHMmRyWnBrdC9x?=
 =?utf-8?B?UFA4R3JOVEQvVDFGcTlXWlV3OXBkV2dMNU9wSjIzZVpJMVJvVTNXUi9LNTFo?=
 =?utf-8?B?TjgrbUlhRkZwZ09Fdkl5ZHFsOHJRcVpwc0RvQVJiL1lSY0dQTHZDZTN6Lzcz?=
 =?utf-8?B?WDcrenNxcVkrVnpoWVpRdlZ5Y1FTd3hXVzJnQTl1dzhIOGc3VXkwYnlMWmJz?=
 =?utf-8?B?OEE3d3dJVDU2V3lUNzBWNXBHK25xR1dRQmx3T25neEJHK0hweHFwcFo4RTJS?=
 =?utf-8?B?dlBaRzlCbHN5L2xQRFYwU0IyWXB3Q1VDOHgxR0l6OVZ4VlNadml3VTNCMld1?=
 =?utf-8?B?R1Y2TEpOdmNVV29kNldNWXNHZFNVRUg2bkt5S0U5cFgvY3JSTWZWWnZsN0Qr?=
 =?utf-8?B?WUh2ejlVNGVaUlZ5Z1d1aVBMQ3E4U0o3Zk5lazdrZDBhZlQ1SGlkRUNhNWl5?=
 =?utf-8?B?UlUzRHgxWmhCZ3dmd2NPNEtJZW9xb2h0bFg3bTl3eTlDZTNZT2xjUDlzQ0Q2?=
 =?utf-8?B?VDl3VXFsVjlsWGpiaG1ZeXZXcko1OW51NTUyTGRNWWNuS1VwT1VzeUdDZW5h?=
 =?utf-8?B?NVBWa1Qyc0Nzem1OMnJicisvQ1FUcVZ1bkRMaTFaMzIyTUxBc1JQOVNmSmJC?=
 =?utf-8?B?bWI2SjBzQ3ArdHNUTThDa2I3aHdJVUdMOXZoRU9ydWx3eTFoR0tsdkxOQ1c2?=
 =?utf-8?B?V01WZzVRL0xReW56cy9hRUlzVVhPT1lLTjQxekpoOU9rVE10NS9ZUi9vRkRU?=
 =?utf-8?B?eHVpdjRnWk1RNEJVdXpRdUJVemxLOEMyYWZSZ1d1MUpCZHZ4VDlUY1hRN0lp?=
 =?utf-8?B?UW9pV291aXlJTWZxbUJEVmQzdExlcTVLMTJnRnN3aXVWdkE5WFRTUWJ6c25r?=
 =?utf-8?B?TmRPQ0ZNaTd4OFFxUWtLUmJDZ25LNUk2Mmd2OUhTSTY2K1M3WnNKNGh6SzRN?=
 =?utf-8?B?VjBZbys1RTkyRkQ4dFVBb3B0Z3hYZGZBUmtLNGVNSElsZW1PamVWYVRKMTRv?=
 =?utf-8?B?cHphTnRONW9PTzEvTmpMMHhsOWdLamF1d1hmaUJaOWI4UlRyMFJEQkJ4aWRU?=
 =?utf-8?B?eEx3RnBiSUZHK0hlYkhOdVAveVBpR2ZrU0pIN0ZHQ3RKdHpzMXZ3SzBIUit5?=
 =?utf-8?B?SnlyZHhqSE85RUhoWlAzQUpJUytmRWtYaDU4Z2ZYT0xELytyU21hTUxGQ05R?=
 =?utf-8?B?NzJWZVJiZnhRSzNGYmoyRmZMMnhmR25YS3Y3MjZVUVJBWU9jZDQ4WVg0Ry9O?=
 =?utf-8?B?ZGpMdVc5MDgzT3BzYm5FY1hMaVNLeFpaUWNxdU5zL0x3S1V0VzBJY3U0Vldw?=
 =?utf-8?B?YU1ReVl5NVEvOCtGV1l3cVYreDdnbmx6NXF1ZElyNSthcVpXTFpqTXh0ajV3?=
 =?utf-8?B?LzU4a09RODRYM3A1Y2VHZFUzN1pseHhnYjZiM1FzLzhxZnFuZFIwRFh0cDBP?=
 =?utf-8?B?a2g3Q050dGVGdEdIYlpFcEJkTWdKaFU1QW9ZRkx0MmVGZFZjZTRxWFNSN1lo?=
 =?utf-8?B?aHFmVmErK3JPS3pITmtLOG8xYmxOZ0c4ZHlWQ0F6UG9UcmdzSUFnai9MTTlQ?=
 =?utf-8?B?bTFCNU5UcnBONVdJTEpncXZYdEw3eU1Xd2hBREVmZFdrczE4a0NIQk1hT2pn?=
 =?utf-8?B?Tm13UWJoTzMrS241eThrdDhYK2xpak0xZnU2VUw1L09zVjQ3NEVpb1dSejZH?=
 =?utf-8?B?aVlnWWE0aS9NQlVENE5oMXJQdWFPWkhFaDgwR09DZXMvZ0xZd29pLzBHZmRh?=
 =?utf-8?B?NkZ0eVVERGt1V1Y2OC9rMTVCL1BTVzhLcUxqUW1FVVJLWTY0V1B1QUVkTWFS?=
 =?utf-8?B?V05FQzRodHh0SEpsanVjbU9wcHpNc0pFcjVGYkhnckM5Ump5Z0txZTZOK0kx?=
 =?utf-8?B?V0dleTlUSG5WaE9BYk1zMXQ3VGpiTnRCNmxhOTdldkVnQTFhRm81YmdqOTJo?=
 =?utf-8?B?ZDE2WVh0b3prTFR2dU5XNkFuMDdSOFJlazgxV1N1WXJ4eFFyWXl6aDZKUFdU?=
 =?utf-8?Q?w3XSX57LUusFr64EXY?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 75d38cd8-59eb-41d2-ac44-08df66f4e1ae
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 04:16:45.3719
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MdJVKULwHI/kbJhfMF6NYxK3JKcFgXfE9sLEqdJMqkbNdcDSt9LIECppLKOxpLaiUeCKyX0GF3EZuoPcDd/2tA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB821475
X-purgate-ID: tlsNG-bad1c0/1798690611-3A2C4034-5A5B1FF1/0/0
X-purgate-type: clean
X-purgate-size: 5092
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+ID4gICNpbmNsdWRlIDx4ZW4vYm9vdGluZm8uaD4NCj4gPiAtI2luY2x1ZGUg
PHhlbi9kdC1udW1hLmg+DQo+ID4gICNpbmNsdWRlIDx4ZW4vaW5pdC5oPg0KPiA+ICAjaW5jbHVk
ZSA8eGVuL251bWEuaD4NCj4gPg0KPiA+IEBAIC0xMywxMSArMTIsNiBAQCBib29sIGFyY2hfbnVt
YV9kaXNhYmxlZCh2b2lkKQ0KPiA+ICAgICAgcmV0dXJuIGZhbHNlOw0KPiA+ICB9DQo+ID4NCj4g
PiAtdW5zaWduZWQgaW50IG51bWFfbm9kZV90b19hcmNoX25pZChub2RlaWRfdCBuKQ0KPiA+IC17
DQo+ID4gLSAgICByZXR1cm4gbnVtYV9ub2RlX3RvX2R0X25pZChuKTsNCj4gPiAtfQ0KPiANCj4g
SGVyZSB0aGUgYXJjaCBpbmZpeCB3YXMgd2FycmFudGVkLCBidXQgLi4uDQo+IA0KPiA+IC0tLSBh
L3hlbi9jb21tb24vZ2VuLW51bWEuYw0KPiA+ICsrKyBiL3hlbi9jb21tb24vZ2VuLW51bWEuYw0K
PiA+IEBAIC02NCwzICs2NCw4IEBAIHZvaWQgX19pbml0IG51bWFfZGlzdGFuY2VfdGFibGVfaW5p
dCh2b2lkKQ0KPiA+ICAgICAgZWxzZQ0KPiA+ICAgICAgICAgIDsgLyogVE9ETzogSW5pdGlhbGl6
ZSB0aGUgZGlzdGFuY2UtbWFwIHRhYmxlIHdpdGggQUNQSSBTTElUICovDQo+ID4gIH0NCj4gPiAr
DQo+ID4gK3Vuc2lnbmVkIGludCBudW1hX25vZGVfdG9fYXJjaF9uaWQobm9kZWlkX3QgbikNCj4g
PiArew0KPiA+ICsgICAgcmV0dXJuIGFjcGlfZGlzYWJsZWQgPyBudW1hX25vZGVfdG9fZHRfbmlk
KG4pIDogbnVtYV9ub2RlX3RvX3B4bShuKTsNCj4gPiArfQ0KPiANCj4gLi4uIEkgZGluJ3Qgc2Vl
IHdoeSBpbiAiZ2VuZXJpYyIgY29kZSBpdCB3b3VsZCBiZS4NCg0KTXkgaW50ZW50IHdhcyB0byBz
aGFyZSB0aGlzIGhlbHBlciBhY3Jvc3MgQXJtLCBSSVNDLVYgYW5kIFBQQy4NCkJ1dCBJIHdpbGwg
bW92ZSBpdCBiYWNrIHRvIGFyY2gvYXJtL251bWEuYy4NCg0KPiA+ICtzdGF0aWMgc3RydWN0IHB4
bTJub2RlIF9fcmVhZF9tb3N0bHkgcHhtMm5vZGVbTUFYX05VTU5PREVTXSA9DQo+ID4gKyAgICB7
IFswIC4uLiBNQVhfTlVNTk9ERVMgLSAxXSA9IHsgLm5vZGUgPSBOVU1BX05PX05PREUgfSB9Ow0K
PiANCj4gVGhpcyBpcyB3cml0dGVuIHNvbGVseSBpbiBzZXR1cF9ub2RlKCksIHdoaWNoIGlzIF9f
aW5pdC4gSGVuY2UgdGhpcyBhcnJheQ0KPiBjYW4gYmUgX19yb19hZnRlcl9pbml0Lg0KDQpPa2F5
Lg0KDQo+ID4gK3N0YXRpYyBpbmxpbmUgYm9vbCBub2RlX2ZvdW5kKHVuc2lnbmVkIGludCBpZHgs
IHVpbnQzMl90IHB4bSkNCj4gDQo+IE5vIGlubGluZSBwbGVhc2UgZm9yIHN0YXRpYyBoZWxwZXJz
IGluIC5jIGZpbGVzLg0KDQpPa2F5Lg0KDQo+ID4gK3VpbnQzMl90IG51bWFfbm9kZV90b19weG0o
bm9kZWlkX3QgbikNCj4gDQo+IEknbSBub3QgY29udmluY2VkIHRoZSB1c2Ugb2YgYSBmaXhlZC13
aWR0aCB0eXBlIGhlcmUgYW5kIC4uLg0KDQpPa2F5Lg0KDQo+ID4gK3sNCj4gPiArICAgIHVuc2ln
bmVkIGludCBpOw0KPiA+ICsNCj4gPiArICAgIGlmICggKG4gPCBBUlJBWV9TSVpFKHB4bTJub2Rl
KSkgJiYgKHB4bTJub2RlW25dLm5vZGUgPT0gbikgKQ0KPiA+ICsgICAgICAgIHJldHVybiBweG0y
bm9kZVtuXS5weG07DQo+ID4gKyAgICBmb3IgKCBpID0gMDsgaSA8IEFSUkFZX1NJWkUocHhtMm5v
ZGUpOyBpKysgKQ0KPiA+ICsgICAgICAgIGlmICggcHhtMm5vZGVbaV0ubm9kZSA9PSBuICkNCj4g
PiArICAgICAgICAgICAgcmV0dXJuIHB4bTJub2RlW2ldLnB4bTsNCj4gPiArICAgIHJldHVybiAw
Ow0KPiA+ICt9DQo+ID4gKw0KPiA+ICtub2RlaWRfdCBweG1fdG9fbm9kZSh1aW50MzJfdCBweG0p
DQo+IA0KPiAuLi4gaGVyZSAoYW5kIGFnYWluIGZ1cnRoZXIgZG93bikgaXMgaW4gbGluZSB3aXRo
IC4vQ09ESU5HX1NUWUxFLg0KDQpPa2F5Lg0KDQo+ID4gK3sNCj4gPiArICAgIHVuc2lnbmVkIGlu
dCBpOw0KPiA+ICsNCj4gPiArICAgIGlmICggKHB4bSA8IEFSUkFZX1NJWkUocHhtMm5vZGUpKSAm
JiBub2RlX2ZvdW5kKHB4bSwgcHhtKSApDQo+ID4gKyAgICAgICAgcmV0dXJuIHB4bTJub2RlW3B4
bV0ubm9kZTsNCj4gPiArDQo+ID4gKyAgICBmb3IgKCBpID0gMDsgaSA8IEFSUkFZX1NJWkUocHht
Mm5vZGUpOyBpKysgKQ0KPiA+ICsgICAgICAgIGlmICggbm9kZV9mb3VuZChpLCBweG0pICkNCj4g
PiArICAgICAgICAgICAgcmV0dXJuIHB4bTJub2RlW2ldLm5vZGU7DQo+ID4gKw0KPiA+ICsgICAg
cmV0dXJuIE5VTUFfTk9fTk9ERTsNCj4gPiArfQ0KPiANCj4gQ2FuIHRoZXNlIHR3byBmdW5jdGlv
bnMgcGxlYXNlIGJlIG1vcmUgc2ltaWxhciB3aXRoIG9uZSBhbm90aGVyLCBib3RoDQo+IHN0eWxl
LSBhbmQgbmFtaW5nLSB3aXNlIChzdWNoIHRoYXQgaXQgdGhlbiBhcHBhcmVudCB0aGF0IHRoZXkn
cmUgc2libGluZ3MpPw0KDQpPa2F5LiBJIHdpbGwgcmVuYW1lIG51bWFfbm9kZV90b19weG0oKSB0
byBub2RlX3RvX3B4bSgpLg0KDQo+ID4gK3N0YXRpYyBpbnQgX19pbml0IG1lbWJhbmtfYXNzaWdu
X251bWFfbm9kZShzdHJ1Y3QgbWVtYmFua3MgKm1lbSwNCj4gDQo+IG1lbWJhbmtzIGFyZW4ndCBh
ICJnZW5lcmljIiBjb25jZXB0LCBJJ20gYWZyYWlkLg0KDQptZW1iYW5rcyBpcyB1c2VkIGJ5IEFy
bSBhbmQgUklTQy1WIGFuZCBjYW4gYmUgdXNlZCBieSBQUEMgYXMgd2VsbC4NClNpbmNlIHRoZXJl
IGlzIG5vdGhpbmcgc3BlY2lmaWMgdG8gYSBwYXJ0aWN1bGFyIENQVSBhcmNoaXRlY3R1cmUgaW4g
aXQsDQppdCBmZWVscyBnZW5lcmljIHRvIG1lLg0KDQo+ID4gQEAgLTIwLDExICsyMDgsMTUgQEAg
dm9pZCBfX2luaXQgYWNwaV9udW1hX2FyY2hfZml4dXAodm9pZCkge30NCj4gPiAgdm9pZCBfX2lu
aXQNCj4gPiAgYWNwaV9udW1hX3Byb2Nlc3Nvcl9hZmZpbml0eV9pbml0KGNvbnN0IHN0cnVjdCBh
Y3BpX3NyYXRfY3B1X2FmZmluaXR5ICpwYSkNCj4gPiAgew0KPiA+ICsgICAgcHJpbnRrKFhFTkxP
R19XQVJOSU5HDQo+ID4gKyAgICAgICAgICAgIlRoaXMgYXJjaGl0ZWN0dXJlIGRvZXNuJ3QgaGF2
ZSBQcm9jZXNzb3IgTG9jYWwgQVBJQy9TQVBJQyBhZmZpbml0eSIpOw0KPiA+ICB9DQo+ID4NCj4g
PiAgdm9pZCBfX2luaXQNCj4gPiAgYWNwaV9udW1hX3gyYXBpY19hZmZpbml0eV9pbml0KGNvbnN0
IHN0cnVjdCBhY3BpX3NyYXRfeDJhcGljX2NwdV9hZmZpbml0eSAqcGEpDQo+ID4gIHsNCj4gPiAr
ICAgIHByaW50ayhYRU5MT0dfV0FSTklORw0KPiA+ICsgICAgICAgICAgICJUaGlzIGFyY2hpdGVj
dHVyZSBkb2Vzbid0IGhhdmUgUHJvY2Vzc29yIExvY2FsIHgyQVBJQyBhZmZpbml0eSIpOw0KPiA+
ICB9DQo+IA0KPiBIb3cgZG8geW91IGtub3cgdGhlIGFyY2hpdGVjdHVyZSBoYXMgbm8gQVBJQyBv
ZiBhbnkgb2YgdGhlIHBvc3NpYmxlIHZhcmlhbnRzPw0KPiAoQXMgaW5kaWNhdGVkIGJlZm9yZSwg
SSdtIGNvbmNlcm5lZCBvZiBzb21ldGhpbmcgY2FsbGVkICJnZW5lcmljIiBoYXZpbmcNCj4gYXJj
aGl0ZWN0dXJlIHNwZWNpZmljcyByaWdodCBmcm9tIHRoZSBzdGFydC4pDQoNClRydWUsIHN5c3Rl
bXMgd2l0aCBBUElDLWRlcml2ZWQgaW50ZXJydXB0IGNvbnRyb2xsZXJzIGNvdWxkIHN0aWxsIGFw
cGVhcg0KaW4gdGhlIGZ1dHVyZS4gU2hvdWxkIHdlIHJlZmFjdG9yIHRoZSBleGlzdGluZyBDT05G
SUdfQUNQSV9OVU1BDQpmcmFtZXdvcmsgYWZ0ZXIgYWxsPw0KDQpUaGFuayB5b3UsDQpIaXJva2F6
dSBUYWthaGFzaGkuDQo=

