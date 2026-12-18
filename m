Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE54606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=gCqRPWjK
Received: from list by lists.xenproject.org with outflank-mailman.1540041.1717978 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWb4-0001Ay-Lx; Fri, 18 Dec 2026 11:58:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540041.1717978; Fri, 18 Dec 2026 11:58:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWb4-0001Ar-Hb; Fri, 18 Dec 2026 11:58:02 +0000
Received: by outflank-mailman (input) for mailman id 1540041;
 Fri, 18 Dec 2026 11:58:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xeWb3-0001AE-6D; Fri, 18 Dec 2026 11:58:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeWb2-00AxT8-JA; Fri, 18 Dec 2026 12:58:00 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b251fc3-8faa-0a2a0a5109dd-0a2a450c8f42-6
 for <multiple-recipients>; Fri, 18 Dec 2026 12:58:00 +0100
Received: from [52.101.72.117]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b251fc8-f479-0a2a450c0019-3465487566b1-3
 for <multiple-recipients>; Fri, 18 Dec 2026 12:58:00 +0100
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com (2603:10a6:10:471::7)
 by PR3PR03MB6410.eurprd03.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 11:57:58 +0000
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e]) by DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 11:57:58 +0000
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
 b=mzP3pi+Q545zJNTB31UxhLVsWmvEYAOYSEc7OdEPUzIBtNhwDPPzCBbkBBNtW/lnVAxXKz+lqLa3McKXa1c7Vql0wUj/kHkmvQtCj6WxnT02N/IIjWDD/jHK/mZ7B4Zj11ML5Pcw4y1pnnNwR/j8arT9RKWZPMbNiegnLGh12awKe1S/MdIOVksp2RyZxXrVlLPDzp9uymh0gEi/ho4M2/2qRSErmHbZrjd5rsN3ZoSEh7nsjHCggkj8P706/pbGmWnIOa4GfpxJVxZjIkOTbSHCvbc4ZuIKpJDzweIQ6REeMFlw4BQ7hayo7VMGFgkQDO9cnCjUSIMJwz4n6VzgoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eGJ6FLPrhGmLtvHeFr1eFp1u9fTaMDRfn/I7BP7SGp0=;
 b=JE8/BD7tcdY5qY7ag0zyfEbdlPO/sGONB/XnRPu5YG4IRNtQdtTmX0FyUMuKGYDfMw1PbYL4wH+32R3XRK+AZZSmFxEihm9L8vhxCqsrTs//MlXI+xmusX1rHIKD94S78dx6hgg5hNXZtQDUvvO00qTDYIOUFxWuJiTpkxmT03a+oE31G7jnwGs28vOGMsKc3PzU6KcRMUNaLleKiL5D//AnG+H+zSfYu6uN5FEG5+Cyi/xAwAtpwVl4ENypW3UNRne1tG+AijoNN08uL5bKpfPvOCv1abfedrkKlEmsP9H4QlwJLeNnmc6UxamlGcL1fG1wGkeiJr+c54g7S3ACXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eGJ6FLPrhGmLtvHeFr1eFp1u9fTaMDRfn/I7BP7SGp0=;
 b=gCqRPWjKilsulKfzi29c32DfaJEwUezGlpAlVEOxF74YGGXVOCPrg0uhx3AVl5PKXmUnrccSUkUm334Z9ZTMhxHR+sNb0HCGzsudalYg0BjL1nrSiFSP9uDXW17oKWrYCsteNGi3rgkWqMTlf9fZDT7aUWo3T8nloPJC/XcPYhM5CUWx07AS1Or/stFpJrrRP7TJkM/1/48vOHonDu9P5+r2nx3k3bfL3iQMpGHBEnTdJimf0XT9o2ysvYbXCMqwc+9wuBXWjYw65m6v0R/Jl8KTy0hxSPgqakks6O6hYQyfpveQGQknkwJoyvyamUW0pJbT6W/72MPl9qjGInjHWw==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Xen-devel
	<xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH 2/3] arm/pci: Return -ENODEV instead of NULL from
 pci_host_common_probe()
Thread-Topic: [PATCH 2/3] arm/pci: Return -ENODEV instead of NULL from
 pci_host_common_probe()
Thread-Index: AQHdi6vqGXDbyXpiJU6FXnEOgQVYhrditrKA
Date: Fri, 18 Dec 2026 11:57:58 +0000
Message-ID: <DNNU9UF5KUAS.16P66XPX6BXXE@epam.com>
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
 <20261214091715.2026622-3-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214091715.2026622-3-oleksandr_tyshchenko@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU0PR03MB9173:EE_|PR3PR03MB6410:EE_
x-ms-publictraffictype: Email
client-request-id: b867acaf-f95b-4629-bc2b-d3c98ba1001a
request-id: 32dbaa0f-ac91-44ef-20b6-08df5cfe28d7
x-ms-office365-filtering-correlation-id: 32dbaa0f-ac91-44ef-20b6-08df5cfe28d7
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|18002099003|38070700021|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 +I7cjbjnLJy2skSdiwU5+I344/At7YcWkFYMl/XQ8zfOd9Bf1N058TVMPS++iz0GqFNIftmZwVFyFQFKnicQR1iLTaONPBIcLRP3XOVkk3UfGi00QWTRx6VheqQgYk1i2Hv/BcWLijg1TtTpmV7DlXEF4mDIgv1ymke61dwQCTxXO6YlENgnBWleW8qzJ/Qoh/MWfVY1n11YP6KEheL9HseK3W12s5ijf3vX3e/nXeczEeaIxrXRMQT+D+eYBgUVZkTpcjQJQJslrxgLdsQZyc+oBa4a4tsgHo6WNWRsf2JCx62qkTxoxhtWjKKA1sgNPYvvzJDSx5geK4AzkzfBfiXSr5OfNzU5heGbmyqZBVPFsRPkrifgfi+xafXl2XQd2yObvgTYxuhLJeM+Sbhtn1Fajs++mIY2OKSZUHYPo4i7iH/bh0EXrhrrUGh0h0K1B0YjZkpIfu2t1M4l+skzuNe7UBt2b39q+VHN3SNgGxAusyGqczbGMXVodVOZtzYCO/c5W8MeyXveWbE1JHkA9YSnKdr3qmVj1ahgCbFxiVYBqo2q40Mn3S6rq14pNeXpj9yMWUgtGZHflWmkq2zHSCssS24diG4luaV4WmqJhlIFcs47aNMlbve7Q1OhZUveqQX/VpoP8MGA+z7OL82ZyCH3fXOBdGSolQzZiN9bD7q5kWBxEeP79Cpu7Z1OJZo8JZCgcBPDa0rzcKd0LFNt5TJR70D0O8bZL1WuXCmI/S0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(18002099003)(38070700021)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Y3BtaUdUVS9EZzhyemMxMWxpWWZ6T3dZeWVhMFRLQjJSRTlmcVE1TmlRQnVv?=
 =?utf-8?B?UVRPVStRVHZ3U1RiYnl4MGRFYWJQcS9nZ0VpWnRDeEM2SStIUXJYTERVYUpw?=
 =?utf-8?B?eGUrREMrOXVXdVFNYnJERHEwUEEyQTd1enV0MDZGZ01DR0kzOWtZZWpkYzNU?=
 =?utf-8?B?Y25Nek1sdUVkSzNuYTJmM1Z1OUZIL3E2TzJ1Y3psQkNsZFBlOGRyeUY2Qlo4?=
 =?utf-8?B?bGlSWVBCeVJZSDFZN01HdU9WbHhyZ001SjRacVJyODVqUWFkbEI0eExaNzVs?=
 =?utf-8?B?UHI4MkY4eW5WOVNxNHBVa3FMZXdrRUIzR2syaFRZbWpaamZsKzRad2p5TnFv?=
 =?utf-8?B?NUIrZFordlo3L2RFZVhzRDZ6bUFuOUk5dzB2cDJGN284dGRVRStPNzdoSi84?=
 =?utf-8?B?K3kwcXhNVXlnT202YVN5OUhxakEzT3VVU292MkZQYzdXNXVUNXNxd2pEV002?=
 =?utf-8?B?T2tkQWVFVDlwWHFEcklqY3hkWEJZV0Z2eGFwelphWU03cEFRREhpaEZZMGor?=
 =?utf-8?B?cUlJTDczMGU2TGlES0FrYVhyZk1NeDZyOGFWVzBQYUZ4WmJnSGR1Y3pOWi9M?=
 =?utf-8?B?WkNROXRBaTRCdi9aeXhGVUJWb1BneHZUeHgxbEIzMmdDbDl5UEhmakNpWVcx?=
 =?utf-8?B?NE15V2VXRllydGp6eXpPNEJTYjBESHBvRTI3RjZSeWJaa05aZTliV1ZFUUtl?=
 =?utf-8?B?SEc0OGU2MTkrWWlBYWJKdjVxeTdxM1VHNVpSeFkyS25FYW5SVzFqSk5nN2d5?=
 =?utf-8?B?Z1U1YXBtVXB0TWh3dDJxdlo0eVNhRVRLaTdYK1o1eGlrY0lsenpJRVBKSEtW?=
 =?utf-8?B?Y21lSURWTi95UTNHKzhBSm15QXcvbjdpNDFFNDBMWjczQW9McVJhTFhUNHN2?=
 =?utf-8?B?QzBsaHlGNkRwTFFLM3Z2RnpxaTVwUXdadGhmdFVvOWcrLzhVbWVXRjJxd1o0?=
 =?utf-8?B?ODQvRmZPNjlwTGZXckhjeVoybHlVenhpTnRtNEZUR2tEcTdEKzI5MXhYaW0v?=
 =?utf-8?B?WmdXTmozYVlDTGNXSlE4clhrM1EyWEZEYktoSVBFNXBmOHJHdGtWcGd1MmZE?=
 =?utf-8?B?bTdqK3VKb2FXbnZjemxlc2QvRytPUEZIT09JalJTNEQxRTdPcUZPUjQyQnph?=
 =?utf-8?B?RkFuNDdMbm5GUWNiSS9IdTdEb1drYmpuSW5hZnFZanBSVTBWYUh3TGE4R1Q0?=
 =?utf-8?B?UjNPM2R5VTdsTXNoOTUzNm5vdU9ydXNsck83ZGhNNjlkVUhWelBybUhkeWcr?=
 =?utf-8?B?eTFXdnVDaENOLzJTZVJ3bUpaU2x5ZE1POXZWdzVMU1JnejhUTkQ5VWNwc3Zy?=
 =?utf-8?B?dzdvVU8zeTBJbGVaQjc2S0pnUHdEZ05IenRJMDFrQjdRSjhSdk9hamxHNXVW?=
 =?utf-8?B?TjlxTkFKMTVGb21TdWV1MkV0OVdteUdrNVAxaC9WdUg1VjZaRnAyTTltajd3?=
 =?utf-8?B?bkFjaW1CL2JvdG9nMHlUTXpwVUJKbHVXM2lXWStFTDFSa2oxckFaTkdMM1lO?=
 =?utf-8?B?MFVtWXZhQ1pHWWRSVkxaTEN6UUQzNC9tQXdJbWRPOC9tT1c1VXpmL0NkaWRa?=
 =?utf-8?B?RFNHQXdENE5Kd1ZWMzc0aDNlQ3hxRnN6NGJOTGIyYnZLSnRVVWV0RFNyZDRR?=
 =?utf-8?B?Q2VBbDl0YkQ5Y1JCU2RiTEcyUjZoYnFMUG5vQi9WV1F2L0tSZDNDc3ArMktT?=
 =?utf-8?B?WENPVHJ2ZzRzRG5DSlBtbFNmRW8weXRQZGFmZFpJa1V5M0k0b3BJYTh6QkpO?=
 =?utf-8?B?Q1o2TmFETU9ENktJTE9sTkRva2FFMVpXc3VvWmM4T1FXc241VUtZY2tHdENM?=
 =?utf-8?B?eTlrWSt5Q0o5dXk1WSt0U3J2RXFHUlUwMkZyOGZDQytVVzcvSHRDSGRINldh?=
 =?utf-8?B?QmQxSndTQUtRcDQvSHFvS0k0bUVCdFlJVndpSUJOdGNyWjdjNUEzK2JlZWdv?=
 =?utf-8?B?TjFFVU9pTlhjVC9KeUJsYnczVDQwT3QyZ3JqVE9teVNNM2YyaExqV0VWNFVi?=
 =?utf-8?B?czc1aFJ5L283WWgvbzFsSVRSQkVnZWhScTVJZkU1c2tvMXpZTDFYbGc0eGhj?=
 =?utf-8?B?RGhIdEYyQ0ZuQWlqa0tkaVVmcnR6U21lbkM4VVkyVkQvZTFXaTVuZm9lYkVP?=
 =?utf-8?B?amJMMkUraERvM1I0dGpCT2U2R3NLK3EwNFdFOEg3b1FkaW03NEU4UHVHajl5?=
 =?utf-8?B?VnU5aHpHSTJrVnA1a3NRYVpNekdpdVd6SlhsZEx5eXJXQmJqRHVDcFBDY25k?=
 =?utf-8?B?TWs0ZmRxMWR3dURud01zWEtOa2d6Sm5kZFNQcFJZTzZieHhNQ3ZWMmdqaWZU?=
 =?utf-8?B?YzY4OEthdmh2STdlaExDZ1k0a3J4ZVQxQTJUcHNvSEFtcmd3elZBdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0631CAFFCEC6F7418409AB386534EA0E@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0PR03MB9173.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32dbaa0f-ac91-44ef-20b6-08df5cfe28d7
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:57:58.5488
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6POyj/4H0ELFl1TqT+456Vj8IzqhihZaMqMuUA07hgfBBh0Qypes41WVRuyqmVwUP3yJR5F3j79uO0KENJDKTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR03MB6410
X-purgate-ID: tlsNG-d25034/1797595080-016C6A5B-5BE0F28B/0/0
X-purgate-type: clean
X-purgate-size: 954
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uIERlYyAxNCwgMjAyNiBhdCAxMToxNyBBTSBFRVQsIE9sZWtzYW5kciBUeXNoY2hlbmtv
IHdyb3RlOg0KPiBwY2lfaG9zdF9jb21tb25fcHJvYmUoKSByZXR1cm5zIE5VTEwgZm9yIGEgbm9k
ZSBhc3NpZ25lZCB0byBwYXNzdGhyb3VnaCwNCj4gd2hpbGUgZXZlcnkgb3RoZXIgZmFpbHVyZSBp
cyBhbiBFUlJfUFRSKCkuIENhbGxlcnMgdGhhdCBjaGVjayBvbmx5DQo+IElTX0VSUigpLCBzdWNo
IGFzIGR3X3BjaWVfaG9zdF9wcm9iZSgpLCB3b3VsZCBkZXJlZmVyZW5jZSBOVUxMLiBUaGlzIGlz
DQo+IG5vdCByZWFjaGFibGUgdG9kYXksIGFzIGRldmljZV9pbml0KCkgZmlsdGVycyBzdWNoIG5v
ZGVzIG91dCBmaXJzdC4NCj4NCj4gUmV0dXJuIEVSUl9QVFIoLUVOT0RFViksIGFzIGRldmljZV9p
bml0KCkgZG9lcyBmb3IgcGFzc3Rocm91Z2ggbm9kZXMuDQo+IFRoaXMgYWxzbyBtYWtlcyBwY2lf
aG9zdF9nZW5lcmljX3Byb2JlKCkgYW5kIHRoZSBaeW5xTVAgcHJvYmUgcmV0dXJuDQo+IC1FTk9E
RVYsIG5vdCAwLCBmb3Igc3VjaCBhIG5vZGU7IGR0X3BjaV9pbml0KCkgaWdub3JlcyBib3RoLg0K
Pg0KPiBTaWduZWQtb2ZmLWJ5OiBPbGVrc2FuZHIgVHlzaGNoZW5rbyA8b2xla3NhbmRyX3R5c2hj
aGVua29AZXBhbS5jb20+DQoNCkFja2VkLWJ5OiBNeWt5dGEgUG90dXJhaSA8bXlreXRhX3BvdHVy
YWlAZXBhbS5jb20+

