Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B5A606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=BbNvdzxL
Received: from list by lists.xenproject.org with outflank-mailman.1533482.1715371 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdd6C-0005w6-Jv; Wed, 16 Dec 2026 00:42:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533482.1715371; Wed, 16 Dec 2026 00:42:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdd6C-0005vz-Gm; Wed, 16 Dec 2026 00:42:28 +0000
Received: by outflank-mailman (input) for mailman id 1533482;
 Wed, 16 Dec 2026 00:42:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xdd6B-0005vt-8T
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:42:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdd6A-001PD6-GL
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:42:26 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b21de4a-bab6-0a2a0a5309dd-0a2a4507e618-20
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 01:42:26 +0100
Received: from [40.107.162.115]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b21de72-b4ea-0a2a45070019-286ba2730b7e-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 01:42:26 +0100
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 (2603:10a6:290:110::17) by GV4PR03MB11157.eurprd03.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 00:42:20 +0000
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f]) by MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f%7]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 00:42:20 +0000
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
 b=A4E0a9TiaGQccTFtdFmwbFCf5kQmqQAwp/Ev/l6EPvX09n7KwcaEZNI9UTwDS8bZbTiHF0amVJb/jmA+hBCjjh7oHRaNqvH0i7dfgZtlu/E4B8SUVOEJ8evKi7nttU3wMzboAPaSuAf30Z1YC/wSRKHRmrPxAkk1oGm17Dtvv22PL3F76OHUhANcJps2sAgqfX+iT3ROZjmVqXh21kCmY+8HUaSVViUnOqFZyzg9WNghgZiviXjhlf1z7X/FKoSWuYmjm9SyA2umOK1V52ubSY3kH0bNSMxX9wM9h/Dr3Swn7sUVlxZop1OEuSo9irF85aqP6xHRQMC4VFTc/0QdYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Efth+DrErLLeullr5GG+lZay964jiV9Pdcd/usYn14U=;
 b=ktK3MWJVybKvkkepjWZUH0ioneRikGKtAhPurUWHvwytd2e76/MMfbW7yn9C+7b9CVnGxyMtogtnLsUR3JxRrho1YyUh3xtaq0pM2N2BEU/rhEubqV5YbKfm0w5BJHpF2JgQR5SW4wjKc5IvXCENs3XVlYqrX+BEucOTg0S0OSxpQN/o3nr2Dtc9BuOG4l9oTLN3nJgkyoVfSxRx4CQUKiqlrBi0hzOSj56cUvA5co93Eg25Rn3JfW/94vxDazsUuv8SK4LP9R9ujm9eA9rw4vHe0i3lK0hZkokMiZlTtoYXrrp30AqMaGPUN5vprIss3zrotTlT7D/HqbG6bRzqVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Efth+DrErLLeullr5GG+lZay964jiV9Pdcd/usYn14U=;
 b=BbNvdzxLierHtu07KqLLpdwoIUPhLQdsJJKIc2qVItosuHA5saNPHU39JM//sCJR/LtDuMIvAZ6Rln1qEGmAIQWRNxyjFUtUDEOsZ1Cj8ma5bBkp49NVlWmWSVHYR3d8mBmzfPgCR+xcTbzQs6C9b0H1KiRL854HVapVM9FSEdXnFmCkPzQejpxa0KS1MBXtx3WdymK1hYr0qVy00ln1eVf6RUPGTSScwowpl6T4zMxtMb0lBH9F3Jflxil12WKT+6/F6xHiHsbkddenvwLBgVPF9OknCgLizSCjusbPVdNJ+DRTIJ+FpW6L/i8SzEQGdXyhrAqT7qzo9lya0C61Tg==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Mykola Kvach <Mykola_Kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand
 Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest"
	<michal.orzel@amd.com>
Subject: Re: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR
 handlers
Thread-Topic: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR
 handlers
Thread-Index: AQHdg4mfgmwaDe+oo0SQQrw/t5F8c7de5YiA
Date: Wed, 16 Dec 2026 00:42:20 +0000
Message-ID: <877bhacaz8.fsf@epam.com>
References: <20261204005128.236457-1-mykola_kvach@epam.com>
In-Reply-To: <20261204005128.236457-1-mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: MI7PR03MB022160:EE_|GV4PR03MB11157:EE_
x-ms-publictraffictype: Email
client-request-id: 2f9fd431-ad8c-4055-91c5-b7006198cf8d
request-id: 5c427bb3-940a-465b-7d2a-08df5b0d716b
x-ms-office365-filtering-correlation-id: 5c427bb3-940a-465b-7d2a-08df5b0d716b
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|376014|1800799024|23010399003|366016|38070700021|11063799006|22082099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003;
x-microsoft-antispam-message-info:
 7EHss4LgAdm07A7cMRnLHLELr1MPEDtmGLs/cFWXfeOcLPqPLQh+0yySYcz3F5oCAz2Pk5gwjtqey04Dey1x3ZhT/E5lWW0sycJDzttqI0r6que4V5t7CD2h96WFxXnzi6G8UOdTpbzyJ9sVP+6NiFKJlqsC7eqr6LmYxX88D+BPo5YNik8rdpjMhB2WuKvbJ3iUm/OaFx+mHGEXVFQzZUBwufKZzlEVcKLXxcIMSS/CNFwlnPSkSZVuzdSS0E2INSqViRJcfDiKyUtzBx8H+MBvB5FgUtA7W865Mfb2uxnFCl3yUyJRLtgie1dSHsFouRww2JnCCgXEFux0R5+HDJYKe9y4pHhds8AqhlR00cBEewfvU5m6XZ8pIbRwQNTcR84CiGueExpTj4itub6eqzwuNmbJahtpJHxvV/A/A9Y79P9YzruwlG7gsqVZBB937x77psDM1CIjeX1K4AjMOU0pIaxVRiIANZJ84rk0T738uRjQLr5Ti+Fcx+3CTUJQtoe3WyXvxj5oaCapWAOcx58Z6ieEaMA6FfM7Tn565DPkjEcWN4FWqrAdFSwg5IojsBVU/80o90WNTrrY2QCtCAt6+4XYkXI7rv9WxtUECkKclF+gBDASCLzxhYavSsBXo7Uj4u75Z2rWtTl5O2v9cQvOH/YbTV79ULP1ukAKkWo86Mash4JP95eaUj8Rf7iduoxah3jZ3sVpgt3ST3dzZr8hDqdsvR0pGLKj9H4N8Rk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(376014)(1800799024)(23010399003)(366016)(38070700021)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cG13ZmtlV25nS2N5NWhMZWh2RG9xNEMwdnZPaVcxc21HRHY2RC9KZjlqYXM1?=
 =?utf-8?B?bGs1VDd0ZExsaTZhKzFIN1lvR3B5SG5idGhBODJpVFBBVVBVSFRTZFM5OGUw?=
 =?utf-8?B?VHplc05zQlp0SlZKeU01Y1g0WmZpSytlUEJ6YnpLRUV3ajV6eWdjb3JBckFu?=
 =?utf-8?B?dzdNUFp4NmZSZFJiQTRUc0pHQ3llRjh3K3NSdm13NCtPS0hXOUx2WEdQTEpw?=
 =?utf-8?B?bG1WdmkrOTh6VW1HRHZ5MTl1b1NuWkszTzNMdER1dWtoeThvVStSMWJreVJ6?=
 =?utf-8?B?a0xzVjJsaGUzQ1VndzZOV3hxQWRneXBMd253L1Eza2RaTnJnUXlNeFZJYlhy?=
 =?utf-8?B?aCtlMmoxcTY4eWYzTWtvK0o1UzBha1BSbXhST2N6K0I2b21DVTlSY1pJeC9j?=
 =?utf-8?B?MnhMbll0dEdHRkVBT2k5SEdrV3NkZG9OcUI2Q0NwdUdnM2JubE1oN05BT1pF?=
 =?utf-8?B?Rm9GbkNiN2l0MVp1M2wxdHNtUlNCcUNjcTN6NUN0ZTd3OGxtK1lRa210NG9Z?=
 =?utf-8?B?ZHc1MkZUZ0Exd29SY2trMFhPV1NnbEZLUnFSaWd2RDVQc0M2aTVTUGYrcGl4?=
 =?utf-8?B?a2p5NDZDVUlid3daUzVkbGNGT3RCMlZzV2FqR29acERqYWRrRFByVGROQUtG?=
 =?utf-8?B?cWxEeGpkT1pYdVB6ektZZTluZ1J3enhlUGNCb1NvaC9ncUp2a3Zna2IxNEhC?=
 =?utf-8?B?MlBIZjUyNGE1aWxzUFJGZ0dTMmpRUTVJSGNCbkVhT2h1a2hPTkZuU1kwRC80?=
 =?utf-8?B?cm04enpJa1lkMWczSUxhTThrNTFPblhXV245SHRvWkw1Wkp0N2VUblZxVGVj?=
 =?utf-8?B?dnNJODQ2WnlXOHEwRkhaNGVIYWxBd3Roa3N0aG44TktLaUcrQ00wR3hBYzFz?=
 =?utf-8?B?enNEczlza2tkenRiQWhrRUR4MTZLVExDZXdad05VYlc2VVNtck9VNlo5QWVt?=
 =?utf-8?B?UytSVm5lY0FjcE1BaGpPSWd6Z3Y2VFJIaVQxSVhRcE5DUnZmWjJXME40S1Bv?=
 =?utf-8?B?blgxUFF4YTRTeTVDUXdxWnMxTTUvTHl0TTRWMlc0dW5zbFVzVENjUXI4ZDdp?=
 =?utf-8?B?Z3ZlMjVVMnVpZ0NQRG1nbjc1MUNieFdERmp0a2FISzV1MmYwL0dxc3BLVzY0?=
 =?utf-8?B?MnpXaFFUcjB3MHN1R2tBQ096Z0hiYy9XVzU1eEYreWtjRExpdnV5bHdxYjYw?=
 =?utf-8?B?MCtucS9ra0NtQlJRRkVrdGw0WGJ3cUpFODRCS0JHdG4vZzRPdjRyWlkrdDh4?=
 =?utf-8?B?Q0hxMTFrSzViVE1BK2xrVVhzOXdlSC84alB3cmNkYVYrTmJYNElRbTNRU3B4?=
 =?utf-8?B?elA5YTZVeFJKbEtoQ0hkL2RsRDE0czlLZHRFaGd4WFErbGZpOHk4cXhjWXZR?=
 =?utf-8?B?OWU1L01EMjlOSXJtMjJBOFhwdi90eXBNdklaMHFSM1lzWHZaQTRMdk50UFM3?=
 =?utf-8?B?N0VvRWtWdlRZOXZGMHF0b1R3TGZIekdYWFZOaVZpZU5iZldDaTI1VWRwcmtQ?=
 =?utf-8?B?WEt4eVAvOEcwc0EvRzZOM0VxekJ4QnJUZ0dhN2oxbEJwb252RHpBc0I2ejVI?=
 =?utf-8?B?WjU4R0tuTTlnUWxnc0xaeVBIellvSFUzdzZVTkFiaFVwb29FUmFtZ1hEczlj?=
 =?utf-8?B?L3ZPK2s3T1BpdVBXMDRSNXI0QnpSbDA5SHFKY2lGeFh5SWJIMTQ2V1BKclVo?=
 =?utf-8?B?M0pKUGVyam4zTUxBUy9HNFVmZ2owMjNGWXNNUm9GcVVJdjJ4dXlMcFdnUVIy?=
 =?utf-8?B?U1l2cGg4eVFwQzVBb3h2eDNrbVIvYkJ1dzFxNTRSaWJFcDZqajZTME52dTM4?=
 =?utf-8?B?QW1NN3RTREN4Z0E3NW1XMlc0ZlZpOFhBcGM0aHVZZURIUkc3OTlheG83VVh4?=
 =?utf-8?B?SFBza21SUzI1WmFqUjYzSlk4SkhkUzFCU3ZhUitXanQ0RmxoR25sdHMvN1hn?=
 =?utf-8?B?dlo3M2E3d0ZBUFFZTU03YXdEaUZTb0I1MHdKQS9JQUc2QkVESDhudGZia29E?=
 =?utf-8?B?UHhpMDZJdDU2M1FzN0JPbFJ0UjNLUjM1UG9QMkFrU0ZQbTQ5cmpBMzZQdTQ3?=
 =?utf-8?B?d1laTW5JdXY5UU9DZ096U0UzNGlQeWh5TU16U3RTdWNXTkx3cVVMNDlPMldP?=
 =?utf-8?B?bXNzbEZ4dVdQVUwwODRiNWttclE1ZW1UaURRQ1llT0RwSzMxTWgveHVVcmdE?=
 =?utf-8?B?bi84eUFXSTVvcXE3TkRnakF6WWE0SE45dHQrY29uVXFNOEdmUDNMOUtiL0JO?=
 =?utf-8?B?cjhHdDZGQlJyejVQSnRCaDdicTEwQ1QvT2ZIbWFrVDZRcklmR0h6dHlQQXlu?=
 =?utf-8?B?VU1GcXF3NDE5c0s1Vy9TQWMwYWRGTkVoQTBDOEt6dUdTZmlXdDV1Y2N1aFBY?=
 =?utf-8?Q?cUzeV11Iz49FmN0Q=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MI7PR03MB022160.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c427bb3-940a-465b-7d2a-08df5b0d716b
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 00:42:20.4967
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jn5ySjZXUkUxMbxdm1FYYoosjKfkJxBK2xB1QYko9VWmG0NlDqDmlRneltrh3geo4hHwH6ZGgCsXGOagbva+ivxF67grROWwq3xgETWC4JQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR03MB11157
X-purgate-ID: tlsNG-ef75cf/1797381746-A6CDFAE4-3E32AFEB/0/0
X-purgate-type: clean
X-purgate-size: 3860
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTXlrb2xhLA0KDQpNeWtvbGEgS3ZhY2ggPE15a29sYV9LdmFjaEBlcGFtLmNvbT4gd3JpdGVz
Og0KDQo+IEdJQ0RfQ1BFTkRTR0lSICgweGYxMCkgYW5kIEdJQ0RfU1BFTkRTR0lSICgweGYyMCkg
YXJlIDE2LWJ5dGUgYWxpZ25lZA0KPiByZWdpb25zIGZvciBTR0lzIDAuLjE1LiBIb3dldmVyLCB2
Z2ljX21taW9fcmVhZF9zZ2lwZW5kKCksDQo+IHZnaWNfbW1pb193cml0ZV9zZ2lwZW5kYygpLCBh
bmQgdmdpY19tbWlvX3dyaXRlX3NnaXBlbmRzKCkgdXNlDQo+IFZHSUNfQUREUl9UT19JTlRJRChh
ZGRyLCA4KSwgd2hpY2ggbWFza3MgYWRkciB3aXRoIDB4M2ZmLiBCZWNhdXNlIGFkZHINCj4gaXMg
YSBmdWxsIGd1ZXN0IHBoeXNpY2FsIGFkZHJlc3MsIHRoaXMgZ2l2ZXMgSU5USURzIDc4NC4uODE1
IGluc3RlYWQNCj4gb2YgMC4uMTUuDQo+DQo+IEFzIGEgcmVzdWx0LCBhbnkgZ3Vlc3QgYWNjZXNz
IGhpdHMgQVNTRVJUKGludGlkIDwgVkdJQ19OUl9TR0lTKSBpbg0KPiBkZWJ1ZyBidWlsZHMsIG9y
IGFjY2Vzc2VzIHdyb25nIG9yIG91dC1vZi1ib3VuZHMgZW50cmllcyBpbg0KPiBkLT5hcmNoLnZn
aWMuc3Bpc1tdIGluIHJlbGVhc2UgYnVpbGRzLg0KPg0KPiBNYXNrIGFkZHIgd2l0aCAweDBmVSBp
bnN0ZWFkIChhcyBpbiBMaW51eCBLVk0pIGFuZCBjaGVjaw0KPiBpbnRpZCArIGxlbiA8PSBWR0lD
X05SX1NHSVMgaW4gdGhlIGFzc2VydGlvbnMuDQo+DQo+IEZpeGVzOiBhMTE0NTJmMmQzMzAgKCJB
Uk06IG5ldyBWR0lDOiBBZGQgU0dJUEVORFIgcmVnaXN0ZXIgaGFuZGxlcnMiKQ0KPiBBc3Npc3Rl
ZC1ieTogQW50aWdyYXZpdHk6Z2VtaW5pLTQtbmVvbg0KPiBTaWduZWQtb2ZmLWJ5OiBNeWtvbGEg
S3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IFZvbG9keW15ciBC
YWJjaHVrIDx2b2xvZHlteXJfYmFiY2h1a0BlcGFtLmNvbT4NCg0KPiAtLS0NCj4gIHhlbi9hcmNo
L2FybS92Z2ljL3ZnaWMtbW1pby12Mi5jIHwgMTIgKysrKysrLS0tLS0tDQo+ICAxIGZpbGUgY2hh
bmdlZCwgNiBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQ0KPg0KPiBkaWZmIC0tZ2l0IGEv
eGVuL2FyY2gvYXJtL3ZnaWMvdmdpYy1tbWlvLXYyLmMgYi94ZW4vYXJjaC9hcm0vdmdpYy92Z2lj
LW1taW8tdjIuYw0KPiBpbmRleCBmYzA0NzQxY2ExLi5jMWJmN2RhMDRkIDEwMDY0NA0KPiAtLS0g
YS94ZW4vYXJjaC9hcm0vdmdpYy92Z2ljLW1taW8tdjIuYw0KPiArKysgYi94ZW4vYXJjaC9hcm0v
dmdpYy92Z2ljLW1taW8tdjIuYw0KPiBAQCAtMTgzLDExICsxODMsMTEgQEAgc3RhdGljIHZvaWQg
dmdpY19tbWlvX3dyaXRlX3RhcmdldChzdHJ1Y3QgdmNwdSAqdmNwdSwNCj4gIHN0YXRpYyB1bnNp
Z25lZCBsb25nIHZnaWNfbW1pb19yZWFkX3NnaXBlbmQoc3RydWN0IHZjcHUgKnZjcHUsDQo+ICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBhZGRyX3QgYWRkciwg
dW5zaWduZWQgaW50IGxlbikNCj4gIHsNCj4gLSAgICB1aW50MzJfdCBpbnRpZCA9IFZHSUNfQURE
Ul9UT19JTlRJRChhZGRyLCA4KTsNCj4gKyAgICB1aW50MzJfdCBpbnRpZCA9IGFkZHIgJiAweDBm
VTsNCj4gICAgICB1aW50MzJfdCB2YWwgPSAwOw0KPiAgICAgIHVuc2lnbmVkIGludCBpOw0KPiAg
DQo+IC0gICAgQVNTRVJUKGludGlkIDwgVkdJQ19OUl9TR0lTKTsNCj4gKyAgICBBU1NFUlQoaW50
aWQgKyBsZW4gPD0gVkdJQ19OUl9TR0lTKTsNCj4gIA0KPiAgICAgIGZvciAoIGkgPSAwOyBpIDwg
bGVuOyBpKysgKQ0KPiAgICAgIHsNCj4gQEAgLTIwNSwxMSArMjA1LDExIEBAIHN0YXRpYyB2b2lk
IHZnaWNfbW1pb193cml0ZV9zZ2lwZW5kYyhzdHJ1Y3QgdmNwdSAqdmNwdSwNCj4gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwYWRkcl90IGFkZHIsIHVuc2lnbmVkIGludCBs
ZW4sDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9u
ZyB2YWwpDQo+ICB7DQo+IC0gICAgdWludDMyX3QgaW50aWQgPSBWR0lDX0FERFJfVE9fSU5USUQo
YWRkciwgOCk7DQo+ICsgICAgdWludDMyX3QgaW50aWQgPSBhZGRyICYgMHgwZlU7DQo+ICAgICAg
dW5zaWduZWQgaW50IGk7DQo+ICAgICAgdW5zaWduZWQgbG9uZyBmbGFnczsNCj4gIA0KPiAtICAg
IEFTU0VSVChpbnRpZCA8IFZHSUNfTlJfU0dJUyk7DQo+ICsgICAgQVNTRVJUKGludGlkICsgbGVu
IDw9IFZHSUNfTlJfU0dJUyk7DQo+ICANCj4gICAgICBmb3IgKCBpID0gMDsgaSA8IGxlbjsgaSsr
ICkNCj4gICAgICB7DQo+IEBAIC0yMzAsMTEgKzIzMCwxMSBAQCBzdGF0aWMgdm9pZCB2Z2ljX21t
aW9fd3JpdGVfc2dpcGVuZHMoc3RydWN0IHZjcHUgKnZjcHUsDQo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgcGFkZHJfdCBhZGRyLCB1bnNpZ25lZCBpbnQgbGVuLA0KPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxvbmcgdmFsKQ0K
PiAgew0KPiAtICAgIHVpbnQzMl90IGludGlkID0gVkdJQ19BRERSX1RPX0lOVElEKGFkZHIsIDgp
Ow0KPiArICAgIHVpbnQzMl90IGludGlkID0gYWRkciAmIDB4MGZVOw0KPiAgICAgIHVuc2lnbmVk
IGludCBpOw0KPiAgICAgIHVuc2lnbmVkIGxvbmcgZmxhZ3M7DQo+ICANCj4gLSAgICBBU1NFUlQo
aW50aWQgPCBWR0lDX05SX1NHSVMpOw0KPiArICAgIEFTU0VSVChpbnRpZCArIGxlbiA8PSBWR0lD
X05SX1NHSVMpOw0KPiAgDQo+ICAgICAgZm9yICggaSA9IDA7IGkgPCBsZW47IGkrKyApDQo+ICAg
ICAgew0KDQotLSANCldCUiwgVm9sb2R5bXly

