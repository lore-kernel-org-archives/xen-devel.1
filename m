Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84668606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ogcAwOS4
Received: from list by lists.xenproject.org with outflank-mailman.1513854.1705279 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZObi-0007pt-O9; Fri, 04 Dec 2026 08:25:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513854.1705279; Fri, 04 Dec 2026 08:25:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZObi-0007pl-LC; Fri, 04 Dec 2026 08:25:30 +0000
Received: by outflank-mailman (input) for mailman id 1513854;
 Fri, 04 Dec 2026 08:25:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xZObh-0007pa-Ox; Fri, 04 Dec 2026 08:25:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZObh-00Ea3E-5D; Fri, 04 Dec 2026 09:25:29 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b1278ee-8faa-0a2a0a5109dd-0a2a450793c0-42
 for <multiple-recipients>; Fri, 04 Dec 2026 09:25:29 +0100
Received: from [40.107.162.131]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b1278f8-b4ea-0a2a45070019-286ba2836377-3
 for <multiple-recipients>; Fri, 04 Dec 2026 09:25:29 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by AMBPR03MB11429.eurprd03.prod.outlook.com (2603:10a6:20b:768::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 08:25:25 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 08:25:25 +0000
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
 b=YlVmKrht2wjhomrPF6LuG5eKFmmFtgYbRe3PGdWJFddViQlgnUDF4u+puHHwWBFz4bQy1KbUrv0uNsjF/ngt9NdRoxvYtS2I1ZSlwxT91ykOIpWJ6lDHJtxR4mdGeG+Rfszq4eQht4ussXQt9ve1JzcYj4pv3PoGuuhQwGUPW648HLfV5EbMrTUc3vX2buyDtCDYmnok6PoslII8PMgAY9qbq2nq2hmPAIDuTMdgkazUYAiXc2YLr8Qlo23zN4Gib285Tv74sA9yldplLkbYCrHk2ZA9xPoQkk3KrMudngiCuuiwY8E5ZNDDHCTvnHbHKI2Lnxw58FkRaAKSQNh6MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=odKBB1fZpE+LD7W0wPDKoqvDkjSwcGq2XtbjDJRgKhc=;
 b=HnHb8JPkA2PeADSHN7Ixyr4/XNCdzFwB4wD45YC3IP0fl+U/+DB6yIyo+foXt/JgghqTZk2P5TK3RiQZnoMrQLLIMwfPTHZ0MzcePhpj7SC7H5Vhm0JF+g80OUYi1YJNK+F3okILwsu0SB7KG0YjoN1G8FQqDV8GzK3rzgSxvU+Ush/+EvyUZ/E1grTIdPQ0hr1yQSyzQ3ZCb9341U3me7wRdqs0CUFMYhHHRiEcBj6/h0j/F+Q3DpSlzDDw4/ojL4uKFrXzKBNMd7zFEQ9p/V0WoQ77EOJYha448Hn7+AHmAb/m/RUzcf5sRKtp8CmrALfGolsAjOLRKxqxH6XYTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=odKBB1fZpE+LD7W0wPDKoqvDkjSwcGq2XtbjDJRgKhc=;
 b=ogcAwOS4IVhR5bafcj7wr4d7A63xJ5JctGeuAUSVO/+TugZijYL38j0upj2pEb3Bi/2kqSqTf9T4E6QGcXQTxutE7Ag9xgXsMxISqpFpvSu+W17sju5z2BJXVOhIJkrAlnFCKWrp43Dd1Kp//1UDLaKmeRPulYxuPPh0QLFPmTrkVM8FI0gINsMl3Q29NzX/f3HbYzGwRSprcL8aH1RBkvr3TnkLWYf8zU/a2+HSIy9d5HaIUMSLiXd7MeECNvzoy/ECazt6s501YMf7M1bjDF6pgHPmHV2XsYi7qkAuqQtMTLjNam8ntkBMtHJj25ZsAsuffidC1YtKo1rXiHReLQ==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Mykola Kvach <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Xen-devel <xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR
 handlers
Thread-Topic: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR
 handlers
Thread-Index: AQHdg4mfgmwaDe+oo0SQQrw/t5F8c7dMiu4A
Date: Fri, 4 Dec 2026 08:25:24 +0000
Message-ID: <DNBSZG69CHQK.YKVGXSZJV2TR@epam.com>
References: <20261204005128.236457-1-mykola_kvach@epam.com>
In-Reply-To: <20261204005128.236457-1-mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|AMBPR03MB11429:EE_
x-ms-office365-filtering-correlation-id: 6f9092a0-4f67-4452-aaad-08df51e0254e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 +oUGSMfFdukuc0KMwV0Mdx3KbFJOKSmtXC5Ofhkp7nNj6pw/BimYTVUu3cL8wKteBiavHnJxWaHfuhAueT7KyY6mC02IF50ycbU7W4XxPoHGCs9/QI2a0GDzMXfnsPdP9JD2cUKCHM34faA7ue2Poxyhk4EBB6pkqTUXLwy0f4rMc28s2i9Lpgb4JdayS9D+b1WXH4DJFMaHvSAdJqk33FVdEWEoscbMfCM3qiWDyLeMVhFIxJdUxKZSZwTVUPxEDUjh9XEILXWsooarKjILyfH3OkWbDW3FTVOIWRRGSxIoQsZv79BRhU4Y0922b86/BrRRKSuRublcBCHb4aeV3zbpKhTj5sANikjX22qWJ4fRpRLYRi1o9kcdIL4iN4bVw8TObRE14cj50rZ2q1xmhAuz2oPDdyFQA0NXJsZkvJ173ACyG1Vu9aQKVv3dcaA2HdecqFCegmg7ZM2s0EAViCZW4QjgOwPJ25M0q66SHMZGO2Md8tUPyklJ7u2WMGiA4f/JSUd/Lv9GeVlH8M8rBJ9BdGXkeyLed6SZaHjoDcjBqgAZLPfTPjmmuSC/KXnW1KnSVLUhHESQoHawMBDEeCeX2/YRgle2xTODr+mf11Wq7XcoWxwUWYx+CqLKi5YxBkSdKNk4tg1k3i87SiPsFwPCZnKga8gqQRkHDIhIQ8XXi2v1OpsHghBn+G5NG8n+RmFIEQ3ZyLM1UicnKmSSB2MtJjNyCX2h2r6bHDdEHSk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR03MB9076.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UmcvQXMyTFZtSDdkMjkwUFQ2MHk3UWk4cXBpQ2ZoTFBzaFVYWTBQUXlnaElt?=
 =?utf-8?B?R3pGdkF6TjVmU2s0bFcvZTZ6RWFrayswaWRrQkx5S2gvTlNLbWpEWVM1VnJ4?=
 =?utf-8?B?S1VqbFBDeXJsTVJOS0pyR2l5T2xvalE5YnFvUEt0YjJhMTJTK2xPRlBXVEhk?=
 =?utf-8?B?b1BxOFBpZE43VldoSUtjL3RTdnB6WjZHY3F4TlhscXIxTWFQc3RxR3JFMlJN?=
 =?utf-8?B?NUpSbDNiZXp3Q25mQ00yeGNXbHFsbUVOWjNRZ2NGVHlwSVlJcmFwNXZnSllE?=
 =?utf-8?B?S1lvOHRrTE5WZGlKUm04bk1IZFRLMFAyNmdDNWRIMWZaeEFiUWpaTWhlV0hR?=
 =?utf-8?B?Znk4WTVLQUhIVjRPd0FCY3B3dUFzekNHVndxU2dUZ2hMdFYwb01IcnhST0x3?=
 =?utf-8?B?eWhlK01tZm5UUlNYRFZJT05KR25sSjJqU0xwMlU3N3Q5d0Jxdkl3NXJHQ1dH?=
 =?utf-8?B?c1RMWW5XQnVnN1dkTXRHS2ZhT01UOE5rUklhMU5ncUpDY0tMWk9UVmdpbDRV?=
 =?utf-8?B?WStMdXhIeGFGcmkwV0pETzdUaEs0ZUxNbjVDeExpMlozb2ZZS1VCcVBvQlRD?=
 =?utf-8?B?M2Mrd043YnQyMFhod0hLRmNSZTU2Z3N4ZmNvN3N6cUFXRUNrRkpoNUZGbXc5?=
 =?utf-8?B?UnRyWEt5Qll0VDdBV1lsTUVpMGR3aTBjUDJLWFlWNDhGZXhBTWpveStUZU1D?=
 =?utf-8?B?VGpzOWxpS3VTVkxrYXIzalJhcFczQ1VTWVhrcDQvMk1jc1k4c0VVOFpKMlJM?=
 =?utf-8?B?WXJhYnFDS3NHVVl0KzQySXkrdXZiL1oyQjIvV04yRlRjQk1sUXRvR29GWjZj?=
 =?utf-8?B?bFM1Q1NQMnZybzlQbjRkYWxvZVg2N2FjZ3N5cmVyWStQY2F0Mk9oZVR0NWFq?=
 =?utf-8?B?Sll1OGgzQ0ZlUVBlVzFBOHlnZmNieW9sOWdJVUVIOGxJaFhlMEh3WjV3M0Rk?=
 =?utf-8?B?ZDZ5NWxQNjZEbU54VmdHWmEvTlJuRWRLVUVGNkRvSGFFY2tzaVA2ZGhKVXJx?=
 =?utf-8?B?Sk8rTzdVNExFa0t4aTZId0VBWEhpL3hkNUNsNEphUkVibFZLWGdUUmJWNXkw?=
 =?utf-8?B?ZkFOK3Rrb3o1eVl0WUpRVEU0RVQvNzBocUUxa1g0SGI2Z3pycUV1aG14T3Ba?=
 =?utf-8?B?akxaUlZBbTJJQW5BZ1lGcXo4ZzBUUG9jNkplU0E0ajMxVXRtaUlYV0prdEtR?=
 =?utf-8?B?aFBIV05qVC95V2pKUHI0Z1NkZE4wMW5aekRjem5BdkJScnlScnBhTjRzMjFO?=
 =?utf-8?B?NzU3b291KzdNblVqakcyQmxtK0pPYzFvVktTVTZCQ0xveXB4NjBBaWdhcVhP?=
 =?utf-8?B?MTJGSEpGRkpWUHh6SjQvWkRTV2ZGTXdJRlJKdWR0RkEyRnEzQXpiWVdLVjNl?=
 =?utf-8?B?Z01VY1l4WmJqYlpBNkZ6RmJhb2dRaVpxRkRvdDk2eW9rU28wL0p1d0d1Z2dG?=
 =?utf-8?B?WUlqR0Y1ZGpFSTBYMjBLNUNFYUNMZldIR1hMZnlQN0NhTWFQMHRGai9WMWNu?=
 =?utf-8?B?VUxpNGxXWnhxNVQ4TW8zeUd6WEI0eTQrd2xyeGFtNEMwbk1xRVM3ZW9XY281?=
 =?utf-8?B?L0sybmpQUU9zbmJDWUhZNis3d1dLRWRhMjBkc0dyOXdReUNJbERpWmQ5dUpL?=
 =?utf-8?B?cmNtenQxeHUrWjI4K3hsbUkvQ0ZWT1NYMjJNU2lWRGl0eXQ0R2E2NHZOMElT?=
 =?utf-8?B?eWpQRGtYRWNtaTlKbXE2VFhsWHpEZDJnUnN6YzRHNFd5NmowY1FONi9URERq?=
 =?utf-8?B?YkVJWUJEdTVkbzg5RlErVEh4U2ZYU1pwTUo5dUtFUUNDTWcxTkx6TzNDUTV1?=
 =?utf-8?B?aW8wNlo4QXdHRFR0eGZtRks5b3ZqTXAzeE5TKzg2UHBnUUFyMGdwSFJYTC80?=
 =?utf-8?B?RmJKeStvaVI3SzBFQ2xDa0JxK1FSK0dnd2ZjM3IrWHBkT3BUNURhTFNjTUdt?=
 =?utf-8?B?V2IxOWk0ZUtNREh6ZjJGK3JGbU8xcGJlMVFVTElaM0UySTlhNUtzcWJMZVJK?=
 =?utf-8?B?VWlwSWsyZEZ3d2h2NEFJMkF2cnNoYzhPRjNNTEZkNzlxVjZlWk44Qldqa1U0?=
 =?utf-8?B?Z0ZQVGN2NXptZmxmS1hnT1M3d0RsbGtmTEVvRndXUHVrR3FSSkRjZ0R3L2Ev?=
 =?utf-8?B?VjhKSFpsQk9lcCtRODd0RUpYL2JxRjZ3SllnNzZNYWpRVmlYenVCR3pMT1V0?=
 =?utf-8?B?MVVIT0pTQytSOHF0a1UxK3h0eHAyMXZYVUd1RUgyT2xaVmpKRUhTTDBjaVZn?=
 =?utf-8?B?THk3VnRPSE93azAxZ0dvN3Z5SjdHMnNhWm5HZTBNMVhia0pUMlJrOHJIVXdC?=
 =?utf-8?B?YUtGQ3I5OFg5WCtWbnlOVU56SWRWajdnUGV3bmtVOVRqNVY5d0k4UT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2E05FCDB15DFC14F8A67119A852F6D6D@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f9092a0-4f67-4452-aaad-08df51e0254e
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 08:25:24.9136
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ljw57Lif/I3C45ez60SPfu29OnDQoN3YQ4rZ4IiUjbnv8lCo/vZAOgEIrAilRBbrsMFrTtmm1fulCZ+ha6r1hA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR03MB11429
X-purgate-ID: tlsNG-ef75cf/1796372729-37AD0AE4-D7C875AD/0/0
X-purgate-type: clean
X-purgate-size: 3876
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpIERlYyA0LCAyMDI2IGF0IDI6NTEgQU0gRUVULCBNeWtvbGEgS3ZhY2ggd3JvdGU6DQo+
IEdJQ0RfQ1BFTkRTR0lSICgweGYxMCkgYW5kIEdJQ0RfU1BFTkRTR0lSICgweGYyMCkgYXJlIDE2
LWJ5dGUgYWxpZ25lZA0KPiByZWdpb25zIGZvciBTR0lzIDAuLjE1LiBIb3dldmVyLCB2Z2ljX21t
aW9fcmVhZF9zZ2lwZW5kKCksDQo+IHZnaWNfbW1pb193cml0ZV9zZ2lwZW5kYygpLCBhbmQgdmdp
Y19tbWlvX3dyaXRlX3NnaXBlbmRzKCkgdXNlDQo+IFZHSUNfQUREUl9UT19JTlRJRChhZGRyLCA4
KSwgd2hpY2ggbWFza3MgYWRkciB3aXRoIDB4M2ZmLiBCZWNhdXNlIGFkZHINCj4gaXMgYSBmdWxs
IGd1ZXN0IHBoeXNpY2FsIGFkZHJlc3MsIHRoaXMgZ2l2ZXMgSU5USURzIDc4NC4uODE1IGluc3Rl
YWQNCj4gb2YgMC4uMTUuDQo+DQo+IEFzIGEgcmVzdWx0LCBhbnkgZ3Vlc3QgYWNjZXNzIGhpdHMg
QVNTRVJUKGludGlkIDwgVkdJQ19OUl9TR0lTKSBpbg0KPiBkZWJ1ZyBidWlsZHMsIG9yIGFjY2Vz
c2VzIHdyb25nIG9yIG91dC1vZi1ib3VuZHMgZW50cmllcyBpbg0KPiBkLT5hcmNoLnZnaWMuc3Bp
c1tdIGluIHJlbGVhc2UgYnVpbGRzLg0KPg0KPiBNYXNrIGFkZHIgd2l0aCAweDBmVSBpbnN0ZWFk
IChhcyBpbiBMaW51eCBLVk0pIGFuZCBjaGVjaw0KPiBpbnRpZCArIGxlbiA8PSBWR0lDX05SX1NH
SVMgaW4gdGhlIGFzc2VydGlvbnMuDQo+DQo+IEZpeGVzOiBhMTE0NTJmMmQzMzAgKCJBUk06IG5l
dyBWR0lDOiBBZGQgU0dJUEVORFIgcmVnaXN0ZXIgaGFuZGxlcnMiKQ0KPiBBc3Npc3RlZC1ieTog
QW50aWdyYXZpdHk6Z2VtaW5pLTQtbmVvbg0KPiBTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2gg
PG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCj4gLS0tDQo+ICB4ZW4vYXJjaC9hcm0vdmdpYy92Z2lj
LW1taW8tdjIuYyB8IDEyICsrKysrKy0tLS0tLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0
aW9ucygrKSwgNiBkZWxldGlvbnMoLSkNCj4NCj4gZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS92
Z2ljL3ZnaWMtbW1pby12Mi5jIGIveGVuL2FyY2gvYXJtL3ZnaWMvdmdpYy1tbWlvLXYyLmMNCj4g
aW5kZXggZmMwNDc0MWNhMS4uYzFiZjdkYTA0ZCAxMDA2NDQNCj4gLS0tIGEveGVuL2FyY2gvYXJt
L3ZnaWMvdmdpYy1tbWlvLXYyLmMNCj4gKysrIGIveGVuL2FyY2gvYXJtL3ZnaWMvdmdpYy1tbWlv
LXYyLmMNCj4gQEAgLTE4MywxMSArMTgzLDExIEBAIHN0YXRpYyB2b2lkIHZnaWNfbW1pb193cml0
ZV90YXJnZXQoc3RydWN0IHZjcHUgKnZjcHUsDQo+ICBzdGF0aWMgdW5zaWduZWQgbG9uZyB2Z2lj
X21taW9fcmVhZF9zZ2lwZW5kKHN0cnVjdCB2Y3B1ICp2Y3B1LA0KPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwYWRkcl90IGFkZHIsIHVuc2lnbmVkIGludCBs
ZW4pDQo+ICB7DQo+IC0gICAgdWludDMyX3QgaW50aWQgPSBWR0lDX0FERFJfVE9fSU5USUQoYWRk
ciwgOCk7DQo+ICsgICAgdWludDMyX3QgaW50aWQgPSBhZGRyICYgMHgwZlU7DQoNCk1heWJlIGl0
IHdvdWxkIGJlIGJldHRlciB0byBhZGQgYSBuZXcgbWFjcm8gZm9yIHRoaXMgaW5zdGVhZCBvZg0K
b3Blbi1jb2RpbmcgYSBjb25zdGFudCAzIHRpbWVzPw0KDQo+ICAgICAgdWludDMyX3QgdmFsID0g
MDsNCj4gICAgICB1bnNpZ25lZCBpbnQgaTsNCj4gIA0KPiAtICAgIEFTU0VSVChpbnRpZCA8IFZH
SUNfTlJfU0dJUyk7DQo+ICsgICAgQVNTRVJUKGludGlkICsgbGVuIDw9IFZHSUNfTlJfU0dJUyk7
DQo+ICANCj4gICAgICBmb3IgKCBpID0gMDsgaSA8IGxlbjsgaSsrICkNCj4gICAgICB7DQo+IEBA
IC0yMDUsMTEgKzIwNSwxMSBAQCBzdGF0aWMgdm9pZCB2Z2ljX21taW9fd3JpdGVfc2dpcGVuZGMo
c3RydWN0IHZjcHUgKnZjcHUsDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgcGFkZHJfdCBhZGRyLCB1bnNpZ25lZCBpbnQgbGVuLA0KPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxvbmcgdmFsKQ0KPiAgew0KPiAtICAgIHVpbnQz
Ml90IGludGlkID0gVkdJQ19BRERSX1RPX0lOVElEKGFkZHIsIDgpOw0KPiArICAgIHVpbnQzMl90
IGludGlkID0gYWRkciAmIDB4MGZVOw0KPiAgICAgIHVuc2lnbmVkIGludCBpOw0KPiAgICAgIHVu
c2lnbmVkIGxvbmcgZmxhZ3M7DQo+ICANCj4gLSAgICBBU1NFUlQoaW50aWQgPCBWR0lDX05SX1NH
SVMpOw0KPiArICAgIEFTU0VSVChpbnRpZCArIGxlbiA8PSBWR0lDX05SX1NHSVMpOw0KPiAgDQo+
ICAgICAgZm9yICggaSA9IDA7IGkgPCBsZW47IGkrKyApDQo+ICAgICAgew0KPiBAQCAtMjMwLDEx
ICsyMzAsMTEgQEAgc3RhdGljIHZvaWQgdmdpY19tbWlvX3dyaXRlX3NnaXBlbmRzKHN0cnVjdCB2
Y3B1ICp2Y3B1LA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBhZGRy
X3QgYWRkciwgdW5zaWduZWQgaW50IGxlbiwNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICB1bnNpZ25lZCBsb25nIHZhbCkNCj4gIHsNCj4gLSAgICB1aW50MzJfdCBpbnRp
ZCA9IFZHSUNfQUREUl9UT19JTlRJRChhZGRyLCA4KTsNCj4gKyAgICB1aW50MzJfdCBpbnRpZCA9
IGFkZHIgJiAweDBmVTsNCj4gICAgICB1bnNpZ25lZCBpbnQgaTsNCj4gICAgICB1bnNpZ25lZCBs
b25nIGZsYWdzOw0KPiAgDQo+IC0gICAgQVNTRVJUKGludGlkIDwgVkdJQ19OUl9TR0lTKTsNCj4g
KyAgICBBU1NFUlQoaW50aWQgKyBsZW4gPD0gVkdJQ19OUl9TR0lTKTsNCj4gIA0KPiAgICAgIGZv
ciAoIGkgPSAwOyBpIDwgbGVuOyBpKysgKQ0KPiAgICAgIHsNCg0K

