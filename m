Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0045606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=WrMTcjQ0
Received: from list by lists.xenproject.org with outflank-mailman.1547651.1722253 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdy7-000504-RD; Thu, 24 Dec 2026 08:14:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547651.1722253; Thu, 24 Dec 2026 08:14:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgdy7-0004zw-Ni; Thu, 24 Dec 2026 08:14:35 +0000
Received: by outflank-mailman (input) for mailman id 1547651;
 Thu, 24 Dec 2026 08:14:34 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xgdy5-0004zk-Qs; Thu, 24 Dec 2026 08:14:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgdy4-00EyXt-U4; Thu, 24 Dec 2026 09:14:32 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b2cd463-e002-0a2a0a5209dd-0a2a450ca80a-8
 for <multiple-recipients>; Thu, 24 Dec 2026 09:14:32 +0100
Received: from [52.101.72.100]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b2cd468-f479-0a2a450c0019-34654864068b-3
 for <multiple-recipients>; Thu, 24 Dec 2026 09:14:32 +0100
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com (2603:10a6:10:471::7)
 by AS8PR03MB10040.eurprd03.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 08:14:30 +0000
Received: from DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e]) by DU0PR03MB9173.eurprd03.prod.outlook.com
 ([fe80::6872:44c2:80b:c50e%4]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 08:14:30 +0000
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
 b=kv618SiXd5dIb9NWg4MQAii+8e6KE2VcXVr+v1AFjWsTg41nHDSxSAVFuHIO+mCQN3ntU19gxbGHRfWz7xN4baeVCFH8L/ky0PasZICjW1eZjrzX1UWOcb8a+v/4zkrYdQjlO7rKTjlRc+IwOx1dku2yXcOLdF9bHerf+tyfLlqbj6bmaoN56WwFS3qWzEGKxw+wTBaduYT0TaTXQDHMVzt/2BOZ9O0Qb2cIHIpw34I12Oo71FoE2JjmMwvGU7CWB6n120pekvTsJdW/aymcF7DhCrR7PRCg5zldShjUPPNb5TBhwVzzzF01VQWOJeTrxb9xRrwkPOb/gYJ48Y/rWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RD2k5XYoVS3In2ReYlTPMc/zhl/kfo406Kjq0ZDMMdc=;
 b=SWsiWdejo213wgqU+UsF9LfzOesuupvshyL4jJRJUVrfDXl5fOBnpsyIUzmuXlfPYRY4LHvH8A7NRx86gcfksJce5IOVBpPuV2PP+L3z38K2PY+ivMNNdsLYNwJkuyW7pQMxetFgIhko6QKMWI3FljRnhG4slndYaJsDL/DpAtmpkqVf2NDplf2GAs7EYbNc/fGDqFDXRDZy8k23gjACUIE1a306FPBIPsLl2Qt5Q8/NuOEv30k/V7H5xzqJ82ktUnI2EC400Cx+M+DlDmL2Llj0zUZyPgsTo1yUUHk3YyLDPIC9cujjRSQB0NJcIRy/6xuzbB6YkenHcoOqiDKG/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RD2k5XYoVS3In2ReYlTPMc/zhl/kfo406Kjq0ZDMMdc=;
 b=WrMTcjQ0iIvlgucEuIo+TC1yJ3f9WjD4jGWuqrD1ehOJPoXo0vTQiKL3xISvbDuUx0PvK6O+ajq0viTuMJn7WrCc1U5dGh8jJtGPfYTNe1w+gvpnbybwNRAxHZiTqnSJ2Mp0mi0fWd41l26c3taUnJuX/TrQQiKku8nj1D2kX2OeRwxAEhy80HysVx5sk13egkCnZBJ8HD3mSeS8fWJDjx5HjIkkQY3V3UXGevfQsCZpGu3owxd8cHattOe6NrRXgV8i+Ff9ocaMcgjXNwEhh7uy5Zt7gpgfa9qe0yMPdUxbRQQW/rU8koi0bfM52D9Zx6iwrNKHSJf6xu1JLLv3Yg==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Mykola Kvach <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Mykyta Poturai
	<Mykyta_Poturai@epam.com>, Jens Wiklander <jenswi@kernel.org>, Xen-devel
	<xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH] xen/arm: allow CPU hotplug with TEE mediators
Thread-Topic: [PATCH] xen/arm: allow CPU hotplug with TEE mediators
Thread-Index: AQHdkzNqqHmmiSx9j0WxrGht45VycLdr1zGA
Date: Thu, 24 Dec 2026 08:14:30 +0000
Message-ID: <DNSTA0D4Q22K.2RLVHFD0RMQHC@epam.com>
References: <20261223231443.1115626-1-mykola_kvach@epam.com>
In-Reply-To: <20261223231443.1115626-1-mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU0PR03MB9173:EE_|AS8PR03MB10040:EE_
x-ms-publictraffictype: Email
client-request-id: 698d7530-df00-440b-bdc8-b5af7add9399
request-id: 0bd5ed97-e337-4a97-41cf-08df6195ef67
x-ms-office365-filtering-correlation-id: 0bd5ed97-e337-4a97-41cf-08df6195ef67
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|7416014|366016|1800799024|376014|23010399003|10067099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|11063799006|261022105027099003|38070700021|56012099006|18002099003|22082099003;
x-microsoft-antispam-message-info:
 xIg+ubSV2yBK/AgU7+aI56Jn8xIE3K9ox5wyQE2AHCu6f1c53XoZwInoUgVlSCNFx+myO8sbI37ch2HBuFYCNRUGS4iGSI6qXMZmYI4l4kBvgTSJVCNBd6AfSkUHwazAuvQ+elYVh1sV37MOyfZbqPBvdc8Z7W8GJtEKe/rc22ExFLGZnVACVF00Fpt+JCVmbejV6sXCWkPngNgD8TrRTGfKEwOt7F+FCxlC2sojCCcMQDhVbwGs52tc5Pmltn28j2zQPyIYRFa/a7mTjEa/7LSPzaBHp03opbMdTiy4nwXxx2RRy8CBVOiJoaeHh6SEtzA5638w1CGsGt9OGh3TZUt1BMhYWhaqE0j7Ws6qpDVi8ylMHILrB/X50yKls1lPZcJxllceooU0yLSWFLI/qNWsEdMqRLA/HlG9RXrY5JjR6eXeq3CZXSznYly1SkBmEZPad73CbypSQnkj2rvLVwdO1JFS1l/f0CsNcvvuqm3PUj4jF4Me9t1oP7a8M0khxgn+jPwMdylGAgMFhbhpjIJQdcL3171h8R98n8watwlWR2nH2TenHV/yBUSfahSpi6huy9LO3w5Jq1fZ1yND8Mbl0j/Ids/cUfuo76+UfNewCduoz7bNlx7vaU+ZCIRm+1zmdy6HKefeA/FH3hxm0mzsT60vWoxCskBK3WNsvqLJ6zYK4U272yLxSZzICWFxO3+C30F9qnqHDJyRvQHvpMoyNM42IePy9JVjfYHgPj8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(7416014)(366016)(1800799024)(376014)(23010399003)(10067099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(11063799006)(261022105027099003)(38070700021)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c1g5eE5DMXVSWTlvNmJaRHhKVzl2cGs3aEs1UGYwb0dSWmVHM2x3aEtaQVQ4?=
 =?utf-8?B?Ny9jOStCcHRadXBxN0VhTEpGdTBuNHBwcmRia3p1a2pySGo4bFNkWElGVjIy?=
 =?utf-8?B?OGpmTnJpa1NSR0pvd0N5aGdlWkUvSzUzbGJCcWkvWVllbXpOd1lkZTFOTXFY?=
 =?utf-8?B?MVlNVVp4aW1yeVFhc2JmanhXaW9iSi9iSjF3RlNZQU95MnZLSXArd0srYS9s?=
 =?utf-8?B?dUVQOSsyMG5XTG02VnBkZmxRT2Q3aDdWN3FoMmRxbGV0Rzh1WHpyb1I3UU1P?=
 =?utf-8?B?ZlhTZG1ERUs3b3J1d2J5Y3p1MDcwQWR4RzZKN29TeFB5aERDVDVVWGdRQklR?=
 =?utf-8?B?enlpUkh4QnNiYlZ1dDJQcEJIU1dtSFIwWm90ZFVKRUhmMndaTDBPZDMrY2lO?=
 =?utf-8?B?ZERyUy9VVU00UDRDeDV3aFpWUFFqblQ5REQ1M1dKdE14bGo4NVBydFJpQWwx?=
 =?utf-8?B?akxDS1cwaG0xSFV4elprbi9BTnBHdTFtb0pQZ0d4YW1RbU80SW5rL0t0SWlI?=
 =?utf-8?B?dWdmczJFN3F0c2NTOFd0c2JjUWVxOVRrMEJGc0RpaTJ3MWg4SG9uTi8vcVk4?=
 =?utf-8?B?NzBraWpRYzFVNVRpRlJwZ2JKRkZPS2V1UkMxS25CTHZ2amhNaVk0R2RsU250?=
 =?utf-8?B?SmUwYnRZU2RwTFIxN0trcDRWM2t3K3J0UU0wQWhZR0RhVFFKNFpmQXFCdmdS?=
 =?utf-8?B?eTM1azBuQmZ2Ris0eFAvdTNLMHFJcXdVZ0NpckZ1OXpxcGlpT1Z2SGp2MmRz?=
 =?utf-8?B?OXRNMUdMbkpKSllsTHFMZnArSUZNVGhJV3lnb2MvYlgweDc2cnJIUDhlRDJn?=
 =?utf-8?B?UlZuRXN0Yk83VFVyWnVwRW5KdmVqMXROQ0NjQXl2OGFEeUMwMEJPMFpWSTBC?=
 =?utf-8?B?ajdBaEFERndza3R2NFpYaUpYZ1hXZGw4RXA2aStHa0lRbU5uYTRGdGplc25S?=
 =?utf-8?B?TjFSellERW5jdlNIWGJzeFJmaTZ1aHZTZHNlMU1IOUxXWEJtNm5NRWlrZXFm?=
 =?utf-8?B?Q2RYQlVUV2c4WStSTTMwSmJLK0FQc1FjZUZ3NDlMM1NacTl5U3N0eDRIc2hw?=
 =?utf-8?B?WEJKRU1CaCtQYnFRdHIzMGRHK3F2bzJIdlVsT2VaQzlwdjVhYWNsSDRSekJF?=
 =?utf-8?B?ZGpRT0RueG9BcitIVEw5TWJ1NklQQUJwdG1jZytLT0FwbXpsQUJTbm5Ubjl0?=
 =?utf-8?B?RFJ4bnpHVU5VT0d1ZXJKOHdMUXpiMklIdzUzL0xrbXdsQ2JoZ2pGMTc3bjRJ?=
 =?utf-8?B?VnpOZldYM3VDcFBiUWV4b1RNRzJ1WGRRM3F5MEZoMm9nSE5mQ3VhM0puVlFM?=
 =?utf-8?B?b3dlbjJadHZMVUMwK2VwLytYcDZlMFJ4eWRrL1pNMTR1Y3JZZ0lPbFlXTEFB?=
 =?utf-8?B?cGxhem8yU2I3Y243bitMNVZNcGVTSnNFREZUSWZQMDlKWXdpSitVdkZiNzA0?=
 =?utf-8?B?Ym4zVzNMWGdaZlJmWEZZVVl3L2xCaWoySVRiWnlyMEF1ZjZKUDE3N3FBZitx?=
 =?utf-8?B?QkVUcm1lajg5Z2FoNlgwREpnQTlyVmwzUVhITWFUcHMyR0xuZEljOVdDMFk2?=
 =?utf-8?B?NnZqS2NHcmFianI0RTJhTmxqTGYrSFgzZXIvZVNUV211Zjd2K29vMmFBKzRY?=
 =?utf-8?B?QjUvcDFUVmpRMGZsbHkvNlVHWTBsVmRKdDlpNUV1T1Vrd1NIQXFUUFpMNnlt?=
 =?utf-8?B?ZlRDOWdQdjBlNTlselNicVBEMDNIVHA0eDR6UCtxNUdqSUtlRFlDVTVpN3Ux?=
 =?utf-8?B?ZFY3SmdERjNSdmtwbkYwRmUrQTNNYk5QTTdBRW9uMjR3WWsyVXF6ci9MZ05V?=
 =?utf-8?B?YXY2NWpVd0dwSWU1ZnpIMGw5bUZlY0hmVnlnUkhZOXovc0YyU0NVdGg5eVpN?=
 =?utf-8?B?MEhSSjBRTDBLNHY4ck5rKzV2MCt4NWpwRmRNcTdjUVpFSEhkZ0FSeHF0ZXRR?=
 =?utf-8?B?QVcyODErZU9pQ2d2VElhZjZhL3FVdVIza2UxN2U5TUNESnJXK0xrb3FBM3Ey?=
 =?utf-8?B?dVBXL2dYbDU2SVhOUFluS21rczc0Y2NnSU14TmpXZzNldCtRcE16RzFjSEsy?=
 =?utf-8?B?enI1RnRyZUswUkVDTlRZSjQ5dEtVWnFiWVdsa2ppZWRDdjY5OU5TcCs5OTFz?=
 =?utf-8?B?NGtQMzlsZC9aanlmYWpqQVM5YlFMSzRCZVNqTzh3Q2JEWFFpdUZrakViZHly?=
 =?utf-8?B?Zytva21pZ3F5b3M2SndoVlJaYkhZWk5GOThDN0pheUUwemlnbXRxZUUwTEN0?=
 =?utf-8?B?dnRranJSZ1NETGN4UGpEeHRnU1pxbVh3Ti9pc2FldTdUK01JSEtiYzkrUlVU?=
 =?utf-8?B?V1MxalNLRjY0QnVZUEtrdHBYUXMwcmZ4ZzNuREtudGRZaWw0RGtJZjQxd2FJ?=
 =?utf-8?Q?t/7LJrVmVUQqkEtE=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6E6165C906522A40872323EBFDCB0CA8@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0PR03MB9173.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bd5ed97-e337-4a97-41cf-08df6195ef67
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 08:14:30.4228
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lr3v+E0bemFTBQKTyZuVbFMIcOsbsEa+YFofVmLI9YlLg8+rY0KHgqNqoKDzUBu224sZnLgA1xoYagzowDo5Ng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB10040
X-purgate-ID: tlsNG-d25034/1798100072-50321A5B-C48B1D7F/0/0
X-purgate-type: clean
X-purgate-size: 1162
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1IERlYyAyNCwgMjAyNiBhdCAxOjE0IEFNIEVFVCwgTXlrb2xhIEt2YWNoIHdyb3RlOg0K
PiBDb21taXQgZmEwYzNlMDcwN2EzICgieGVuL2FybTogdGVlOiBrZWVwIGluaXRfdGVlX3NlY29u
ZGFyeSgpIGZvcg0KPiBob3RwbHVnIGFuZCByZXN1bWUiKSBrZXB0IGluaXRfdGVlX3NlY29uZGFy
eSgpIGFmdGVyIGJvb3QuIENvbW1pdA0KPiA5NGQwODQ1MTM4NzYgKCJ4ZW4vYXJtOiBmZmE6IGZp
eCBub3RpZmljYXRpb24gU1JJIGFjcm9zcyBDUFUNCj4gaG90cGx1Zy9zdXNwZW5kIikgc3dpdGNo
ZWQgdGhlIEZGLUEgaW50ZXJydXB0IHRvIGEgc3RhdGljIHBlci1DUFUNCj4gYWN0aW9uLCBhbmQg
cmVtb3ZlcyBhbmQgcmVzdG9yZXMgdGhlIFNHSSBoYW5kbGVyIGFjcm9zcyBDUFUgb2ZmbGluZQ0K
PiBhbmQgb25saW5lLiBUaGUgT1AtVEVFIG1lZGlhdG9yIGRvZXMgbm90IHJlZ2lzdGVyIHBlci1D
UFUgaW50ZXJydXB0cy4NCj4NCj4gRHJvcCB0aGUgIVRFRSBjaGVjayBvbiBBcm02NCBhbmQgdXBk
YXRlIHRoZSBDUFUgaG90cGx1ZyBkb2MuDQo+DQo+IFNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFj
aCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KPiAtLS0NCj4gT24gQXJtIEZWUCwgRkYtQSBub3Rp
ZmljYXRpb25zIHdvcmtlZCBiZWZvcmUsIGR1cmluZyBhbmQgYWZ0ZXIgMjANCj4gQ1BVIG9mZmxp
bmUvb25saW5lIGN5Y2xlcy4gVGhlIE9QLVRFRSB0ZXN0IHBhc3NlZCAyMCBjeWNsZXMgd2l0aA0K
PiB0aGUgc2VwYXJhdGUgb3B0ZWVfcHJvYmUoKSBmaXguDQo+DQoNClRoYW5rIHlvdSwNCg0KUmV2
aWV3ZWQtYnk6IE15a3l0YSBQb3R1cmFpIDxteWt5dGFfcG90dXJhaUBlcGFtLmNvbT4=

