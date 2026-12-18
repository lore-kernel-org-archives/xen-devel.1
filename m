Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC25606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=TQHGt3OR
Received: from list by lists.xenproject.org with outflank-mailman.1541103.1718404 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehSc-0001mK-6n; Fri, 18 Dec 2026 23:34:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541103.1718404; Fri, 18 Dec 2026 23:34:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehSc-0001mD-48; Fri, 18 Dec 2026 23:34:02 +0000
Received: by outflank-mailman (input) for mailman id 1541103;
 Fri, 18 Dec 2026 23:34:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xehSa-0001lg-Ch
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:34:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehSZ-005rAx-Po
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:33:59 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25c2a3-bab6-0a2a0a5309dd-0a2a450887ac-36
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:33:59 +0100
Received: from [52.101.83.116]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25c2e7-f659-0a2a45080019-346553746c9f-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:33:59 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by AS8PR03MB7832.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 23:33:56 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 23:33:56 +0000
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
 b=PXnYqw0LKeSNcgGOiz1gdZQvYfErwefS7iZvoSyrwZsc8gqMOcZlD8JUFSErKfwDvMrYZDjRUn7F8r6J10EQoJRS3kMG4aCVfRnxrr23p/OfPcgx3xxYJVlZMAOOwwQZmnOcksPcTa1Zv3YNkk55hY2QsfC+HLql8LcIc4ajrKdfnFRD5e4bkUDoV9VP3v7pVE/pQ42wZ4dkFGo875f99k6IDdmIr+TYaLNyAa7LomVdgWNKE/ALnIISLD31hZ2HBe1MAove1NmnS7JG51bwf+CecoUaa+m2oruHwuCtdAHz+rLCHBi3CI1yHnXvv4fBh7i1pEoGdRmz+5p4yd5Nug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W/sn3hiiytzMATyswq86KfPzoiPNHRG6GmKfstnTN8A=;
 b=cCQvxHm5bZp9cxM0wpukbvJ6k9UjaOQxXYaBkjVf8mcs6o1VIRMfzOo1h8rxJ0zofNrrI3wHZFmPKNUYSXOtYSalrtHM1wnSsQS/+a2Dq2SoDdwv704Vztcgnd15fe5RHI8n592PEc8zXFP4CtnUp2aGUUdoqGNFsBwBY91wCUJcSuKgys1OyD0E4b+iv8LYO3ux3Ke7Krv+o5RiFUis1p0UuGN7jPVDSsZrgnv7M09ynFzFbdHx46sTdkYO03H9B+D+Z6Vj0M27qsCWTA6wSOcRYDtM2cMJMCW4AS9vNa5WR1rQBE5iKZ2HYnXdZG4MZExw2FCOm4oG0FNTGKYnOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W/sn3hiiytzMATyswq86KfPzoiPNHRG6GmKfstnTN8A=;
 b=TQHGt3ORwtpTGx7BG4Bzwxx34dIsjxz2TC88uzLUH6GivAnBVsiYM0jDyiERrCYTaTqCarVwWCnuVyYubFO3mEXO+3LPUmXnfFq+ddIfiwHZWrRZsRVj46bovhToix7X5zEBUBbwyHApF5xIE/0/cB3JVX+ZlUKcjZAt08tMcxRgHUTBl6+j6XSQuIHgzNByIA1iJ5PdyJwmfVBRlN8DbyjT9g5tOrP4Vove/uprmCwzg1vWjnIJ1ENQB3Ke+O/xRh+3aDH1wga7Ecn9yxICdzBfQDMliTiWPZrm0NtFEnVnHYsOybiU3g8mmv2hvEi+Sez0bFJFL04/V8iyd9Xbng==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2 1/2] xen/arm: gic-v3: bound redistributor discovery by the
 mapped region
Thread-Topic: [PATCH v2 1/2] xen/arm: gic-v3: bound redistributor discovery by
 the mapped region
Thread-Index: AQHdj0g/5Hd5InfB80Gn/N8VCP14hA==
Date: Fri, 18 Dec 2026 23:33:56 +0000
Message-ID: <20261218233308.336960-2-mykola_kvach@epam.com>
References: <20261218233308.336960-1-mykola_kvach@epam.com>
In-Reply-To: <20261218233308.336960-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|AS8PR03MB7832:EE_
x-ms-publictraffictype: Email
client-request-id: dea90c27-265a-4723-a199-1f905c82f4e2
request-id: 620195c7-62bb-4232-4544-08df5d5f629b
x-ms-office365-filtering-correlation-id: 620195c7-62bb-4232-4544-08df5d5f629b
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|261009223027099003|38070700021|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261021135927099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 z3fC0Sp0gAPWsjKor0MwyUyIMgqVOZ2jWSOonkxPpkyyZguJu42SaKHnC6N3EsV0KIJKmHE2lZc7gMm1GMPIfFF9LtoknVUkvDrpzCkk37OuXu4Gkapi03wmto+eOlHYN/KcKR9mXfvf3JIi8rWbpGj1YJO8ofpMhzyXrc5q3Apm4KJyIu6dsb39zB+tsLhmvvPMn8ofa6BZI2/upFYgIhk+P/toVN+vYdyR/XQHnO4DZBw+ukkbsMU4/4eKEzzZnsk1Lun73gbG0cStR5bNhXiOBv2kfJ6hQmsVURRKIXf/yEoLSj2OUajm11Oa2aELEznVtLH/I064ez4Bhb8A1qh/+IAw/FT/ifbCEHWCyYRHZOzqbVVkGX9S7jG/lsq/4KjS5TQkxlqforPW1k6RUn0hl/N8twlpD/ubJqzwSKUvnNovDbHQOGH8HNoi66dvQwLnd7dZH9gsB5hoqTJYT4EOCPk1BiC9syzvwJF5iTdpyC8q0wmRIdoS9RyGvYd58nwaieGqy2816yh9/W3eoDhVUNa0EbHuI1hqdeUQYWPayTX8oaez1e8nOCE0HQKttyWFqPL7YcLQF7k5+5Ay0tIJfH9FPwPa5fNelHEybThZAcOVrfSiitv/4hrRreGZfDbreC65mr7x6uqf809XHsDXUq4+q3Gte3H+hfH1DlNR5hS8f4ZhnJ52BIwXZbwoPTu5caBL68cSoMVtlXuzvXXNrmlq9u1OyWIop0kxJ3U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?U3dYWXZRMjUrdVEvMFlUWDJQcVBtNFZ3KzRZR0h6Wmd1RHVCNG9obG8rR1kw?=
 =?utf-8?B?WWl2ZGg3d1JlV1V3ak1Fb2tSaTJoRXkySVlabCtIQkEvMXVCYXlKMEZ3VHdn?=
 =?utf-8?B?NWY1MWpSTkRzUlltWjY1V3hyVWRMbEVmWnZzV1NIdTM0eWhaVnVmZ1B3T3Qy?=
 =?utf-8?B?YnEyWkZUdHZaNUZLcnZPQzF3SHo5ZVRxWnh1VUlmVFhVaGp3N0d5VEo1QnVO?=
 =?utf-8?B?Y1hybDhRcEFacTdrOUpvaiswcWVCRmRDekFSOFFLRlJycWNBUXdGeHJxSDRH?=
 =?utf-8?B?dmpaM3AvVnVlaWRsb3N4OHJiZFNVamdFV1ZSbXBiQUJjN3NTOHFtUWU3ZU5i?=
 =?utf-8?B?MG02d2RZYzliZFpFT1E0cmR0WlRFbi9iVnVzTWdrckVIejZqZUNyQ1FqOFBQ?=
 =?utf-8?B?YVRkYVkwK2RsQzhpdWYyVXJvY0FxOWxYcDh0VnZVZ2w2ZFN4aTFoUW1pUzE0?=
 =?utf-8?B?VDdJMFp2OFJjYkZJVHRjSndScUhML1JZMDhwcVdweHlzUUdab1hncmNxTWc0?=
 =?utf-8?B?VmF2MTZaNlBlWmxvcHBFaWxna0x6SWZtRDYzQ3JzZlVFMXMxZDN1cGRCUG8r?=
 =?utf-8?B?VWtUemRVNHJNdElzRDJMcHkzL1FnTkxodzhTRFA3VTltcWFLV21pMU50a0s0?=
 =?utf-8?B?RTFudU8wZVhUUDBvN1BVTThmSWdDb01tR1JFUDJnZWdzTDNhYWxTbHoyNjNE?=
 =?utf-8?B?YTlMdEFWc1EwaGIwdnBIUXQ4L2lSb1FndVhUNFNicjRMWFY2ckhNVXk5V2FM?=
 =?utf-8?B?RGNCU2ZJK2M1TnVteDVYUjI5SmozUXJ2emNBSDF4ZDJ5d0VkYWZHb21RMC9a?=
 =?utf-8?B?bG1ZbDV2eXRXNTkzNXliRW5rK1JsbER1ZGpnN25VeVFWQzZBdzZUTzZ3TXF1?=
 =?utf-8?B?VXc3UU1WOHlwV1llTmNHb0lYU09xb04rSmUwS0lXOG1GYmd0UzU3aExiNVlG?=
 =?utf-8?B?bXV1ekZYWmxmMWNqZmtZME1DVmJVWXIvVHVZWEp6dEZwVXBHNjhZOUdDWW5Z?=
 =?utf-8?B?ck5xUll6eU5WdGdTR1NqRlIvTFVOeThiNEphWkRJaHo2V2taMGhjVUI1RzFk?=
 =?utf-8?B?d2w3RlpNblJTYTh6L1FabmFZZmtsc1p0V1p6RFlhMkVvWEM4aUdDaXZZMlUv?=
 =?utf-8?B?SE5zZk9kMHdWZ0xCZUp3dkxrRHFZWVNPMExZNkxnc3R4cHdCTjVVU2p3bFBY?=
 =?utf-8?B?NndYUHArdVd5NFZuOHNLejBjRXN5dmRhS0gxclF1M29FTWczYUpMbXh4Q0pa?=
 =?utf-8?B?WEJVY2Y3eU82SnlpOEF4TUFYbjlsRXNGRHhkV0pzcGNndSthNThlZWxETXFm?=
 =?utf-8?B?SFhlZDdQRGkxTWdPRm44WWRKbHJXR1lhdWxaTk9GZThYeE1KV3cyVU5DSnBp?=
 =?utf-8?B?SnlJWEVXbG13d1grczFjSWN2VmsyQnkrSjhoejM4NjRNRm43ejlwN3dtV2tO?=
 =?utf-8?B?Y090T2xvQmxKQkFkS1RlbFZRUXVGMm5OMUJUSUVqdTNLelh0Y2RmM2NZZFZU?=
 =?utf-8?B?SU15SmFGZ1ZvaklPZFBUdWg2UXBuS0h6Q2ErczRSSXZnRUxxMUQ5aExTRG00?=
 =?utf-8?B?Y0NLZ1pqUXFHRGJXaEJxaXU2R1pacmZmWm9DVzR5ZU9FaFh0KzVCOWhTNHZF?=
 =?utf-8?B?WllrWnd2MmsvblRtdkRLcDg3cW1KWS9OODR1ckRFZWZidTVhVW1hN3dBeTZu?=
 =?utf-8?B?My9aY0s2M21ZMnZIQm5ZR054L2lrbisyYzAwYzAxclpCMGNCa3R4NUVSQVNl?=
 =?utf-8?B?dnNKZzRBSm5UY0xtRCtvak9OYVVXV0lFRjV6OW5sRWhibkZvaU9iMXZiN3pa?=
 =?utf-8?B?UWhNcWttSmp0VGFJaXZ5UGVhWXJsQ2NxL0IxcC84cDBUTzNNbDVTbmpRYVdJ?=
 =?utf-8?B?eHhPVEd2TElpVE5PeHNCbkNsOVVuc1FoKzBwYUtKOG1pdVJzNDhqMFdydE4w?=
 =?utf-8?B?dkpZSk1NdFhSQTNJMHF2a2dwYnBlWVdTUHQ5bTljZVRoNG9MVFFCTjdBaWRW?=
 =?utf-8?B?aHNWNjFsUzlrUEZqbGQ0N2w2T05BWFpqMG10b1I1RDVFbkV3cUlMQUk1Qlln?=
 =?utf-8?B?ZmlmTEExcUNHRmdReDRYTzZsb3l2U295YVlxVG9OQ3QrNUpkUTBPVkQwNE44?=
 =?utf-8?B?Y1hvY1B6Z3hZNGZJVjVpd1F4ek9NU3pqRldDa1RwUWlzVklzQzdYQ2R1S3dS?=
 =?utf-8?B?aHk5Z3lSeFk3T3RxR2dueUlVR3Rwd2JlZEJYbTAzMEdueUNMaFh5VjBPbE1T?=
 =?utf-8?B?ZHFUdTljZzByZDBRbkFqN0dmUVFCSlNXTnRYRXIvMCs2ZENlWkRkOUFXbkUx?=
 =?utf-8?Q?vnxItotBZDPsWQeT9Q?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 620195c7-62bb-4232-4544-08df5d5f629b
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 23:33:56.3326
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x0DKghtTT9FQeZZ25oWeiNconr0C5rD1DlLj7OQAzlFUIkPDrAwKkboh124t2q6mCL8fxiXVQfV5hjKVeGyB+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB7832
X-purgate-ID: tlsNG-c1860d/1797636839-CD54C87B-049C0056/0/0
X-purgate-type: clean
X-purgate-size: 6492
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UmVkaXN0cmlidXRvciBkaXNjb3ZlcnkgcmVsaWVzIG9uIEdJQ1JfVFlQRVIuTGFzdCB0byBzdG9w
IHRoZSB3YWxrLg0KSWYgZmlybXdhcmUgZGVzY3JpYmVzIGEgc2hvcnRlciByZWdpb24sIHRoZSBu
ZXh0IEdJQ1JfVFlQRVIgcmVhZCBjYW4NCmZhbGwgb3V0c2lkZSB0aGUgbWFwcGluZy4gVGhpcyB3
YXMgZm91bmQgYnkgY29kZSBpbnNwZWN0aW9uIGFuZA0KY29uZmlybWVkIG9uIEFybSBGVlA6IHdp
dGggdHdvIENQVXMgYW5kIGEgMTI4IEtpQiByZWdpb24sIExhc3Qgd2FzDQpjbGVhciBvbiBDUFUw
IGFuZCB0aGUgcmVhZCBmb3IgQ1BVMSBjYXVzZWQgYSBEYXRhIEFib3J0IGF0IEVMMi4NCg0KUmVx
dWlyZSBzcGFjZSBmb3IgYm90aCB0aGUgUkQgZnJhbWUgYW5kIHRoZSBTR0kgZnJhbWUgdXNlZCBm
b3IgbG9jYWwNCmludGVycnVwdCBzZXR1cCBiZWZvcmUgcHJvYmluZyBlYWNoIHJlZGlzdHJpYnV0
b3IuIElmIGEgRFQgb3IgQUNQSQ0KcmVnaW9uIGlzIHRvbyBzaG9ydCwgcmVwb3J0IGl0IGFuZCBj
b250aW51ZSBzZWFyY2hpbmcgdGhlIHJlbWFpbmluZw0KcmVnaW9ucy4gSWYgbm8gbWF0Y2ggaXMg
Zm91bmQsIHRoZSBleGlzdGluZyBwb2xpY3kgYXBwbGllczogWGVuDQpwYW5pY3Mgb24gdGhlIGJv
b3QgQ1BVIGFuZCBsZWF2ZXMgYSBmYWlsaW5nIHNlY29uZGFyeSBDUFUgb2ZmbGluZS4NCg0KSW4g
cHJlcGFyYXRpb24gZm9yIHJlYWRpbmcgdGhlIGZ1bGwgNjQtYml0IERUIHN0cmlkZSwga2VlcCB0
aGUgbG9jYWwNCnN0cmlkZSA2NC1iaXQgc28gaXQgaXMgbm90IHRydW5jYXRlZCBvbiBBcm0zMi4g
QSBzdHJpZGUgYmVsb3cgMTI4IEtpQg0KKDI1NiBLaUIgd2hlbiBHSUNSX1RZUEVSLlZMUElTIGlz
IHNldCkgY291bGQgb3RoZXJ3aXNlIHN0ZXAgaW50byB0aGUNCmN1cnJlbnQgcmVkaXN0cmlidXRv
ci4gQ2hlY2sgdGhlIHN0cmlkZSBvbmx5IHdoZW4gYW5vdGhlciBwcm9iZSBpcw0KbmVlZGVkLg0K
DQpGaXhlczogYmMxODNhMDIzNWUwICgieGVuL2FybTogQWRkIHN1cHBvcnQgZm9yIEdJQyB2MyIp
DQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0t
LQ0KQ2hhbmdlcyBpbiB2MjoNCi0gRXhwbGFpbiBob3cgdGhlIGlzc3VlIHdhcyBmb3VuZCBhbmQg
cmVwcm9kdWNlZCBvbiBBcm0gRlZQLCB3aHkNCiAgZGlzY292ZXJ5IGNvbnRpbnVlcyBpbiBvdGhl
ciByZWdpb25zIGFuZCB3aHkgdGhlIHN0cmlkZSBuZWVkcyBhDQogIGxvd2VyIGJvdW5kIChKdWxp
ZW4gR3JhbGwpLg0KLSBMb2cgdGhlIHJlZ2lvbiBiYXNlIGFuZCBzaXplIGlmIHRoZSBmaXJzdCBS
RC9TR0kgcGFpciBkb2VzIG5vdCBmaXQNCiAgb3IgdGhlIHJlZ2lvbiBlbmRzIGJlZm9yZSBMYXN0
LiBDaGVjayBMYXN0IGJlZm9yZSBzdGVwcGluZyBhbmQNCiAgcmV0YWluIHRoZSBhZGRpdGl2ZSBm
cmFtZSBjYWxjdWxhdGlvbiAoSnVsaWVuIEdyYWxsKS4NCi0gVXNlIHByaW50aygpIGZvciBzdHJp
ZGUgZXJyb3JzIGluIG5vbi1kZWJ1ZyBidWlsZHMgdG9vLg0KLSBLZWVwIHRoZSBzdHJpZGUgaW4g
YSA2NC1iaXQgbG9jYWwgZXZlbiB3aXRoIDMyLWJpdCBwYWRkcl90IGFuZCB1c2UNCiAgdW5zaWdu
ZWQgaW50IGZvciBtaW5fc3RyaWRlLg0KDQogeGVuL2FyY2gvYXJtL2dpYy12My5jIHwgNDkgKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLQ0KIDEgZmlsZSBjaGFuZ2Vk
LCA0MCBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2Fy
Y2gvYXJtL2dpYy12My5jIGIveGVuL2FyY2gvYXJtL2dpYy12My5jDQppbmRleCAxODQyMDk4MjZk
Li40ODMzNmQ0ZWM0IDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL2dpYy12My5jDQorKysgYi94
ZW4vYXJjaC9hcm0vZ2ljLXYzLmMNCkBAIC05MTcsNiArOTE3LDE2IEBAIHN0YXRpYyBpbnQgZ2lj
djNfcG9wdWxhdGVfcmRpc3Qodm9pZCkNCiAgICAgZm9yICggaSA9IDA7IGkgPCBnaWN2My5yZGlz
dF9jb3VudDsgaSsrICkNCiAgICAgew0KICAgICAgICAgdm9pZCBfX2lvbWVtICpwdHIgPSBnaWN2
My5yZGlzdF9yZWdpb25zW2ldLm1hcF9iYXNlOw0KKyAgICAgICAgcGFkZHJfdCByZW1haW5pbmcg
PSBnaWN2My5yZGlzdF9yZWdpb25zW2ldLnNpemU7DQorDQorICAgICAgICAvKiBUaGUgUkQgYW5k
IFNHSSBmcmFtZXMgbXVzdCBib3RoIGZpdCBpbiB0aGUgbWFwcGluZy4gKi8NCisgICAgICAgIGlm
ICggcmVtYWluaW5nIDwgU1pfMTI4SyApDQorICAgICAgICB7DQorICAgICAgICAgICAgcHJpbnRr
KFhFTkxPR19FUlINCisgICAgICAgICAgICAgICAgICAgIkdJQ3YzOiBSZWRpc3RyaWJ1dG9yIHJl
Z2lvbiBAJSMiUFJJcGFkZHIiIHNpemUgJSMiUFJJcGFkZHIiIHRvbyBzbWFsbFxuIiwNCisgICAg
ICAgICAgICAgICAgICAgZ2ljdjMucmRpc3RfcmVnaW9uc1tpXS5iYXNlLCByZW1haW5pbmcpOw0K
KyAgICAgICAgICAgIGNvbnRpbnVlOw0KKyAgICAgICAgfQ0KIA0KICAgICAgICAgcmVnID0gcmVh
ZGxfcmVsYXhlZChwdHIgKyBHSUNSX1BJRFIyKSAmIEdJQ19QSURSMl9BUkNIX01BU0s7DQogICAg
ICAgICBpZiAoIHJlZyAhPSBHSUNfUElEUjJfQVJDSF9HSUN2MyAmJiByZWcgIT0gR0lDX1BJRFIy
X0FSQ0hfR0lDdjQgKQ0KQEAgLTkyNyw3ICs5MzcsMTEgQEAgc3RhdGljIGludCBnaWN2M19wb3B1
bGF0ZV9yZGlzdCh2b2lkKQ0KICAgICAgICAgICAgIGJyZWFrOw0KICAgICAgICAgfQ0KIA0KLSAg
ICAgICAgZG8gew0KKyAgICAgICAgZm9yICggOyA7ICkNCisgICAgICAgIHsNCisgICAgICAgICAg
ICB1bnNpZ25lZCBpbnQgbWluX3N0cmlkZTsNCisgICAgICAgICAgICB1aW50NjRfdCBzdHJpZGUg
PSBnaWN2My5yZGlzdF9zdHJpZGU7DQorDQogICAgICAgICAgICAgdHlwZXIgPSByZWFkcV9yZWxh
eGVkX25vbl9hdG9taWMocHRyICsgR0lDUl9UWVBFUik7DQogDQogICAgICAgICAgICAgaWYgKCAo
dHlwZXIgPj4gMzIpID09IGFmZiApDQpAQCAtOTY5LDE5ICs5ODMsMzYgQEAgc3RhdGljIGludCBn
aWN2M19wb3B1bGF0ZV9yZGlzdCh2b2lkKQ0KICAgICAgICAgICAgICAgICByZXR1cm4gMDsNCiAg
ICAgICAgICAgICB9DQogDQotICAgICAgICAgICAgaWYgKCBnaWN2My5yZGlzdF9yZWdpb25zW2ld
LnNpbmdsZV9yZGlzdCApDQorICAgICAgICAgICAgaWYgKCBnaWN2My5yZGlzdF9yZWdpb25zW2ld
LnNpbmdsZV9yZGlzdCB8fA0KKyAgICAgICAgICAgICAgICAgKHR5cGVyICYgR0lDUl9UWVBFUl9M
QVNUKSApDQorICAgICAgICAgICAgICAgIGJyZWFrOw0KKw0KKyAgICAgICAgICAgIG1pbl9zdHJp
ZGUgPSBTWl82NEsgKiAyOyAvKiBSRF9iYXNlICsgU0dJX2Jhc2UgKi8NCisgICAgICAgICAgICBp
ZiAoIHR5cGVyICYgR0lDUl9UWVBFUl9WTFBJUyApDQorICAgICAgICAgICAgICAgIG1pbl9zdHJp
ZGUgKz0gU1pfNjRLICogMjsgLyogVkxQSV9iYXNlICsgcmVzZXJ2ZWQgcGFnZSAqLw0KKw0KKyAg
ICAgICAgICAgIGlmICggIXN0cmlkZSApDQorICAgICAgICAgICAgICAgIHN0cmlkZSA9IG1pbl9z
dHJpZGU7DQorICAgICAgICAgICAgZWxzZSBpZiAoIHN0cmlkZSA8IG1pbl9zdHJpZGUgKQ0KKyAg
ICAgICAgICAgIHsNCisgICAgICAgICAgICAgICAgcHJpbnRrKFhFTkxPR19FUlINCisgICAgICAg
ICAgICAgICAgICAgICAgICJHSUN2MzogUmVkaXN0cmlidXRvciBzdHJpZGUgJSMiUFJJeDY0IiBz
bWFsbGVyIHRoYW4gZnJhbWUgc2l6ZSAlI3hcbiIsDQorICAgICAgICAgICAgICAgICAgICAgICBz
dHJpZGUsIG1pbl9zdHJpZGUpOw0KICAgICAgICAgICAgICAgICBicmVhazsNCisgICAgICAgICAg
ICB9DQogDQotICAgICAgICAgICAgaWYgKCBnaWN2My5yZGlzdF9zdHJpZGUgKQ0KLSAgICAgICAg
ICAgICAgICBwdHIgKz0gZ2ljdjMucmRpc3Rfc3RyaWRlOw0KLSAgICAgICAgICAgIGVsc2UNCisg
ICAgICAgICAgICBpZiAoIHN0cmlkZSA+IHJlbWFpbmluZyAtIFNaXzEyOEsgKQ0KICAgICAgICAg
ICAgIHsNCi0gICAgICAgICAgICAgICAgcHRyICs9IFNaXzY0SyAqIDI7IC8qIFNraXAgUkRfYmFz
ZSArIFNHSV9iYXNlICovDQotICAgICAgICAgICAgICAgIGlmICggdHlwZXIgJiBHSUNSX1RZUEVS
X1ZMUElTICkNCi0gICAgICAgICAgICAgICAgICAgIHB0ciArPSBTWl82NEsgKiAyOyAvKiBTa2lw
IFZMUElfYmFzZSArIHJlc2VydmVkIHBhZ2UgKi8NCisgICAgICAgICAgICAgICAgcHJpbnRrKFhF
TkxPR19FUlINCisgICAgICAgICAgICAgICAgICAgICAgICJHSUN2MzogUmVkaXN0cmlidXRvciBy
ZWdpb24gQCUjIlBSSXBhZGRyIiBzaXplICUjIlBSSXBhZGRyIiBlbmRlZCBiZWZvcmUgR0lDUl9U
WVBFUi5MYXN0XG4iLA0KKyAgICAgICAgICAgICAgICAgICAgICAgZ2ljdjMucmRpc3RfcmVnaW9u
c1tpXS5iYXNlLA0KKyAgICAgICAgICAgICAgICAgICAgICAgZ2ljdjMucmRpc3RfcmVnaW9uc1tp
XS5zaXplKTsNCisgICAgICAgICAgICAgICAgYnJlYWs7DQogICAgICAgICAgICAgfQ0KIA0KLSAg
ICAgICAgfSB3aGlsZSAoICEodHlwZXIgJiBHSUNSX1RZUEVSX0xBU1QpICk7DQorICAgICAgICAg
ICAgcmVtYWluaW5nIC09IHN0cmlkZTsNCisgICAgICAgICAgICBwdHIgKz0gc3RyaWRlOw0KKyAg
ICAgICAgfQ0KICAgICB9DQogDQogICAgIGRwcmludGsoWEVOTE9HX0VSUiwgIkdJQ3YzOiBDUFUl
ZDogbXBpZHIgMHglIlBSSXJlZ2lzdGVyIiBoYXMgbm8gcmUtZGlzdHJpYnV0b3IhXG4iLA0KLS0g
DQoyLjUzLjANCg==

