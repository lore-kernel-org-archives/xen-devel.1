Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8565606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=fmTHYFsF
Received: from list by lists.xenproject.org with outflank-mailman.1513640.1705176 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZKHS-0002aE-9G; Fri, 04 Dec 2026 03:48:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513640.1705176; Fri, 04 Dec 2026 03:48:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZKHS-0002a7-5P; Fri, 04 Dec 2026 03:48:18 +0000
Received: by outflank-mailman (input) for mailman id 1513640;
 Fri, 04 Dec 2026 03:48:16 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xZKHP-0002a1-5X
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 03:48:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZKHO-005Vdg-Ik
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 04:48:14 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b1237d0-2eae-0a2a0a5409dd-0a2a4509bc28-16
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:48:13 +0100
Received: from [52.101.125.126]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b1237fa-be1a-0a2a45090019-34657d7ea926-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:48:12 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OSCP286MB5143.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:34b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 03:48:08 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 03:48:08 +0000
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
 b=YDGHWt9NAzmc89iyZsq48HZInwl1SMfMSKgQX9narmDFNnVOEWI4bA+ky38ngvbE4V3cxOR+MlwRvytqpgZY2CCMnauAE8Wt400NlZhwcLq/JtyFQr2McfbSkkq8xpMkxVCdhrymvZgXIYTy7FILm4gUEcgHZTRJp5q+ubp4EpEGGlf52txT5EEBjuynq5a4pUgk2a+YvWAlChngGDKfYKR5UUMXUfOOTFrC49ZKQtqHaJKBMjlSeG9iykx2/xttdvUCrY/d9Io1Q3KjlFOD0qL39Xt5i4CcDw77oFDAfJZ6yAbf6JdC2zijcmxMDD0cK0tJX61Bk+dDpBELNlALEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7CAHPAh2tTRMuiwkhZc0HCX4qjc/j99ZbItDWYF1pcc=;
 b=meg2KE1ELGqFkpNAPTHzTG+5HDuMttMBpTcZ7YZEi5tNtTyiozsZa5oa2uxp5y7s7WqijG/flxNom1hQE7/L0PFEmYW9j8MbfloOhXErgOzhRkZM+GxF/WEqgr4qCKipbOxqb9p111JlPQi4D8neaPrsFiLdUKglBKdKBEN8Clkx4/A6dNj8Mo8n/KcytifZGsrdLV4CHp2fBtsdnyyYqpaczvo4Ehl/lYe2ODVnpnuJSElkvo8po+Usl3oLI0E9yls1FCjeGdrECHyNUDsJ3PTFebzEWGr5mo5WxxxLxdmAsk840ha0PzkADiJQPStmnWvxwtmo5UbUhXFmaLmztQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7CAHPAh2tTRMuiwkhZc0HCX4qjc/j99ZbItDWYF1pcc=;
 b=fmTHYFsFQW/+cYPIbkGq58s3Rj+NCOaguXO81A9D8mIk8A3HkISn2t4i60GjfyxqI+Q2Tbay9JwHM3FhpWT6fCHhJDtabYO4vOoFK6YVLdfwRgNpxEyYs9A69mUbKJr5Fd+q1F5fwBNg2f37GtmDkiYltjThjHzWx50iYOdmv/w=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: "Orzel, Michal" <michal.orzel@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: "jbeulich@suse.com" <jbeulich@suse.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH] xen/arm/acpi: Crash when unmapping from the ACPI fixmap
 area
Thread-Topic: [PATCH] xen/arm/acpi: Crash when unmapping from the ACPI fixmap
 area
Thread-Index: AQHdgkS+qv7F2pyTF0GhtHRurutm5bdLLqWAgAEQgIA=
Date: Fri, 4 Dec 2026 03:48:08 +0000
Message-ID:
 <OS9P286MB72224B4DA8D36388209F3B24824A2@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261202100559.164564-1-taka@valinux.co.jp>
 <f677b7bd-bcc9-4e1b-9cb3-e5986b1e824a@amd.com>
In-Reply-To: <f677b7bd-bcc9-4e1b-9cb3-e5986b1e824a@amd.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OSCP286MB5143:EE_
x-ms-office365-filtering-correlation-id: 333c79d0-675b-4ef7-bcbe-08df51b9690c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 h9CND1LQCa7AdWp6WSYlH87ovxWXxlhfIEHFy1w+xalzSVi8qwlsq1DqrddgnifU8mmPELNso4PYOXU/eQbf4KuAFX3qITNY2aU9q6l5+8GPiswv1ZDEJZWhXIlOlS7/a8yMzChMBkn4VUEGTTs7hgcZ6ikJ3xaaeFyl4/3A8yxV4kR22gqvNG1HjKA1/sJd/6J7IVCp3YzeJdIe5gNOzjUBc68rNVeBwwfb0i9yIlAJf245xR7NNlERNCGnt0iW0AupkWxE/MiZ65jK5NPJR0xSNOKT9aX87/u8SqDWw/K94/pPbXLQslsg4F8XUWH4S8w4fvLuohRmFNGorD5jUTpE6if/LIwCceyKueGSNwVlJ/wd2L1AcVLuwQ51vFtkvyw/ZrtA/9KjFPcY2C/ZGBYq3aLhBogBfGyG9jtDBFQFvuVXqIpcBFNAHm+oKVAHX5QaeXaFIYVf8SzaLQfoKVW/2yDMGMtHb5z6mt3v+WbMAdWkB2L8BVvi8NN4B/5djSjmbDqMkF5661DymuLLqEf/IK3cEk2YmQyYKE06VlyFsobzbZqW8ddxjPaZCIv9DE/VPbj+QoY6zaUQ/6SajNH+Ob3yYnZiRC6BXMem7lk8qPTZninAH1PMLH8r6JZKkAl31VXGBTKX+93AFNjz3dBSWpoNlLi9se53mPzqaNTD4899PpviKv1X7h2IiARnX339nxuLiI/ScfSm2jjGpwcIPoVbdpD4Fg2AMYs1cEo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZDBiSDFrOVBJdjJPYlJwaFFIK3pMaXFBb0ZrT0dIckJYVkg0MU82a2JWWmtE?=
 =?utf-8?B?cmpLNG5iV3ZFdElQNzY0WWNzazRNbkN1NnFnR1prU2sydGE2TmpsYzZFa09q?=
 =?utf-8?B?d3l5NjNlN011RlRxeTFJbUlQM2hLSUxKMy9JUi8wOW41Y00wNU13ZXM3ZGJa?=
 =?utf-8?B?TGppeEgrM0FPQktwblN1MENmcGdrSHIzWVRPOW5mR0hTbEFWd2hQbHNBSlBn?=
 =?utf-8?B?Z0lzV3V3dWwzbFFZeGk2Q0lub0VMSDlxZ3RwRGtHQkVEeXpCMGt0L0dNcGZh?=
 =?utf-8?B?Mnl3NHEwUXh4d2RhcnJyTzNDVkNpYmNtajhHQkRBc3ZnbXg5K1JsWFlQZWlO?=
 =?utf-8?B?SEg2WEpDRkJsYUovdW1USnRDaEZhN2NsUHlMTXZwVi9ZQlJJZ3R6YmFBd1dx?=
 =?utf-8?B?blBraTd6eE1XSE4wTnVxRjRTK3hFTmsvT2QzVTg5Rys1b1F4bEQwMkNZeWUx?=
 =?utf-8?B?Y2FSM2tueDFjUDRnNDU2Qjd1dEpsMmI3N3AzOXVILzV4MnpRMnB0dFA3QTVR?=
 =?utf-8?B?YnhPZElDT21hc3EwQTZkSnVBQThZbVZGdFlLRjhZTExMbWJHTHpqVDJYTVJj?=
 =?utf-8?B?ZWY3akd6bFhDYktXVm9EQStuMnp3UDRzM3BzUjZablY3TmRxVVAwOVlvUzZn?=
 =?utf-8?B?SEQva2pFc0NDYWY2Sy9ML0FZZ3lXZzBjS29XV0hPVjF5Q2tjZ2h0TG5zQVQ4?=
 =?utf-8?B?M05Bc3VuMEE5a3pjcEEwa1JEZFJucnZsZkhLOS9KbGhOSnErZVRCYVBGbmZS?=
 =?utf-8?B?M3pGbTQvRlVnMXdkZ1QvZURaaW1ac1JTN3J1c3R1ZkFQdW1Xd1hsQk5sMk5r?=
 =?utf-8?B?c2V0c04xa0F5RmVFQW1qOHVFZFZFbTBUYVo4bXVpTWdjM1E3Y3dyUTJwUisy?=
 =?utf-8?B?TE5rUWtMY3BWdTRSTGlxRXNsbmFtWkNGOHpVL1RVS01qd2hUMXpFQjhqNGdG?=
 =?utf-8?B?Nko5NzdOZHEvU2VjWUZadSt0VjMvSmZDRmFwa3BEMGFZR3pwRXR0dzNlMnhH?=
 =?utf-8?B?UlR1a1E2ZHc4QVJaSDJGaDI1MDltc1JUMFA5bHRlTjVmSWJaVGorS0pDc1VY?=
 =?utf-8?B?eDlOQ1hZL3BpZjlQaWxod1ZTSWdUc09HR1BmQXkvYjNLNVFyT3lNdnFrS0tF?=
 =?utf-8?B?cWJ5c1VJT2dGZ212cUhrRVMweXNGR2RIbXlyZUUwTk1Bb0FFSld3Mk9pWFJk?=
 =?utf-8?B?N3BNbTlTWnlDeWQ0dzR4bVlKVjZNNDQrSERzSkZxdXNTYWplc3d5NjRkaXVM?=
 =?utf-8?B?RFJnT05vdDl3blN6ZU8yZWNWNWFJTlExSU5rMDZUV1cxODVEbytuaWRkRWVT?=
 =?utf-8?B?L1VzSUJLYXR4RWZRR2VUNmRaellEUTBXdmQxM1FZRFIrOWRReGtpTXcyNXJO?=
 =?utf-8?B?THl1MVdQeWdMckZHUHJINndOMnVHb1d4UmdFQ1c2cVREYkZOMWwyei9udHNB?=
 =?utf-8?B?K0w1eEU4bnVqY0xvNUg4YU03dzVwREU5ZUJVeWxXNU9UTWVHWDFNeE9Tb0Ft?=
 =?utf-8?B?NmlkMk1Td3hJUGEya001T2hiK2NSZ2cxVktja0ZxdjNBKzE1YTFkbHpXcHU5?=
 =?utf-8?B?WDBqRGkrWXlWSXJkeFEybWthM0ZEMFhEbmE1R09DYWVYSnBXNnp6aFhOVG15?=
 =?utf-8?B?dmdlUUl3cmVIQ3FKVmV5NWM0OTRoaURKS2JUM2pvWU9HbnY5VmJEZ3lFSGJl?=
 =?utf-8?B?ZG14Y1haMHlCRU9oWEV4YzkrTjVmaDIyRHp2amZrQ0xVY25INldNcEttbE1u?=
 =?utf-8?B?ZnMzQXBkNDNJbS9keTRVcjRqNXdpeEQwbWZ5ZGZCWTVsK1hWb3pLYzJpRWFT?=
 =?utf-8?B?N3Y1VjJjNlpqRlVmN2hmYmY5VngyMzlMdDBTQ1Q3dXBpN0IvN3UxZG53bDFR?=
 =?utf-8?B?Q0Ntc0hmWThmeFNDYjZnRC93MHZDQi9sNnpIbGJPMk1wWUNtZjFSOWJhWjI0?=
 =?utf-8?B?YzdyeVdsV3NlVFAxTEZtY1JxTmxLZzFxMkJLWmQ2ckZ2SUZlN0JZS2t3N0lH?=
 =?utf-8?B?cnRTZm5SKzhkVkJGSk1Pek5MVkZvSzJ2T1Y5N0dsTlZkUW13eEl2TGwzRUZU?=
 =?utf-8?B?OVZTSm9wdmpzcGJaeHVRMk9JQ2VpZUZJV2MrRXpyNVZHUHdGMUZONFpGTDFB?=
 =?utf-8?B?M3ptNW5aRjlBNVQ5c2o3RGpST2lhMW9SdkVOeXZ1UXc3VytjejVxYnhZeVNp?=
 =?utf-8?B?d3BpSEhIbWN2NkEwdEJBT0t4a1pnQ0Y1RDV2aFR2WEhuaGdWcCsydDhxTWUv?=
 =?utf-8?B?WmpEQ09STUV6UHk0VGRLN25XK084d3RGMGNyUEI1S2U0RWlIZ1J3L3N4dG5s?=
 =?utf-8?Q?Vf6TTHmq0J+xOfql5j?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 333c79d0-675b-4ef7-bcbe-08df51b9690c
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:48:08.2737
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vS2dNgp4nANsIhN+stxu3uvol20Y/XBwfWN22VZQtva7XB25kIbL6MAOmu461H4xBAaX43t5Tw5csaAhXLyBBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCP286MB5143
X-purgate-ID: tlsNG-bad1c0/1796356093-BCECE034-2F6B98D2/0/0
X-purgate-type: clean
X-purgate-size: 2476
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFsLA0KDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0hdIHhlbi9hcm0vYWNwaTogQ3Jhc2gg
d2hlbiB1bm1hcHBpbmcgZnJvbSB0aGUgQUNQSQ0KPiBmaXhtYXAgYXJlYQ0KPiANCj4gVGl0bGUg
c2hvdWxkIHNheSB3aGF0IHRoZSBwYXRjaCBkb2VzLCBzbyBmb3IgZXhhbXBsZToNCj4gInhlbi9h
cm06IGFjcGk6IEZpeCBvZmYtYnktb25lIGluIF9fYWNwaV91bm1hcF90YWJsZSgpIEFTU0VSVCIN
Cg0KT2theS4NCg0KPiBPbiAwMi1EZWMtMjYgMTE6MDUsIEhpcm9rYXp1IFRha2FoYXNoaSB3cm90
ZToNCj4gPiBNYXBwaW5nIGEgdmVyeSBsYXJnZSBBQ1BJIHRhYmxlIG1heSB0cmlnZ2VyIGFuIEFT
U0VSVCBjcmFzaCBpbg0KPiB3aGF0J3MgYSB2ZXJ5IGxhcmdlIHRhYmxlPyBQbGVhc2Ugc3BlY2lm
eSB0aGUgZXhhY3QgY29uZGl0aW9uIHRoYXQgQVNTRVJUDQo+IGRlc2NyaWJlcy4NCg0KQW4gQVNT
RVJUIGlzIHRyaWdnZXJlZCB3aGVuIG1hcHBpbmcgYW5kIHVubWFwcGluZyBhIHRhYmxlIGxhcmdl
IGVub3VnaA0KdG8gcmVhY2ggdGhlIHZlcnkgZW5kIG9mIHRoZSBBQ1BJIGZpeG1hcCBhcmVhLg0K
DQo+ID4gX19hY3BpX3VubWFwX3RhYmxlKCkuDQo+ID4gVGhpcyBoYXBwZW5zIGJlY2F1c2UgdGhl
IGJvdW5kYXJ5IGNvbmRpdGlvbiB1c2VkIHRvIHZhbGlkYXRlIHRoZQ0KPiA+IHJlZ2lvbiB0byBi
ZSB1bm1hcHBlZCBmcm9tIHRoZSBBQ1BJIGZpeG1hcCBhcmVhIGlzIG9mZiBieSBvbmUgYnl0ZS4N
Cj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IEhpcm9rYXp1IFRha2FoYXNoaSA8dGFrYUB2YWxpbnV4
LmNvLmpwPg0KPiA+IC0tLQ0KPiA+ICB4ZW4vYXJjaC9hcm0vYWNwaS9saWIuYyB8IDIgKy0NCj4g
PiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pDQo+ID4NCj4g
PiBkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL2FjcGkvbGliLmMgYi94ZW4vYXJjaC9hcm0vYWNw
aS9saWIuYw0KPiA+IGluZGV4IDczNmNmMDllY2EuLjAyNmJjZTliNzMgMTAwNjQ0DQo+ID4gLS0t
IGEveGVuL2FyY2gvYXJtL2FjcGkvbGliLmMNCj4gPiArKysgYi94ZW4vYXJjaC9hcm0vYWNwaS9s
aWIuYw0KPiA+IEBAIC04NCw3ICs4NCw3IEBAIGJvb2wgX19hY3BpX3VubWFwX3RhYmxlKGNvbnN0
IHZvaWQgKnB0ciwgdW5zaWduZWQgbG9uZw0KPiBzaXplKQ0KPiA+ICAgICAgQVNTRVJUKCh2YWRk
ciAmIFBBR0VfTUFTSykgPT0gRklYTUFQX0FERFIoRklYX0FDUElfQkVHSU4pKTsNCj4gPg0KPiA+
ICAgICAgLyogVGhlIHJlZ2lvbiBhbGxvY2F0ZWQgZml0IGluIHRoZSBBQ1BJIGZpeG1hcCByZWdp
b24uICovDQo+ID4gLSAgICBBU1NFUlQoc2l6ZSA8IChGSVhNQVBfQUREUihGSVhfQUNQSV9FTkQp
ICsgUEFHRV9TSVpFIC0gdmFkZHIpKTsNCj4gPiArICAgIEFTU0VSVChzaXplIDw9IChGSVhNQVBf
QUREUihGSVhfQUNQSV9FTkQpICsgUEFHRV9TSVpFIC0gdmFkZHIpKTsNCj4gPiAgICAgIEFTU0VS
VChmaXhtYXBfaW51c2UpOw0KPiA+DQo+ID4gICAgICBmaXhtYXBfaW51c2UgPSBmYWxzZTsNCj4g
DQo+IA0KPiBQbGVhc2UgYWxzbyBhZGQ6DQo+IEZpeGVzOiA0ZDYyNWZmM2MzYTkgKCJ4ZW4vYXJt
OiBhY3BpOiBUaGUgZml4bWFwIGFyZWEgc2hvdWxkIGFsd2F5cyBiZSBjbGVhcmVkDQo+IGR1cmlu
ZyBmYWlsdXJlL3VubWFwIikNCg0KT2theS4NCg0KPiBXaXRoIHRoYXQgYWRkcmVzc2VkOg0KPiBS
ZXZpZXdlZC1ieTogTWljaGFsIE9yemVsIDxtaWNoYWwub3J6ZWxAYW1kLmNvbT4NCj4gDQo+IH5N
aWNoYWwNCg0KVGhhbmsgeW91LA0KSGlyb2thenUgVGFrYWhhc2hpLg0K

