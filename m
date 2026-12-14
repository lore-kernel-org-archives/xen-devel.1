Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276CB606B5AE
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=LkhSxybf
Received: from list by lists.xenproject.org with outflank-mailman.1529659.1712392 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2BO-0005um-4X; Mon, 14 Dec 2026 09:17:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529659.1712392; Mon, 14 Dec 2026 09:17:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2BN-0005ue-WB; Mon, 14 Dec 2026 09:17:21 +0000
Received: by outflank-mailman (input) for mailman id 1529659;
 Mon, 14 Dec 2026 09:17:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>) id 1xd2BM-0005uQ-MZ
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:17:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2BM-00BzFB-3C
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:17:20 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b1fb41b-8faa-0a2a0a5109dd-0a2a4508d164-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:17:20 +0100
Received: from [52.101.84.123]
 (helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b1fb41f-f659-0a2a45080019-3465547b6189-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:17:19 +0100
Received: from GV1PR03MB120935.eurprd03.prod.outlook.com
 (2603:10a6:150:3be::18) by GV4PR03MB059075.eurprd03.prod.outlook.com with
 HTTP via P2P; Mon, 14 Dec 2026 09:17:17 +0000
Received: from GV1PR03MB120935.eurprd03.prod.outlook.com
 ([fe80::8c9b:9115:4b59:274a]) by GV1PR03MB120935.eurprd03.prod.outlook.com
 ([fe80::8c9b:9115:4b59:274a%7]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:17:17 +0000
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
 b=MzPIFrwidE3aCy3EWpAHYju5QGJb6iRldfnjxLWEulTaDSIvIdfr5GY7ZPkEMaE8XorKyzyr0C2aZNknpJJY9l56rUPj7Pw/6GEpk74ObOw14IUqtTOS791xwkn9vUnJzHSM4Nh2Tg1idVx3jstwUFoL+fCJIgWycBK/h5Xh6IDvuMS4Yh77oIckflvacj0+XE+kxyb6dBeE1Rz9d3z71F2meEcRrBVnEBrmmSl8Dem/H+QseG0m4pdc6HIeWrlBe/mILnKsz9/hVzYX5Q6VLamUaoXPBu5WhiQOC8gdBUXeOSSztjTMce5aKr6PVv+1bMqVm1qiWA8dZQoQJ/sDTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4eHE4XaQfyKXkkP83pO04qLGOtDrFcw232NLOmVJDpU=;
 b=wjkaYaq9MIBUYh/4AKIQOVtwrQm9g629Acusn7c5AAVr+QBqmDDqWYp42CxdK+1191+eXiqdskzu3IQSIR1iBdExjbQZpE6RehaUg1bSY/HdVQjyHSflDhnm/aQ1hyQkKTH3qfgl8Dqf89ESGmmZr/pM4lcdQIn294LVI8As9Pj6Onp7P/9NROZq9gRrPZbytG0OTnMCUJxq2TLSyZhgvB+HapX4TFqNyTRGCdsWfDAmhenSu/OR+lJF4SzcCt5nxDpvc1yB3sw8/2nwJE8aXPWEoYrxMo5x4oMpUXn2/SsLt68IuL8RVpPkSlPKPs6nHMCtSyBN7Fq9o0EdO7pKPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4eHE4XaQfyKXkkP83pO04qLGOtDrFcw232NLOmVJDpU=;
 b=LkhSxybf6EnArQWLT1i+OagA3Gp5lzqqKbHJ5Dn2ePQbmstcRtRCAhCz2pIOQxrIdFmD6SHoqbzYVgg/a5xOnPDrkZRRLDtI7NNPdTxgDRnmcLfbQQnmkp/kWy18b5bwQ6/kNNsicBTWgJv6dTja3wkZEj/mwbHPkK0nGikCIh3luP1AffZ6yfBS+DaGWBkdlELatwqQTGjueKEWaNzDKWvgPNIPTMUx+G1ESbrC8xBd9dD6M5PIDsMBtfYSVjqbR9Jo7FvDPmsKLQtcuCZjPnB/41czg5ys28Z0vbkOX9DNQ5pr2tIJzEVKebUIRnbbfPHrQrYhObcYivS+L/y18g==
From: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/3] arm/pci-designware: Return negative errno on ioremap
 failure
Thread-Topic: [PATCH 1/3] arm/pci-designware: Return negative errno on ioremap
 failure
Thread-Index: AQHdi6vqkUSSZM4QD0KbcdPbETRKvA==
Date: Mon, 14 Dec 2026 09:17:17 +0000
Message-ID: <20261214091715.2026622-2-oleksandr_tyshchenko@epam.com>
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GV1PR03MB120935:EE_|GV4PR03MB059075:EE_
x-ms-publictraffictype: Email
client-request-id: d8b818f0-3651-44d9-9e8a-8b1132891c58
request-id: 9f88da3a-c3f9-4f24-0b2d-08df59c30cd5
x-ms-office365-filtering-correlation-id: 9f88da3a-c3f9-4f24-0b2d-08df59c30cd5
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|42112799006|376014|18002099003|22082099003|38070700021|10067099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 pPw3bjR34qaCdoQxW9ywJd4lpdSEGuzSCcnPioTEtRyJiE7TZAymGq22z794MfGyIucsyCYF5S/ezT5SyA6bcWifVhVP0N7deiV0/b2e7hpasSpAWd6bD+Xs7XVAIHgh+b71hQ3JYKt/yqE7I6zAKvP9jQlEKFnT/3m1uGYfpGWdtaOOEmE7wL9AvvNsLxIl7Z6+nA66dt9IbcsHvFFH+wSID4GBR/QKXpjDE2UYIOMCpV9peC9+AFzDPr7lM/cx/D4HIoyJVIc8ZIx1LuZqIQzMtpJNeNDnqoSVgvKIEyHfKjP0+mi5rJ3kf5lHjUymO3mmQuRqPD1XGzIdMkaYEa98NjYHaehZgWWOpKKMpiF1GV/L0bB7BkWcXFVgQNGju1/HMLed5dO5AfxcDH6qg5oIxWb/AB1ZqVdjFSgs8FtRQQm51JisqOkgyJp5XqP/lT48Cig1CdSUWdp3nh8aX7F/C0BKmiDHD5EI0Du/8E8Z039VsPZcdohQWu7ajCwPjwBsRGiWE47ZCvNhLlq4JUEbiL83e/7LN0XSNLxDHwdxfnT3I78L4cw0qcZZkJ4shxODG10s0doH/gpt5+yVGVIlPztrDd/iPvkOQKXcp0iDRLID2gKHr2NWjHDGanKjogXE5BNGntchj88OlhzhgwIwSkM7fNkPs056D0eI87PcAQ0aX6fgEoG64hKVFURdBaqDaW2qez5kPmFg5uNVqprTAcdl84ydSVIJhNLxpoU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(42112799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZVluVjQ3dERoVGdIaDJpQjJ4MmRPTEtPK2J2aW1lajBQSEsyRUxiMVFyRlNx?=
 =?utf-8?B?UWpaTFJjRUJrcEh0Uk0xdWZaM2k1WG5yMzNmZ2dPZXBPYjhGamdZSnp2dXBs?=
 =?utf-8?B?a2FheFBFSFFLaVNSSDYxcXdURmwrU0ptRjNyMFpRczgyV0V2TSszSWowbW83?=
 =?utf-8?B?eHdiem4va3BqSEFwZUlZd0dDWUgwSnQvRmg1MWlScTV5MnI0MXc4VjZibFEy?=
 =?utf-8?B?clk5b3htdVFwT2FtOEhEaHVGaHBOTGwrNlhsUGQ2MlZ6ZXVldWlDU0FuK1JP?=
 =?utf-8?B?Y3ZiR0xMT0xTazVLTXZsYW9oRDhrRWNJcE1hUFBTNFFYUlJ4MjM4d05uMEhL?=
 =?utf-8?B?bVorMUNGYU1UeUx2UmhxUHlTb0RTNGtqaGVEbUFRRFdhaTFqMVhVQk5QalhV?=
 =?utf-8?B?YkZ0TlB1cDJNUzlwNEt3ajBzRHVRWGdaVVFHRkpoWCt4My9QYUwrL2hxMnR6?=
 =?utf-8?B?Y0s1RUpmVnc0RXhzVkFSTW1qRWRMWFN3WWhpQW9RcExHK3JpRWRqVVcwbVYx?=
 =?utf-8?B?T1Y2T3FSbVV1ckx3UTlMTkw2VXZlN2xSejQ0aTdKejE4S01OTlB0aWJSYXlL?=
 =?utf-8?B?d0JheExwLzhUdlNaaVlsOU4wQmNuUmU3RDZxeVFnRjl0cXkxaUE1UWdXbXdC?=
 =?utf-8?B?YitWVTB1b2xzdUVaV0NXYm9xSWl6TE1kWWs0UFFGekhhS1pUMkdiODMzUmRx?=
 =?utf-8?B?aTdCTDI4Z01wanpCL2tuLysxdkxFNTM1VkV3YU41RSt2anRIWU9YOE05NWpm?=
 =?utf-8?B?Y1RERy9hRzlyR3p6Wk5LV3JpWG8reklqZ2xCQ0trbFNRS25GU1hKd2VSTkZI?=
 =?utf-8?B?Misxbi9VWGFMVkQ4MWVvaTdVaFdheHFVL2FhSXVLUkhRNGVCZVNoQ3grb3U0?=
 =?utf-8?B?NTZ2am1ncEcwNmh6Sml2K3BNRmViTXliTGVkVXJFM2l1UnV5Mm9SYVJZYzRD?=
 =?utf-8?B?aFhNZ214bjBLejVaanAyWGlTaVd6TkVTUzU3aTFWb3p1bnI1TDdYbllJWXBU?=
 =?utf-8?B?Mnl2SGxKRmJvSTZPQk1YMnFmZDFveUJoeFY0UTdYVU41K1lYM2hxNndmZEg2?=
 =?utf-8?B?bFltd2VXc0JrMVM1d2wxdDl2QmpxVjhuUG9RVk42bWNYWmQzekQvSEE0ZFhM?=
 =?utf-8?B?SzRSVlJwdlRQRDB2Z04zUjhrUVNHcU4yblR4bVVJZkwzY0I4LzNaSUhVZzQ3?=
 =?utf-8?B?TlpsSGY4RUFSdVJzTS80RWg2VkpERUVVbVdVUkRWaklHeExWLzlsaGQ2OW1Y?=
 =?utf-8?B?eU5VSVlibEhid1RXV21LbjdORlhraGN6cjNyVGgvSm01NDVVOERwdVJnOE4y?=
 =?utf-8?B?WnVac0xyMU1GTVc1UlNMOXZQN21nUGNJQVNFWmJaRWU0ZEVDMEhXM1NyTzFE?=
 =?utf-8?B?MWlHbXBmbDIwSm40bGk3N2Jyd3FzeGpOMW9tV2FFdTJNZ0pDVjBncnUrWXNZ?=
 =?utf-8?B?em5GT050NUtva2ZLbFozL1lsTmJYQ2YyWjdNQ3FGSFVHZXVqWnZpRHFHSVlz?=
 =?utf-8?B?dENOMmZRN1MybDcvUjExWVJQWTNEOUpmWjc0TXU5Vm1KcjFDb3NCeVd0OVdH?=
 =?utf-8?B?d1hNQ01ZMnkzUnVkc0F1elpXU2N2bS9Ra3MrQVl1aVl5Vjk0b05IdWZtRmtZ?=
 =?utf-8?B?bVRFSUhqN2JybXVmMWVPWi9hOWxqWFcwL0xCeWJFZUVrRXBQaG5XcDBYUkdJ?=
 =?utf-8?B?MWFRTzVQRmVRMy9STjVhWDJaV2VPdXlyN1RER0VOWHJHYWVsRUhnenNzTGRK?=
 =?utf-8?B?YUx5OEdRSTRwN09JRGZWVXdROXpRUURmM2VLTnEvN2l1eVlObnF5UG1Ha0Ex?=
 =?utf-8?B?RUpvNFZtaXBGRUdKcUlQLzMweWU2MW1hUExwQ0p5MG45bVQ4d3lBbHViUU9J?=
 =?utf-8?B?Ky9EY1hDVXdzRE9KNUZDZUZvQkZUOXhnOFUyODRKS2RSRWVZTlZEcllkSEl3?=
 =?utf-8?B?ZEFrQlg4M0R4WUk4NG1pMzluYXY0dmRnOE1BVk1ETjBwcjI4dlRLejlTNWRF?=
 =?utf-8?B?aG5FN2RiWXRoNkoxdW9wSWlGdEJKSUlXbEtFdUc2c25vQXRDZXJGY3hjdGdS?=
 =?utf-8?B?bFVsMit6cFoxamo1NzRlWHBYUHp6eGYwL1pRd0htMS90cys1MlZYQVhkU0hH?=
 =?utf-8?B?VG1kZUVVYVp5RndxeDBSU3ZTQ2N5aHM3STFLM05aeTFlMFQ4VzRzL1o3ZjRr?=
 =?utf-8?B?TS9zd1VuZTdlY0lJRmVGczl1RUVXWmh3VDlTemtCWEc2TzdsNzdpN2VxcG5D?=
 =?utf-8?B?bnJ5cWZvNllHZjhzbmo4bVdEU29XV25iUXZPQVF0Q0N3QXBuOTU3UGVta3Bt?=
 =?utf-8?B?R2RxWmNJeDErY0lwaUgveGV2QjJQaStsRTlJbmZwMlh5ZVNoSGtqMWs2SmVT?=
 =?utf-8?Q?iLobr7QQByIFRSao=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV1PR03MB120935.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f88da3a-c3f9-4f24-0b2d-08df59c30cd5
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:17:17.3327
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ykDhgyqxlai6gIHibIee27i3CXgzScUTnjBFxAT9fMl5xW67WDHZcsxF6Fu4oq87FIVKwiPLaRsqdsZHN0wVyDTOsFrgxLg7EkY8Fnqe4LE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR03MB059075
X-purgate-ID: tlsNG-c1860d/1797239840-D5F4787B-BC7DE3DF/0/0
X-purgate-type: clean
X-purgate-size: 1282
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RVJSX1BUUihFTlhJTykgaXMgbm90IHJlY29nbmlzZWQgYnkgSVNfRVJSKCksIHNvIGNhbGxlcnMg
dHJlYXQgdGhlDQpmYWlsdXJlIGFzIGEgdmFsaWQgYnJpZGdlIHBvaW50ZXIuIFJldHVybiBFUlJf
UFRSKC1FTlhJTykgaW5zdGVhZC4NCg0KRml4ZXM6IGQzZDM2YmI0OTRhNiAoInhlbi9hcm06IGFk
ZCBzdXBwb3J0IGZvciBSLUNhciBHZW40IFBDSSBob3N0IGNvbnRyb2xsZXIiKQ0KU2lnbmVkLW9m
Zi1ieTogT2xla3NhbmRyIFR5c2hjaGVua28gPG9sZWtzYW5kcl90eXNoY2hlbmtvQGVwYW0uY29t
Pg0KLS0tDQogeGVuL2FyY2gvYXJtL3BjaS9wY2ktZGVzaWdud2FyZS5jIHwgMiArLQ0KIDEgZmls
ZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQ0KDQpkaWZmIC0tZ2l0IGEv
eGVuL2FyY2gvYXJtL3BjaS9wY2ktZGVzaWdud2FyZS5jIGIveGVuL2FyY2gvYXJtL3BjaS9wY2kt
ZGVzaWdud2FyZS5jDQppbmRleCAyNmNlYjVlYmViLi44MzhiMjA3OTQ5IDEwMDY0NA0KLS0tIGEv
eGVuL2FyY2gvYXJtL3BjaS9wY2ktZGVzaWdud2FyZS5jDQorKysgYi94ZW4vYXJjaC9hcm0vcGNp
L3BjaS1kZXNpZ253YXJlLmMNCkBAIC0zOTksNyArMzk5LDcgQEAgZHdfcGNpZV9ob3N0X3Byb2Jl
KHN0cnVjdCBkdF9kZXZpY2Vfbm9kZSAqZGV2LCBjb25zdCB2b2lkICpkYXRhLA0KICAgICBpZiAo
ICFwcml2LT5hdHVfYmFzZSApDQogICAgIHsNCiAgICAgICAgIHByaW50ayhYRU5MT0dfRVJSICJp
QVRVIGlvcmVtYXAgZmFpbGVkXG4iKTsNCi0gICAgICAgIHJldHVybiBFUlJfUFRSKEVOWElPKTsN
CisgICAgICAgIHJldHVybiBFUlJfUFRSKC1FTlhJTyk7DQogICAgIH0NCiANCiAgICAgaWYgKCAh
ZHRfcHJvcGVydHlfcmVhZF91MzIoZGV2LCAibnVtLXZpZXdwb3J0IiwgJnByaXYtPm51bV92aWV3
cG9ydCkgKQ0KLS0gDQoyLjM0LjENCg==

