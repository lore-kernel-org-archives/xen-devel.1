Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ACB606A32C
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=KyJl64kF
Received: from list by lists.xenproject.org with outflank-mailman.1529660.1712397 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2BO-0005wj-C3; Mon, 14 Dec 2026 09:17:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529660.1712397; Mon, 14 Dec 2026 09:17:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2BO-0005vQ-65; Mon, 14 Dec 2026 09:17:22 +0000
Received: by outflank-mailman (input) for mailman id 1529660;
 Mon, 14 Dec 2026 09:17:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>) id 1xd2BN-0005uR-1I
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:17:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2BM-00BzFB-E1
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:17:20 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b1fb41b-8faa-0a2a0a5109dd-0a2a4508d164-32
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:17:20 +0100
Received: from [52.101.84.123]
 (helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b1fb41f-f659-0a2a45080019-3465547b6189-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:17:20 +0100
Received: from GV1PR03MB120935.eurprd03.prod.outlook.com
 (2603:10a6:150:3be::18) by GV4PR03MB059075.eurprd03.prod.outlook.com with
 HTTP via P2P; Mon, 14 Dec 2026 09:17:18 +0000
Received: from GV1PR03MB120935.eurprd03.prod.outlook.com
 ([fe80::8c9b:9115:4b59:274a]) by GV1PR03MB120935.eurprd03.prod.outlook.com
 ([fe80::8c9b:9115:4b59:274a%7]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:17:18 +0000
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
 b=tVsFfqRWPkpnm3bzaKZXwPlw7lpI+cXlrav5jJu1Z93ioouiOh4lZq/CZvizDnFF/QRbjcIT3nppo5kg9xC/u/cTUR0hEWUdixpruqx0GuBUrG7UDDwzyPIZZvcVice5Nsj7eFAEG7kTkwwHnH5YOXGrDdmY2/JUKuCfqIGNtcrR8C/GsaoB0M0tgXz9TQMtaKtkquxEchVKWYl25I6HqJOIV4X2YbfKp8csCntK0OpIG5cdF6GBzbzmTuUMNmQqFiSvoDMr7Oay0FqoKeZ/CSdxO66BimxcnALGZiUE1BwIm0u2y9LctBnp6GVwlTyovRS/HobRkCul/DUvxbrrdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fV1cBQag4aC9BVkDIXCe33tPIbq8pLpwwA46y8mq5dk=;
 b=fe5IU5KaTB3KfI+dSa+W/2EnzTefhE4B+C+z5L1AHzjU7hYXTkHHDAl2zxkythfH8/xeX1GCnSRiE66z/+Kdifh92OaK2zHvd1vaC62oeSRe45By0WNmp74nfHDb0MLO0+9nvrqiqDvsRtDqHKItOz1ns0EJmFJO0VmcLfEfXnjYgaVn38rwXQQHHpZGkDPU1s8CgyA3h75mikHeYay9bTjqdEjBqnZ/Bhgrrb+KvZBJM+D0/DXZ9xVvjOc3tEW8FUZr0Us0hnko2p5ZBPI63XTGkkX1OGf6bK7NRnGeVIzmuS1sqjAz/fvrLiLZkEH9kdQbK0FLheaEfALeQMCrQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fV1cBQag4aC9BVkDIXCe33tPIbq8pLpwwA46y8mq5dk=;
 b=KyJl64kFYydULIRX36eiwY4WaCqMTAobY0OxjY59VkmT0sLQ0AV3LFyedIvgbwTusudcIi+GAgwTaRsvpaO8SZQ4Mn6HwXkCPZMaKYwPu5ahyavUe0ui8jRzZHdLLoZ0BKXcaHZLXcQlgua+QV2ZDDm+DVsgZ0PIl9cCmgVIuCcilivQy3RwOExsZAnxa9yofpIw6vr5iFiUyugNzYwgomWl/iek6D2YBShvAqn4hsKPmu1h+ZViwMMAUD4yxR1REQlLmzbVuWc6EeWrcJAIpReKKZq5l/6dpt9pdkT96q8HloWHgYqoqY8zHLL5WJ4PaBExTmkkEetZi2moz6G4gw==
From: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 2/3] arm/pci: Return -ENODEV instead of NULL from
 pci_host_common_probe()
Thread-Topic: [PATCH 2/3] arm/pci: Return -ENODEV instead of NULL from
 pci_host_common_probe()
Thread-Index: AQHdi6vqGXDbyXpiJU6FXnEOgQVYhg==
Date: Mon, 14 Dec 2026 09:17:17 +0000
Message-ID: <20261214091715.2026622-3-oleksandr_tyshchenko@epam.com>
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
client-request-id: fc645604-cb7d-4f05-bee8-329c9db5646d
request-id: 3b8c7384-fa4d-4d82-e17f-08df59c30d06
x-ms-office365-filtering-correlation-id: 3b8c7384-fa4d-4d82-e17f-08df59c30d06
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|42112799006|376014|18002099003|22082099003|38070700021|10067099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 ILTbv1XmFAjZV5BnOpPEhtIjQrq/fuo82CRh9YfVvzM6SoR3Z4A2UIldjPkof9EJLso66tKjsQ0n6E28Yo6xldNZqVl1Cqcszv3k3UiaGMPqElt6L3nuA6Ehw4QfRytH7U/yiVCM0Pej+PtF546nOQo8hLVVeBaP6NtjBSSSsdH7S92khiPz7l8FIJyeG44KMnQSPdf/2z7R/l9IVEITS5squLhuoLkriZ/lF1ugJZPR/zgPQRhoMc/JVOiHrONKn4nD5KB8c+gTwbI89J7WtlJvM5GLyKex1U2oGHu/8uuxqhMDY0ez3/VbdGHTwLBPURCMNCccxSXnLVgHUASp0wst0wanHlgQ/xfz8jPV6LxIpnmT/cMXMUO13ReFH0DWky1V5DvbB5IWWDmmwBJvu7tLBwSzZCU8p/OFANJINXLh3UyNMRX6H27DJR+aDoV2TLW7jXIB6SROhJUzgcc7q+qs2W9uQGON8MEtGSLe1UyggRrQxe4HxiP2YOmf3LXvbx+jAyf0ys1kytK1YaPZ7q6Zu3WCRHhoHJLnPeICvq3dIEG6qqUDIUx61wO4pDIOv66r1bAEZrMQSgqRh73sMOgSNyXmD8dp97a3iYUHLKhjFBiDqHDX0p97Eo6Pm2YFOQ6rcByPNTjw17wu4UdxXdZvOE5fI/xddfwUYHMPnsegmb5dObiZtPD+T0O9lCrJpYPlRk9dc39pHMCEhbkcxhOB9AnKDuh5dlTuBkVlxWQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(42112799006)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Q3NQZVZoSUJxNnNFMTRJUWltc25kTU9GY214ZzlzOS9zMTVSc28xTVViMTVx?=
 =?utf-8?B?L1haNnNUYjlxNHA1UjcveHJmdkR4RlNlMjAwc1FpWU5ZSVlmUnNsbDRsYmZw?=
 =?utf-8?B?ZFF2MnpiakhNSEt4cUhyaGc4RjNjQXA0enlTRElzNzJWKzFhUmgxeWJEMjE4?=
 =?utf-8?B?ZVlUaytMczlMcEFTaTAvdjBZQml6bE5hMVZjc2ppUkxNM21xWTFhS1BuWVN1?=
 =?utf-8?B?QkN5QWhic0hMZzQ3MmZpRXhOVTB5T3hqZ3dnZXl4YXluK0xvUS9DSFovN0NZ?=
 =?utf-8?B?ZUxkYjZxTWZMOFh3MHFpSng2UmRaeFhyYjNRekl3a2NWVmRGTmU1QzhUUVdG?=
 =?utf-8?B?eStjRUdoWlY2Q1Q1OEtVdkFMbjlOSWxrc1Y4SVhKcVBsbEJFRURzOStkTG1m?=
 =?utf-8?B?WkJ0czhNQU1QZnhaSUU2Z0Jjb0dMOUU2eXZNdENTL2R2L1FPUEFYbFUwR1Zi?=
 =?utf-8?B?cVFEMDB3Z1E3cUR6djMrUEd0RkdrK2ZvbXdGNmJBR2ZSWStOeloydEc2SXEy?=
 =?utf-8?B?TVBJN2d6VTlhVkY3WlZJSVp5NUdPbzk0bFRvcjN3ZWlxa050UzFZS2Z1MW5h?=
 =?utf-8?B?RmE3Wm1qT1ZTdEJPMXU4QWw0M0lzVERGNjZSUUp1cDd4UUQ0Zm94cmFYMmcv?=
 =?utf-8?B?a1k3Y0lUakRxd2w2Zi9qYXF4SVJzSm56dFR4NFZlQ3dNQU4vRG1jeStmcUhu?=
 =?utf-8?B?SHQ5cmkxSnU0ZzQ4OVZONFpJRVBlbHpiRDVWVFJXdnJKNTRCMXgwdjdCMHBK?=
 =?utf-8?B?U2YyQWR6WUZsVDJCM1BBZUV0M2dHZTQvUFpRU1Z2YkN2ME8rNm9saVNBM1ZH?=
 =?utf-8?B?b1Y5OThNQnptLzdzZzFsRTM2dnc3dzJwcHkzazZ0WklqVXhRYUlCTGRSajdH?=
 =?utf-8?B?QkZaVDZCUi9sMGU1eUVtbHhoNzRDanJqUURSOWFJUUlKVk42Q2d3eVV6dXVD?=
 =?utf-8?B?MUIvZUdHVFRFRTU0cXRGUlFvSGwwckR5VDVmeGkzc3lQb1Z3aWlWRzEyVXlD?=
 =?utf-8?B?aFc3QUlrWHhPcDAzcHJEaWlQZUlrellLUlhRRzFHMzRMS2lHY3kzK1AvSE9N?=
 =?utf-8?B?elFKOXlzNnRrbmZxNDNsZ0VkRWJ1MDZGMitxVk1KWlB5cWdadEtGazBtOUhj?=
 =?utf-8?B?ZGZ6dWJ1MEI4TkN5SXUyMzJnWnRZVE0raDA0WjFYbS82Wi9pQ3FxcDRNSVhG?=
 =?utf-8?B?bmxydjFxenBtWUxnalo0RndQVWEwNUN4RjJDWCs0SXFPUDY0ZGdPMWxIVWND?=
 =?utf-8?B?T3ZoR3RtMmdyM002Z1RXQ0QwVmF1L290ak94dzFjTjMzUUUvT1FPWFJoQ1FD?=
 =?utf-8?B?Z2JZV3MxK1dzUjhlQVV3dnV5YzhJMFdLTFI5KzBNTk05WE83eW1Dd3R0UVVN?=
 =?utf-8?B?azhoYURodUI5UnVpM2t2TWFnak5OcUF1M1VycHBmN0E3NEhQc3Y2RzRNZm9Q?=
 =?utf-8?B?NzFqSkpzQmtFOEdlNzJjdDcwVWM3R3J2b056N3dCWWp6QW5Yc3Y1S2kwMUtz?=
 =?utf-8?B?SEZza0NCaG1udFd2UnZkenp2M20rRzdJLy9NVFlOMWQxZFA0SzJoLzF4eFVy?=
 =?utf-8?B?Y2w2UThhWG9GRlBlU0QyWElKcWx3NVpqZ3k1Znh0S0ZJNmNONDg4bFVieHlV?=
 =?utf-8?B?RjluM0lzRXhjaG5ZUXhGcDZvWENPRUNFN0ZLd2hVZWYrZkNQeVlFQUdxck1P?=
 =?utf-8?B?NnJ2VkxHMXJaTjFqT2J4c1plbFZJSXlTWTE1S2t5TytSdTZKTlV0QVRMbnlJ?=
 =?utf-8?B?VWZXY0NqWDdnaEtzT3NwUXYyMVNjUXI0Zmg5cm51QVBEbjNOdFNhOEM5dG5i?=
 =?utf-8?B?cFRkQUhmRnRlbUs1RFRKSWJsV29pMWkyYkpqRFg3d0tkRUpxQStOZVhwcW55?=
 =?utf-8?B?SUhBcXRoTkMwMWNlNyt5MUVSN3c2Umx1dnFyVE5VZnh2VFNralNObzlQNmd2?=
 =?utf-8?B?cVR6elF4cU0vMDdPRUVPVU1oOHN0R2l0TlFYbEdQUUgyeTc4dnA5ME1YL082?=
 =?utf-8?B?KzV5ZGdwZEt4NEs2dTRvbFFaY0I2ZmppVGhFbjUxbU4wcVYrUlB2c1Y4SDVT?=
 =?utf-8?B?akU5SXdLR2RrUUdkUnhrRExYUEFXWlFOam1menN3enhGQlVXZVpDZS9WUk9s?=
 =?utf-8?B?NVNnN0crTXpjWVY0UFB5M3lXaHVyWFZxMGVHdFFtZkl4WHY3d2hTWm9aY0Vw?=
 =?utf-8?B?WkNDRHE5T0tmZUZoMi9Tc1VsaEdhOHRBSndzNHlCNVdPZzJ5ODlmQVU0UU1B?=
 =?utf-8?B?RmlLVzZRd3liQzBHZkZZQVh0eUpSbFNvYWY2dXdOeTcvZG80Q1ZjcEZNWVl5?=
 =?utf-8?B?MUVwTVhvWjZzTWhyU0QwWlRLazJNMDR1S1FNYlo1SVZrNkNtVTlFdGdDNmx2?=
 =?utf-8?Q?j8wSNhb5iYLoWKZo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV1PR03MB120935.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b8c7384-fa4d-4d82-e17f-08df59c30d06
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 09:17:17.6932
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gjrE4cZnbqiHYO0jyJh1EX2Gha9/wW8VyjDl11yIkJHmWfZEPCWsF5K/HxHWe2s+ymMAUOT0E1LGp3cVlWoeZsJ2iBPwvD36w/RyhBGF8lI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR03MB059075
X-purgate-ID: tlsNG-c1860d/1797239840-CD74B87B-17E2B54C/0/0
X-purgate-type: clean
X-purgate-size: 1556
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cGNpX2hvc3RfY29tbW9uX3Byb2JlKCkgcmV0dXJucyBOVUxMIGZvciBhIG5vZGUgYXNzaWduZWQg
dG8gcGFzc3Rocm91Z2gsDQp3aGlsZSBldmVyeSBvdGhlciBmYWlsdXJlIGlzIGFuIEVSUl9QVFIo
KS4gQ2FsbGVycyB0aGF0IGNoZWNrIG9ubHkNCklTX0VSUigpLCBzdWNoIGFzIGR3X3BjaWVfaG9z
dF9wcm9iZSgpLCB3b3VsZCBkZXJlZmVyZW5jZSBOVUxMLiBUaGlzIGlzDQpub3QgcmVhY2hhYmxl
IHRvZGF5LCBhcyBkZXZpY2VfaW5pdCgpIGZpbHRlcnMgc3VjaCBub2RlcyBvdXQgZmlyc3QuDQoN
ClJldHVybiBFUlJfUFRSKC1FTk9ERVYpLCBhcyBkZXZpY2VfaW5pdCgpIGRvZXMgZm9yIHBhc3N0
aHJvdWdoIG5vZGVzLg0KVGhpcyBhbHNvIG1ha2VzIHBjaV9ob3N0X2dlbmVyaWNfcHJvYmUoKSBh
bmQgdGhlIFp5bnFNUCBwcm9iZSByZXR1cm4NCi1FTk9ERVYsIG5vdCAwLCBmb3Igc3VjaCBhIG5v
ZGU7IGR0X3BjaV9pbml0KCkgaWdub3JlcyBib3RoLg0KDQpTaWduZWQtb2ZmLWJ5OiBPbGVrc2Fu
ZHIgVHlzaGNoZW5rbyA8b2xla3NhbmRyX3R5c2hjaGVua29AZXBhbS5jb20+DQotLS0NCiB4ZW4v
YXJjaC9hcm0vcGNpL3BjaS1ob3N0LWNvbW1vbi5jIHwgMiArLQ0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJt
L3BjaS9wY2ktaG9zdC1jb21tb24uYyBiL3hlbi9hcmNoL2FybS9wY2kvcGNpLWhvc3QtY29tbW9u
LmMNCmluZGV4IDkwNjBhZmMxNGQuLjQ2ZjM2YWE1M2EgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9h
cm0vcGNpL3BjaS1ob3N0LWNvbW1vbi5jDQorKysgYi94ZW4vYXJjaC9hcm0vcGNpL3BjaS1ob3N0
LWNvbW1vbi5jDQpAQCAtMjQzLDcgKzI0Myw3IEBAIHBjaV9ob3N0X2NvbW1vbl9wcm9iZShzdHJ1
Y3QgZHRfZGV2aWNlX25vZGUgKmRldiwNCiAgICAgaW50IGRvbWFpbjsNCiANCiAgICAgaWYgKCBk
dF9kZXZpY2VfZm9yX3Bhc3N0aHJvdWdoKGRldikgKQ0KLSAgICAgICAgcmV0dXJuIE5VTEw7DQor
ICAgICAgICByZXR1cm4gRVJSX1BUUigtRU5PREVWKTsNCiANCiAgICAgYnJpZGdlID0gcGNpX2Fs
bG9jX2hvc3RfYnJpZGdlKCk7DQogICAgIGlmICggIWJyaWRnZSApDQotLSANCjIuMzQuMQ0K

