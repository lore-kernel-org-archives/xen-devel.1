Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F0B606A333
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Y2ksIMAD
Received: from list by lists.xenproject.org with outflank-mailman.1544622.1719816 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnBp-0007si-Ut; Mon, 21 Dec 2026 23:53:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544622.1719816; Mon, 21 Dec 2026 23:53:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnBp-0007sa-PH; Mon, 21 Dec 2026 23:53:13 +0000
Received: by outflank-mailman (input) for mailman id 1544622;
 Mon, 21 Dec 2026 23:53:12 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xfnBo-0007eE-2v
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 23:53:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfnBn-004emk-G9
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 00:53:11 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b29bbb5-bab6-0a2a0a5309dd-0a2a45069c84-16
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:53:11 +0100
Received: from [52.101.70.89]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b29bbe7-195a-0a2a45060019-34654659887b-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:53:11 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by DB9PR03MB9709.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 23:53:06 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:53:06 +0000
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
 b=U1DDOQkio+LIHAKNRU2Rm/6qe+/Xu02XbosPwGaKY/XtldKvl+dLOCcuhD9eEmOuPB/g9Z9FKVqlSXJfEQ2WKS2Qw/+gtbBU8c3874e1M/NaeWKApWzAPYW+UNhdHNYVTb3iBrStAupArMv3CPbyB6W9oIsXWiH3SmKSfsVYprvCY1UNTP81kevsU6UqWj9rSuE/X3Jhpk2EHFUvUrM9U9qOExd1ZPxbU3aS0FenGA36TWwzaYFB+DJZD6RDMdtLySCmkjV8Drk0d65kJjNWjQhfOaL89h0BygqSrd/Q5f7E/6lX9WZ+Vm9pHlbgejFbcdodXDKS7+OP6gYEDPF43A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NmpRrZ7M49WD2STHex4ssHUMTeRSWvic5qyCY0vsGvQ=;
 b=YG6Di6JbL9RdSI80Ip48KWyJpzaqGq93/9L6bRT6Sh413l+ZBn1ZgFRW5hkRbzY7CZ8RCt0Bw+dNGQ55whDY0CDxnLsy9u/agyexljgMyWutOGmK/M39fTB50SV7HVLdSuv+ib3tZ136X3dqZJfH9zroLDcs0/oJ3johrGAp+NQhG4iXlC3DN1sk1cEfXOKhahp1oXrUEjeYLCHz+RGNVi8xM19dcOvXbkCieoxu1f8q5El9ktbk56tMo6d4Mf6Kdy3vNBeRNnnSf0W8LJYihT+Yy02432AtPJr8rRas7XNgqgC009PLiNTyZzVXFApcjiO8UaqQN8C9kT/ZE5UAFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NmpRrZ7M49WD2STHex4ssHUMTeRSWvic5qyCY0vsGvQ=;
 b=Y2ksIMADsR/Gwtk3DxUIx+6zpuXoaJcTwjdh4xN4SVnhQxxL9FuLuItZhDpGWc5CNUSGutmscUuz+LzhfKfXLLvTahuOf/fwMo+zDsWgROfTtH2eU5Kz87TMXhBhHFYG8EfQhEPpI4xpPI8/WL5QEfgKHDGss/Pu/9OKoKolN2xbCHf2MK9rxVMnDF4rmDRvXs8yW9AmQhc/AQK5vwLtgxnKQF7MNzyWcGhtVnqabbhRfXclmmlx6+8I0v3+jRCjkFLeEsrctrctfRQ3p7azyF2wCs2hRfjd2LbrHKR1+Deaqv7y787k9sBCo0eQcru4QiXtqCFT4CiwDuEkP+ELvA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 0/2] xen/arm: vgic: fix NULL dereference on init failure
Thread-Topic: [PATCH 0/2] xen/arm: vgic: fix NULL dereference on init failure
Thread-Index: AQHdkaZssXpr5UsHJUmQqTg+4xiPhA==
Date: Mon, 21 Dec 2026 23:53:06 +0000
Message-ID: <20261221235247.136638-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|DB9PR03MB9709:EE_
x-ms-publictraffictype: Email
client-request-id: e1a51604-a3c6-4d16-b1cb-377e4ee9d934
request-id: b752d53b-3009-4b96-e0b1-08df5fbd8f09
x-ms-office365-filtering-correlation-id: b752d53b-3009-4b96-e0b1-08df5fbd8f09
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|10067099003|38070700021|261021121427099003|261022075727099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 T4uUE9ljdZochVrtLh2brQ9ALnwpP6HdV9O7McZVNLoNj5qgl5v8BKVWP6gubCLrclzOE04MRI7+zjOehPhrNgInpJBAU05Z6exCw5NC0Y/ee0kNr38oZzJEmgcuf0IsvMCHNQn4W5OFk5l//3Yy+GXz76T19AvmdenVe8utQp4knwAPMcUVxNghHuC5lyMYzRYMjvYaz7HbtAvy2b+0tBgrvs9leuS4p5pg4vVP8ay4Z16fHreW1E0Cn/fE/xmA0C/3/Z819QIBHJjlj/qAmJTU0uxUHFj1ZrL4xm4GR4kDf5/NT1dFET6jXMOzLw7lNJzzGKnwwKco5hhcEpWehPnxkZYaAlavdQAlDUOfCfSUQBxhZ2IEty4UzMOGXXlCcR/XHAuaSPc5HIQ061X0JnDa95l3BwTbi6xnPvCuRm8dwvjuEWUpnA7Mvu6FBxLIZViryXYwz0nWjKwip5rqvgM8gv/sYx/369QWCRXiIdwvc5fkociQBGeh91/oxG7n8QrAmUljqEw9AwAeY+zki4cSZPYw3CRA3+wqg4BsJMjo2/zBOlYgO3SznaFTJ+M7AF0R030F3QA/1sTegUYk7p+EeTlPSINyvXZDRYjVkzrBegCL1nSeX0MACaBwTCahnQrB6jx9q2BFdNUxap7jV+4FLrh46oJzM7e+iHPHCqk4Ns2UFl8zzIhT++8ZbKZdcW1dLyQQTwh3nRHjPT+qE8OLkggBsVnhbvR98slFBk8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(10067099003)(38070700021)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VVZpcmRrT3lLZ0xGTENrYmRSS3pvSTV1NzRKclAwQkxMaUhoMElPUENyZ0k1?=
 =?utf-8?B?QUxKcHJXYjE0N1V6NVVPR1IrMTZnTFRtR1d3U2c5NG1PZFFRYThTcUg3TWcr?=
 =?utf-8?B?OGdQOE9mWWFQbEt2eHNKWGJZdlFsK0hheVM3aXpOQ3JRem9ab05RZ005SHJH?=
 =?utf-8?B?WkJJSWJtV1lCdVROUTEvdmZwOFpPSFQ3aEJFbXBvYjRpKytOejhkQ21kd1F1?=
 =?utf-8?B?a1E4Tys1eEx1eUl3bVRCcE5jTWRuOStRS0hjZnNDYnJ3NU1ZSlh5WnVNa0xB?=
 =?utf-8?B?eUxidXBRaER0K3lMbkdFNXFxeXlXaHVFWEx4M21wS0xpSWJyK1BDWjBSRWha?=
 =?utf-8?B?d1Yyd3l4bGozbEVGSFUyc3pwR0ZpVzdBd1M0b1JhVmp4Mi9GRi9nMi94emJU?=
 =?utf-8?B?R1dBUFpMT0R0OVA3NWp1T0xWaXR5RTZma1hHaEVCeGlEWGhvZXhWWXQvcEI2?=
 =?utf-8?B?MzJsMitiZzFuUDhnUEtQWjhJVWUzTHQzYnJrdGxDbXFuUWJ2UzZDQ2FsWmJ0?=
 =?utf-8?B?bUVuZXpkaittakl3M3QyekpkVHdWekFwZ0JTc0ZRdk5hbkdEcEVVeEl6UFpW?=
 =?utf-8?B?eWMxRFM1cHozR3ZTUVEwdlRzd3NORHMrU1JvQVl2RnVwRkFERUZJQkpTSDgv?=
 =?utf-8?B?am1MQmNQdXFOTjlxdGYzTmpPdXRwbGtrTmVNWUYwWTByN2VDU1NUelh2TlRX?=
 =?utf-8?B?OXdadEpxN3B4RUhQM0dlUnU3UHdNSzJ6ckhXS2pIU0RobHF0QVBsZEMxQmw5?=
 =?utf-8?B?OS9jdGhTZUJLcmMxVk9sSkZBK25IVFRLYWRNSklabUlxeWd4Q0NFV0NRQ2hR?=
 =?utf-8?B?ZWZVazN4NnRDdXAwYnBZU0Q5VTlmUlIzeFE0a2lxaWtCL1lzU1Q2bnA3cEV5?=
 =?utf-8?B?a21rUDZKMk01bitOWEFDM0NjR3ZSbVpDTGx0ZnF1UEE4dlptUmh2V1JlVWpM?=
 =?utf-8?B?S09tbnNMYkhFMkZjbkxSOE9SU1JPY2w4YUYrNjM2Z0h6M21ub2ZFYzBHa0ds?=
 =?utf-8?B?ek0yZldVWG5zS2htS1QxVUlCRVpVUlNEL0wvMVhBYVpJWTQxZ1hKZ2hyN25K?=
 =?utf-8?B?VVowYXpUNG1HMFIzRVF5UlJoaTBUREZSbFBjZ0NuRFNOMGJSRDQxSThlYnlH?=
 =?utf-8?B?TUlUWEV0STVxeHFuR3NORWxGL1Qrd29HSURPQ3dsblNXcnd1WjhPOVFvRk1j?=
 =?utf-8?B?bmQ2dDJvbGpRU2FZV0IxUng1ekxtZGJ4NlBtaDNQZ00wR2tIMFJVZnFoejl2?=
 =?utf-8?B?NkdyQVN6V2dyRUllQjU3d3FDRDNhOXRpM0IvbzErazhwRGVUaXJ4QjdsUEJN?=
 =?utf-8?B?dm12eWp1Y0FqOEtCckd2ZFQ3NEFGQmlIVkJSQmk0MEkzRXFiKzZmRjJ5bk1H?=
 =?utf-8?B?a3prTy8rYVBKSG5wZDcvNVFaQVIwR2d2ek5pM2RDQVJDUkxRMXFEbDZOMmRD?=
 =?utf-8?B?anJxdFQ1dWJXM1kzb3ozZHMxblJMS3BnRjlDZC92dC9XU0k1RC9sUmdJb3Qx?=
 =?utf-8?B?eC9QSVlRQU0yM2ZGK0JKS0cvN3hqQWxwUmVFcWhGTUl1Y2JZbXFLSGdPcStz?=
 =?utf-8?B?d1l5cGtOOXBOenR0TzNCK2ZqZndIMy9CRng1ekFkNUNINGYxeUFpTDBYS0tF?=
 =?utf-8?B?WExNQmZJQ0hydStkR1l5Ynl0RThneW5NSk9KenB0akNDNGZzVFZiY1R4c3ox?=
 =?utf-8?B?bHRIbkxlNysyNVJvaDNWbHNQamJLVjU4dndCbHhrYTRkMzlsc3gwc2Z6NElx?=
 =?utf-8?B?V0dZOHNEcFM2SGZLa3lITFYyZ0VOdm05bFNVYUhZeVcwbEhZY2hzd2RLWHhm?=
 =?utf-8?B?TWx4dXk3ZUJZUW1OTjhTSm42R09oMUZ1a094aGlVd2ZIQ2FMYS90Wk1VcWhM?=
 =?utf-8?B?Wk00M3M1VXpYMFI1MTFGN2J1Z2I4QkdqL1ROQmppa3RYd0VQNFZ0MzV1WVRW?=
 =?utf-8?B?SkxQUmJpSmtORDA1aE1ZZFo4bnFvQ0Z3U2MrRjRFMVVLalp6ei9Cc0pZdHJz?=
 =?utf-8?B?ejVCSDdkZVJKbGw4Q1FjRUt6cThicDBvV0hmcFVqREJTWUxUT085a2c3WEtk?=
 =?utf-8?B?VnRrdG0rOTM3bmUwN2tKRG5KVzlzMHVobDY1SDFLUTJXczZLd3pqZ0RmV0Ny?=
 =?utf-8?B?dCtzcFpsQXY5KzlsV0JjbjRxeDVWclZGOFVOV3dpRDJXNjdiR0I1YTRTZGQ4?=
 =?utf-8?B?aE1NVFdiMHd1Q3JPZEkwRVlYRkxDMzFLU25TaEYrWXNyZnRhZmFORWd6RGFj?=
 =?utf-8?B?VGNZbkcrQ1VKYnJUODZ1UHREK25mdU96d0EveW9wV2tET0lKbk01UFJac1FC?=
 =?utf-8?Q?OdQe7me8yHoPprXxzE?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b752d53b-3009-4b96-e0b1-08df5fbd8f09
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 23:53:06.2803
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5eassmlDrMYZI5TuT/FO/K3uSdmr5mrEb9+8VT7IqqoOy4VubXBJH0yNtCtxAUenmE1j0qP5kwwAns0LhHe1Ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB9709
X-purgate-ID: tlsNG-16d1c6/1797897191-FE67277B-8A0DD1D8/0/0
X-purgate-type: clean
X-purgate-size: 1052
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qm90aCB2R0lDIGltcGxlbWVudGF0aW9ucyBjYW4gZGVyZWZlcmVuY2UgYSBOVUxMIHBvaW50ZXIg
ZHVyaW5nIGRvbWFpbg0KY2xlYW51cCBpZiBtZW1vcnkgYWxsb2NhdGlvbiBmYWlscyBpbiBkb21h
aW5fdmdpY19pbml0KCkuDQoNCkJlY2F1c2UgeHphbGxvY19hcnJheSgpIG5lZWRzIGNvbnRpZ3Vv
dXMgcGFnZXMsIGFsbG9jYXRpbmcgdGhlIFNQSQ0KYXJyYXlzIGNhbiBmYWlsIG9uIGEgZnJhZ21l
bnRlZCBob3N0IGV2ZW4gd2hlbiBmcmVlIG1lbW9yeSBpcyBzdGlsbA0KYXZhaWxhYmxlLiBGaXgg
Ym90aCBjbGVhbnVwIHBhdGhzIHNvIGRvbWFpbiBjcmVhdGlvbiByZXR1cm5zIC1FTk9NRU0NCmlu
c3RlYWQgb2YgY3Jhc2hpbmcgWGVuLg0KDQpQYXRjaGVzIGFyZSBpbmRlcGVuZGVudCBhbmQgY2Fu
IGJlIGFwcGxpZWQgc2VwYXJhdGVseS4NCg0KTXlrb2xhIEt2YWNoICgyKToNCiAgeGVuL2FybTog
dmdpYzogY2hlY2sgcGVuZGluZ19pcnFzIGJlZm9yZSByZWxlYXNpbmcgU1BJcw0KICB4ZW4vYXJt
OiB2Z2ljOiBzZXQgbnJfc3BpcyBhZnRlciBhbGxvY2F0aW5nIGRpc3QtPnNwaXMNCg0KIHhlbi9h
cmNoL2FybS92Z2ljLmMgICAgICAgICAgIHwgNCArKysrDQogeGVuL2FyY2gvYXJtL3ZnaWMvdmdp
Yy1pbml0LmMgfCAzICsrLQ0KIDIgZmlsZXMgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pDQoNCg0KYmFzZS1jb21taXQ6IDI4YmQwMWZhMjZhMzdlOWVjZjUxNDQ5YjA3OGRj
MDRkY2JjMzdlYWMNCi0tIA0KMi41My4wDQo=

