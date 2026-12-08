Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B549606A33B
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=YPXpFx+5
Received: from list by lists.xenproject.org with outflank-mailman.1518092.1706920 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar79-0004gX-AU; Tue, 08 Dec 2026 09:03:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518092.1706920; Tue, 08 Dec 2026 09:03:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar79-0004gK-5j; Tue, 08 Dec 2026 09:03:59 +0000
Received: by outflank-mailman (input) for mailman id 1518092;
 Tue, 08 Dec 2026 09:03:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xar78-0004g1-BA
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:03:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xar77-00BlNd-H8
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:03:57 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b17c7fc-8faa-0a2a0a5109dd-0a2a45039766-8
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:03:57 +0100
Received: from [52.101.66.126]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b17c7fd-fae8-0a2a45030019-3465427e18ef-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:03:57 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by DUYPR03MB11923.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 09:03:54 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:03:54 +0000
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
 b=f63KOjDNC8fVffLhxtMZuUX9zLaIt0HhvMT1PI4L78E6ZJJ6Si8z/WWlaqsFwVb5Y86N2lmUdbyZwAfpbsg1LYmj5Kc9otcGdGPxT3zFIXom8GvPKwtXUyzd5RaY0J+umn4DP5omNi9MIZVFUpBtDLU7UqXlHsGBmZ1KVPEcnXlJUMEnW3BO2cgPLroGzDF7GPwOmW6dvXENr01S8IG2oLwq79eulIAD7CyPwcmaTjagBOz/jY+s+NIfnYNnZOhNkUnJA8ucA11SrQyIMDx4GoD1W7VSHccM26bRp6f9kaarcJS2HdUTnNdKtQA6s7VkodU6IQozlyqk7Yz++y9Vjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p6mhqBko6QUlIh8NRApsf/F+cseNmC+6tHary2RbH4g=;
 b=by3Dn/DX8u8d2XcZobjQ7YI8tB4zTd3ZP9l45X715708OK1AVSr6eMsT6r53DHGBwxL566ormS4ybaXf5LE0VIP9/TYOB6oDZBv2ogvROT9LKXgzeY3lW4GgIFkYOY5Yd9SxRpujSv8VG4UNiFo28IzU5zsWjHOuX6Yk+Hyw7URCcjlEkVdWwR2NAbUssSiP1oTtjrWp4OcXvOOOoLYzkjPg2CQMRpelLqwlyyYQbkrU9LHuFv6WqjpKZ4q6JkX5sVoN9SGQCucKCWhOQP8iXA+9FIWoStRhrFinOsyPMv4dRTJiIWiZia0+up8I1Q2ZiaDVpVIz5hVLA/uKmLEKUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p6mhqBko6QUlIh8NRApsf/F+cseNmC+6tHary2RbH4g=;
 b=YPXpFx+5FiuhZJkITbKzLju5XJKKWfyqmLFe3r0Lh3Iko9AJtdsPVfzbsSDyj8++hSCvHnJwLbkzSsze9jqjAtNKtla/5nRhl7LR6Z40LmTGk0SSril93nWHO+cnAW+SGf78K27ejFKNvc2VVgCqayZW26lwaj0cHGD2f+QEgCitFm90pFB1Ic15q3Xft/FSCB4BGo7c2MFBVBsdW/wbvbcOFJK6pre2R0jHQXz2ZBo2UTtwwLsvu1hrN3Vh8abco5FQ+VppIVcog7qLvIrccQ6Esc26DafYvWTbidD39cvan1FqtBz4akY6jJd8HMINF5eFnXFi19BbHQlCDgXrUw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>
Subject: [PATCH 2/3] SUPPORT.md: document Arm64 host Suspend-to-RAM support
Thread-Topic: [PATCH 2/3] SUPPORT.md: document Arm64 host Suspend-to-RAM
 support
Thread-Index: AQHdhvMMiwddb92H8E24uhPArvfkMg==
Date: Tue, 8 Dec 2026 09:03:54 +0000
Message-ID:
 <c1b57c731a7dea8260b17f8522246513969941f1.1796719824.git.mykola_kvach@epam.com>
References: <cover.1796719824.git.mykola_kvach@epam.com>
In-Reply-To: <cover.1796719824.git.mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|DUYPR03MB11923:EE_
x-ms-publictraffictype: Email
client-request-id: 80a0a49f-fc5e-4f37-a452-7c189d59b18f
request-id: 6e1919bd-6d1e-4b34-5937-08df550a2f76
x-ms-office365-filtering-correlation-id: 6e1919bd-6d1e-4b34-5937-08df550a2f76
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 ZXABDXpOIadqOcTOw+qxKy8V23ERdEweTTK7DzddM2HzhQQOWzcS55kFojrBm+uIlLbwaSVBAGtqPGJTjytYmr7ckPM8+lc1C0dxKO6gwZCXUbcbdWgKWX5uCPeEkTTta1k8jLQge+rS+hCXsNAewDNAF6KNqwxocKyjHcOgROLeUjhuQ/SSvYfoBzOw1eMLrCo6L70PsKkTl4o46Jg3xngT51K/U/fnBsbpge+ZuDhwBf03wb9wB5PEHWsWcoErFs/PaPQyeZMDa1MWIBgOsxoT2+bbA3XbptudBh46e+Tn0RB1lAvmeqMLXAmgbFqZWGqhx0XNq2EwejFCb0Tomx4dem+kJlmLeHhN0KVAm/p8FJuO41ZBRvFNue0mluLSanrtFTTVHGRwF41XwpKcE2PcLTwlmKChWlV8eFz9wgUJmvUtph4mj2qrsum1EhkT9R1wntLMhRhri3XFVtJzPeklooIQvd1AgLNhLRFrr5xyik4feq6VHcqGlF60WdWLMLxQrtCc/hZvROLQ/quUavp5Z4O32S+yAHmZ+tZ3h6VvkkgerwlCkZAZRpjB6pHSKqRx5W8sSjJAiuo4xJxX3Wf2xNlX8EGqXGiZqMIhXYDbcJIP3s90QyfVScA8C5Fme+AUmMVufI9t/U+qghPOYZ9KhYtMEFwqLSPOU7qxr9L8FePD00EXHYv61VQZ3cj7SwJwN4z9yXtb2IceOAcsW+d+FER3Z+m/I7wAe6lLoJE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QXBsd3UvV3pUek9rSFBFUXhzZi9pR2pBdXA3S2pFc3h5SGRIeVZiRWhMQ0FI?=
 =?utf-8?B?MytLN2NDMm1BMVZlVGkvVkxrWFppaU9JczVOeC9iTndaMUErWmNIeDJ4Q2VU?=
 =?utf-8?B?MWFFdnlsZXg3UlliV0JiYUZuTWlua3h2bUdiM2JIVElKOVJ5KzEyWlZwU2cr?=
 =?utf-8?B?b3VhcmM5SjhkTnp5dE1sVzVic0tOZmgzWHFOQUtDaE9MdG1iSS9kOEdmS1BW?=
 =?utf-8?B?NWpya1ZsTFZXS0xCdGJhdGJIQ1hUWHdTS1NCNURWSGJERDNiaDZLREpIaGNU?=
 =?utf-8?B?NlRIY2ZDT3BubmVHNThSNmhjaUZTaTAyR2p2REQ4aFdMcmZvMy9WVkd2Ris1?=
 =?utf-8?B?NHVnWEtQSnI0dXFld3plakoyQnNKcHFnZUttak1RTDBueHM4NURDYndlVUZO?=
 =?utf-8?B?NWZFSWhRL2tudTJkM2tIZGFsRERReDhFZU5GRmhSY0xrdkZQVU9Id3VIVW9v?=
 =?utf-8?B?M0o1R3lOK1EzSGN1QUd4clUySW9IU0hQU05MYXovLzM1akRYSVFCTzhRM2Jx?=
 =?utf-8?B?akRubjBPdGJyY0cySGh6RGhjYURKSVJORTVibzRYZmNQNVFORXJZZDRCY0xp?=
 =?utf-8?B?RlY4NGFOdzdLRUZ2RTRqZG1sSlJRRGorUXlpUUxRcDVWT2xlTGdZRjRPZjVu?=
 =?utf-8?B?azJnNVEvNzZGVHlNa1VCOHNVV1hHT1dDVCtCcjEzdWZIU0dIeE9ZYjFkdUh1?=
 =?utf-8?B?OU5xSFZXbldrQ0MrakxybXYxZ3poU0N5Tm9KZjU0dGFMM3pCRm0yTlV4V3Vz?=
 =?utf-8?B?VFdPRXRTMHppYmxNU1ZSdzhDV2IxOGVIbmdRVHBWS0R5dnRCQTdDMEdmTVc3?=
 =?utf-8?B?MFFGMW1Da1pFS0crU0hOUEpPQXNlVHUzU1NJQWxUemxQQ0RhY3BVcUw3L1h4?=
 =?utf-8?B?REEzNDNpajVmU2FwYUFLTDNNOE5zTjc1ZmRiYnBsYXNzVzRkc0M4azBHWGJy?=
 =?utf-8?B?V1JYR0M2THcxbjBwdk9hS051N1JXb0dXWXl2Ui9KUThDMHlrNzNNYXREYks3?=
 =?utf-8?B?bFZydVdvakNwa29QZ1lwU3NuRzdyd3FmT0FVeFZTQ1h1N1llR2pSRmg2TXBB?=
 =?utf-8?B?TngrN2tjdVdralQ5R1V1NWZUV25KMUFvQUZ5NjZRZllQQzNhMkpxei9tZTM2?=
 =?utf-8?B?bTM1MFdKRlF4ODRJbnJ2V085UFhFUVgzM2lKYUQvNTJrb0lSalV6UUVoVlA3?=
 =?utf-8?B?UUx2cm1rSFJqSElOWnh6eDFHbmlZVTdtVU52cnZJZGVUYTdUYkkzQ1JwdStK?=
 =?utf-8?B?QXR4Z0xaalBYdnY1bFBTalpwS3NJMkxtNTJJcGRCa2ZoSFQ1Z29MSjFQT3dP?=
 =?utf-8?B?YjdiT3Y0OERyeUdyaE80d2hSYk0vZGxTQUdwcnJRUG5sbitmOTVQQUVjZ2Vl?=
 =?utf-8?B?bVRINXhrcElQSHhvVEFTeXRUUWM5eGlwUXFTU1lTeUs1OXdHQWVkc2hlSkdu?=
 =?utf-8?B?aXhoaVRCdEdROUp5WnBwelpoVWdkSUF6VFhXcWc1THl3RW03S1R5YmlYeXVO?=
 =?utf-8?B?aE9URTBGUVAzUmk5cUFQZ3FuWUpoRit0NHBKS1ZiaDFHc0d1SlIxY1V2Y2Vk?=
 =?utf-8?B?ZGpmUWhzYmRZeWFRU3VGUVNtY0pMa2lIQzI1aENzZTI2S2hmWlcwb0gxZHlX?=
 =?utf-8?B?a1dRcmFTZ2Zadnl3WGRqZXRCb1lpZC9uUUdseUhpQytCQUdVZFJBQjc2bXZJ?=
 =?utf-8?B?U1MreTRkWGhxSkZSUXY5Sy9CNzkzOHlMY3hIRENrYlBJWURHMndRbnl4SWgx?=
 =?utf-8?B?WDdnRlV1QkRGMjNmMW9JN0JSVmNvVWEzWUFONVFBbVp2M3ljZUdMbm1uNU40?=
 =?utf-8?B?QVBVQjl4UytJUHNBQnVZRmV3eXVxakxNMHpvejFqOXdwZFBCbTgrUVlWUFY0?=
 =?utf-8?B?NGJqMGxwNFc4WnJSTlBPSjVaUlUzRHA3Q2RLeFo2aDhYbk1hSGNDYWsxYkVL?=
 =?utf-8?B?ZGtlUzg3RTVHUHdDcFdRVGJNZHVaY0lpV2FRV2FBRDVod2J0ZGd4OVo4V1Fw?=
 =?utf-8?B?WnQrOGUrY1RLdHJzalNzc0tFWWx4Y1I3alJ6clBid3IzY05jQ3Y1M2VNTnN5?=
 =?utf-8?B?ZDN0RDl3eVVCUGRMT0dhMExYYWh3THZ5TXN4djZlZXhnRFF2WTgwWExFNCta?=
 =?utf-8?B?SjlyWVB5WVY0Ni83Q3RUV1JESnVZdEVDcE5DdTZYc0VJTTBMYnl5WVdSU3dM?=
 =?utf-8?B?cHEvdGtTQ0FiNldUREV4K0xaN0hPcnVpY0NLTGhMa2h1TXBwNGRVVG90Q0JL?=
 =?utf-8?B?NWtWSnZXOWNQd2l0cVQwV052L2JYT1cyeXhyN24xMDdMK3p1dWJEbWxrcU5z?=
 =?utf-8?Q?QzmkIXOVvYTR3RuSIw?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e1919bd-6d1e-4b34-5937-08df550a2f76
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 09:03:54.3524
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MuHqpDYHdQq8yqGCaQpiYSTZYCCBQ1gaP96Kwv9YbIwLEzOnLtRDlY0UOeGsL6mgee1zfmw5t+3lM0pMICYYAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUYPR03MB11923
X-purgate-ID: tlsNG-33051d/1796720637-6F8C54E9-249F7B93/0/0
X-purgate-type: clean
X-purgate-size: 1006
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWRkIGFuIEV4cGVyaW1lbnRhbCBlbnRyeSBmb3IgQXJtNjQgaG9zdCBTdXNwZW5kLXRvLVJBTSB1
bmRlcg0KIkhvc3QgaGFyZHdhcmUgc3VwcG9ydCIuIFRoZSBmZWF0dXJlIHVzZXMgUFNDSSBTWVNU
RU1fU1VTUEVORCBhbmQgaXMNCmN1cnJlbnRseSBndWFyZGVkIGJ5IENPTkZJR19TWVNURU1fU1VT
UEVORCB1bmRlciBVTlNVUFBPUlRFRC4NCg0KU2lnbmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxt
eWtvbGFfa3ZhY2hAZXBhbS5jb20+DQotLS0NCiBTVVBQT1JULm1kIHwgNiArKysrKysNCiAxIGZp
bGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspDQoNCmRpZmYgLS1naXQgYS9TVVBQT1JULm1kIGIv
U1VQUE9SVC5tZA0KaW5kZXggZWIwNzMzMjQ2Mi4uMzE3NmZiNmNiNCAxMDA2NDQNCi0tLSBhL1NV
UFBPUlQubWQNCisrKyBiL1NVUFBPUlQubWQNCkBAIC0xMzIsNiArMTMyLDEyIEBAIEFybTY0IGRv
bWFpbnMgY2FuIHVzZSBTY2FsYWJsZSBWZWN0b3IgRXh0ZW5zaW9uIChTVkUvU1ZFMikuDQogDQog
ICAgIFN0YXR1czogVGVjaCBQcmV2aWV3DQogDQorIyMjIEFSTTogSG9zdCBTdXNwZW5kLXRvLVJB
TQ0KKw0KK0hvc3Qgc3VzcGVuZCBhbmQgcmVzdW1lIHRvL2Zyb20gUkFNIG9uIEFybTY0IHZpYSBQ
U0NJIFNZU1RFTV9TVVNQRU5ELg0KKw0KKyAgICBTdGF0dXMsIEFybTY0OiBFeHBlcmltZW50YWwN
CisNCiAjIyBHdWVzdCBUeXBlDQogDQogIyMjIHg4Ni9QVg0KLS0gDQoyLjUzLjANCg==

