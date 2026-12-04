Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98750606A681
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=pLOe8oMF
Received: from list by lists.xenproject.org with outflank-mailman.1513877.1705297 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZOtn-0003cp-EB; Fri, 04 Dec 2026 08:44:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513877.1705297; Fri, 04 Dec 2026 08:44:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZOtn-0003ci-BK; Fri, 04 Dec 2026 08:44:11 +0000
Received: by outflank-mailman (input) for mailman id 1513877;
 Fri, 04 Dec 2026 08:44:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xZOtl-0003cW-Ey
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 08:44:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZOtk-004PFq-H5
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 09:44:08 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b127d49-8faa-0a2a0a5109dd-0a2a450489ea-42
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 09:44:08 +0100
Received: from [52.101.66.139]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b127d58-b57f-0a2a45040019-3465428bb8db-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 09:44:08 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by BESPR03MB891445.eurprd03.prod.outlook.com (2603:10a6:b10:118::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 08:44:04 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:44:04 +0000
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
 b=RxCmG+apATTBjZxY5juKKWzH6GZCPvCR8Csj1ly5QDSWy1XITLt52RMpiBFDzMzdtaPT5zoJcnXd8h0IqGshgJXPqubevmHjX9nJ9IWddy1rS1H5s88M3NYioJn6lYzuEVHbulq4sBsRZfBh7Zj/i9dJv6188O2XkTe4iHlQLSQ2u9rJCgYcPoYlf9d9x1sHWOntHvYtWL+lIQ5oH+06g/6+d1jXjv/jVRN14ZeelAAJ138s1tKKjftU8NVyRYtesxp/VvlGM5kGh+RNuI3dC5ouMcmjjV6V5vhEpda5oICd7JUxnczBl/NwdTOF0oflaIZc2m9ClwRXxnDFl47pAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rx8UXZArrU8pxaSi56+rX2ZIpM+tVJbE2gnTap1beeI=;
 b=C6cSQZyIMHd9mqkWfJZp0bv30v3Ck1yRo+M5N+4CQ3HUOPFx8d531rdseu3hGMeuVcwKwNBzIsaced8+At8Kh7skwEdhU6zWvuZjOLfpvotH+Xor9AYuOQ1xBPWjlY2Mdo3yRvnz1uBWUXRZB10/EZZ1BDI/4aghWCk44ehYOXCWS3SA1xw6Sn1qWxqmWtArYRHK0RMdQre5fvjb1d+ml1nDXZZ29n+ioPFemcVrHQMSZj89bA1GiDJQatNn+4RUrljHqfBQV193uicJxKJhKM949tLqCiowHepFmogW+ZO6RQ4lvBsCe8owaJt/M8OtcRr8+35wjDKjogTzyK3hMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rx8UXZArrU8pxaSi56+rX2ZIpM+tVJbE2gnTap1beeI=;
 b=pLOe8oMFRwIoYkl9e66b/7uBPKw2BSCDOw8SmsZI9jZgSZTLvXvyMF1YcwW28RZYiPpRNT6xPBhKrDfvaObfqAzi3hBz00jLIVVVDJq1JhWtnI+HpkTaPQLDllgAnefbjXHoxgBzVkZA1e+31upg6aAMJptm3VUdckNyLz3pAma1pGY6SzlYIMkCRgh2HnC21MW53khUSdqWkpo+7S+XfWP0WwnCFXID0erIR7ZRVbsgBD/Zs1YM+dPSbEcRGKcau1S3tT0iW/DThKbmBt1axKZIyyX7rQ6NMFid5e+vnRd0ut7fer8e4in0OEjjkseXOFn+sJJXEP8gZo/N9LGfFw==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Nicola Vetrini
	<nicola.vetrini@bugseng.com>, Doug Goldstein <cardoe@cardoe.com>, Stefano
 Stabellini <sstabellini@kernel.org>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien
 Grall <julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger@xenproject.org>
Subject: [PATCH v2] misra: deviate MISRA C Rule 18.3 for is_kernel*() macros
Thread-Topic: [PATCH v2] misra: deviate MISRA C Rule 18.3 for is_kernel*()
 macros
Thread-Index: AQHdg8udmMcSDSVaK0O75PtHYVXs/g==
Date: Fri, 4 Dec 2026 08:44:03 +0000
Message-ID:
 <9a5e6e8a05ff6f0d5975ca71f25e6311cd092044.1796372428.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|BESPR03MB891445:EE_
x-ms-office365-filtering-correlation-id: 1c9ea0fe-6077-442d-2c45-08df51e2c04d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|23010399003|366016|7416014|376014|1800799024|6133799003|18002099003|3023799007|11063799006|10067099003|261026121527099003|260925021911599003|56012099006|260925021311599003|261022115727099003|261028144727099003|261026140227099003|261021121427099003|260925022911599003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|38070700021|261022105027099003;
x-microsoft-antispam-message-info:
 1iktx5i6Uy0bo8LDIYKvL9iLgXt8kT3GTte03lsEIZ1AdhT5jAfAXU+rKeQufZkHu2kPcL1GtdgXWnER81xowPTBw0AZ74tn5nGjZ0scr2g4hFg+56zWrlK5cQ88CIBFuIy88AUIClTx6QJdv5tYqgymweMoJKxbFYEiiwN/z9IXDWAFGWluGFKrf84rApKK2s0pEk0wEytjg4ArhLgrT3PylnXAjtkbABlxTp6LmGqsS1EgaInnWFEoKAbm4W453wYyNAegu+aKClbyQb/sh/LZbwav9xtjNdwHf+yhMf5dUxldr3U3g0gnqyOH9GCO1py21Fqmm4Y3KzslfUyZxCD5aTiUPTeXrMRshnfFxHZJS/SBJfNAyR9gDzqVlXxLtpDhA0CpO+qANuvwbmXAd7I1NNh+ZkoFAJ4n4z1rKIDg/igNQqPhiOPuTa9dRMdlM5nG0Rlo+ytQHJdZvwdIRAEBlQNLI170HMHuHR+2AHqbIs4k3/MZFxcJtfnqt2JixCOzPqVX58V9r4Ocd+voaEDXTZR3YsV5lahF2222N7Ni9YlBDs9h+ttMAiffB9AkEAk7rAKt1Q0FHUmt61z+U1kEzVAd02JjzxiolwQo58YK9SE6FIjihbG0RZ9OSVFfF7nRmeOC0CsBW4lFV8Sh/veD/yaVKbscO+87PmJFDpv4EX/Ks5w/gUZ5NDVSJqXaHQpcPLlB/34VVhJ1rE39r3d+z1tfz400R82Vyqq+PdE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR03MB7526.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(23010399003)(366016)(7416014)(376014)(1800799024)(6133799003)(18002099003)(3023799007)(11063799006)(10067099003)(261026121527099003)(260925021911599003)(56012099006)(260925021311599003)(261022115727099003)(261028144727099003)(261026140227099003)(261021121427099003)(260925022911599003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(38070700021)(261022105027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NFRPMW1xWVlRdHh6MnRYN1lKVVRxTlc5Yk1yV2ROTVBWRURwdVhSWUUyd3Vm?=
 =?utf-8?B?blkvM0xFR05sQWhEUldaQi8raG1oendYbkozeTF3bXVhQTFBS3B3cnpBeFlx?=
 =?utf-8?B?TFJ0NVljc0lsTTh6VEdSUjFXSFR3RWlDcVBmaWsyUVdhREhHUzBZTzlGTXlM?=
 =?utf-8?B?dnM1NlhHMk1OR21FK01ycWtZVkFrNS9DZWorakNmYzNpengxc0VOYWNUbVpY?=
 =?utf-8?B?aWtLU3lpNm1saXF4RmcvKzhZL1MyU3RnVDJuS29aUElvTDVEOXZuM0tRUyt2?=
 =?utf-8?B?Wk5GdGxZN1M5QVNITmc1a1VQWm5jNGoyM2hVcEYzUmMxTElBREtUbTVVYytn?=
 =?utf-8?B?Q0RPQTNVak14SS9nRFZ0NTVjbjM2MFlzNWVuRW0yUTRNeFBmQjk2UkJlcUhX?=
 =?utf-8?B?ajU0N29tQTgzNU1ZTXVteUtKcXlFSEFsWGFVcUgycUlNaXBjL2srUkxZb095?=
 =?utf-8?B?alJWOHpUU3JJKzdEUlpnYVRtT0lXR0czbVU3SXdKeWJWb3EydlVmRHVNeFMv?=
 =?utf-8?B?bHpNK1pnVlI4R0tYL3JLYkV2QnVjNjlWd2JjMnZSZDJVUER5bXR6OXFDYnZ1?=
 =?utf-8?B?RThWc0xUZ3M2SnVOaExDK3I0VnZybmMzL3pFY1JsT1U2VDBvTVhNUml3WFAv?=
 =?utf-8?B?RlNDVVNkS1cra05iNW8wdUhLRTFMeHQ2K2NnbHVacHJ6QzdubmZ3OXQ0MjEx?=
 =?utf-8?B?N3haRnZHS0R2KzlXVUN1MjBjWFU5UTlSR29adCtmSUlmbG81Q2JtdWxRSVNZ?=
 =?utf-8?B?a0hNU1hCOWo4allBMURFRzlZaUp3bm1YcERTSlRaVGJPaGFwSDQ2OHE4V2Rs?=
 =?utf-8?B?bFVuMGlmaGtENG5pTDJzTG90TGlpNEdsR2tGUUEwQnhVZnJrQmxCdXBPQXZR?=
 =?utf-8?B?R0c2UForQTZNY3RBMGJNRzdwcC8rTTNhTUZ0LzcyaHpXTkx4YkhDOTZnejZl?=
 =?utf-8?B?MjRaR2w1Tm9iZ1ptT0JQOGNZaW1OTldCM2MvRkZkNk5VV2luWk9tUFlVOE1Z?=
 =?utf-8?B?d2MzcUlBN0xqRUdib3Vhb1hWbHpGZnVjUTlzb0VGZVo4cUMxN0EzUEZEYmhy?=
 =?utf-8?B?L0F1YWppV1J3QmwxeXh1Z00wNitBV0ljZDlvQ3lSdE9NNCsvVEtEcWVyM05P?=
 =?utf-8?B?UXAxckdJQlF3Rm1BckZNVlUweHF2cExEbXhoclQ0L1h1c1IvbHNIUGpRS1oy?=
 =?utf-8?B?WDN1UEhzTnBlZzJaY3RjVDdQTTk4OEY0NHdzYTdDNUpmcVlKS09ZMTY2Vy9l?=
 =?utf-8?B?amxSaHdha3p5Ukk3T3N1RVY5YXdJeURadHdHY2VSSlM5RGdkbkNGR0l1VmJC?=
 =?utf-8?B?Y3NjT1NKMWlrcFNXRGRjUEtzNm1JWFFxaXI4VzFCbU55MHYzNlBXQ0tOSVRs?=
 =?utf-8?B?OWI2ek90a3d1Nll2Z0dRRTdIL1B0MHFpV2NTNEdxVk5ncDhadVR1dHF1WHdD?=
 =?utf-8?B?ZFAzRWwzSHRvR3JDM2V5WW14ckhlc2htUnpOS0g3OVpEdnoyck9hQS85MG50?=
 =?utf-8?B?QnRJeUNyZ2VEZHFrTWZLNUlkbTJYYVQ3QU5DUzBDU0UvdzFOc0R1NlJRTklt?=
 =?utf-8?B?UnQ3NDB3MEdBdng0S0lqWUFpa2dNU1FUcmNldlVWdCtwSVpLRXNrbGxmaGpl?=
 =?utf-8?B?NG1lS0g4RzJLRGdBMUtLamRaVkpzWmhiZUxvQ2pCTERCeis4V29HNy9na1Ba?=
 =?utf-8?B?czZaM0lOWkVwNXJsZXQ4VVB5aGlRSkgvM3BLVHo5MkVqT0p1TXdOSUtCTnJV?=
 =?utf-8?B?Z1g1NnhCR3AwK2FnKzNyZGJQNlNtYlo0dzBkdWJEWWdJVE0wYlRlZ2pyV0ho?=
 =?utf-8?B?Nm15QVZ4TVNaVVMySzI2VERHL2c0c1B2aUpvTHp0QlR2aHY1aHY5bnFURTNq?=
 =?utf-8?B?YVRGOXJsaS90K05NdUNBZm5ENTZTWU1QdEk5SU84VWx4MjVNai9CZ1lXQjZj?=
 =?utf-8?B?YWdGSWd5bnduVVlFcTkxdmpOZmY1Ykp1LzB4V0lCb1J1R3JRb1NISE1UcTFL?=
 =?utf-8?B?OERFaEdMK0lOUjBDcUtiZmtVaHVSc0VZSnZnck1BdTkrcGdyenhMVXpYZG9n?=
 =?utf-8?B?YWZzSEo2R0owTC9LbS9vV2lrRmhkM0wyRXhULy9QTmxUNmI0MFZMUmg3QWtP?=
 =?utf-8?B?ZG5WZVprdlFJUW03bzM1NlFaVStZazFqRWhBaTgrZUFWV00wSDlYWTBiYXBN?=
 =?utf-8?B?dmhaWDh1T25iZDVFTUNXSUYyM3hianl0TDl4MXpGVks1eENSQUd5NENBZSt1?=
 =?utf-8?B?dndTUGxMZTJjN3BVMitoMmY1MEh0UU1SY1gyUXNLMmZFT0xVOHlJR3UyaUVM?=
 =?utf-8?B?Q1R5d0RVajFGUWxvTTBpZk03akxPQTFIMnZsSWVNTkhZU3BBTVVXWEJsTVd3?=
 =?utf-8?Q?1xPoFwfY4WH54Uq0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c9ea0fe-6077-442d-2c45-08df51e2c04d
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 08:44:04.0214
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2Xi7dM0exMyxV+nZ01tP3MHCq9uDyvVPjzNoCqpcnVKKTCXtQG5K77efIX8urIyq+QS6+QP2MuBWzlhiTKfFcJFwAAJbzC3C7d8y+hf2p5E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB891445
X-purgate-ID: tlsNG-ebf023/1796373848-524CBB50-A6B4C28E/0/0
X-purgate-type: clean
X-purgate-size: 4348
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TUlTUkEgQyBSdWxlIDE4LjMgc3RhdGVzOiAiVGhlIHJlbGF0aW9uYWwgb3BlcmF0b3JzID4sID49
LCA8IGFuZCA8PSBzaGFsbA0Kbm90IGJlIGFwcGxpZWQgdG8gb2JqZWN0cyBvZiBwb2ludGVyIHR5
cGUgZXhjZXB0IHdoZXJlIHRoZXkgcG9pbnQgaW50bw0KdGhlIHNhbWUgb2JqZWN0Ii4NCg0KVGhl
IGlzX2tlcm5lbCgpLCBpc19rZXJuZWxfdGV4dCgpLCBpc19rZXJuZWxfcm9kYXRhKCkgYW5kDQpp
c19rZXJuZWxfaW5pdHRleHQoKSBtYWNyb3MgY2hlY2sgd2hldGhlciBhbiBhcmJpdHJhcnkgYWRk
cmVzcyBsaWVzDQp3aXRoaW4gYSBzZWN0aW9uIG9mIHRoZSBYZW4gaW1hZ2UgYnkgY29tcGFyaW5n
IGl0IGFnYWluc3QgbGlua2VyLWRlZmluZWQNCnNlY3Rpb24gYm91bmRhcmllcy4gQSBwb2ludGVy
IG91dHNpZGUgdGhlIHNlY3Rpb24gaXMgYSBsZWdpdGltYXRlIGlucHV0DQpmb3IgdGhlbSBhbmQg
c2ltcGx5IHlpZWxkcyBmYWxzZSwgaGVuY2Ugc3VjaCBjb21wYXJpc29ucyBhcmUgc2FmZS4NCg0K
RGV2aWF0ZSB0aGUgcnVsZSBmb3IgY29tcGFyaXNvbnMgZW5jYXBzdWxhdGVkIGJ5IHRoZXNlIG1h
Y3Jvcy4NCg0KU2lnbmVkLW9mZi1ieTogRG15dHJvIFByb2tvcGNodWsgPGRteXRyb19wcm9rb3Bj
aHVrMUBlcGFtLmNvbT4NCi0tLQ0KQ2hhbmdlcyBpbiB2MjoNCi0gcmVzdHJpY3QgdGhlIGRldmlh
dGlvbiB0byB0aGUgaXNfa2VybmVsKigpIG1hY3JvcyBpbnN0ZWFkIG9mIGNvdmVyaW5nDQogIGNv
bXBhcmlzb25zIGFnYWluc3QgYWxsIGxpbmtlciBzeW1ib2xzDQotIHVwZGF0ZSB0aGUgY29tbWl0
IHN1YmplY3QsIG1lc3NhZ2UgYW5kIGRldmlhdGlvbnMucnN0IGFjY29yZGluZ2x5DQoNCldpdGgg
djIgYXBwbGllZCB0aGUgcmVtYWluaW5nIFIxOC4zIHZpb2xhdGlvbnMgKEFSTTY0IGFuZCB4ODZf
NjQpIGFyZSBhbGwNCnVucmVsYXRlZCB0byBsaW5rZXIgc3ltYm9scy4NCg0KVGVzdCBDSSBwaXBl
bGluZToNCmh0dHBzOi8vZ2l0bGFiLmNvbS94ZW4tcHJvamVjdC9wZW9wbGUvZGltYXBya3A0ay94
ZW4vLS9waXBlbGluZXMvMzE1MjQ0NDkzNQ0KLS0tDQogYXV0b21hdGlvbi9lY2xhaXJfYW5hbHlz
aXMvRUNMQUlSL2RldmlhdGlvbnMuZWNsIHwgNSArKysrKw0KIGRvY3MvbWlzcmEvZGV2aWF0aW9u
cy5yc3QgICAgICAgICAgICAgICAgICAgICAgICB8IDcgKysrKysrKw0KIDIgZmlsZXMgY2hhbmdl
ZCwgMTIgaW5zZXJ0aW9ucygrKQ0KDQpkaWZmIC0tZ2l0IGEvYXV0b21hdGlvbi9lY2xhaXJfYW5h
bHlzaXMvRUNMQUlSL2RldmlhdGlvbnMuZWNsIGIvYXV0b21hdGlvbi9lY2xhaXJfYW5hbHlzaXMv
RUNMQUlSL2RldmlhdGlvbnMuZWNsDQppbmRleCBjZGNkYjQ2MjJjLi5iN2E3ZmIyYTUyIDEwMDY0
NA0KLS0tIGEvYXV0b21hdGlvbi9lY2xhaXJfYW5hbHlzaXMvRUNMQUlSL2RldmlhdGlvbnMuZWNs
DQorKysgYi9hdXRvbWF0aW9uL2VjbGFpcl9hbmFseXNpcy9FQ0xBSVIvZGV2aWF0aW9ucy5lY2wN
CkBAIC02MzAsNiArNjMwLDExIEBAIEM5OSBVbmRlZmluZWQgQmVoYXZpb3VyIDQ1OiBQb2ludGVy
cyB0aGF0IGRvIG5vdCBwb2ludCBpbnRvLCBvciBqdXN0IGJleW9uZCwgdGhlDQogLWNvbmZpZz1N
QzNBMi5SMTguMixyZXBvcnRzKz17c2FmZSwgImFueV9hcmVhKGFueV9sb2MoYW55X2V4cChtYWNy
byhecGFnZV90b19tZm4kKSkpKSJ9DQogLWRvY19lbmQNCiANCistZG9jX2JlZ2luPSJUaGUgZm9s
bG93aW5nIG1hY3JvcyBjaGVjayB3aGV0aGVyIGFuIGFyYml0cmFyeSBhZGRyZXNzIGxpZXMgd2l0
aGluIGEgc2VjdGlvbiBvZiB0aGUgWGVuIGltYWdlIGJ5IGNvbXBhcmluZyBpdA0KK2FnYWluc3Qg
bGlua2VyLWRlZmluZWQgc2VjdGlvbiBib3VuZGFyaWVzLiBBIHBvaW50ZXIgb3V0c2lkZSB0aGUg
c2VjdGlvbiBpcyBhIGxlZ2l0aW1hdGUgaW5wdXQgYW5kIHNpbXBseSB5aWVsZHMgZmFsc2UuIg0K
Ky1jb25maWc9TUMzQTIuUjE4LjMscmVwb3J0cys9e3NhZmUsICJhbnlfYXJlYShhbnlfbG9jKGFu
eV9leHAobWFjcm8oXmlzX2tlcm5lbChfdGV4dHxfcm9kYXRhfF9pbml0dGV4dCk/JCkpKSkifQ0K
Ky1kb2NfZW5kDQorDQogLWRvY19iZWdpbj0iRmxleGlibGUgYXJyYXkgbWVtYmVycyBhcmUgZGVs
aWJlcmF0ZWx5IHVzZWQgYW5kIFhFTiBkZXZlbG9wZXJzIGFyZSBhd2FyZSBvZiB0aGUgZGFuZ2Vy
cyByZWxhdGVkIHRvIHRoZW06DQogdW5leHBlY3RlZCByZXN1bHQgd2hlbiB0aGUgc3RydWN0dXJl
IGlzIGdpdmVuIGFzIGFyZ3VtZW50IHRvIGEgc2l6ZW9mKCkgb3BlcmF0b3IgYW5kIHRoZSB0cnVu
Y2F0aW9uIGluIGFzc2lnbm1lbnQgYmV0d2VlbiBzdHJ1Y3R1cmVzLiINCiAtY29uZmlnPU1DM0Ey
LlIxOC43LHJlcG9ydHMrPXtkZWxpYmVyYXRlLCAiYW55KCkifQ0KZGlmZiAtLWdpdCBhL2RvY3Mv
bWlzcmEvZGV2aWF0aW9ucy5yc3QgYi9kb2NzL21pc3JhL2RldmlhdGlvbnMucnN0DQppbmRleCBl
YjU4MTdmODhiLi5kZjc3ZjhjM2NkIDEwMDY0NA0KLS0tIGEvZG9jcy9taXNyYS9kZXZpYXRpb25z
LnJzdA0KKysrIGIvZG9jcy9taXNyYS9kZXZpYXRpb25zLnJzdA0KQEAgLTY0NCw2ICs2NDQsMTMg
QEAgRGV2aWF0aW9ucyByZWxhdGVkIHRvIE1JU1JBIEM6MjAxMiBSdWxlczoNCiAgICAgICAgYXJl
IHNhZmUuDQogICAgICAtIFRhZ2dlZCBhcyBgc2FmZWAgZm9yIEVDTEFJUi4NCiANCisgICAqIC0g
UjE4LjMNCisgICAgIC0gUmVsYXRpb25hbCBjb21wYXJpc29ucyBiZXR3ZWVuIHBvaW50ZXJzIGVu
Y2Fwc3VsYXRlZCBieSBtYWNyb3MNCisgICAgICAgaXNfa2VybmVsKCksIGlzX2tlcm5lbF90ZXh0
KCksIGlzX2tlcm5lbF9yb2RhdGEoKSwgaXNfa2VybmVsX2luaXR0ZXh0KCkNCisgICAgICAgYXJl
IHNhZmUsIGFzIHRoZXkgY2hlY2sgd2hldGhlciBhbiBhcmJpdHJhcnkgYWRkcmVzcyBsaWVzIHdp
dGhpbiBhDQorICAgICAgIHNlY3Rpb24gb2YgdGhlIFhlbiBpbWFnZS4NCisgICAgIC0gVGFnZ2Vk
IGFzIGBzYWZlYCBmb3IgRUNMQUlSLg0KKw0KICAgICogLSBSMjAuNA0KICAgICAgLSBUaGUgb3Zl
cnJpZGUgb2YgdGhlIGtleXdvcmQgXCJpbmxpbmVcIiBpbiB4ZW4vY29tcGlsZXIuaCBpcyBwcmVz
ZW50IHNvDQogICAgICAgIHRoYXQgc2VjdGlvbiBjb250ZW50cyBjaGVja3MgcGFzcyB3aGVuIHRo
ZSBjb21waWxlciBjaG9vc2VzIG5vdCB0bw0KLS0gDQoyLjQzLjANCg==

