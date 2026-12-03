Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B517606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=pSQ3jF9D
Received: from list by lists.xenproject.org with outflank-mailman.1512641.1704620 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ8kH-0002Iq-4D; Thu, 03 Dec 2026 15:29:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512641.1704620; Thu, 03 Dec 2026 15:29:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ8kH-0002Ij-1X; Thu, 03 Dec 2026 15:29:17 +0000
Received: by outflank-mailman (input) for mailman id 1512641;
 Thu, 03 Dec 2026 15:29:15 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xZ8kF-0002HY-EN
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 15:29:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ8kE-00Gaf7-Ql
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:29:14 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b118ac7-8faa-0a2a0a5109dd-0a2a450394ae-16
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 16:29:14 +0100
Received: from [52.101.83.99]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b118aca-fae8-0a2a45030019-34655363d7e4-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 16:29:14 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by DB9PR03MB8775.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 3 Dec 2026 15:29:11 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 15:29:11 +0000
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
 b=te+Kv1GBRIeO/xCZeSETnb942xfm/Y8LC0eoef1guR3PyXsdZQ58SGp7RUbDn3+0Et4ZYkqPa6XjRKfAPmRRKjmmTxO+4zckUKJ6zeRQ5shGFmR2zmEVlMn27dGRIC3z53w2Hql6AYdISndbCearsK5MxRxJgplgaPGEnIbHzfxeTis94x4D+s5uaBjvx5/cJY/3Dg49awwaQSHHL2QcgZ5uJkqSf8VU4ea2Y/RqC7bru5QVPYX2yliJHCHGTy3ARg1yy3WTZz1ROuljYEdUP364kuaUP1C6s/KPfzcxaHi82lFUdI5htVQjp0b6wmf454/I497zmB9uwJSOQXe8yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=agqhlRu/W+iq3FeWEbTXMthKx85gRnWy/tMOcGP8Wg0=;
 b=L3HSh5vmwfYBlAdZZvFlShET/1dI0z6CrAxJ5DyJodxqtxevPueIy2/G005fPjByLWJ0ETY1ypD/ugJVAc2JgjFPheufqWWfIB/PIlEGMVJy84Yj3D3oD/nus5uJnZY4TmDP59NCxoiFxPkHdyKDV2/W423QLKu1Xtux14Zq5jrq7HqQeEtfvJeU4J0ejaGxYeW/GIzt74VcdXdfEqa67C5dvbtAMb5zJyYkQTQ1FxnB8Gg2ZoZHltAyoQmpbSvb60HbaRQ8t9fMpV794e07L1vAuSLnuhp2WY8CPlTrU0rvusMQ+YfjjemTuurUwzJMjJr9DysVrQkPGNKuEAt+Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=agqhlRu/W+iq3FeWEbTXMthKx85gRnWy/tMOcGP8Wg0=;
 b=pSQ3jF9DvyPrz9zpM1L4zS6qd8t7wt2hIrR4JxlbKxpK/3Cp3jxuSVWOgNRjvjX2dJUkoB4BrXAug3WEUUqpYVPd8xuC3f+D+/2KlWD8tVxaLVHDW1Z+inLPUby7+g4Jjf4A7MNcv2V9RBoaIz4xJIaPUbaMUkNutXBLYn8pLxyMU+tofcBSbAi5w2rr1ko2Z5hHs9OyHqxErsoIdl27aXeNG4EBQ7+1YYLy/WHb2M9RdnkjAizV4XM970o+6syDwmis63p/yiohpc0cuR9q9eciZaNKczsSEMxzedAX8tnPSaZGgaqx/powmg/dJ2xuhxpS2SGfLc9S5zKIExtgTA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Bertrand Marquis <bertrand.marquis@arm.com>, Rahul Singh
	<rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH] arm/smmuv3: invalidate L1 descriptors after publishing L2
 tables
Thread-Topic: [PATCH] arm/smmuv3: invalidate L1 descriptors after publishing
 L2 tables
Thread-Index: AQHdgzsLrmUHjv/WnkGkRgYrvDS6Sw==
Date: Thu, 3 Dec 2026 15:29:11 +0000
Message-ID: <20261203152857.56202-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|DB9PR03MB8775:EE_
x-ms-publictraffictype: Email
client-request-id: 99d6327e-659c-4a0b-9c6a-b08ec090345a
request-id: bc062b88-b2ed-4253-9b23-08df51522e32
x-ms-office365-filtering-correlation-id: bc062b88-b2ed-4253-9b23-08df51522e32
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|11063799006|261009223027099003|261021123027099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|18002099003;
x-microsoft-antispam-message-info:
 74ePaT7jwAxr7L7wyxcxV2/OziqAijUxD4gxuO+iEcuIbipmo+3546aGal2zIfp3TsTVoVI9aCLqjovB42bBU8I8B1XxhCujiwe+iL2H0qcxmlY/rxJdzhPiEjQGlQLN64de6PyOw3yRLSr9iohlrdMza6wWklPvuAo2ABtVguJaqmOoYWl5j+FvE5Bh+ZO7Fp64I7vYc1ytEavlR82jIckR/CEgN1OOA6cHRhQKJpKzBdSVMdK8hC3jyxc08t9YgxAIPhdQe15WAE3aRkb+AZjtONtq2MWTFQOtq2oQ2+pO+vJWH0QRdLQNKFZWf9avGcfyDp0Zb1NYn1SIxrZQnXHvroPTOqrWh0VSbQsTkvpovNE5FPaNQCbkCfVLOVlr/q5AG82h7vz6kcrhbfnO1l8FFWNXUzA1NQUHZGiUy5qXlHLiV05zoGx1IguaBBm59HLFQF9koMq2pBmCDCspxLSwlpHqnRrCQrVomEXiPDGX72u8eVuNHJtT5X2aYlBCCaBqmz+UgmlhnzgCrH7MJgWbSBJAlMH9WhEHUWS9n33buVbjzfauMwynCaUJhWfLAtBoGojWNvc3c1tqqPFLFEi+TZViae3b73gkG+MPqcOKJknFhwhSz0A1VzMDl+afwQ0n8FZ59nlQZQr2MYF8GAEgY9KWgiM28MyqUxOuLL9Rc9NiwKUPO/5ccnfWiNZgqAeQBM0nw8n1Zd2O6yIi/MXzSqrlsCOqKU6aTHVyZnU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(11063799006)(261009223027099003)(261021123027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QWF5QUNsaWpmS1lDT0VpNXRzK2ZLbFBDUUVoSU1pZTJsRTZJM0RwYlU0YzFu?=
 =?utf-8?B?S2E4VHptR3dmdllBVkUybUpoOTVCbWRvZTc4M25mWmgyRlVnL3h5WVJzdG92?=
 =?utf-8?B?Ui80c0ROSFpiVWE1KzNxbFpScHFxbnV3V1hMQ1FlV3FSa3BjMFNObVhBc3Yr?=
 =?utf-8?B?RGRsQTRtOVRmRHlFY1c5YmtGbnJ2VGdBSmJDT3J5YzNnZ1c5TW4wV1dkY1Nj?=
 =?utf-8?B?aFpqRFlWMk00ZzlsUXZoZTQ5a3lxYlBXSVJaRHVURzV1V0lBZ3dIOGY4RGda?=
 =?utf-8?B?YlpGbWRHbFdLWWFYVU9iblRNbmhQR2xSZ3VyYlVicjFuOUtmd1JQczZVN0x5?=
 =?utf-8?B?YmZRb3Nob2UxUVRCbC9aWUNBTGJPRU5NdWxwQ2pFa3JtZWZJMDgzSTdHM1RC?=
 =?utf-8?B?Rk4xNTZCOWhBMnF4T1pOTzJqa1Q0TkZ1MGdtZmZ4K3NzNjdsaTdzM3hCbm5r?=
 =?utf-8?B?TEFMSHZ2c3R2RzhmY3IyaWhtVUpSZjJJUW1qZGYwSGxiU0dScGgzYmFMaE1V?=
 =?utf-8?B?ejN0SjZibVlHdnB1TzJIOHNtWWJMd3ltMUZTeWh3RVBOZ2lTSTNnRVplU2s4?=
 =?utf-8?B?ZFN5TlpWUmdsR3EzaWRVb09ObmdHVTBSNGhmeDZVdm4yZzF3SFZOZHJueHJF?=
 =?utf-8?B?bktoendyaU5yVjUzc2NDOWRNN3Vham5GcWVucmc5bllrY0pRc21BZ05Iekw5?=
 =?utf-8?B?aXEvSGJzWWU2RnZ5UnhrZnFZK2dsdVY1dGlheUF4NW9DM0NxQWRPT1RWejV4?=
 =?utf-8?B?UmtwMnY4N1BVd081ai85UkVNMk9UdVlnejNCWmk4QUJTd0orVWJ1NERnYlVw?=
 =?utf-8?B?dERhZnpDcXJkTDRzbU5nbHZZRHFkTHZ1MFZBYTRXWlY4UkFOUWVqRUMxNklM?=
 =?utf-8?B?YzMzM01TbXFXR1BEdEoybGpzMGxxSlU2aXNXT2svNjVvUjdlY1VHVlJtMDU1?=
 =?utf-8?B?MWdpOTJQNlVYT0FjZi9iTnB0K2NPRHArWVFtZVFPWVk4SUFFNHRqMFRCaVB5?=
 =?utf-8?B?eHZQdkhrVHpzdjdUbm1WNHUxZUVSY25oYTlUZ0RNRVIxQ05Fa2dCOXdRU0VH?=
 =?utf-8?B?Y01VMWhBN3RGbnRobXZrMldncnY3TEgxeU9kTERRcGRGSWZlaGRtTGZuNG5l?=
 =?utf-8?B?ZW9SckJyNGx4d0thS3VpdjJRYTIybHUxZmloeVVSSjE3YmUwMitFb2cwNXky?=
 =?utf-8?B?NnBCcFF2V3Eza0lRY3lHd1NwMExub2hCbk12ekFXc2VhWUJKek13c1JwRXJw?=
 =?utf-8?B?M2RLeEM5ek5aVEVkTkVkTXNseGRMSFppSUw5N3ZuT0FlWTYwN05neXllNzNj?=
 =?utf-8?B?ZlZybVZWVkJCRXhXK25Ld0F0ekw5bUxVWGdXZTJoVG1DaUtXVzJVQ3RYVnRi?=
 =?utf-8?B?S21FV3pUUHVzS2c0Vmh1RFo3TWxuVVI3Q2pRbzc3Zmo3Z05mWkR5MlM3SUNN?=
 =?utf-8?B?aVJuMklKNEVldkwxRFhpSmtUZ0RLZ0pReEtiUHFHYU9wMU05bXZRZlB1WEFa?=
 =?utf-8?B?ZmFCdUJEMzB3cWhwdnA1cDRDTzRKQmZBSG5GNzkvK2xaNnhlT3g5OU9ZYlI5?=
 =?utf-8?B?WFlXeWwrRG9BSHpKaWRCL1ZlMTV4eTJHYTFFeDNLekVUTzk5K2s0RVl4eXRB?=
 =?utf-8?B?bkRKUE13ZURoMmFQcytGdVM4aXRaTkpiMFB0T1lEVDFncWVya0h5WGhsUTZE?=
 =?utf-8?B?aHBtVzIxc08raDRQYlFKU0F1bnhhK2w0cE9Ib21VN1BLWU1ybkJzY2Q3amUw?=
 =?utf-8?B?TlpKemphY0VwaHpyK2FtT09XWXVnNEc5cm9OaHNqSmpoOVFCNk5kcWdxMEc2?=
 =?utf-8?B?b0JMQUQ4dUs0cUc1eG5McWlKaEt0dExoTWlOT0N4K1lqM3o3TXJZRlovVFVw?=
 =?utf-8?B?eXFaNWhoQkI2dzZJcHpsMGpNY2srTFZiUXlWN1ZWMXE3cDg2Y1FOa0dYVVQw?=
 =?utf-8?B?ZXF2U0NLQTRBUnkvcVA1MCthRFRBbHFGSUFpODZ3S256Vi96cS9ndW16K2hC?=
 =?utf-8?B?eDlnVk5WODVmYjZURmU5MzdkWHNNd3QwUHhKQld0Rytmd2VqdHp1UkFFRFd2?=
 =?utf-8?B?MWZVTStBVXV5MktHckY4QkVNckU0UHA5UlpaVGxjcU9vWkRoVCtUcnk5N2Vx?=
 =?utf-8?B?R2NrRzV6WEE0d2pFZDltSHMvc2U4eEhYb1BwcE4xMjZJUGF4cW9sZGRaTDF1?=
 =?utf-8?B?YlFHcmxkK3ZzMG9VNDlWZmxoUWZhNTBrR3ZFV25QOUtNMjRJYXpvcGpFN1Bu?=
 =?utf-8?B?dDAwNDhvNW9IODdZYVI0ZnFFbFZFTitLTGt0QmphRi90blUzK1locjM4ZG0w?=
 =?utf-8?B?TnRDZU9hTENjTDNXYUQ0NnMwdUkxY2E2SjdxdmxhWjBzVzhqL3RKdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc062b88-b2ed-4253-9b23-08df51522e32
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 15:29:11.3933
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: U4dTM7Wu4ThKIdsMkRCRGR2mnJFHwX5o38LJB3S1PcCurXuHY29HLid98pC37yad7ISf/uA+Ruvce3EfK2HZlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB8775
X-purgate-ID: tlsNG-33051d/1796311754-762FD4E9-DDC9C956/0/0
X-purgate-type: clean
X-purgate-size: 3770
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIFNNTVUgbWF5IGNhY2hlIGFuIGludmFsaWQgTDEgc3RyZWFtLXRhYmxlIGRlc2NyaXB0b3Ig
YmVmb3JlIGl0cyBMMg0KdGFibGUgaXMgYWxsb2NhdGVkLiBVcGRhdGluZyB0aGUgZGVzY3JpcHRv
ciBpbiBtZW1vcnkgZG9lcyBub3QgcmVtb3ZlDQp0aGF0IGNhY2hlZCBlbnRyeS4gRXhpc3Rpbmcg
bGVhZi1vbmx5IFNURSBpbnZhbGlkYXRpb25zIG5lZWQgbm90IHJlbW92ZQ0KaXQgZWl0aGVyLg0K
DQpJc3N1ZSBDTURfQ0ZHSV9TVEUgd2l0aCBMZWFmPTAgYWZ0ZXIgcHVibGlzaGluZyBhIG5ldyBM
MiB0YWJsZSwgdGhlbiB3YWl0DQpmb3IgQ01EX1NZTkMuIEtlZXAgTGVhZj0xIGZvciBvcmRpbmFy
eSBTVEUgdXBkYXRlcy4gVGhpcyBpcyBuZWVkZWQgZm9yDQpib3RoIGNvaGVyZW50IGFuZCBub24t
Y29oZXJlbnQgU01NVXM7IENQVSBjYWNoZSBtYWludGVuYW5jZSBpcyBzZXBhcmF0ZS4NCg0KQXJt
IElISSAwMDcwIEQuYSwgc2VjdGlvbnMgNC4zLjEgYW5kIDUuMSwgc3BlY2lmeSB0aGUgbm9uLWxl
YWYNCmludmFsaWRhdGlvbiBhbmQgcmVxdWlyZSBpdCB3aGVuIGFuIEwxIGRlc2NyaXB0b3IgYmVj
b21lcyBhY3RpdmUuDQoNCkZpeGVzOiA0NTJkZGJlMzU5MmIgKCJ4ZW4vYXJtOiBzbW11djM6IEFk
ZCBzdXBwb3J0IGZvciBTTU1VdjMgZHJpdmVyIikNCkFzc2lzdGVkLWJ5OiBDb2RleDpHUFQtNi4x
DQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0t
LQ0KIHhlbi9kcml2ZXJzL3Bhc3N0aHJvdWdoL2FybS9zbW11LXYzLmMgfCAxMyArKysrKysrKy0t
LS0tDQogMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkNCg0K
ZGlmZiAtLWdpdCBhL3hlbi9kcml2ZXJzL3Bhc3N0aHJvdWdoL2FybS9zbW11LXYzLmMgYi94ZW4v
ZHJpdmVycy9wYXNzdGhyb3VnaC9hcm0vc21tdS12My5jDQppbmRleCAyMzJkZjI0MjFjLi45OTZm
NzhmODNlIDEwMDY0NA0KLS0tIGEveGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYXJtL3NtbXUtdjMu
Yw0KKysrIGIveGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYXJtL3NtbXUtdjMuYw0KQEAgLTY0OSwx
MyArNjQ5LDE0IEBAIGFybV9zbW11X3dyaXRlX3N0cnRhYl9sMV9kZXNjKF9fbGU2NCAqZHN0LCBz
dHJ1Y3QgYXJtX3NtbXVfc3RydGFiX2wxX2Rlc2MgKmRlc2MpDQogCXdyaXRlX2F0b21pYyhkc3Qs
IGNwdV90b19sZTY0KHZhbCkpOw0KIH0NCiANCi1zdGF0aWMgdm9pZCBhcm1fc21tdV9zeW5jX3N0
ZV9mb3Jfc2lkKHN0cnVjdCBhcm1fc21tdV9kZXZpY2UgKnNtbXUsIHUzMiBzaWQpDQorc3RhdGlj
IHZvaWQgYXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZChzdHJ1Y3QgYXJtX3NtbXVfZGV2aWNlICpz
bW11LCB1MzIgc2lkLA0KKwkJCQkgICAgICBib29sIGxlYWYpDQogew0KIAlzdHJ1Y3QgYXJtX3Nt
bXVfY21kcV9lbnQgY21kID0gew0KIAkJLm9wY29kZQk9IENNRFFfT1BfQ0ZHSV9TVEUsDQogCQku
Y2ZnaQk9IHsNCiAJCQkuc2lkCT0gc2lkLA0KLQkJCS5sZWFmCT0gdHJ1ZSwNCisJCQkubGVhZgk9
IGxlYWYsDQogCQl9LA0KIAl9Ow0KIA0KQEAgLTczNiw3ICs3MzcsNyBAQCBzdGF0aWMgdm9pZCBh
cm1fc21tdV93cml0ZV9zdHJ0YWJfZW50KHN0cnVjdCBhcm1fc21tdV9tYXN0ZXIgKm1hc3Rlciwg
dTMyIHNpZCwNCiAJCSAqIHRoZSBTVEUgcmVnYXJkbGVzcyBvZiB3aGV0aGVyIHRoZSBvbGQgdmFs
dWUgd2FzIGxpdmUuDQogCQkgKi8NCiAJCWlmIChzbW11KQ0KLQkJCWFybV9zbW11X3N5bmNfc3Rl
X2Zvcl9zaWQoc21tdSwgc2lkKTsNCisJCQlhcm1fc21tdV9zeW5jX3N0ZV9mb3Jfc2lkKHNtbXUs
IHNpZCwgdHJ1ZSk7DQogCQlyZXR1cm47DQogCX0NCiANCkBAIC03NjIsOSArNzYzLDkgQEAgc3Rh
dGljIHZvaWQgYXJtX3NtbXVfd3JpdGVfc3RydGFiX2VudChzdHJ1Y3QgYXJtX3NtbXVfbWFzdGVy
ICptYXN0ZXIsIHUzMiBzaWQsDQogCQlkc3RbMV0gfD0gY3B1X3RvX2xlNjQoRklFTERfUFJFUChT
VFJUQUJfU1RFXzFfRUFUUywNCiAJCQkJCQkgU1RSVEFCX1NURV8xX0VBVFNfVFJBTlMpKTsNCiAN
Ci0JYXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZChzbW11LCBzaWQpOw0KKwlhcm1fc21tdV9zeW5j
X3N0ZV9mb3Jfc2lkKHNtbXUsIHNpZCwgdHJ1ZSk7DQogCXdyaXRlX2F0b21pYygmZHN0WzBdLCBj
cHVfdG9fbGU2NCh2YWwpKTsNCi0JYXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZChzbW11LCBzaWQp
Ow0KKwlhcm1fc21tdV9zeW5jX3N0ZV9mb3Jfc2lkKHNtbXUsIHNpZCwgdHJ1ZSk7DQogDQogCS8q
IEl0J3MgbGlrZWx5IHRoYXQgd2UnbGwgd2FudCB0byB1c2UgdGhlIG5ldyBTVEUgc29vbiAqLw0K
IAlpZiAoIShzbW11LT5vcHRpb25zICYgQVJNX1NNTVVfT1BUX1NLSVBfUFJFRkVUQ0gpKQ0KQEAg
LTgwNiw2ICs4MDcsOCBAQCBzdGF0aWMgaW50IGFybV9zbW11X2luaXRfbDJfc3RydGFiKHN0cnVj
dCBhcm1fc21tdV9kZXZpY2UgKnNtbXUsIHUzMiBzaWQpDQogDQogCWFybV9zbW11X2luaXRfYnlw
YXNzX3N0ZXMoZGVzYy0+bDJwdHIsIDEgPDwgU1RSVEFCX1NQTElUKTsNCiAJYXJtX3NtbXVfd3Jp
dGVfc3RydGFiX2wxX2Rlc2Moc3RydGFiLCBkZXNjKTsNCisJLyogSUhJIDAwNzAgRC5hLCBzZWN0
aW9uIDUuMTogTDFTVEQgY2hhbmdlcyBuZWVkIG5vbi1sZWFmIENGR0lfU1RFLiAqLw0KKwlhcm1f
c21tdV9zeW5jX3N0ZV9mb3Jfc2lkKHNtbXUsIHNpZCwgZmFsc2UpOw0KIAlyZXR1cm4gMDsNCiB9
DQogDQotLSANCjIuNTMuMA0K

