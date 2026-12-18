Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6A4606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=EeD9HWXo
Received: from list by lists.xenproject.org with outflank-mailman.1541000.1718356 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xegIy-0000hL-8A; Fri, 18 Dec 2026 22:20:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541000.1718356; Fri, 18 Dec 2026 22:20:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xegIy-0000hE-5A; Fri, 18 Dec 2026 22:20:00 +0000
Received: by outflank-mailman (input) for mailman id 1541000;
 Fri, 18 Dec 2026 22:19:58 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xegIw-0000UL-Np
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 22:19:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xegIw-00DXyh-4a
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:19:58 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25b18c-bab6-0a2a0a5309dd-0a2a45068faa-2
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 23:19:58 +0100
Received: from [52.101.65.128]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25b18d-195a-0a2a45060019-346541801dd0-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 23:19:58 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by MI9PR03MB846506.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 22:19:56 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 22:19:55 +0000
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
 b=eAzZWRrjk364vzsEP54a1wzP2VexDWBtgallwgzQx/Bbak6UIp80yWKYw+1YrBUXRaKJzWZ+uk5Mi4ZAstQmNb1d7tFZDOlU4JKAqg+wqyAXTUmhECnCpc2G6n2l/2Ur0wf8wb7w1I55T2gOvRpN6EV7WwzxZ7+A8uVa9JQcAieb095o7HrlUPCLq+KIYdYglPOzIel7U54wfvteC+qvkh7HbdSNhlvsHigFS1zYsgixSEzZ8lHaR39NrWosum6Yf7xASp7WOlbDKGmr0yvozlR8dgcfE9DAMQRp9Cepegsj+k5fhjT+16cUVzYTAXIzrRdUjqbO33JZS3vQAZc1vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m/CPpBK6YQ5lbgxx9tZNv9W/8zlhkd+/bP1T2WeXQOo=;
 b=LTO37SEA6+iLVZljcaXCdxe94VKMOxC0Xj63DfBTMd5s4gj1opRbkhl4vI7//0piau8y6s+Q7wQG3q3n5tfpzQd2muNxJYK5GstvxGfsle0SO63aBuoKIuu5OCf19CWcu4ByqNOXDTZgrh+tlsqLoBRcVS66qdADGeXXN9LqTm/DANYKUzVTxCfyA6gE1cKYn2k5ZJ1pLfKGZTOE53SMlw6BbUyXRTdk6/2XH3lF03cOipnHnxOWgebz9S8vZvU8/6NPV0YLPtTJHwc3FNSU2swzpSBW2lk7IKcR5fEdUclp6IXU/z8p9s5cDQg3N9xKc0Oz0zrCsRkS+m49FgCPPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m/CPpBK6YQ5lbgxx9tZNv9W/8zlhkd+/bP1T2WeXQOo=;
 b=EeD9HWXoh1lCG5tBXojAkroRjHl+V5q8ulqPKH4FTN+JMYP2y+CAByCy1UjQKwoKLM91HaUEXAnmcVuHvVLClJC/11Hl1dkE4O5ThZBTUmfgC1TmzBZhui6dyDTO2nC5tYZsta2fBd52URtJtDhgd8fo3ExfPsSRrPOJw1E0dkJuRxYzUGctM65PfAxAnfKGUN90Pzhlt7ZZmxzluBUGfqHb7BtJIR86bQLBTZ0J7CcV0xvfwIFXxzp4wkFnINPeGHy6UcxqJOvdiTp2lKCzK6ylXNR2WbQOy59h7wkWelkH1YhE3QRUdsNH54cXTupVGcgvcs+3PvCMwU1W+cNO+w==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH v3 2/2] xen/arm: vITS: ignore INV for an unbound event
Thread-Topic: [PATCH v3 2/2] xen/arm: vITS: ignore INV for an unbound event
Thread-Index: AQHdjz3o8BOVm93KakK2rjn72KK3ZA==
Date: Fri, 18 Dec 2026 22:19:54 +0000
Message-ID: <20261218221922.270169-3-mykola_kvach@epam.com>
References: <20261218221922.270169-1-mykola_kvach@epam.com>
In-Reply-To: <20261218221922.270169-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|MI9PR03MB846506:EE_
x-ms-publictraffictype: Email
client-request-id: 11f3586b-6c9c-4599-ad46-b635bde5d028
request-id: 9bb0d90b-f86c-4890-fa1a-08df5d550b7f
x-ms-office365-filtering-correlation-id: 9bb0d90b-f86c-4890-fa1a-08df5d550b7f
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|22082099003|38070700021|18002099003|10067099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|261009223327099003|261009221727099003|261026140227099003|261009220027099003|261009221227099003|261022105027099003|261022075727099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 2krFwei0WQYAy0agKs5VIfOzL5YhADvHCu1oF5TTYRpA3yyk3AGm773b7PW7OB8tS67buszS62Gp79pgIdIPvCUE20hIUyQKHTgznde8iRJAFPpDx3s85ouxvHKWPs5bvKW+uI/JBScUjRJDsJJ04he55zfWI49BX78mZggqlN2wblCi5CRgft3ly4mAuQzJe+8i7eD1E2iCOa2PuLfflmjRDY4RCgJZ3epIkpKQ6o9fMHY+nIBihyl3fuq0QadhY79aQftwkyuGfYa72ClCD0eIZAej3cy0PbawCfCMPw2m9QTK5/a+NrdzaYHEL7+zYiBa0jnZsE8uERdJUiNzFdNEGfw8xQUT+Iw6EbxoOIrmRPi07pIy4gNc+Lqct/YQjYZA9PM2W7dEzug0RXlRsD5l/qdK8qELtTAQ6rYF58Nfe228FQEIxzXz6k+reg37+hSjRxZBTBS3mve2kyaPcOXJEptghfS5lT24B51hz17v81X8JvKjIJql6uAjoK56wZK3ikbvPqYlXaJDr7ymBPc09X0eHHgqpL0v8JA8HpiADFrG+i/zHthGoSwp77+pwuLMD28tzNNyk3c0wlP2i7cbLrW4d78EnOk4iG+yb/P8kYt6Z8soQ5esRddFfIthBgS7VDjLhU/4LlLJCVDKcPNTSj5LZa1jwpr4RuK8iYfvmxY2Q05CD9ovIK8QtSrYlXQLh8sgtxoBDKdySMhkeI1VTHhM/X6snJubl9YG3w0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(38070700021)(18002099003)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(261009223327099003)(261009221727099003)(261026140227099003)(261009220027099003)(261009221227099003)(261022105027099003)(261022075727099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aHpSUWp2b0FaVi9kK3RLcWp6L21UVENTZDZteEUvVldXTnFNdzlnSjJLTmp4?=
 =?utf-8?B?Y0Z5Mk4wUmxKR0NycVZncWpZaXc4TWFJRy9ROXJCQzFUMXE4d3BHeHNsdXpF?=
 =?utf-8?B?YUR1Q3pQY1VXSys5N0xuQ1pSeGJJK2hUN3JoNlg1V09haFBFU0p2c0d6NkMr?=
 =?utf-8?B?YjBtWGtpME9ZWjFsRkVwTlhIdEJZR2Q1RVJJYWZrSlZZL0dwblE2TGtNWkIz?=
 =?utf-8?B?eU0ybnhVQ2VuM242bzRXdFR3dkxyTmNYdDlzRklsWloySXNkSFlPdnFGMnJS?=
 =?utf-8?B?RzFhTmVrTDRMVjZubDBtVWVWamo4N0FybTZnRWRKUDJCOTdJaDN6QmZyR2lz?=
 =?utf-8?B?d3dVamRpOThVN3cxNGwxYTFJVHNIOXlUSkxBQzI3UHNMVFNWemkzUjJhUVpF?=
 =?utf-8?B?WjNydVV5Uzh5TkdaNHA3OVZTSEFHcEpkL0k0VXZvaUo4UzFrRXZqbUcwNGF5?=
 =?utf-8?B?YkNnY1BYTXp5R1d0L1VDaVd1MC8vbkNzWGJtUS93cnQva1M5OXYreXh4K2Fa?=
 =?utf-8?B?NWxqR0VDVmFSbHFSd2szdWJMSVJFV3B6UEYyOU1oLzYwQVNpcGRYNkdrN005?=
 =?utf-8?B?NFN5K29hTnNQWTBENExsQ3BIaTIvcEtXUGJGL3phUDhHdWNNTkszVXVOU3lk?=
 =?utf-8?B?T3IyWFRKaWFiaGlrZGJBTkZEMVA2Y1RFbFh4QUlQL0NySXBwSmtzRy83WXhu?=
 =?utf-8?B?Sms1S3JEOVVnNGY4RjQwUWJsaDZjbG52NGNSSVlnWXVCNHRBZ0FBVjU2NVp5?=
 =?utf-8?B?SElXR0xXdUNYdTFkTU9zT040VUNwQ0NBeGFMZXBsWk5iVmZBVzZIdy9ET0Fu?=
 =?utf-8?B?MWhoOWtYMHNWTnRWSVNRS0pNREVGVEVwVnV5TXFTdXordkRsQjJQay9HK3lJ?=
 =?utf-8?B?aUtxZnNjUWxzbjkvUG5MdDBWbmNJWTFib2kvWEtxa2FhWnJxb3pYVG41dm43?=
 =?utf-8?B?b0pTR2ZsclVFVzM0M1QrL1Q4RTFlaXM5R21qMjVQTHV5RVlVbUQvOWRLL1k0?=
 =?utf-8?B?Q3Uxb2d5eStsS3FGV3V0M3Zvdk13dkJjVVVjVXFqV0J1WFpPUHI0WVB6MGZu?=
 =?utf-8?B?YnRuNmUvNGM1Szk1aTFJZlJCdmQxOWRhNzU4a1l2d3ppWjMxVUY0Rjk2Tmo2?=
 =?utf-8?B?VGlESEhGZHdGclBRL29adEtQYjdLVFdNZFRmaG1wTmNiMkwrVEtiU2ZxdlRn?=
 =?utf-8?B?elBjUERic2I0NWMzMk1SYWRGQWxIUlZPOWsvUk5XcjVWRGVnSnN6NXBqdjdx?=
 =?utf-8?B?Tmd1VUI1UFpOVytjZkdtdW1ZTlRVRGp5UXphMXhBcmtzSmx4QzdBeHd4dmpF?=
 =?utf-8?B?OHg1OGE1Y3VNOUFncEwwcXVYdU1CWmRScnJPVDZWMjFLWlArMVU2K0UraVBv?=
 =?utf-8?B?Yk9oNHIrdmtqVDRPY0R2RVo2ZWJTYTcvS1dXeU0xY2Q3Y0pCOGFNdkZITEto?=
 =?utf-8?B?Ukw2NHpMS1htN0FBZFY4T1V2aDdTRzNFTmt3OGVERzhPeUdCS1RpYWxRR2pZ?=
 =?utf-8?B?bEhCUU50dkFJOVpiUVJPSVJabklUUDUySlVVOFc5Ti81Rm1UNk9pZnVYSFZm?=
 =?utf-8?B?VVVCNlJvUVJqV081WDRUTTRxN29HOGlDeDZWYVJxV0JQVWNQejBobHZvUUR6?=
 =?utf-8?B?cE1wN1p2RGNLUkt0SzZDcVlRRHZsMTVKZ2sxbFNhSzM1cVprRDJWcEtvYW9G?=
 =?utf-8?B?V1hwa2h6eWZ3dFBkQmRKbjFlWWxQMUpRSlIwNWp6ZmxHSjBHZG9ZKzhKcGR1?=
 =?utf-8?B?UmFacHkvOEpGUUR0T1hmYjRtVTF1bkRkckwxT1l2cUFNY1M4bFhvNUFYVE5K?=
 =?utf-8?B?RjVxaWN5emhJSlM2QlNUbEc4cnI2L3R4Mm1kZUIrc1VvWFhYRGtoc0JINjVz?=
 =?utf-8?B?Y3RQQi9JMDQ2UzVvVWQrR3pkcFlzaDVrTjhDRzUzLzR2S0VHMm8yaEVIa3J6?=
 =?utf-8?B?dG1zS1hjMngremN0UkJJYzZ4UE8zU1hIYVRZUzlrWFF3WU8xVHd3bWVHTVFs?=
 =?utf-8?B?UWpra3o2aThrdW5RUVNPeXA4Nmd3S2QxZFRYUDljN0xEelRzTWN4Y0VEQkto?=
 =?utf-8?B?SnN1dWExUncveTZVWm5hVVFTYWVmZmZ2eXlhUFl3OXp5OFBxU0ljVnZNWld3?=
 =?utf-8?B?c29aREVaTlVvSzJoQU8rNktGRTlFTTlSM3hBTWFUV2NqMkhUckxTUWlJM0Mz?=
 =?utf-8?B?K2FBZGtxSmlYY01WSGRBYVJTenNGdTdtbi9BeUE1cnlGd1BKajJzT05wNWlO?=
 =?utf-8?B?V1QrZm8vNkZGcnpRcGo5NTdIbHBzVC9EVCtwRVZXRlJCSHpnVDllK25BZ21l?=
 =?utf-8?B?Yi9vNDNybTdubi9qZXZvbndrS3I1cDlGOUdNY0F3UmhIN1ZHemRudz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bb0d90b-f86c-4890-fa1a-08df5d550b7f
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:19:54.2726
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lafZrDo8+njCKdSaddxauDzfbbhnzsheE2R5xv1Dyc9rriZdMjjbHUkaAfFWqQPwjLH6XaHZMHBspylizjgNLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR03MB846506
X-purgate-ID: tlsNG-16d1c6/1797632398-FE07177B-9E3040A1/0/0
X-purgate-type: clean
X-purgate-size: 2362
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SU5WIHJlamVjdHMgSU5WQUxJRF9MUEkgaW4gdGhlIGd1ZXN0J3MgdHJhbnNsYXRpb24gdGFibGUs
IGJ1dCBhIG5vbnplcm8NCmVudHJ5IGRvZXMgbm90IG1lYW4gWGVuIGhhcyBib3VuZCB0aGUgZXZl
bnQgdG8gdGhhdCBMUEkuIE1BUEQgYWxsb2NhdGVzDQphIHplcm9lZCBwZW5kaW5nX2lycSBmb3Ig
ZXZlcnkgZXZlbnQsIHdpdGggcC0+aXJxIHNldCB0byAwIGFuZCBOVUxMDQpxdWV1ZSBsaXN0IHBv
aW50ZXJzIHVudGlsIE1BUFRJIG9yIE1BUEkgYmluZHMgaXQuDQoNCnVwZGF0ZV9scGlfcHJvcGVy
dHkoKSB1c2VzIHAtPmlycSB0byBpbmRleCB0aGUgcHJvcGVydHkgdGFibGUuIEZvciBhbg0KdW5i
b3VuZCBzbG90IHRoaXMgcmVhZHMgYmVsb3cgdGhlIHRhYmxlIGJhc2UsIGFuZCBpZiB0aGF0IGFk
ZHJlc3MgaXMNCm1hcHBlZCwgdXBkYXRlX2xwaV92Z2ljX3N0YXR1cygpIGNhbiBkZXJlZmVyZW5j
ZSBOVUxMIGluDQpnaWNfcmVtb3ZlX2Zyb21fbHJfcGVuZGluZygpIGFuZCBjcmFzaCBYZW4uIElm
IHRoZSBzbG90IHdhcyByZXNldCBieQ0KRElTQ0FSRCBvciBiZWxvbmdzIHRvIGFub3RoZXIgTFBJ
LCBJTlYgdXBkYXRlcyB0aGUgd3JvbmcgaW50ZXJydXB0Lg0KDQpDaGVjayB0aGF0IHRoZSBzbG90
IGlzIGJvdW5kIHRvIHRoZSB0cmFuc2xhdGVkIExQSSBiZWZvcmUgcmVmcmVzaGluZw0KaXRzIHBy
b3BlcnRpZXMuDQoNCkZpeGVzOiBlMTE1ZTdjM2UwNGUgKCJBUk06IHZJVFM6IGhhbmRsZSBJTlYg
Y29tbWFuZCIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFt
LmNvbT4NCi0tLQ0KQ2hhbmdlcyBpbiB2MzoNCi0gTmV3IHBhdGNoLg0KLSBTcGxpdCB0aGUgSU5W
IGJpbmRpbmcgY2hlY2sgb3V0IG9mIHRoZSBwZW5kaW5nIExQSSBJTlRJRCB2YWxpZGF0aW9uDQog
IHBhdGNoIGFmdGVyIFN0ZWZhbm8gU3RhYmVsbGluaSBpbmRlcGVuZGVudGx5IHBvaW50ZWQgb3V0
IHRoZSBzYW1lDQogIGlzc3VlIGR1cmluZyByZXZpZXcgb2YgQ0xFQVIuDQotLS0NCiB4ZW4vYXJj
aC9hcm0vdmdpYy12My1pdHMuYyB8IDMgKystDQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9u
cygrKSwgMSBkZWxldGlvbigtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3ZnaWMtdjMt
aXRzLmMgYi94ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYw0KaW5kZXggNThjMzQ4YzY4Ni4uNjA0
ZjEzNWUxYyAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jDQorKysgYi94
ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYw0KQEAgLTQ3Niw3ICs0NzYsOCBAQCBzdGF0aWMgaW50
IGl0c19oYW5kbGVfaW52KHN0cnVjdCB2aXJ0X2l0cyAqaXRzLCB1aW50NjRfdCAqY21kcHRyKQ0K
IA0KICAgICBwID0gZ2ljdjNfaXRzX2dldF9ldmVudF9wZW5kaW5nX2lycShkLCBpdHMtPmRvb3Ji
ZWxsX2FkZHJlc3MsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRl
dmlkLCBldmVudGlkKTsNCi0gICAgaWYgKCB1bmxpa2VseSghcCkgKQ0KKyAgICAvKiBUaGUgZXZl
bnQgc2xvdCBtdXN0IGJlIGJvdW5kIHRvIHRoaXMgTFBJLiAqLw0KKyAgICBpZiAoIHVubGlrZWx5
KCFwIHx8IHAtPmlycSAhPSB2bHBpKSApDQogICAgICAgICBnb3RvIG91dF91bmxvY2tfaXRzOw0K
IA0KICAgICBzcGluX2xvY2tfaXJxc2F2ZSgmdmNwdS0+YXJjaC52Z2ljLmxvY2ssIGZsYWdzKTsN
Ci0tIA0KMi41My4wDQo=

