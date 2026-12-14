Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0FA606B5AE
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=e1ZHkwVX
Received: from list by lists.xenproject.org with outflank-mailman.1529661.1712409 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2BP-0006JL-In; Mon, 14 Dec 2026 09:17:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529661.1712409; Mon, 14 Dec 2026 09:17:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2BP-0006J8-FE; Mon, 14 Dec 2026 09:17:23 +0000
Received: by outflank-mailman (input) for mailman id 1529661;
 Mon, 14 Dec 2026 09:17:22 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>) id 1xd2BO-0005uc-02
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:17:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2BN-00BzFB-Cf
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:17:21 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b1fb417-8faa-0a2a0a5109dd-0a2a45049ea2-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:17:21 +0100
Received: from [52.101.65.139]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b1fb41f-b57f-0a2a45040019-3465418b81ab-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:17:21 +0100
Received: from GV1PR03MB120935.eurprd03.prod.outlook.com
 (2603:10a6:150:3be::18) by VI0PR03MB11396.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 09:17:17 +0000
Received: from GV1PR03MB120935.eurprd03.prod.outlook.com
 ([fe80::8c9b:9115:4b59:274a]) by GV1PR03MB120935.eurprd03.prod.outlook.com
 ([fe80::8c9b:9115:4b59:274a%7]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:17:17 +0000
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
 b=xu4t8wIszBzkxzr7h/CprpN8IKA98hPFhVyh7P3aSUOUvN85N+Zlor9SwodXW0OGytY8X+HtloKedzaB4krf1jdtqwa67yCfjv5gT8uHNkcQDjzrhJTXoxk0QxEXAYqZ3/qG9PNCxWWIQYMp/Mcny53/AkhVSxPs2J0nYKZHG4wvPFPm7Cb9QFOLSVWozMVgSNsWM/3WtFHw8oWd8dsLoP2zl3kIiMCyiJWoSgg3Yn0JD8ZWXWOL5yMoU5vc8JmEj13kSexXrw3hCcWUZz/gvzzdU1TVvjGwxJPwpWb20zbWLWDZm7xEg3a0VDffW2yf9GH0szUGLDPch2ccqs1S+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=27WZt4HueQf2VkizMhtj1l+9CTKWRYyuD0qDldZftGY=;
 b=oU3rjkXLt3IIAd/d9GcJxF7EvKryb4of14N1UxsM8QEbvs35JSuLhazrUMHBKCjm2oxa5oVGY8XYxAEXeJcF7UP5HR9X4oXiuTd/EO+ru0zDqJ8pkEEX3LckiI8pYne3HczbIwDlLUAxPtE3A3H+Q4+VpBRf37VxxpzGmkxrDO8wDuA3Uuq8kv1gzLJDyC3Y5Qo+Co0LgWaQ0vdD9v/dsAcQRJTqPC3Mcnnz/VoAZRs7g5AV7BdmQB/6ajV1qLgZ1X6uKazuEjnovtjUIWPVnmL5j9AsAT3a8v1nEV88wU39XjP5QBQYafDBq2pIi36prVz3Bm8StrKNtMeXhl2KIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=27WZt4HueQf2VkizMhtj1l+9CTKWRYyuD0qDldZftGY=;
 b=e1ZHkwVXiCuboj3UpWdA1VwmWPrAHQO8HOMt++4YwriI281PZ4MIoR1D4uOdXXwC3YmQTwjzv8BaVX/SRJZJzQGz+J6SKqtfcGiMqLam2Zo9EDGMGC44AJAcyHeYx85VdAPETAO+nHB4iIh1EbALYB8g7PaGqv9jyuXEu8V8ieDe4hPS25/i+eNmim2x4Hho1MIPxNhu40CAondOSs/c0aYQ7z3J9P6N/PUgWviYMRLeyFLtPCcIUVFpREoFWq1OIQ87/zvT9fNrs40BgMRnNWJJ67v5Mir4K1fo9lSvhbOUGWysB2MDRWNpDP3HlxCIRahoQbZdTvKZdTBKJgsjsQ==
From: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 0/3] arm/pci: Fix error handling in host bridge probe
Thread-Topic: [PATCH 0/3] arm/pci: Fix error handling in host bridge probe
Thread-Index: AQHdi6vpjXV+WJevlE+7eCeaZf4oow==
Date: Mon, 14 Dec 2026 09:17:16 +0000
Message-ID: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GV1PR03MB120935:EE_|VI0PR03MB11396:EE_
x-ms-publictraffictype: Email
client-request-id: 60021e59-e143-4e04-b33b-c8a131b664f4
request-id: fad64263-6fde-414f-56c8-08df59c30c54
x-ms-office365-filtering-correlation-id: fad64263-6fde-414f-56c8-08df59c30c54
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|42112799006|10067099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|11063799006|38070700021|56012099006|18002099003;
x-microsoft-antispam-message-info:
 v1xbSE85YvfNaloY/PULXbWUgLO/v6XsfGY13VjVwBYzUyZFFfLCcL6jxzrAD3vUv6p77aIfg4/yns5SUfsO4IIn18C1aAENZlM3VvIdG+cMq/T2EHdbAd7+BJfr46luY/q0Czm1bFCg3PfrK2zL4bkiLcKP0q7zmbvJjX9xUZtTnYFsifh7VD8H9rCAb0I9JMuPuLrcBw+3kGZACg9laG/WyDZ632/ccRFuH3diDO6Qz109qGg6v0TvVD5vwl3UqSnWjudYdmw5jsZEHIiXLfldHwyvSd3cdj+43bqgYE2aNoZSgK10nI/89sA3UINFqrQlxtRqqDAIrBEhOSKJv0naxCVKASvKzUeQRaHz0P79ltb3QYrQT4+QvF4KYDE4rK3Bg8IZxBwwHzTjJnec0i1l9GnYGBvhLQZCZ++pWmxMuboabr8Xfxwu76KzDDrQHb0LlL1YymWJwwB84wPabCJVoVad0VBiQnO+FOJ1eDSjWGVv2e1VNgqMK/tUlCtM6yILF+U0zzuwtGh6Dwz8SiqYnjDLAdKlQD0i8pDMOQrWRFDDhvjeGAWt3vmTMLDWejIL+EijDK5y8LJJq0ehuw2If1s9NlhKmwF3AVzhyP7kQM6xyCibrLpF76i3p7OvEW7ysH9mnPDGypl4tWGfZWOpWvpQJqLDjqXmCUXRZiyIcalR88fjZK32mVPaMNxYXkexMHnm6MJnExrdMjvUSGUH7m0PO11Tk5Cz/tpsfOI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(42112799006)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(38070700021)(56012099006)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c2xJM1h5emxKTzVwMXZnWkJqc1IwRDRTeUVpM096Y0c2NHQ1aXZzTmFyejcr?=
 =?utf-8?B?WDVmclBBMzNGaEd6YVNIY3F2UFBWc3UxMEtTbzlvbjhvR215N29Nbk52a2l0?=
 =?utf-8?B?QjgyWlZXSnN5RlpKN3J5aFBGYVl6clJEbDVhejJyak9jYnY5bEdLV2JwdHVV?=
 =?utf-8?B?R2U1M3F0dExiZTVHYlVBMUZyT3kycTNwSVdOZmxOVmNEMC9jTTNBclVWYkJH?=
 =?utf-8?B?YlVaUFF5OGlqQ2ZiVFE1c0E2N1hBUEU5S2dNb0VPYU5FbEc4dzdXQkdUbWdB?=
 =?utf-8?B?eUszSzVoUTI4T0xDU2trVTJ4d1FUSjN2aVlpWDEvdklTS2FBMndBRjk2UHp0?=
 =?utf-8?B?SlQxbnVIRlUyd2NFcEtzVDE2cjVMR0xhZEc4Rno5WkNZZFR2WFJnM0RBWE5j?=
 =?utf-8?B?VmVjN29PcHlpS0x1Y2RtMEVvRnBpWS9DY1EyUXlzLzBtTHl6b1dxdTlqNVpD?=
 =?utf-8?B?QkQzby9aK1FYNW14T2VGRzBtRUhqamlJMXc3NWxnSVRmcGR5SkppLzBXZ1BU?=
 =?utf-8?B?RGl1b2xtczV5VUo3WmdpeXR5bEhBbHdGeVdTMy8rNmNSZng5ZnFaekhnZGNn?=
 =?utf-8?B?Mm1lRHdYWm92WXhJcDNMMDcvaFZSOXFvd05PU3ZwUzZveWR1bnN6R0QxdVNZ?=
 =?utf-8?B?S3NQdmhBdEFBZVc2aVR6cXNuanpDeENEdmxtYmxKdm4ySmdrbHFnUklXazkw?=
 =?utf-8?B?N2J6YTRxUnd0ZDhydmFFcjUwRER5ZVo3Mm53ZHc3cDRTWDRjOWJuTkxHRnR5?=
 =?utf-8?B?NFpHb2JUVjFueStWdlFSVnR6QkVDMkUyTGFIdjY5clJNSlF6T3RvRjhiKzJt?=
 =?utf-8?B?M1VrUC9aQVlmaDZ4a3pVK24reFdqbmd0cUdOR3JYMGhpa2hlbWZSU3A3VTE0?=
 =?utf-8?B?UkJpaEx6WmIxbG1vRjF2ZnhINUxMSlBJRUtFMVZ4WThzQVpuNmNVRlowcEZK?=
 =?utf-8?B?c2ZkKzJuS3NIMjMxN1Z1bndGQXpwWlVMdk45STR0VkE4T2hKMmlBT2VpR1c4?=
 =?utf-8?B?MFRXK29QT0pXWFFuWlZXU1J5aU5qSmQvOFZtUTlMR0h0akpabmRsaGYwK1kr?=
 =?utf-8?B?SDFzQ3RkYnI5cG1pMDhGNGJhRkN4b1QxYVliNWlFSXNJZ2JFQ1EzZXhKQlla?=
 =?utf-8?B?NGcrVFhOdTNrTS85N2hVMDJGS0V1ZFVRY3pIbi9mK3VpSTNZbXNxTy9ySmxF?=
 =?utf-8?B?c0R5eXd1SkxHTHNGQkpCTWQrVWNTRDVTSTROYnpuRUx3bWJNaGh3VStMVEl5?=
 =?utf-8?B?S0RoVTRJVEdwUDFWR25oSVc5cFp6bkNkZXZXT0NZaElINmtRUEIwcEJwNmQv?=
 =?utf-8?B?VHlJWGx4RUJicmV4TnQ5Y0t3c0lWS0VyTW91SHRKR0trZFhvb2R2ZTBxb3Bq?=
 =?utf-8?B?TTczR1haNk9PU1h3dEhDOEhpdjlFK1NOek1CcWhzdUFhOFFJVGlZNHRsWkRU?=
 =?utf-8?B?TG9qNVF5OVVGVUZaZG9PWnJXUEJaamhHbE1leWZDR2ZlSk9jWk40T2FvUnR4?=
 =?utf-8?B?UG1YVUtXejYzUVAwdldUOEFjZDVPOG1sSzFjRmlNWEtBaWxDMTlxMldKWG83?=
 =?utf-8?B?Y3FYbS9jUkVYVzIwNi9sYkZCMWVCaHhMaURDWitVbHhGNjlpTDYvSFljalBH?=
 =?utf-8?B?Tk9RVVVrZ3VMeHBDV3JablJsdG1ITUpWcy9iRmxqTit6WWJYaUZrY3QvUXFv?=
 =?utf-8?B?cXRzekRlMDFZa3B1RVQzN3dBSE9NTGJ2bXZibGxjVEloaE9USU1ucFNVVENT?=
 =?utf-8?B?eE9Ibnpka1NZVHZKUU1TdXRnQUJPVk9yTmNwdjIvbDZKdUdRckw0VUxkekpG?=
 =?utf-8?B?RXMwWExQUmlvNEJVWjk4RG9vUkJ2d2dnZ0NoOUpwZzlkYVZUZG9yVU0veG8r?=
 =?utf-8?B?RGswTmViTEl4WlA2UzNQQlRWQ0FQSGdkQzNhT2g3R255QjRDbm4wSzFacHFJ?=
 =?utf-8?B?SngrNXBkekhqckFOekNSYVM5ZkR5RXczYUVxWk1HREZmQm9GR1FITEliSEQ2?=
 =?utf-8?B?L1Q5VDFYYi9NbzVCK1Zva1plcWlsdnpEeUpWMm5uNDZZT3VIL0piLzVaVkpu?=
 =?utf-8?B?dVNJZHVFcHl6VDFEVmxiaitjZ3VpZ1UxU0J3UXBqTkcvWGtMY2gybzA4aGtx?=
 =?utf-8?B?OEhWeWJBdHBsaGZaNDBNMFc5YUxHWitDdWxXK3R2QllLazhJRnpUQ2NKanZ3?=
 =?utf-8?B?TG92Wk0zMHFJa1ZRSGVyK0dBVjNUVXZEekkxdUIwRlVWWm94ZUlEYXhLOThr?=
 =?utf-8?B?TXMvT3ZjS3EwTFA1cVR1cWxhTlNTMGtZaFk4RTYzZ3U4NHdDYUpmLzNkNTIr?=
 =?utf-8?B?cVN0M1VnRTh6Lzh4THR1eHFKSHVaK1I5azRsSTcvTWt2SnBZVkMvWVNicnc4?=
 =?utf-8?Q?elbtCo/2VBPhZJSpFN9KVWONd4XQ0l1qe6xvs?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV1PR03MB120935.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fad64263-6fde-414f-56c8-08df59c30c54
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:17:16.9722
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: G8xiyBBEapo5PkAJMnUIU8tknD7bos+LnY6u8dkxKy738BKUg+Mg0BqxKp6/M1WLZrsl/wjueKdnsL9MiJEnO6CI0BrNrD6ddYwfXC/3xHs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR03MB11396
X-purgate-ID: tlsNG-ebf023/1797239841-536C2B50-43AB4B4F/0/0
X-purgate-type: clean
X-purgate-size: 780
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gYWxsLA0KDQpUaGVzZSBhcmUgdGhyZWUgc21hbGwgZml4ZXMgZm9yIHByb2JlIGVycm9y
IHBhdGhzLiBJIG5vdGljZWQgdGhlbSB3aGlsZQ0KcmV2aWV3aW5nIHRoZSAiQWRkIFItQ2FyIEdl
bjUgUENJIGhvc3Qgc3VwcG9ydCIgc2VyaWVzLiBUaGUgcGF0Y2hlcyBhcmUNCmluZGVwZW5kZW50
IG9mIGVhY2ggb3RoZXIuDQoNCk9sZWtzYW5kciBUeXNoY2hlbmtvICgzKToNCiAgYXJtL3BjaS1k
ZXNpZ253YXJlOiBSZXR1cm4gbmVnYXRpdmUgZXJybm8gb24gaW9yZW1hcCBmYWlsdXJlDQogIGFy
bS9wY2k6IFJldHVybiAtRU5PREVWIGluc3RlYWQgb2YgTlVMTCBmcm9tIHBjaV9ob3N0X2NvbW1v
bl9wcm9iZSgpDQogIGFybS9wY2k6IFVubWFwIHJvb3QgRUNBTSB3aW5kb3cgb24gY2hpbGQgaW5p
dCBmYWlsdXJlDQoNCiB4ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNpZ253YXJlLmMgIHwgMiArLQ0K
IHhlbi9hcmNoL2FybS9wY2kvcGNpLWhvc3QtY29tbW9uLmMgfCA0ICsrLS0NCiAyIGZpbGVzIGNo
YW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCg0KLS0gDQoyLjM0LjENCg==

