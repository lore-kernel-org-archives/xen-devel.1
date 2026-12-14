Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000BE606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=nvIKyzKU
Received: from list by lists.xenproject.org with outflank-mailman.1530983.1713555 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFSS-0002Nc-Vz; Mon, 14 Dec 2026 23:27:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530983.1713555; Mon, 14 Dec 2026 23:27:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFSS-0002NV-RR; Mon, 14 Dec 2026 23:27:52 +0000
Received: by outflank-mailman (input) for mailman id 1530983;
 Mon, 14 Dec 2026 23:27:51 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xdFSR-0002Mw-By
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:27:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdFSQ-00EI4v-Dh
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:27:50 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b207ae2-8faa-0a2a0a5109dd-0a2a45089a92-38
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:27:50 +0100
Received: from [40.107.162.143]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b207b76-f659-0a2a45080019-286ba28fce79-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:27:50 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by AMDPR03MB911376.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 23:27:48 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 23:27:48 +0000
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
 b=oOJqdMnCdan/40fuFeQ4TNPXP6fPsHGXOzGWwVVW8Gu/NvI0KklvAuS5zfrCIEzfOg2FZPQNuziBi0WTbgAoX/f6tfsYYuGMiIDYcxg8dLE0LoedG+i2vGOYVmuXUliffcLmmYCjaJjHl7oLXEp/1iCl90Vr2+XpAqGwMP/drwxelITx30EpJrs+iaPAMj9nbFr98TtCgzl0JqCJyafBPkxaaYmdp5pljq4bC1rW2ogyDgVnsbn6EnkWfERpetiVrtuD6DftBF0Je3cYY2b5BHH3svTGH5eIdI+gwW/Et82LAnq7eutiqZh7i3nLANQ1WKG0k90QGz5+5D8gxl6HOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WZydq0x1f0qyxy6uK7uoV4qGECc6J5Je/7yEdADRpl0=;
 b=BzsLD9V5k5falxMIGLdqdG3Hz0ZBdUH+huwfNJ6XNW51NBRK20DNvW6Y5BnWFOnx9OJ9bvYlGTV33l5oJptA62iNYfdbH7fCDRUbz2pl31YuYuAH5aHVKfdxIqg6aqG8BXbUwMrf4R/yVJ3ZgsdyiZFULb2vP7nPQOmMPFYQFvZ+bh0dgwZKda/V839qA/7ac76j8BRMhrHG2U3Lh5nwyhAFneLytvXENzEgwBv5hpUajN/+koYB49y0TkGM5CgJ3+6IiEzjgf9FzOGIDWWo2ghSbK81NkDw5rCBBPKqqrTpzX/Y49PKUH5lXq8K+r/BDwIk2sD7/dZ3VbreDzydWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WZydq0x1f0qyxy6uK7uoV4qGECc6J5Je/7yEdADRpl0=;
 b=nvIKyzKUKGEWFxaxAyNA3VUoQ+PziNtObxRRYaaGBl6qWO94/OYox2VaflHPNy7ufonwbuuLjw6OV1rcp9e5TNqKis4l4XcnKJ+6Cw8w5+GwIzbUolLUEjsgAdG1IrIoRyz5GJQnMJvily+nlybYmx8yUFzTdpcc2Iih5RFKpmkaK9LwZUJJ3Dj/yqqeEMGDTAeZF1LtvkjYF4srl+SgH8O42nHlvGd3hxezvvvw3+WWD2rxHRJ3LojIJCCQvIyxB+yXcb/LZQjLFed3ZkSmeFdEhuMnQ/Qb8xHd45yZbf1voS4oaTJ1Eu6Lcoco5cUTI7gG1ey33BJWjMmTsIjJqg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2] xen/arm: vITS: keep a partially initialized virtual ITS on
 the cleanup list
Thread-Topic: [PATCH v2] xen/arm: vITS: keep a partially initialized virtual
 ITS on the cleanup list
Thread-Index: AQHdjCK7B24vhHsv/USmk1X+7pHLKA==
Date: Mon, 14 Dec 2026 23:27:48 +0000
Message-ID: <20261214232739.194687-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|AMDPR03MB911376:EE_
x-ms-publictraffictype: Email
client-request-id: 4aa95925-efd6-4a49-989d-b6532421d6f4
request-id: e1c83394-9a5f-490d-3c5c-08df5a39dd8f
x-ms-office365-filtering-correlation-id: e1c83394-9a5f-490d-3c5c-08df5a39dd8f
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|6133799003|261009223027099003|38070700021|18002099003|56012099006|261021121427099003|261026140227099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 N59W9z/F2TWHi203HHZS5l0cRdKjyw3xmYr76WInba753wFCh19pd+PusWvv9Az52RHKWrlnLxvkUz/ilIFmIWWgtDNrzahbUrpL1TsLRTRBuItxqkH9rQmN3e1UIgKAbQXy5cyfi+b0XhIHfbMNY5BGR/rokuq1HKY45uUpk9hYni3BFRxISiUreqOUSUw26oizmuLrO/rAQda6w/vEOW7V7+DVB9dgMyf5ImYzME2mHjrk0JCsr2nGzlSM+uzy3o7R8Z5p4gyIb6rdhiz3ZZLWli+SGssFmRgX3no/QRVJITYHDVI7T1jhNKtd02a1LQ6C+5p+NIirqR2CBZ9yO6ZExfbahEBQjFNmv3AwfiGOgey/NIjMWYpETLgrnDiHq3XhbZXhO333EfUUd9RBEPflSl585bq3P7+EAaOKb8k9IVdPUDelzxS1JCvzWrHiCBJmLJN4mhlgFpyEaurfoJvPUf6CMxPMWrQ3Pi1+wLnE7wBqIT9C3gPwm5A1T/6vXc6YzPQzwgcz98b3Syl7e//IMwHr93YUsWamteInwUKnK0pZDCnmgqyza2q9+Jcr05Uqd7AeccFd+G8LvucC8y7ARPZHIm5hQp984ZAMjfMPAk41w8RHWlH+dvITQCM90apI9pk5GBj2qNGzeap2yTIeoroyHPy7+07+78pjD4+erLIPSBNLC9S8qVp8FqHAIM+l1uVBDDFF1kigxPqnYwXLpiLXoOtSfIJruPJNeH8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(38070700021)(18002099003)(56012099006)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OXBxcnRjSDBQWkliV25kT3EyeHpPTEZVWi9aNjlXVkxVNXowU1VtS0Jvb3lQ?=
 =?utf-8?B?MlJMc1NSNVdYOXB0VnlXYUkwT1VqNGJzMHJCK3U1Q2xydzFxYWpUM1hiVGl3?=
 =?utf-8?B?NU1HYkpNSjZhekQraXUvTDdnQkI1WFFSK0NJeG1wT1U3L1ZMWTlDLzNUNWk0?=
 =?utf-8?B?QTFVbUtiK09aNGVORGM4OVplajJhWEtNOTk2NzhwSSsxMkcvcEZYcXp4NzdI?=
 =?utf-8?B?V1RvTTBlN0xtRTV4MmVPek9oVm56S1g0VXJiM0x3NU4wMlFsV0ZmQkhzNFBX?=
 =?utf-8?B?aWM3U2lYRVRDQnNnOXd6NFpCeklqWlRKUGNIaVVlQnczMWZzSDZKSU1HaDdH?=
 =?utf-8?B?bDFDUTR1TThUckpzVHF1N2ZrdUpkaGlHdkRsNXJ4SkpXZXRsS0JRT3ZxRCt5?=
 =?utf-8?B?V1dMNm1UWXNqMEl0ZGY3ZlYvQWpDVkIvbGhzZjd0ZGZWRW55RVNLOVFVdWxK?=
 =?utf-8?B?WHlZN2ZHMkhYT3hDNXA5NzBjKysydHVhamNyc3FXK3F5WEZZelRObzBuL1R2?=
 =?utf-8?B?MUN3WWNKM1JQaDJ4aU91Wmg0K3JSclFtWVAzZm5YQUZURWNPTm4xQkdPUVYz?=
 =?utf-8?B?V0p2NjZLU0tpQ0E1Q05HSHdnVHlmS05QMlBqMUNKKy84UDkzY0w3M2FzcHFp?=
 =?utf-8?B?RWNvb0NNTzlDcmNrMDRnVmJiZXFpQTRkbDNYanBKc3R5SlB5dHZxdFRtaXd6?=
 =?utf-8?B?K3ZoVFJ2N0V3YVhHUm1Td0trMmRwQW90V3A2TmNaVlNGbUZtOUlEOWh4a0wz?=
 =?utf-8?B?U053akNjakhva0wzeDZIZkh3YUI2eWJKc0x1dUhXTHNPTTVWVi9VWEZ4MEpp?=
 =?utf-8?B?cXY3Nm01a2ovSk15SHJwSUlYVGx2NThuengvQWtKcnBSeEVsMWNOT251UUZn?=
 =?utf-8?B?V25uQXBXcWdFZkpXUWh6N1RyRUVKQmhKRDdDVFduY0xick5JUlg2THVVb1l4?=
 =?utf-8?B?a0xPdzJRaytXV0NrUURudERwMWswYm1WUG5XN3JNbHlqYzNwMmtOclRNQmxG?=
 =?utf-8?B?SEluK2h4aWpaT3VjK1F0eTRxT2lvRDduQytOMXNlM2RBSmROVGhZbHNLRU54?=
 =?utf-8?B?Mm5sRllCNndPVGJLcWF5Z2xiYUtOK2hybzRUcGNNb1lvendDbHN2enpOaFRv?=
 =?utf-8?B?VEVBU04rcno5OUhvVWRGeTViaGU2NTQ0dDJLUTNWMjdCWitBL2NGelVlUUZ2?=
 =?utf-8?B?TzJMQk5tNjlhOEp6dmVZbmpYZkpUV3Z3eFIvMUlmMWRGMHBiNVFqSDF2dnRj?=
 =?utf-8?B?eGV4SERMQlljM2oxR1RWWFVEOE4rdVJTL09OTlJrQmI0b2pyeXlmODc5QVBv?=
 =?utf-8?B?MjQ0QWNEZ09ZaCszaWM2emdNcEtRRWZiSVNHRDI2S2x2Yk1tU0M2U1RGN3Bt?=
 =?utf-8?B?VnJrbGNQVHhGNS9zcXFIdVVnZ05zSTVRazlCZGxkbmEwZFZIQjI1bTRDRW1M?=
 =?utf-8?B?VWpyb1QxZWFteXJ0aUM3OVJhMXExbzF1K1RpcDJGV3ZacTNwdkVRNnZoMWxa?=
 =?utf-8?B?SXFjZ254ZzNtRFNaeWNvVDhrbWNNazMyYnlHMGh0V3E1YkMxY041cHZiaE9Q?=
 =?utf-8?B?bjFzL2p6cm9DYmpjcEwxVXNyVnFMb3gwdmZaelJvMHVJblc4czczTE9zQk96?=
 =?utf-8?B?ckNqRURORXB0UUJqZWg1SEdyWEtkVHRmclJoN1g2RHNpWW1oenpRYldWTjF1?=
 =?utf-8?B?aE9hZGZmNFkzVW10MWo5OWdtN05Wb0ZtSktBTGJxNTFqM1JSQUNXd3FoK1h4?=
 =?utf-8?B?UnM2TFNuVk1hdTJIeGV4TXljQVNqckNZUzd5eDZuU0ZpN2htMmp3RHNsQ0tq?=
 =?utf-8?B?bE9XcVpzRVlyNzJITmwzbE9KMW9OL3hOd1c3TVp2a2hyNXdUYkFNMUhoRm8y?=
 =?utf-8?B?bHdkVndwOFhvaUJJLzFCZ3ByaHdRRUg3UzFJZk1uKzdibTRCNmJYeFRCSkVW?=
 =?utf-8?B?aDdFREJTTXpWekpNTUJ1ZjNuRTJ2MUZsMjFuU0JVWTlWdlFYeWpFSGRsbmFm?=
 =?utf-8?B?UW53UVREL0R1eWxrTDRjK3JxMWt3T1VHREhNSmNlQjJkZVJUUDduZXBzNzZW?=
 =?utf-8?B?NlA2TkxxMTN2bTNuMjN3ZGdwL0hYSTZXakNveG9CVFEwOFVkM1FRYmlIaUI5?=
 =?utf-8?B?VTNlRVpVaDVCVTVGb29ibTVEMk1pcUxRRTBTam0vLzh3SFozSDZxZTNhanky?=
 =?utf-8?B?a01IVklOWEN2ZDhFTFkzcVh1UEFMQ2UrVmFVMnNOb01vMm52TjZHbVpXMUlp?=
 =?utf-8?B?ZnBsYWdxamhSZ29rMCtiTGxmT21NS0JTTnRsbngxZGhSY0dQWDlrS0k2eEFy?=
 =?utf-8?B?Sy8xZ0JEejV3WTRmdzBXNmlxQjM4MmUxQzlTdmYxbTd6NHJzRC9ZZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1c83394-9a5f-490d-3c5c-08df5a39dd8f
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 23:27:48.6513
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kJnyJEsQD3QG3zDIRXNbCBptigl1rdHBf6TWLMD87LUDnZubdXqA0mwB7ccVRGswqxw1JlwqlfcN5S6lINwIXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR03MB911376
X-purgate-ID: tlsNG-c1860d/1797290870-D674387B-5C65E53F/0/0
X-purgate-type: clean
X-purgate-size: 2726
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SW4gdmdpY192M19pdHNfaW5pdF92aXJ0dWFsKCksIGRvbWFpbiBjcmVhdGlvbiBjYW4gZmFpbCB3
aGlsZSBtYXBwaW5nDQp0aGUgSVRTIGRvb3JiZWxsIG9yIGZsdXNoaW5nIHRoZSBJT1RMQi4gQmVj
YXVzZSB0aGUgdmlydHVhbCBJVFMgaXMNCm9ubHkgYWRkZWQgdG8gZC0+YXJjaC52Z2ljLnZpdHNf
bGlzdCBhdCB0aGUgZW5kIG9mIHRoZSBmdW5jdGlvbiwNCnZnaWNfdjNfaXRzX2ZyZWVfZG9tYWlu
KCkgbmV2ZXIgZnJlZXMgc3RydWN0IHZpcnRfaXRzIG9uIHRoYXQgZXJyb3INCnBhdGgsIGxlYWtp
bmcgaXQuDQoNCkFkZCB0aGUgdmlydHVhbCBJVFMgdG8gZC0+YXJjaC52Z2ljLnZpdHNfbGlzdCBi
ZWZvcmUgdGhlIElPTU1VDQpkb29yYmVsbCBzZXR1cCBzbyBkb21haW4gY2xlYW51cCBhbHdheXMg
ZnJlZXMgaXQuIEFsc28gZGVmZXINCnJlZ2lzdGVyaW5nIHRoZSBNTUlPIGhhbmRsZXIgdW50aWwg
dGhlIHNldHVwIHN1Y2NlZWRzIHNvIGl0IGlzIG9ubHkNCmV4cG9zZWQgb25jZSBpbml0aWFsaXph
dGlvbiBjb21wbGV0ZXMuDQoNCkZpeGVzOiBmOWY2YjIyYWJmMWQgKCJ4ZW4vYXJtOiBNYXAgSVRT
IGRvb3JiZWxsIHJlZ2lzdGVyIHRvIElPTU1VIHBhZ2UgdGFibGVzIikNClNpZ25lZC1vZmYtYnk6
IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KUmV2aWV3ZWQtYnk6IEp1bGll
biBHcmFsbCA8anVsaWVuQHhlbi5vcmc+DQotLS0NCkNoYW5nZXMgaW4gdjI6DQotIFJld29yZCB0
aGUgY29tbWl0IG1lc3NhZ2UgdG8gc2VwYXJhdGUgdGhlIHN0cnVjdCB2aXJ0X2l0cyBsZWFrIGZy
b20NCiAgZGVmZXJyaW5nIE1NSU8gaGFuZGxlciByZWdpc3RyYXRpb24gKEp1bGllbiBHcmFsbCku
DQotIEFkZCBSZXZpZXdlZC1ieSBmcm9tIEp1bGllbiBHcmFsbC4NCi0tLQ0KIHhlbi9hcmNoL2Fy
bS92Z2ljLXYzLWl0cy5jIHwgNiArKystLS0NCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25z
KCspLCAzIGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3ZnaWMtdjMt
aXRzLmMgYi94ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYw0KaW5kZXggYjIxMDNkODIwZC4uYWVj
NjY0ZDI0NCAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jDQorKysgYi94
ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYw0KQEAgLTE0ODEsNyArMTQ4MSw4IEBAIHN0YXRpYyBp
bnQgdmdpY192M19pdHNfaW5pdF92aXJ0dWFsKHN0cnVjdCBkb21haW4gKmQsIHBhZGRyX3QgZ3Vl
c3RfYWRkciwNCiAgICAgc3Bpbl9sb2NrX2luaXQoJml0cy0+dmNtZF9sb2NrKTsNCiAgICAgc3Bp
bl9sb2NrX2luaXQoJml0cy0+aXRzX2xvY2spOw0KIA0KLSAgICByZWdpc3Rlcl9tbWlvX2hhbmRs
ZXIoZCwgJnZnaWNfaXRzX21taW9faGFuZGxlciwgZ3Vlc3RfYWRkciwgU1pfNjRLLCBpdHMpOw0K
KyAgICAvKiBEb21haW4gY2xlYW51cCBhbHNvIG93bnMgdGhpcyBJVFMgaWYgZG9vcmJlbGwgc2V0
dXAgZmFpbHMuICovDQorICAgIGxpc3RfYWRkX3RhaWwoJml0cy0+dml0c19saXN0LCAmZC0+YXJj
aC52Z2ljLnZpdHNfbGlzdCk7DQogDQogICAgIGlmICggaXNfaW9tbXVfZW5hYmxlZChpdHMtPmQp
ICkNCiAgICAgew0KQEAgLTE1MDMsOCArMTUwNCw3IEBAIHN0YXRpYyBpbnQgdmdpY192M19pdHNf
aW5pdF92aXJ0dWFsKHN0cnVjdCBkb21haW4gKmQsIHBhZGRyX3QgZ3Vlc3RfYWRkciwNCiAgICAg
ICAgICAgICByZXR1cm4gcmV0Ow0KICAgICB9DQogDQotICAgIC8qIFJlZ2lzdGVyIHRoZSB2aXJ0
dWFsIElUUyB0byBiZSBhYmxlIHRvIGNsZWFuIGl0IHVwIGxhdGVyLiAqLw0KLSAgICBsaXN0X2Fk
ZF90YWlsKCZpdHMtPnZpdHNfbGlzdCwgJmQtPmFyY2gudmdpYy52aXRzX2xpc3QpOw0KKyAgICBy
ZWdpc3Rlcl9tbWlvX2hhbmRsZXIoZCwgJnZnaWNfaXRzX21taW9faGFuZGxlciwgZ3Vlc3RfYWRk
ciwgU1pfNjRLLCBpdHMpOw0KIA0KICAgICByZXR1cm4gMDsNCiB9DQotLSANCjIuNTMuMA0K

