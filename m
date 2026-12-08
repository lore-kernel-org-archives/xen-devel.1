Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263E7606A686
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=gYePUzEq
Received: from list by lists.xenproject.org with outflank-mailman.1518094.1706936 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7E-00059S-SN; Tue, 08 Dec 2026 09:04:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518094.1706936; Tue, 08 Dec 2026 09:04:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7E-00059L-PE; Tue, 08 Dec 2026 09:04:04 +0000
Received: by outflank-mailman (input) for mailman id 1518094;
 Tue, 08 Dec 2026 09:04:03 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xar7D-000584-Fv
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:04:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xar7C-00FxI6-S1
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:04:02 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b17c7fd-2eae-0a2a0a5409dd-0a2a450ab2d0-28
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:04:02 +0100
Received: from [40.107.130.96]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b17c802-f2d2-0a2a450a0019-286b8260de3b-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:04:02 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by PAVPR03MB9163.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 09:03:54 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:03:53 +0000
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
 b=R1qLylLg+xfL+MtvnPIkSOmlmnMVcZwVr8DAqz0+gWQaV0dmBU6SvtNxjzwJzFYcO9E6SBDeKlY3wN57yO6PSTLTrSUUfM5fZLB6qoNyjtFwvrhHZJL25EAcfavbhkXTskEr+xyOipVhNsivB8/th0ewlS2B3GWWXJewhFgiNeM3MJS9SjtAfY9dfsoTkAo/VUzzqHklGxbXItji/a28ETOaDaqcoigPSBfJiE9Xii+MhlkPf7z6MeWpzY2nv4Sao07osKMOxr3y/pqzOWLyjWzRaGu8k5lpGxOju055kblXPTcKjNOJy3TViCQ+MGo1Srz6DiEw+yWeV52PKhQ6vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jtIVng0ywQo4PwE4+7NUQKAoj8PwPluTKZWsBNiTzMs=;
 b=QY6CPRR5hihAQNCkSOMvr+qP97FqYMw13MxPVQ+y0r8cS+mvWkUgX/GKp5oHjnZss4nCarcC4l1KeK36q1f9WeX97EvSkOyig0gaEKqUSevUyufDKKchcsEIG9t+fhzwdHqqM5ja4p7/pBl+zlisF2YdzfLKQ+nenI43Rqd8F1jDL52zq+vYa0oP7DqZ4NQ1pHjoRtZqBXLFrjOvga5L2p9dWJx4tuuLNc/oNLNLls/Lcf0Tl2YtsTPKiX5medCALUqvvKoZKXQAPPDBBQ5u5BNiRO8JMo9tjoRwvraeJhz8WP/T3j840tjANOx1NDN0302hMKzPa03K/HgDHUy85A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jtIVng0ywQo4PwE4+7NUQKAoj8PwPluTKZWsBNiTzMs=;
 b=gYePUzEqmWri5BAXss393NfEYS9lbIQvgYoUw0zCbPB/efEQkfQX33DhjQ6u8smv7aYlHc2DfXDN1bhOGpRTx6drAfKA1YpNBGfVQHzRJTlELbKMDnoqI3ZQlFR4JWQ4iWNxBB1lSRsx8elbVOmXSqtcxlzv5c+roVwD+EdjtwYtzMSf+fhXXU1JE8D/MILSdHWetqXMbYao5gH4LHTaoEjgHCGmdhFv8vL0BIUFLwYjJjWkWOXt4NKKm4JORhhqdaY341Y5L6ZJa9hLh74+iL+2p6teOFuiZy4TGBxYow9JBD0Mp7Gutcej5gkl24mOjQnfeft0qFm3LV3uGN2OAg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>, Community Manager
	<community.manager@xenproject.org>
Subject: [PATCH 1/3] CHANGELOG: add Arm Suspend-to-RAM entries
Thread-Topic: [PATCH 1/3] CHANGELOG: add Arm Suspend-to-RAM entries
Thread-Index: AQHdhvMM/cG+gmY/Wkaz32H2YlRusQ==
Date: Tue, 8 Dec 2026 09:03:53 +0000
Message-ID:
 <40385c6c0ff043652a2603973489389f47ecf343.1796719824.git.mykola_kvach@epam.com>
References: <cover.1796719824.git.mykola_kvach@epam.com>
In-Reply-To: <cover.1796719824.git.mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|PAVPR03MB9163:EE_
x-ms-publictraffictype: Email
client-request-id: 967d308b-a3f5-408f-b931-5c7c2495cee1
request-id: 51fb8dd9-b2f9-46ee-7fd2-08df550a2f30
x-ms-office365-filtering-correlation-id: 51fb8dd9-b2f9-46ee-7fd2-08df550a2f30
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|38070700021|10067099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|18002099003|22082099003|11063799006;
x-microsoft-antispam-message-info:
 76jRkrbIRZZ2MqoDUP8O5ti2cmX2JGP2saoDJ7dNt1Uk1cZkmcSIeAjyvdQE7NIlHe7TKfrXeJ0/1RHTzZtR7LSC12+/bmpvUo54YvFxSNlTcd9QmWf9Enr2hlDq7/AwG05gHUPFtxQEz77kui5CSxb29A/fB00clbDe8uWfe7wtDVpib2bQwBvlajuNY0wpVOTpbqxSwYK5WczMtwB8vtlD6lN+9JkgjCXJL7Nx8v5IHaneCW16E4htX6JnQ7vXJ4QmNNY+Fc88anNvbZIhH9YDSg3tFIJXwRZVduZVMBmIlPfXP4YJTLF5zzmG7h/OrYYkoAE/8UYur0OYwlSLG3VS378mz0lUCCf2xjNiT32YPaQ9I2rCV4aXuFhW3c6oEfI5rIBjQQZ48NYBSdQsQvleHMm6/KdpnJrsCOmLDjtaA2kUsdJN08mXJY1JYLV1aypYblXXewtmydfHL8+mXiixdhKWqkpFhhjOEPNHP5pxa93tW+oB0B8iy7PRHoe7QsRnrPiEx2GCe2RGqvo+ZwcxgVRum5HmC8fM3WjT7MvSaCwA15Zip5CCBh8CEEKSHHKQracHVs8HyPxiKqmVLVZ+IGFD6B9Cn8gIMOdTLw10+RA7K8/HG5qQdiUobnvA/6h59XNQj7RitgsqSyZoeSPiBZQH9K/Nfyqr4InmdXg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?R0hDZm9aV2FlUVVYWUI0bERvWnJwaHhwMWpTOWEvUXlHVW9lSFZUVTVvTkNR?=
 =?utf-8?B?ZWJaMk0vT3U0K3NWWTdEKzFkRm4xODVYaHpDUE4zckh3VTBnQzR3TzE0SnIz?=
 =?utf-8?B?dDh3MUFxZ0lsS29KNjlicE02bzZvOWtQM3BPZ2hyY2xFdlJ6OHhTcG9Tb24y?=
 =?utf-8?B?aVlVMDVxY2tTOE1wbUFBVmdNL0NRaXZKQ2hvMDRvT01Cb2kxUUJoLzJ2eEVP?=
 =?utf-8?B?alFZd1IvTENITUs0TEo4SGZmc2s0Y1NjZXVFMkNhK2d2S1hObGYzV0gzSndI?=
 =?utf-8?B?VlZidm5lUTVvaDQrbUo3YndVRUJpU3ZpNUVLZmN1TGRGNCttVTc3N0kyWEVy?=
 =?utf-8?B?dzZmbkZRTHdUMWw0bU9JNXkxOXl1KzhSeEpSdUxtT2hNTnpVa1ZYZ3JaY0VT?=
 =?utf-8?B?am1LZnRET0NFM01DUEJWUFJOSHZqdDZ2QjJOUG5FMi9kS21WOUhEa0F5M2tV?=
 =?utf-8?B?TnBLY2NwYk45TXFzckhXSXRKb1FQR0R5UHNjcGp0NDYvNXhGZFMyU2x1cjRX?=
 =?utf-8?B?WHRxZlo4cUN4ZDFGenVrUWdHQ09rR2s2UjZZMCt2YzQzRDRxdjZaVWg4TUVC?=
 =?utf-8?B?L041QW1wYk1XRTlBTWRiY0JpWk8zR2NzVzhNWHhwdHBESzdJWUdIMW8xSElV?=
 =?utf-8?B?cXJKQXdqdjZKbGVrakVBaURUSHZzbDRjQUY0UHYvWFBRU213VkNTVndiSXlu?=
 =?utf-8?B?ZGV5bXR2Nmp4ZmRhUHprUmhzSjA5dm0rZy9tM1haQVZFRmpHTmh5M3JZVE9k?=
 =?utf-8?B?Sk1IODIyZFIvdHdDdS9ySGQ2ek8wVzA4SXRJZVZFNnZ4TlBvR2x3ZEcvTTlZ?=
 =?utf-8?B?NUVNOTExNVc1c1k3SXNwYldrZTg3WGVvSXlyTkJFNU93Wm1qSjBvZ1AxNlk0?=
 =?utf-8?B?YXZ5TW0yYjRHL3plWUkxcnhmNXk4N2dSUVI2eUREMGtkQ1ExOWVZQW9SMEJT?=
 =?utf-8?B?RHB6WlEwK1J0WE5sVVpVSUFHY1lzU0VnL054ZXgvcHFKcGJ1UDBoVWdEZ1la?=
 =?utf-8?B?VndBTU5hQXdzMTNIUEgrc0ZNUEhQVWltMjV2a0g0aVVpdXdza2tNMUE4VEZW?=
 =?utf-8?B?djQ3OGh4bStZQW1sZnYzeTFsbHpkZGZDa08xdnBKUkhtTHpDcW5KV1pOT0lH?=
 =?utf-8?B?dXRka3o3RjRmQkdPalRWVUwyclZ4ZGhjVzdudFlCRnppUnVneHltZGVUdFBp?=
 =?utf-8?B?bnVzUCt4L3J6a1NVV0xza2luMW1XL1h5bzdzYzNJMFN1WDdNRXFGblN3SU5y?=
 =?utf-8?B?aTJsWlBXSm1QWlVmRGk4M2lUQmxNLzJaTk5wbnh3d09OaDFKc1ZYaVdCUVI0?=
 =?utf-8?B?dE8rSTVPTzdYSzU5Y0dROHpjbHdTK1V4VDNJU0tLU2dBQjFkakFGOFd6L0lC?=
 =?utf-8?B?ZHNLbC9IdGdxQUM5U0hmWkxpQWdXZGRZTWNaWXFvNGovUDVnWlhvL05kcWsv?=
 =?utf-8?B?WmI1b3FtQkdWc2NoOGxtWEtvcU9YWTJ5c1ZML21aOG5TUUoxV2dPdVVDTEdL?=
 =?utf-8?B?bUFJWFlQaEtJWXoyZm5GOGpPWThnNW9KQ3AvWXRYYkxsYkNtSzkzWFhyc0p0?=
 =?utf-8?B?eHF2MVFsVXNXNXdxNjd3Z0Z0Y09yL1FBcEk1d0tUd3dtY3ZFcHhrWHBmUi8r?=
 =?utf-8?B?cWdRb2JJbnhXQzNTRmpzeVlUTmtrbzd6d3hicWlYNVpvN2lWQVkxVHQvbW4r?=
 =?utf-8?B?alFUaENBL2gzcnRHYVRSWkJsUjFYT2o3QXNjMEVlSnBFZ3QwL24vV3R3NGZR?=
 =?utf-8?B?ME16UWRRZXdmUWpQdG5pVkprRnNDU3R3ZVpRaHpQR09iUmY3Q1Buc3dZQWE1?=
 =?utf-8?B?T0F5R0J3dlNLZ2NKczMyTXR2dE9vc2hLOUN5RkJhdyt4TFhCb2JBa2d6WElm?=
 =?utf-8?B?NlNIK1AzZ1hIT0VwVyttTnpUcnNwWXVoMHQ5ZzMzRlJJZFJ5NHJGbGwrbkJz?=
 =?utf-8?B?MUFxMzVSUHBTRUEzZWFqTU1SaVplNjRSVEZZbWJSV2VOZis5NGRPY05zS3c2?=
 =?utf-8?B?aXhteExuR2N3cmVNNk1venJQQUR5SE95N1VicWlxNHlkaDIyVXdTY3dFeml5?=
 =?utf-8?B?eWlqdzdXVEptZ0FJVXI5Y2YvQmRseUpnNDVITXFaSWgyMGhoSFdQK2lmdVo5?=
 =?utf-8?B?cGx5OGhjVngxdkt6Q1dKOVNBMnpUYWpocHR2SUhqZ2RsNlpadHI4eDBrdHgw?=
 =?utf-8?B?TGtFaXJvZW9PS0Jad05seGdwQW9VYk9DM0RSUllVeXJ1RWtmUDI2VTVLaVQ3?=
 =?utf-8?B?KzlHK0Jyd2xqeFRJeG0zVVZHdDFzSGs5bHltWWQ4aDhNWUVBUkhZK0FiZXY3?=
 =?utf-8?Q?TCZz8w7f6IJ64QmiYg?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51fb8dd9-b2f9-46ee-7fd2-08df550a2f30
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 09:03:53.9012
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h1eiEzFKHJcegieaayqVqLVE90qKVNQnqNzEw+mWkeqvf1WY3t5hkUt+/P2TZTpuxFNeikgDCRRsVI75n3FOAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR03MB9163
X-purgate-ID: tlsNG-4011c0/1796720642-50CCBCFC-712F01DC/0/0
X-purgate-type: clean
X-purgate-size: 1410
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RG9jdW1lbnQgdHdvIGFkZGl0aW9ucyBvbiBBcm06DQotIEhhcmR3YXJlLWRvbWFpbiBzdXNwZW5k
IGFuZCByZXN1bWUgdG8vZnJvbSBSQU0gdmlhIHZQU0NJIG9uIE1NVQ0KICBzeXN0ZW1zLg0KLSBF
eHBlcmltZW50YWwgaG9zdCBTdXNwZW5kLXRvLVJBTSBzdXBwb3J0IG9uIEFybTY0IChndWFyZGVk
IGJ5DQogIENPTkZJR19TWVNURU1fU1VTUEVORCB1bmRlciBVTlNVUFBPUlRFRCksIGluY2x1ZGlu
ZyBHSUN2MiwNCiAgR0lDdjMvZVNQSS9JVFMsIElQTU1VLVZNU0EsIGFuZCBTTU1VdjMgc3VzcGVu
ZC9yZXN1bWUuDQoNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVw
YW0uY29tPg0KLS0tDQogQ0hBTkdFTE9HLm1kIHwgNSArKysrKw0KIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKykNCg0KZGlmZiAtLWdpdCBhL0NIQU5HRUxPRy5tZCBiL0NIQU5HRUxPRy5t
ZA0KaW5kZXggODc3NmJlZDg4Yi4uNzdlOGRhYTg1ZiAxMDA2NDQNCi0tLSBhL0NIQU5HRUxPRy5t
ZA0KKysrIGIvQ0hBTkdFTE9HLm1kDQpAQCAtMTksNiArMTksMTEgQEAgVGhlIGZvcm1hdCBpcyBi
YXNlZCBvbiBbS2VlcCBhIENoYW5nZWxvZ10oaHR0cHM6Ly9rZWVwYWNoYW5nZWxvZy5jb20vZW4v
MS4wLjAvKQ0KICMjIyBBZGRlZA0KICAtIE9uIEFybToNCiAgICAtIFItQ2FyIEdlbjUgUENJIGhv
c3QgY29udHJvbGxlciBzdXBwb3J0Lg0KKyAgIC0gU3VwcG9ydCBmb3IgaGFyZHdhcmUtZG9tYWlu
IHN1c3BlbmQgYW5kIHJlc3VtZSB0by9mcm9tIFJBTSB2aWEgdlBTQ0kNCisgICAgIG9uIE1NVSBz
eXN0ZW1zLg0KKyAgIC0gRXhwZXJpbWVudGFsIGhvc3QgU3VzcGVuZC10by1SQU0gc3VwcG9ydCBv
biBBcm02NCAoZ3VhcmRlZCBieQ0KKyAgICAgQ09ORklHX1NZU1RFTV9TVVNQRU5EKSwgaW5jbHVk
aW5nIEdJQ3YyLCBHSUN2My9lU1BJL0lUUywgSVBNTVUtVk1TQSwNCisgICAgIGFuZCBTTU1VdjMg
c3VzcGVuZC9yZXN1bWUuDQogDQogIyMjIFJlbW92ZWQNCiAgLSBPbiBBcm06DQotLSANCjIuNTMu
MA0K

