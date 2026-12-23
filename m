Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC30606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 23:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=W4melgHG
Received: from list by lists.xenproject.org with outflank-mailman.1547151.1722126 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgVXv-0000HG-BX; Wed, 23 Dec 2026 23:14:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547151.1722126; Wed, 23 Dec 2026 23:14:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgVXv-0000H9-8q; Wed, 23 Dec 2026 23:14:59 +0000
Received: by outflank-mailman (input) for mailman id 1547151;
 Wed, 23 Dec 2026 23:14:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xgVXt-0000H3-FZ
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 23:14:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgVXs-009yvH-RD
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 00:14:56 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2c557e-8faa-0a2a0a5109dd-0a2a4508adf2-38
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 00:14:56 +0100
Received: from [52.101.70.89]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2c55f0-f659-0a2a45080019-34654659b045-4
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 00:14:56 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by GV2PR03MB11502.eurprd03.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 23:14:53 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 23:14:53 +0000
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
 b=ekzVcxe+RR3JOAFh6ELBAu8AEP2iQdeDzjszCe3w6xivOtsc/kKDn65+I8pLVMXicCfjRf2na1dDR0BcEX3XLahSXGwwNAZOlU9dGT82WJLWbpqgkOVtuOCEIOEY8OGYsVgUHqRRyNpLr/dbvB4IP9LePyCd3+4SysSjXuZc5IhFn8hGeNFNR9/zFackr+AAFQZT0ivmzKyQaVfbLltkdMpNapQvLOUJtw3+Mq/IoyNb95ZTOVBlCM0IDsoxYNRLCmXXcKNsuTvCBdwqP5rq24X0Sf45UdSOnDSSBg/+0HKEvjWwtYax03V3iqTH/7Vy193TXpEzT3YYNZebEWMVAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nmvhCqN//FKTBwyEkAuUi8hCCRsZKcXRbRS6EoSL+Wg=;
 b=FbSjqoBQ00tyCq6endRCIdz/3m6p+1cEtBhJWp81nzzfyhSRWzlf7puIktjJ/1hEGo5QPj+mPulw/LPPUW5nfvJ/Tws0yMS46Navw7z4tdacVFoYeCUZzu3WDe3IEtBwU12KWwuJrneoO7/1YGD4NoPewUJN2L+Hhb4XffeKjWF/XyzgZsggLs6kGWIugLaWuJyYZvb/+aG3OB4jOzXl6Stahv7r6+e/iIJ3Iwwp7w3X4rL9vvPTFc4D4LFaST1wF0xV4nZ9Dic1Qro1l8JxnkpNnwjsW/CAhyv7HqzHUMY/VrEayGhXicLFfmxvQQQwhAV2jU7dxhPQehItCcJx0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nmvhCqN//FKTBwyEkAuUi8hCCRsZKcXRbRS6EoSL+Wg=;
 b=W4melgHGcmoKZSeEOxN/QqFXpeDs7FYjsuaLwbfHlrz1r4m9X1hrtrzeDguKOdvv1mwqCniLc6iQSUbk6owcTM0nLk34wlzad+d6YR56dVbTXk/0bVeShacvV9Yh9bc3ZLyRlo/CyZl1KaTT4pHl7ld24XoThLjIyySPVaGvvgD1k0FxphmbKtL5v+Xoi1z8hEMJod228nGqAvkOjeeB7VA+l6QYcOIbVjTVhlLJAIrzNtX7LWZrlbiwdbuETNz8smtXEOlQ/2JqgRyCDWbpu1+ekhAL7BxPxZhR3c4OE5i8teioKXG2FgdvcZhxowefwVkJfKYpeIKigb7EASIW0w==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Mykyta Poturai
	<Mykyta_Poturai@epam.com>, Jens Wiklander <jenswi@kernel.org>
Subject: [PATCH] xen/arm: allow CPU hotplug with TEE mediators
Thread-Topic: [PATCH] xen/arm: allow CPU hotplug with TEE mediators
Thread-Index: AQHdkzNqqHmmiSx9j0WxrGht45VycA==
Date: Wed, 23 Dec 2026 23:14:53 +0000
Message-ID: <20261223231443.1115626-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|GV2PR03MB11502:EE_
x-ms-publictraffictype: Email
client-request-id: 0d2a4bd5-0c39-46b0-8c96-8340b24e1909
request-id: dd53861f-2679-4073-e752-08df614a8d5a
x-ms-office365-filtering-correlation-id: dd53861f-2679-4073-e752-08df614a8d5a
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|7416014|18002099003|38070700021|261102123227099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 QYfkPE3h3hwtS2qbHo2WYZolqJ4V7BJ68wC4DDIZr36HQIQL3PNghEzsNcKBxqlXIr8jJ+lgUJvdPJfdD5Y2fJzkh1k+gK4c5VgjSnVAZv6Zr6fRzv9OIhwj2ct1oQknj3fRNWk6QRn/oD3FfREV63aA0YZ68DozP/PiPNKSph9sUC/0n3RuOqLejpuPeSBpA/PuzxEF63Y+VAj3qsF1ead4YNUXfLJbLy8a0iFKz/iwgzWTAgBriRagBmVX4ayqkkACuBY8i1K4kfZ7fBzBWWiqpT0lWUXlD6/wgTgBgyOguzRcEPBMgAOwU7uIB8iMTefmDfS1Ie2MXza/qn3ftdl15W9eyXP0hvoYItvfTp9vi3ATGJF6qCpy8Z9jrpdrEckH75fn7gMDkXdT5CLFyivv852KiyAiwMNYhBpOVHM4HkJA4otjPaklU9jpvSrp5t1DS+ZRGrSY+a1kKvIxg8eNKhB/Pqg38EX/S0XhgP+fotnxCfgpvMb6Y76J6Bi6beZchsZBZSCB/i57zUaPy82cQzSIiESbXwGUZf+0ycK7pyVXex2HRP8UWlqvDgCxgr0XTUFhrDU1bQVWXFlbyRJ0wQNl99/PnfVm9diFPy/bJOoTWc60SkyS/lATwkJiDuDecJfyBbFSebHDM/xUFc8qazfzTN/GCNkRHMKNuy+QA38DtURCnETUjZwZebP26dpRn321o7BS0M/Dsuyvh1jQhGEIDr+yhUADOW500Y8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(7416014)(18002099003)(38070700021)(261102123227099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VE4ydjZTQkNlMjNhY0pybit5Q2krRnlRVHV3MDFlbjlXM21KZ0FrcmJrdS9B?=
 =?utf-8?B?bER5Q0RTOW1yMDZUUmJYd1hyV2JsQnZRUEtMT3o3NE82R0tnQ1dKRnNSalZ2?=
 =?utf-8?B?Y1hqVW1kNit0TUFDQ3kyN3o3ZlVRdElOclVGUFdpODJwVjlQWTJuZWFwczVk?=
 =?utf-8?B?aDlUbjk0d01HR05ZVFF5ZzRGRmNLWjBMR0pPOWVYdVhpQkdZR1oxSjJrdnVu?=
 =?utf-8?B?c1dvelFHTFlnYkhsN0JyV00veEhwQXk2M1JQTkxGaEJvU2FWRG1YNmtOWUVZ?=
 =?utf-8?B?WG13YjFEdXdhdFl4dFFKVFYzRFVCWTVqQndhdnZ3Nnh6ZFM4YWRYTncyRzlp?=
 =?utf-8?B?QU1WL1JIcTNCazlleXFEZXpmNDVEU2Q1TmJOM1UzemVIMnFFa2VMOVNkNStT?=
 =?utf-8?B?RFo4czAvbzl4TFZMRnp6STQyUkY4bzQvaEN0dWUvYXhmRCt4MEIzd0R2cGJ6?=
 =?utf-8?B?OUVwNEUxcStZTzFuZG9INkZNcDRhSWlFcnRqcHlFM1AvZXFDbHBCcXg5dTFH?=
 =?utf-8?B?dmc4ZGVMNURtQXN1ejhHY3MrTWQxQmMyQzJkbnk2SmNjWHYvMlZ4ZGJJcXBj?=
 =?utf-8?B?OUNFb2FJWUJqaXZUZWpOeTJ5RkE2UjhwRVNPWDVrL3VkOHA5MGJ1ZHlrMVB6?=
 =?utf-8?B?RHhQS2JLU015QkhOSkxVdGkzOEZxRjBZMmNLT2hHVTJpbmZlbGRQZENmY3N6?=
 =?utf-8?B?RFphblluMDdFNTVDTlBLQ0E1STZMbjdKNnZpQnBuOXErczJsUG0wcUZPQkF2?=
 =?utf-8?B?ZmVtdG55dVBNb3lUbkVSRUlkbzJJeWtwTHZnVlRhelFmVlQxVC9Bcmhzbmkz?=
 =?utf-8?B?UTZ5TFlhNHI1ZmtUU1ZFMzY2cXc4RG5FZzlpWFY0b1pkZGZRQ0ZBQnVCWEpu?=
 =?utf-8?B?ZmQ4U3JqTTJqMlpOYzJFQkViN3BtUHVGWitBUmxrVHc1TXJYZ0FGeUJ5ekc5?=
 =?utf-8?B?eTRrbWJXbCtMN1lMbkhjdlpUcGt3ZlJXTStxZXU5OEpWYWh4dHlGRDN0aTha?=
 =?utf-8?B?UVkyeFdzZmZQcHNMbnora0ZRT3dJc3RqbGlKMVhOYkFyYlpnZTVBS3JHRnhj?=
 =?utf-8?B?ZmR4d3lQZE5jUWQ2YTZyczlJN3BjYy94VXA3RURuZWVMZFlSSEFUcmNnNDRs?=
 =?utf-8?B?YktHQSthQTdTV1VOOFZ3dGxQQnJPM2Uwb3d5anEwNS9KSjNCcDhUVm80TUdN?=
 =?utf-8?B?UmkyVnBGeEZoZGZWSk4zclZ3cDZFRHF2OXM3aVBlaXlJa3RJZkJ5ckFIdjFL?=
 =?utf-8?B?Y2sraWdhMnZjU3hZbDlHQjJxNC9LNHZrNGMxLytHa05lZEtCZVlXMWZraXp4?=
 =?utf-8?B?dlgzTXZNMDd4NmFxMmIrdFVqZEZyWWI2R0RpNnM0TEpLQzladWREWXR1L3JF?=
 =?utf-8?B?bkpGa0hmTEtNV0F5SEh0Nzh2eGpGNW1CdjY2SUp3NXBEcGNyN2h1MWJJV2M1?=
 =?utf-8?B?QXVyd1AzYllqQjJHOU1IRGljcGs1eG45RjQ3UGptWEV4MSsyWUQrRVczaTJh?=
 =?utf-8?B?RXdIZW54V3lXelg1K3F2RVRnYzBHeG8rN1NMUkw1UWZTMGFDdVhTdUxIbTl5?=
 =?utf-8?B?TjlzMXgyNkZ5djU2YmFhbDUzbVQzanVNOWtENis5SjlVRmtxV2U2eFBHSjBs?=
 =?utf-8?B?QkwvemZmbTBUcExRWkl1UU5XdCtLdTlWMGQ2WjJQU085TGFBYmNScDUxZHFj?=
 =?utf-8?B?U2RXWFdxcHkyMHJ6MnVVaHZaM2RQRkZqTEtlUk92MTFReXp3d21ETk5Qbi9Y?=
 =?utf-8?B?QUttYi9OSjNnS2grL2dVbHgxMFZJRjNYSVRONzNkWTV2dlA1emdub0pOS1Qz?=
 =?utf-8?B?QXN5cDlVS1YyeWZNTkkvM1FIYTB1QmI2czVpNkFIeVZBRU5rWDVMZnJzOW9V?=
 =?utf-8?B?Zml6RTd5eHV1NlhNN1JRK1h5N0NTNHBOeFMvMHc5M2hYRDBzV1p6MDVVaVRI?=
 =?utf-8?B?ZVlTWFk3aG1WaHplSE0rMmU3SW5Edm14SnlPK2NCN0VCRWNjSFE0TDVsTS9P?=
 =?utf-8?B?ZnY4MEg5K1J4VEt2SU5GSC9zMWVVTUF5KzFadkpmTkgyeFR4anNsMDFzSWMx?=
 =?utf-8?B?dFdOWTh6OE42Zjl5WWhrSDZ0bmlvaE4rNGdxK2pWcWdSWk9obnEyU2RrbTkx?=
 =?utf-8?B?Tnk0ZWhBSlFzYTNJb00vVTdQZ1E0UklzMmFWS3hPbzlLcEhIaWEzcTFWU0pX?=
 =?utf-8?B?dTZYL1lQU2ltU2huOEsycmh5T3Z0aW5WQkUyVmZUQ256U2FEQ01jYXF1R3NS?=
 =?utf-8?B?aGJZa0VwelhHR1dMZjBEcHRtNHNvSTYvSDNXZ3FVOVpjdzRSc0tTNTVEbU9U?=
 =?utf-8?B?NEdUa3BPSG9jYW1PcDFsWXgrcWlqbjBCd0R0eXhxQWhxSnptdnRzdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd53861f-2679-4073-e752-08df614a8d5a
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 23:14:53.6375
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZJtEF+TLdKhBylJl4byudKxejx4Myr6XqMmE7RaZBqjyrYGymFPPaEiXr32ZdttHcvh9oShDJG7joe9IuN3Wxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR03MB11502
X-purgate-ID: tlsNG-c1860d/1798067696-DFCD387B-7D7023A0/0/0
X-purgate-type: clean
X-purgate-size: 3236
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q29tbWl0IGZhMGMzZTA3MDdhMyAoInhlbi9hcm06IHRlZToga2VlcCBpbml0X3RlZV9zZWNvbmRh
cnkoKSBmb3INCmhvdHBsdWcgYW5kIHJlc3VtZSIpIGtlcHQgaW5pdF90ZWVfc2Vjb25kYXJ5KCkg
YWZ0ZXIgYm9vdC4gQ29tbWl0DQo5NGQwODQ1MTM4NzYgKCJ4ZW4vYXJtOiBmZmE6IGZpeCBub3Rp
ZmljYXRpb24gU1JJIGFjcm9zcyBDUFUNCmhvdHBsdWcvc3VzcGVuZCIpIHN3aXRjaGVkIHRoZSBG
Ri1BIGludGVycnVwdCB0byBhIHN0YXRpYyBwZXItQ1BVDQphY3Rpb24sIGFuZCByZW1vdmVzIGFu
ZCByZXN0b3JlcyB0aGUgU0dJIGhhbmRsZXIgYWNyb3NzIENQVSBvZmZsaW5lDQphbmQgb25saW5l
LiBUaGUgT1AtVEVFIG1lZGlhdG9yIGRvZXMgbm90IHJlZ2lzdGVyIHBlci1DUFUgaW50ZXJydXB0
cy4NCg0KRHJvcCB0aGUgIVRFRSBjaGVjayBvbiBBcm02NCBhbmQgdXBkYXRlIHRoZSBDUFUgaG90
cGx1ZyBkb2MuDQoNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVw
YW0uY29tPg0KLS0tDQpPbiBBcm0gRlZQLCBGRi1BIG5vdGlmaWNhdGlvbnMgd29ya2VkIGJlZm9y
ZSwgZHVyaW5nIGFuZCBhZnRlciAyMA0KQ1BVIG9mZmxpbmUvb25saW5lIGN5Y2xlcy4gVGhlIE9Q
LVRFRSB0ZXN0IHBhc3NlZCAyMCBjeWNsZXMgd2l0aA0KdGhlIHNlcGFyYXRlIG9wdGVlX3Byb2Jl
KCkgZml4Lg0KDQogZG9jcy9taXNjL2NwdS1ob3RwbHVnLnR4dCB8IDcgKystLS0tLQ0KIHhlbi9h
cmNoL2FybS9LY29uZmlnICAgICAgfCAyICstDQogMiBmaWxlcyBjaGFuZ2VkLCAzIGluc2VydGlv
bnMoKyksIDYgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS9kb2NzL21pc2MvY3B1LWhvdHBs
dWcudHh0IGIvZG9jcy9taXNjL2NwdS1ob3RwbHVnLnR4dA0KaW5kZXggZTFiNDc0Y2E2OS4uNTgx
NDIxYzU0MiAxMDA2NDQNCi0tLSBhL2RvY3MvbWlzYy9jcHUtaG90cGx1Zy50eHQNCisrKyBiL2Rv
Y3MvbWlzYy9jcHUtaG90cGx1Zy50eHQNCkBAIC0zNiwxNiArMzYsMTMgQEAgT24gQXJtNjQgY3B1
IGhvdHBsdWcgaXMgY3VycmVudGx5IG5vdCBjb21wYXRpYmxlIHdpdGggdGhlIElUUzogdGhlIHBl
ci1DUFUgTFBJDQogcGVuZGluZyB0YWJsZSBhbmQgR0lDUl9DVExSLkVuYWJsZUxQSXMgYXJlIHNl
dCB1cCBvbmNlIGF0IGJvb3QgYW5kIGFyZSBub3QNCiByZS11c2FibGUsIHNvIG9ubGluaW5nIGEg
cENQVSBhIHNlY29uZCB0aW1lIGZhaWxzLg0KIA0KLU9uIEFybTY0IGl0IGlzIGFsc28gbm90IGNv
bXBhdGlibGUgd2l0aCB0aGUgRkZBIGFuZCBURUUgbWVkaWF0b3JzLCBhcyBib3RoIHVzZQ0KLW5v
bi1zdGF0aWMgSVJRIGFjdGlvbnMuDQotDQogQ29uZmlndXJhdGlvbg0KIC0tLS0tLS0tLS0tLS0N
CiANCiBDUFUgaG90cGx1ZyBzdXBwb3J0IGluIFhlbiBpcyBjb250cm9sbGVkIGJ5IHRoZSBDT05G
SUdfQ1BVX09OTElORV9PRkZMSU5FDQogS2NvbmZpZyBvcHRpb24sIHdoaWNoIHJlcXVpcmVzIEVY
UEVSVCBhbmQgZGVwZW5kcyBvbiBIQVNfQ1BVX09OTElORV9PRkZMSU5FLg0KLUhBU19DUFVfT05M
SU5FX09GRkxJTkUgaXMgc2VsZWN0ZWQgYnkgeDg2LCBhbmQgYnkgQXJtNjQgd2hlbiBuZWl0aGVy
IElUUyBub3INCi1URUUgc3VwcG9ydCBpcyBlbmFibGVkLiBUaGUgb3B0aW9uIGlzIGVuYWJsZWQg
YnkgZGVmYXVsdCBvbiB4ODYgYW5kIGRpc2FibGVkDQorSEFTX0NQVV9PTkxJTkVfT0ZGTElORSBp
cyBzZWxlY3RlZCBieSB4ODYsIGFuZCBieSBBcm02NCB3aGVuIElUUyBzdXBwb3J0DQoraXMgZGlz
YWJsZWQuIFRoZSBvcHRpb24gaXMgZW5hYmxlZCBieSBkZWZhdWx0IG9uIHg4NiBhbmQgZGlzYWJs
ZWQNCiBieSBkZWZhdWx0IG9uIEFybTY0Lg0KIA0KIFRoZSB4ZW4taHB0b29sIHVzZXJzcGFjZSB0
b29sIGlzIGJ1aWx0IHVuY29uZGl0aW9uYWxseS4NCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0v
S2NvbmZpZyBiL3hlbi9hcmNoL2FybS9LY29uZmlnDQppbmRleCA5Yjc0NGU1MDEyLi43N2EyMDUw
MGIyIDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL0tjb25maWcNCisrKyBiL3hlbi9hcmNoL2Fy
bS9LY29uZmlnDQpAQCAtNyw3ICs3LDcgQEAgY29uZmlnIEFSTV82NA0KIAlkZWZfYm9vbCB5DQog
CWRlcGVuZHMgb24gIUFSTV8zMg0KIAlzZWxlY3QgNjRCSVQNCi0Jc2VsZWN0IEhBU19DUFVfT05M
SU5FX09GRkxJTkUgaWYgIUhBU19JVFMgJiYgIVRFRQ0KKwlzZWxlY3QgSEFTX0NQVV9PTkxJTkVf
T0ZGTElORSBpZiAhSEFTX0lUUw0KIAlzZWxlY3QgSEFTX0RPTUFJTl9UWVBFDQogCXNlbGVjdCBI
QVNfRkFTVF9NVUxUSVBMWQ0KIAlzZWxlY3QgSEFTX1NZU1RFTV9TVVNQRU5EIGlmICFNUFUgJiYg
VU5TVVBQT1JURUQNCi0tIA0KMi41My4wDQo=

