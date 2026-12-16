Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D403606A326
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=d0TmmDQp
Received: from list by lists.xenproject.org with outflank-mailman.1534202.1715693 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdnsA-0006cK-8H; Wed, 16 Dec 2026 12:12:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534202.1715693; Wed, 16 Dec 2026 12:12:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdnsA-0006b2-23; Wed, 16 Dec 2026 12:12:42 +0000
Received: by outflank-mailman (input) for mailman id 1534202;
 Wed, 16 Dec 2026 12:12:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xdns9-0006Wh-0w
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 12:12:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdns8-003OCA-DG
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:12:40 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b228038-bab6-0a2a0a5309dd-0a2a4508e6bc-6
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:12:40 +0100
Received: from [52.101.65.87]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b228034-f659-0a2a45080019-3465415717f4-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:12:40 +0100
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com (2603:10a6:10:471::7)
 by DB4PR03MB10106.eurprd03.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 12:12:34 +0000
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e]) by DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 12:12:34 +0000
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
 b=vV2IpsezSnhBWIRS6+LPHhK9FAf35FhUFMG4IkqnOqoH2U20ioXIRuWDVONg40gF39+50m9pDb1iDnpqcC51sk/vjBVcaPkiTYW9Nn8jvrB6LBn99enbX9TiWRmeBwgJRPMqtUggRA0d/TUAMeffZCWBz9go8FDhnDGIlkhM4F45XQIzI2DBoXLr26VdbcN17ytj7ekO8V/hlCROU1Qlzs7PnobQZFs9LvdJ6iYIt6YKjPvSEq08mn/W7njGqO3N5sSboTDtW0BfekOhmb50ED1APzGvr2UgwzvqgU00Hk4hHAhbsYVoOWtHdAMQu78uJmf/lAJ4/ZjrOdKGvRDJQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ixGmyQn4hUl6avHJGuT0L3uIUpKEdgdrceg31s1LaK0=;
 b=CDBhtpPTvMto57+jH4swqxkrf0nvjdvBQzzwif4URYkhEXPBMdesRfNjhEj6Lw5dsjYgYAm/GruWuv1fgVbjsVCeo8HZqzsFwsmQkYJZHWzCsRGWVMpYDu5viJ3mOZr6jiiLmIfMH++mIG8XDC8bV7gSCJ5yk7rsmDge32WgW7v5bpZS1cIyCMs/wozwlJ8x8Px+7Z6mdq/WekbILeszMyXQanEfglDpCybAYjwdjINXr9uAcq2seu89b9KVloqRqxpWYTeAO7J7hoSbbEtWgGB3w88YA6hwt2W29Ngiz+P0fONFzW03qyYiiEkez03Uwg7a9Z3qcVeII2Pn8LpFVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ixGmyQn4hUl6avHJGuT0L3uIUpKEdgdrceg31s1LaK0=;
 b=d0TmmDQpY5ZknaCmi1il6M9Teem4aiDXGsRMdaXP6pPvazn9q6N94vFvTqYSOYtgKR7RGmZB9AEWxeL+DiKO/DPtFuiUq5DWB2IbBgshQeIOgKgqVv7sYmQn0vhYwT3+Poyu/7bQZQLXGP8OQi7gHV4zyjUviTST5ZrGRo6CqPJqXuybaOxQbJH9Ml1B7rUeU+R24mCAJIgHPe8Vmt5apuoc4e4slvab0vUKiQBplL4UfO92DkP2Nn3rNrZZJCWPyklHzcNWxU69I8aPHsypgHQLLHo8kFgyfRZCkVI7l7Gkv1dHRuO72x1EaEaOErks7kcSYHcIVn2iBeEDEifEgQ==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: "stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Mykyta Poturai
	<Mykyta_Poturai@epam.com>, Jason Andryuk <jason.andryuk@amd.com>
Subject: [PATCH v6 5/5] vpci: add SR-IOV support for DomUs
Thread-Topic: [PATCH v6 5/5] vpci: add SR-IOV support for DomUs
Thread-Index: AQHdjVa7IFriax2uwECw2AYuFPLahw==
Date: Wed, 16 Dec 2026 12:12:34 +0000
Message-ID:
 <aef34ac4593a09353d18305bf61b8a0100d9441a.1797418803.git.mykyta_poturai@epam.com>
References: <cover.1797418803.git.mykyta_poturai@epam.com>
In-Reply-To: <cover.1797418803.git.mykyta_poturai@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU0PR03MB9173:EE_|DB4PR03MB10106:EE_
x-ms-publictraffictype: Email
client-request-id: 6f253134-ee98-4e9b-a8a2-13de51aa0e73
request-id: 13c88b23-d5af-468d-e57e-08df5b6dddda
x-ms-office365-filtering-correlation-id: 13c88b23-d5af-468d-e57e-08df5b6dddda
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|261009223027099003|22082099003|38070700021|18002099003|10067099003|261022105027099003|261026121527099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|56012099006|11063799006|6133799003;
x-microsoft-antispam-message-info:
 lqGXf3FejPn6eFwZoW2NK0Wlp7g5SqxQFiJOY9HxUMdVpts8KI38h/IgmNqylFVK78YTZunupd01WcX7KSTVL0DL32hVJ/ldGvG/Us+bg0qnP7LpW77lDs5vgCFgxsClfZZRZ5HAEcmpuGMKjLpmC1AEvNiJmAB68mGM7Okvq+hgB02wcpj3dNywdS9Nmh0RsbevtU3sh2+U9ar+VU4aqvYDBoeWwF5RHJM0HxHD8UcFxXoV/ccR6ukVEEYy+nW64Ppsc07s+7ioqpuiBrJiuPp/PqlSlnHwJvoADa2z6R1P2ERTywnNAe9in/UHyyt2dTGH/eYes9hh11mN8lTPfken8dKfkSgZpj4ik62FU7wKrpxnWx4+BVsriZDn/bhtjvvM/zaBjo4Rvt/v9zbxj/zOj4aDbEoOJ9nIZBdFwmJAhts20G1cZkT1zlzpJhyNkn/2Pxkxx7IiLfzJrVg73XbnzEyv9R1adPwIzbw7LYeTXpryZQzYjKYFgF6YHuKJI/wgAnehzdkd9Xa0HFqmVmQDC5Whnsl4H0+d+aUj/r+EG3zTa1hiWdAomVVsysI4QmX3c5dMP4cfpqC5HO2h1XTkv3PHbDLJws8i2t7StudQuoLB9ZmtogM7q+PX6Q3OTEVQoWnxhhb1q+nGnE/E3XtGeGsPJdH9HrRPsBbjv7enbh8+CYW78Sh0pDr5lz2l/KBBJkF0sML51QG2fDhfFUw5aTHP9kF3K2GPk6BQE54=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261009223027099003)(22082099003)(38070700021)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eGpTWG52NlNHem5jWXorNDF0Y2w3TFFKeFAzVkJuVWx6Q2tZT0pxMlQ0U0RZ?=
 =?utf-8?B?VG50TzV5UFJjaDRLVnFoTnB4S1VhdThIak44cmh5U3dhb2lDN242NVAza2hy?=
 =?utf-8?B?TzdtNGg4bXhHSENUbW5PS3ZvdDIyUnJEQ2FCOGZuYTVUYlczWFBEeGNUc3Zt?=
 =?utf-8?B?a3Z1aW82WHdqU1MyaUNrU1FZWnlEUHVseUlwODRKWnJ6K2NMSWtqR2RnL1Np?=
 =?utf-8?B?cWhidWVQclF3M0xMM2taRmxCVHZJV25sa2FhelN1anFRWDh5dTVNK0wyWEJk?=
 =?utf-8?B?WkNrMXY0cE4wUzh6UTRrbk1mazBRYmo1TDc3OFBWbVdhWjZmV1ovb3FPdkhG?=
 =?utf-8?B?d0g4dTFMejZWSWdrbmNQLzBiNklCVzdKR0IyUUpuQklCd0tjdWJWdkpJMU54?=
 =?utf-8?B?dTBiK09kYTcxcm56aDJndUU4SXErY2lSTU1sUHlaRjVoVFBhbHoyWmx6RS9k?=
 =?utf-8?B?Z3V4MVFQOWhCM09Oai93anZCbzNxY1lvSmFFbHlNbzRuaGlzbFdUcVNDdTQ1?=
 =?utf-8?B?MkYzUHo2enpSZllzTVhGTHFkRWc2OFBadllyZkd0QnZzcllWMm1oOW9mKzk2?=
 =?utf-8?B?aDdKRnVXNlJUeUxwem03alIzN3hERnZTWEVKbTMybGdzcStINkNHUVVOZ0F5?=
 =?utf-8?B?Ym1XdFlaR0VrY3JzbGtkZFd0b2VtMzBXd2F4bENWaktuNzZSWHRvTjlFRkdw?=
 =?utf-8?B?aHVVVXk2aHlmSnFWOG5tZEx6S2tBS2hGYk1rRzdSaVMveGFrWWtEeU1rdHpw?=
 =?utf-8?B?cWRhdThQSjg1SlhYODFQVlU2OGJLVEtNRDQvMkVrcVJQRVg2ZGdLRFJFUmEr?=
 =?utf-8?B?UHBoMXNWYS9naE9DWWJsaXR0WTVybE1DVmhDOFRjWTdPbCs1SzY4MUlJd2tu?=
 =?utf-8?B?TEpGb1FWREcyZTVjdTZvdmQrbkVsMk8xWXRNOXQ0TUZnM1dzdzlPZHRVVkEz?=
 =?utf-8?B?R2RwUVVydFhINy9DdlVzSWZrNHV3Qlg2eGZ6VDNXbWpaall0dEZ0VTcyZzlP?=
 =?utf-8?B?cEIvQWRtaWhDYUloTlV0bjJlRjBvcGFTQ0tSeTRWd2hwZHZkNTZ0MjZ1ZmNV?=
 =?utf-8?B?eVpJejJzcGp2S1lCTU9SSHNCUmtFSHhNVFdjbUw3T1NVTEltN3lWaldYdG1W?=
 =?utf-8?B?bVNyUVRUOVgxWjJ5MVN0bGtqM0prcTk4cDZBUWgxbndsTEFqaDZ3ZjdDUWU4?=
 =?utf-8?B?dThpQ0F3TmdwSXZEMHFrMDlMdmZHV3ZlQmhrWkh2NDloM2dhZ24zeWtxL1R5?=
 =?utf-8?B?VHZDU0J5OFU5dWJmZzZvbEhWTHVma2UyV01VN3p1Z1ZQK3FlRUlDcWlQcE1r?=
 =?utf-8?B?bEwraWNsVmV2eGtSVythY3Y3dGF5cU9qU2ZNQk5lYnNxakUyWk00NHRGamhz?=
 =?utf-8?B?V1dyQlNVc1NnenR2QU5LUUEvRytsZy9ZQnFkTC9kWGVnaWR1Mmt4cm83NW8r?=
 =?utf-8?B?NWFaOHZ5MEkyVjVncTR2cXZ0M3FiZVpmUitQeGgvamUvZ2VYUmZMSU85c1JG?=
 =?utf-8?B?cy9SekM3RkQ1cUMwM3FqQzhFZmxEbmRZU3k5YU9zSnc4WlNtQXhITmNxNzRJ?=
 =?utf-8?B?cjRIVW5WQnBtN0ZXMlFxTzB0alVsRVlGRDIySmcyb3RlckNvZzRzWUVzRGpx?=
 =?utf-8?B?dVkrL3RENFZkeXRuRElCUCtHMjhHamJHelUxc1dwSUVmNHJjM0U3Sng2UVQr?=
 =?utf-8?B?NFpUNy9LKzlwVDZEQjdVNktubEJWWnpoaVJBbnM5R2I4R3NTaGN0WFdOV051?=
 =?utf-8?B?VjJtUmF5QXB0YjF0SUR6TDZsTlh0Nm5aR3BQZVhkT2pEbmhTK2RYN0lLbW5t?=
 =?utf-8?B?c3pFWVhaM2xSMnY4eUQvcStnNlExQkIrZ2hHOGZpcWJDOVZ4aUNERnBiTmZE?=
 =?utf-8?B?Z3YwaGZZbGdNTTQzdkQ0UmVxakxMMmtzaG4rZkMyTzc4WFpONFZHdWdTTDhu?=
 =?utf-8?B?bEtCanVHcEtGd2dOdVJ3eGdiUGp1YnhxU3dSek0yd1laaGtwMis0bDU3K3R2?=
 =?utf-8?B?VksxMldST3dSWEtTUnQ4NEcvQVBhRXdHTXdaajZ3Q2FWQjM1cVNKNEE2cEF1?=
 =?utf-8?B?TlhyM1VDdFc5aVJOSUl5K3ZHalgxSUVvT3NNRjRMdEFad1crKzd1cmVzYm1I?=
 =?utf-8?B?SndrRkUxWE9CNXE1aGpWMk1aT0RrWnJLNS9jMm9QdTBlZUNpMk5RdXR3dzhU?=
 =?utf-8?B?dng0TWhqb2lPZ1BSVHMySzZLZSt6alVUN1BjY0NQcSt5cTl6YlV6bURSQnlC?=
 =?utf-8?B?enRCV3FIOWNvWXBjUG9DVmNlTllWdGF1OUFibWh4K3QvS2ZBZTZWWU40K3Yw?=
 =?utf-8?B?eGgwaDArbm1ITm1jMTNHdXRGSzJ1U3lYdjAvUlBzcmVEcWVHQnkzZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0PR03MB9173.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13c88b23-d5af-468d-e57e-08df5b6dddda
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 12:12:34.0485
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8nRGYfhGsH7EmHsMx5ozltxPNXJzIOMQqgWovrNjVTWsOrMEqShcljTUi6t+9wTHEZIHocHfPPJnPth0ms1HNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR03MB10106
X-purgate-ID: tlsNG-c1860d/1797423160-D755C87B-21D611D5/0/0
X-purgate-type: clean
X-purgate-size: 6090
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogU3Rld2FydCBIaWxkZWJyYW5kIDxzdGV3YXJ0LmhpbGRlYnJhbmRAYW1kLmNvbT4NCg0K
RW11bGF0ZSBndWVzdCBCQVIgcmVnaXN0ZXIgdmFsdWVzIGJhc2VkIG9uIFBGIEJBUiB2YWx1ZXMg
Zm9yIFZGcy4NClRoaXMgYWxsb3dzIGNyZWF0aW5nIGEgZ3Vlc3QgdmlldyBvZiB0aGUgbm9ybWFs
IEJBUiByZWdpc3RlcnMgYW5kIGVtdWxhdGVzDQp0aGUgc2l6ZSBhbmQgcHJvcGVydGllcyBhcyBp
dCBpcyBkb25lIGR1cmluZyBQQ0kgZGV2aWNlIGVudW1lcmF0aW9uIGJ5DQp0aGUgZ3Vlc3QuDQoN
CkV4cG9zZSBWSUQvRElEIHRvIHRoZSBndWVzdC4NCg0KTm90ZSwgdGhhdCBWRnMgUk9NIEJBUiBp
cyByZWFkLW9ubHkgYW5kIGlzIGFsbCB6ZXJvcywgYnV0IFZGIG1heSBwcm92aWRlDQphY2Nlc3Mg
dG8gdGhlIFBGcyBST00gdmlhIGVtdWxhdGlvbiBhbmQgaXMgbm90IGltcGxlbWVudGVkLg0KDQpO
b3RlIHRoaXMgb25seSByZW1vdmVzIG9uZSBvZiB0aGUgZ2FwcyBvbiB0aGUgd2F5IHRvIHZQQ0kg
RG9tVSBzdXBwb3J0Ow0KVkZzIGFyZSBub3QgdXNhYmxlIGluIERvbVVzIHVudGlsIHRoZSByZXN0
IG9mIGl0IGlzIHVwc3RyZWFtLiBUaGUgRG9tVQ0KdGVzdGluZyBiZWhpbmQgdGhpcyBwYXRjaCB1
c2VkIG91dC1vZi10cmVlIHZQQ0kgRG9tVSBwYXRjaGVzLg0KDQpTaWduZWQtb2ZmLWJ5OiBTdGV3
YXJ0IEhpbGRlYnJhbmQgPHN0ZXdhcnQuaGlsZGVicmFuZEBhbWQuY29tPg0KU2lnbmVkLW9mZi1i
eTogTXlreXRhIFBvdHVyYWkgPG15a3l0YV9wb3R1cmFpQGVwYW0uY29tPg0KUmV2aWV3ZWQtYnk6
IEphc29uIEFuZHJ5dWsgPGphc29uLmFuZHJ5dWtAYW1kLmNvbT4NCi0tLQ0KdjUtPnY2Og0KKiBu
byBjaGFuZ2VzDQoNCnY0LT52NToNCiogY29sbGVjdCBSQg0KKiB1c2UgX3AoKSBmb3IgdGhlIGNv
bnN0YW50IHJlZ2lzdGVyIHZhbHVlcw0KKiBsb2FkIHNyaW92X3BvcyBhZnRlciB0aGUgdmZfaW5p
dF9iYXJzKCkgZXJyb3IgY2hlY2sNCiogZHJvcCB0aGUgY2xhc3MvcmV2aXNpb24gaGFuZGxlciwg
YXMgaXQgaXNuJ3QgU1ItSU9WIHNwZWNpZmljDQoNCnYzLT52NDoNCiogZW11bGF0ZSBWSUQvRElE
IGFnYWluDQoqIGFkZCBhIG5vdGUgdG8gY29tbWl0IG1lc3NhZ2UNCg0KdjItPnYzOg0KKiBkb24n
dCBlbXVsYXRlIFZJRC9ESUQgcmVnaXN0ZXJzDQoqIHJlcGxhY2UgaWZkZWYgd2l0aCBJU19FTkFC
TEVEDQoNCnYxLT52MjoNCiogcmVtb3ZlIFZGIHJlZ2lzdGVyIGhhbmRsZXJzIGNvdmVyZWQgYnkg
aW5pdF9oZWFkZXINCiogc2V0IGd1ZXN0IGFkZHIgdW5jb25kaXRpb25hbGx5DQotLS0NCiB4ZW4v
ZHJpdmVycy92cGNpL3NyaW92LmMgfCA1OCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKy0tDQogMSBmaWxlIGNoYW5nZWQsIDU2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25z
KC0pDQoNCmRpZmYgLS1naXQgYS94ZW4vZHJpdmVycy92cGNpL3NyaW92LmMgYi94ZW4vZHJpdmVy
cy92cGNpL3NyaW92LmMNCmluZGV4IGYwN2M4NmUzZWMuLjNhODY1NmIzNjggMTAwNjQ0DQotLS0g
YS94ZW4vZHJpdmVycy92cGNpL3NyaW92LmMNCisrKyBiL3hlbi9kcml2ZXJzL3ZwY2kvc3Jpb3Yu
Yw0KQEAgLTc2LDYgKzc2LDcgQEAgaW50IHZwY2lfdmZfaW5pdF9oZWFkZXIoc3RydWN0IHBjaV9k
ZXYgKnZmX3BkZXYpDQogICAgIGNvbnN0IHN0cnVjdCBwY2lfZGV2ICpwZl9wZGV2Ow0KICAgICBp
bnQgcmMgPSAwOw0KICAgICB1aW50MTZfdCBjdHJsOw0KKyAgICB1bnNpZ25lZCBpbnQgc3Jpb3Zf
cG9zOw0KIA0KICAgICBBU1NFUlQocndfaXNfd3JpdGVfbG9ja2VkKCZ2Zl9wZGV2LT5kb21haW4t
PnBjaV9sb2NrKSk7DQogICAgIEFTU0VSVCh2Zl9wZGV2LT5pbmZvLmlzX3ZpcnRmbik7DQpAQCAt
ODcsOCArODgsNjEgQEAgaW50IHZwY2lfdmZfaW5pdF9oZWFkZXIoc3RydWN0IHBjaV9kZXYgKnZm
X3BkZXYpDQogICAgIGlmICggcmMgKQ0KICAgICAgICAgcmV0dXJuIHJjOw0KIA0KLSAgICBjdHJs
ID0gcGNpX2NvbmZfcmVhZDE2KHBmX3BkZXYtPnNiZGYsDQotICAgICAgICAgICAgICAgICAgICAg
ICAgICAgcGZfcGRldi0+dnBjaS0+c3Jpb3YtPnBvcyArIFBDSV9TUklPVl9DVFJMKTsNCisgICAg
c3Jpb3ZfcG9zID0gcGZfcGRldi0+dnBjaS0+c3Jpb3YtPnBvczsNCisgICAgY3RybCA9IHBjaV9j
b25mX3JlYWQxNihwZl9wZGV2LT5zYmRmLCBzcmlvdl9wb3MgKyBQQ0lfU1JJT1ZfQ1RSTCk7DQor
DQorICAgIGlmICggSVNfRU5BQkxFRChDT05GSUdfSEFTX1ZQQ0lfR1VFU1RfU1VQUE9SVCkgJiYN
CisgICAgICAgICBwZl9wZGV2LT5kb21haW4gIT0gdmZfcGRldi0+ZG9tYWluICkNCisgICAgew0K
KyAgICAgICAgc3RydWN0IHZwY2lfYmFyICpiYXJzID0gdmZfcGRldi0+dnBjaS0+aGVhZGVyLmJh
cnM7DQorICAgICAgICAvKg0KKyAgICAgICAgICogQSBWRidzIFZlbmRvciBhbmQgRGV2aWNlIElE
IHJlZ2lzdGVycyByZWFkIGFzIDB4ZmZmZi4gVGhlIGd1ZXN0IGhhcw0KKyAgICAgICAgICogbm8g
UEYgdG8gc3ludGhlc2lzZSB0aGVtIGZyb20sIHNvIHRha2UgdGhlIHZlbmRvciBmcm9tIHRoZSBQ
RiBhbmQNCisgICAgICAgICAqIHRoZSBkZXZpY2UgZnJvbSBpdHMgU1ItSU9WIGNhcGFiaWxpdHku
DQorICAgICAgICAgKi8NCisgICAgICAgIHVpbnQxNl90IHZpZCA9IHBjaV9jb25mX3JlYWQxNihw
Zl9wZGV2LT5zYmRmLCBQQ0lfVkVORE9SX0lEKTsNCisgICAgICAgIHVpbnQxNl90IGRpZCA9IHBj
aV9jb25mX3JlYWQxNihwZl9wZGV2LT5zYmRmLA0KKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHNyaW92X3BvcyArIFBDSV9TUklPVl9WRl9ESUQpOw0KKw0KKyAgICAgICAg
cmMgPSB2cGNpX2FkZF9yZWdpc3Rlcih2Zl9wZGV2LT52cGNpLCB2cGNpX3JlYWRfdmFsLCBOVUxM
LA0KKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBQQ0lfVkVORE9SX0lELCAyLCBfcCh2
aWQpKTsNCisgICAgICAgIGlmICggcmMgKQ0KKyAgICAgICAgICAgIHJldHVybiByYzsNCisNCisg
ICAgICAgIHJjID0gdnBjaV9hZGRfcmVnaXN0ZXIodmZfcGRldi0+dnBjaSwgdnBjaV9yZWFkX3Zh
bCwgTlVMTCwNCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgUENJX0RFVklDRV9JRCwg
MiwgX3AoZGlkKSk7DQorICAgICAgICBpZiAoIHJjICkNCisgICAgICAgICAgICByZXR1cm4gcmM7
DQorDQorICAgICAgICAvKiBIYXJkY29kZSBtdWx0aS1mdW5jdGlvbiBkZXZpY2UgYml0IHRvIDAg
Ki8NCisgICAgICAgIHJjID0gdnBjaV9hZGRfcmVnaXN0ZXIodmZfcGRldi0+dnBjaSwgdnBjaV9y
ZWFkX3ZhbCwgTlVMTCwNCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgUENJX0hFQURF
Ul9UWVBFLCAxLCBfcChQQ0lfSEVBREVSX1RZUEVfTk9STUFMKSk7DQorICAgICAgICBpZiAoIHJj
ICkNCisgICAgICAgICAgICByZXR1cm4gcmM7DQorDQorICAgICAgICBmb3IgKCB1bnNpZ25lZCBp
bnQgaSA9IDA7IGkgPCBQQ0lfU1JJT1ZfTlVNX0JBUlM7IGkrKyApDQorICAgICAgICB7DQorICAg
ICAgICAgICAgc3dpdGNoICggcGZfcGRldi0+dnBjaS0+c3Jpb3YtPnZmX2JhcnNbaV0udHlwZSAp
DQorICAgICAgICAgICAgew0KKyAgICAgICAgICAgIGNhc2UgVlBDSV9CQVJfTUVNMzI6DQorICAg
ICAgICAgICAgY2FzZSBWUENJX0JBUl9NRU02NF9MTzoNCisgICAgICAgICAgICBjYXNlIFZQQ0lf
QkFSX01FTTY0X0hJOg0KKyAgICAgICAgICAgICAgICByYyA9IHZwY2lfYWRkX3JlZ2lzdGVyKHZm
X3BkZXYtPnZwY2ksIHZwY2lfZ3Vlc3RfbWVtX2Jhcl9yZWFkLA0KKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHZwY2lfZ3Vlc3RfbWVtX2Jhcl93cml0ZSwNCisgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBQQ0lfQkFTRV9BRERSRVNTXzAgKyBpICog
NCwgNCwgJmJhcnNbaV0pOw0KKyAgICAgICAgICAgICAgICBpZiAoIHJjICkNCisgICAgICAgICAg
ICAgICAgICAgIHJldHVybiByYzsNCisgICAgICAgICAgICAgICAgYnJlYWs7DQorDQorICAgICAg
ICAgICAgZGVmYXVsdDoNCisgICAgICAgICAgICAgICAgcmMgPSB2cGNpX2FkZF9yZWdpc3Rlcih2
Zl9wZGV2LT52cGNpLCB2cGNpX3JlYWRfdmFsLCBOVUxMLA0KKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIFBDSV9CQVNFX0FERFJFU1NfMCArIGkgKiA0LCA0LCBfcCgwKSk7
DQorICAgICAgICAgICAgICAgIGlmICggcmMgKQ0KKyAgICAgICAgICAgICAgICAgICAgcmV0dXJu
IHJjOw0KKyAgICAgICAgICAgICAgICBicmVhazsNCisgICAgICAgICAgICB9DQorICAgICAgICB9
DQorICAgIH0NCiANCiAgICAgaWYgKCAocGZfcGRldi0+ZG9tYWluID09IHZmX3BkZXYtPmRvbWFp
bikgJiYgKGN0cmwgJiBQQ0lfU1JJT1ZfQ1RSTF9NU0UpICkNCiAgICAgew0KLS0gDQoyLjU2LjEN
Cg==

