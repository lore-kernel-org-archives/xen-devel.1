Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C3A606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=VrfR3aML
Received: from list by lists.xenproject.org with outflank-mailman.1530931.1713496 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdEhq-0000AV-9P; Mon, 14 Dec 2026 22:39:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530931.1713496; Mon, 14 Dec 2026 22:39:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdEhq-0000AK-64; Mon, 14 Dec 2026 22:39:42 +0000
Received: by outflank-mailman (input) for mailman id 1530931;
 Mon, 14 Dec 2026 22:39:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xdEho-00009o-P1
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 22:39:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdEho-00ECK6-5x
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:39:40 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b206fd4-2eae-0a2a0a5409dd-0a2a45089396-32
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:39:40 +0100
Received: from [52.101.65.111]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b20702b-f659-0a2a45080019-3465416f2f1f-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:39:39 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by GVXPR03MB167732.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 22:39:37 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:39:37 +0000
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
 b=tzVhv6AYSLpJcVc3h2d5HgF7oD+2dL0kN/0je8Sbsx6kxGbyiJ4FYrbhwDXlVxnmR0Hi7x2daIFO48HJx+03SrYgsfRpxAiYsPJdl0aN2FS9W7P+M7B9XzkuTs7B/LkYTdtxvh4nsYiC5ud0iob1ESqLjY2YH7CWqI0I58Zu1LXtoDSIJqlGzLkrq3Rk0WruXQ1k/J1bcBvbPBM6WL9ijnvz95i4R8Q5O79WXMLyrVmj6OQyW3fm+6p3yuUIji6oFAEoqVnCKLBSkiN2NxFW4c3xTlFzc6rhB6M+4GyWUKzt+y0FOY2mgk2tLfr9ob2EPdPxHPwBKiZHcBexB+N8dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EpKou5cwDOTh1CV6vrBvRyhsOwB/BhbSG+katxJuEZM=;
 b=NhG6QFfcRGM8jGbZ8HKwvbXg27szerj3ZBaUwtb4obSCv3EnWjFLg4jcnvrH7czm62gx8GoSH4b0uGXss4lEK4e1pAWoDaa62UkKzKG8krWhu6yg/MFLd7EomTWh4bzDSbgKLV63VQKodkQscuvGf+dKPv1VFZmRlwXOtqfhq5kv3vH72g/WIesoZ+j3HRJcE5djVYbx0HnExfxJ80qfdjveBLkuXn3CvokuGm6L7npzgxzqksn1+mRJK40iWpCUvsoxJSVShteU+Rlf4wz5A2CNb8DeaVLHRCYKv7fPhi3YCxCKt9DD6/Mr1I9fB9MkDb/CXEgoUQ5h53PfchN7uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EpKou5cwDOTh1CV6vrBvRyhsOwB/BhbSG+katxJuEZM=;
 b=VrfR3aMLimKalIOFAVULREtvpnF6oU3gIMYVVyWeXLb6XBug4FbV3vp1a8Qfxu3sIPQJguTfNYo8TvgRz5EAQ7ylMUUU15wJtHtdgKPbvPcU4/2mYbteaOjLcRN01WgCimHm1rH/jGZAjPRsNutful01aBys0tQZDYEOgyK4iel593AbK1EmXfc9i5sUOUjqJmgkmi1ovUFfQORs9nEHBWSgJQEQJQx6eHNFiyP3r0WFUF46TN+M00vbhZKiqH9Cl947eGUdwQ8qhOTe+msHC5iJQ7qWZF/RKCdgt8g0rQhLR67cX+1ob/IUMuwd6TQqTUnrwT5+ZM/DjsrLlF9O/g==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Topic: [PATCH v2] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Index: AQHdjBv/+d9Ht0L5RUGEgWVneG8igg==
Date: Mon, 14 Dec 2026 22:39:37 +0000
Message-ID: <20261214223916.167293-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|GVXPR03MB167732:EE_
x-ms-publictraffictype: Email
client-request-id: cfbcfb8c-deea-4e6e-a3a0-f64621529a67
request-id: 3b93934a-f5ce-437d-c4d1-08df5a33224b
x-ms-office365-filtering-correlation-id: 3b93934a-f5ce-437d-c4d1-08df5a33224b
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|18002099003|261009223027099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|56012099006|11063799006|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 pxu4T/YIZ56hFSmwOGMulyQer751qieNxQSuosD6n8gDUI+l+xDY8GKWCSHbTN8u3uVfO4b/QqtaT+lUOwzqLa2yJIwuMEGEnaruY11natZS4KftjJBrKo5gST1nF4YExdBcCbPKr42hap8UCOm/X9Ny6duRgaR02bCQ4UQb9xzOpgAU4viCy/jDnzrRvQ6efif8mR9gOmhW4uC4PdtyyELFipxiI+kyqMQ8gY0metwZ/8hfZqQXjOZEMVhTj9JpxRPCx/QpGxLksa7DDomomCikAwH3kenImoVNim8iiPDLkCv5JWRSu8YF2UbA+971A+wYU2ixV17ZjVMJrgrmv3jv6nYMi2a7Y7SwpM8HUs6Lebp0AcSq6LcPtR8otSI3JQWiVLlfJHV3mzS2HVZLhyFq0QNPJXtmnlpwZJep54Djx4g+pe2MZwxt582eegusYQrD2oUcM5xsdoQzbTtqKNxWBwJ28KFHmyMnCvFjxjZQbbqIeI93Tr2gTib2N2ufPnTF3h5Dv3uBfQZFzlkuQGStUYzU1ExNPFSFVTsudxlbcxocXHsDPLJ0sNiN4oYwwf1PFQKbSd2ES2Q7rS5mmn5Su6QSHFPccUZK3sXxHB7Zd728PccP9ERk6zJgwQzMRZbtrt8YJvb5Cp59HX/nfmKY+qCRLinzzTVmSELkWlVJebQ4CCV9c20VRHqQkD+dCXn4GGKKxlQgtSxdHhZIlSU7WRBa+5eCIFXgJmGbIA0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(18002099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(261102123227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZTJ4QXZraWpQRExBQzkyZjJoUWIxQzl5cmFtWUZmQ01Bck9pdmhsbkwvRnRw?=
 =?utf-8?B?QkJMNEs4T2tNM1htK1VqdXJuWlY3d2RTYWpFV01rR0I4M2h3RFdnZ2Z2VlpK?=
 =?utf-8?B?UW5mR1pnTmJ4anQxS3RIalBMd0Z5RlQwL1NmR3pWUFRGQ3hNNVR3Z3JMNzVo?=
 =?utf-8?B?Wk5saS9hZzlyVHlaa0hvZUl4eEJlVkRFNFZmZFNKVWtzVDVMU2RZU3RMYWdK?=
 =?utf-8?B?YkNnYUxWM3ROclcrY3VDWS9iNGxGZkdidHI3a3QycWxucFhkN3dKTEc2QVRW?=
 =?utf-8?B?dUQzQTVaNFNJNm9NQWpPOW9lcGJxQm5GdWtBQ2xwYlVIQzZoSjV2YWY5Njl1?=
 =?utf-8?B?dVdUcTNGQkZZUTRlRCtLYTU4U2k5SVdCRCtGRnM1RDZnSUFBaDFER2s3M1dy?=
 =?utf-8?B?Y3FkZ0U0OEhkR1A2K2FHNEpaN2x1REJybzBJUnJneWlmU0s5K0VyWmFVMStR?=
 =?utf-8?B?a2FlL2ErYVBYbVJja2FSVFRZYmtwL3RVNWtQVkRleGtxM0prcWVGZHRtZTRE?=
 =?utf-8?B?S2hHdE5YR1BrU3ZVcmFDV0JQQlBtOWJNRUZWR004R1dNVWthVmFvcThucEtT?=
 =?utf-8?B?UGJnSkQ5RStKbWMxQlhjeHJvWmFScHZ3WmJyNGo4aE1oRUNqWGZ4a2IyZ3RM?=
 =?utf-8?B?UjJLZm42ZEU4Tlc2ZTJDMWdaNGcwUmlxZTlpS3JJVHZNZFJJRHpRai9WUDEr?=
 =?utf-8?B?TUY2azYwVUhpSHkrM09HanA4R1lHZnZjeUhFWWxMekU0c01CQjBoQ001SDdv?=
 =?utf-8?B?eEFETUxvSjhqQmZFaU9LZXdFeDNLYmRqc3hmZUoxT1ZneXF6ODBUb09TeEtL?=
 =?utf-8?B?QzZ2Mm96ZkNMTElHS3h5MGx6UGhpRHVSd3BRbkJ1emZDN0p2MUk3TDhSYzBw?=
 =?utf-8?B?U1FRRVZZOGRMZVRiWmwrR0NoVzRMOS9pU3k4bEtNNStydFMwa1VwRk8xTXpt?=
 =?utf-8?B?cEV2bXl1VGlQenlwTFlXQkJJQzVHcnppeHZicklveVZvU2dDRXl0WEhUNFYr?=
 =?utf-8?B?RGtkTEEvanpFRlIyeG0ydXVSK24wK01KR1R5MDliQnVXWG5sc3RObHFMaFZV?=
 =?utf-8?B?bDAyTlVicys0ZjZHeFRuU2R3cjc0N29NMWw5L0tVeXRSNkNxZ0JsQUdmbkF4?=
 =?utf-8?B?ODgrV2h3RktVNnBMdDhGL3JOVnVSN2x4eGk0bWh4OHp2OFlTcXBNbjgwN203?=
 =?utf-8?B?VzJqamhOczN4bzVhRHFZaUhieWlIUTVyaGQxUnNockZValdBWmNrMk8zMGpx?=
 =?utf-8?B?Z1F6QTVvY095VjA0dDN1a25DK29RdTMzVysrVndSY1ZGTUg0WUlvMVZzM0tk?=
 =?utf-8?B?WDQvZmxBSW5KSVA0NS9zdjRWUWthQ3JWd0pTL0c1SDJ4WUlaWWM2ZlllQ3B6?=
 =?utf-8?B?TkJCUFNEWlJPUFBjR3hqbHBCZW5JZG4rMGV4UlRNSXB3T3lzelBjT25hWlhP?=
 =?utf-8?B?RXV1NTd5b2Z4djlLcmFKemZUYkZQM0pndnhYTkl3Qm5pM1ByVnV1elBEVjEx?=
 =?utf-8?B?QjJlMExMY3ZFU1ZxQ1dnVmkwK2pNNEJqM1JMUDZUMmpBRElLODFWY2xPazlj?=
 =?utf-8?B?MnV0dmt6R2Jjb0JPb294YUMrdG1vZDBURGl0dW00KzhHUFlYaGxMRE1NK00x?=
 =?utf-8?B?bkhsV3lSWVRqKzZVb1czYndocVJMWXExMmVZUmpNdTgyZStPL1pEYnNDelBz?=
 =?utf-8?B?N1A1algycGZKOFBYR1lSeVNDZGJQTWNXNHNkTlBzbVRlRnVaRFNOelByd09i?=
 =?utf-8?B?SGpYQVNwdVJqbGF6aDEwTnc3UzducFRmWnRRTVRMQkZ3bk8xOFY5Vm9LcGZw?=
 =?utf-8?B?Wm0wYzJwdmJUdXJvNFlUVXE4SmhscUU4Ym1jYTdsbUxwdVk2bE1CWm9sWkha?=
 =?utf-8?B?aDV3WDc1aUVTRTY5bkZVMjFnMmZqQkNGSTF2VlV5a2xwMkN6eGZmTFhWWmJM?=
 =?utf-8?B?TERBUGhIOFNZSHNRVnNqWnFPL3d4Z0hlRG5OY1FmUG90cWRjN2M3QnBGUW1D?=
 =?utf-8?B?VEZqYVlOS3lyd2RpaU51c0JTb3A1UWtteS9ScTVjMDBmQlFUVmVEcmhVelcy?=
 =?utf-8?B?QTZZUmJmNnNGRVhLMWVVTy9vLzVzVmpBS3RibTRlQXFQaXluMjdKWHYybU9i?=
 =?utf-8?B?WlUrT2lEMk5mOXU4bkw3V0NYZ21oUUhpWXhJako0clppU3RxMW0rcTdNTjlP?=
 =?utf-8?B?SU82eGVxTHBFNkNpWE0rY2QvaEFDQmNmL0tsbU5GTjNzcUkybmZwYklEYWR4?=
 =?utf-8?B?VGh4NGxtMjZiQTBDdTVLcFRpbjNaUVFVbjVjSjlSMk10ZUV5QWFhaXluZHhS?=
 =?utf-8?Q?u5H8III3me/JqgRZTq?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b93934a-f5ce-437d-c4d1-08df5a33224b
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:39:37.4601
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LVr+L30U4iciUURLInVPssZjyCxWQipmWndjpEVNPMF1EW6o4GXypcYXtnQSQKL5o7SFZNbXD0p2hiKC/x8cuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR03MB167732
X-purgate-ID: tlsNG-c1860d/1797287980-D795A87B-8B267770/0/0
X-purgate-type: clean
X-purgate-size: 2620
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TUFQRCBhbGxvY2F0ZXMgemVyb2VkIHBlbmRpbmdfaXJxIHN0b3JhZ2UgZm9yIGV2ZXJ5IGV2ZW50
IG9mIGEgZGV2aWNlLA0KbGVhdmluZyB0aGUgaW5mbGlnaHQgYW5kIGxyX3F1ZXVlIGxpc3QgaGVh
ZHMgYXMgTlVMTCBwb2ludGVycyB1bnRpbA0KTUFQVEkgb3IgTUFQSSBpbml0aWFsaXplcyB0aGUg
c2xvdCBhbmQgYXNzaWducyBhbiBMUEkuIElmIGNvbGxlY3Rpb24gMA0KaXMgbWFwcGVkLCBhIENM
RUFSIGZvciBhbiB1bmJvdW5kIGV2ZW50IHBhc3NlcyByZWFkX2l0dGUoKSB3aXRoDQpJTlZBTElE
X0xQSSAoMCkgYW5kIGRlcmVmZXJlbmNlcyBOVUxMIGluIHZnaWNfcmVtb3ZlX2lycV9mcm9tX3F1
ZXVlcygpDQoodmlhIGxpc3RfZGVsX2luaXQoKSksIGNyYXNoaW5nIHRoZSBoeXBlcnZpc29yLg0K
DQpDaGVjayB0aGF0IHRoZSB0YWJsZSBlbnRyeSBjb250YWlucyBhbiBMUEkgYW5kIHRoYXQgdGhl
IHNsb3QgYmVsb25ncyB0bw0KdGhhdCBzYW1lIExQSSBiZWZvcmUgYWNjZXNzaW5nIGl0cyBxdWV1
ZSBzdGF0ZS4gVGhpcyBhbHNvIGNvdmVycyBhIHNsb3QNCnRoYXQgaGFzIGJlZW4gcmVzZXQgYnkg
RElTQ0FSRC4gQXJtIElISSAwMDY5SC5iIHNlY3Rpb24gNS4zLjMgc3BlY2lmaWVzDQphIGNvbW1h
bmQgZXJyb3IgZm9yIGFuIHVubWFwcGVkIGV2ZW50Lg0KDQpGaXhlczogNzBhN2ZlM2E1NWRhICgi
QVJNOiB2SVRTOiBoYW5kbGUgQ0xFQVIgY29tbWFuZCIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEg
S3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0tLQ0KQ2hhbmdlcyBpbiB2MjoNCi0gU3Bs
aXQgdGhlICFpc19scGkodmxwaSkgY2hlY2sgZnJvbSByZWFkX2l0dGUoKSBpbnRvIGEgc2VwYXJh
dGUNCiAgc3RhdGVtZW50IHdpdGggZ290byBvdXRfdW5sb2NrIChWb2xvZHlteXIgQmFiY2h1ayku
DQotIFJld29yZCB0aGUgY29tbWVudCBhYm92ZSB0aGUgcGVuZGluZ19pcnEgYmluZGluZyBjaGVj
aw0KICAoVm9sb2R5bXlyIEJhYmNodWspLg0KLSBEcm9wIHRoZSBBc3Npc3RlZC1ieSB0cmFpbGVy
IGFuZCByZWJhc2Ugb250byBzdGFnaW5nLg0KLS0tDQogeGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRz
LmMgfCA3ICsrKysrLS0NCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAyIGRlbGV0
aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRzLmMgYi94ZW4v
YXJjaC9hcm0vdmdpYy12My1pdHMuYw0KaW5kZXggYjIxMDNkODIwZC4uZGZjMDM5NTE2ZSAxMDA2
NDQNCi0tLSBhL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jDQorKysgYi94ZW4vYXJjaC9hcm0v
dmdpYy12My1pdHMuYw0KQEAgLTM0OSwxMCArMzQ5LDEzIEBAIHN0YXRpYyBpbnQgaXRzX2hhbmRs
ZV9jbGVhcihzdHJ1Y3QgdmlydF9pdHMgKml0cywgdWludDY0X3QgKmNtZHB0cikNCiAgICAgaWYg
KCAhcmVhZF9pdHRlKGl0cywgZGV2aWQsIGV2ZW50aWQsICZ2Y3B1LCAmdmxwaSkgKQ0KICAgICAg
ICAgZ290byBvdXRfdW5sb2NrOw0KIA0KKyAgICBpZiAoICFpc19scGkodmxwaSkgKQ0KKyAgICAg
ICAgZ290byBvdXRfdW5sb2NrOw0KKw0KICAgICBwID0gZ2ljdjNfaXRzX2dldF9ldmVudF9wZW5k
aW5nX2lycShpdHMtPmQsIGl0cy0+ZG9vcmJlbGxfYWRkcmVzcywNCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgZGV2aWQsIGV2ZW50aWQpOw0KLSAgICAvKiBQcm90ZWN0
IGFnYWluc3QgYW4gaW52YWxpZCBMUEkgbnVtYmVyLiAqLw0KLSAgICBpZiAoIHVubGlrZWx5KCFw
KSApDQorICAgIC8qIFRoZSBldmVudCBzbG90IG11c3QgYmUgYm91bmQgdG8gdGhpcyBMUEkuICov
DQorICAgIGlmICggIXAgfHwgcC0+aXJxICE9IHZscGkgKQ0KICAgICAgICAgZ290byBvdXRfdW5s
b2NrOw0KIA0KICAgICAvKg0KLS0gDQoyLjUzLjANCg==

