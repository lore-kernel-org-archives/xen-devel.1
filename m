Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448F0606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=XgqhdG4G
Received: from list by lists.xenproject.org with outflank-mailman.1541105.1718421 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehSf-0002Bq-Pj; Fri, 18 Dec 2026 23:34:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541105.1718421; Fri, 18 Dec 2026 23:34:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehSf-0002Bg-My; Fri, 18 Dec 2026 23:34:05 +0000
Received: by outflank-mailman (input) for mailman id 1541105;
 Fri, 18 Dec 2026 23:34:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xehSe-0002Al-4v
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:34:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehSd-005rAx-I1
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:34:03 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25c2a3-bab6-0a2a0a5309dd-0a2a450887ac-48
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:34:03 +0100
Received: from [40.107.159.73]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25c2eb-f659-0a2a45080019-286b9f4948bf-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:34:03 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by GV1PR03MB713320.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 23:33:57 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 23:33:57 +0000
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
 b=K11GyNu0L3AP5Nplf362pVw7Ffbc3feOjRSU5G7MmXB8CM395v/0ymVporNXqdRAn6Fa90dRhe5v6+TYaWPMYOTkatko3/rowE6oKLeltGy/vTBGrkQPfGjq72E+exkWvl8pcVNhuNhurd5aG4Se9YmxMtcA4Tg5uLFqvoMUqySiSRu9XI5SW0MEoEqF1weLpS+uNe/+fX/9dQFqmKoCfclU3fZuDX5NeYqG6U3HxRYtNTdTEVK5qpwet8aphiD64hrAZlYm/cPItYwUf9wGp5tvduH83pppZ8bAPyZ5utEGFYlptpyGTOJSi04TzZ3Fe7zCRSxnxVK8yG0tlt6sVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yqDV8gt06Yr8xSJhrCDNBYMQIXc8epRVy13a3StzR1s=;
 b=w1Rp7yN0tKWN+rypwF++s9y7y+PV/233sdM6OXH6q9ykknMIWQzyjb6mOHu7gkxy645XbUzkMM+ikvF/ugzHeUEMxoW2dQUbg1q+Vp7kEV7gNsIKIyR1o2z8ZqrozSlOwhJlhyMAGYLJxqBwrxuAkaPafd0+0FEIvkwOHCIPJeUPBs6zulCy7U9sUYAjs1nA7Y+ggqxyw1N9+YVxN7zpEjz8KZe6QWb07ObG6fKowdRyOXvSB3nNNR56ocfDlulNvzoQDVzF/8XAk52yDAu4reB6T4L+IDg7KY98bhaWKagl6XXsLNIT7+4ycHmFybXE9eJCA2sGL4A3F8Jot1gJ7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yqDV8gt06Yr8xSJhrCDNBYMQIXc8epRVy13a3StzR1s=;
 b=XgqhdG4GDvVdJqyF16jVDv97ewKAJxaROoLKf7NRYDXUasQvi/DmW+79KdrJAzna9wyGVoEDvFrEk+ou+93nWts5ZtjC47Y12lBh/PY1QiQAxFafp2woWI41xRMqrNfGV9d0WzNYSUpVIH4VEOpV29ByhuhsMBL4c3YlOMFRVQluG8KvOSfCUPvDWfi6CpB7jXZc3jhB/1zRNhdKUdzU/Z42vV8MOjzXuIweE9Y2VdZTFBI0ntEWvhSDYnR5ejw5U+djq2uzuq646dkalgvoub74kYkcTwETytJ8xRt00mjFGJzZ7gqSyHR8NS6yDynE2J/ca9rV87bt/YOU1d5bbA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2 2/2] xen/arm: gic-v3: read the 64-bit DT redistributor
 stride
Thread-Topic: [PATCH v2 2/2] xen/arm: gic-v3: read the 64-bit DT redistributor
 stride
Thread-Index: AQHdj0hAEAAom+yADkyqMYJ8EqsTTQ==
Date: Fri, 18 Dec 2026 23:33:56 +0000
Message-ID: <20261218233308.336960-3-mykola_kvach@epam.com>
References: <20261218233308.336960-1-mykola_kvach@epam.com>
In-Reply-To: <20261218233308.336960-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|GV1PR03MB713320:EE_
x-ms-publictraffictype: Email
client-request-id: 1a9ca2f7-f5b9-4498-b4ab-4b49689f362c
request-id: 70f07165-c4bc-4eed-1f5e-08df5d5f62dd
x-ms-office365-filtering-correlation-id: 70f07165-c4bc-4eed-1f5e-08df5d5f62dd
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|38070700021|261021123027099003|10067099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261021135927099003|261026140227099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 vZOsnqu70KOy/o3HX4IgCRgSgRxrWPUvtJVvERquyrEml/bb3JHtVVWw0AJA4g0wh7AUgLk8h0yhpYUjcq94dS0xORh0yetpAwr9+bEl7Ng/TD0iPh6u2xKECwyIwNHNvWJkiIQsyp2XxlFT/XqtwyXUDuU6guascGzAevyH2/WIoEL2E6FVkm5FZHeHTXaqEejftxVxBG6gfb9YnIxJ9i9M5KPNVojY4VHHxvssHsQmO+RQx95AJ8Jqu7TTyuRsiXoTi7YfGS14nx8sAy8GIE1aId3sXQB2Jsl/V6lpBEVAe3sYbgj7qZl77wdcwzxVDhLo+9hv1AgSP65GUh/6+KsZwArQ0E/0hyUwa2VMIe8XcaajarVQ2kQuGzp9vfdMF10SM2BzZpmBWtlXMgvM/3U6FQaaaX9w09xTrYjIslcg8zv5ZGJ6iRVKiZPggZpfXlB05nUA+sE1F9orwsZOdWza2Kb0IyooAMYqpYG+hM7Tl5NcYVOnpsqBTVRwDd30yht9Jfk4jrWJQ4B3b2YBo8ja6miCOnkfhZrIA/70mAGFK4vP7lM4+m5/ziiU/dDoM+JMDFQxbkKAGFoXrk6YcCfMUnRJ7I9Tx/DAy72PjJs8KD+d7UM47d5ugjNREOMpZU72M1DHbZ8TqOFJtho7aY693YY3tMXHxlcdcTsht6fz4ShidH6YUdwnY657Amob
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(261021123027099003)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021135927099003)(261026140227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?R3M3VzVnd0k4VWtLZHp4TzBkdkdWTFRadW1VRDdGNWJEQzYxV2ZLZlFDTXFr?=
 =?utf-8?B?TmxyVnkzTS93RjZTY0o5Q21ycTduUDJpOTJTL0J1V2JiTnNRblNLWXNFeVFH?=
 =?utf-8?B?cmhzYVV0VXIrVG1mSmR2dkh4dDJabCtOdXE3R0dMKzFIbktxb3dmeFRvTzZ3?=
 =?utf-8?B?TUtLNUEvY0wzQUFlQk8rd2FGNVltVlcrUEJKZ3FRNVpTbkVUTUIveDJaMDlL?=
 =?utf-8?B?UjZBbTcrak1jM0hheVJUQnRERmMwT3hCTGtMTTBYZmY4K2VNdXo5ellkQ21x?=
 =?utf-8?B?ck1QeGN1Q2NlL2xYQmpUdUNLWHA1b2NLbmhySlBPRzNTSjNac1R2eXVoZnd6?=
 =?utf-8?B?UnE1TFNZQ2NwU21ob2NsWGFPamhrbnRHVUpGOEQyWWowMVRZeXJtNkZxdEJi?=
 =?utf-8?B?Y0hSbklBbmdXR2M0ZTNqWVNEZmRmbHRRbnlYQmdLRnA5TUNiNmVyMzFmR0N5?=
 =?utf-8?B?bGhrTi9aVEpha1J5OTlUVVNhdWpQWnY2dE5CUVc0UC9GcGhmeVdiN1FiQVlG?=
 =?utf-8?B?c0Rrc1pvbXh2cllkK1J1bU1TWGx3V0NtVlBwc2FPVmtZeUl1aG1sQXVPZWpT?=
 =?utf-8?B?UEdVT2o4SmVTbm5hb0lUNUhtMlZmR3NscjdwZWhkQ25RT2t3VmlwbGNGeldL?=
 =?utf-8?B?NnZoZWc3Y0I3cDlXZE9HbjhlVEltZ0hRK2RDeEZpaTAzUzJlSkgyaHFQY3I1?=
 =?utf-8?B?RG9UUXBXNEY0S1JITWpoZERIY05pUHI3YkR5L3FuL1c3bkNiV3lOdURLaFB0?=
 =?utf-8?B?YVhCNXhFRzdMb2k5Vzg3V0c4L2d3bkNjTzdBenNuWHltYzBRaHFpdXlPMlNU?=
 =?utf-8?B?bFlad3J5Rkdrcm5oaUFVNU5iWnYyeHdMaGpmSGlUTU1zVHVsK3BmMVM2T2h3?=
 =?utf-8?B?K1hacFR5dDZoWkE2OXltYk1oMUppUytNMGszb29jcmRjS3FhQTJLa1pqNmZx?=
 =?utf-8?B?NHcvUjZvdlcxcHgxZGFJMXh0Wk9IL0NFZjRQeXgxTzNEVTRuVnpjNEZwNXlt?=
 =?utf-8?B?OWNUNnp6ekZZQkNuL09MUDc5WEc3N3ZTV2t6cUovYjRnZXZIUURuOVVyNUln?=
 =?utf-8?B?WGlyTmMyZzNyUm4zeEgzVmtTL3haeUxaWHFhVXhVcXJqZkxpbk5aR1dIc3Yv?=
 =?utf-8?B?QVdMUERac3A2b3YvY2d1bDRqZFE3eXRNTjg0Ujc1aGlrblJUbXZEZVF6V3VC?=
 =?utf-8?B?RmMxQnJrcVFyZytxMGU2V1lwanZuTnlza28vZmg4aXphZDBkeDZjRWR0ZFhk?=
 =?utf-8?B?aUROeWRWdjNkb09QNFV0Q3NzemVlRzZDSXBENmE2b3RxQWxPL2IwOGRnQUpn?=
 =?utf-8?B?ZkxKZGFvcVBja29SSkNNSi8vaG9kTkEzM2NaeTkzMFM3cDd0MEFYcVhNQll4?=
 =?utf-8?B?MDluTUNrS0hKWE55R3QzNUR2UUgxS1dGZzR5SWhaMWthSEhKeERIZzBkaVBt?=
 =?utf-8?B?UDlOMlZEVGgrMTBBR3EvMC9kbTdrK3UrbHltczVVaTFKTjQrMmhQaVpDWTNB?=
 =?utf-8?B?L2RybzRtSlBjY0tlZnhnWnNSUWQwN2ErenZSTjY4Qyt0UitENlNEN0VhWFlH?=
 =?utf-8?B?bjJkczZjTEhRSEN4QlUyeU0xU01CRVluZk5RaG9qb1hQUVhUQWFITXo1ZXlk?=
 =?utf-8?B?VlY3dlBmKzlyTXZtdmljMW53U1VTclU3WUhyUksrMitXVXVWNldCMHRIdndP?=
 =?utf-8?B?clVZeDdTTkZxalpNUXdRV0c0QlV2elQ2MFR5RW1uNFY1TnlsN1g0ZXZRbXVP?=
 =?utf-8?B?aDJXNklkQ3l6Sm9IUzlrMzI3d2V6cTYrV3lSQVFwdHZVRnJRdkNINVBDR1JG?=
 =?utf-8?B?cmxodDNIZmxJeXN0bWpRSjd3ZldSQmczbDRyeWhhZG1CWWtKMms2aHlGTUNa?=
 =?utf-8?B?Rlc4dXlkQVF6b0QrcWhuUmZ0c3Frb0piZnVtRjc1NWV4TWMxci91YlhJWnBR?=
 =?utf-8?B?R1FSOTVML2grWWNwbmNRazFIcHY0b1hZandZZnRtR2FQTTRBdks5TnJ2TDU1?=
 =?utf-8?B?MG5zaGwxazA0WFRWb3h0RzVaNmg5UDlqS2VJRmdUOWwvTUFCWUdFay85VGVL?=
 =?utf-8?B?aHk4d3EzSURzUE1pZmhNb2pCUmRTbjh1VytBMTVmZUsyOU5BNzNrTlNwOUJt?=
 =?utf-8?B?Mk5Zd2QxK3BwdlNDOWtoNUtONzlyelBRTk0wRHpSYkZ3SU4rUTZqd3lOSEFm?=
 =?utf-8?B?QjV5dDNWam1ReERCRWhIcmlhdkhVSTdnNmpZOStvNFBiUFpjNVgxTGtQbW9D?=
 =?utf-8?B?WjlmQVhHRTBxbzhENUFtZHM1WjcweDVPZXd4VDZwbGVVMzAzd1Z3RCt2VllL?=
 =?utf-8?Q?YPNow1+Z8a4N6xVJLi?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70f07165-c4bc-4eed-1f5e-08df5d5f62dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 23:33:56.9043
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ip4tfmLOWfy66X2KZHu4B0LW6qRCt+GxPyVxCRpI1MYk6sNkWZZnGzU+iHjwjjT+0IBjEIs6I60XyZYrSyNFWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR03MB713320
X-purgate-ID: tlsNG-c1860d/1797636843-CD74B87B-1AE047B6/0/0
X-purgate-type: clean
X-purgate-size: 3466
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIEdJQ3YzIERUIGJpbmRpbmcgWzFdIGVuY29kZXMgcmVkaXN0cmlidXRvci1zdHJpZGUgYXMg
YSA2NC1iaXQgdmFsdWUgaW4NCnR3byAzMi1iaXQgY2VsbHMgYW5kIHJlcXVpcmVzIGl0IHRvIGJl
IGEgbXVsdGlwbGUgb2YgNjQgS2lCLiBSZWFkaW5nIGl0DQp3aXRoIGR0X3Byb3BlcnR5X3JlYWRf
dTMyKCkgb25seSByZWFkcyB0aGUgdXBwZXIgY2VsbCwgd2hpY2ggeWllbGRzIHplcm8NCm9uIHR5
cGljYWwgcGFkZGVkIGxheW91dHMgc28gZGlzY292ZXJ5IGZhbGxzIGJhY2sgdG8gdGhlIGFyY2hp
dGVjdHVyYWwNCmZyYW1lIHNwYWNpbmcgYW5kIGNhbiBtaXNzIHNlY29uZGFyeSBDUFVzLg0KDQpX
aWRlbiBnaWN2My5yZGlzdF9zdHJpZGUgdG8gdWludDY0X3QsIHJlYWQgdGhlIHByb3BlcnR5IHdp
dGgNCmR0X3Byb3BlcnR5X3JlYWRfdTY0KCksIHJlamVjdCBzdHJpZGVzIHRoYXQgYXJlIG5vdCA2
NCBLaUItYWxpZ25lZCwgYW5kDQp1cGRhdGUgdGhlIGluaXRpYWxpemF0aW9uIGxvZyBmb3JtYXQg
YWNjb3JkaW5nbHkuDQoNClsxXSBodHRwczovL3d3dy5rZXJuZWwub3JnL2RvYy9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaW50ZXJydXB0LWNvbnRyb2xsZXIvYXJtLGdpYy12My55
YW1sDQoNCkZpeGVzOiBiYzE4M2EwMjM1ZTAgKCJ4ZW4vYXJtOiBBZGQgc3VwcG9ydCBmb3IgR0lD
IHYzIikNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29t
Pg0KUmV2aWV3ZWQtYnk6IEp1bGllbiBHcmFsbCA8anVsaWVuQHhlbi5vcmc+DQotLS0NCkNoYW5n
ZXMgaW4gdjI6DQotIExpbmsgdG8gdGhlIEdJQ3YzIERUIGJpbmRpbmcgaW4gdGhlIGNvbW1pdCBt
ZXNzYWdlIChKdWxpZW4gR3JhbGwpLg0KLSBBZGQgSnVsaWVuIEdyYWxsJ3MgUmV2aWV3ZWQtYnku
IE5vIGNvZGUgY2hhbmdlcy4NCg0KIHhlbi9hcmNoL2FybS9naWMtdjMuYyB8IDEwICsrKysrKyst
LS0NCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KDQpk
aWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL2dpYy12My5jIGIveGVuL2FyY2gvYXJtL2dpYy12My5j
DQppbmRleCA0ODMzNmQ0ZWM0Li5kYWJkYzY5ZTBkIDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJt
L2dpYy12My5jDQorKysgYi94ZW4vYXJjaC9hcm0vZ2ljLXYzLmMNCkBAIC0zNyw3ICszNyw3IEBA
DQogc3RhdGljIHN0cnVjdCB7DQogICAgIHZvaWQgX19pb21lbSAqbWFwX2RiYXNlOyAgLyogTWFw
cGVkIGFkZHJlc3Mgb2YgZGlzdHJpYnV0b3IgcmVnaXN0ZXJzICovDQogICAgIHN0cnVjdCByZGlz
dF9yZWdpb24gKnJkaXN0X3JlZ2lvbnM7DQotICAgIHVpbnQzMl90ICByZGlzdF9zdHJpZGU7DQor
ICAgIHVpbnQ2NF90IHJkaXN0X3N0cmlkZTsNCiAgICAgdW5zaWduZWQgaW50IHJkaXN0X2NvdW50
OyAvKiBOdW1iZXIgb2YgcmRpc3QgcmVnaW9ucyBjb3VudCAqLw0KICAgICB1bnNpZ25lZCBpbnQg
bnJfcHJpb3JpdGllczsNCiAgICAgc3BpbmxvY2tfdCBsb2NrOw0KQEAgLTE2NjYsOCArMTY2Niwx
MiBAQCBzdGF0aWMgdm9pZCBfX2luaXQgZ2ljdjNfZHRfaW5pdCh2b2lkKQ0KICAgICAgICAgcmRp
c3RfcmVnc1tpXS5zaXplID0gcmRpc3Rfc2l6ZTsNCiAgICAgfQ0KIA0KLSAgICBpZiAoICFkdF9w
cm9wZXJ0eV9yZWFkX3UzMihub2RlLCAicmVkaXN0cmlidXRvci1zdHJpZGUiLCAmZ2ljdjMucmRp
c3Rfc3RyaWRlKSApDQorICAgIGlmICggIWR0X3Byb3BlcnR5X3JlYWRfdTY0KG5vZGUsICJyZWRp
c3RyaWJ1dG9yLXN0cmlkZSIsDQorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZnaWN2
My5yZGlzdF9zdHJpZGUpICkNCiAgICAgICAgIGdpY3YzLnJkaXN0X3N0cmlkZSA9IDA7DQorICAg
IGVsc2UgaWYgKCAhSVNfQUxJR05FRChnaWN2My5yZGlzdF9zdHJpZGUsIFNaXzY0SykgKQ0KKyAg
ICAgICAgcGFuaWMoIkdJQ3YzOiBJbnZhbGlkIHJlZGlzdHJpYnV0b3Itc3RyaWRlICUjIlBSSXg2
NCJcbiIsDQorICAgICAgICAgICAgICBnaWN2My5yZGlzdF9zdHJpZGUpOw0KIA0KICAgICBnaWN2
My5yZGlzdF9yZWdpb25zPSByZGlzdF9yZWdzOw0KIA0KQEAgLTI1MDEsNyArMjUwNSw3IEBAIHN0
YXRpYyBpbnQgX19pbml0IGdpY3YzX2luaXQodm9pZCkNCiAgICAgcHJpbnRrKCJHSUN2MyBpbml0
aWFsaXphdGlvbjpcbiINCiAgICAgICAgICAgICIgICAgICBnaWNfZGlzdF9hZGRyPSUjIlBSSXBh
ZGRyIlxuIg0KICAgICAgICAgICAgIiAgICAgIGdpY19tYWludGVuYW5jZV9pcnE9JXVcbiINCi0g
ICAgICAgICAgICIgICAgICBnaWNfcmRpc3Rfc3RyaWRlPSUjeFxuIg0KKyAgICAgICAgICAgIiAg
ICAgIGdpY19yZGlzdF9zdHJpZGU9JSMiUFJJeDY0IlxuIg0KICAgICAgICAgICAgIiAgICAgIGdp
Y19yZGlzdF9yZWdpb25zPSVkXG4iLA0KICAgICAgICAgICAgZGJhc2UsIGdpY3YzX2luZm8ubWFp
bnRlbmFuY2VfaXJxLA0KICAgICAgICAgICAgZ2ljdjMucmRpc3Rfc3RyaWRlLCBnaWN2My5yZGlz
dF9jb3VudCk7DQotLSANCjIuNTMuMA0K

