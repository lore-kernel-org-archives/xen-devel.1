Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E86C606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=E4zOQMa1
Received: from list by lists.xenproject.org with outflank-mailman.1518036.1706875 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqRW-0005di-QO; Tue, 08 Dec 2026 08:20:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518036.1706875; Tue, 08 Dec 2026 08:20:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqRW-0005dX-Lu; Tue, 08 Dec 2026 08:20:58 +0000
Received: by outflank-mailman (input) for mailman id 1518036;
 Tue, 08 Dec 2026 08:20:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xaqRV-0005QR-72
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:20:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaqRS-004jhj-Qw
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:20:54 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b17bde2-8faa-0a2a0a5109dd-0a2a4507b89c-20
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:20:54 +0100
Received: from [52.101.69.134]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b17bde6-b4ea-0a2a45070019-34654586d2d1-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:20:54 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by CPH1PFFD0019217.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 08:20:52 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:20:51 +0000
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
 b=MzvfKmMASQlWKUkbGxRg2IpxFR2Ba9JO1GcuqmAPSFUZ4iNEQPcCgxclEqTzQnMQW1TxO9xu6GXDuy1X37ea7FgnOHQS+y5h+Dfxvj9vCdU8dD5zcY+CvXgHD6KHIX75q2rBY2aMgjuYV4PfgIx9fyn8W6pVrlX7R98VVWM3c3cHYJFm6k7YwkEZgNHbPDiBj6+BqsbiptOK4Tl1hgpJ20pyuPwSamfLzVnSAbb3eo+d6itSXqlQgSJilDSU9wiS0uKaI9J+qi3NviDjUBiJ3ojhtYFzF06XS9GieObAEhZ78G8vZf636szEnGVJ3H5QIotnkwTCRkO29AmHL+OSiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SSIf+USEAk95hfA7uRuMUvOVNPJLxhNDHMsDBB5lI/M=;
 b=DM+GbQ5tokynI9KHyDImMaZ+hpmYzpR5/P0pricmoI+WMScytHc8XD69Alq3N/BDcYKC0KmlM+Q1aaSnbFT5h15cXs0j/NjyviqBPZ0KeuOjNLkdZOTITAn0/pSnjA3kxBkmXCFCb7oPu9CVMgTIZHAFunvEJUXFk22Jg16al6TTS2yOovaGj7tFrY6uBjBoI9Uyu75luNQQfoEBlZIrNTp69SRaV/K6V0Z83FtaL4waDv+zsX1fB1PV0bESHFK407vC9Ji3102rlGDlS1/Y1NfJSk48P4QLRs1V1EBQW6c6b6TLnNapBZREGnN1vXYrraxQe5iuBahB4Bx/JF7rrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SSIf+USEAk95hfA7uRuMUvOVNPJLxhNDHMsDBB5lI/M=;
 b=E4zOQMa1EP3IF6wcYAP1puREkWfmWFPLoE7awZMYilbLZahwq+uXQKnPaNkNrx0Y4LTmnn6/UuK0DQj4SNOCb7zAyCm8Lkq0DyxaqQxarqx+VywACOO76r2W7CeaL2b6zCXboCbrrTAQYsKEujQaDZc4KpWhPFOE5OjaECRPbxCJar7WmS2qV/LResaDRWTl3eVazjh8mqgRS3jtPafJLtPQ25MnSkwj7Y8Tr0MZ6MDMv5SmDjc7RHF3vEkVKBF+2R18B9GLjvsiXtSBLRo6QD2/jZUD4kcEqX4KiSz1GQcVVCC1DXTeDuamoLWRhnRSoQhHC5MPt+laV+UCejS1Jg==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>, Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Teddy Astie
	<teddy.astie@vates.tech>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>, Jason Andryuk
	<jason.andryuk@amd.com>, "stewart.hildebrand | Guest"
	<stewart.hildebrand@amd.com>
Subject: [PATCH v2 2/3] vpci/msix: move msix region removal to msix.c
Thread-Topic: [PATCH v2 2/3] vpci/msix: move msix region removal to msix.c
Thread-Index: AQHdhu0J+C5DILyPvkuIAtnY3WA3Qw==
Date: Tue, 8 Dec 2026 08:20:51 +0000
Message-ID: <20261208-b4-vpci-msix-common-v2-2-1521b1c28756@epam.com>
References: <20261208-b4-vpci-msix-common-v2-0-1521b1c28756@epam.com>
In-Reply-To: <20261208-b4-vpci-msix-common-v2-0-1521b1c28756@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|CPH1PFFD0019217:EE_
x-ms-publictraffictype: Email
client-request-id: 45d027d0-5975-4868-ad40-0deacbc02cf3
request-id: b8e7fd88-0718-4e42-341f-08df55042c2d
x-ms-office365-filtering-correlation-id: b8e7fd88-0718-4e42-341f-08df55042c2d
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|7416014|23010399003|38070700021|10067099003|56012099006|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|22082099003|18002099003|11063799006;
x-microsoft-antispam-message-info:
 3qUmvyaD+LGswc4khpGNnV/Xzlm2SF9V+zJS1br+1ZvmSFh1Mbz8qCGy1EGSYFVsnZqzsAgmMxCBzskBwJY3d5G410uKNhxa3dTTYoeiT8v1pbOwNiH9E/L/cssrwcfVo1exRqktbgNIw6vSSjRg+oqd2aCUTFOck56MQk935MfjPGCr8s2YHgyTUwltPNlKhamh3ZszBEyuP/qgSGhN7HoB4HcMSNtO1Jx+hhRnUQv4OxofnspjF/Ht5WD+08n3mVwqEY0hk5tmZCAFKGh8HuEx8t8IlT/cHroVd2v6rkPMYXw6Q5Ec2Q+vcesEdgkpS4iV3GAz0JTPIyAiuXczL4KIqlhPVNOsP2mjoRs9+ccllp0gD1pz7kFFWelj668YzCtwAHALQOaYp9ua+lHJra3l/6DBfy57CS6I0QaCGlV/3JLqQRk/wfbB//dq0Yyug8SGloKPRsbcLZdJID3bar/B0rrXFGJpmP/xqTdv+KiUWo+8m+5XzhYtDCjX2tvUVLWCca9VlNNUB9JYU3YizoPL8UKEEYNOEuCDNJQRMUmYI9R2T2eA5qxYZw/KyHuoyX4lwJTrrsrFU2GQV0T/TciPnh03TALA2P0awSeQaD49n4Mrw+b80CV6TytqO8mjJBKCU63HaRIqOCfCvzlqdKAR2c7gnSm39IRAScIYhldYEEbHOnPiTe0+7VGrdZXFjHFSwm4L50KOI2mcn0TFRw+hV+tFFFh/n3nzlmusHWk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(7416014)(23010399003)(38070700021)(10067099003)(56012099006)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YnVmMXFXMHBsZnozS2lyMnJuazZQbjg0b21taVRCU0VUUy9UU2lpMWErOXc1?=
 =?utf-8?B?LzRKQU12SWs4TlZrTS82Vy9Eb0VBMjgwQ0lwWWZERzJ2M29mb1doSHNnNXZx?=
 =?utf-8?B?aUtQeUt6eWJtVGVzVE9Tb2krL1k3V0FvZUlWNm1mYlh3UTNyaHVYejdHWDRL?=
 =?utf-8?B?TkdneXZWc0ZsWHplbktxRjZGOEJQWFJPRVNZdGk0c2lER3VneUtlWFR2TjBY?=
 =?utf-8?B?eEhwbnVmRU54RDhDMitRaFo5SjQ3VDNiZm9iRE44Y1pyeHVJVkJNZ1JtT0Jh?=
 =?utf-8?B?Mlp5Z2E2V09wSC9SWU12QTlwNlM0MEljQ0d5bXNwU0JiWkx6U1o4Nytsc05u?=
 =?utf-8?B?eUZYVENaZy85VGkxZHgwY2E2TXIzb3dJQVY0R3p1WEVDSHVpQnhMM0RkTCto?=
 =?utf-8?B?WW56RWxyLzd6K0hmcVlHRTF1Yi8wclk5RzhVd0IrcEp5MmZPY05XcFhuYmxY?=
 =?utf-8?B?YktmUWo4VFZIVy9vaW1ZR2pvdEFGRmZEMDFXaUExUEhsSXpTYlloUjkrYTBy?=
 =?utf-8?B?N2ZteW1ma0tiM3BjOEFsaEZGMm5nNmNEeFRDVEVxbEhNUTI4am1DL1ZPTWRG?=
 =?utf-8?B?Q0xXS0I0MmVld0cxdXU3czh3YTlLLzZkMHhlMjBqYWNTRDI2d25XRXJUMy80?=
 =?utf-8?B?eE1YUFR3NGxiVzB1bmhhVVRZUHI0blZoU2llc0Z3ekFVREVtNnpSWXZsbW01?=
 =?utf-8?B?dTVGUTREZU84bTJZZDhhdXZxSEhOYXd4SXpBWkorYUVJTS91K0NmOUxJRHhC?=
 =?utf-8?B?WWs5NElva01MUEdWN0l4VjdMNlZleHhGMkFRZXBWT3R4NzA4TXpBeTdwT1pE?=
 =?utf-8?B?RXFLUElLR0V4ZU5oSzR4ZU1ETkVxRWhjTjl2VnZ5aWc0b3lqNG1LTTZpQ3NO?=
 =?utf-8?B?cW9kajVtcCtiZFFMWUw2MWRXMWQ2V2M5QXRrbDB5b2dyOEl6UE5rODUzZnRu?=
 =?utf-8?B?R1VObmt4L2U1SG80TjZEdVFBaUhrUTlGUTdXcEJQb1Q4cUxFZlVCT0EwTHE3?=
 =?utf-8?B?U3JXV2ZoSFdVbE8vYXc5ZjBkb3RGbGc4MFRoMVBFS2dxNWxjcGozS1JPVnR4?=
 =?utf-8?B?bGdkaW0weGdhdVh4SHM0S0wyZjR3WXZXK1BORUh4bWJuVWV1dnkycCswanJY?=
 =?utf-8?B?dlhMeENIa21CT0hTbWpTTkRVQUxJdWoyMTQ0cFE1WXhFQUVDdHJ6SmNVV29Y?=
 =?utf-8?B?UEwxS0dJeDlhSlRMM2JEZGlRbVU4UDNDSnJuZkRxRGdYRnJLa2l2TjZEcGJr?=
 =?utf-8?B?czlqazNpV0VYTWEyekJXSVZQbVVYTUVzMFlZY2NNNXZsWllibEtjY0lZaysr?=
 =?utf-8?B?bE5ZRzlpZ3FzY29TT0dPWFJQQkZLajdhd1NaUFRZRkxiOGxOVE9iMlVPOGV0?=
 =?utf-8?B?MHM5Sm1jaHFtRjg5R2VTMkZiSVNVS2tjK3R1TWNaOFo4ZGcvaENvTUdEaGVL?=
 =?utf-8?B?WHJrc0ZNT2lRYzZiTXdlV0NTN1VMK3NCdERCbWZkU3YrMTlxMHIyUE8vbzVx?=
 =?utf-8?B?aE1JaE4zM0dQSUFMVEFrT051OHNQYmFESGFvRHRyT3p6azNhU3RhOU5vWjN4?=
 =?utf-8?B?RGNNTGNiUENuaUN4ZmE2dkNmSmE4SGo0cHV5WnB6WWtpRW1tL1AyeFkvdlJ0?=
 =?utf-8?B?UmpDVTBTdytwYkE1eE0ycGJwZEdCbFVsTXdNaDJhWjhXUjNPaDhMa1E5S3d4?=
 =?utf-8?B?RnRYVzhBOWM0NVhGNy80TVArZXdLWStuYTFFQmZnK0IwMlE3akNkNk55WDg4?=
 =?utf-8?B?MWZnMW5tTmlUdWJPanFXSnFpdy9US0JHa0NxdlhKSHRzaUpSL3BIL1pkRzVK?=
 =?utf-8?B?OWQxVTh4UHhCYmRuRjA1bzBraUlPaDJhSlJpRTEyeHdhNE9JRkV1OUUrVFhE?=
 =?utf-8?B?eThEalFVOS92amVycjJzT1lwQUJSVnhaQ0FxalhZMUZSRVdBR3U1SHJqdm41?=
 =?utf-8?B?NnloVzhTdFk3QUdJZVRZeHhteUl2MmpUMnppV0hoSjlSSU9ZVjhKUy9ZNXI5?=
 =?utf-8?B?SVZwSk1pZkJRN0lRc2RyaUwvSnQ2bnU4SFdjekx0OGhpMjlWV2UrM3ZhOXBl?=
 =?utf-8?B?SDl1MDcremRhUGx4bnRBMEZvdVFobGc4UWZOUGI0NFFPZS9SRHN1QnR6dWti?=
 =?utf-8?B?REF2dlBrVUt1Q2FmU2lINHFiTUROMDNib2ZONGQzakQ5eXpiTlJQSDBxdFFr?=
 =?utf-8?B?NkpveXBsWVJXMnhvOGljb2tDR0ZtSklVMG5OenBKMTJnMkpSQTRyTzM0RjlE?=
 =?utf-8?B?TUErbUNWbmFhOHV6bzF6RG0wajUzY2lSUkpCbzFKV09BQ3U5WWM1TS81dW1Q?=
 =?utf-8?B?Q3A2aFJRdlZXRjIwaUNpcnM2RDhlRklpdE1JMHcySnFkMXdaVk13dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <05ACA9008CDAB84792843EC54AA42033@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8e7fd88-0718-4e42-341f-08df55042c2d
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:20:51.8677
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CSYT3Wv4+YAh6h31Hg7JeLRb8IFSlT/nbCEeg1KwHO8xig45peubaq/gRSG7b0+595tcdG0BFnsmWSQ9Z7LlaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPH1PFFD0019217
X-purgate-ID: tlsNG-ef75cf/1796718054-364DBAE4-DF161D82/0/0
X-purgate-type: clean
X-purgate-size: 5810
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogU3Rld2FydCBIaWxkZWJyYW5kIDxzdGV3YXJ0LmhpbGRlYnJhbmRAYW1kLmNvbT4NCg0K
VGhpcyBjb2RlIHdvbid0IGJlIHVzZWQgb24gQXJtLg0KDQpTaWduZWQtb2ZmLWJ5OiBTdGV3YXJ0
IEhpbGRlYnJhbmQgPHN0ZXdhcnQuaGlsZGVicmFuZEBhbWQuY29tPg0KU2lnbmVkLW9mZi1ieTog
TXlreXRhIFBvdHVyYWkgPG15a3l0YV9wb3R1cmFpQGVwYW0uY29tPg0KLS0tDQp2MS0+djI6DQoq
IG5vIGNoYW5nZXMNCi0tLQ0KIHhlbi9kcml2ZXJzL3ZwY2kvaGVhZGVyLmMgIHwgMzAgKysrKyst
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQogeGVuL2RyaXZlcnMvdnBjaS9tc2l4LmMgICAgfCAz
NSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKw0KIHhlbi9kcml2ZXJzL3ZwY2kv
cHJpdmF0ZS5oIHwgIDIgKysNCiAzIGZpbGVzIGNoYW5nZWQsIDQyIGluc2VydGlvbnMoKyksIDI1
IGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2RyaXZlcnMvdnBjaS9oZWFkZXIuYyBi
L3hlbi9kcml2ZXJzL3ZwY2kvaGVhZGVyLmMNCmluZGV4IDdlNWY0YjhhMDAuLjllMTllNDFkMGEg
MTAwNjQ0DQotLS0gYS94ZW4vZHJpdmVycy92cGNpL2hlYWRlci5jDQorKysgYi94ZW4vZHJpdmVy
cy92cGNpL2hlYWRlci5jDQpAQCAtMzEwLDcgKzMxMCw2IEBAIHN0YXRpYyBpbnQgbW9kaWZ5X2Jh
cnMoY29uc3Qgc3RydWN0IHBjaV9kZXYgKnBkZXYsIHVpbnQxNl90IGNtZCwgYm9vbCByb21fb25s
eSkNCiAgICAgc3RydWN0IHZwY2lfaGVhZGVyICpoZWFkZXIgPSAmcGRldi0+dnBjaS0+aGVhZGVy
Ow0KICAgICBzdHJ1Y3QgcGNpX2RldiAqdG1wOw0KICAgICBjb25zdCBzdHJ1Y3QgZG9tYWluICpk
Ow0KLSAgICBjb25zdCBzdHJ1Y3QgdnBjaV9tc2l4ICptc2l4ID0gcGRldi0+dnBjaS0+bXNpeDsN
CiAgICAgdW5zaWduZWQgaW50IGksIGo7DQogICAgIGludCByYzsNCiANCkBAIC00MDUsMzAgKzQw
NCwxMSBAQCBzdGF0aWMgaW50IG1vZGlmeV9iYXJzKGNvbnN0IHN0cnVjdCBwY2lfZGV2ICpwZGV2
LCB1aW50MTZfdCBjbWQsIGJvb2wgcm9tX29ubHkpDQogICAgICAgICB9DQogICAgIH0NCiANCi0g
ICAgLyogUmVtb3ZlIGFueSBNU0lYIHJlZ2lvbnMgaWYgcHJlc2VudC4gKi8NCi0gICAgZm9yICgg
aSA9IDA7IG1zaXggJiYgaSA8IEFSUkFZX1NJWkUobXNpeC0+dGFibGVzKTsgaSsrICkNCi0gICAg
ew0KLSAgICAgICAgdW5zaWduZWQgbG9uZyBzdGFydCA9IFBGTl9ET1dOKHZtc2l4X3RhYmxlX2Fk
ZHIocGRldi0+dnBjaSwgaSkpOw0KLSAgICAgICAgdW5zaWduZWQgbG9uZyBlbmQgPSBQRk5fRE9X
Tih2bXNpeF90YWJsZV9hZGRyKHBkZXYtPnZwY2ksIGkpICsNCi0gICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgdm1zaXhfdGFibGVfc2l6ZShwZGV2LT52cGNpLCBpKSAtIDEpOw0K
LQ0KLSAgICAgICAgZm9yICggaiA9IDA7IGogPCBBUlJBWV9TSVpFKGhlYWRlci0+YmFycyk7IGor
KyApDQotICAgICAgICB7DQotICAgICAgICAgICAgY29uc3Qgc3RydWN0IHZwY2lfYmFyICpiYXIg
PSAmaGVhZGVyLT5iYXJzW2pdOw0KLQ0KLSAgICAgICAgICAgIGlmICggcmFuZ2VzZXRfaXNfZW1w
dHkoYmFyLT5tZW0pICkNCi0gICAgICAgICAgICAgICAgY29udGludWU7DQotDQotICAgICAgICAg
ICAgcmMgPSByYW5nZXNldF9yZW1vdmVfcmFuZ2UoYmFyLT5tZW0sIHN0YXJ0LCBlbmQpOw0KLSAg
ICAgICAgICAgIGlmICggcmMgKQ0KLSAgICAgICAgICAgIHsNCi0gICAgICAgICAgICAgICAgZ3By
aW50ayhYRU5MT0dfV0FSTklORywNCi0gICAgICAgICAgICAgICAgICAgICAgICIlcHA6IGZhaWxl
ZCB0byByZW1vdmUgTVNJWCB0YWJsZSBbJWx4LCAlbHhdOiAlZFxuIiwNCi0gICAgICAgICAgICAg
ICAgICAgICAgICAmcGRldi0+c2JkZiwgc3RhcnQsIGVuZCwgcmMpOw0KLSAgICAgICAgICAgICAg
ICByZXR1cm4gcmM7DQotICAgICAgICAgICAgfQ0KLSAgICAgICAgfQ0KLSAgICB9DQorI2lmZGVm
IENPTkZJR19IQVNfUENJX01TSQ0KKyAgICByYyA9IHZwY2lfcmVtb3ZlX21zaXhfcmVnaW9ucyhw
ZGV2KTsNCisgICAgaWYgKCByYyApDQorICAgICAgICByZXR1cm4gcmM7DQorI2VuZGlmDQogDQog
ICAgIC8qDQogICAgICAqIENoZWNrIGZvciBvdmVybGFwcyB3aXRoIG90aGVyIEJBUnMuIE5vdGUg
dGhhdCBvbmx5IEJBUnMgdGhhdCBhcmUNCmRpZmYgLS1naXQgYS94ZW4vZHJpdmVycy92cGNpL21z
aXguYyBiL3hlbi9kcml2ZXJzL3ZwY2kvbXNpeC5jDQppbmRleCAwNTA1NmI1ZWExLi40YTFlNzU2
MWY2IDEwMDY0NA0KLS0tIGEveGVuL2RyaXZlcnMvdnBjaS9tc2l4LmMNCisrKyBiL3hlbi9kcml2
ZXJzL3ZwY2kvbXNpeC5jDQpAQCAtNTkwLDYgKzU5MCw0MSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0
IGh2bV9tbWlvX29wcyB2cGNpX21zaXhfdGFibGVfb3BzID0gew0KICAgICAud3JpdGUgPSBtc2l4
X3dyaXRlLA0KIH07DQogDQoraW50IHZwY2lfcmVtb3ZlX21zaXhfcmVnaW9ucyhjb25zdCBzdHJ1
Y3QgcGNpX2RldiAqcGRldikNCit7DQorICAgIGNvbnN0IHN0cnVjdCB2cGNpX21zaXggKm1zaXgg
PSBwZGV2LT52cGNpLT5tc2l4Ow0KKyAgICBzdHJ1Y3QgdnBjaV9oZWFkZXIgKmhlYWRlciA9ICZw
ZGV2LT52cGNpLT5oZWFkZXI7DQorICAgIHVuc2lnbmVkIGludCBpLCBqOw0KKyAgICBpbnQgcmM7
DQorDQorICAgIC8qIFJlbW92ZSBhbnkgTVNJWCByZWdpb25zIGlmIHByZXNlbnQuICovDQorICAg
IGZvciAoIGkgPSAwOyBtc2l4ICYmIGkgPCBBUlJBWV9TSVpFKG1zaXgtPnRhYmxlcyk7IGkrKyAp
DQorICAgIHsNCisgICAgICAgIHVuc2lnbmVkIGxvbmcgc3RhcnQgPSBQRk5fRE9XTih2bXNpeF90
YWJsZV9hZGRyKHBkZXYtPnZwY2ksIGkpKTsNCisgICAgICAgIHVuc2lnbmVkIGxvbmcgZW5kID0g
UEZOX0RPV04odm1zaXhfdGFibGVfYWRkcihwZGV2LT52cGNpLCBpKSArDQorICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIHZtc2l4X3RhYmxlX3NpemUocGRldi0+dnBjaSwgaSkg
LSAxKTsNCisNCisgICAgICAgIGZvciAoIGogPSAwOyBqIDwgQVJSQVlfU0laRShoZWFkZXItPmJh
cnMpOyBqKysgKQ0KKyAgICAgICAgew0KKyAgICAgICAgICAgIGNvbnN0IHN0cnVjdCB2cGNpX2Jh
ciAqYmFyID0gJmhlYWRlci0+YmFyc1tqXTsNCisNCisgICAgICAgICAgICBpZiAoIHJhbmdlc2V0
X2lzX2VtcHR5KGJhci0+bWVtKSApDQorICAgICAgICAgICAgICAgIGNvbnRpbnVlOw0KKw0KKyAg
ICAgICAgICAgIHJjID0gcmFuZ2VzZXRfcmVtb3ZlX3JhbmdlKGJhci0+bWVtLCBzdGFydCwgZW5k
KTsNCisgICAgICAgICAgICBpZiAoIHJjICkNCisgICAgICAgICAgICB7DQorICAgICAgICAgICAg
ICAgIGdwcmludGsoWEVOTE9HX1dBUk5JTkcsDQorICAgICAgICAgICAgICAgICAgICAgICAiJXBw
OiBmYWlsZWQgdG8gcmVtb3ZlIE1TSVggdGFibGUgWyVseCwgJWx4XTogJWRcbiIsDQorICAgICAg
ICAgICAgICAgICAgICAgICAgJnBkZXYtPnNiZGYsIHN0YXJ0LCBlbmQsIHJjKTsNCisgICAgICAg
ICAgICAgICAgcmV0dXJuIHJjOw0KKyAgICAgICAgICAgIH0NCisgICAgICAgIH0NCisgICAgfQ0K
Kw0KKyAgICByZXR1cm4gMDsNCit9DQorDQogaW50IHZwY2lfbWFrZV9tc2l4X2hvbGUoY29uc3Qg
c3RydWN0IHBjaV9kZXYgKnBkZXYpDQogew0KICAgICBzdHJ1Y3QgZG9tYWluICpkID0gcGRldi0+
ZG9tYWluOw0KZGlmZiAtLWdpdCBhL3hlbi9kcml2ZXJzL3ZwY2kvcHJpdmF0ZS5oIGIveGVuL2Ry
aXZlcnMvdnBjaS9wcml2YXRlLmgNCmluZGV4IDI5MDdmNmI0MGYuLmExNjNlZmU4ZmYgMTAwNjQ0
DQotLS0gYS94ZW4vZHJpdmVycy92cGNpL3ByaXZhdGUuaA0KKysrIGIveGVuL2RyaXZlcnMvdnBj
aS9wcml2YXRlLmgNCkBAIC04Nyw2ICs4Nyw4IEBAIHZvaWQgY2ZfY2hlY2sgdnBjaV9od193cml0
ZTE2KA0KICAgICBjb25zdCBzdHJ1Y3QgcGNpX2RldiAqcGRldiwgdW5zaWduZWQgaW50IHJlZywg
dWludDMyX3QgdmFsLCB2b2lkICpkYXRhKTsNCiANCiAjaWZkZWYgX19YRU5fXw0KK2ludCB2cGNp
X3JlbW92ZV9tc2l4X3JlZ2lvbnMoY29uc3Qgc3RydWN0IHBjaV9kZXYgKnBkZXYpOw0KKw0KIC8q
IE1ha2Ugc3VyZSB0aGVyZSdzIGEgaG9sZSBpbiB0aGUgcDJtIGZvciB0aGUgTVNJWCBtbWlvIGFy
ZWFzLiAqLw0KIGludCB2cGNpX21ha2VfbXNpeF9ob2xlKGNvbnN0IHN0cnVjdCBwY2lfZGV2ICpw
ZGV2KTsNCiANCg0KLS0gDQoyLjU2LjENCg==

