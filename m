Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1892D606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Ods9rjxs
Received: from list by lists.xenproject.org with outflank-mailman.1548676.1722743 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgoVM-0005XJ-2g; Thu, 24 Dec 2026 19:29:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548676.1722743; Thu, 24 Dec 2026 19:29:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgoVM-0005XC-05; Thu, 24 Dec 2026 19:29:36 +0000
Received: by outflank-mailman (input) for mailman id 1548676;
 Thu, 24 Dec 2026 19:29:34 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xgoVK-0005X6-Os
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 19:29:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgoVK-00Dx5m-3a
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 20:29:34 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2d720c-bab6-0a2a0a5309dd-0a2a4507a122-40
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 20:29:34 +0100
Received: from [40.107.130.114]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2d729d-b4ea-0a2a45070019-286b82723387-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 20:29:34 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by DB9PR03MB7484.eurprd03.prod.outlook.com with HTTP via P2P;
 Thu, 24 Dec 2026 19:29:30 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 19:29:30 +0000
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
 b=whrL9GABivRfbThaNpb6Em3FDz9sG9Cyvk263hIRyYKGSUMdBzSYAfFLy34YRI6kYG5u8eK7W0NccMTSWJENFt1h5A0VGy84r1h/szK8DSzJuGfKyVeizsJ8eP2hhps8qoxO1QgPkSEZ4ma1oNXey64BHDHA0yvP3NRd0PvFqpVAu4lx0p56EhqmJyDWbRlgk2VpFY4wx65Y++ITnl+uZzZ5/T7BlMnfA7pnxe1bhFoYnKCkLgOKeEzW4WY9fSpH22oNMJi+UnbNH4je+Y3vrnZSbymuLIQOPgjQJMNDfdRXED0pFlZJYDOzQ9X7dyt4uzWKrb8pv42mcMeuENd0rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X23cbG8tRIPehkXLVQCb/OGOSSK7bN1fc7ae3VjjY0c=;
 b=aAdo4XPeLq8oK+FQiMTv16bx0q/12tvaOyQYh4tojBXCSE0zHEmHNTyN8NWUSHM4k9G2Mi47kBrXFxUrid/rgDe+aefIMb/EYnTY7MepcGCJ6SCe52Z14eMGGCC+SytMgOhDOq3g7gnNNPrgVs5cCDJ5WX5ulVDRgBdiCwBpH0RfJ2qy/5y7zlG4ZwvtRf//X8hlhzj/vX1dPy6oUuDMjIbLhEcjBMhJj+98Uf43Ps0AbQU0IXUuHsx3MWLAa8llbowtwl0NeKKPOeI2jzgfUoEN6vUM1mxpzzGM+D9+pkAs+3z7MLdnLowwc0BiYDy11LMH3ZFfE4ZoY81Fj2bdFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X23cbG8tRIPehkXLVQCb/OGOSSK7bN1fc7ae3VjjY0c=;
 b=Ods9rjxsPOI3CFXFR0fm+ettp3uSuppiHGvUYE4FceJFEej88MseccmKLzH5o+1FtQZHoCyFHSy78AhtG8a6LVlmCK6anvi9mpeCIXY5i6OfAR9vFuU0pAVt19MqalkHpGxzH1kUAiI+HbSRbzvEY7UT/ScFn7lFuT+xWKRmI+qmhnf6c5P0q5o2DMgDB9FRuEpskUlGeXriFkEj+AQFVavJnv1L8l4ft9yCmjDOSauJQp/+RUYhbJI2H3JZNq3MIm/l1z2LrcaTmlp+NsdpheNUsqkb9yqGgbwtcFmzd1Q3JY0u+EK/OBXZEXg9jWa/ho9DChPEle7ULoVfG0zA2g==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, "ayan.kumar.halder | Guest"
	<ayan.kumar.halder@amd.com>, "Daniel P. Smith"
	<dpsmith@apertussolutions.com>, Jan Beulich <jan@xenproject.org>
Subject: [PATCH v2] xen/arm: Run self-tests only at boot
Thread-Topic: [PATCH v2] xen/arm: Run self-tests only at boot
Thread-Index: AQHdk90YnJ3sIsjmN0GGf1qVb1vUtQ==
Date: Thu, 24 Dec 2026 19:29:30 +0000
Message-ID: <20261224192855.133871-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|DB9PR03MB7484:EE_
x-ms-publictraffictype: Email
client-request-id: 76701b12-766a-4363-84a0-bba8c45016f7
request-id: e9a94d54-cd05-436b-652a-08df61f43b27
x-ms-office365-filtering-correlation-id: e9a94d54-cd05-436b-652a-08df61f43b27
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|261223233116899003|366016|23010399003|376014|18002099003|10067099003|38070700021|261021123027099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 tq1yhE7KnEjnuytoXjSzucjF1fXWw6WH4sgW+YvEXQvy16JYo8aycvXTRLbDSbmM4lzwCHXM/GUNqHa3Oy+VgJpQWY9X2fLa8//kCXuU7K61SHENW2qNqR5ALz7EkDYU3wO57Wjcn8fZYsp/AO+M7X6MEKZkx3rVrzL09M5tmlA4RbjKOiSAaVQ5BXFHbzHmS2PpScFGFsvYra4komZ9FqTy6zxdn8uO2tmyHJRCAj04NFPWQO2C1m9uornTZ0tO3xyJXtmYfJmZ5PDW5MBPvnCm5jxz8iAskcPln2ep+wgcOGFMVcLgSw5XuuB8fR691pdiRYVFToCu5C1QqiFgm+WkP/aMVDVyK+am1QkhBT901jfeaKH1P6S6LLCRzIXCJ8Z0V4GSD1RWbsbbis//FZ67/8+Xc7y5vQLkwjxZ378YZxzDOKVf8cr5YYHNIOdpnwvD56AWTyKiclbRhEF66OBkdN4jCOHlifZTr6f1+nI0APxtP0syqM2Gs7GtqHySL7qHBSa4Y8Dtsqa0uFpoJ5QZeJc28dCjIjoYNvAlBrgtxNeZ2intoGKLSG9aVT3HtFR9Yjvv++Fzr86wBIrRkFSGedpnBIlMAYaNKfNqTWTfZgHg7NN80ktwUwAwAUXkXBnrTjI6Dxu7KvkBmptZlXAN5IYyf7MWYUlIMnb8I4lN46kM96rK7/O1vj3ioa12Ns62Cmy7P+zbmrhOTRYMn01V8oFJGPKF6wtEauVihtM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(261223233116899003)(366016)(23010399003)(376014)(18002099003)(10067099003)(38070700021)(261021123027099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NTh2alJYVm5nZ2dveTVZQmNDb0h4ak9WNCthSWROckcySmQydURyRjd0Sk4y?=
 =?utf-8?B?OS9QWmdzRjdERWtza2xEbnNLWi9nSEZ5NG11NVBEcGM0WnA3WjFiM1dIVFRv?=
 =?utf-8?B?NnVDbjdaQ3RvOGtNWFJCN0tOWlNTejNvNjFFamo1TjFybmJlUGUzVm53R2pR?=
 =?utf-8?B?d2h0TjI1VGFFYjdHcWlpbTV0N3lGNmpIdW9jN0RvaVpZSkp2V1cvQ0JVZ3Mw?=
 =?utf-8?B?cVV6ejl6SG5WblQ3aTVsaDlHYWY3QlNGdXBFdTBTbEYxaUROK09JSE92aTA2?=
 =?utf-8?B?MGF0WFJBR3ZmTVFZMDFmK0VJRS9VTE13RTVoUmhwSTFKa0FkRWthTkVOMXdQ?=
 =?utf-8?B?Tzg3RzNseHg5bFUwYzluVDBZS2hMb2VWM1RwK1pxUDFzQmovTzdvS0lmbS9Z?=
 =?utf-8?B?c2tOdDNkYVQwRjFJL3FvN3dOYlQzMTUxenFmK01GNmVLVUJsWG1IaEt3Lzd1?=
 =?utf-8?B?ZmNDamVoUHZWUFBzT0ZhNGRuK0hSaVZXNytWSnZhUTNPWHpLamZic1MveDhS?=
 =?utf-8?B?eGRqU1VrMGlnSnFHK2NRMHpBdTNBNmZra0hoVVhVT2ZiL1hkY1MybXhHbWM2?=
 =?utf-8?B?MHdXY1dob01RTklhWlQ4V1ZrQXpXNHcwRWJEdVdjMHNlYThLTmZCN2N3WWRa?=
 =?utf-8?B?emVvZElPUktwSlErRVRRMjFKVVYzSkQxK09mN2MxcExSSFkzUUx5cU9LZkZU?=
 =?utf-8?B?SzI4T2tEZzhMT1ZOOUxJYXpKU2RJNmF6TkNacDh4QlVhaUZGakZpSGdmVVlq?=
 =?utf-8?B?OVJLR3NFVmFSWUY3YTF3TERVUTc4eXZqb2dFdWVJcHJ2ZTNpR3hHZmozZG53?=
 =?utf-8?B?c3p6TTZKYkxKSElVdUZEWlZHc0M2MzVndTNNdUppVk4rWUtES1kwQlZUNUxr?=
 =?utf-8?B?ZGJHUjltMkF4YzVCVTNWUzVGL3FQbi80cTBneUJhUE9Zbno5Z016WnJtVlhx?=
 =?utf-8?B?ZnRycE92YXd0RUc1ZW10Qkk3VnBESHp2aE9rVnFwMmhDUG9YWGJSZGo4TVZ0?=
 =?utf-8?B?WGg5eFBVdjlNWEdJTE5oLzlTbjc3R1dVT2psaXMxcFJtbHhkVFJtdGdkT2NW?=
 =?utf-8?B?L0RBTHZxTnIvL1IyVGtFajhyMm4yQ2hMOTd0bThBSm4rOFMyQXlUZ2RJNFRq?=
 =?utf-8?B?S090VVlObElxL2tvclNFU3UwdVlJL2xHeUtXemI4dVZsNXpJMmsxV0dVOVVX?=
 =?utf-8?B?ZkhLNC9XeWdRWDhqRElXdHdvZDZPOW9ZSmlpeENNZktSYlY0dEltMThpSG1V?=
 =?utf-8?B?OXBQYTU4dWN3SzRmbmRCbXU3SnVycUxhdHJRdE5BdDBScHRZTXZhKzBzVWdn?=
 =?utf-8?B?dnp1cXphSlViZ0d2ckRKWG43WjZrT3c5TFpaUzNKK3AxZzJuZ3RCZ3RaSlRZ?=
 =?utf-8?B?dkphcmhRVzMyUFQwRFlXRUp5L1lzcTR2TEl4OEllNm5yZTBLTjZOUjY2YzN2?=
 =?utf-8?B?NnFHTElMMXZXN2JNLzRuMjZ4ay91eVZxWEpKSHQxTTgrN0drWmovZHErcXhH?=
 =?utf-8?B?QUk0Q1hyZnYxejNzU2lnSTNSQllEbmVWZys0dWhSSkZhWnJhem1Jb0VtUTFI?=
 =?utf-8?B?N0FxcldFS2ZtbHFidmxWbzU0NDNnWjIzUXIzZHRKM2daQzB5V2pSRlNSaHNZ?=
 =?utf-8?B?d0lIWml2YXNPK0FkOU90OWV2WFNnMHkvbmN5d1lkY09GYjVjaUFpMzZibHA3?=
 =?utf-8?B?R0ZMOVE1YTVtNDRKb1ZVcU93cVc4cnA2VUZpbWlXUHRJdFkrTWRjYTZEeVFZ?=
 =?utf-8?B?ZlVyNWFGdlR5elZoVEFFRkpaR1EybnA1ZGV0YlIwZEh5dTBycjY4Qk92QWtV?=
 =?utf-8?B?LzZkWUhwdVNmL3dRbDdjTEZZdlRGeGFJN1pTY05wanlzSWpCUlNOSHJ1OTN3?=
 =?utf-8?B?SHJuczZOK2tDNTBMQmpPcFg1VGdDMFBueVVnc1hMbjc4R0g1NVBzeGcyWHlD?=
 =?utf-8?B?czdVRGpCQmRTSWFnSkF1YXFYNHlyMDdod3pxcTk5UnVOeVNmeUxqNlN4YnFV?=
 =?utf-8?B?bVhzQmgvOUtzYWRhTkxwekJCcVdCOTNEeVgyNGpWQzIycVJzQk9JY3JZRHJY?=
 =?utf-8?B?NXFjL21IYmEyR0pGWWkwcHNZRUpaZmNQdGRjaFM2eUJHOWs5REFIOHhmMTdt?=
 =?utf-8?B?ZEF1UitqMU5GNlgwWGo2dXpOMllWTHQ2bGo2cTJYTjV3VUtyT3NkTmNmeXAy?=
 =?utf-8?B?VGM4ZDY4STIxSERHb3AzTWErQTBnQkRRc2VaMklQZnRZWkR1NDNiR2JGZC90?=
 =?utf-8?B?eE90RVhmWm41c09aa2FGakJTZkdBdkN5Wkt0dFA2VU9YV0VPODJWTEFTb3hs?=
 =?utf-8?Q?zaCk1rA7URDG81Lk2z?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9a94d54-cd05-436b-652a-08df61f43b27
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:29:30.2041
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 82Zxfxm6J6sWFSkb42fkn4Ou+N6pYisiS+QTXw60I9i2hNLTNZ/EAY8ME95Yo6WhGPA2L33kRhDxv+FrtoNQqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB7484
X-purgate-ID: tlsNG-ef75cf/1798140574-A50CDAE4-7E61981D/0/0
X-purgate-type: clean
X-purgate-size: 2752
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WGVuIGNhbGxzIHN0YXJ0X3NlY29uZGFyeSgpIGF0IGJvb3QgYW5kIHdoZW4gQ1BVIGhvdHBsdWcg
YnJpbmdzIGEgQ1BVDQpiYWNrIG9ubGluZS4gWGVuIGFsc28gdGFrZXMgc2Vjb25kYXJ5IENQVXMg
b2ZmbGluZSBkdXJpbmcgc3VzcGVuZCBhbmQNCmNhbGxzIHN0YXJ0X3NlY29uZGFyeSgpIGFnYWlu
IHRvIGJyaW5nIHRoZW0gYmFjayBvbiByZXN1bWUuDQoNCldpdGggQ09ORklHX0JPT1RfU0VMRlRF
U1Q9eSwgc3RhcnRfc2Vjb25kYXJ5KCkgYWx3YXlzIGNhbGxzDQpkb19pbml0X2Jvb3R0ZXN0cygp
LiBYZW4gZnJlZXMgdGhlIHRlc3QgdGFibGUgaW4gLmluaXQuZGF0YSBhbmQgdGhlDQp0ZXN0IGNv
ZGUgaW4gLmluaXQudGV4dCBhZnRlciBib290LiBSZWFkaW5nIHRoZSB0YWJsZSBsYXRlciBjYW4g
Y3Jhc2gNClhlbiBldmVuIHdpdGhvdXQgJ2dpYy10ZXN0JyBvbiB0aGUgY29tbWFuZCBsaW5lLiBY
ZW4gcmVhZHMgdGhlIHRhYmxlDQpiZWZvcmUgdGhlIEdJQyB0ZXN0IGNhbiBjaGVjayB0aGlzIG9w
dGlvbi4NCg0KUnVuIHRoZSBzZWxmLXRlc3RzIG9uIHNlY29uZGFyeSBDUFVzIG9ubHkgd2hpbGUg
WGVuIGlzIGJvb3RpbmcuDQpUaGUgb25seSBvdGhlciBjYWxsZXIsIHN0YXJ0X3hlbigpLCBpcyBh
bHJlYWR5IF9faW5pdC4gTWFyaw0KZG9faW5pdF9ib290dGVzdHMoKSBhcyBfX2luaXQgc28gWGVu
IGNhbiBmcmVlIGl0IHdpdGggdGhlIHRlc3RzLg0KDQpGaXhlczogMjRiZDE5MGNkOTk0ICgieGVu
L2FybTogZ2ljOiBBZGQgR0lDIFNHSSBib290L3NlbGYgdGVzdHMgaW4gWGVuIikNClNpZ25lZC1v
ZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KLS0tDQpDaGFuZ2Vz
IGluIHYyOg0KLSBNYXJrIGRvX2luaXRfYm9vdHRlc3RzKCkgYXMgX19pbml0IChKYW4pLg0KDQog
eGVuL2FyY2gvYXJtL3NldHVwLmMgICB8IDIgKy0NCiB4ZW4vYXJjaC9hcm0vc21wYm9vdC5jIHwg
NCArKystDQogMiBmaWxlcyBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
DQoNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vc2V0dXAuYyBiL3hlbi9hcmNoL2FybS9zZXR1
cC5jDQppbmRleCAzMjhmNTFiNzc0ZjYuLjQyY2RkMjhhZTJkMiAxMDA2NDQNCi0tLSBhL3hlbi9h
cmNoL2FybS9zZXR1cC5jDQorKysgYi94ZW4vYXJjaC9hcm0vc2V0dXAuYw0KQEAgLTg5LDcgKzg5
LDcgQEAgc3RhdGljIHZvaWQgX19pbml0IGluaXRfaWRsZV9kb21haW4odm9pZCkNCiBleHRlcm4g
Y29uc3QgaW5pdGNhbGxfdCBfX2luaXRjYWxsX2Jvb3RfdGVzdF9zdGFydFtdLA0KICAgICBfX2lu
aXRjYWxsX2Jvb3RfdGVzdF9lbmRbXTsNCiANCi12b2lkIGRvX2luaXRfYm9vdHRlc3RzKHZvaWQp
DQordm9pZCBfX2luaXQgZG9faW5pdF9ib290dGVzdHModm9pZCkNCiB7DQogICAgIGNvbnN0IGlu
aXRjYWxsX3QgKmNhbGw7DQogDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3NtcGJvb3QuYyBi
L3hlbi9hcmNoL2FybS9zbXBib290LmMNCmluZGV4IDkzZTMyNDVhZTRjNC4uN2RhOGVmYmQwMjIx
IDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL3NtcGJvb3QuYw0KKysrIGIveGVuL2FyY2gvYXJt
L3NtcGJvb3QuYw0KQEAgLTQ3Nyw3ICs0NzcsOSBAQCB2b2lkIGFzbWxpbmthZ2Ugbm9yZXR1cm4g
c3RhcnRfc2Vjb25kYXJ5KHZvaWQpDQogDQogICAgIHByaW50ayhYRU5MT0dfREVCVUcgIkNQVSAl
dSBib290ZWQuXG4iLCBzbXBfcHJvY2Vzc29yX2lkKCkpOw0KIA0KLSAgICBkb19pbml0X2Jvb3R0
ZXN0cygpOw0KKyAgICAvKiBYZW4gZnJlZXMgdGhlIHNlbGYtdGVzdHMgYW5kIHRoZWlyIHRhYmxl
IGFmdGVyIGJvb3QuICovDQorICAgIGlmICggc3lzdGVtX3N0YXRlIDwgU1lTX1NUQVRFX2FjdGl2
ZSApDQorICAgICAgICBkb19pbml0X2Jvb3R0ZXN0cygpOw0KIA0KICAgICBzdGFydHVwX2NwdV9p
ZGxlX2xvb3AoKTsNCiB9DQoNCmJhc2UtY29tbWl0OiBhOThjNzY2ODkxZmQ0N2Q1MTM1NzBiOGJj
ZThmZDQwY2JlYjFmYTQw

