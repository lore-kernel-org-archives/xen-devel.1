Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EF2606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=UD5PZdO6
Received: from list by lists.xenproject.org with outflank-mailman.1553007.1724448 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj5IT-0008IV-GA; Thu, 31 Dec 2026 01:49:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553007.1724448; Thu, 31 Dec 2026 01:49:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj5IT-0008IK-C2; Thu, 31 Dec 2026 01:49:41 +0000
Received: by outflank-mailman (input) for mailman id 1553007;
 Thu, 31 Dec 2026 01:49:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xj5IR-0008IE-SF
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 01:49:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj5IR-00EW7c-0K
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 02:49:39 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35b379-8faa-0a2a0a5109dd-0a2a4505edb4-44
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 02:49:37 +0100
Received: from [40.107.74.141]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35b4af-6ecc-0a2a45050019-286b4a8de893-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 02:49:37 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY7P286MB7025.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:324::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 01:49:32 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 01:49:32 +0000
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
 b=MIXfAgiXkgaAM4EOpSST+QAwxDvIXIs8R9bnCzCgZ+sa0n13/Wt3ic8BS4xIEjK9vqqAtkcusw9o1lACPdLsnkMELVj/+MYXIT8mSz7HrZBoOTVKyiBst3ypMewUwb2cH0n3DndHGc0pSxz+JF3yGeD8EGV+cQoF34kfQ8qLXDQ0L+RDq6H5lz5Lm56+PBpTAzxtBhGY88y3lZd1ySAs5TyNBrOLrCWX/Cv93f07VIslvp/Nn65wxnz4p2w4+O2CgFUvQnWFJADgqwCqvAIE0/eH5yrOHozPhdswqbCApXGdeykamaIV8ouTz9gD1YhGVMhHhIhZooIkQD0JU/NvRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KDei1MmXq+Ik66TCi6VwhIlzRTP3lvmzrukPYHQiwuE=;
 b=ps73vuLk96PBMsGwadSAeUhaKxqVeLAAykgxZS+n0qeKBJiva26o9oG1F9Vym3ENgOlYk4bWmgjXd88elxw4kc8U/kcVZKgujGjUu2VCMyPYZn1V0mZEwGp2UBocdAjdbfWy8PjaX3mWpjpiVYF+VKzYVoRy5H+UV093wkOeaBjum8whIJpo3rWNuumxb5OowmvEK5al2MN/5Nnl0pEo4FPOqT0qAWKQI4Ka6dZDQlhr7MmmZfsOHej8p19se5BsF7dydPH3PCliyVPx/LwngIa1TNDcEjPgCmCbQf4avTTCbakN8UNN8ptSD+2jLKwugl+ey7BzTlfYTbTQs6ptdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KDei1MmXq+Ik66TCi6VwhIlzRTP3lvmzrukPYHQiwuE=;
 b=UD5PZdO6NAPOpG5yhA6DM4oeakP6c5PK9ude+AhrHr2vTtcWedeKoSJY+oTwW6k354PGKTyuFer+GCI/UlCA1sZ+0l0XqSU17KxlD4IIWrapKRBfTRrL27BtIhyFIzd0+nn+s2xAFgE+f7acJuI3O6OZwJJruYgqZGyE56ZF7m4=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Julien Grall <julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 04/30] xen/xvmalloc: Extend xvmalloc_array() to support
 3D arrays
Thread-Topic: [PATCH v4 04/30] xen/xvmalloc: Extend xvmalloc_array() to
 support 3D arrays
Thread-Index: AQHdkT1yGpadZHxLr0GlOFe+/BFC0LdqbTmAgAv8saA=
Date: Thu, 31 Dec 2026 01:49:32 +0000
Message-ID:
 <OS9P286MB72220BB6EFBBBCCE5B651453822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-5-taka@valinux.co.jp>
 <b281e603-700f-48ec-927c-2bbb693cf94b@aol.com>
In-Reply-To: <b281e603-700f-48ec-927c-2bbb693cf94b@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY7P286MB7025:EE_
x-ms-office365-filtering-correlation-id: 967ebd7a-de50-4939-2e27-08df66e050a4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 ve0QVfd7ArZwnIEwsrY2RbPm1qidd5jNrSmXgqyMof9VkYq7DXTk4s3dwR1h9ow4xW6mAsi0FHR4rtfjm+TFVADRXP9VcGQmmmcb09Wvt5wYbOjIMzYWuMaNXOl0q9tBh2jO8Qvy1uBoYpwVBkc1PtlCCFBtHFalk4OjyH2pp/FAjtSLqQFPhmJbXJ4tLuQP4Na5H+bqOSY5BmBYyzDsyea58iKVDUDHvFnhm84ZIZz0A1x8HKe5IBvU61scFAxzaP3f0ywslQKr0SISJeCwmxjpM5tq53jA4m92V9FRc+6r1wosX6C3rn7h48+3XrrGCDjgJqNTcSAONTLv8J5RotYcta9lvK/qytI/VjetenhVbwtzGzungUm1eUxx0hwax3PbW7mOJG+stNRZ/Fy/Q7dPR5G4j1WUikDX9IJflMCoK9GUa9aIOJh6g8zfyWsqopFCOjvfkT/2c5vwo8aweVJoYwIjnUA+yE5vduI5AuR8zFUsJuSlXNAtbmZzzMfbvGhGDZ5cW3QQbHRU2iMQViAeuFfndZ4k6O3xf+baqrkFdd0eHJRwOkJRnTYT7ngwZjokTkmbTOhqk0+CaMDGNnMVkcg7Ib/lQ4vM8Zu6Fj+TbApC3REcGt+p2KXciAWQA0RTbxcJVwi7kquPjHNdr9S3HsHMUxht6qcvSLc9fCwaEEaJQY3N9Kyrwk+kHKg4p25YUqvpTSkZagVQdP91eg25m2i7i2hwf7R/jYeH7JQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UGFjVVdxMWpLTE9IbEtlUWt3bytTS2JRYzE5cG05Z0RTbFBTNHVCaDFMNml6?=
 =?utf-8?B?NGM2ajBFbndnYkFaQnVGNDIvbEtQUXF4WmhBejNRSXFVMUoveTJabk51R2lK?=
 =?utf-8?B?Q1grZGV4WjM3R1RXbFRhdXI1Vy9ZTEZXMFc0Ymg1cDJIOXQyLzFldlJBQ0J3?=
 =?utf-8?B?cHlyVEMra01JOWdWcEVRdkI5eVVONTArb2VCcU16eEFwMFRIMjhYYzF3QUlG?=
 =?utf-8?B?SkNTV2pBRFNRZDgwSHRJeFRUSjVwaG9ZTDlZSUpBR25UUkdRZWNOcnltczJR?=
 =?utf-8?B?blRkRGRiUmdTWDkzSFg5Q25MOXlRMGV4M2x5TldzbmtYSEh4Z3dyejBjcUlm?=
 =?utf-8?B?QnZBMXI2SjFvRjBhR2pPbk1OWVR1My85WVozNTJmd0Z0ejB4K0NxckJKUC9F?=
 =?utf-8?B?VTlJRG1RR3BMdEVGL1ZiQ1luVXRCdFNCSXdxRXo5VnhIVE9SSmNRa2RKL29x?=
 =?utf-8?B?SlNYcTRlL01xR21hL2tXTjZ2ZHJIdElQSlBPRk9ETkF4Q29VRzJHRVdDeXZD?=
 =?utf-8?B?NDlwa1lIYWZVRzFCZnRFZk0zbEowYlo5U2lIeDNHTk4rR0YveW1GRjhWOURK?=
 =?utf-8?B?bWpxMVJMR0ZYYzEwM2lKa3cxN3JqZXpzZ3ZMOUpjT3lJSXFwMjU3bnNqZHhp?=
 =?utf-8?B?Q2FEbHppYnpLY3VxZEZ2YmVJV0lwSWgxaml0UnlnYkpYdzJybnJaaEVSS3Vy?=
 =?utf-8?B?MDRwQ25OeHNvMW9zd1gvSk5TNGkzY251N2hBekVCRnZJQzlSSFVjUWQvRDMx?=
 =?utf-8?B?OFVkR08vTW8zV28wcVBkcnZYK0hMck5MWSsrSnpsRWZHWXRnelhsak9XMWxD?=
 =?utf-8?B?blZUcWQwMWVzZFNXWUNtazNVK1l3cCsxbnpJTGpOVmZtZHNlY3dOVWZscEhM?=
 =?utf-8?B?d0p1M2ltbEJ2NzAwejNTQUpDaUVXTmJzWDN5UUhnWXNlbXpxclp4UDVHb0Zk?=
 =?utf-8?B?NFZGMDNraHRpaDBDcURnTTRIVERxUWZEN0J4VW95ekZLNlNFSXI1djB3cWlY?=
 =?utf-8?B?UEhIcDcvQXVVTU54SjBFaGRxMDFYUUJxSjZ1ajZ2ZVB5Lzc1T002aDlLQUVR?=
 =?utf-8?B?R2NaUFlNWlhLT3R2eTBiRlR3NVpYR2IyTEpwUXNYVURFbEFhZUZZSzVHeVVm?=
 =?utf-8?B?Ti9WbTZBZWlwRmRMY01BVkVvU0oydUxmeGtqeVI0TW1XdGZjQnVib3RuNXA2?=
 =?utf-8?B?L1ZVWFJQd01Ecnp4cXhJbWR0K3JrRVprRnhTTytGM3M2Z25SbURqejdMYitk?=
 =?utf-8?B?aEF5eWxOczVhVGM0T3Bpb2JjejYzLyswTWZ3cG9LcHV5TGZ4Sm9IUG9pTXB2?=
 =?utf-8?B?Q3Z2Q0cvaDc1ZTIxc1BoM1N0UVRMcm5nZ3J3dmJ6SHJuVngwK21maW9McmJV?=
 =?utf-8?B?Ukw1Snh4YlZad09lNnZHSk1LTUo4SDhDZEIzUzVUTG1QWlFSNkh4VTdrUnR3?=
 =?utf-8?B?eVdITG1CbEh0UkZWdXJNYVJrem9zOTd1TzJOMzJ6MXZsZkJ4WldiTysyOWdl?=
 =?utf-8?B?aHlZN1RwTmdzVTlia3l4TjJPOXVTNG45Ky84K1JNSy8vaWJZckd5S2ZqaHVO?=
 =?utf-8?B?RmVtWEsyckIyWmpZZnJZZkRoWDFqK1V5VG1DRkE4aWorNnFYOU5PYlVqcUcw?=
 =?utf-8?B?UDZXL3JUSFR5akxvcGdJTUdQdDhCRFZNOW96TzkwaWRJYkg3WFpxa1VSLzZF?=
 =?utf-8?B?R0h0Rk9sWTUvU0NrOTJOYVRaMm1jbkcweTREQ0t4NDRmcjVUcW5CcndDU0tB?=
 =?utf-8?B?MUd5b3dGdVdYS1hucnZua1RpbnZLOGhrR0lISm5EdWRxY1VOemxPZHF0M3hw?=
 =?utf-8?B?MUpUMWc1eWJRaUs4RzBJQjEzRGhoOVFxMTdFNzRoakpIZHora04zTDU2b2lZ?=
 =?utf-8?B?V0ZGVDA0NkhWbC90azFiY2RHa0tnZDkvZ1hxS2NYZjExeEkwekpObk00SFBw?=
 =?utf-8?B?OTdXVXNhR0FWMG1KdUpxTk1nZkNTa29qQy8wUXZkZEMzRHhWbWswRlU1M21N?=
 =?utf-8?B?dElyK1hsNnV1a0dQb1dHWWIxTHVQZVpzNUxYVzRJRkQ5U05UVWJ1NmVLejZQ?=
 =?utf-8?B?SzUzbWsrZ3FoNWUxL0JWaVBqa1h0Qm4xZFp0OFNjU0JJRkdGWHQrdW5mMGVz?=
 =?utf-8?B?aVdNcGRhNXJNTllSZGVVRmdLVk1WYnBUbXJxTXNGYkdVY0NEOHpJazZWM2xm?=
 =?utf-8?B?OCtKQzd4azJSSlJYOHJHSnpmaU45UHBydUVzT2xKS2s2SDZNcXY2aVBtNVFw?=
 =?utf-8?B?TktHa3ZmbWxnV1RtVmIvTXRpNUoxZ1lpc1dpYWwyQVcvOXoyZ0MrV2VJNUxH?=
 =?utf-8?Q?Yb9x+1WsUxgr0+/PB7?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 967ebd7a-de50-4939-2e27-08df66e050a4
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:49:32.0940
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gIaUrW3UsvbfnadamYq4QBGLKEayUxSaWsQukTfJGj6EqIlyPKz802FRzs2GTmoy3WcEMtTx9ZaPUIGLDgNngA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7P286MB7025
X-purgate-ID: tlsNG-c201ff/1798681777-85F5B0FD-706ACB91/0/0
X-purgate-type: clean
X-purgate-size: 2800
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+ID4gQ2hhbmdlcyBpbiB2NDoNCj4gPiAtIEV4dGVuZCBgeHZtYWxsb2NfYXJy
YXkoKWAgdG8gYWxsb2NhdGUgM0QgYXJyYXlzLCBhbmQgdXNlIGl0IHRvDQo+ID4gICBhbGxvY2F0
ZSA4LWJpdC1wZXItZWxlbWVudCBtZW1vcnkgZm9yIHRoZSBOVU1BIGRpc3RhbmNlLW1hcCB0YWJs
ZS4NCj4gDQo+IFlvdSBkb24ndCB1c2UgdGhlIG5ldyBjb25zdHJ1Y3QgaGVyZTsgcGFydCBvZiB0
aGlzIGxvb2tzIHRvIGFwcGx5IHRvIGENCj4gc3Vic2VxdWVudCBwYXRjaC4NCg0KSSB3aWxsIG1v
dmUgdGhpcyBwYXRjaCByaWdodCBiZWZvcmUgInhlbi9hcm06IEdlbmVyYXRlIGRpc3RhbmNlLW1h
cCBub2RlDQpmb3IgRG9tMCBEZXZpY2UgVHJlZSIgcGF0Y2guDQogDQo+ID4gLS0tIGEveGVuL2lu
Y2x1ZGUveGVuL3h2bWFsbG9jLmgNCj4gPiArKysgYi94ZW4vaW5jbHVkZS94ZW4veHZtYWxsb2Mu
aA0KPiA+IEBAIC0yNyw2ICsyNywxMSBAQA0KPiA+ICAgICAgdW5zaWduZWQgbG9uZyByZXNfOyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXA0KPiA+ICAgICAgX19idWls
dGluX3VtdWxsX292ZXJmbG93KG4xLCBuMiwgJnJlc18pID8gVUxPTkdfTUFYIDogcmVzXzsgXA0K
PiA+ICB9KQ0KPiA+ICsjZGVmaW5lIERJTV9NVUwzKG4xLCBuMiwgbjMpDQo+ICh7ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcDQo+ID4gKyAgICB1bnNpZ25lZCBsb25n
IHJlczFfLCByZXMyXzsNCj4gXA0KPiA+ICsgICAgKF9fYnVpbHRpbl91bXVsbF9vdmVyZmxvdyhu
MSwgbjIsICZyZXMxXykgfHwgICAgICAgICAgICAgICAgICAgICAgICBcDQo+ID4gKyAgICAgX19i
dWlsdGluX3VtdWxsX292ZXJmbG93KHJlczFfLCBuMywgJnJlczJfKSkgPyBVTE9OR19NQVggOiBy
ZXMyXzsNCj4gXA0KPiA+ICt9KQ0KPiA+ICAjZGVmaW5lIERJTV9NVUxfKG4sIG51bXMuLi4pIERJ
TV9NVUwjI24obnVtcykNCj4gPiAgI2RlZmluZSBESU1fTVVMKG4sIG51bXMuLi4pIERJTV9NVUxf
KG4sICMjIG51bXMpDQo+IEJldHRlciAobGVzcyBvcGVuLWNvZGluZyBhbmQgbW9yZSBjb21wYWN0
KQ0KPiANCj4gI2RlZmluZSBESU1fTVVMMyhuMSwgbjIsIG4zKSAoeyAgICAgICAgICAgICBcDQo+
ICAgICAgdW5zaWduZWQgbG9uZyByZXNfID0gRElNX01VTDIobjEsIG4yKTsgXA0KPiAgICAgIERJ
TV9NVUwyKHJlc18sIG4zKTsgICAgICAgICAgICAgICAgICAgIFwNCj4gfSkNCj4gDQo+ID8gVGhl
IHx8IHlvdSB1c2UgYXZvaWRzIHRoZSAybmQgbXVsdGlwbGljYXRpb24gaW4gY2FzZSB0aGUgZmly
c3Qgb25lDQo+IG92ZXJmbG93ZWQsIHllcywgYnV0IEkgZG9uJ3QgdGhpbmsgd2UgbmVlZCB0byBv
cHRpbWl6ZSBmb3IgdGhlIG92ZXJmbG93DQo+IGNhc2UuDQoNCkl0IHNlZW1zIHRoZSBuZXcgb25l
IGRvZXNuJ3Qgd29yayB3ZWxsLg0KDQoweGMgPSBESU1fTVVMMygweDIsIDB4MiwgMHgzKQ0KMHhm
ZmZmZmZmZmZmZmZmZmZlID0gRElNX01VTDMoMHhmZmZmZmZmZmZmZmZmZmZmLCAweDIsIDB4MSkN
CjB4ZmZmZmZmZmZmZmZmZmZmYyA9IERJTV9NVUwzKDB4ZmZmZmZmZmZmZmZmZmZmZSwgMHgyLCAw
eDEpDQoweDAgPSBESU1fTVVMMygweDgwMDAwMDAwMDAwMDAwMDAsIDB4MiwgMHgxKQ0KMHhmZmZm
ZmZmZmZmZmZmZmZlID0gRElNX01VTDMoMHg3ZmZmZmZmZmZmZmZmZmZmLCAweDIsIDB4MSkNCg0K
VGhlIG9sZCBvbmUgZ29lcyBsaWtlOg0KDQoweGMgPSBESU1fTVVMMygweDIsIDB4MiwgMHgzKQ0K
MHhmZmZmZmZmZmZmZmZmZmZmID0gRElNX01VTDMoMHhmZmZmZmZmZmZmZmZmZmZmLCAweDIsIDB4
MSkNCjB4ZmZmZmZmZmZmZmZmZmZmZiA9IERJTV9NVUwzKDB4ZmZmZmZmZmZmZmZmZmZmZSwgMHgy
LCAweDEpDQoweGZmZmZmZmZmZmZmZmZmZmYgPSBESU1fTVVMMygweDgwMDAwMDAwMDAwMDAwMDAs
IDB4MiwgMHgxKQ0KMHhmZmZmZmZmZmZmZmZmZmZlID0gRElNX01VTDMoMHg3ZmZmZmZmZmZmZmZm
ZmZmLCAweDIsIDB4MSkNCg0KVGhhbmsgeW91LA0KSGlyb2thenUgVGFrYWhhc2hpLg0K

