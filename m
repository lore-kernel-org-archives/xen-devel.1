Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356E5606A337
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=JbQ7JIKn
Received: from list by lists.xenproject.org with outflank-mailman.1541104.1718409 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehSc-0001oQ-FG; Fri, 18 Dec 2026 23:34:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541104.1718409; Fri, 18 Dec 2026 23:34:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehSc-0001o6-Ag; Fri, 18 Dec 2026 23:34:02 +0000
Received: by outflank-mailman (input) for mailman id 1541104;
 Fri, 18 Dec 2026 23:34:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xehSb-0001lf-Og
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:34:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehSZ-00A9b4-Hh
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:33:59 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25c2e7-8faa-0a2a0a5109dd-0a2a4502bbd8-0
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:33:59 +0100
Received: from [40.107.130.100]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25c2e7-4900-0a2a45020019-286b8264531e-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:33:59 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by BESPR03MB911593.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 23:33:56 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 23:33:55 +0000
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
 b=O/0FNUzryI8dIZBllAu6HcpTlZ3iHf+6kEt9eVbwQYzylzmrXm86v4aWHZIMJX+JURXl8+Elgkn4Aurc/fSgh1NcjmMcvrIvjnjoNzGqfojYsUTbKboye+kKKHxpBFOs6BCay5TpRrscKnaiFx5nRnsPjXRuf4YzZt4dj3ttZtf+ilheyZglSzSusrNYAW2EEGrvkQvMFfu8Y07noof+Pn3X6w34rep4CA6WZLzfBLMgsG0AkAedmV8+4Eo7NVW0ipBuvhdzy8l89oIbiNBlov3svMi+11EB0AIjjakCubIYY1bzWmTRmk1qq1+1OFIwzr3kFVqJ/ttWlL2vBexgSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5WJ8gFH5W/bGT4YYH+y1xqCl3IETfbcppxaFdD0g6xc=;
 b=j711iDMzheXWTe3XEWJ9chXmeC5x2jqIa+FinGzD6g/jgUXZc5k1aoA8x7auypI9eAGCJMW6x/q6gwMm05W4VVt4qT6YGRxvporpGmv5E3/GLpGavIyt4NVgnr/x24MaY42dgpgAi+5zvqhOyXgFbkV/Z/uhEXnGX2cMDs8RbEx4eOo0jMb4CIGiP++HNJ+aRIlUN7VNWhcA2KTyxzXrzX3YoWRDQOmxyAr6Ahypxb6J6jP0S46mGS60Dj98XXCd6R4xmArH1dX+SMGIRv74WSibUSXrzYQfjR3xg7f6jwkFrHRYHA2RZand7pVrhi+6fy3nbYPu6Has54pTDKqSgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5WJ8gFH5W/bGT4YYH+y1xqCl3IETfbcppxaFdD0g6xc=;
 b=JbQ7JIKn7dP4RcdVBz8Ygmt89mrVHYIOFFoRYQzdhjBHgiKV/KzvqIhCzLDJ4G5X3E8PYi74+y5QdRs8NdIbvK31aAkZ0WMTiqvp5bSowGpNhOgtAZTrXBwgLyV1E3gL95MZrnL0TnxaZ8P9Zt+UeObJmUIaoOAMIQ3AzgpKbo7eiRXVPxsBpGR8IDvk87BuK6+gImM1SmDlmAWKQia0KsKM9AGs6A+9VqpU9QAbQH+sF3/PPjPFRi6XWyhCflaswcFNlVZJAg7IbfCddDHbDUa2jlRbb/4HufapMbheclGPqjBMnI6QiG+C/3FYVamrT//fgudd1K3WFKimzEC5/g==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2 0/2] xen/arm: gic-v3: fix redistributor region bounds and
 DT stride
Thread-Topic: [PATCH v2 0/2] xen/arm: gic-v3: fix redistributor region bounds
 and DT stride
Thread-Index: AQHdj0g/XQtteRqhlEWzS6ItgDvKAw==
Date: Fri, 18 Dec 2026 23:33:55 +0000
Message-ID: <20261218233308.336960-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|BESPR03MB911593:EE_
x-ms-publictraffictype: Email
client-request-id: 9edc8170-b69f-449e-9104-497e4e755cad
request-id: fc2dc514-6810-487f-4ac1-08df5d5f620a
x-ms-office365-filtering-correlation-id: fc2dc514-6810-487f-4ac1-08df5d5f620a
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|261102124527099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 VOOdO3/O4LL6v31Q3NGu2nJX/i2zSGwoY4v2lwWPB8I1cmub+LKKa3qFqqN3KT62oWaJPBHDScjMY3oN63nEj7787gZorpnDlDK7VEtbmvEhYE5uuQOw/kvBSP0s+AbqDaiCQPxd1YbYjEdsSDF3SeClX8BLwkmUkb9HbsU1c2dfk3AaUtfwAvvT6xA9X8tPVCGBtwBxNhG1vCA1HZiU/n9Xd56fXFIhR9y4GgyCjwDxX7YD629G0XV7kjNXGEXQQrZ2OS2mTbjnPYdO+8EZW+WrxXeDRuO0NLGT69Cic6jlynAT9oig5T4LNQ7m987VdO7dMdQhDBrq4wr6Usbef2vBGnGjnTLe23nOQ1vG2IKTjKEvThZxNJ9KtMTBS+jxxrXv8vEot/pbp+V959KDRdqLt13R5e9Kk+qXhNsX1SUwrshmDq/YNCvdenD+sl15o/4J5A+ZpnfMMJamGs/Wu7SWauW2NRjF6aCdooY6wOXX2inBWxDZ6MbS6y5Xr9wE8+GvRNkjqqAFh+r0DFvpQXRwHr1Q+iu+d1UZHnpC4qpywb1tU/j72J0RvPx+I7FN+YDabGrHPVVQ+qZiXR7RGiFQI9nAs5dmgWWvEVMVx2XehvVwj6f3i+FeHj5HNtE96+A8A0sG7Zik1isJg/Ay7IUunrHhi2GpixDPuLxdxWo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(261102124527099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bmJ3cTFDdjE4R3hlWVMraEgvNll2a3NDRnY0OU1IOFM0a1RlR2FZUlFlTito?=
 =?utf-8?B?b1kvVkdsL0tWTUdIVjlFZGNZTEZmOC9sNk1MZSt3TldpYVBmV21Kb082aTlY?=
 =?utf-8?B?RTlNT09IL0tLRmNqTjExcWdHOE16cVFPOGQ3SXhGR3ZOSFZLbXNsN3ZJWnFv?=
 =?utf-8?B?bElHa3dNREtLdis5U0dSMkxOZkluVU53ckowTG1oVVd2YWJGbjJVaFljYmI1?=
 =?utf-8?B?TEpzd1g0YlpzWVNWZGR5bVc0cVNOclFiSnc1UXFVaHR3TVNFdHMzdEcwTjhW?=
 =?utf-8?B?a3Y4UGtCcE5zdHllVjFEZ3ZxanZVSWR3cVRQTDBZcWN6V0RwRTErRkZjVldV?=
 =?utf-8?B?WXBscytrcWlidUhWdWQ1UTNiZm4vQTRXYnEzQWVlaVZTRTdLc3VVcGE2aWJq?=
 =?utf-8?B?MlEzV3I0QUdad2E1ZWhSTzBGWmgvZkZMWTJ1UGRmZXBKUXhLNEt2TUM2UTFD?=
 =?utf-8?B?SVZvVnNOZHhqc051a2htNWlmeWk0MUxnSHRlSFBLZGtpREtySEN2bnhtN2Z2?=
 =?utf-8?B?K3FhdzBPWUZSWHpyM2pVNzRTd2liUk82SHdDNC9PUXE4a1NFZ2dHK0tnRkpk?=
 =?utf-8?B?TTFHOFlqM3ByNFMranFYRGhXWS9wdk9Hd29TY0h1RXkwbnpWVWY4WVVISUpN?=
 =?utf-8?B?aVRtUFllUXp6MWZtRS9oeW5JRUQxTUVvVnpSc0E2NHd2TEprUnk1UmZKcEpo?=
 =?utf-8?B?WWUrRTVnZWVvNUFTQjgzQVMyZk5VZVFaaXZCNUJKVFNrRnQ3bElHNHRpaWdn?=
 =?utf-8?B?K3dUMkVsUUdlTTRtT3Q0amF1OW5relpZMm9BYUpNVmFsY2ZXMks4S3drak5i?=
 =?utf-8?B?NGV1Q3ZaclhqTmd1UkxXN01vM2I0QzM0bzFuSkd5aGZJRVV0TndLSFliUzJt?=
 =?utf-8?B?UzlnWVUrRW9kVW92VHlIWWNxam92SEtvSlN2VEYvSkcvM3VpOVVqVFBQQ3hX?=
 =?utf-8?B?eDVuMHE5YVJMU1A3OVM3aW51OERCZllXTFlpREhJbEhPcXJDWmIyNHBWeWsy?=
 =?utf-8?B?ZTMwTVNYeFY4YVc3dXJ0aVRmSGJ2T3g2eFpkNHJ6T21jTEIrblZkaFZxdVJa?=
 =?utf-8?B?RnZDQ1Q3ZFhaTlhVVCs4V2hVRlBHVWMrU3BDUjVaajVDdWxnSUR0UCtzUWNT?=
 =?utf-8?B?bG5pdlNPM0xDVlE3d3dOLzIvRkdkM21QTlRHbS9XKzlWa2w1Z3IwVXl6ZG5T?=
 =?utf-8?B?azl2RWp0VnpYL2hBYmVpOC9KclJtQS8vUnVJS3NjREVQT2QzNjdRMldtd0Mw?=
 =?utf-8?B?aE50Y0U0MEhtV0k3blAvaUJPUC9WL3BONThoVTc2TVQwejlyc1RnUFhoQmNw?=
 =?utf-8?B?WkZNUkh2KythZlEyOGRtT1JZelZ3ODY4dXgxZE1SUGtJWVpJOURhVGdjajRj?=
 =?utf-8?B?UFdmNTBEWUVnSTJkUkp4YWRPNkxrYU5WMkFWaUtLblA2emZ3ZnVCWkFRUnlh?=
 =?utf-8?B?ZDByc2dOWHFHeTBzeUR2Vi83NGt0ekFTV0dCeXBHVjFGTTExRUlJZFMzMmhB?=
 =?utf-8?B?V056ZTdQSXJEWm1GbHFvRS9NenRGR0FvSGFJRmRnYXE1QnVDbVlhdjZKVGZE?=
 =?utf-8?B?SHp0SFpPelp4SW5hUmo0Q0JPQUY3TU5sbzk4YWwrVFJnQ28zREJFR0NnQjl4?=
 =?utf-8?B?LytVaE1PVVMvcDBrbmVBSFU0MDlKMTdVcGZJanlXRU4vK1BEZXZBdkxNRmNX?=
 =?utf-8?B?RC9EOW9acUQ2STI4UXBTSjZhYklHWVY5cXlBR1padThHZ2dUbEZPZUlVL3Bm?=
 =?utf-8?B?UE1NV2VIa2ZmcVlIYjBjaEtvMkd0cG0zcTN2MTUycWJVc25Sc2Rhb3NrRGVa?=
 =?utf-8?B?cjBiRFRueGljUG9mS0pkUzhycXJacnlDN09OKzRPNEJHbFFRVFNnM0lhSVdR?=
 =?utf-8?B?WWdHQkFpbm1sQlNrTko0cDJ3WHg5U3E1ZGVLamZHSUVyVUp5ck1FSVBSN1Nz?=
 =?utf-8?B?MWVzVnhEdjE5YlE0THJBZ3ZRUkhBQUpONUN3MHNUUGxFeFM5TXQ4N1NBckVE?=
 =?utf-8?B?b2N4S0c3ZXdST0I3bGtWYzQ1eGpHT2dOcnhyZXlWdFJFSCs3Q2NySk12b3Bk?=
 =?utf-8?B?OGh6VUVGT1MvMXhNKzRTcGZOSEpDYkYxSEwwMDRQWUZBRW9kcURsSnZxZlh0?=
 =?utf-8?B?bUFQY2NNQXR5aWdTMVF1YUdKNExPS2YxZTdTc3hOb0hoY0tFR1p2MFgxMzRS?=
 =?utf-8?B?QlZHNVhQSGY2a0VZc1duYk1OWFNWV0dobGZFeUYyZnd4akQvOUVCZHdORm1O?=
 =?utf-8?B?TjNLeU1WU3hDcTFRcktNaDl2T2pLbGQxVmxMR1ZjeVFXdlBOVWZ0ZDhHVCtl?=
 =?utf-8?Q?+CnnCsOHTQAw51GebT?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc2dc514-6810-487f-4ac1-08df5d5f620a
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 23:33:55.7672
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: M67iGejhlgRmejx7O96vFXofpreUgePQy5Fyb77VDRZdoXVLbt+0Ldtk1FbHlM6RMf9kPKmqq62siSeRe8FH3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB911593
X-purgate-ID: tlsNG-720697/1797636839-F992F6C6-D7A5F18C/0/0
X-purgate-type: clean
X-purgate-size: 2900
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UmVkaXN0cmlidXRvciBkaXNjb3ZlcnkgY2FuIHJlYWQgcGFzdCBhIGZpcm13YXJlLWRlc2NyaWJl
ZCByZWdpb24NCndoZW4gR0lDUl9UWVBFUi5MYXN0IGlzIGNsZWFyLiBJdCBjYW4gYWxzbyBtaXNz
IENQVXMgb24gc3lzdGVtcyB3aXRoDQpwYWRkaW5nIGJlY2F1c2UgWGVuIHJlYWRzIG9ubHkgdGhl
IGhpZ2ggY2VsbCBvZiByZWRpc3RyaWJ1dG9yLXN0cmlkZS4NCg0KUGF0Y2ggMSBib3VuZHMgdGhl
IHdhbGsgaW4gZWFjaCBEVCBvciBBQ1BJIHJlZ2lvbiBhbmQgY2hlY2tzIHRoZQ0KbWluaW11bSBz
dHJpZGUgYmVmb3JlIGFkdmFuY2luZy4gUGF0Y2ggMiByZWFkcyB0aGUgZnVsbCA2NC1iaXQgRFQN
CnByb3BlcnR5IGFuZCBjaGVja3MgaXRzIDY0IEtpQiBhbGlnbm1lbnQuDQoNCkNoYW5nZXMgc2lu
Y2UgdjE6DQotIEV4cGxhaW4gdGhlIEZWUCByZXByb2R1Y2VyIGFuZCB0aGUgQ1BVIGJyaW5nLXVw
IHBvbGljeS4NCi0gUmVwb3J0IHNob3J0IHJlZ2lvbnMsIGNoZWNrIExhc3QgYmVmb3JlIGFkdmFu
Y2luZyBhbmQga2VlcCB0aGUNCiAgYXJjaGl0ZWN0dXJhbCBmcmFtZSBjYWxjdWxhdGlvbiBpbiA2
NCBLaUIgdW5pdHMuDQotIEF2b2lkIG5hcnJvd2luZyB0aGUgc3RyaWRlIG9uIEFybTMyLg0KLSBM
aW5rIHRvIHRoZSBEVCBiaW5kaW5nIGFuZCBhZGQgSnVsaWVuJ3MgUmV2aWV3ZWQtYnkgb24gcGF0
Y2ggMi4NCiAgVGhlIGNvZGUgaW4gcGF0Y2ggMiBpcyB1bmNoYW5nZWQuDQoNCnYxOg0KaHR0cHM6
Ly9saXN0cy54ZW5wcm9qZWN0Lm9yZy9hcmNoaXZlcy9odG1sL3hlbi1kZXZlbC8yMDI2LTEyL21z
ZzAwNzQ4Lmh0bWwNCg0KVGVzdGluZyBmb3IgdjI6DQotIEJ1aWx0IGVhY2ggcGF0Y2ggZm9yIEFy
bTY0IChkZWJ1Zz15IGFuZCBuKSBhbmQgQXJtMzIgKEdJQ3YzLA0KICBkZWJ1Zz15LCBib3RoIDMy
LWJpdCBhbmQgNDAtYml0IHBoeXNpY2FsIGFkZHJlc3NlcykuDQotIE9uIE9yYW5nZSBQaSA1IChS
SzM1ODhTLCBBcm02NCwgZGVidWc9eSksIGJvb3RlZCB0aGUgZnVsbCBzZXJpZXMNCiAgd2l0aCBh
bmQgd2l0aG91dCBhbiBleHBsaWNpdCB0d28tY2VsbCByZWRpc3RyaWJ1dG9yLXN0cmlkZSBvZg0K
ICAxMjggS2lCLiBYZW4gcmVwb3J0ZWQgdGhlIGV4cGVjdGVkIHN0cmlkZSBpbiBib3RoIGNhc2Vz
LCBicm91Z2h0DQogIHVwIGFsbCBlaWdodCBwaHlzaWNhbCBDUFVzIGFuZCBib290ZWQgRG9tMC4N
Ci0gT24gQXJtIEZWUCBCYXNlIFJldkMgKEFybTY0LCBkZWJ1Zz15KSwgY2hlY2tlZCB0aGUgZnVs
bCBzZXJpZXMNCiAgd2l0aCBhIDI1NiBLaUIgRFQgc3RyaWRlIGFuZCBhIHR3by12Q1BVIExpbnV4
IERvbVUuDQotIEFsc28gY2hlY2tlZCBDUFUgYnJpbmctdXAgb24gRlZQIHdpdGggc2hvcnQgYW5k
IG11bHRpcGxlIHJlZ2lvbnMsDQogIGEgc3RyaWRlIGFib3ZlIDQgR2lCLCBhbmQgZGVmYXVsdCBh
bmQgdW5kZXJzaXplZCBHSUN2NCBzdHJpZGVzLg0KICBUaGVzZSB0ZXN0cyBvbWl0dGVkIHRoZSBE
b20wIGtlcm5lbCBhbmQgZW5kZWQgYXQgRG9tMCBzZXR1cC4NCiAgQSBtaXNhbGlnbmVkIHN0cmlk
ZSB3YXMgcmVqZWN0ZWQgZHVyaW5nIEdJQyBpbml0aWFsaXNhdGlvbi4NCg0KUHJldmlvdXMgdGVz
dGluZyAodjEpOg0KLSBBcm0gRlZQIHdpdGggYSBwYWRkZWQgbGF5b3V0LCBhIHRydW5jYXRlZCBy
ZWdpb24gYW5kIGFuIHVuZGVyc2l6ZWQNCiAgR0lDdjQgc3RyaWRlLg0KLSBPcmFuZ2UgUGkgNSAo
UkszNTg4Uykgd2l0aCBhbmQgd2l0aG91dCBhbiBleHBsaWNpdCAxMjggS2lCIHN0cmlkZS4NCg0K
TXlrb2xhIEt2YWNoICgyKToNCiAgeGVuL2FybTogZ2ljLXYzOiBib3VuZCByZWRpc3RyaWJ1dG9y
IGRpc2NvdmVyeSBieSB0aGUgbWFwcGVkIHJlZ2lvbg0KICB4ZW4vYXJtOiBnaWMtdjM6IHJlYWQg
dGhlIDY0LWJpdCBEVCByZWRpc3RyaWJ1dG9yIHN0cmlkZQ0KDQogeGVuL2FyY2gvYXJtL2dpYy12
My5jIHwgNTkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLQ0KIDEg
ZmlsZSBjaGFuZ2VkLCA0NyBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMoLSkNCg0KDQpiYXNl
LWNvbW1pdDogNWFmNDk0ZWZkYTE3MTE4YTNlNTI2MDZlYWIzMzY0ZWE0ODNlNzgwYw0KLS0gDQoy
LjUzLjANCg==

