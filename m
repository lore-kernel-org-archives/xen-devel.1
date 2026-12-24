Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6F1606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=oYbhkfPk
Received: from list by lists.xenproject.org with outflank-mailman.1547600.1722226 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdRl-0007DG-8e; Thu, 24 Dec 2026 07:41:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547600.1722226; Thu, 24 Dec 2026 07:41:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdRl-0007D9-3s; Thu, 24 Dec 2026 07:41:09 +0000
Received: by outflank-mailman (input) for mailman id 1547600;
 Thu, 24 Dec 2026 07:41:08 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xgdRj-0007D3-5U
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 07:41:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgdRi-008bL0-Ih
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 08:41:06 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2ccc57-8faa-0a2a0a5109dd-0a2a4509c9fc-42
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:41:05 +0100
Received: from [52.101.229.103]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2ccc8f-be1a-0a2a45090019-3465e5677070-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:41:05 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYYP286MB1713.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:112::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 07:41:00 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Thu, 24 Dec 2026
 07:41:00 +0000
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
 b=A2xNu733oyqgKmgIAXw7XOALA0RVNfBFGjqg93Hxc+2C02L2Iwa+q45Npk2ItlMG+mlEu0fOhy7qNe9VyS2Q2IbPRgmj4SRMaAK+2wJc3eeY7MSrbnq7GkAe/KUel93IHKkkisMvf3zkXls9rSjO6NTx5O5ISH68x6h3x7ktw721mhzbTAaE9jKmTgbk4ZNoWqETgrstRmtxZL8GuHMxBopGbi8CrNxQN/hg196/fjTMsvfbe7TYWtslD2jY7ZLRzUyUAaly1si3qK7h3RgwDnLWqWrDq+s6lRf2uKa7KvrzpBxspL0refu5cr268r8zVmSfSPinYH2aQn7RmCNc/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qYLn8p4WotOGQSZOsxyrVG9qpyDbUIDtTTPyauBTVmM=;
 b=bNtrASoLS1wVtvp2ArDkAkMYkqxyXKORjIJIV8dfd/7nNzRpRObpZ7I24pfgXyNK8rWcnaVOSJa7+ivdqXZcuXLo3ZHTiBwnog+uyp3P9Ydh/vsnDtNNzzAZ4GBSnf4Da7ZeH1Vb3IiWcAvkcVLUp6oii+GdWHDlursmkCZy9dIEfU8Cxj/FkOxPppTm/cnh9DBolp9dxER9BzfoBZOoAwZB+qJSMYuVITadQfYPFhHk8Wvo5bGOxAEwtKihuC3gCJWNQyH68MEYjTDHjtRVLtoYXVYEAQzsloqy40f3f6ziBhMbV/SBi3vT1lJFyzgCgJLK7svX2X8l4OwR7D/p4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qYLn8p4WotOGQSZOsxyrVG9qpyDbUIDtTTPyauBTVmM=;
 b=oYbhkfPks5YITTRQwXde+A+DIBiPIv8QOdyQfUZbV5IZ2oLnp9qtbzvwbem4/Qi/1fIAV4Nq7k42vSPFnD1Ax45EeJ+SQCeSm+HiFjg4EKvVhZaGmX4aKMrGxOvBAF8VExJaU72Hi3t94RZVAGFZsgRiKJA7P77nH+vXOn8gVwM=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, =?utf-8?B?5bKh5pysIOa2vOS6jA==?=
	<okamoto@valinux.co.jp>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: RE: [PATCH v4 06/30] xen/arm: Enable PCI passthrough on Device Tree
 NUMA systems
Thread-Topic: [PATCH v4 06/30] xen/arm: Enable PCI passthrough on Device Tree
 NUMA systems
Thread-Index: AQHdkT11eo/IS5gdt0Smt9EkraBdFLdpvcqAgAISmhA=
Date: Thu, 24 Dec 2026 07:41:00 +0000
Message-ID:
 <OS9P286MB7222B4EECA48AF65A39DDCAC8226A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-7-taka@valinux.co.jp>
 <eb566ce5-8b9f-d745-82ce-c6246b3fbfc7@kernel.org>
In-Reply-To: <eb566ce5-8b9f-d745-82ce-c6246b3fbfc7@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYYP286MB1713:EE_
x-ms-office365-filtering-correlation-id: 9cb6b3ea-5e86-4797-ca61-08df6191412e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|38070700021|10067099003|261022113327099003|261022075727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 lfjNP2cHetltEMk3U+S3/aF9rAbSM56DZ7RdfsbLEHLST4EmBDLqLlPqmNLhOcSVRjNtz8B4Ull8mWoqN3JPgMXmNQAkuk/3CWA9/KzUvlL2cw8MBNqZynpDeWhT8l67OkWCFZ2koHV6+uWaQ3k30wulFjTxSiDOEGAI13EYFuZ9U44VLyn7i2CM08LzfNc2F9/bPKOQjHe4Y0neeO7qp6RztZ0KoNjq0yVDA86IFosKs14292TUna/jhmTlNYfohE0ABi9mJeJAqf20GUZn+xe0GxGq3NiLKJritTukyT6RTqnMmvrvRK7PoMUCL8JROCQ1NPFc6mlNrBFxFyRETP7JqIKcmxkuyKSNUBOeN9aBoS0W8JimGiNHk1kD4dIbJjFDvuWOricwweg5BdYH8/TYu1aBI7XTUQa+QpRzCJpmAuI+CEFoTkQmFNPymrR04JZc85+2kNB+PjVgbquyh9Def4djvWTCwkHnJ/JP2p7bXDOTezhr+Nz5956VnDmFCPya6H1kNO2YtocLfXdsrShhlEhs/Xvkcv8Snczv0BBmW4Tda1fKmIoZz/QKA7xMMsoUUmhI/n1LZ7YW+61GlZgdvYvt8bTMPZYxJpmnwHck7KkuSOvUqfpuz0g+j7EhhCBJnc2ueL0W7cprOlrX8ZJi97Katduti9hcLQV+HFY+tQ+p5SlQ58Sv1wZk88mnkrjQRn2PVELKXiP6AIjyCe6QXSsdn8zby8QNCtWXzag=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261022113327099003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S0hnNUhUeStXU0xEd3dySkVCT0JBdTZBTFY5dGplQmdHQ3dLWnhmNDRmeVJw?=
 =?utf-8?B?cUZGVFlocjdYcHFFU3NIc2xBZVRmc2V3bGtZeWN0VXZERXdGak40SCtEQUNv?=
 =?utf-8?B?ZEtVdzg3aEprbVpiMEYxTEhzeEFxRGIxUkpEZmZ0UlZLODc0RzhmZFRNaVU4?=
 =?utf-8?B?VVhHZFlNSC96R0laNVpsUjl3WkV6a0VsanVhcG1SZkZWZU4weTlMdjFsemts?=
 =?utf-8?B?SkhUN0JWNnBlV3hIR1FMMjBqZEI2SXVmREhhcDFlaG9DS0MxbTFXL09lRDNM?=
 =?utf-8?B?RGx4eTdpZm5vYWxXNzlvdktLVXc1U0RUN1VhVVd4SnVDTHdhRmxRWmxTb0s0?=
 =?utf-8?B?bjFSQ1JSbUFKTGpaTHA3QjJ2N2ZGYTRseDVCV25Lb3IwQWluUVdxamovTERt?=
 =?utf-8?B?NXhsVE1FMHZwTWh5UVA1Yng0VHpEdjdJRUN3bGxpUWtxdkxPR0FtV214cmcy?=
 =?utf-8?B?amZzb1I3UUFQMUV5TzQwcWtvMWFtbFlkejJRbHJuSkplTTY4QkV6N0RSR3pS?=
 =?utf-8?B?SzJHVzU2NnM3MVQ5UU5NM0ZNbFBMK2thSVk0eVYzMmlrangrN2k1S2ZLTGVt?=
 =?utf-8?B?T1ZTbU8vd0dqTEt3KzNIbHRzTGtweGNNVkxFZFBKd0pkMGdzQ2NPT0V3YjZH?=
 =?utf-8?B?NDZKTDVSVmh5Wmxxa0p6QXk4UmNBR0dFOVdwK0tlSUg5aHIrWXNVN3IzdzY0?=
 =?utf-8?B?R1ZZSUJ0UmVHYjEwcy96VkUxbWJybVR6TkNPd2lEVTRFMDRSMk1ySlRDaGoz?=
 =?utf-8?B?VUEyZFQrMFFCTXhBZ0hnRm0rZEQvNVZJUEN0d3FIVlFKWXBaYjYvWnRUYmtQ?=
 =?utf-8?B?YjhFSnlORzlPd2dsQW5KRXNPeldkaXVMRU0rN3IzRHJpa3grZjU3NVIyb2lC?=
 =?utf-8?B?WTdXSU0zN1ltWkVmRGxmdC9zS1MybWowMTBWQ0hKVFlLMDJrcnZkeTJwZEFX?=
 =?utf-8?B?TEZoSGMyTHgyUHdITGduVmlFTU5QbG1VUnA5VmNESHBvK1BlWjA0RWNlV2Ju?=
 =?utf-8?B?UTZEZXMyczk3VjdITTYxdEdOdmZsaFRUSzdLa1p1NGZ2TldMdVUvNy9hTnVF?=
 =?utf-8?B?cERsQTdyKzdpZ3lSOE9kRVM5YWZUeERhYklKejlNL25mMm9SU2g2bG16Qnlw?=
 =?utf-8?B?bWNLbzFIZUlsaHNFS2pmMmdOTnJ5MjVOUnFkYm54aXdKNjhDNVFIMFVhRUNY?=
 =?utf-8?B?eGJ1cHpRWDZWMTlwUWNVb1hSWGZlbGY2aElJeGRPaTJ6em1ndFVxOG1vSHNy?=
 =?utf-8?B?UWJhMzlWZDlTTkNLWldEMTc0WGdwODEvUEUxclhyY28vM2FuUzBMRkVFUmNa?=
 =?utf-8?B?TGk2Szl3WFcrUjlPbkFMZkJrRm4zc1JhalBkb1cwNXpzSURuQVZxNU4rTGo4?=
 =?utf-8?B?RXV0Rmh3NHJDSzNaa2RRaHBPSmhzQitkZzk3VlcxMHVQdXQ2TzN0M3RXTmlS?=
 =?utf-8?B?M1NFVVJhMXBVTHRJK1Q5aktKRzNTMklHTFNvYWtELzhCU0g1a0hSSHBCZ1dS?=
 =?utf-8?B?Q3R2cENwSU5GVk1DN0JWUklVNCtTbCtibUIvclJzTkFrRVkrY3d2OWJyTHZX?=
 =?utf-8?B?WVJnNFdFcVBNL3NyeWJvQldvaTNIQWpHN2NSeXQ5YVVaallZU3lQOExjSW9i?=
 =?utf-8?B?RWxvMTl6dFVibnljNk54Vmt5MUUxdkxTMTFObXNxQ29ObGV6ajRianBYcERK?=
 =?utf-8?B?NFBHYUNnWXFQUjQrQ29pOVZZWWcyUkc5TENvWVlYNWVkbnUvY0xUc1pRbFVp?=
 =?utf-8?B?M2t0MHgxTGJUT3hWdVJSWTE5dnFoRUhJZUh6Zjd6UWV5eWFRK2tVZWZzNjYv?=
 =?utf-8?B?UE12Sk05SnhXR3lwVmtMOFdyNmxLOGFabkdnYVRpSGZ0UzdPWTcwSFVxYzgw?=
 =?utf-8?B?UjkveERTd0dWejU1Y1dNT0xhempPUU1QQXkyTzNkVFpDWjgwUklpMlkwTk5N?=
 =?utf-8?B?Y1VxZGVHVCtiOXBjTTJBVGx4SGE3UjRHNXhWSW00WUlLNTBwbWJCZVhHb21C?=
 =?utf-8?B?Y1EyRWlKZ1UrOXRCdXk0V093T1VyQ0grdE5UaWVpMHdPbWw2UVRORkN0Y0J1?=
 =?utf-8?B?cVlVcnhwVnJsbWpla1J1OFFSNTIrL3NoNi9VdkFGNXBkZzBQb1pIVjFSQURx?=
 =?utf-8?B?RGdUbVRtbHZjNjJ1R2VxTmJ0NnRRZjNDRFZibmZualF6WDhDUE5LK25ETDll?=
 =?utf-8?B?UUwveTNDdlIxRXpNU2RpTkRUNWg3YitIa05zSFIxZ0pMSVVnRCtEL2dSQnp4?=
 =?utf-8?B?R1FUQTJzanZIZitLbXBHQ2tMMU9OWXZzOWFFeEF6ZFgzQnNnZm1uczU2NFdZ?=
 =?utf-8?Q?IgOTGSkXc4GA0VYhPv?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cb6b3ea-5e86-4797-ca61-08df6191412e
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 07:41:00.1027
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MyLCV3FZzW0QnVAMI4Ks88oDTOTDg9XEiL0VDx0xYsBp7QHrt6V5a3F6fSc1UxJBvqNU5EzaiVI3/nToREpJoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB1713
X-purgate-ID: tlsNG-bad1c0/1798098065-FDC6D034-7C48186F/0/0
X-purgate-type: clean
X-purgate-size: 2682
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU3RlZmFubywNCg0KPiA+IC0tLSBhL3hlbi9jb21tb24vZGV2aWNlLXRyZWUvZGV2aWNlLXRy
ZWUuYw0KPiA+ICsrKyBiL3hlbi9jb21tb24vZGV2aWNlLXRyZWUvZGV2aWNlLXRyZWUuYw0KPiA+
IEBAIC0xNyw2ICsxNyw3IEBADQo+ID4gICNpbmNsdWRlIDx4ZW4vbGliLmg+DQo+ID4gICNpbmNs
dWRlIDx4ZW4vbGliZmR0L2xpYmZkdC5oPg0KPiA+ICAjaW5jbHVkZSA8eGVuL21tLmg+DQo+ID4g
KyNpbmNsdWRlIDx4ZW4vbnVtYS5oPg0KPiA+ICAjaW5jbHVkZSA8eGVuL3N0ZGFyZy5oPg0KPiA+
ICAjaW5jbHVkZSA8eGVuL3N0cmluZy5oPg0KPiA+ICAjaW5jbHVkZSA8eGVuL2NwdW1hc2suaD4N
Cj4gPiBAQCAtMjMxNSw2ICsyMzE2LDYwIEBAIGludCBkdF9tYXBfaWQoY29uc3Qgc3RydWN0IGR0
X2RldmljZV9ub2RlICpucCwgdWludDMyX3QgaWQsDQo+ID4gICAgICByZXR1cm4gMDsNCj4gPiAg
fQ0KPiA+DQo+ID4gKyNpZmRlZiBDT05GSUdfREVWSUNFX1RSRUVfTlVNQQ0KPiA+ICtzdGF0aWMg
dW5zaWduZWQgaW50IGR0X2dldF9udW1hX25vZGVpZF9sb2NrZWQoY29uc3Qgc3RydWN0IGR0X2Rl
dmljZV9ub2RlICpucCkNCj4gPiArew0KPiA+ICsgICAgdW5zaWduZWQgaW50IG5pZDsNCj4gPiAr
ICAgIHUzMiBsZW47DQo+ID4gKyAgICBjb25zdCBfX2JlMzIgKnZhbHVlID0gTlVMTDsNCj4gPiAr
DQo+ID4gKyAgICBmb3IgKCA7IG5wOyBucCA9IG5wLT5wYXJlbnQgKQ0KPiA+ICsgICAgew0KPiA+
ICsgICAgICAgIHZhbHVlID0gZHRfZ2V0X3Byb3BlcnR5KG5wLCAibnVtYS1ub2RlLWlkIiwgJmxl
bik7DQo+ID4gKyAgICAgICAgaWYgKCB2YWx1ZSApDQo+ID4gKyAgICAgICAgICAgIGJyZWFrOw0K
PiA+ICsgICAgfQ0KPiA+ICsNCj4gPiArICAgIGlmICggIXZhbHVlICkNCj4gPiArICAgICAgICBy
ZXR1cm4gTlVNQV9OT19OT0RFOw0KPiA+ICsNCj4gPiArICAgIGlmICggbGVuICE9IHNpemVvZigq
dmFsdWUpICkNCj4gPiArICAgIHsNCj4gPiArICAgICAgICBwcmludGsoWEVOTE9HX1dBUk5JTkcN
Cj4gPiArICAgICAgICAgICAgICAgIiVzOiBpbnZhbGlkIG51bWEtbm9kZS1pZCBsZW5ndGggJXUg
KGV4cGVjdGVkICV6dSBieXRlcylcbiIsDQo+ID4gKyAgICAgICAgICAgICAgIGR0X25vZGVfZnVs
bF9uYW1lKG5wKSwgbGVuLCBzaXplb2YoKnZhbHVlKSk7DQo+IA0KPiBUaGlzIGlzIHJlYWNoZWQg
YXQgcnVuIHRpbWUgZnJvbSBQSFlTREVWT1BfcGNpX2RldmljZV9hZGQsIHdoaWNoIGFueQ0KPiBn
dWVzdCBjYW4gaXNzdWUsIGJlZm9yZSB0aGUgWFNNIGNoZWNrLiBPbmx5IGEgbWFsZm9ybWVkIGhv
c3QgRFQgdHJpZ2dlcnMNCj4gaXQsIGJ1dCBwbGVhc2UgdXNlIFhFTkxPR19HX1dBUk5JTkcgaGVy
ZSBhbmQgZm9yIHRoZSAiZXhjZWVkcyBtYXhpbXVtDQo+IHZhbHVlIiBtZXNzYWdlIGJlbG93LCBz
byBpdCBpcyByYXRlLWxpbWl0ZWQuDQoNCk9rYXkuDQoNCj4gd2l0aCB0aGF0Og0KPiANCj4gUmV2
aWV3ZWQtYnk6IFN0ZWZhbm8gU3RhYmVsbGluaSA8c3N0YWJlbGxpbmlAa2VybmVsLm9yZz4NCj4g
DQo+IA0KPiA+ICsgICAgICAgIHJldHVybiBOVU1BX05PX05PREU7DQo+ID4gKyAgICB9DQo+ID4g
Kw0KPiA+ICsgICAgbmlkID0gYmUzMl90b19jcHUoKnZhbHVlKTsNCj4gPiArICAgIGlmICggbmlk
ID49IE1BWF9OVU1OT0RFUyApDQo+ID4gKyAgICB7DQo+ID4gKyAgICAgICAgcHJpbnRrKFhFTkxP
R19XQVJOSU5HDQo+ID4gKyAgICAgICAgICAgICAgICIlczogTlVNQSBub2RlIElEICV1IGV4Y2Vl
ZHMgbWF4aW11bSB2YWx1ZVxuIiwNCj4gPiArICAgICAgICAgICAgICAgZHRfbm9kZV9mdWxsX25h
bWUobnApLCBuaWQpOw0KPiA+ICsgICAgICAgIHJldHVybiBOVU1BX05PX05PREU7DQo+ID4gKyAg
ICB9DQo+ID4gKw0KPiA+ICsgICAgcmV0dXJuIG5pZDsNCj4gPiArfQ0KDQpUaGFuayB5b3UsDQpI
aXJva2F6dSBUYWthaGFzaGkuDQo=

