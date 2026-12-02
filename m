Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8600606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=wrdkQCwz
Received: from list by lists.xenproject.org with outflank-mailman.1509296.1701937 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYbe6-0005Lj-Tp; Wed, 02 Dec 2026 04:08:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509296.1701937; Wed, 02 Dec 2026 04:08:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYbe6-0005Lc-Qb; Wed, 02 Dec 2026 04:08:42 +0000
Received: by outflank-mailman (input) for mailman id 1509296;
 Wed, 02 Dec 2026 04:08:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYbe5-0005LV-NM
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 04:08:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYbe5-009n5o-3o
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 05:08:41 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0f9998-bab6-0a2a0a5309dd-0a2a4504d004-30
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 05:08:41 +0100
Received: from [52.101.125.78]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0f99c6-b57f-0a2a45040019-34657d4e8373-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 05:08:40 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB851105.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:512::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:08:36 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:08:36 +0000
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
 b=cfoJzAXne2Giv+rHPK+wPqSqCyMZcogh6FHLh1hTYnoltpWcZnL9qTRO1hzrEZhUScVfRT3Lgw6W6HqoFsaTh50KGvcpvSioxE8ZvIeMY75v6a3JHBennqmPmXxxMGvlSA6VuqxL70TBEdXFdkKcWX3nU4vbE/wZgGDeBt90XOndGRcjxtfibi0H6h8EVMpreMEl30TfRcqPd93FApy58KW66LeXgndJuM24WQeWN1DCqlLb8ycaTVyA0dIOnxQQWgwn7F5TLYjaCwBgLf/cIJuWEl1A1hf6AFpWvmARu5xW5HnvKM19cTPaOV1ArfM8yCfKa3rfxjpdW7fL3kjO7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TWtnhxcj3m5CJgHsIx+WpoLO+5cyrD17FEyg++KEnew=;
 b=oy3n4Nm9TZdIlADJFKFfpw8F/PZsBHqpRDVBQPjzwEEQX/oX4Vags9G1lJDtbp2C2Yy6S/i5TxT2YsFn37QyQ7bw7R1+L3/LmGPIxW0Z7MkhYgVmmUI+0JuRkqj/Uy2dg9C8pgGbNDYwgNmcC3+WBI68F/XKajJ4aJE0xytqFlyA2gqAt+fAzuyG9VhKUGx7bVbgHxZHmWhjskp+1fwlLcsLnbnSg1CsgwOF2UA7Ldky2ZxjIavbBAnRKjHMrTSnyc/SzuxVgrkdai2QzkaTSjr4kWlRbT/YYpNoANvXivQaiygVEZZBP9CU/ByMmZXjK7YHtF5OsUXYTi2zb0dMlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TWtnhxcj3m5CJgHsIx+WpoLO+5cyrD17FEyg++KEnew=;
 b=wrdkQCwzIMaVGaJcV+B3LjBZziFFHbTTzy1fnAyJ2QGQCWxUYMQZWJn5lAS/f5ZLU53mJs5RKi5xVvBzBV4JYm1rLtSKEBF2l0VA8fJx3DBdwoxKBbHSecvJXnFD54PZojgZViqfsfGxGHspB46L71y4a/CY5Q0Q4H4n8yB7lzE=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: "Orzel, Michal" <michal.orzel@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: "jbeulich@suse.com" <jbeulich@suse.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH v13 5/5] xen/acpi: Do not pass ACPI PPTT to Dom0
Thread-Topic: [PATCH v13 5/5] xen/acpi: Do not pass ACPI PPTT to Dom0
Thread-Index: AQHdgJhJ7o0SGhAB/kGCO4z6V9okP7dILzoAgAD0eEA=
Date: Wed, 2 Dec 2026 04:08:36 +0000
Message-ID:
 <OS9P286MB72228840AF7321A3093237A1824C2@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261130065721.95202-1-taka@valinux.co.jp>
 <20261130065721.95202-6-taka@valinux.co.jp>
 <feb61c22-1bc4-401c-a4ae-c5a676fa4895@amd.com>
In-Reply-To: <feb61c22-1bc4-401c-a4ae-c5a676fa4895@amd.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS9P286MB851105:EE_
x-ms-office365-filtering-correlation-id: 953b5861-6ff0-4249-f342-08df5029f06a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|56012099006|10067099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info:
 NCYbQpvaAsFe/LVBPSUid3LaKke8k3XCj0x6RVgUzUn0PBa+PScsmNP2b05s2kFe1dlIql6kMyQDS55tLBXbnDbPqzLzIxfGlXtxXrVrMmG57p1tAV4b17HMM7utHd6o/EOpindLueon9m+UxAlR915EPeOfc6Tns8/oas0CLa+LWj8wQx6qfEz/VkLFgvfJbYHtQRul2jNIiC53tMdcJOoSCN3ScPmP9bDevx6M4Tr/MPgG4/CEmqbYwhOmdOxROTA4lRD/0nWVHer+3qEZjkakZ4XojfM9BGqOfK0CeFeqBhV/WB5qUTsL1ID9D7E0mmAV16//kTIwDsflEhsm/R/bQqh+9TbkiY5f9uP0CUP9bRXQ1iwS+Ubwh1B7zbQj73mRvHrE/VrG7+p9odOdaOywvczXPtlzs6xyWYS6o0GopmpOcXi203FcmInn53loPc8L7eTpRhsKXk20a2814HtOEezf0mk0l3mB/wEZdRUvrOLfO9TbEHF0qa81xG6mqFy3ETOgcPXBxbiWu6Mx6nXz0svLHa6rIStbKjx6x3fQxGwfjseH1cPbpL1EWMJHk9RYYWBU3PWO927YMCAQmn/azpgtPLG7qnYa7WJYr4j1AgfHyKPIamaYQ6F78kiDp2S7DjK/dEmnU0ChKL2ytzYAkhzgytBFu4WpxToLwUhKimdVhzhgB5B8fIwMWltYkiyMOyDq0HbhCi3asoH6duifWPxLuxv+4JDTvfeCBig=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(56012099006)(10067099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bVJVR2Q2S2Fyb3NwSWNDZjI3dEEzUEdpSkI1OVhheXFQblRwU3dyeEtwM2t3?=
 =?utf-8?B?ZC9oYXg0cW80YnAzRTA1aG5aNjVMWHVGUHZEMTBERjZMOXh2RUkxOHFHSW94?=
 =?utf-8?B?NFRnSXhVczVSNlF3dlR4S3Y1REgyVjRQSVdKeFM5SERBWXNsS1VxUWJsZity?=
 =?utf-8?B?amFqbzNLUURDWjFMTzEzZFlnQkdJZEUrVlpuallLTGU3aGhKdCt4dkpDaGEw?=
 =?utf-8?B?RmRoREtaUDNKMXhlTUg3QTZRbVBLaFpCcEVhSEYyU0RYMnJvREVZMjZZd0dv?=
 =?utf-8?B?THN0UHhTMjlOZEFyQjl5MHhKbkh1ZzFLVnZVMFZNbFJBcE1tKzM2c25iQTNL?=
 =?utf-8?B?ZGxSOUZLTmV0MXFsTTVocHpueFErWVNsMkFIZ1VEOXMyYVhkVSs4cTY0WTlP?=
 =?utf-8?B?Nkx2TnJXa2ZaaVhiL1liWFVHSWJjN1hOaElWbWtPMHJpYWZNTzcxemdON3oy?=
 =?utf-8?B?d3RnRTVMT0J0RmJLemdZWEkxaU1seXVZWEQvWE16UVhzMWJpU0Q2Rjh4N29W?=
 =?utf-8?B?SFJxRngyVzN5L282OTZZeXNSaG9BUGQ3ckFrR21BQTRFT0NBWGxKY05VUVox?=
 =?utf-8?B?YldDU1J5eFdjQlYrYmxibkJNTFpITDJVaGdOWnoydGppLzgyY0U3b1IwbGRS?=
 =?utf-8?B?VlNFajgwOXJPbndQZUsvanBHVW1YaWZIZEw1alN1N2VDTzkwTXhYMHQxanlk?=
 =?utf-8?B?Wm1QcnhLQk5qN0poazZwUlQ5ZGdVaWtLTzFnclFWZzNWL1pYUU5UVVdEbC9j?=
 =?utf-8?B?Z2lQVE1HUWFTMGVpREhMVUJQa3RSN3JKNC9yK3RockJjQnYzYllpQTBwazQ3?=
 =?utf-8?B?bCthV0JZaG1RQXdVOG50MU5sNkdzYmhGQ3lwMVk1cDJ0OUxKaTRMTnZ5TWFp?=
 =?utf-8?B?dXp4VUZWRFQxWXRueFpBUXlPdDFsYk5SeWdtUDlDOG5YOFBEbDhYemZzcTgr?=
 =?utf-8?B?djlXck1WcFZ0MlMxdlV2QzJqYmRvN3QzK3JjREpTeS9NNXFFNnNpNnN3WFJw?=
 =?utf-8?B?aHNTQ1hDaXJaUXVVanUrem9MOFFtVUVsU3FYMHdpV05GNERWcElTaklVT0RB?=
 =?utf-8?B?czlZdy81SENZcHlSYWt4SXZwR2ExMTk2OEpXbXhIeUhabHhvRjdVdE8vTW5Y?=
 =?utf-8?B?VEhNeU5IL2p3bDkzWnFGL0pIdXc1TTFxU0RvWXlsTGxSVXVkaWF3Vk1nZ0ZE?=
 =?utf-8?B?TCtMeDF5U2dyc25oSng4V2NKZ0xtUkJZbEc1UGhLUVNMY0xlWFJZbUx3WlJy?=
 =?utf-8?B?b0RlV1ZVYnJ2ZGg3MFZVbjZMeXkzb3dBUFZuMmw0Q1hwcllmZUlScWd3ZGc3?=
 =?utf-8?B?UnZhbUlraWhKLzJDL3QyQW9TV3ArODcwZjBhV3VmVGhudlN0anRqN1ZEYnk1?=
 =?utf-8?B?VTNSSHRqbCtENC95L09sait5c1dEUVN1VjRuRkNycUdhMVhwSHJBeWVDbXV2?=
 =?utf-8?B?MUlacUMxOEJGTDZUbVprczd2QWZkU1lWR0NheHRMZzNZM1Bmb0dTQkZuZjVI?=
 =?utf-8?B?bUhndUlFU3FHYVN2WmZrTEs5cWpHSitBRlJUbTBMcFBGdWJGOHdjU3dCaHlU?=
 =?utf-8?B?YkhHZ2tKSlk1aU5xNGxJMUJhNS9mbjFGQjZoRkZSMW9pTEFNVU01ekxIWWF5?=
 =?utf-8?B?TDlGcFFBalZ5Q2w3c1NhdzdwbUE0QmZBSFdVWGZzdzM3WDlMZ2lqV1lkdW5C?=
 =?utf-8?B?bU1DOE5ORWVLYjc2TXoxYTZKdnVRdzdZckNrK29kQXhyenlZc29jbUIvd21T?=
 =?utf-8?B?bWtjSXFvZVZJWmNPOVp2dkRHN3pES2tOeVhoRTBDcFdiK0k5RlkvZVN4S2lW?=
 =?utf-8?B?S1FpNHM3b0pYeVNQcDJMaDNBK0krZ2x0WGVaVStVay8xK1FmcFJnMTR6QTQ1?=
 =?utf-8?B?MnlXTWgvODNNMzcwNENZSDE0SUx5Z1JBY0tIMHZsYXJuMXFFMzIwaGg2blJN?=
 =?utf-8?B?YzJLNlY5Y1QyZWVGSkppbGlhQVlRd0hzY1pJNzcydGdSRDRMSmhEVjJ2bEVm?=
 =?utf-8?B?SFlXNEhBcWZQMFB5SElZdkNIS3U2UklmMTFDdGNhQzNOblNSK1FWb001enVj?=
 =?utf-8?B?dmFoMVdsTnI2NUZxTjlDN2pDZncwOU5LQnF2aFM0T0JWVWhNRkZHSUY5WG9j?=
 =?utf-8?B?Zno5Qm96bVN5d3kvYVZJOEVCUWtSaWhUSGMwWE1URmEyc01GQzlaajVkQ2FJ?=
 =?utf-8?B?cmZUZTFUOWZlVkt3NXRMTmhOOVdERTQ4ZXFCQ0dqTy91aUQxOWI3UjdycWJa?=
 =?utf-8?B?K2VZR3h5amNCK0RzbWJnZlZPT1lhUlEzTWR5V21iejdYbmp4a21hU1l6a0NG?=
 =?utf-8?Q?3hI2CqiQ0m/vpsi+nk?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 953b5861-6ff0-4249-f342-08df5029f06a
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:08:36.7184
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xWgYiaBxgRhB32vlAEoW0Ci6wZ+eU/OywQukTiIxdJmUqGWUiJlH+Uis3xN3StdE44iqZPOC2ey9eT5PLyhpxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB851105
X-purgate-ID: tlsNG-ebf023/1796184521-C06DAB50-4A381919/0/0
X-purgate-type: clean
X-purgate-size: 946
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFsLA0KDQo+ID4gQEAgLTI5OCw2ICszMjYsOSBAQCBzdGF0aWMgaW50IF9faW5pdCBh
Y3BpX2NyZWF0ZV94c2R0KHN0cnVjdCBkb21haW4gKmQsIHN0cnVjdCBtZW1iYW5rIHRibF9hZGRb
XSkNCj4gPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgQUNQSV9TSUdfRkFEVCwgdGJsX2Fk
ZFtUQkxfRkFEVF0uc3RhcnQpOw0KPiA+ICAgICAgYWNwaV94c2R0X21vZGlmeV9lbnRyeSh4c2R0
LT50YWJsZV9vZmZzZXRfZW50cnksIGVudHJ5X2NvdW50LA0KPiA+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBBQ1BJX1NJR19NQURULCB0YmxfYWRkW1RCTF9NQURUXS5zdGFydCk7DQo+ID4g
KyAgICBpZiAoIGFjcGlfeHNkdF9yZW1vdmVfZW50cnkoeHNkdC0+dGFibGVfb2Zmc2V0X2VudHJ5
LCAmZW50cnlfY291bnQsDQo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIlBQ
VFQiKSApDQo+IEFDUElfU0lHX1BQVFQNCg0KT2theSwgSSB3aWxsIGZpeCBpdC4NCg0KPiBUaGlz
IHBhdGNoIGNhbiBnbyBpbiBhcyBhIHN0YW5kYWxvbmUgY2hhbmdlLg0KPiBSZXZpZXdlZC1ieTog
TWljaGFsIE9yemVsIDxtaWNoYWwub3J6ZWxAYW1kLmNvbT4NCg0KT2theSwgSSB3aWxsIHBvc3Qg
aXQgYXMgYSBzdGFuZGFsb25lIHBhdGNoLg0KDQpUaGFuayB5b3UsDQpIaXJva2F6dSBUYWthaGFz
aGkuDQo=

