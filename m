Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F29606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ty9e1GiD
Received: from list by lists.xenproject.org with outflank-mailman.1512584.1704610 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ7yw-0003A3-Ot; Thu, 03 Dec 2026 14:40:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512584.1704610; Thu, 03 Dec 2026 14:40:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ7yw-00039w-M9; Thu, 03 Dec 2026 14:40:22 +0000
Received: by outflank-mailman (input) for mailman id 1512584;
 Thu, 03 Dec 2026 14:40:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xZ7yv-00039q-Hh
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 14:40:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ7yu-00FGmc-U5
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 15:40:20 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b117f4c-8faa-0a2a0a5109dd-0a2a450b9d20-44
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 15:40:20 +0100
Received: from [52.101.65.101]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b117f54-b7e8-0a2a450b0019-34654165c861-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 15:40:20 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by DU2PR03MB8024.eurprd03.prod.outlook.com
 (2603:10a6:10:2df::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:40:15 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 14:40:15 +0000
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
 b=u41Pt9GKnMrwH9ZhnNA1IalkHUO0+tpohOmI/LgpnBaEj+EnW+3/tPfyXmlRVBediGJAwjuxYagBh9couR7z4CuEWAX7JXy3S7nH4IuiIZ+8hrC/d0ByriKWawVJI5eQ0x1bXPa4Oh3QIRPV2SBAnKVRNdrGjTe60PM955KiNdHmDGmAxzCJWK6W1DUkg5DFgZMkO/FdFlP5xiaD37KvvGK92BZkilr0HwfLIC+Hx01oAgADDhYnPwww2PsnDIwdj558EZq8yrPwTRhYc7biFpsf2AcFxH0+V0W9Rre5R6FFNs2JYE7T26U9OvXSHqvzXO1EumAe5QJrATFKCO0EyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4IEUYyE7+17jEsTC9HGGfnUYA9I7DAUp1XCkowZ28lQ=;
 b=IJeJhx/h5Fbndt/7LzPujcXLJP3XnQ5h2w1Ly6Kq/p/EWSnVVleEq/ZDhx1Mr+oZlfA0x3hYE7MGeeWte5LERdUh94RKyjlRELygpO+rtTGuv5gOiW4Mdaim6WDawHLRLTixsBjcm8QkW8i72Hj2F/lH9CqCN62sZyN39ZEd8D2WUbA5pEL1EKvRoCHHEb/t0kDh5TQHefXpOWXJn0fFk9gS9cFtaFsoeMNN36F9tX/GIXQraIV2WAZus3BCzLfQrbTIMzJge/ll/3z78OJWwaJtpp2BuHskLvPnUipIS7utOVCihgyueGQxmHFLZOE72Ui1h9AZBDpomRz07F012g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4IEUYyE7+17jEsTC9HGGfnUYA9I7DAUp1XCkowZ28lQ=;
 b=ty9e1GiD9OCR6KXCU23ogPO0dYbWHm/EkQhgs8Dw/pBTzUPvBGfp7ObttAq/epVF6ft4IWUB4/kMMQ8lubUvmbCbDPOq15Hc/cW6tojH48JeY+CzvGJg+r9kvEc2nLBEzBfH2oycgvs2fLZ0wT22dPRBSDClajBP97ztEFrTElDuUr2rioTruKMRaGivYOxmtKybSyJGu5xPSyAg3Y9wkuXcrl5HhN32XWtF3ICvvwhVRV6YUajWxMBYUIwEFDASAOu8Eu4IOkfytqaLIGH5YS40+LGee7mdkUSr8B4t9ZawWlEYcyXWvaYNJRkJVjWUc/dVdtWW4/SGCUJHRk66sg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Bertrand Marquis <bertrand.marquis@arm.com>, Rahul Singh
	<rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>, Oleksandr Tyshchenko
	<Oleksandr_Tyshchenko@epam.com>
Subject: [PATCH v3] arm/smmuv3: clean stream tables for non-coherent hardware
Thread-Topic: [PATCH v3] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Index: AQHdgzQ1vuJGlfBptEy6U9vhdiiBPg==
Date: Thu, 3 Dec 2026 14:40:14 +0000
Message-ID: <20261203144001.15642-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|DU2PR03MB8024:EE_
x-ms-office365-filtering-correlation-id: 6ec98c16-0897-471d-be56-08df514b57f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|6133799003|18002099003|10067099003|11063799006|56012099006|261026140227099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261102124527099003|38070700021;
x-microsoft-antispam-message-info:
 ZsIFQsA4OMfx64cRnk/sz0+XtgbbsQvdsF/m5eu0zNhIozTxvR76q4m96hL+OMVIRWJLfif2GHwMfyy6eEXKdZMVSQsJbriAEU41ORvkT4Jag6ch7r94g51ZsUcclGa/6L64HAPayiUZzRIBoIi9h4Jgd4iRK7mwbyrT2piUcGXxziWgr34iAGqSKqdxcy7WWmnHsWUKnzcz+wDv9eeLNyInC9tojQAlNxveqk2YqoJrPzxGycEGZaKYU/r0+RvhpzW4vUUmWX1gxtBYbeqxG9UQ4VPalsqrkwshPO0EkmjtlMTdNuZUcC7j+Go/gd7faq/x1i71QzCPMkgmO91C8It7y/9XKZIMPdxVxiltmtTNUHbxSw4BbcdOzzi9xu3nDnco9oNqlhQ+5lcemyZJwa2uHMpMBqnrWnJWgKwfa0ILSx3v298Yyfhr7FVnzU2uZRfuUHgECnSdRsGriqNJcC8yCXlI4rabUZVc22eU1IuGr5bitBvOY8xviUOZUjsAVlHVOSsjCf9K12qV+nHoYBSY+Zt9/mcvuWb10qAVRiBNHA1ottQbZi2tQNBThjbDGFdDp5HiSty3MafkdiGRwCjB7dl8RQpWsAvFtMFt/Wvc1kfuUWfv9E9XrkfFR34VWZ9dS3bDNa3b3jNuXzJtlyVgFMUXzM3ByJsczo4P1N+uhMUoUBdbpi3kV6+UfwEPf375hYoKFfOYP4MOYjye7w==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB3PR0302MB9208.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(6133799003)(18002099003)(10067099003)(11063799006)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261102124527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SVlkSWx0OEhPRStveU1aWUk3T0hJU3hrSTRocXNrRExYUVl4di9ZWlhXa0lU?=
 =?utf-8?B?SHRRNmVJVnBFZ1BwM2ZqbFgzYndpMnFKV2NkMGtGQnd4NmpPamoxcVBQK1N6?=
 =?utf-8?B?SXE5TjdjZDYvV29TTUVmL0hXSERMUWoyWVVlNkNmWStZVU96bm9FYWdLMjZw?=
 =?utf-8?B?YllVYisvQWR0ZDFTY2hHV292MFE4K2FaeEhFSUlkcXczcTNYKzVUUXdDMlpx?=
 =?utf-8?B?Zm92OFozMGJQOGwwQ3kwVGZueUhqWSsyem9saEtBMTdka054dm14VnZGcHVV?=
 =?utf-8?B?UXVkT1JuRStySU9COE9lUUdIVU5vNUFHem9WU2VydWN1K3VRMkhOZ2xJNHZC?=
 =?utf-8?B?aGEvMTNNK1ZtSnRYaXJNYmVPZUpZby9scFVweVdYSTZJR1NlS2xuSmdlSWU1?=
 =?utf-8?B?NHVtNUZ3WENUSlJwb29aNUVsaWNFN1grbXpSdEhoRjVkM05VbmZJT0FYcE10?=
 =?utf-8?B?aUZFbStsK2hoSit4UVQxNXU0Y2RaZTNHMnlRcjVNcGY4T1R6V0JhUHBRSjl6?=
 =?utf-8?B?ODJWZ20wa0g3SEVhcDRCVm03LzE4SHhKYU52bnBHQ2cxbmtQRkR0NXdJRFBv?=
 =?utf-8?B?a2RSd2JMT01wblhadTR4M2doUnpaOURTUTkwQjBnT0ExMEN1MVh6Rk0xUnNz?=
 =?utf-8?B?VzBXdkdveXIySE5mRTRDMWZETXNRZXBDTUdTQXRua1BJY0FTZ2tYVHVja2RJ?=
 =?utf-8?B?YzVwc2RaYUhpVG1VNldKczJMQkEzZWUyK0k2SDR3Yzg5ejdQWlZjc1FRRVF5?=
 =?utf-8?B?aGNJWmpYZFRxcGtLV2Iwb3UxMkp5WmlMd1grZVgyd3pYcVI3VjBSWGhLYU42?=
 =?utf-8?B?cGZwSkpCV2VzK2ltdXRMZkkvb1JReWtuZThmcldndjlXclllVmhQN2ZwUDZ2?=
 =?utf-8?B?bFJJVGI0dnZNaERVZ05UajZDTTRUN0E2N2Z6NzBkb1Z5cnNkVWRUVXFYYmJW?=
 =?utf-8?B?bUc5clZzMVUxOFZOZ3FMN3JkanRWZGdsREUySExJWmdCL1dQb2dJbHFad2Yv?=
 =?utf-8?B?VWp2TmorbzFBcWgvNGFqSUVocHd2MGNnbHNQVmpqY015bXNpMkpXZXdabWlN?=
 =?utf-8?B?UUxEeFFQMG5heUpJaGVKMmlaK0E0a3ZuaitRN3IzM29obmJ4Z0wzQy9WVTky?=
 =?utf-8?B?OHJCTVMwUzZ0OTJRTlJIU1VoVlAram81MDhqa3l1eitwbW9ITDRGclZlcjRw?=
 =?utf-8?B?MHpJOW5YR0hrcmtNUUxvbFBrR3pVZS9Pd0xKS05zK0d2anRXWnI5ZysvdlNN?=
 =?utf-8?B?eHJFQ1JwTU15Ni9NbEZER2JHejdjWE5rYm8yeVBrWjRCRlZ6WkNVL0hhRjdK?=
 =?utf-8?B?SS9qbEJvTkk0UncrMEdIRXROaml0VXBMWjd6VkxNek9WYlZjZHpYVmhVQ1Mw?=
 =?utf-8?B?eDNVemFBd1pzenVlblJjdXBjSDZnWDQzam92eEpoREEya0J5aVlqM29pQmpZ?=
 =?utf-8?B?UFl2L3RWWTk3MC9BcVUzQ2VUVXE5R040dk01SkZTSjBVUHVRa1A3NmVoNUo1?=
 =?utf-8?B?VXFQZWNJbFFoRnBpU0V2VFladlRoV1ZhZW9zUVJIQ1MrQWROUjZrUlpIS0h1?=
 =?utf-8?B?UjB6Ym5aay9UTmkzZ1ljaHdDUW1JMSt1Vy92TkZBTHdkVTFmZG5laWdIWFJx?=
 =?utf-8?B?amNzOGRqTnlSc0ZuMHBrOVd1RFo0ZXpBVE1SMk0yeFdMbGdPK00xZUt6L3lr?=
 =?utf-8?B?cXJRdmVFMDFFdUVxTlRKRjJjME82eHB3T245NTJTaU5IN2FsMTRsRTl5SUQr?=
 =?utf-8?B?aXJNOCtmTGpiTm52bkJrNitSZ1AwUGRaL05pNVJYdk1XclRTaVFzV1FDdlBi?=
 =?utf-8?B?YmV2YnFrVnhVK2R4YjNEM3FrWTIwdy9pdnFRZjZSTUxubjhkMTBHUi9OUGFY?=
 =?utf-8?B?YW55WDI0a2ZmYVdhd2VlYlNDcVAzVTdmRXRNc2tVRkxITzlNN2dENHJPamVC?=
 =?utf-8?B?U1ZzYUJBdjFmTElLdzY2RmRkMGhaY3hUcmVFam5iQ3ZXRldwWFFkWm9oejFZ?=
 =?utf-8?B?SDhGUmZZZ3hVVUVKSGkrditGTmUySjBIbWhkV3hnUWpZWDhqQUFva3llY2Zy?=
 =?utf-8?B?amFGWG5MNUc2M0FJT0pMcGQxNlQ4RnlURFFaWC9ib2ZEeGIrazZjbDllSjl5?=
 =?utf-8?B?SEY5Vmcxa05IR1hmaTNaNUcrRFM2Y2pyMC83ZHJKdTNyYXdkWUNOWjNVQ2tu?=
 =?utf-8?B?NW5mTk5FZCtHU3lIT08zQVAweVpOQ1RqdjY0VDNER1pSSW5qd1JOd01kSEE1?=
 =?utf-8?B?N1FuQ2FKY1JyUWEvL3g3NDZOQVpud1hGQXFMeTB4b1Rya1gzLy9kYWtpS2Nx?=
 =?utf-8?B?NmxjazMzWXAyL0pXR2hjWkY4SWJ3L05laWJGNUlSV1dOK2tmM3Iwdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ec98c16-0897-471d-be56-08df514b57f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 14:40:14.9857
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /XOdLTwgYZD4eiKuZdp1oib2DRnznQ0V8ig9LuTxUwtEL6eotK6z9rS3eaIt3oHjhEdhgUgPUhZQVa1JVukyQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR03MB8024
X-purgate-ID: tlsNG-42698a/1796308820-AA4DB9EA-BFC448A0/0/0
X-purgate-type: clean
X-purgate-size: 6972
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WGVuJ3MgZG1hbV9hbGxvY19jb2hlcmVudCgpIHJldHVybnMgY2FjaGVhYmxlIG1lbW9yeS4gQSBu
b24tY29oZXJlbnQNClNNTVUgY2Fubm90IHNlZSB3cml0ZXMgdGhhdCByZW1haW4gaW4gdGhlIENQ
VSBjYWNoZS4NCg0KT24gT3JhbmdlIFBpIDUgKFJLMzU4OFMpLCBOVk1lIGluaXRpYWxpemF0aW9u
IGZhaWxlZCB3aXRoIENfQkFEX1NUUkVBTUlEDQpmb3IgU0lEIDB4NDEwMCB3aGlsZSB0aGUgQ1BV
IHNhdyBhIHBvcHVsYXRlZCBMMSBkZXNjcmlwdG9yLg0KDQpDbGVhbiBuZXcgc3RyZWFtIHRhYmxl
cyBiZWZvcmUgdXNlLiBDbGVhbiB1cGRhdGVkIFNURSBkYXRhIGluDQphcm1fc21tdV9zeW5jX3N0
ZV9mb3Jfc2lkKCkgYmVmb3JlIGlzc3VpbmcgQ0ZHSV9TVEUgYW5kIENNRF9TWU5DLg0KS2VlcCBi
b3RoIHN5bmMgcG9pbnRzIGFyb3VuZCB0aGUgZHN0WzBdIHVwZGF0ZS4NCg0KQ2xlYW4gdGhlIEwy
IHRhYmxlIGJlZm9yZSB3cml0aW5nIGl0cyBMMSBwb2ludGVyLCB0aGVuIGNsZWFuIHRoZSBwb2lu
dGVyLg0KU2tpcCB0aGVzZSBjYWNoZSBvcGVyYXRpb25zIG9uIGNvaGVyZW50IFNNTVVzLg0KDQpT
ZWUgQXJtIElISSAwMDcwRy5iLCBzZWN0aW9ucyAzLjE1IGFuZCAzLjIxLjMuMS4NCg0KRml4ZXM6
IDQ1MmRkYmUzNTkyYiAoInhlbi9hcm06IHNtbXV2MzogQWRkIHN1cHBvcnQgZm9yIFNNTVV2MyBk
cml2ZXIiKQ0KQXNzaXN0ZWQtYnk6IENvZGV4OkdQVC02LjENClNpZ25lZC1vZmYtYnk6IE15a29s
YSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KUmV2aWV3ZWQtYnk6IE9sZWtzYW5kciBU
eXNoY2hlbmtvIDxvbGVrc2FuZHJfdHlzaGNoZW5rb0BlcGFtLmNvbT4NCi0tLQ0KQ2hhbmdlcyBp
biB2MzoNCi0gUmV1c2UgbDFzaXplIGluIGFybV9zbW11X2luaXRfc3RydGFiXzJsdmwoKSB0byBj
bGVhbiB0aGUgTDEgdGFibGUNCiAgYWZ0ZXIgYXJtX3NtbXVfaW5pdF9sMV9zdHJ0YWIoKSBzdWNj
ZWVkcy4NCg0KQ2hhbmdlcyBpbiB2MjoNCi0gUmVuYW1lIGFybV9zbW11X2NsZWFuX3N0cnRhYigp
IHRvIGFybV9zbW11X2NsZWFuX2RjYWNoZSgpLg0KLSBQYXNzIHRoZSBTVEUgcG9pbnRlciBhbmQg
Y2xlYW4gc2l6ZSB0byBhcm1fc21tdV9zeW5jX3N0ZV9mb3Jfc2lkKCkuDQogIENsZWFuIHRoZSBn
aXZlbiByYW5nZSB0aGVyZSBiZWZvcmUgQ0ZHSV9TVEUgYW5kIENNRF9TWU5DLiBLZWVwIHRoZQ0K
ICBvcmlnaW5hbCBjbGVhbiByYW5nZXMsIGJvdGggc3luYyBwb2ludHMgYXJvdW5kIGRzdFswXSwg
YW5kIHRoZQ0KICBleHBsaWNpdCBjbGVhbmluZyBkdXJpbmcgdGFibGUgaW5pdGlhbGlzYXRpb24u
DQotLS0NCiB4ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9hcm0vc21tdS12My5jIHwgMzAgKysrKysr
KysrKysrKysrKysrKysrKy0tLS0tDQogMSBmaWxlIGNoYW5nZWQsIDI1IGluc2VydGlvbnMoKyks
IDUgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS94ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9h
cm0vc21tdS12My5jIGIveGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYXJtL3NtbXUtdjMuYw0KaW5k
ZXggMjMyZGYyNDIxYy4uNDcyZGQ5NmFkYSAxMDA2NDQNCi0tLSBhL3hlbi9kcml2ZXJzL3Bhc3N0
aHJvdWdoL2FybS9zbW11LXYzLmMNCisrKyBiL3hlbi9kcml2ZXJzL3Bhc3N0aHJvdWdoL2FybS9z
bW11LXYzLmMNCkBAIC02MzcsNiArNjM3LDE0IEBAIHN0YXRpYyBpbnQgYXJtX3NtbXVfY21kcV9p
c3N1ZV9zeW5jKHN0cnVjdCBhcm1fc21tdV9kZXZpY2UgKnNtbXUpDQogfQ0KIA0KIC8qIFN0cmVh
bSB0YWJsZSBtYW5pcHVsYXRpb24gZnVuY3Rpb25zICovDQorc3RhdGljIHZvaWQgYXJtX3NtbXVf
Y2xlYW5fZGNhY2hlKHN0cnVjdCBhcm1fc21tdV9kZXZpY2UgKnNtbXUsDQorCQkJCWNvbnN0IHZv
aWQgKnB0ciwgc2l6ZV90IHNpemUpDQorew0KKwkvKiBYZW4ncyBkbWFtX2FsbG9jX2NvaGVyZW50
KCkgcmV0dXJucyBjYWNoZWFibGUgbWVtb3J5LiAqLw0KKwlpZiAoIShzbW11LT5mZWF0dXJlcyAm
IEFSTV9TTU1VX0ZFQVRfQ09IRVJFTkNZKSkNCisJCSh2b2lkKWNsZWFuX2RjYWNoZV92YV9yYW5n
ZShwdHIsIHNpemUpOw0KK30NCisNCiBzdGF0aWMgdm9pZA0KIGFybV9zbW11X3dyaXRlX3N0cnRh
Yl9sMV9kZXNjKF9fbGU2NCAqZHN0LCBzdHJ1Y3QgYXJtX3NtbXVfc3RydGFiX2wxX2Rlc2MgKmRl
c2MpDQogew0KQEAgLTY0OSw3ICs2NTcsOCBAQCBhcm1fc21tdV93cml0ZV9zdHJ0YWJfbDFfZGVz
YyhfX2xlNjQgKmRzdCwgc3RydWN0IGFybV9zbW11X3N0cnRhYl9sMV9kZXNjICpkZXNjKQ0KIAl3
cml0ZV9hdG9taWMoZHN0LCBjcHVfdG9fbGU2NCh2YWwpKTsNCiB9DQogDQotc3RhdGljIHZvaWQg
YXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZChzdHJ1Y3QgYXJtX3NtbXVfZGV2aWNlICpzbW11LCB1
MzIgc2lkKQ0KK3N0YXRpYyB2b2lkIGFybV9zbW11X3N5bmNfc3RlX2Zvcl9zaWQoc3RydWN0IGFy
bV9zbW11X2RldmljZSAqc21tdSwgdTMyIHNpZCwNCisJCQkJICAgICAgY29uc3QgX19sZTY0ICpk
c3QsIHNpemVfdCBzaXplKQ0KIHsNCiAJc3RydWN0IGFybV9zbW11X2NtZHFfZW50IGNtZCA9IHsN
CiAJCS5vcGNvZGUJPSBDTURRX09QX0NGR0lfU1RFLA0KQEAgLTY1OSw2ICs2NjgsNyBAQCBzdGF0
aWMgdm9pZCBhcm1fc21tdV9zeW5jX3N0ZV9mb3Jfc2lkKHN0cnVjdCBhcm1fc21tdV9kZXZpY2Ug
KnNtbXUsIHUzMiBzaWQpDQogCQl9LA0KIAl9Ow0KIA0KKwlhcm1fc21tdV9jbGVhbl9kY2FjaGUo
c21tdSwgZHN0LCBzaXplKTsNCiAJYXJtX3NtbXVfY21kcV9pc3N1ZV9jbWQoc21tdSwgJmNtZCk7
DQogCWFybV9zbW11X2NtZHFfaXNzdWVfc3luYyhzbW11KTsNCiB9DQpAQCAtNzM2LDcgKzc0Niw4
IEBAIHN0YXRpYyB2b2lkIGFybV9zbW11X3dyaXRlX3N0cnRhYl9lbnQoc3RydWN0IGFybV9zbW11
X21hc3RlciAqbWFzdGVyLCB1MzIgc2lkLA0KIAkJICogdGhlIFNURSByZWdhcmRsZXNzIG9mIHdo
ZXRoZXIgdGhlIG9sZCB2YWx1ZSB3YXMgbGl2ZS4NCiAJCSAqLw0KIAkJaWYgKHNtbXUpDQotCQkJ
YXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZChzbW11LCBzaWQpOw0KKwkJCWFybV9zbW11X3N5bmNf
c3RlX2Zvcl9zaWQoc21tdSwgc2lkLCBkc3QsDQorCQkJCQkJICBTVFJUQUJfU1RFX0RXT1JEUyA8
PCAzKTsNCiAJCXJldHVybjsNCiAJfQ0KIA0KQEAgLTc2Miw5ICs3NzMsOSBAQCBzdGF0aWMgdm9p
ZCBhcm1fc21tdV93cml0ZV9zdHJ0YWJfZW50KHN0cnVjdCBhcm1fc21tdV9tYXN0ZXIgKm1hc3Rl
ciwgdTMyIHNpZCwNCiAJCWRzdFsxXSB8PSBjcHVfdG9fbGU2NChGSUVMRF9QUkVQKFNUUlRBQl9T
VEVfMV9FQVRTLA0KIAkJCQkJCSBTVFJUQUJfU1RFXzFfRUFUU19UUkFOUykpOw0KIA0KLQlhcm1f
c21tdV9zeW5jX3N0ZV9mb3Jfc2lkKHNtbXUsIHNpZCk7DQorCWFybV9zbW11X3N5bmNfc3RlX2Zv
cl9zaWQoc21tdSwgc2lkLCBkc3QsIFNUUlRBQl9TVEVfRFdPUkRTIDw8IDMpOw0KIAl3cml0ZV9h
dG9taWMoJmRzdFswXSwgY3B1X3RvX2xlNjQodmFsKSk7DQotCWFybV9zbW11X3N5bmNfc3RlX2Zv
cl9zaWQoc21tdSwgc2lkKTsNCisJYXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZChzbW11LCBzaWQs
IGRzdCwgc2l6ZW9mKCpkc3QpKTsNCiANCiAJLyogSXQncyBsaWtlbHkgdGhhdCB3ZSdsbCB3YW50
IHRvIHVzZSB0aGUgbmV3IFNURSBzb29uICovDQogCWlmICghKHNtbXUtPm9wdGlvbnMgJiBBUk1f
U01NVV9PUFRfU0tJUF9QUkVGRVRDSCkpDQpAQCAtODA1LDcgKzgxNiwxMCBAQCBzdGF0aWMgaW50
IGFybV9zbW11X2luaXRfbDJfc3RydGFiKHN0cnVjdCBhcm1fc21tdV9kZXZpY2UgKnNtbXUsIHUz
MiBzaWQpDQogCX0NCiANCiAJYXJtX3NtbXVfaW5pdF9ieXBhc3Nfc3RlcyhkZXNjLT5sMnB0ciwg
MSA8PCBTVFJUQUJfU1BMSVQpOw0KKwkvKiBDbGVhbiB0aGUgTDIgdGFibGUgYmVmb3JlIHdyaXRp
bmcgdGhlIEwxIHBvaW50ZXIuICovDQorCWFybV9zbW11X2NsZWFuX2RjYWNoZShzbW11LCBkZXNj
LT5sMnB0ciwgc2l6ZSk7DQogCWFybV9zbW11X3dyaXRlX3N0cnRhYl9sMV9kZXNjKHN0cnRhYiwg
ZGVzYyk7DQorCWFybV9zbW11X2NsZWFuX2RjYWNoZShzbW11LCBzdHJ0YWIsIFNUUlRBQl9MMV9E
RVNDX0RXT1JEUyA8PCAzKTsNCiAJcmV0dXJuIDA7DQogfQ0KIA0KQEAgLTE3NjUsNiArMTc3OSw3
IEBAIHN0YXRpYyBpbnQgYXJtX3NtbXVfaW5pdF9zdHJ0YWJfMmx2bChzdHJ1Y3QgYXJtX3NtbXVf
ZGV2aWNlICpzbW11KQ0KIAl2b2lkICpzdHJ0YWI7DQogCXU2NCByZWc7DQogCXUzMiBzaXplLCBs
MXNpemU7DQorCWludCByZXQ7DQogCXN0cnVjdCBhcm1fc21tdV9zdHJ0YWJfY2ZnICpjZmcgPSAm
c21tdS0+c3RydGFiX2NmZzsNCiANCiAJLyogQ2FsY3VsYXRlIHRoZSBMMSBzaXplLCBjYXBwZWQg
dG8gdGhlIFNJRFNJWkUuICovDQpAQCAtMTc5NSw3ICsxODEwLDExIEBAIHN0YXRpYyBpbnQgYXJt
X3NtbXVfaW5pdF9zdHJ0YWJfMmx2bChzdHJ1Y3QgYXJtX3NtbXVfZGV2aWNlICpzbW11KQ0KIAly
ZWcgfD0gRklFTERfUFJFUChTVFJUQUJfQkFTRV9DRkdfU1BMSVQsIFNUUlRBQl9TUExJVCk7DQog
CWNmZy0+c3RydGFiX2Jhc2VfY2ZnID0gcmVnOw0KIA0KLQlyZXR1cm4gYXJtX3NtbXVfaW5pdF9s
MV9zdHJ0YWIoc21tdSk7DQorCXJldCA9IGFybV9zbW11X2luaXRfbDFfc3RydGFiKHNtbXUpOw0K
KwlpZiAoIXJldCkNCisJCWFybV9zbW11X2NsZWFuX2RjYWNoZShzbW11LCBzdHJ0YWIsIGwxc2l6
ZSk7DQorDQorCXJldHVybiByZXQ7DQogfQ0KIA0KIHN0YXRpYyBpbnQgYXJtX3NtbXVfaW5pdF9z
dHJ0YWJfbGluZWFyKHN0cnVjdCBhcm1fc21tdV9kZXZpY2UgKnNtbXUpDQpAQCAtMTgyMyw2ICsx
ODQyLDcgQEAgc3RhdGljIGludCBhcm1fc21tdV9pbml0X3N0cnRhYl9saW5lYXIoc3RydWN0IGFy
bV9zbW11X2RldmljZSAqc21tdSkNCiAJY2ZnLT5zdHJ0YWJfYmFzZV9jZmcgPSByZWc7DQogDQog
CWFybV9zbW11X2luaXRfYnlwYXNzX3N0ZXMoc3RydGFiLCBjZmctPm51bV9sMV9lbnRzKTsNCisJ
YXJtX3NtbXVfY2xlYW5fZGNhY2hlKHNtbXUsIHN0cnRhYiwgc2l6ZSk7DQogCXJldHVybiAwOw0K
IH0NCiANCi0tIA0KMi41My4wDQo=

