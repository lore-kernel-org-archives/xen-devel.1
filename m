Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1036606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=h/HFSlcV
Received: from list by lists.xenproject.org with outflank-mailman.1507544.1700584 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXztl-0005bC-3L; Mon, 30 Nov 2026 11:50:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507544.1700584; Mon, 30 Nov 2026 11:50:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXztk-0005b4-Vq; Mon, 30 Nov 2026 11:50:20 +0000
Received: by outflank-mailman (input) for mailman id 1507544;
 Mon, 30 Nov 2026 11:50:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xXztj-0005am-Mo
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 11:50:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXzti-00AM1w-KS
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 12:50:18 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0d62f1-e002-0a2a0a5209dd-0a2a450ac8b4-28
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 12:50:18 +0100
Received: from [52.101.70.122]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0d62fa-f2d2-0a2a450a0019-3465467af59c-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 12:50:18 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by DB9PR03MB7550.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 30 Nov 2026 11:50:16 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:50:14 +0000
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
 b=xAAefrNRaVIELfBUQQh3EkkVOxKEKZP76WJ4OO3qLhbaSlmYKs2/lcctftg2ogfZ4jimV1Owon5jS7SIOY7CRSYyt4RLeYhBOLdKnQkK+gVSlAIl+4lNLY8xoyEopOK+FinQUO4QCsbg3JBfaF8eQly2gGqupNhrL3w82b5LtXzQfyG54xhl7DR5hwfxVBQshxS4wflncSgnDLti6z+YIsvlUTcw7B8k9pchhVV1pZwgWO9paasYXix4VXRElUwiiajwp2fgkeFgk3mNn7Jot4oN93HeqnafhbfCZDfNrZGLYAUteSkQcKP2P9p/R4k7g93IGc41ReQr2fLnlcgVrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxrw9QRmYI0dX5E/Qwa7KFvSiW93RaJA+qlAo0+RD8k=;
 b=GMEdFvyb1YAhWhHUfMHtEKsyuqnaRLjPrtIt93jxxIbt7RkY+KqFXQ+NNVgJvGAtsgK42yJDk7COqvseGErbm1AI4SGdaD0QrrOM2RIkI0A/960NxlA8qUJTwGN7+pybeleyz1vsJZ2+sNe9/ydxskIyezk26KqS7+sV0tWYLxurkdDoP1anCEHsrqUgMu/UsDnK27hjSqJfCOS7TXLyBOut3bAmsaGihPnazrgjctYojFaGi9FaGw2NcEcBdohMKvy0J7Qo6vvM+ds24KLLWuZ7qdl9HRBCcKvA02tTsczCr3+DbQCCrFCakQBhkRymGpcVEiR0xZgXmoKf4zpySw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxrw9QRmYI0dX5E/Qwa7KFvSiW93RaJA+qlAo0+RD8k=;
 b=h/HFSlcVizrlsTKErUh9PN/+GB+zTRFJrjfTegbIMkIYERpc3TV49MWsn9rvvaCrrdw4CqcTisqUCGxRzPRnvsQK9SUnT3rw1BNehimIeJAnDgNtzcGPgMMWIwWX1FWMKT+NMeKMfmcrVnTH9l2BE1ISDJ6FxLl0aXRjHuLerbvMf9b4jnkNvLSY2f4urzE3mCTtByKePb2aaPY/2Jl4yZnt5YvzIpbff9xYgCoIlaYY4s9noMb1G/m1wnQyl1IBkWXhIiak4WiqTomg4ZThJICz5IZvQHJxkXdNap9lJZ9kVi/W5p40xaTPc8V6nD+g62/sdM+PL2sRGXDLvFf0JA==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>, Oleksandr Tyshchenko
	<Oleksandr_Tyshchenko@epam.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>, Jan Beulich <jbeulich@suse.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Oleksii Kurochko
	<oleksii.kurochko@gmail.com>, Community Manager
	<community.manager@xenproject.org>
Subject: [PATCH v2 0/3] Add R-Car Gen5 PCI host support
Thread-Topic: [PATCH v2 0/3] Add R-Car Gen5 PCI host support
Thread-Index: AQHdgMD2Kvkf3C6xEkWzDuI5B49XGQ==
Date: Mon, 30 Nov 2026 11:50:14 +0000
Message-ID: <20261130-rcar-gen5-pci-host-v2-0-f012dfbee7ec@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|DB9PR03MB7550:EE_
x-ms-publictraffictype: Email
client-request-id: 256b373b-d686-456a-8dde-1a606252cb7f
request-id: 8bad947c-390e-41bd-1266-08df4ed818c0
x-ms-office365-filtering-correlation-id: 8bad947c-390e-41bd-1266-08df4ed818c0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261102130727099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 Nnegl5njZRHIdrJzFOyjtLrED+SE4oXnafJb2G2t1/YIp3/QKS8Kb0h0nWeMuvfBnERePwjXKnJ5zjYXklXguj9xMGF4dbRkY6BrInHwUAXn/CXi57PY4cQElqzLlzO83/qvYp2pcAF2opUGU3YckAl6TU6GK0hnOrWC+g0XkDM++2+MbkiKwYOQRH6aUtCYTNvYzY0hHdTmt0SN9gyKP8pSspNgGScRRUBloaJJOyv9r8RR61/EZDa7Itb0orFMJpi6ZYYLWfK/RTetXAm2NkA/WoLWHal/1gYXz6dqk/HpMv+k1ubyCdQPQEi4aIsFD8aF2GAaR77XEwuEgz/CVtSc2uV3R5sDuz900RYPYbC6XUYwTMs/r3yHJf7UwwIOscT7o+mpXU6anh/6eYQ9KuH0W+F/CkO9w52QF62h5m8uceKEHzTNVVNd+Y/wun3Nitz7/XGK5EEh/Gdd1COFXantWYzy4PqeUyu1mqh17fvsoq8VgybVa+O234NYbWoudY8Nbx67l7p55h7i54j3FjFJjC8BXtbeg+B1Ehi4AZrLIkZQb552kVIkNbqpMwjHfFrI0Zj745ey+iT3CZ8BpzPd2jwSehZ+tGGE8dV44pR7dcuRQ6WgeDBnsR9DJwvkoD5cNVnwhFbjiP76W5qvw5OgU37wafELqpuyCPfnup01couhyhPSdG0ycj8yxh1eVfq5ImiIA5h6lmr5ndZ9oRD2g9e7F6Lp2ZeIEzEy05U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z1ErNGg4TERQTVEyZE9GOUJadGcvWkljaWd4VlJsdDI1R1J4bFRvK3l6SlZx?=
 =?utf-8?B?bUNJUmxRM0djZ3BhUm9MWU1rSG9RTm1WeXVWdkVOZlprRHJlajZCeGRSVUcy?=
 =?utf-8?B?LzR1NU4rMG4zdTBmTUkxSlFUdklDY01aWUNueHJZQy9vMVNndXpCaS9Femgv?=
 =?utf-8?B?a3lmTmZqZXQvVlB6VjNkMlBHeGIyTWJlb1lPYTB0L2tDWUVBa0o5MWZNN1p1?=
 =?utf-8?B?cmFiWFdQOVFuNVVjU2hVNGpRUWRMU05PeGhZVldkbllNS1ZpWXdObnBqNjB6?=
 =?utf-8?B?aHhVR0hSWWNFQ2oyTWszRjlGVmVjZTcrVHIySUtrV1hrRExNWDA5TjQ0SnEy?=
 =?utf-8?B?MzYwcDZ1dWhvRFpsb3o1RjVtSnJuUlBoNFJYZHJFVmYvRmUrZ1hjRThnTW5D?=
 =?utf-8?B?eHExMWY5TXJGUnJ4Z21aRFJjYWlwZ2ZuRGZiNTc0cGNpV0doSjN1UldtMHpp?=
 =?utf-8?B?QUUwSUZoanJuazlyeU9nbFpYQlR5UUh3aGppZjh2STdyVFMwcklqYUlPUFRZ?=
 =?utf-8?B?UUdsUTAxMVVVKytTeXhBamxTZGltODNyRnZPblBFTTdEYmJOMElXcVdweUY0?=
 =?utf-8?B?OXhJeFdhclEzVm1hRjZscW9VbDF0TXhXa05SWVl2N3oxZkJ4dkptdFZONGlU?=
 =?utf-8?B?TmtDcllQL0lkV05vUmJRaEdyQ1ZieC9CVGJvenBRNk1hRVpkeGNOaG1BWGxz?=
 =?utf-8?B?SFVhMS9VcmxYR0U2ODlwWGZHZzR4ZHpDbkJ0bmUrbmV0cXBOZHZVVXE2MTcr?=
 =?utf-8?B?S2Ywd2dJV051T2lQMWJLZHlGRnVWVGxCbVY0SXVjbDM4MFpwa29nT21XQ2V1?=
 =?utf-8?B?bENQczJ5TG44Z2RpU2xabGR4QVJJempENWtPQXNnTXJGMWlidzNiM0lObDRq?=
 =?utf-8?B?cGkzVzJycUJpNTBKTXRPTzhzcHZUdnpaODhKZ25BckJTcUhNN1pJRE9XZ3RD?=
 =?utf-8?B?TUZTYVh4aU1Sbm5HRVMwUWFuUm1OMVJWNmFmeWxSMTQ1VlZyMFBhWVBLS2Vj?=
 =?utf-8?B?K0IrNFhCMnBOWmlyUGlpTUo5azl3T3lYa0s5S2pkaHlUM0pHRG5ZTlF3SUc4?=
 =?utf-8?B?VGgzbGlNTk9ma2dBaUJXOXh3U2lIM0FDemdYYWttUjBHa0MwRXZycEk2YlNQ?=
 =?utf-8?B?RmJKNlN6S3dCdUhuKzRua2dheG9xWHAwRW9OTzNPc25RUXN3VlhRRjVqemkv?=
 =?utf-8?B?MzFQQVUzNVFrTWFKc2xBVGdZbmE3Q3RpelhrRWQrRWtDL2pYTFdmR1JyVFlG?=
 =?utf-8?B?OFFnYXFzd3FISGdRakIzTEtQZFZyL2lwL1psZzFmWFJLaWRxbTJHaStlOERB?=
 =?utf-8?B?NytTc1psTGJ3VW9hZ2JzMnh6ZitoaDdMb2hpRzJWcHFRNXhiTHY2d25NVUVs?=
 =?utf-8?B?dmlQWllhbW9TL3hZK0pvZjBvYm9KT2tOaFB3ZzRSQ0kzSlpuQnhwK1p6TkhB?=
 =?utf-8?B?dW5EWXpiZklXeWZZUTJtbVIzZEsyVUJMSEZEZStKMjBobzV3bW4vK09BT2tC?=
 =?utf-8?B?QmVPdVIxaXczT25FQ2xSTlVYcXRXaGt5QjZsTzhqc1kvNk5CZFpJT1dsMTVx?=
 =?utf-8?B?QlJzTTJZOFVJRG0zRlpjbGFneE81MTJZZzIzbDRlaHdRWjdoQUNSdlFCeEJs?=
 =?utf-8?B?bmhHSzd2ZWVtakdaeE54TGVETlpjZ3NYRWJtdGNLdGRtL3FMeVZRTmpabDcv?=
 =?utf-8?B?Uld4bVYzVVJQYnYvR0NDbitVQ2RDa0hzWGNlTlcwSnFSeXg4aGJaQ20vTUox?=
 =?utf-8?B?eHhyb2NKU2RVR3diUWxaZ0lsTVBtdTg2Wm56TFJISFBkV1BGMXBjQnZqOG4z?=
 =?utf-8?B?MHNkaU9QaTRxR3dUbkxIcTJrV2xVNWpRTkNZUGFneE5aLy9GRGd0NDhwR1ZW?=
 =?utf-8?B?eDgyaGVPUU9TMTNpbWhhb2ZCb2xGdTJKY0p1c1l4SDcwUlI4c0xQR2ZXZVI0?=
 =?utf-8?B?OUFmRmp0enJTaVFuRmQ0QVJTSDVOVFMxSG1veGxlTzBXZXZqY3IyVnF5ZS9G?=
 =?utf-8?B?d1lUMEwxSjh2blc0a0FGSTQxc1V0Z3ppKzU1NWthSElsSlhzdnQ1bmJ2bzhv?=
 =?utf-8?B?MnQ4SXRIdnVaa3krTnRaWmdIQktNZVdDcmxaT0wybjViNlZhVEs2dDFaZE9C?=
 =?utf-8?B?dGVkSndFb2FxeStFMEcrUlNVMXJDcWFXaDNkSDIvS085dHo5bHRsaCtNc05s?=
 =?utf-8?B?bThHVFJpM00rWnhWbjYrRXlVdHZlVUsrN1QyNEdNTE15anpYV1JVRU1Ia1ZN?=
 =?utf-8?B?cEhmRi9UWWcxUE1wNlp0TGFIT3JJYzJhNE4zWkNGWnBqMURMN2pITDI0aUEz?=
 =?utf-8?B?bmVkbkVhVnpvcHhtSDF1d0ppOTJmOUpyVkhzVG42SGxiMER6dXo2Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9254F7FC0D48A646A5E24100DDD55513@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8bad947c-390e-41bd-1266-08df4ed818c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 11:50:14.4476
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3thnotGeYQB0IPTyJEPF0dKKJSDgv3mocNmiZdmFxc6HRKufV768Ms8XHJ/Q2rIwVAYh3ieLAnPCFlx4Te610A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB7550
X-purgate-ID: tlsNG-4011c0/1796039418-520C1CFC-9A54A50E/0/0
X-purgate-type: clean
X-purgate-size: 1848
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWRkIFItQ2FyIEdlbjUgUENJIGhvc3Qgc3VwcG9ydCB0byB0aGUgZXhpc3RpbmcgR2VuNCBkcml2
ZXIuIEdlbjUgdXNlcw0KdGhlIHNhbWUgRGVzaWduV2FyZSBpbnRlZ3JhdGlvbiBhbmQgcmVnaXN0
ZXIgbGF5b3V0LCBzbyBvbmUgZHJpdmVyDQpjb3ZlcnMgYm90aC4NCg0KRHJvcCB0aGUgZ2VuZXJh
dGlvbiBudW1iZXIgZnJvbSB0aGUgZHJpdmVyIGZpbGUgYW5kIHN0YXRpYyBzeW1ib2xzLiBLZWVw
DQp0aGUgcmNhcjRfIHByZWZpeCBvbiB0aGUgZXhwb3J0ZWQgT1NJRCBoZWxwZXJzLCBhcyB0aGUg
QkRGLXRvLU9TSUQNCnJlZ2lzdGVycyBvbmx5IGV4aXN0IG9uIEdlbjQuDQoNCkFkZCB0aGUgInJl
bmVzYXMscmNhci1nZW41LXBjaWU2IiBjb21wYXRpYmxlIGFuZCBza2lwIHRoZSAiYXBwIiByZWdp
c3Rlcg0KcmFuZ2Ugb24gR2VuNSwgYXMgdGhlIGhhcmR3YXJlIGRvZXMgbm90IGhhdmUgaXQuDQoN
CnYxLT52MjoNCiogbmV3IHBhdGNoIHRvIGNoZWNrIGR3X3BjaWVfaG9zdF9wcm9iZSgpIHJldHVy
biB2YWx1ZQ0KKiBhZGQgQ0hBTkdFTE9HIGVudHJ5DQoqIGFkZCBwY2ktaG9zdC1yY2FyLmggdG8g
TUFJTlRBSU5FUlMNCiogYWRkcmVzcyBuaXRzIGFuZCBjb2xsZWN0IHRhZ3MNCg0KLS0tDQpNeWt5
dGEgUG90dXJhaSAoMyk6DQogICAgICBwY2kvcmNhcjogQ2hlY2sgZHdfcGNpZV9ob3N0X3Byb2Jl
KCkgcmV0dXJuIHZhbHVlDQogICAgICBwY2kvcmNhcjogUmVuYW1lIFBDSSBob3N0IHJjYXI0IHRv
IHJjYXINCiAgICAgIHBjaS9yY2FyOiBBZGQgc3VwcG9ydCBmb3IgR2VuNSBQQ0kgaG9zdA0KDQog
Q0hBTkdFTE9HLm1kICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMiAr
DQogTUFJTlRBSU5FUlMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAg
MyArLQ0KIHhlbi9hcmNoL2FybS9wY2kvTWFrZWZpbGUgICAgICAgICAgICAgICAgICAgICAgICAg
IHwgIDIgKy0NCiAuLi4vYXJtL3BjaS97cGNpLWhvc3QtcmNhcjQuYyA9PiBwY2ktaG9zdC1yY2Fy
LmN9ICB8IDUzICsrKysrKysrKysrKysrLS0tLS0tLS0NCiAuLi4vYXJtL3BjaS97cGNpLWhvc3Qt
cmNhcjQuaCA9PiBwY2ktaG9zdC1yY2FyLmh9ICB8ICA2ICstLQ0KIHhlbi9kcml2ZXJzL3Bhc3N0
aHJvdWdoL2FybS9pcG1tdS12bXNhLmMgICAgICAgICAgIHwgIDIgKy0NCiA2IGZpbGVzIGNoYW5n
ZWQsIDQzIGluc2VydGlvbnMoKyksIDI1IGRlbGV0aW9ucygtKQ0KLS0tDQpiYXNlLWNvbW1pdDog
YWJjNDdhY2E5OGZhODdlOWZkZWJkMGU5ZjdmYmJiYWE0ODIwNTZmYg0KY2hhbmdlLWlkOiAyMDI2
MTEzMC1yY2FyLWdlbjUtcGNpLWhvc3QtOTcyZWZmM2UyOGY2DQo=

