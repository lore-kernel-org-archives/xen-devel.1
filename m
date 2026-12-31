Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826E0606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=uTaM7Y+R
Received: from list by lists.xenproject.org with outflank-mailman.1552980.1724437 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj46Y-0007DZ-Ae; Thu, 31 Dec 2026 00:33:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552980.1724437; Thu, 31 Dec 2026 00:33:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj46Y-0007DS-7t; Thu, 31 Dec 2026 00:33:18 +0000
Received: by outflank-mailman (input) for mailman id 1552980;
 Thu, 31 Dec 2026 00:33:17 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xj46W-0007DM-I3
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 00:33:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj46V-00Dhlm-V5
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 01:33:15 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35a26f-02d0-0a2a0a5309dd-0a2a45089d6a-28
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 01:33:14 +0100
Received: from [52.101.229.102]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35a2c8-f659-0a2a45080019-3465e5667363-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 01:33:14 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OSOP286MB4432.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:308::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 00:33:09 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 00:33:09 +0000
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
 b=pVoZCjS9IfZ6mVyt1OSuv7TaVr64ZnGTIlVR500oD5zjcvQvz+M2sxF0SzhePEdhHjLOn6QxzJzSudRi2JP2uufrVOmcGhTX1HhXMhA5FwUYsdk/3HFUqa23iZFwR545yW/YBzQmEM20Jeuj5DvLxx7zHVggbQyORle0tCc2y36IV53v4AoIKXGGbnO5OB8pSqf6PUb9f5S3aVL2J+5yx6MM2sOm6dty9mRmV6COSFXe9Rui1rMy/hOlOETpV4etnZFICPCHnIprGphhmE2oK0suqJjSrmaxTBBsR+lWoNInouxSKwuCJr6G6MR5FiV2G4vUZV7ocV0CR+lKR/jTcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKTi3wRs+U4r+6yFWDKNwbLanME2uAWqpU5+1QwO1us=;
 b=owBcKJJI0KzQzAkikS8+8v0hcMCGjSleF0hFdDhkUttZOofm/ly1TOBUthHYS5D3hj2CtJMeDIYaPOuEEM+Vl6ukpstcagJG94/hjouP0s7x/RjMoMTMMCYRHbmCIadIvtgYHKAKX4z2sdRlMBzTvViyAa3U/1Zd/WMy/s4JRCLK2b0xhqqLifqlgPNDEFbqGYyk8ORuSSz9AdEqDMvtm7NuCY1BeEBTFjlNqWo4Cbkn6HFbz0e2nhaRrzIx44Dnk6cC6N0kY74syTVd09Gprrlqzgc/Rmd4dethqtiXwW0fLReaCqpvSyjHQSdfwL7OHbe4xGxfQxt1bna/kBATFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FKTi3wRs+U4r+6yFWDKNwbLanME2uAWqpU5+1QwO1us=;
 b=uTaM7Y+RSmdpdoJ1rOtHzhuIAHT/VJToKcWHCR5Drl1UJuheuwcZNrzRjGQf6vRfxR7l5f4kvMrBtzga+guCrnU7jqoKuDEu47JyHKC17I0iQ6R45b4ImcAXI/+EAJkNWEGm2X+ytGZenmMtlrEk+Wo22q7yMQpdVBUNJuHdMOE=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
Thread-Topic: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
Thread-Index: AQHdkT1vmxYFVtZ8+0eALpXvSa0Gf7dqay+AgAvtQ/A=
Date: Thu, 31 Dec 2026 00:33:09 +0000
Message-ID:
 <OS9P286MB7222F14ECD1AB56126369461822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-3-taka@valinux.co.jp>
 <22e47098-2b24-42d2-8284-0a24281b3649@aol.com>
In-Reply-To: <22e47098-2b24-42d2-8284-0a24281b3649@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OSOP286MB4432:EE_
x-ms-office365-filtering-correlation-id: b57a37bc-3d4f-42c2-d73b-08df66d5a550
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|376014|366016|7416014|23010399003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|6133799003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 YzDdoe4KWjS+Q8RB2aSXwBEjzhiDEsj2as0TvrTQplxScfvtGKcKxnjFVVy1RlZGE9jANq6dMmhdN4VtbUXxtg+y0gotUyw9KYIHtvjJKhn1i2t6Gzm+mcZzL6ZkufRjuzBY72JmEKinL3NiNUPyVswdyDZAyLRRx24gs87g4xAh2nms8s0EozqYPTAlR+iI5SlVpcGKJTAwPzwo0opgwp32Z3F61EzZfJxGVjfO1f1l8o4R8PmCEC33W223xp9yWWMYaiHT0L06V94Uxvz7PUIBgEi3JcCTwQZEmY8+ohqb5I7xA51LMipHTemzik1n5zVAMzwy6GUXke3R//4fj8PpnfiS2iNvrMDvJ1INIyYKbtf30Kxm8HdGzKGIyVgATHNw0xQed5GR8jb+XpS1G3ZWB84ioXQaZCJHatFImpDiT0yZEBDBRgvEfTXcY0RL3cDdpsPQ+MUdOkJsQwz5J71tYS7Jq8aREPlQ/yySydA57od4mfKehVlCI1Pxx+RpVgDr8z6BeL+iEoLbHq9BPmqRnycOHJ/NV+Ocr3Ig/CvhiyLaxgyzKZrk8hmrrsBIhB6N7rrQYFlsXr47vRvleDD9ezuGiDNJoE9PC22PNjpLP9BPhe4AQFNBq5aQa7U01xu+ZpSbCAp1ZY3zO1mVLVPW5tfWXp1SVnRW1Gnau4v3NlzvjGreBiHezRycHx3q/wxPh7//UwvLXCkc/J0T4acQueVVuhJro0q2M/t15gQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(376014)(366016)(7416014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(6133799003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Y244R3ZNKytoenJudURMRjZiam1PSElpUmozb1o5czF6QTd3cktRNkx1aysr?=
 =?utf-8?B?YXNqTTZsVmlUMmxjN0w5NVNIWitxajh3cURGdUtuM1VtZmxmQUFPT1BXaGpF?=
 =?utf-8?B?VHRPRGN2Q0FzYWgrbzhnc0YzTXJxcGtEeERFNC9wY01XZEttUWNjMDVZVExy?=
 =?utf-8?B?N29pcC85VDVJSW54VWJjc3NxdUVZeHo2UGJZV3ZMS3lqK1hxbHpBYk5VdU5Z?=
 =?utf-8?B?WU92bGtaY0p4eUNBMDBNdUxtMjdQTnhmc3RUUkNVWUNHekFEYld5N0FNOHZD?=
 =?utf-8?B?enRjNWJSYk5oSkEzYndoRFhyWUdXTDZlM3RHbTE5Y09ZOFhBK01hU0UybFlw?=
 =?utf-8?B?SkR5UC8yTzRuOU9wdVA2UmJXSnROZHBqUFQxUXJIWUgvb29jbmlGbXlVN0pD?=
 =?utf-8?B?SUJldmlNMDEvQ3RqTFZPWGRGSzVRZ05LK1d3RmlDOVJFYXRTV1M2WTNmNTdC?=
 =?utf-8?B?RjkvNDRrR2NHL0Y2dXlvSkNFWmwyZk1nZUpUd1ZOYjVKaU1IUFJEWlhOTVdQ?=
 =?utf-8?B?YnNBVzlGMnZiUmhSa04vTFBObUwrUi9FOEpjbjdwRkQxdUQ4c083cFQrUDlN?=
 =?utf-8?B?L3NaZW9ZUmdFRGVOYk04S2U2bVRQa3FDcHBZVUd0cE5YYkVRVVFrOUxLM3VL?=
 =?utf-8?B?Rlk5dS82bmE2WkY4ZDFLeHdaY21mWExHZm42Z1JFU1YwRnhGRUcvdVEzMkhm?=
 =?utf-8?B?OE5hcDYveGlHcVpxdFJxTE03QVdxUnhac2NPTkdOcTBJRkF4cTdGWjUzNHJK?=
 =?utf-8?B?Y0NpYzRHMzBzd1p6VlFXVWdNVmJubHovdnp6cjdkbGxLWWtyU1V4SFNWV0dV?=
 =?utf-8?B?N0tldExuZHh5c1JhL25yZkRLTjRacjZRcFB1dTVEUElSNFZQZm5mdzY2Z0pv?=
 =?utf-8?B?ZUs0VGRDQzY2Q0ZrODJYZlV1N0loYWJrZENIbEpCN1hpeE43WWwvREgvRklL?=
 =?utf-8?B?b3dqcTNRSWJmTG1RYjIxOERlWXh5ekF3TnlxVjZldW1xQWZHUHpLbGZKSnhP?=
 =?utf-8?B?WXBydHNnSGJXWmZKZ3hKTUxYT3Y4bm9SZUhvSDI1TVhYdW1WZVRGZm1xaStQ?=
 =?utf-8?B?Mmk4SWJPaTNGem4vQkZadDd0d1IvZXVkT1FmOGcwd3VPaXlmWHVqS1Vpdmxj?=
 =?utf-8?B?Zm4vVXFGK3JqdFMrUFFVbDdrMlAyM3ZiMHlIWkhCWGxEN0dzcHhQdFIwWi9T?=
 =?utf-8?B?Zjh1YUtzdmo4YTgrSHYzU3k5dVV5dnZwVUhLbDYwQ1hoU0JxTFBabHIyWlB0?=
 =?utf-8?B?STQrOTJZcXRNWDZUMmlQWlVmUWVrOEVWMlM4cUJnRUR1ZDZNT1YxMlhWQm1T?=
 =?utf-8?B?ZnZtZGcxLzFjVFhaVWZYVjNHSWl5RWg4azBWcCtva0RXSnRIS09yZldIbmM5?=
 =?utf-8?B?SUJ3WlRrM3YrVE1pOGltbmpqa1RBOGozOXhYZzlJK2V5aW1QMTV6RXFyWGJT?=
 =?utf-8?B?Wi9sU1Nta0dCbVZ0ZVpXbUJ1VEhmVU40NjdMTDZuVExyYmRZQ0k3YUlNR0NJ?=
 =?utf-8?B?YTV2Rm9TL1FSZHpKaUNHNHNkL1NOZ2xKTjhzN0pBMXhPODdUSEFsaFB5Qng3?=
 =?utf-8?B?NnhuUTJUN2dibUIzbGIvWk9XSy9zc2cyNVJVRlcxclVWOEM5eUVwSkpSc3Rt?=
 =?utf-8?B?UmtGS2VlK3NTN3FVN2J1V1R1OHZaNFNhZ0tudUNDUWZQZ1RzNysyTGt1c0cv?=
 =?utf-8?B?SHF5Ty9mcDJ4RUNCSG1mOUVKb002ZzZMR0FxOU1YVDUwMTdWZWlhRmIyYmJu?=
 =?utf-8?B?NWtVaTBzMmIzQnF4dDMyM1hGMkFpbFg2UmR5L3g2OGxFTXlhb0M4WURQRm1F?=
 =?utf-8?B?UHZJRlJGNXpndExlQ09IOEJnemRMa1h3dDlJTjkxWnorRVpKR2c4M2NtZzF5?=
 =?utf-8?B?aTllWFAwTGhldmFabFgxNXdYczRWRkFKTkpESGFOZTFHVFVucHRYRUprdksw?=
 =?utf-8?B?Q2hHM3pJbWRWcnM1NUlFZEw3Z1d6ZExkRXphUnBqS3FsNzZ6MmVsaXZGZXJJ?=
 =?utf-8?B?cXVKT3ZLcEVlTzNFdkdMV3BKUTQxbmR1Yk5ZN2Y4UWM3cDlBcVJBdzVRSStz?=
 =?utf-8?B?QXVmUDRmTUEyS0V0cVVLMngxMlNJajh4YXpxR2lwbUE3OEV2TVQ0MjhHd2dU?=
 =?utf-8?B?Qk1VQTlhV2hPU3cyYTV1amFicmd2SXM3VTJFOE5wWmc1cWJKSUNGaEJCZlJD?=
 =?utf-8?B?UHdFTlJYZ1pySGNkM1laNnErdlBJcFA2dWlXTjJwNU0zajBoTnpzVU9KdmdP?=
 =?utf-8?B?dzZ0TzN5azNOWE5nYVk3elhsOXVCYlcxV1BqOGtmS2IrU2owdzRrQm5UNFB4?=
 =?utf-8?Q?ve4mgF4h0xfvWdzZ4v?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b57a37bc-3d4f-42c2-d73b-08df66d5a550
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 00:33:09.7393
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wW2JsMy00zcdxiEirn1SxU+KC34c0HrTxbBrbFDPI7fYchiclBvyKn+kQm101/GwT3QpzaiQVXLJOfm9kyg30Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOP286MB4432
X-purgate-ID: tlsNG-c1860d/1798677194-CD34D87B-1D207087/0/0
X-purgate-type: clean
X-purgate-size: 1984
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+ID4gLS0tIGEveGVuL2NvbW1vbi9LY29uZmlnDQo+ID4gKysrIGIveGVuL2Nv
bW1vbi9LY29uZmlnDQo+ID4gQEAgLTE0OSw2ICsxNDksOSBAQCBjb25maWcgSEFTX0ZBU1RfTVVM
VElQTFkNCj4gPiAgY29uZmlnIEhBU19HRU5FUklDX0NQVV9UT1BPTE9HWQ0KPiA+ICAJYm9vbA0K
PiA+DQo+ID4gK2NvbmZpZyBIQVNfR0VORVJJQ19OVU1BDQo+ID4gKwlib29sDQo+ID4gKw0KPiA+
ICBjb25maWcgSEFTX0hXRE9NX1NZU1RFTV9TVVNQRU5EDQo+ID4gIAlib29sDQo+ID4NCj4gPiBA
QCAtMjI4LDYgKzIzMSwyMiBAQCBjb25maWcgQUNQSV9DUFVfVE9QT0xPR1kNCj4gPiAgY29uZmln
IE5VTUENCj4gPiAgCWJvb2wNCj4gPg0KPiA+ICtjb25maWcgR0VORVJJQ19OVU1BDQo+ID4gKwli
b29sDQo+ID4gKwlzZWxlY3QgTlVNQQ0KPiANCj4gV2hhdCdzIHRoZSAobG9naWNhbCkgZGlmZmVy
ZW5jZSBiZXR3ZWVuIE5VTUEgYW5kIEdFTkVSSUNfTlVNQT8gSS5lLiwgYXMNCj4geW91IGhhdmUg
b25seSBBcm0gc2VsZWN0IEhBU19HRU5FUklDX05VTUEsIHdoYXQncyAibm9uLWdlbmVyaWMiIGFi
b3V0DQo+IHg4NidlcyAoQUNQSS1iYXNlZCkgc3VwcG9ydD8NCg0KQ09ORklHX0dFTkVSSUNfTlVN
QSBpcyBpbnRlbmRlZCBhcyBhIGNvbW1vbiBOVU1BIGluZnJhc3RydWN0dXJlIGZvcg0KQXJtLCBS
SVNDLVYsIGFuZCBQUEMgdGhhdCB3b3JrcyB3aXRoIGJvdGggRGV2aWNlIFRyZWUgYW5kIEFDUEku
DQp4ODYgWGVuIGRlcGVuZHMgb24geDg2LXNwZWNpZmljIG1lY2hhbmlzbXMsIHNvIHNoYXJpbmcg
dGhlIGNvZGUNCndpdGggaXQgaXMgbm90IHN0cmFpZ2h0Zm9yd2FyZC4NCg0KPiA+ICsjaWZkZWYg
Q09ORklHX0dFTkVSSUNfTlVNQQ0KPiA+ICsNCj4gPiArc3RhdGljIGlubGluZSBub2RlaWRfdCBn
ZXRfbnVtYV9ub2RlaWQoY29uc3Qgc3RydWN0IG1lbWJhbmsgKmJhbmspDQo+ID4gK3sNCj4gPiAr
ICAgIHJldHVybiBudW1hX2Rpc2FibGVkKCkgPyAwIDogYmFuay0+bnVtYV9pZDsNCj4gPiArfQ0K
PiA+ICsNCj4gPiArc3RhdGljIGlubGluZSB2b2lkIHNldF9udW1hX25vZGVpZChzdHJ1Y3QgbWVt
YmFuayAqYmFuaywgbm9kZWlkX3QgbmlkKQ0KPiA+ICt7DQo+ID4gKyAgICBiYW5rLT5udW1hX2lk
ID0gbnVtYV9kaXNhYmxlZCgpID8gMCA6IG5pZDsNCj4gPiArfQ0KPiANCj4gVGhlIG5hbWVzIG9m
IHRoZXNlIGZ1bmN0aW9ucyBuZWVkIHRvIGJlIGxlc3MgZ2VuZXJpYy4gVGhlICJtZW1vcnkgYmFu
ayINCj4gYXNwZWN0IG11c3QgYmUgaW4gdGhlaXIgbmFtZXMuIFBlcmhhcHMgcy9fbnVtYV8vX21l
bWJhbmtfLywgYXMgdGhlIF9ub2RlaWQNCj4gc3VmZml4IGFscmVhZHkgY2FycmllcyB0aGUgTlVN
QSByZWxhdGlvbnNoaXA/DQoNCk9rYXksIEkgd2lsbCByZW5lbWUgdGhlbS4NCg0KVGhhbmsgeW91
LA0KSGlyb2thenUgVGFrYWhhc2hpDQo=

