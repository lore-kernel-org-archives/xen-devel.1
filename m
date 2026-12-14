Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF14606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=udp+60Ht
Received: from list by lists.xenproject.org with outflank-mailman.1530709.1713387 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIb-00071V-7r; Mon, 14 Dec 2026 20:05:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530709.1713387; Mon, 14 Dec 2026 20:05:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIa-0006xb-5q; Mon, 14 Dec 2026 20:05:28 +0000
Received: by outflank-mailman (input) for mailman id 1530709;
 Mon, 14 Dec 2026 20:05:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIU-0005tx-SN
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIU-003mAz-8U
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:22 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be3-2eae-0a2a0a5409dd-0a2a450b8ae4-44
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:22 +0100
Received: from [52.101.83.143]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204c01-b7e8-0a2a450b0019-3465538fba4d-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:22 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by GV2PR03MB11232.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:20 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:20 +0000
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
 b=T65Wb2R5D0eYr1XBwzdX/CmoTsvzLR3gM4gv/ATsVEFmvTGutyOH+Ez4V2qgArjw97pV8N8cKVT4BaZLcwAlTqmn7+1ec2REUhjBxqqoA+0m5M5dmaNmKGhRnW1JzdgUqbtDfLTq7lsaXawBIt963xQ1Mhm6YTk/YN445K+Ap1VW9aV3atIqzfGjThTKVgVCJxM5OPiksvmGj5zBFFsLLcRNiQkdN/27QXAcfqFtANFtGp6A9PlgWlw4WgBFWemAB4xv6xNLY9AyMJs53779sjCMzYO9wO9rrKtjWLjhUT8aPOzxS7Pn/uVg6Uxht4D7TGPmf+huiDGueAx/P4CFAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ff+LEXcFcT3OtOY/IUeWjevqSUz+Oh4SyQ22d0LaCYk=;
 b=gEy2EfSw0+sSVwZVOEdT8s7LXQzZZxpS4rZCwyXCxOHqXf/FLM8XbG9F99cs70Qq5pbYljuf2sjUteSGmm7olg7QYZCiwEVCl4xDcnEfJ+7D+HRKR1J5r3XUr7ygTMIjUO6Qw8lQJnApeGDa0yZEfkDxhb+fZsM/2jAN8JYo+TnGFr6poST1IPhngAWJKpeN3rX4fodtWPBE0KFUyqJ14brcPCHxunox1rNaFTdgEYPbOaRmu4xZR8DCYg7G8Kp1WCsD0QMVAcYgRVzC5VHnjGJKufq4Rr3F5aTBtJKxWnhjefS+ZxPsLHD2I/kGM4eBnFpaLsl24i006JKgZ9xyVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ff+LEXcFcT3OtOY/IUeWjevqSUz+Oh4SyQ22d0LaCYk=;
 b=udp+60HtYzyCOocAKnC3GLdLFoacHPBzqGlPRcsKfo4Hu0Gu0euhsm9KRAPF5ZfHVMycE3rUJJK3+kABodgH0nAJDhjuqwRwdP26DRLmDuBzvyueG1uwCeBSVesBJqug2VmIFQoS3+jiW7Fj2bh9hJrynNjbsojczp08PPDEZQ/3q15AwFdQxAasaL6xrlBiIHEfbvv6UCa+UefTc0ioM1zEJC4/cQ6NQsDLxOKby5R9kymheyCJsgOb3U05GQJp6vi1sP253as49Y7NpeypouzUv7vlA8TmR/L7+ty2qA/Jl3MPqWNzMJywOVOxf0NpOAM5SUb/M/OAz5B6m+ubIA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Jan Beulich
	<jan@xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: [PATCH 20/21] x86/hvm: address Misra C:2012 rule 13.1 in save and HLT
Thread-Topic: [PATCH 20/21] x86/hvm: address Misra C:2012 rule 13.1 in save
 and HLT
Thread-Index: AQHdjAZtCc+Dd++Uk0iYINId55nwDg==
Date: Mon, 14 Dec 2026 20:05:12 +0000
Message-ID:
 <48f45d8f1e2f97de6717317f7305766f7fae9ac8.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|GV2PR03MB11232:EE_
x-ms-publictraffictype: Email
client-request-id: 3560b83d-5150-4454-b66b-0bbf09bc3577
request-id: 31d4b706-f596-41a4-1e2c-08df5a1d9491
x-ms-office365-filtering-correlation-id: 31d4b706-f596-41a4-1e2c-08df5a1d9491
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 fu/AI6Wf/eJNwnUfp9bcN7va5ufsVqvatRE/vZRE1PPLm6rC3T70WGyYq2ySF0SILnzhvktzXPgXW0k6AB5u8BNg1kAdHwg7pSOCvFtgNMbHcknyu3W6096ELM6l42pEFHVudyktwrDCvwIFEAYaYf5QlJREfsQIh9TNHtSM+Ty6OS91ukRG4FWNvELVepRFmgdr0rk7B5LngtO0TX7wTnOwsr3v5oWW4YdnwYuyReRG/zGAzmgzgFpFnTWkhLCR3Gj/oR4joijdyCMSEAkPKnRpVYBOv3FBQNWPZYF+vYmWkPJvWZIpHVxNHDJZDfSyRwhR82nzj/LBFhAmlblsJOHt0xo6XnBYejgna7hj2bmPxb56wfxOC7M/clFaAMYzHBHDznOmXRInSkIq6Y9nd67UpIv4rFA1jQLs5VVdtpKPobd2Mszu0LDSilXyPFg8CFN8kL9XYS67dvKUASyYSQRJItreT4OKzAn0sqYEeXibuxwLxs5l4Mcxrdfb0O5jd1Rk6uJaPOEpjsVBxnOV5xX17AcBnSjzOL7NZpzE+FNhbMKvOdq+N0vFPjAe7Q8GHxaKvtrWf/RIR9hUIKw8q78IyHvr7V+vKHSdOJC1tXLMtnLf429RNYXj2DlrM+I5FlNmGODilWialGifvUTAsecxQtaKMDp7f0mDShlnOowkyiqwAa7HLrHc8o3N/wDALTOLjOLWcfoHBp+25iIvMf9omaWghT4JayiaXBcHWcU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QUhTbXMvMWs3N2d0Y0RENkhtVi9SeXdCMmIzb3ZQeXBiREh5dzNIcHEzc0R5?=
 =?utf-8?B?RWhUdm52UUtoU1hjU2FXdlRyWmV3TkZESW9ManFLWDdDdlR1NXc0OTQ1azBl?=
 =?utf-8?B?cE5VbXBJMFhjZStBemRGSWU0VnpSRlY4b0JlUThzUERDb1Y3bUxCSEc2YVNh?=
 =?utf-8?B?U3VySjJNTmpIc3FublhSTjNFV09uMDd6QUZKeGFKVEM2b0ZYSGFaYUthdzNF?=
 =?utf-8?B?cThHajFXSjczUG4yS3ovZDN6WkNwWTBVbzF6M2VMblo2RTNYT2pJbkR3SFcv?=
 =?utf-8?B?ekhldThabXY4LzBKU3QvclBsRnM5Z1pQNjVBL0Y3VHIycHpjWGdJVkNTT2tK?=
 =?utf-8?B?ZkNBT0V4elRDWkFHbGVaK1VVditNamM4MmwxS3FyMXIzRjQyVElVVlh2T1ly?=
 =?utf-8?B?OUYxcDh5cnRXRGV1NjBDVXEzWWNBMzFZZGlPUjd6ekMxME0xVXpFRUJ5bVRp?=
 =?utf-8?B?bzJjN1VlUmVocGVWLytzME01dkptbnB5NzNpaStPODRxazlkVGppNGoyQ3hm?=
 =?utf-8?B?QmJmV0xFUTJTYlJUZy9pb3JucjFuWU41WHRHeGxwVmxCdHF3bHNxTmFadDcy?=
 =?utf-8?B?eElyMmYvMUdrZXdwaWEyTGhDTklEZzZ4S2poSzY2dTJaT1NiRVM5Mmw2ZTM4?=
 =?utf-8?B?dzE4VXlsQ1UrMEpmRlBiVlMzUlNmZXFTdjhaVGo3b25hamlsa1JnamJqa1Mz?=
 =?utf-8?B?TlBsZEFuYWtnUHNuWngwR3A3ZVlSV3d2TG5uMGlPQzhxeEJSZEJGQU1jMGM4?=
 =?utf-8?B?N0FtVHdwRE91SW5SQzZ2T0VuaE1oNlQxZHp1WlBPcFpRYWluNEgzc3dwck5v?=
 =?utf-8?B?L0d5N3ZyYy8wSUI2MlByZmZnWTdFL090ejBNNFA2SnB1WjFrMkFxRDRhU2Mw?=
 =?utf-8?B?U1JqU3F3L3NiRG1POFF2NllZUVBZUWFPcUNsUUttdkVtV0hsKytiT2ROU2Rh?=
 =?utf-8?B?Z2hPRExZMy90R3JLQXNWeVhSMWk3Tko3NHUyNWNVRnlwd1BVVDNyeC9uRHM2?=
 =?utf-8?B?UkdUT3ZrWVNMczdCYzU1bm00aGYvU3lnbU1XcUs4RzNnVEtWSDV6Rkc2RVI0?=
 =?utf-8?B?WWRZNGpuUEI5RlVIOEEwTW0ycytRK1hVRFJHdEJkQ3p1N3pzQ3RpODVFRzhH?=
 =?utf-8?B?SGJ6Wkl5bGVsYU83QS9JcnptRzg5L0ZHWmxzSGNZbHpjNFBySDl0WGVmcFdH?=
 =?utf-8?B?eVVUR1g2TlV5TUJuWXp3OWhUaXJWdlE2QVRDZ25rQ01BeWpReW1tVmtuRlVB?=
 =?utf-8?B?T3Vyb1A4bmhiS3hHdFl5T3pXUld1Q2VRYjYwZVowTmRFZ2dZcGZzR21USjcv?=
 =?utf-8?B?eS9xNDczdDlUOHVBOElXeHZxSGd5ZE5TOEV4TENDQTVOcUZrUGx1ZnBBZ3E1?=
 =?utf-8?B?Q3lPZXJJRFZLclpmRFBKdVlkWEdTZitGWjlna2FTQlpiTFozNThYQmlrKzJp?=
 =?utf-8?B?dzFSSVdMeFRjajhVNDJtL2tlNXZxQlE2SVhjM3lMbWN2RXhEMXA2T25Fbm5v?=
 =?utf-8?B?VkRrbm5pcHNyS1hSZWcvRlhMeFZTazlRM0c1V3dDMllhSHFtU1h4TEx3VERB?=
 =?utf-8?B?RVFZU09PZ1dpMGRpbE1NZzd6WWg5MUpYa3o0aTBlV2JlZGxoY05hV1ozemxp?=
 =?utf-8?B?SDFLTTNoTFR4SjMyNTFFY0E1bTFUNk9leXhRem5QWlNvRXNhelhKaU1YL1hS?=
 =?utf-8?B?STYyRTF0ZCtQaU9RaXdodUpkZmVzcWxCeUZhNUdlbGhVSTZTUHo1d1J0Wmts?=
 =?utf-8?B?c256WVVSTm85ckFWQ1BVbmk5SUM3Nk1VZ2pQK042NUVNRi91QXZMVnZoTm54?=
 =?utf-8?B?dHBNUllKSkx5WFBpY2RtK1lMMGhIczRiUHZUeW8yTGxhSDM1YU1QMUhydEFU?=
 =?utf-8?B?cUJ1WnRyZnZBaWdzcTFxODFKSEpCWWRNS205emlySTdkSzdNcFIvY0RZbDV0?=
 =?utf-8?B?U3NtckhKMnJ5U2pyZDJReHdNNDlub1lFbW9jeExIZ1Y3cUszU0pLK3pZakdV?=
 =?utf-8?B?RGoxZkRha2ZOL1RuZGVXUGk1ZkFkNzZRQ2ZZRm94K1lTdEFDM1FtSTRsOWI5?=
 =?utf-8?B?VEFHY2ZMald2Q3dsUVJtdXlLanp6eHI3ZTF5WGs3U1ltZU9HQjdwZlNwZDhs?=
 =?utf-8?B?d09tRHpPVlAyWkpKMllmemlZQWhtUUhyT3drM0VKU0h3eVJuRjNzMCt4R3FB?=
 =?utf-8?B?eFZIK05kZnJVdlcrRzgwUjF5WFVZTktwclpDN3FlcTZxUnI5dlhXaUhOcFVw?=
 =?utf-8?B?cFBXaUhaVVpFSHBqWFQ5Rjg3czNpcjRvbE96STUwWG1CeWw1VFBvR1l1OFJI?=
 =?utf-8?B?enptOWNJeWI0eFZwL1Zndncva0ltQXlWQWlGSWtSMjRxZUhjS2ozYWtweGEv?=
 =?utf-8?Q?r/+Yynpk6Vc4juhA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31d4b706-f596-41a4-1e2c-08df5a1d9491
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:12.6272
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HLr9OQaCTy1j8Rv+LpZON/hbP++qhLuajnK5sHoxxI4GKVRzLIvhKZUjXXEkadvjYL8nIk/6opIRx7a5iU1fNhx+dALXmXPzgL9EtuCwp6Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR03MB11232
X-purgate-ID: tlsNG-42698a/1797278722-1BCD79EA-A165688B/0/0
X-purgate-type: clean
X-purgate-size: 2644
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aHZtX3NhdmVfY3B1X2N0eHQoKSBjYWxscyBodm1fZ2V0X2d1ZXN0X3RzY19maXhlZCgpIGZyb20g
dGhlDQppbml0aWFsaXplciBvZiBhbiBodm1faHdfY3B1LiBodm1faGx0KCkgcGFzc2VzIHZjcHVf
cnVubmFibGUoKQ0KdG8gVFJBQ0UoKSwgd2hpY2ggZXhwYW5kcyB0byBhbiBpbml0aWFsaXplciBs
aXN0LiBCb3RoIGNhbGxzDQphcmUgcGVyc2lzdGVudCBzaWRlIGVmZmVjdHMsIHdoaWNoIE1pc3Jh
IEM6MjAxMiBydWxlIDEzLjENCmZvcmJpZHMgdGhlcmUuIFJlYWQgdGhlIFRTQyBhbmQgdGhlIHJ1
bm5hYmxlIHN0YXRlIGZpcnN0Lg0KDQpUaGUgcnVubmFibGUgc3RhdGUgdXNlZCB0byBiZSByZWFk
IG9ubHkgd2hlbiB0cmFjaW5nIHdhcw0KZW5hYmxlZCwgYmVjYXVzZSBUUkFDRSgpIGV2YWx1YXRl
cyBpdHMgYXJndW1lbnRzIGluc2lkZSB0aGF0DQpjaGVjay4gdmNwdV9ydW5uYWJsZSgpIG9ubHkg
cmVhZHMgcGF1c2Ugc3RhdGUsIGFuZCB0aGUgdmFsdWUNCmlzIHN0aWxsIHVzZWQgb25seSBieSB0
aGUgdHJhY2UgcmVjb3JkLg0KDQpObyBmdW5jdGlvbmFsIGNoYW5nZS4NCg0KU2lnbmVkLW9mZi1i
eTogRG15dHJvIFByb2tvcGNodWsgPGRteXRyb19wcm9rb3BjaHVrMUBlcGFtLmNvbT4NCi0tLQ0K
IHhlbi9hcmNoL3g4Ni9odm0vaHZtLmMgfCA3ICsrKysrLS0NCiAxIGZpbGUgY2hhbmdlZCwgNSBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2
L2h2bS9odm0uYyBiL3hlbi9hcmNoL3g4Ni9odm0vaHZtLmMNCmluZGV4IGM0NjhjNjQ0ZWQuLjAx
NjM3ZGU4NTAgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC94ODYvaHZtL2h2bS5jDQorKysgYi94ZW4v
YXJjaC94ODYvaHZtL2h2bS5jDQpAQCAtODI3LDggKzgyNyw5IEBAIEhWTV9SRUdJU1RFUl9TQVZF
X1JFU1RPUkUoVFNDX0FESlVTVCwgaHZtX3NhdmVfdHNjX2FkanVzdCwgTlVMTCwNCiBzdGF0aWMg
aW50IGNmX2NoZWNrIGh2bV9zYXZlX2NwdV9jdHh0KHN0cnVjdCB2Y3B1ICp2LCBodm1fZG9tYWlu
X2NvbnRleHRfdCAqaCkNCiB7DQogICAgIHN0cnVjdCBzZWdtZW50X3JlZ2lzdGVyIHNlZzsNCisg
ICAgdWludDY0X3QgdHNjID0gaHZtX2dldF9ndWVzdF90c2NfZml4ZWQodiwgdi0+ZG9tYWluLT5h
cmNoLmh2bS5zeW5jX3RzYyk7DQogICAgIHN0cnVjdCBodm1faHdfY3B1IGN0eHQgPSB7DQotICAg
ICAgICAudHNjID0gaHZtX2dldF9ndWVzdF90c2NfZml4ZWQodiwgdi0+ZG9tYWluLT5hcmNoLmh2
bS5zeW5jX3RzYyksDQorICAgICAgICAudHNjID0gdHNjLA0KICAgICAgICAgLm1zcl90c2NfYXV4
ID0gdi0+YXJjaC5tc3JzLT50c2NfYXV4LA0KICAgICAgICAgLnJheCA9IHYtPmFyY2gudXNlcl9y
ZWdzLnJheCwNCiAgICAgICAgIC5yYnggPSB2LT5hcmNoLnVzZXJfcmVncy5yYngsDQpAQCAtMTcy
MSw2ICsxNzIyLDcgQEAgdm9pZCBodm1fdmNwdV9kb3duKHN0cnVjdCB2Y3B1ICp2KQ0KIHZvaWQg
aHZtX2hsdCh1bnNpZ25lZCBpbnQgZWZsYWdzKQ0KIHsNCiAgICAgc3RydWN0IHZjcHUgKmN1cnIg
PSBjdXJyZW50Ow0KKyAgICB1aW50MzJfdCBwZW5kaW5nOw0KIA0KICAgICBpZiAoIGh2bV9ldmVu
dF9wZW5kaW5nKGN1cnIpICkNCiAgICAgICAgIHJldHVybjsNCkBAIC0xNzM1LDcgKzE3MzcsOCBA
QCB2b2lkIGh2bV9obHQodW5zaWduZWQgaW50IGVmbGFncykNCiANCiAgICAgdmNwdV9ibG9ja19l
bmFibGVfZXZlbnRzKCk7DQogDQotICAgIFRSQUNFKFRSQ19IVk1fSExULCAvKiBwZW5kaW5nID0g
Ki8gdmNwdV9ydW5uYWJsZShjdXJyKSk7DQorICAgIHBlbmRpbmcgPSB2Y3B1X3J1bm5hYmxlKGN1
cnIpOw0KKyAgICBUUkFDRShUUkNfSFZNX0hMVCwgLyogcGVuZGluZyA9ICovIHBlbmRpbmcpOw0K
IH0NCiANCiB2b2lkIGh2bV90cmlwbGVfZmF1bHQodm9pZCkNCi0tIA0KMi40My4wDQo=

