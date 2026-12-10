Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FACC606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=mNJhXGs3
Received: from list by lists.xenproject.org with outflank-mailman.1522822.1709829 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblWC-0001uv-Uz; Thu, 10 Dec 2026 21:17:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522822.1709829; Thu, 10 Dec 2026 21:17:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblWC-0001un-Qv; Thu, 10 Dec 2026 21:17:36 +0000
Received: by outflank-mailman (input) for mailman id 1522822;
 Thu, 10 Dec 2026 21:17:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xblWB-0001iH-Cm
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 21:17:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xblWA-004WR7-Ps
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:17:34 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1b16ca-8faa-0a2a0a5109dd-0a2a4507aa9c-34
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:17:34 +0100
Received: from [52.101.66.109]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1b16ee-b4ea-0a2a45070019-3465426d179b-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:17:34 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by PAWPR03MB10003.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 21:17:32 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 21:17:32 +0000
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
 b=bEhsfSIh27u9GLUS8RQsjhpr3xxMHta3fJjtVt9KyfJj6pFHZEXc+cLhh8MfUr2x1cE5/LMC089NHijTra7fRbuub6WHoxWwZHg2jFsjpywa9tF1JF8lhpGPRFwCxiRFWEW9hGoAhpNrPZlzKZmF9XoNSzRJDP5QO43JujrTHIpO3viCwkHhPoFS0V/SIEFJSBHtogu/hASl1CeEbgG6/UJ2FggUUhf4H5joz3By5wMVQ/o72dlWjWq+77WGufUxUhFLFH1+2py7DQA+DPtswOCSSH7UJ/3usy2oWQnMOXbEvIJQxuctGsuV3S0v0KIV+UUUk7PvasMsBpPnb7RyOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EWwVhDLziBOQDTtulkbQhVZIcvZL/lMFXlv2u6QlAqE=;
 b=qMG5u5tEQdZbdWIIV71yYl6xn+XVSBP01HKlWMJEHM7cl7LO1t8R8RW/EHib38nNAK+4kbgmCbuFq8jEt225F8R/gFr2zKRVcbIaU7lWcTnh0VANjrZ0JCvhgJodpJsXLaDdDN7jb5ABwhnvdi9/zLQsBNRDhZvVVO6SjOVoGxwGO4dGbBBxNO5cSI4lM7tblJ3pXWGvISk8zc2O8dbwK3S8T+lDl5WBeIMJlnslomtbXeMhAmQZPTkescQtfCw6XwYpP4F+ZRkKqmONKpVFJ0yIaC3fEXh2NVqT8ydwgeFSCcxnz3Tj0KLbcisrWugsc4ofbOs5L06tKn4fvNhf6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EWwVhDLziBOQDTtulkbQhVZIcvZL/lMFXlv2u6QlAqE=;
 b=mNJhXGs3L/Fdq9glgqAg6urIOHgxKWrJxYS4A6pppjYPypDqNcK/+r+g3Spxtyt7vlm6VYXRMDQe4orKKqucssdWXUCrcxTwvyJWWufBSjafl6zdE+HzVewnnfrsrZgjAvqhMo8J4TPvVrjQwLWYLYV4kwqA2tOBPlSLw9umUBxD2gzTrOGKeNEo3jXCgGdGIah1CrQApxOAosP4JJiLrEWe4JpgwyS9BJYJG7L7cs/e1ijvLaL6FlbqYMxveaVLefsyZgquzJDnSKzqVhKFS+Xnl02uLDc/DDPjaWSBKK3VrvPYO6ooRY4ZsSR8ouTfDJhmtXJIe6Ppos3urqO5vA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/2] xen/arm: gic-v3: bound redistributor discovery by the
 mapped region
Thread-Topic: [PATCH 1/2] xen/arm: gic-v3: bound redistributor discovery by
 the mapped region
Thread-Index: AQHdiOveHsMAgwYlbk+TH3CxtRvktA==
Date: Thu, 10 Dec 2026 21:17:31 +0000
Message-ID: <20261210211712.552861-2-mykola_kvach@epam.com>
References: <20261210211712.552861-1-mykola_kvach@epam.com>
In-Reply-To: <20261210211712.552861-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|PAWPR03MB10003:EE_
x-ms-publictraffictype: Email
client-request-id: 57048e13-4649-46cd-b5f5-a27e387ed8e0
request-id: 926e2602-0c50-40ad-543a-08df570300ea
x-ms-office365-filtering-correlation-id: 926e2602-0c50-40ad-543a-08df570300ea
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|22082099003|38070700021|261022105027099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|10067099003|18002099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 q4A8TbHrT8E/uiOfdE2DJaKLhqoIIhXeOSKAn7fiDeSYhQ1gMFxIZriSxvsBjMmwf6c9DJ40xV+kALoRA75EfU5pN+LlC2cqB9XHna7NMV5IMrwsBmKMZupsL+HuciqGUAD6UzmPOmPguijizgI7oZJOMHTsIGyvWqbG8kmqVIgawgSyalQJbBnrc2VFdGulk2bSXMh4NOBlTuU+A1gs6GytNLAYS41PlT4LFBWPh0odOVtedArVHV9qUqxYTLloByWnUgNQY1CII8EMCVzsfp3NkQyrwJ5ACq8/oPYr7J1bWb72w2yIyG4zVJ5rr/MgvaPSphxlxV8r09ugwyp4GtnS0PwF0LRA2PyjDqLnr+wEG3P6bA7/qhFHjfm99Sk8aOU3jAuo5LM+vOhfef8grVCRScAXa5eXoWLI5pTm6HxeIfM0A1ypcTCtl7dF6H8QCEpxDgyBvilMRmbbxCxXne9pAF3QwVl1MYr6XIKPyZEPo1mY8cOck+KJmE1/GEyimo+2XI692HVqnSh2yuPVwjvegKV1wsaCvSVizGtQ2P2cdmsUUFG93RVM+p2PYSWTrtJyroCYSygcMhk99bZ0xbrU92kR3Jo+N793KzYqIrZapFrheJkALlzfqdFRv4LoJpilnPwfjsPJJjsNLqpGxWzaR/LFFg0Y0grWxEbF9+z5qLzJvCvlQ68k7tK0GIE0FBIMyq9gXbegsPtdiq8Z5TbDptpa/IBK3B/3+PqzEFY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(38070700021)(261022105027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(10067099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?T0dldDRsK2JmRHFmODl6Wm9OaWlQWVBxOGF2TFQwRTZnRVhjSy9QNGJ0L2Jl?=
 =?utf-8?B?YlFpT1ZDaFFSbW5mYTV6bkVPVllUWnZBdnVxMmNyYUdHMCt5OGRyN2M1dEdm?=
 =?utf-8?B?a1JUcUJGVTBCdlVJUjVHKytyVmhXK0sxelBVV0V6LzNJVVJTdTRHQXhkSzBV?=
 =?utf-8?B?cTJKT1I2ODFJRUdVTWVoUll4U2ZwN1FVZ1N5VlNPV2dpL2RnNHNlcjAvT0tZ?=
 =?utf-8?B?eXRjVDlHTUg4L2J6ZDAySnVPbjVMQ0p0ejFDa1VrQjdkd0lzQ3ZTTFJPc1E3?=
 =?utf-8?B?MlIzSnNrbDNCVy9pQi9JRVRIcEV2TWlQRFlKM0U1N2VmNUNuaUFENmZlNFM4?=
 =?utf-8?B?TU15bzBiMHVhbHRpaldtNHRJZHR4MDJ2WGNQUGY3bFRVN3JGZjJKK1JZcEhP?=
 =?utf-8?B?STVDT29jSnZrekRnWmdTNDIwUHlIdGpKWXJEMVRQREF4K1M0VEZFQzVIY3I3?=
 =?utf-8?B?NzNoS3JkUFZRYWNxS3AzdTZSRWdvKy9oV29lT1ZlQ1FHZ0N3dDJISUgvbmQ4?=
 =?utf-8?B?SFI2OWVrUFZWU0FXSlN4ak1WaXJHWTk1eHVrUS9zbm1VUmlUUE5TdlRjSGM4?=
 =?utf-8?B?SFNibk5RdEdzVkJwU1NPdittdlUyVXozZUhVUXZHbFdyWWpSZ3UvMmFuSHZO?=
 =?utf-8?B?eHB2RHdmVXJIdXRBdDFHWU9NeUZUeExZWFZXdjJQd2FaNFJMQ0NwdWVXZExx?=
 =?utf-8?B?MjRIMXZmMjNGbkg4bTk3bU9IUUUrcEdFQUp3cnFVeGJXUEtYbmpCWTV0UGV4?=
 =?utf-8?B?ek53Y1dxUnpyaWFIV1YwdkZrd1ZFSCtqcWZRaVV5TlBmNTdoZTVUY1o2NDJh?=
 =?utf-8?B?WjBTemVML1FlSnFsWmhRTVd3alJGSWREV2VlcnpvNkFyOTdOZWI1T25pUG8x?=
 =?utf-8?B?OGlEYndDODRZT2srL1g0ZXhUNmJmWUhwMSt0YjJUd3A5eDhBR1JYcWUwUzdi?=
 =?utf-8?B?NUI4R2FHNkhqaFA3aVJPZHJsUDQzSkQybHZDV25iWFJINWp2d2kzNDNTZjJV?=
 =?utf-8?B?WjZzczlhbXp3UmFlaG8yOUFxK1dPcTNiV2dMZi83OGxCb3dxVXB4azZzRzZp?=
 =?utf-8?B?U1pidHZOdHMrVFE5eEsxbVdUSWEwSUcwaTVmZ0FxV1ZhdkZtVVNGSUZBTnNt?=
 =?utf-8?B?dk5zclpwOXhLZGZlZ2JVempqamVlc0xKVHpwN24yUWs5cy95cTF5ZythMUQ4?=
 =?utf-8?B?OU5UaUphS2pjdDR4VS9nbGRRbjYzaDVEMU5USkF4TDVMamJ1a3JPckJGdlRM?=
 =?utf-8?B?WGZNQWQ0WFJYZ2VnSmVrL05Db09PMFpCWVFlMmNDMjJRT0pNZ0pPQ1U1Ymhk?=
 =?utf-8?B?VTdFWUhmRnpHbkIzNzdjTmY1amp1ZEh4MXBoRXVVTXgvb2htNENUcUE4SUZo?=
 =?utf-8?B?QjhhaHMyZi9oc3VxYTh4cWpOQUZSSXRTUWFaNllZTEJTS2RyNk50Snpta1Er?=
 =?utf-8?B?TkE4bkhOekl5R1laVkVaOHJzZ1k2MDZPV0pLc1BRRCs4Vk94Q3ZsYml6UHpY?=
 =?utf-8?B?aFN0bnNIeUxLTXJmSW5CY0ZHanNaNXZCaVg1Y1k2MFlPeHA3TGVIL0I5cG9j?=
 =?utf-8?B?NWU1R21wekFIMG9ZZVJKYzRMQ2R3RXlUM2hLU1YwTzJkU0xxVHhveENtbXBD?=
 =?utf-8?B?RkIrNXRmdVJxdHM3SlgvR1JHRFRvRU40WERlQXd2RitYTFdhUHFnZHRrVk5N?=
 =?utf-8?B?OGhpQzZEeWt2SVBxQkRIbGVjV01MZUJOVUVzNk9RUTVBYXRaRkxoa3lYQzNK?=
 =?utf-8?B?TW90cUZHUzlCTDBXZjlxeG1zM0ZFTDVhWFA1WVc0Z2FWYXk4a1NCOG9VTTV0?=
 =?utf-8?B?MjduekRlLzhQcWlqSlNTbGNNRG85VlJUelhyQ3MweGRGQkdLUDFSMFBOemFM?=
 =?utf-8?B?Z3ZIcUo2emU5WlZtYXFhQWJPSit2WlpoditVWmlrUnlpRUpMVzhrb2VIWmZ6?=
 =?utf-8?B?amlNTmJTYXplUGp0NVVXZVM1ckpNdWU3aW1USmpSb01LZTJZWHVKeExGamxC?=
 =?utf-8?B?QUJGb1JMQzVkek9NOFV4OHk0K083RzA3anZrM1FvbFFTRDFYaW9kb1dCSENu?=
 =?utf-8?B?YkFoQmVvVVZqb1FmNTdkOWZHUGVOdzM3VVovMVJBSHA2NzJzRGJxbWRBQWFB?=
 =?utf-8?B?TWF6aFVmSzVxdEJnclVxcnJIdnpQSzZybjYrVlhjVTZaOHc1eXBsSnlvZ3N1?=
 =?utf-8?B?dEpNN3lQZ3JKdDdDN1FKVDRFSWZoZDNqdmViYWFMM3FFbWRKUEp0Mm82ZURa?=
 =?utf-8?B?LzhUS0Z1ZEVIYzhvZ2RISVJBMkhLVUJkZDExTzZNWDBqWXdKajlRSlFHWEhp?=
 =?utf-8?B?NTk3ZDQvaDNDbmpZUWVSRlU5U0tmeHB3Tnl6RkcrRThrUnNVR3ZlZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 926e2602-0c50-40ad-543a-08df570300ea
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 21:17:31.8568
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PxBU5ItBTYhw8koK5DGwYusjsX5Mj3EW4zvx6IH/c/yyo0shgzcJu+dFUjwopoL9O0SzKniMl34HYqDUHIOuig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR03MB10003
X-purgate-ID: tlsNG-ef75cf/1796937454-A62C4AE4-61D265E3/0/0
X-purgate-type: clean
X-purgate-size: 4200
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UmVkaXN0cmlidXRvciBkaXNjb3Zlcnkgc3RvcHMgYXQgR0lDUl9UWVBFUi5MYXN0LiBJZiBmaXJt
d2FyZSBkZXNjcmliZXMNCmEgc2hvcnRlciByZWdpb24sIHRoZSBuZXh0IFRZUEVSIHJlYWQgY2Fu
IGZhbGwgb3V0c2lkZSB0aGUgbWFwcGluZy4gQQ0KbWF0Y2hpbmcgcmVkaXN0cmlidXRvciBhbHNv
IG5lZWRzIGl0cyBhZGphY2VudCBTR0kgZnJhbWUgZm9yIGxvY2FsIElSUQ0Kc2V0dXAuIEZ1cnRo
ZXJtb3JlLCBhbiBleHBsaWNpdCBEVCBzdHJpZGUgc21hbGxlciB0aGFuIHRoZSBjdXJyZW50DQpy
ZWRpc3RyaWJ1dG9yJ3MgYXJjaGl0ZWN0dXJhbCBmcmFtZSBzaXplICgxMjggS2lCLCBvciAyNTYg
S2lCIHdoZW4NCkdJQ1JfVFlQRVIuVkxQSVMgaXMgc2V0KSB3b3VsZCBzdGVwIGludG8gdGhlIFNH
SSBvciBWTFBJIGZyYW1lIG9mIHRoZQ0KY3VycmVudCByZWRpc3RyaWJ1dG9yIHJhdGhlciB0aGFu
IHRoZSBuZXh0IG9uZS4NCg0KUmVxdWlyZSBhbiBSRCBhbmQgU0dJIGZyYW1lIGJlZm9yZSB0aGUg
Zmlyc3QgYWNjZXNzLiBUcmFjayB0aGUgYnl0ZXMNCnJlbWFpbmluZyBpbiBlYWNoIHJlZ2lvbiwg
cmVqZWN0IGFuIGV4cGxpY2l0IHN0cmlkZSBzbWFsbGVyIHRoYW4gdGhlDQpjdXJyZW50IHJlZGlz
dHJpYnV0b3IgZnJhbWUgc2l6ZSwgYW5kIGFkdmFuY2Ugb25seSB3aGVuIHRoZSBuZXh0IGZyYW1l
DQpwYWlyIGZpdHMgaW5zaWRlIHRoZSBtYXBwaW5nLiBUaGlzIGNvdmVycyBib3RoIERUIGFuZCBB
Q1BJIHJlZGlzdHJpYnV0b3INCnJlZ2lvbnMuDQoNCkZpeGVzOiBiYzE4M2EwMjM1ZTAgKCJ4ZW4v
YXJtOiBBZGQgc3VwcG9ydCBmb3IgR0lDIHYzIikNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFj
aCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KLS0tDQogeGVuL2FyY2gvYXJtL2dpYy12My5jIHwg
MjggKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLQ0KIDEgZmlsZSBjaGFuZ2VkLCAyMiBpbnNl
cnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL2dp
Yy12My5jIGIveGVuL2FyY2gvYXJtL2dpYy12My5jDQppbmRleCAxODQyMDk4MjZkLi4zMjJiOTI5
OGRjIDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL2dpYy12My5jDQorKysgYi94ZW4vYXJjaC9h
cm0vZ2ljLXYzLmMNCkBAIC05MTcsNiArOTE3LDExIEBAIHN0YXRpYyBpbnQgZ2ljdjNfcG9wdWxh
dGVfcmRpc3Qodm9pZCkNCiAgICAgZm9yICggaSA9IDA7IGkgPCBnaWN2My5yZGlzdF9jb3VudDsg
aSsrICkNCiAgICAgew0KICAgICAgICAgdm9pZCBfX2lvbWVtICpwdHIgPSBnaWN2My5yZGlzdF9y
ZWdpb25zW2ldLm1hcF9iYXNlOw0KKyAgICAgICAgcGFkZHJfdCByZW1haW5pbmcgPSBnaWN2My5y
ZGlzdF9yZWdpb25zW2ldLnNpemU7DQorDQorICAgICAgICAvKiBUaGUgUkQgYW5kIFNHSSBmcmFt
ZXMgbXVzdCBib3RoIGZpdCBpbiB0aGUgbWFwcGluZy4gKi8NCisgICAgICAgIGlmICggcmVtYWlu
aW5nIDwgU1pfMTI4SyApDQorICAgICAgICAgICAgY29udGludWU7DQogDQogICAgICAgICByZWcg
PSByZWFkbF9yZWxheGVkKHB0ciArIEdJQ1JfUElEUjIpICYgR0lDX1BJRFIyX0FSQ0hfTUFTSzsN
CiAgICAgICAgIGlmICggcmVnICE9IEdJQ19QSURSMl9BUkNIX0dJQ3YzICYmIHJlZyAhPSBHSUNf
UElEUjJfQVJDSF9HSUN2NCApDQpAQCAtOTI4LDYgKzkzMyw5IEBAIHN0YXRpYyBpbnQgZ2ljdjNf
cG9wdWxhdGVfcmRpc3Qodm9pZCkNCiAgICAgICAgIH0NCiANCiAgICAgICAgIGRvIHsNCisgICAg
ICAgICAgICBwYWRkcl90IG1pbl9zdHJpZGU7DQorICAgICAgICAgICAgcGFkZHJfdCBzdHJpZGUg
PSBnaWN2My5yZGlzdF9zdHJpZGU7DQorDQogICAgICAgICAgICAgdHlwZXIgPSByZWFkcV9yZWxh
eGVkX25vbl9hdG9taWMocHRyICsgR0lDUl9UWVBFUik7DQogDQogICAgICAgICAgICAgaWYgKCAo
dHlwZXIgPj4gMzIpID09IGFmZiApDQpAQCAtOTcyLDE1ICs5ODAsMjMgQEAgc3RhdGljIGludCBn
aWN2M19wb3B1bGF0ZV9yZGlzdCh2b2lkKQ0KICAgICAgICAgICAgIGlmICggZ2ljdjMucmRpc3Rf
cmVnaW9uc1tpXS5zaW5nbGVfcmRpc3QgKQ0KICAgICAgICAgICAgICAgICBicmVhazsNCiANCi0g
ICAgICAgICAgICBpZiAoIGdpY3YzLnJkaXN0X3N0cmlkZSApDQotICAgICAgICAgICAgICAgIHB0
ciArPSBnaWN2My5yZGlzdF9zdHJpZGU7DQotICAgICAgICAgICAgZWxzZQ0KKyAgICAgICAgICAg
IG1pbl9zdHJpZGUgPSAodHlwZXIgJiBHSUNSX1RZUEVSX1ZMUElTKSA/IFNaXzI1NksgOiBTWl8x
MjhLOw0KKyAgICAgICAgICAgIGlmICggIXN0cmlkZSApDQorICAgICAgICAgICAgICAgIHN0cmlk
ZSA9IG1pbl9zdHJpZGU7DQorICAgICAgICAgICAgZWxzZSBpZiAoIHN0cmlkZSA8IG1pbl9zdHJp
ZGUgKQ0KICAgICAgICAgICAgIHsNCi0gICAgICAgICAgICAgICAgcHRyICs9IFNaXzY0SyAqIDI7
IC8qIFNraXAgUkRfYmFzZSArIFNHSV9iYXNlICovDQotICAgICAgICAgICAgICAgIGlmICggdHlw
ZXIgJiBHSUNSX1RZUEVSX1ZMUElTICkNCi0gICAgICAgICAgICAgICAgICAgIHB0ciArPSBTWl82
NEsgKiAyOyAvKiBTa2lwIFZMUElfYmFzZSArIHJlc2VydmVkIHBhZ2UgKi8NCisgICAgICAgICAg
ICAgICAgZHByaW50ayhYRU5MT0dfRVJSLA0KKyAgICAgICAgICAgICAgICAgICAgICAgICJHSUN2
MzogUmVkaXN0cmlidXRvciBzdHJpZGUgJSMiUFJJcGFkZHIiIHNtYWxsZXIgdGhhbiBmcmFtZSBz
aXplICUjIlBSSXBhZGRyIlxuIiwNCisgICAgICAgICAgICAgICAgICAgICAgICBzdHJpZGUsIG1p
bl9zdHJpZGUpOw0KKyAgICAgICAgICAgICAgICBicmVhazsNCiAgICAgICAgICAgICB9DQogDQor
ICAgICAgICAgICAgaWYgKCBzdHJpZGUgPiByZW1haW5pbmcgLSBTWl8xMjhLICkNCisgICAgICAg
ICAgICAgICAgYnJlYWs7DQorDQorICAgICAgICAgICAgcmVtYWluaW5nIC09IHN0cmlkZTsNCisg
ICAgICAgICAgICBwdHIgKz0gc3RyaWRlOw0KKw0KICAgICAgICAgfSB3aGlsZSAoICEodHlwZXIg
JiBHSUNSX1RZUEVSX0xBU1QpICk7DQogICAgIH0NCiANCi0tIA0KMi41My4wDQo=

