Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C744606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=eNdAtdKr
Received: from list by lists.xenproject.org with outflank-mailman.1522592.1709729 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiKx-0002ap-MV; Thu, 10 Dec 2026 17:53:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522592.1709729; Thu, 10 Dec 2026 17:53:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiKx-0002ai-Jc; Thu, 10 Dec 2026 17:53:47 +0000
Received: by outflank-mailman (input) for mailman id 1522592;
 Thu, 10 Dec 2026 17:53:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbiKw-0002DZ-I0
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:53:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbiKv-002jx8-Uq
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:53:45 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1ae6d8-8faa-0a2a0a5109dd-0a2a4506d5c4-48
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:53:45 +0100
Received: from [40.107.159.117]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1ae729-195a-0a2a45060019-286b9f75f45a-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:53:45 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by PAWPR03MB9642.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 17:53:42 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:53:42 +0000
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
 b=KtM8d/5eyDcuWjyQtDcbKhNvbgKjo7ppelkLuirA46qMEKG1sl7Fq8hj9jynPdLbN7plwXwOe9Mofeh6HJfD+ep48SdIfy4iPf4828CM6xoKiLqKAjCmfhehf1dtk7NqiYd/6IWVY0jnbG8alh2LHl3Wspat/nJlQzqbBYULYneGWTsYadinCwvyQuItb7ok4UhKD0wXWfpA3Hk14MVeluHU9OT6wUGS4gvMpoPwxyMrgUQeEJ1U2dz7cJdeJknfSqOt0O6dkyC9EWp33JIhkxxqAZ5uJ/J0lBxiDcsbF7TN0L8/AUumG9ZuTjeY8pjMPl2DXoQhbSH1a7sK3xaUZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PlMkzJSz6NilllVd7EK88mTpxGm5xD1o+0Wy5skhtyU=;
 b=D66XU+a0yyRR3KQfp7Sy82vvC5HMbMg5158i7LfwM8El2Z5QKpjH/2tc0bE8lwIXPeiiZDB9d/wy+BILW2Brq4G6OvhVckLVozqX1YZZU5zYzivNCTUTS/ZilDbgVfUE3vIlD4Smd1FoBeiF3ukAj78kQ7F2PYrNTbfqy2+wgwDB7liU/l3pVv8RoD4kFhd8Nel4TAHayWeuXklYxVxlmlQx7LSA09MXNgs6+ON4ROrQ3xiNL9n8tfXktrWqzFnwGGhvDqrqnvx+SyLzwwsXznEJECi3E4tTs9e9UzgfIkuEWflWslTg4DiBHY4VVfnLKs/GNvCWGDNr1GNVxBXfcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PlMkzJSz6NilllVd7EK88mTpxGm5xD1o+0Wy5skhtyU=;
 b=eNdAtdKrLtI4hFXVuZCn9GDF07PVeBkxtiGPumsoKcDxz9JYaKBxQG5VO9+iX1HdY0IAWGodLpmMPcnqVWqP0rpq3SAqfv7WLJ7g+S5HkCIXz38cQB9x6CBjNl2l4/sxivnP3ZoOGyOAroOVe5/3GDthS4hEM2q/3ggRw/upRm9nN6g6FLujB7ZU2zdyezn/CXUBnBJf4Rh5qd+7L2y41PEDUtGi+kIm+aLY26e6XZe/Nhu1qHP3fjOmzf+gIINjVoqFAa9tuNnk2PQoZIfwTNitDwYlFpgz0rO7krfi/l19V9pdK9JoDp3L3vl1fWDBs1VlWG1rtVod/MmjUw6Gnw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 2/2] xen/arm: vITS: emulate MPAM registers as RES0
Thread-Topic: [PATCH 2/2] xen/arm: vITS: emulate MPAM registers as RES0
Thread-Index: AQHdiM9kBjXQa8x6VUeLXHwsja8VsA==
Date: Thu, 10 Dec 2026 17:53:42 +0000
Message-ID: <20261210175329.241496-3-mykola_kvach@epam.com>
References: <20261210175329.241496-1-mykola_kvach@epam.com>
In-Reply-To: <20261210175329.241496-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|PAWPR03MB9642:EE_
x-ms-publictraffictype: Email
client-request-id: f6dee5fc-234b-4b08-aa63-d9c40b48b6bf
request-id: b69ae783-dcb3-41b7-8454-08df56e6873a
x-ms-office365-filtering-correlation-id: b69ae783-dcb3-41b7-8454-08df56e6873a
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 1DC4hp4ep37XDxmiX5+TuWI5xCMl1R3OIVYDapXpIUyxh9kwyoNtuP1j92rdLU4M1QiCxzV+xuXQcWdZ5ztKs9ZCY099UQoakv0PNrIyf6bBdsKjic+uvFaVsTo8TsQyc/OKG3K3/0D07XlQA39HzDCU9ot5rvTfLv7G+BGozJZzqqp2R3hjaUtWkY+wSuB4V/M4AObwYfSCXJS3ytkMNEJTqlqqkh3p6Nvi48bf+hj2EN3AUon5aDvHtHuQTApOPQVk3pbaUP32xSi4+4Ve7biaMEWctiRLD7hcukli2v00C7fmSjEgl8hLRxGsCqG2WGtj1v+2bVZateRQy8it0fAs5+RykoUNCm3UbTALfyRtP/4kJ8GS02pQQQdSr6dB1E5ChcYfxIczZdXotkBg2Wb/l+asZgxzOghgpxggBzEDBreO+RF/xwHLL/xHv/QPfrZS30Xc226c/2yzvmtjc+Wbr3F/maSn4G/dFE06sfnlraCFVas5+tcaMYvE+dI7kPDjEZZICO/E8DRTIlqyPfU30H0ubySkr6l92z9DwMZA31VhVJLbm+pCMsHx81PqlJOefEt1yqHHqgsROGEVMkbT5hsmCvAkbbAOaEUj1XdNAZOQll7ybUSQoRELLHx8et8/NWu/bIXu9zQXWX76OqBG6Mkkfqmg9HPeP8qNpxWmunhELroAfj27D0gwuce6yptYUNQuaZTJYoYyB/NOSE5IySBSyQCLM6c71havKZE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?V2NwWGs2RUFTekk4dTdzQTVQcGw3NWpqWmVzT0E2N1JnQzNHL2duNGVnMmRH?=
 =?utf-8?B?cGRBTnlxRVA1aEtoQXljVkRmTmpRYmQvM0hGMUhGeUxTSE5JTG5ma2R5QW4z?=
 =?utf-8?B?bGRqRzM0SXJUNURPbUE1b3hIdHRhNXJpb0JsM0ZyZjBTR25WL3J5Nk5VR2Mz?=
 =?utf-8?B?NGZyREl0TVJrRHViZ2orbE0rbVRiVVFXMlk4c0lNV0x5UzhRazE0Qkg0MEhv?=
 =?utf-8?B?RjE5cXpETTR1bkM2Qm5kNCtFa2VBMW5zWVIxczBneE1LYWREaWY5VXExZEpz?=
 =?utf-8?B?MzgyZUMvTThReXBFL3pRR1I3cTdZWHBiODFtWldhN09VaWJPaklORnhSYnFI?=
 =?utf-8?B?Y3g0SXloYVdqOTUxczBPYnUreVFyUXRQNDdJYnhPWFRsZEhJYWx5WlJmeEsw?=
 =?utf-8?B?MHRCYUU1em9Bbk85S3BVTEtOS3NNdEl2UHJjUkYxUEN5Tk5XeXR3cVJVZDd5?=
 =?utf-8?B?Rjh2dG9FTXJWUmJVKzEzaFA4Qk1aZEJ3Z3lmVndYQUhUNGwwVUE0RTltbmFI?=
 =?utf-8?B?NDNwK1p6R215OXA5TXYrVldhNitvZUdkVXRJelFwT1F0M3pnR1NqUjhpT1Zs?=
 =?utf-8?B?b2U2UTZRTzR2d2tJKzloT3YrSnI4QVhTbGFuRlZ0T0s0cmdzc0dHUjR2OXRM?=
 =?utf-8?B?UE4xaUhvMjdPMm9TMm1oVnNCdkRheXZrdVk4Z3VJZnp4OW9qRG55NDlJZDgx?=
 =?utf-8?B?T2hyTkMxa2IzWk1LeGYwOXhXSVVqcUNLeU5YelloZGFkTTFrc0RIbTVYTEp5?=
 =?utf-8?B?aS80UHIyOHBuQUZnbkl5UTYrSVdOMHJHVkhYZGNlZjU0ZnoxbzVLc2NnZHEx?=
 =?utf-8?B?Z09QZWlVSTl2UzVwSmVHdU9MNGQ0N1BtLzlxMythNmhqZjlDTzU3ckNlR05H?=
 =?utf-8?B?RXJLZTR6NTJJU3ljNE1LRWdIUFBnemJGRGRCOWxZbDJGVGl5emZNMzJwbVhC?=
 =?utf-8?B?Mmo2WTJjMjNOdjExdE9VeHpkR0lKb1BVZjIzcXVWV0RnbFNsNWF1MWNXcWVR?=
 =?utf-8?B?dnF4STV1K2ViUTN1dHdUWTk3cE9tYmoxS1hZY09PcTZCREpmSFhDTk5meDlh?=
 =?utf-8?B?SVRDZnFGNzhzUVFzMXR1bGNZQzV3aGdOK3ZJelBhaFRhcTNaZ3JUYlBjKzlM?=
 =?utf-8?B?OE5ZMlc5eDdBK1dCS3FBWFl2VGVzRlV4Y1l1VVMwcnNGQUFpcjIxT0hYT0ov?=
 =?utf-8?B?a1p1UXBzT2tPUDRqdFBtSUh3ak9zY1NOOUxha1hjZitRWmdhZkFGTGVwOUN1?=
 =?utf-8?B?MzNDUTcrUGdTZ3VOQzZHa3VLS3h1a1IrQWZMVWNlaWdyQVNtMHFpdm1UeU41?=
 =?utf-8?B?cXBiMDhnVzVLNml0N3VFaFJqT0pERng1VjBVaE1KNUE5cUszWlFua3U0ajds?=
 =?utf-8?B?ckpMVTNDemVJMUJjbkRvYTUrQ0M3OE43aHk3dGNVOEx3QkVQWnJnTndiVFU0?=
 =?utf-8?B?WUE1R1FUVUswUWVUL0xQM1F6VkpINVFPL0dPM3ZoV2tHL0F6azlVMEcvTGNt?=
 =?utf-8?B?RHVuVyt6OUtYNWJ4WjdiQm5CZnE5TW5BTzdIclhhanE1WTB2UlJBK3ZuUXNJ?=
 =?utf-8?B?UG80UXhxVzVoN1ArT0JGMmxieXNYaERvWmZ5SHNkTWNEMUFub2tWeU9nYXUz?=
 =?utf-8?B?ZUx4NjZtdHRwTnFjUjJ5TTd2NkE2OUtuWkZUZGY0NEJjckVjZTBBMVpwRDcz?=
 =?utf-8?B?QnMwa0FaNlA3SndCUTUyNU84Z3ZHSUk3TDdJV0FmUSt2K2FKZDZ1eFNwRVg5?=
 =?utf-8?B?Mi9iNkhaTWxQeExVejFpamV2NzBMa2dIRHpXNXd1Um9keXRTanZZd3dVWUVh?=
 =?utf-8?B?S0tKSkRGU1NOOThQeGJwY1U1RU80Mmp5d2g4d3VHN2N6TTZIRTRVWWV1RGNG?=
 =?utf-8?B?SEZBNUh6UTd5QTgwTkVYdm5maXJKV1QyVjQrUXlVc0RJZm1wUlVUZG9oOEt1?=
 =?utf-8?B?RStwdUNIeVcxcTduL1Y2NGJGa3Q3UU9VRkp0VG9MV3V5RTVzNnNpV0VQdXMr?=
 =?utf-8?B?TmVMczJGWk5ZcEgwMjNzZXJQRTJYdzI3am5rRGttb1VibUZmK09BRGJxSWxQ?=
 =?utf-8?B?M3ZJU1ZsR05EcW1nK2JxYTVlczhOUkdZSXhrYWdIUjNrL1p4ZDk4TGd0Qkpw?=
 =?utf-8?B?czkyWUhjMWkrZDdCSHpYeWpWQWZyNFZsc0g0b2cxNkQ0cU9uS3pLZVhTUjFI?=
 =?utf-8?B?SVpUdlpJYkxoRllVcUxnR3hORGhtd285Umh5NWF6SWhjQWRRaDd1UXpDQ0hK?=
 =?utf-8?B?Ykc5SDFMVjllU1JoNEJ6VmhZTUNzR2o4M1N6R213d1ZhVmVseldocEhORGNa?=
 =?utf-8?Q?7kXH7ezq9dMrftb3v6?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b69ae783-dcb3-41b7-8454-08df56e6873a
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 17:53:42.0210
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SPHnrVEJbZ3/0T6I/9amxpuH12UAB+p0lbGtI/x6Gvrt/Rxq11446Yx+o4nXMJX+9mBQrvBFYzk8MjZduydbTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR03MB9642
X-purgate-ID: tlsNG-16d1c6/1796925225-FE47377B-61002C0B/0/0
X-purgate-type: clean
X-purgate-size: 2866
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHZpcnR1YWwgSVRTIGFkdmVydGlzZXMgbm8gTVBBTSBzdXBwb3J0LiBBcm0gSUhJIDAwNjlI
LmIgc2VjdGlvbnMNCjEyLjE5LjcgYW5kIDEyLjE5LjkgZGVmaW5lIEdJVFNfTVBBTUlEUiBhbmQg
R0lUU19QQVJUSURSIGFzIFJFUzAgaW4NCnRoaXMgY2FzZSwgaW5jbHVkaW5nIGltcGxlbWVudGF0
aW9ucyB3aXRob3V0IHRoZSBHSUN2My4xIGV4dGVuc2lvbi4NCg0KUmVjb2duaXplIHdvcmQgYWNj
ZXNzZXMgdG8gYm90aCByZWdpc3RlciBvZmZzZXRzIHNvIGEgZ3Vlc3QgcHJvYmluZw0KdGhlbSBy
ZWFkcyB6ZXJvIGFuZCB3cml0ZXMgYXJlIGlnbm9yZWQuDQoNClNpZ25lZC1vZmYtYnk6IE15a29s
YSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KLS0tDQogeGVuL2FyY2gvYXJtL2luY2x1
ZGUvYXNtL2dpY192M19pdHMuaCB8IDIgKysNCiB4ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYyAg
ICAgICAgICAgIHwgOSArKysrKysrKysNCiAyIGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlvbnMo
KykNCg0KZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS9naWNfdjNfaXRzLmgg
Yi94ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vZ2ljX3YzX2l0cy5oDQppbmRleCBjYjczMGIzODQ1
Li5jMmY4MmYwNDI1IDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL2luY2x1ZGUvYXNtL2dpY192
M19pdHMuaA0KKysrIGIveGVuL2FyY2gvYXJtL2luY2x1ZGUvYXNtL2dpY192M19pdHMuaA0KQEAg
LTIzLDYgKzIzLDggQEANCiAjZGVmaW5lIEdJVFNfQ1RMUiAgICAgICAgICAgICAgICAgICAgICAg
MHgwMDANCiAjZGVmaW5lIEdJVFNfSUlEUiAgICAgICAgICAgICAgICAgICAgICAgMHgwMDQNCiAj
ZGVmaW5lIEdJVFNfVFlQRVIgICAgICAgICAgICAgICAgICAgICAgMHgwMDgNCisjZGVmaW5lIEdJ
VFNfTVBBTUlEUiAgICAgICAgICAgICAgICAgICAgMHgwMTANCisjZGVmaW5lIEdJVFNfUEFSVElE
UiAgICAgICAgICAgICAgICAgICAgMHgwMTQNCiAjZGVmaW5lIEdJVFNfQ0JBU0VSICAgICAgICAg
ICAgICAgICAgICAgMHgwODANCiAjZGVmaW5lIEdJVFNfQ1dSSVRFUiAgICAgICAgICAgICAgICAg
ICAgMHgwODgNCiAjZGVmaW5lIEdJVFNfQ1JFQURSICAgICAgICAgICAgICAgICAgICAgMHgwOTAN
CmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYyBiL3hlbi9hcmNoL2FybS92
Z2ljLXYzLWl0cy5jDQppbmRleCBmNWNlY2VhYmIwLi42M2E2NGIwMjA0IDEwMDY0NA0KLS0tIGEv
eGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRzLmMNCisrKyBiL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0
cy5jDQpAQCAtMTAyOCw2ICsxMDI4LDEzIEBAIHN0YXRpYyBpbnQgdmdpY192M19pdHNfbW1pb19y
ZWFkKHN0cnVjdCB2Y3B1ICp2LCBtbWlvX2luZm9fdCAqaW5mbywNCiAgICAgICAgICpyID0gdnJl
Z19yZWc2NF9leHRyYWN0KHJlZywgaW5mbyk7DQogICAgICAgICBicmVhazsNCiANCisgICAgY2Fz
ZSBWUkVHMzIoR0lUU19NUEFNSURSKToNCisgICAgY2FzZSBWUkVHMzIoR0lUU19QQVJUSURSKToN
CisgICAgICAgIC8qIEJvdGggcmVnaXN0ZXJzIGFyZSBSRVMwIHdoZW4gR0lUU19UWVBFUi5NUEFN
IGlzIGNsZWFyLiAqLw0KKyAgICAgICAgaWYgKCBpbmZvLT5kYWJ0LnNpemUgIT0gREFCVF9XT1JE
ICkgZ290byBiYWRfd2lkdGg7DQorICAgICAgICAqciA9IDA7DQorICAgICAgICBicmVhazsNCisN
CiAgICAgY2FzZSBWUkFOR0UzMigweDAwMTgsIDB4MDAxQyk6DQogICAgICAgICBnb3RvIHJlYWRf
cmVzZXJ2ZWQ7DQogICAgIGNhc2UgVlJBTkdFMzIoMHgwMDIwLCAweDAwM0MpOg0KQEAgLTEyNjIs
NiArMTI2OSw4IEBAIHN0YXRpYyBpbnQgdmdpY192M19pdHNfbW1pb193cml0ZShzdHJ1Y3QgdmNw
dSAqdiwgbW1pb19pbmZvX3QgKmluZm8sDQogICAgIH0NCiANCiAgICAgY2FzZSBWUkVHMzIoR0lU
U19JSURSKToNCisgICAgY2FzZSBWUkVHMzIoR0lUU19NUEFNSURSKToNCisgICAgY2FzZSBWUkVH
MzIoR0lUU19QQVJUSURSKToNCiAgICAgICAgIGdvdG8gd3JpdGVfaWdub3JlXzMyOw0KIA0KICAg
ICBjYXNlIFZSRUc2NChHSVRTX1RZUEVSKToNCi0tIA0KMi41My4wDQo=

