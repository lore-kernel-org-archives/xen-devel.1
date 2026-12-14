Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EF1606A321
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=u4Nex85V
Received: from list by lists.xenproject.org with outflank-mailman.1530657.1713290 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIB-00033x-LL; Mon, 14 Dec 2026 20:05:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530657.1713290; Mon, 14 Dec 2026 20:05:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIB-00033j-GP; Mon, 14 Dec 2026 20:05:03 +0000
Received: by outflank-mailman (input) for mailman id 1530657;
 Mon, 14 Dec 2026 20:05:01 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCI9-0002o1-LF
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCI9-003m6S-1r
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:01 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be3-2eae-0a2a0a5409dd-0a2a450b8ae4-12
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:01 +0100
Received: from [52.101.70.136]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bec-b7e8-0a2a450b0019-34654688bca2-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:00 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by DU2PR03MB10162.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:58 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:58 +0000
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
 b=LagKHvl98u24kmhx+FbyaoxzAsJhLHc7T/NUn4jEyPwlRF23smObQQC86pDBoe0fYX9mlfKNNEVRGYvval3G8meUiBNMrctZYKOPtETolhRZp2lPi9KqWARJGIQUePYDw2e4piVOSArlO8U+F+s4hRrxjBamiok1/LB2hDgVQhjS0hmBaXUigln5SboDPScVJO16poHr2zZy4PE1+Kw/Y5zmHAvhk9DmE7tcLvbgVXWkAJ3NU8rwLijJXT+WB2gPxj2grBhwmoXHPTuwAX3hAp1M2yJAPyCbvfeYIxXUUkjbkHQrgSXYyRumdhhC69332aQUBa9Qc+rVFem6P49IAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h2I27BmqBsIb4Ly4Lu2FL7agDweiA01nBZBj8AZb+r8=;
 b=PZswFnnivCB0i/BzkbGRJDP1zFOGfQtkrZ7aX9MAVzJz+3nHZa5hBFByHtsqG27DQEG9/Aj0LmDufj3fxcoCk6K3jeAP6rD/5yVB2j5o6rJVn3NPZRVaoOGlog9WleH63ay/Z2CrFtRl7R9ykRrmZktyzYrZA5pDgQDH6h8qIqcaETxRoqG87gl38nSSYIh4S/bjDXBNZo/cZMir+LQUsXEoQ4FRB/63EQbQUa+53dr40vPtvuTKhJCZXSVt9Ty8C3gtTclxrMy5XR/HVZHEpmt43VhBih7aoGTsAWDiXynPtm6QlmlIe7M8z5s2gLfYfv2rAsTvvzXP/1m3YAbVFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h2I27BmqBsIb4Ly4Lu2FL7agDweiA01nBZBj8AZb+r8=;
 b=u4Nex85Vdn7xpX9FAgKn1iQp+NO+WLJx6Yi8CcHAYzOOyeSTWrI5frbdJW2dbPdC6C7YIIKXw9MgdNrcLhvnT0KKN4FRanGHwOnkCL7jqUHGEp77Fa75tIai9kdSHZe7yKRZiqDx+B19PiXPQptRBprn1IYTyfbmjgpTlcUiDy6uWsSEJ2REp4sMjVdoRaprT+1Iy1GoQjJ9ZKARtxq2H0jU84VIi/R8OgpZMec9OY5Z6kfRdrPTlK/xQ3FkpxfqRbmgjPuvCTmrgvvtioIxBTI0xpWZ/P2nN/Sp4te1cDhbwvKk6m3GzFDr+3vR0PCoBM5Nr9P5/G9z2ikJyHEy6g==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 07/21] arm/device: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 07/21] arm/device: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZkQ7Jp9QuwmUKQKRkolAtYHA==
Date: Mon, 14 Dec 2026 20:04:58 +0000
Message-ID:
 <fa80c7bdb5e0e366f5b791f8f66b07de08556d0a.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|DU2PR03MB10162:EE_
x-ms-publictraffictype: Email
client-request-id: 37c39ed8-510d-46de-8c1c-3a346676512a
request-id: 7c253cdd-1f9f-4b7f-b360-08df5a1d8757
x-ms-office365-filtering-correlation-id: 7c253cdd-1f9f-4b7f-b360-08df5a1d8757
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|23010399003|376014|366016|1800799024|11063799006|261022105027099003|261021123027099003|261009223027099003|261021121427099003|38070700021|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 XU8wACyALkk6FNEDgAZtCMyARyVlZh5fm1zDFo1SMCK+XmQ3x4ZwgkEJsSJUe/VlibY9FwTYf+pstnSLRLH98o8iEuyIIrUN557+9Ee5s+0l+EC1y/CxMT4jdh7nd+b7r6WOP/tub7zNRWOwXJ5PiryfOc4RveROcs28ffX9uC7VNoDcLznm2iDcHVHzNyrP5P4aE7gUIgXJGTRNSXLiBt1vtFKcJPwL54Nb3bCza6zDAXWjpzz65slSEVResxts6y3ajBw3diQVrtl6Ju1lyrr5Pn6Yvb4qARzj/y0gwewzZJcp0laq2ySCZnSLWVAjF8zGiEajOKdMM8ToPLqqXjZdVrxMc5jbTwXd+XYR8AhaSkcDAHpNz2kbH3s9IRlOwMhr7Z2w2XLAhTQodRv6zxZOZ0FQvRG/9tayE5s+2SCcAAmMsWmu2vfQl8Bnls3lu0OCAfKkhbIQ+KiaAC+2nvlCiKzgflsYcys2G4E97wsbSDpPzmex+nv/lqgvpEhmpshbCZ3v48+UAvhqfh2EJOdBFJhiY27TsptsSnlgG7QSg/27n/fZeYVnxHQwyCfpW/VKIkVf3xdK5jZjVIcWEYlXMTIfRTEjwT6kUCS0lIAyTZfslY/DOsUvtsPI1QNn7OVNF9M2C0Zw74qRcrSJ+LSgeQd6nTFA+It5gt/YpvBp5lVfWmlEg4XO4C65IUvUHjROxPCl3wuIYTAoAMEA4g12t9FQ2lS9nGYepDl87lU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(23010399003)(376014)(366016)(1800799024)(11063799006)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(38070700021)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OGhGdS9aZURJZ3MzOWlKVlB5K2h1dmpTTHl2S0FDYWE4YlQ2QXhBZjNnS3c1?=
 =?utf-8?B?cUZtUVBVVDdtelVQRWFnQWNLaFZtWXZ0a1JhVjljdzRFeEJTS3RsaitxSHdR?=
 =?utf-8?B?alNXK2g4ait1ZndnemwvcmtiSXByK3JTVytMeVVrcFJvdEMwS2c1ZVd1a3kx?=
 =?utf-8?B?VmxUMUJtbzJrOGdYYjUrdmNKVGdsNmJ4SVVnaThYUThrRStjQnhPRVhhNWFL?=
 =?utf-8?B?SVBhWDNzdEV4enNiMy83UXlPZzVJVkJZaVpGZFV5SDZsb2tpZXc2SU82K053?=
 =?utf-8?B?bi91Rk1MbHVrempYMnhMTzVjT2F6YTViaWllSFU3bkZLSUVXR0tDcUdQdVdU?=
 =?utf-8?B?bzFiTGFMSWVweFNkZW9xeHpwVzhtMVc0RjNwQTI5SDBiWFQ4YWxCNGxrMTJS?=
 =?utf-8?B?NDJ6OE5xZ2QrWWo1MkkveU5iY0xjYloyb2FVY2NOSHpRbWxQTmZGS3JxY2w0?=
 =?utf-8?B?THZNR3ZzaUZjV0cwcVNTaGQrMHdsZ2xUeVFuYjYrK3ZGTWZmQ01USi93dWVN?=
 =?utf-8?B?QnJxdW41YklFLzdPRGpqNWFNM21ha3I0NklHMVo4MDdhSGE0TDA2OGZQNHRp?=
 =?utf-8?B?bmlKdlNhQ0hNeVkyeVhydi8xLzZNMldWRktxanNuclRkRU5YRytkMkVPR1JB?=
 =?utf-8?B?NGhDME1DcURTbUZrWFNIdUxMemJWS29DTC9zVzFTTTI5WVI4Zjd6S1krL0oz?=
 =?utf-8?B?bVpDbWQ4Q0dkZHNzNkRWNXBTZCtWNC8rbGw3Q0JDOEppRDdOUkNBT3I2elBN?=
 =?utf-8?B?T1ZtNFJ0RTgrSTlYTzdnWmVrNkd4V1BnRVhLaHVieEw2RjVBT05zVEdiY2xK?=
 =?utf-8?B?dVNSVmU4eUlSTTFnK2EvTUJGTTR3b0JJTE45czBheVJzeUhxRE5udkVUNnRM?=
 =?utf-8?B?SHhIbU9wMzFrZmVkUnp4d3dwNnpXdGVGb1NpSDVId3NUZzFKTHp0QXZuYUY1?=
 =?utf-8?B?QytzYWwzS1g1TEkzSXhkSUIwWWlINk9UY1hBeFVjY2NJTGh0MUp0QWc1RGk0?=
 =?utf-8?B?czM1dWFiNXE4Qy91VUY5Q09TRE9tYVppSmMzaEN0cngrZGtaUkR2VEhPZEpk?=
 =?utf-8?B?Ny9zaFpSeUNuLzNNckpML3FhZ2NZWUhIS2ZIdUR1TlE2d3Y5WVZxa2I4UjZG?=
 =?utf-8?B?eXNqSGJOYnl0S2p3RnpXME1GOEN5Ni9tNWYrNXk3eFRycjZRdG5vVWNMTHBQ?=
 =?utf-8?B?OXFvL21ZTWpWVWNTWXZBQ0s1WE5NRTlyUkpQUFJVMThHUXQyZ3hGVk9GbklF?=
 =?utf-8?B?OGoybXJ6R1Y1bHA5S29BdW5QSVBkTHc3YTJSSnVhWHdod2d2OHRENHU0RWRY?=
 =?utf-8?B?cEkyOGFET3h4cGNyemswcnV5N3VTcmR6eVJ4Vm9CK2h6SXdZNkhHeWhpS01B?=
 =?utf-8?B?MlloT1RhYmEzRVdTZjJzaVRHNUNudm93Unl0bXhtMnBQMFFuOUJZUW15b2Va?=
 =?utf-8?B?ZkVmRngzaVFNNm8wWlc4aTR0VHh4WU9lanhNY0ZwWnZsNmEvYVJ3TEIrQUNL?=
 =?utf-8?B?MFFjYU93dDRHbWRUTFovS2x2NWI1NmlSdXdHQzFGSHpYVlFlZ2hVL0FtUzdB?=
 =?utf-8?B?V3Z1NnBnSm4vY3RUdEhWUGJPWGFSZmxDdTFNTlpDZDVMTHg1Q0xmaCtZZjB1?=
 =?utf-8?B?YytORG56M05Kc1d6ZG4rRkljZitEQUtUNXRKUEVZM0tGeVhNUDlKZHcvSkhU?=
 =?utf-8?B?RTd2aVBjYVJraEFtbUVlOStHZVZESlJHTTVRSVZlUUVPalBSUExRQW9SeGN4?=
 =?utf-8?B?bkFtdVZmdk9LWHdJN3M1SXJlQTFOaGNmM2sxbHpMcENxa25peHFkelNwTEFh?=
 =?utf-8?B?QXRSK3pXWngyR0ZDZndnUmtIMDJuYlg0WTU2ekY3ZU9qOUdnZ3FQVS93Nmtw?=
 =?utf-8?B?Sjhqb1JHcUtWNzR0RWJLT1crRkQxVEJqakVoZTdieEJvWm1KZjl2aDVpZlMy?=
 =?utf-8?B?a3NIUldHNjVNdWJHUHBkVzRZWExKeTY5TTM4RHZHZDUybEI0bkVvM1l4MGhy?=
 =?utf-8?B?MWdsZUdQSExqOFhmV1cxR2x1UEhreTlCQ0JYUHlDbysycjUwUURvSFgwQ1Bp?=
 =?utf-8?B?dkFRSmgvajg1eFlVNEVYR3VjczkyV2E2TGxlYzBMcVdDQkpINU1RWHlKODhL?=
 =?utf-8?B?WTJJWWpUM3EvSlg4bkN2LzlZNTFOQmcxOTZOcmlrVGZjSllnRm1Mb2J5QXZ3?=
 =?utf-8?B?VzZhbFZUUFZURmNVN1R4cXJnaTBxYXpHTXorUW1DUWt0YWhpak05RWlxNXpw?=
 =?utf-8?B?RkxncU5NOEx3bi9WR3o1SVhCd2FQTy84TDdhR3NjM3l5K0kzQWFyUmM0TXZu?=
 =?utf-8?B?dmI4eGM0b1ZFdCtTRE8zSlZacmZtQjRmWndEM3JxeCtaRFZEOHNJYjlvcXAw?=
 =?utf-8?Q?p/Y/E8DRAJm1Uprs=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c253cdd-1f9f-4b7f-b360-08df5a1d8757
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:58.1036
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JQA6Csb5cMnvrrvJ4sfGAySqFwqBbsVMmid+jDMecCEa1HhWVM3YJKOCkJ580OYHNbqWVUYs+8S87mL0TDdRWRzJ49xLExKSZsVBjfxG+oo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR03MB10162
X-purgate-ID: tlsNG-42698a/1797278701-2C59A9EA-F840D15E/0/0
X-purgate-type: clean
X-purgate-size: 2194
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGluaXRpYWxpemVyIGxpc3Qgb2YgbXJfZGF0YSBjYWxscyBkZXZpY2VfZ2V0X2NsYXNzKCks
IHdoaWNoIGlzDQpjb3ZlcmVkIGJ5IE1pc3JhIEM6MjAxMiBydWxlIDEzLjEgKCJJbml0aWFsaXpl
ciBsaXN0cyBzaGFsbCBub3QNCmNvbnRhaW4gcGVyc2lzdGVudCBzaWRlIGVmZmVjdHMiKS4gVXNl
IGFuIGludGVybWVkaWF0ZSB2YXJpYWJsZSB0bw0Kb3ZlcmNvbWUgdGhpcywgZm9sbG93aW5nIHRo
ZSBleGlzdGluZyBvd25fZGV2aWNlIHBhdHRlcm4gaW4gdGhlIHNhbWUNCmZ1bmN0aW9uLg0KDQpO
byBmdW5jdGlvbmFsIGNoYW5nZXMuDQoNClNpZ25lZC1vZmYtYnk6IERteXRybyBQcm9rb3BjaHVr
IDxkbXl0cm9fcHJva29wY2h1azFAZXBhbS5jb20+DQotLS0NCiB4ZW4vYXJjaC9hcm0vZGV2aWNl
LmMgfCA2ICsrKy0tLQ0KIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRp
b25zKC0pDQoNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vZGV2aWNlLmMgYi94ZW4vYXJjaC9h
cm0vZGV2aWNlLmMNCmluZGV4IGFkNTA4MzhiOWYuLjRmYmUyNWViODUgMTAwNjQ0DQotLS0gYS94
ZW4vYXJjaC9hcm0vZGV2aWNlLmMNCisrKyBiL3hlbi9hcmNoL2FybS9kZXZpY2UuYw0KQEAgLTI1
NCw2ICsyNTQsOCBAQCBpbnQgX19vdmVybGF5X2luaXQgaGFuZGxlX2RldmljZShzdHJ1Y3QgZG9t
YWluICpkLCBzdHJ1Y3QgZHRfZGV2aWNlX25vZGUgKmRldiwNCiAgICAgaW50IHJlczsNCiAgICAg
cGFkZHJfdCBhZGRyLCBzaXplOw0KICAgICBib29sIG93bl9kZXZpY2UgPSAhZHRfZGV2aWNlX2Zv
cl9wYXNzdGhyb3VnaChkZXYpOw0KKyAgICBib29sIGlzX3BjaV9ob3N0YnJpZGdlID0gaGFzX3Zw
Y2koZCkgJiYNCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgIChkZXZpY2VfZ2V0X2NsYXNz
KGRldikgPT0gREVWSUNFX1BDSV9IT1NUQlJJREdFKTsNCiAgICAgLyoNCiAgICAgICogV2Ugd2Fu
dCB0byBhdm9pZCBtYXBwaW5nIHRoZSBNTUlPIGluIGRvbTAgZm9yIHRoZSBmb2xsb3dpbmcgY2Fz
ZXM6DQogICAgICAqICAgLSBUaGUgZGV2aWNlIGlzIG93bmVkIGJ5IGRvbTAgKGkuZS4gaXQgaGFz
IGJlZW4gZmxhZ2dlZCBmb3INCkBAIC0yNjQsOSArMjY2LDcgQEAgaW50IF9fb3ZlcmxheV9pbml0
IGhhbmRsZV9kZXZpY2Uoc3RydWN0IGRvbWFpbiAqZCwgc3RydWN0IGR0X2RldmljZV9ub2RlICpk
ZXYsDQogICAgIHN0cnVjdCBtYXBfcmFuZ2VfZGF0YSBtcl9kYXRhID0gew0KICAgICAgICAgLmQg
PSBkLA0KICAgICAgICAgLnAybXQgPSBwMm10LA0KLSAgICAgICAgLnNraXBfbWFwcGluZyA9ICFv
d25fZGV2aWNlIHx8DQotICAgICAgICAgICAgICAgICAgICAgICAgKGhhc192cGNpKGQpICYmDQot
ICAgICAgICAgICAgICAgICAgICAgICAgKGRldmljZV9nZXRfY2xhc3MoZGV2KSA9PSBERVZJQ0Vf
UENJX0hPU1RCUklER0UpKSwNCisgICAgICAgIC5za2lwX21hcHBpbmcgPSAhb3duX2RldmljZSB8
fCBpc19wY2lfaG9zdGJyaWRnZSwNCiAgICAgICAgIC5pb21lbV9yYW5nZXMgPSBpb21lbV9yYW5n
ZXMsDQogICAgICAgICAuaXJxX3JhbmdlcyA9IGlycV9yYW5nZXMNCiAgICAgfTsNCi0tIA0KMi40
My4wDQo=

