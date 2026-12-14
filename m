Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0531606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=H7cqw8Yc
Received: from list by lists.xenproject.org with outflank-mailman.1530655.1713280 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI9-0002mT-B5; Mon, 14 Dec 2026 20:05:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530655.1713280; Mon, 14 Dec 2026 20:05:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI9-0002mH-76; Mon, 14 Dec 2026 20:05:01 +0000
Received: by outflank-mailman (input) for mailman id 1530655;
 Mon, 14 Dec 2026 20:04:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCI7-0002Ib-8u
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:04:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCI6-003m6S-LG
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:04:58 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bea-2eae-0a2a0a5409dd-0a2a4508e340-0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:58 +0100
Received: from [40.107.159.129]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bea-f659-0a2a45080019-286b9f81d60b-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:58 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by PAVPR03MB10103.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:56 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:56 +0000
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
 b=EQ4rai1cA2tF7Z7yBnsdwtOzqOw9e0FEShje2TanhFhJrxIwvQwOc3GWAihABGD151PJEL/6FK3teKrWzLAJpxAHvzggh2NukC4CL1HfWL5eyjhBE/EdbmTziifCU3dfAYtEkJbdHaeZW9q29C46q26YC1TnUkZEo8pHl3ajpy9PfMPUxDmKo5Hwdx4E6ayTPtqyXtBvoswVOafiTbEWYMyfgvlDs+5TX/eZM2f+MwjDW2jawsfXzaRz5aq4WQp9MZacAHFlGWDTYMLueaUXk2vIDdwqPvXG8IclWde1BMo+jWFge60o09Hn2kOhKGpKrPrXZyYQwqjVM9P1v4vvcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+U+iBOWTKYW40UuBbGHlejuskNefZ7YqVDytFoEPFQQ=;
 b=U/XrHa4U65KmAoTnfaA7kIrhXWxbddz/qVUHWqGHsKEsYigA0DPBCLLlXRuvNm+7FaKEoUOm9TT6jVTj2V3cuexTkdNe4QqNOHBt9El+UL/WEaHVxBhSbpiJUsoxhA459PFfeEGOlwx83cScE8IPUHSVmbEXDvnkC9NHExqbs6VBhcKI24azwX9tCbWiGqsTuJh6Z+n79kaRBGD2eiWww9NWeYnrdWpxxdb5L3Wq9YUDEjuMVw9GfM1q0m0jVZeG09XSfsifogt7tfNIWSUnSE6E7nTVFT6sDvfxTMVF1LYuQux9daaei5YYn5KREHIc+BNmhI0zXL3ovHB00iErVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+U+iBOWTKYW40UuBbGHlejuskNefZ7YqVDytFoEPFQQ=;
 b=H7cqw8YcSHmMqTl69uhu7/7QYy1QaveDiLi+PrdUSxD1bn6utH4rraDZvYu/aTKbncxgW6YuSnhwKyCg+6bAuFE3nYzmGpicUInHHRkkcH75Ql0MV5bMpciP8pbL9AcKxLdNG8/NqdtgUNR2ro2JRO4SpyTcZkstAoSB1y+V2wuQ8JZUyOcVnxFFDMuJ2GeyuYklSL0lU3F1EoX2sfR27U3pK9kgdpDWZi3ZWxPn5vHBb1bRgPeaLJuXQe83FUJBfCAUKwnU3LWNA8SQ+wFPZNYdOkJtf4Z+0Ce+l+aJ0JqrSBGb0lj8FGXOwGsvBg1GGyuHGEurKCarUxPNL12PeQ==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Nicola Vetrini <nicola.vetrini@bugseng.com>, Doug Goldstein
	<cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste Le
 Duc <baptiste.le-duc@vates.tech>, Dmytro Prokopchuk1
	<dmytro_prokopchuk1@epam.com>
Subject: [PATCH 06/21] eclair: adjust the Rule 20.7 parent matcher
Thread-Topic: [PATCH 06/21] eclair: adjust the Rule 20.7 parent matcher
Thread-Index: AQHdjAZkVD8XBQTaSEWhaL8aY3X3CQ==
Date: Mon, 14 Dec 2026 20:04:56 +0000
Message-ID:
 <8b730ec5770a566b8acc04f13db30bb931edce92.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|PAVPR03MB10103:EE_
x-ms-publictraffictype: Email
client-request-id: 156acf88-12cb-499a-84a3-f8bb4d0aeabd
request-id: cb5e5db1-bbd6-413f-ae01-08df5a1d869b
x-ms-office365-filtering-correlation-id: cb5e5db1-bbd6-413f-ae01-08df5a1d869b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|42112799006|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261021135927099003|261102123227099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 6PsXDesPMqWgNiamqAkTaSvdHsuWbUlWbeG6ooyNWpk0X3gzK/dhgYfHe2LJORjmk99G+kmtYGv2oojioprXpLOtcOgLKv0EbN3rUqLpW7Di56OIFObNSYFBV17HXKzDaRTE1XrZh2vft1gmccnKV6iqFtslBYpHvFIFgDpL9LrA7WLQ1bH2OgILukAPFjcMDWpXYpuAtdSz7N14tJMWFuANoRnaUvrlNi2ZjshVUDLaXqFncckn2WcnHihH6u4ZMIBmF5oTxPHWVz6YfenOUSugFaG7dGglgo+Y0eE4nX58r6ECA/XseZCc8ttrMu0iTkMOSbDjVuwPExn5DziBzW5URzHUJaGIMY4CEE5m2l+l9r4sRL/NYnVIg7upz2WWeAyHPAmJItB6ANYy3FKE4yIKx6/rBe29xok65eyFUgSiEZs+sA+gS1fAI/HbbnP+ft2nCli0FNt+TYe/NV36zrdeDOqbe1dAT8sHDm46pj7lbXuAs2mfSOhqkgKl18/BDR8s3yV4W+kVj3x6Wkmv50+LXlCQ/jrQ1Dl30ZaCmDdrqmyULzaHyqXxbr1lgrSgb0VPiIzL2NUf55642tLZyHQ9b2e9aWcfg5y3X8nbBPQoyOIF5/yUnfKs149SvpMmSv+mRyWgjet4cxbk2P1JuQctPeWZIO8S2YfLWALMuZ0Zh6mz43BlVRuKjvM5XBMV1LDOgaRx/kMfQfGp282VIrnSGwNE8/knIMZxwJ15hhc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(42112799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021135927099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NnB5bzY3TjNtMUhNeVZnWGlrZTkvNGdhSlRtVndpbW5kempmUThHbGVZeXA0?=
 =?utf-8?B?ZTdMQ0RYUWlVcDVpZk9TYkEyMFVCeS9ZRGNraTAwOU5aV2t2TDFPRlFudm1i?=
 =?utf-8?B?NUYwdys2MmRjaVJzWFNqTkNDQW4xZjVoUjl1WnNEMExUaTltVU5jMXpBNDhM?=
 =?utf-8?B?aXRDK0psWm82V2JCN2hkTEdqUUJWYXAzS29HZkdGRWEyUUMyclhpUXNTenVF?=
 =?utf-8?B?TWJrc1MzWlRNOXkvVU42ZjN6L09zMTBjUWpuUzlJZnhvS1d3N3RuakM4RDlS?=
 =?utf-8?B?VVpFenk3M1A0empISEJJVEJ5aVZPM2hKemFJdHppTTZTdkZCYW03UHZ4ZEF0?=
 =?utf-8?B?bmtkZWJSQ0t5TktXVUxyblVoRkFTT2dUU2h0cTRPRG9NTUduK1NkQkFVenU3?=
 =?utf-8?B?QjVLalg1Y1IweFRWM2ZqNjVJRGE1aHIyZzk0OTluaUp1NGdmYUlpQzNlVDEw?=
 =?utf-8?B?cFJMdlpVd1ZGZXlJNWxGRXVoSmQvRWxVdlQ5WGJtY00vQmVNL2p1bzRtYjRD?=
 =?utf-8?B?NzdzdllPQXBuVWNESTl6OTRITGZFVTBIWjZVNDNudm9LR0NLU1BkYjhiZjV3?=
 =?utf-8?B?dGg5MTZyTHJDQWphbjdnVjJ2SDRQamVFU1hiTzY2UG9mMXBzTlllc0puc0xE?=
 =?utf-8?B?NVZHOWltZnhDNU5zYjk1UHZZelNzdURZM2VoTE9CNW9VNGU2YktyVXdPSk5x?=
 =?utf-8?B?Wnl4dk5ReTcrM2FDUW1mK3RDUS9KWlVxUElOWThoOFpVVmdSRC93ekJabm9V?=
 =?utf-8?B?Q2NoMUJ0eVhuQkhkK3ZTa0RlUkNBaE0yUXpoUlVwTC9sc2xGWU5Ib0ExR3Zz?=
 =?utf-8?B?V3Q0NElGNEUzZU5RZytHSGlLaG9DQUNDNDJ2UzZnVGluQ3hjSE1KckJLaUVu?=
 =?utf-8?B?RW04RkJVZHI4UW5TQ2ZZcWtJT0Raejk1aXd5dUtiSEV5ancxMWNodW1WbnVt?=
 =?utf-8?B?MHp0Q255Z1FiTXNRa3VPUGlhTVlSdW13amJwNlVUZmFpdFkyTTFmaGxuOW9W?=
 =?utf-8?B?K25yY0RUVXM5Rjg2d1NFRVg4c0RIQkNXS012NUJ5eWppTVVFZ1lXUE5xVVpB?=
 =?utf-8?B?eEVpV3E3bkQ5SnlKN2U4b2Ewcis2Vy9KT25NOFRZT0F2eld6R2dBeHdmKzRO?=
 =?utf-8?B?Y2dOaWpnbzhqb0pmOS9LcjZjdW9VazkxNHZUTktxdWNXS3JMcXpCWHFUK0s0?=
 =?utf-8?B?WFJWak1mWEp2bit3U2RINDFkQzZzczBXN2JRaHhMenZHbFlNZ20ySGtZdUFO?=
 =?utf-8?B?MEtMY1pCUUF6emtLMzlWd1lLdkZtb1FqQTkwTFN2djU5a3Q3TGFyYjBHYUlR?=
 =?utf-8?B?WkNUOTN2SEVDYTBXc1owY2IxVVczTzl0UmlPMHM1MlhsR051SXJFNGdZTEc2?=
 =?utf-8?B?VzRBUEJXdjF0eTBNRjlvZXpZaHh6dDFrbmUrUmhhZjZ3T29JSGUrU1I0dnMw?=
 =?utf-8?B?VEorYXc5SnFsNlF3Wk95L2pPbVRjbmorWGJHN2FWR3kxK1h6cnlLYUN6aFU5?=
 =?utf-8?B?NENDSDkxTWRhLzRXWTVKRW94R1UwZjFSdUVBNWQyYndwS0xzamp3eU9QOHdo?=
 =?utf-8?B?N2ZGOHRYNzZyL1U5S2l2c3RnLys2TkNwWGVoUXZ1ODJmTlorWExYQlByMXoy?=
 =?utf-8?B?cDJxZWFYMi91dlV5NnVPOWgvRDNIeVFNdmZvWCtOcXRlVXFZZFI3RTd5d2pC?=
 =?utf-8?B?N0ZhbjNnTzM2SlRvcS9UZEllVC9TVXVKNVFNT2c1MXNhZHN5ZmdjV2EwdU40?=
 =?utf-8?B?b2VBc0pWdkU2aXRRUmJMY3RNcGtZazJFWE1BRHV0dDVTS3paSk1KTDdZYzhO?=
 =?utf-8?B?ZUpnc2pGRCtKR0haMlQydWpyTTduNWYwUHM0aUp4YW5BeTFTOVdQck5ncXZi?=
 =?utf-8?B?V2ptRGxmbXpaMCtoelNKSGhRSGU5TGd4Q3cxcU5YcnpDQ1doR1BpSG91MEM3?=
 =?utf-8?B?d2FYNTdodUlpeDIyMGpOM01ZUUhHZ1czZEEzWnBLWi9FaEgxQ1E3V3YxQllr?=
 =?utf-8?B?L1ZwQm00SzVXbnVnUXJUTTZYMTBURE5oWTNyUlBqeEdKaXI4VzBFbENvb0w3?=
 =?utf-8?B?UjQ0VVRtOTNBZ3JZUEtyVHd5TGk0ajFaZ2ZjNnVSUzgwYmwvZkJpbTZqUTR6?=
 =?utf-8?B?ZXFjN2ZoZ1pINW5JSHU0VEpsYTl6R3IvK2l3OEh6L2xrM0ErMncvOW1yeUN4?=
 =?utf-8?B?OUl1dkFhL09RQ3hiaGQyR3VSYzJyRmEzQnd2THFzMnVVUnl6ZjNpSC9YM25O?=
 =?utf-8?B?c0E4ODQ2V1JaeDU4Q3lvbDJSQ2RHUXJoYnA3ODN6K2NnWVBBVkxtTjRCQTIw?=
 =?utf-8?B?S3k2VlBOakplSnhZdlZxY3UzM0lNNmRCeEVoeWQ3cHVFTDdwNjJ0QlJGQjN3?=
 =?utf-8?Q?VqSVbh8B7hmbpu+o=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb5e5db1-bbd6-413f-ae01-08df5a1d869b
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:56.8497
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vnqAkiAaTrzM6Oz+6+HIIGOdJ0Y4RjPit1gpKoThylczTAxVodDpqpoXwZKTTG3ZV+iJom//3KnoivVhyyt0XTax6ANT5I/mn1Cn6tPCZWQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR03MB10103
X-purgate-ID: tlsNG-c1860d/1797278698-CCF4F87B-5F002E00/0/0
X-purgate-type: clean
X-purgate-size: 2662
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTmljb2xhIFZldHJpbmkgPG5pY29sYS52ZXRyaW5pQGJ1Z3NlbmcuY29tPg0KDQpza2lw
KCkgbXVzdCB3YWxrIHBhcmVudChfX2V4cHJfbm9uX3N5bnRhY3RpY19jb250ZXh0cykgc28gdGhl
DQpkZXZpYXRpb24gc3RpbGwgcmVhY2hlcyBzdWJzY3JpcHRzLCBhc3NpZ25tZW50cywgaW5pdGlh
bGl6ZXJzDQphbmQgY2FzZSBsYWJlbHMuDQoNClNpZ25lZC1vZmYtYnk6IE5pY29sYSBWZXRyaW5p
IDxuaWNvbGEudmV0cmluaUBidWdzZW5nLmNvbT4NClNpZ25lZC1vZmYtYnk6IERteXRybyBQcm9r
b3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFAZXBhbS5jb20+DQotLS0NCiBhdXRvbWF0aW9uL2Vj
bGFpcl9hbmFseXNpcy9FQ0xBSVIvZGV2aWF0aW9ucy5lY2wgfCA4ICsrKystLS0tDQogMSBmaWxl
IGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdpdCBh
L2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRpb25zLmVjbCBiL2F1dG9t
YXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRpb25zLmVjbA0KaW5kZXggMjhmZWFl
NmQ0NC4uNDAxYjY3ZDExOSAxMDA2NDQNCi0tLSBhL2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lz
L0VDTEFJUi9kZXZpYXRpb25zLmVjbA0KKysrIGIvYXV0b21hdGlvbi9lY2xhaXJfYW5hbHlzaXMv
RUNMQUlSL2RldmlhdGlvbnMuZWNsDQpAQCAtNjQzLDEwICs2NDMsMTAgQEAgaW4gYXNzaWdubWVu
dHM7ICg1KSBhcyBpbml0aWFsaXplcnMsIHBvc3NpYmx5IGRlc2lnbmF0ZWQsIGluIGluaXRhbGl6
ZXIgbGlzdHM7DQogLWNvbmZpZz1NQzNBMi5SMjAuNyxleHBhbnNpb25fY29udGV4dD0NCiB7c2Fm
ZSwgImNvbnRleHQoX19jYWxsX2V4cHJfYXJnX2NvbnRleHRzKSJ9LA0KIHtzYWZlLCAibGVmdF9y
aWdodCheWygsXFxbXSQsXlspLFxcXV0kKSJ9LA0KLXtzYWZlLCAiY29udGV4dChza2lwKF9fZXhw
cl9ub25fc3ludGFjdGljX2NvbnRleHRzLCBpcyhzdWJzY3JpcHQpJiZwYXJlbnQobm9kZShhcnJh
eV9zdWJzY3JpcHRfZXhwcikpKSkifSwNCi17c2FmZSwgImNvbnRleHQoc2tpcChfX2V4cHJfbm9u
X3N5bnRhY3RpY19jb250ZXh0cywgaXMobGhzKSYmcGFyZW50KHN0bXQob3BlcmF0b3IoYXNzaWdu
KSkpKSkifSwNCi17c2FmZSwgImNvbnRleHQoc2tpcChfX2V4cHJfbm9uX3N5bnRhY3RpY19jb250
ZXh0cywgaXMoaW5pdCkmJnBhcmVudChub2RlKGluaXRfbGlzdF9leHByfHxkZXNpZ25hdGVkX2lu
aXRfZXhwcikpKSkifSwNCi17c2FmZSwgImNvbnRleHQoc2tpcChfX2V4cHJfbm9uX3N5bnRhY3Rp
Y19jb250ZXh0cywgaXMobG93ZXJ8fHVwcGVyKSYmcGFyZW50KG5vZGUoY2FzZV9zdG10KSkpKSJ9
DQore3NhZmUsICJjb250ZXh0KHNraXAocGFyZW50KF9fZXhwcl9ub25fc3ludGFjdGljX2NvbnRl
eHRzKSwgaXMoc3Vic2NyaXB0KSYmcGFyZW50KG5vZGUoYXJyYXlfc3Vic2NyaXB0X2V4cHIpKSkp
In0sDQore3NhZmUsICJjb250ZXh0KHNraXAocGFyZW50KF9fZXhwcl9ub25fc3ludGFjdGljX2Nv
bnRleHRzKSwgaXMobGhzKSYmcGFyZW50KHN0bXQob3BlcmF0b3IoYXNzaWduKSkpKSkifSwNCit7
c2FmZSwgImNvbnRleHQoc2tpcChwYXJlbnQoX19leHByX25vbl9zeW50YWN0aWNfY29udGV4dHMp
LCBpcyhpbml0KSYmcGFyZW50KG5vZGUoaW5pdF9saXN0X2V4cHJ8fGRlc2lnbmF0ZWRfaW5pdF9l
eHByKSkpKSJ9LA0KK3tzYWZlLCAiY29udGV4dChza2lwKHBhcmVudChfX2V4cHJfbm9uX3N5bnRh
Y3RpY19jb250ZXh0cyksIGlzKGxvd2VyfHx1cHBlcikmJnBhcmVudChub2RlKGNhc2Vfc3RtdCkp
KSkifQ0KIC1kb2NfZW5kDQogDQogLWRvY19iZWdpbj0iVmlvbGF0aW9ucyBpbnZvbHZpbmcgdGhl
IF9fY29uZmlnX2VuYWJsZWQgbWFjcm9zIGNhbm5vdCBiZSBmaXhlZCB3aXRob3V0DQotLSANCjIu
NDMuMA0K

