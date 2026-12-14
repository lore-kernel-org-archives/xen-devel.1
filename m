Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC6F606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=B5LQ6zBq
Received: from list by lists.xenproject.org with outflank-mailman.1530661.1713309 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCID-0003S8-Sx; Mon, 14 Dec 2026 20:05:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530661.1713309; Mon, 14 Dec 2026 20:05:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCID-0003R1-Iv; Mon, 14 Dec 2026 20:05:05 +0000
Received: by outflank-mailman (input) for mailman id 1530661;
 Mon, 14 Dec 2026 20:05:04 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIC-0003BA-A1
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIB-00FglX-Md
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:03 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bef-8faa-0a2a0a5109dd-0a2a450687cc-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:03 +0100
Received: from [40.107.130.98]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bef-195a-0a2a45060019-286b82623240-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:03 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by MI3PR03MB11916.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:59 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:59 +0000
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
 b=cYL4HG25RPUhlyCBYPdf/q9NGaWxvXSN5mXVMy+2bXyPt2e+IX4F/O54c4GobEvp0Yy2WvBKZZ9PaEIFsXRBDKCacQLeS+ULoMN1usrW4un8242SZYntPJrIOiqETTexO7BU9cK2iTSKf0vn0uHBdLMTqljtHZs/JOSwHZO8WkWG/uDbgFpLTinxLfyIEyi8TEtwPc6fPzOdWRhdX893n3BbbuinhXaF+sUYSPbuqhFwd3FnBAFIhadJVkS0915OiCD2SQFkKH4L3vWtzwwNVGXW0GzhDPQq0MD+GAMVh7LygetbGiHWm4T4W7DU8Vmdl6pdfQ9PWIfMBRcyCcdHnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3HWKZpKY3+TtMSTCC1tGK7nq7F3gqUY/lUmEF5pjnlo=;
 b=wP70F39mbMWcDLqdVziQs40szBgu+j1lljwLVjOBVYqsgkye3yyogYFjp6MojTdmna7VBiiC3zb3mofnNG41VL8mDRBsFQSYMW5CDzTFGGXKjwCFe/xoQk9k0iJ/e8hKQPCJI4GeB835X6SrQxX7YQioHAOSkXfR8TbTIDgf+WKFl/CyJKToCq+PLlint88cbRqK3yb2ihaNxvn3DZ2pDwivWsU3B8EexeoCEKQtd6H6SceEaSe2PAf4w3lzwZRJRzzh19Z3pCESoFYC3/OuRJaWREksLhDo7Uz9JwLwzE2avtpU9UdWTlKLUEwMklXNG2RXycXu6Ps71R5Vxd5FRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3HWKZpKY3+TtMSTCC1tGK7nq7F3gqUY/lUmEF5pjnlo=;
 b=B5LQ6zBqHyhaUyYO8gFzC4nks575ouAi2Ch9ifYK8469XVcPGShWFxyWovcHK21jtaKGBud/Aml3Lln6Ivbm7tgWcZzOypWpFZBQHfyR79tS0R0pVq7HLSLtUTBIVN8aez8fxMftCWilKWMG28k10ACbeh/AuC3Bf2XAP1DJ+CKRi7b12p21YO10jdz0oQOXf7kJyE0KA/2egZU5Y+VVEFPYs6oR/WtcQThhzOlv8r8rMbi0HQdPTD3JE4LaS/gPtU7A5Shi6lJWBKmgG2FObatEYjaaoCsdupiaZYJAzG8RbtHeaI7aYOKB5ULmGNxh72ljEh/IELJVzyyj2Xkb1Q==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 08/21] arm/domain_build: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 08/21] arm/domain_build: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZlRae9jX8XJkij9VCw9VypdQ==
Date: Mon, 14 Dec 2026 20:04:59 +0000
Message-ID:
 <4264178d85af58a1cba99a381170bd0ff3636227.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|MI3PR03MB11916:EE_
x-ms-publictraffictype: Email
client-request-id: 39790dea-b345-428c-972d-635a2a78881b
request-id: 0527da43-481e-494d-1ca5-08df5a1d8820
x-ms-office365-filtering-correlation-id: 0527da43-481e-494d-1ca5-08df5a1d8820
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|42112799006|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 MgEGcYepqn0NBXk/RyzsuttuNToaWB4VTR76z1w3BFfuXfOquRz3cak7LNEVMNqybk+/jRi9mt1mkYrb8tGS7wjBtl/ZxWViQPAcAT1JwYtJz/H/PvGQU/0R05i19I1O3S7j2bMg3cDZkluYaIgrJ9iDT+w0ZZ4kxMBs8MElwWnJvYI0n+GNxF3K+sYl6neH26rUT6Vgtzaf73DuDPMOwUnxYvXYu365EO9J6fFXW68RtqfieMy64KGanmUCtok2u3d6JbyCNbglz0fYMgWfu6iurl1Cuao4A3zg2gg4/sQD9tUqNuIS9VXtu29OT269ODGV4zCgBkWniXtWmixeq4rVDf5Vswg5ASyb/Dqqth529Y+mYYYMsn+DaQlKX19VIYW93OeY6UJ5IqavplTYsgxm37NNZbZ3+6UfY1DZ2M5YjwSls/qLIMEy0vFshhyeF744wLx5Xe/9Q8ElFJQIndStFtT/7Nx6MerX276nMZvWFXkMoS4edAxzn5RPUaEViQmf4GbigV6eyuBBSRJCgcKZV6GaG7Ul/kz46kdOTfx0Pc56k8Xgg0XfZbBO6eT+ffHijSpfXkTabxXARprD0DrgUlfdF01jSr3kim989WWhF0MPxfvQWYF1kjz3QjW8D/T/Y2WfwqjSDHZg5SfkZuUZ2BArHtAl95y6NbrX/a8I1IEGD4C4SfLosWoy51ecr215E8+3yXdr5wrdkN6LOriiia39geEuu9ohSLmP+jg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(42112799006)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RWx2V25hYWxtdnVPYktFanZ6UFA2Y3NqTFNTZEpFSzZibDM4cWJXRWh2OWts?=
 =?utf-8?B?b0hrS29GMytBYXJLZXZCQkFRdGF2UVJBaWpOMGtocUptZzYvazJvaE4ydVNv?=
 =?utf-8?B?ZUo3VXRsNGEzWGhNZjVWbW41cDcrRnVpMlNhUjdyclV6clhFUE0ydFJZTTEw?=
 =?utf-8?B?eU9LclBWMnEvbzNITk5uN2dtU0hNeTFXTmRtV0lpK08wQmZjMHhZOXhyb3VF?=
 =?utf-8?B?ZXVjSUh5ZHR1QTErNmpKUXkra0g3UW8vOTlXU2YrNVZKWlpmMEwyV0s4NDBU?=
 =?utf-8?B?ams3ell1dDl4aTkwQzVTRGtuTmZGU1NNMm85c2NUUE9HMTkvWW83Q003MWFN?=
 =?utf-8?B?VEh3dDNXY1NucG81NFdpK3Bib2NaaGIvQXlhL21TZXBPNFNOc2p1dUZmZEp6?=
 =?utf-8?B?VTE5YnZJcmdKUU9VNnh0b0lTKzN2YXRYRWo0TTBVNVA2b1ZMRzI1Z2R3K1V6?=
 =?utf-8?B?ZGt0dUs3NDlzTGpxeEZ0bFRNbDdTY1pPTkJwVTZkWXZpN1BRZDE4c3dVUSth?=
 =?utf-8?B?ZnAweS9MQXA3YWNXMVlSNVA2ZU5BSGhXVktvSG56emo0TVVWVmptWTQrOGls?=
 =?utf-8?B?SVRsSklHZmw3Lzl4MHpjd0dobVpRbkNDMy9SU0wwd3dUa2szOTFqRFpmeWpU?=
 =?utf-8?B?bGxzbHpRSUNZUS9MV01lRmR5U3BHMHl2M0VuNTJRK2ZxSnpzeDV3RC9TYW5i?=
 =?utf-8?B?ZkY5S2M2WDBiTmM3U1lZbTZFZ0tvbTB3ZnNVSDF5NUpwTnJYbU1PdEcxNlUr?=
 =?utf-8?B?ekp0ZHFDbGRZTHJGQldGQm9pbVFxS2g0WElFekR4VXJqQmJGSlIwSXd6R2Er?=
 =?utf-8?B?SkRnMHUrc0NsbHlEZmVBSDVSckdLMzl3UGlvbTlxbDhxM3BGKzV6K000R3Vw?=
 =?utf-8?B?UEh4cFRQM0pxSEZXMll0TmswbjdtSDlndEV5Q1VwV0JKZWtFb1FUME1xTWVr?=
 =?utf-8?B?Ukx6ZjdKVHJpMDZWSWlMZFZYLytaNzkzOEg4dUNpaHB1bnplODN5UmtpNUNr?=
 =?utf-8?B?Yjc2eWNvWmhFREw3OXZOQXBqY3dwQlJUR0RyN3NUWWRSYlM1cmYyWFllbFlT?=
 =?utf-8?B?UjJrcTRHUUZLMkVhMjl6SHdlMlFhV2xJYWNhRElCWnh1WTFDM0dvWk12aDRJ?=
 =?utf-8?B?OXpmV1BjK01JVjA4K0F1elVaOHkzTDkwMitDQXlLakVSK2t1ckgvNUFjYmFv?=
 =?utf-8?B?U2hGN0xkUDZQZU9PQ0JPZUZkclB3WThlRUlWVmdhUGVmMlRQUm9VREQranVr?=
 =?utf-8?B?aGNtUUtIRU95cjJ3NjAzSWhGTmJUaXo5elM5WnJhOFl6N1RjeWhsUXpyVjBt?=
 =?utf-8?B?QmE5OSt3M2UzSmo0dDF2aTdoNzVyNWtaNE9UM0haZzl1Q094UFN3cytoNEZy?=
 =?utf-8?B?RW1UYXRhclQ4VnBVVU1pbmptY1liTVZKdCszLzlEVnRJZkxwYVkyd3h3Szdp?=
 =?utf-8?B?djNHS2J0Z0cwN2poY2cxRmNaNXVFNXpFNUI3S01YYlZXNXVvSEl3Y2NYUkt0?=
 =?utf-8?B?cDBleWFIMmFBVnJWT0tOU2RMK0NvalhjdVVJOXdtYU1iaHRXZmxQS0MzUlRN?=
 =?utf-8?B?VSswTTFIL0FVU25kRW9vYS9VT2Y0c0Z4ZkRra2VkekNEMUg3Y2hzNjBkaHZI?=
 =?utf-8?B?bnNxRmZGdG9GQ3N4ZVN3aVQrKzRGa2pVN2JkODVGT2x5YlZDaVpMWm5CM2Yw?=
 =?utf-8?B?U01peTA5S2thVzNDaHFiT3VXWFp0WkM5cXlJai9hNUhlZnF2NFprRzJvZ1pD?=
 =?utf-8?B?aHhNRTJHZ2NreTIzRzFoRVdXc0sxcGFjcFU3bkFpWHh2Ym9aOTZlaHg5cnBN?=
 =?utf-8?B?RkdibG9zWklpTEVYclVwdTAyK3dQSzlXRmVVZWxuclJIZlUxZVFSYTZDSmRJ?=
 =?utf-8?B?V29YYk00N3ljM29wQktFVStXazlrT1l3MkNuYnpOUVo3RjBqc2ZueUxadVdr?=
 =?utf-8?B?MHhVL0tHano2bUQzWXJBZElZOEplWXlBV1o5YU5EUGx4cDE3c3dHRnJWWXZl?=
 =?utf-8?B?U082RjZMdks1Y1J2aDVUSExubXprYmEzV3puLzRtQ05OTzM5dndyWVNoY0FQ?=
 =?utf-8?B?N2lCU05aVDQ2Nm96cEUvdG5DYzBSZ210Zk05L05zUzluVkVSQmJ0cENqUG1i?=
 =?utf-8?B?bHFzSXd5dUQ2Y0ZDa0piaGppM29ncHIrajRrRTF6OFRKWEhZRk84ckcxLzF6?=
 =?utf-8?B?WThnYTkvK1FDZ25BYjV2ZmtNLzRCWFM4c2dlMFRnekh0bHJRcUtNS1JrKzho?=
 =?utf-8?B?SUpza2xseWRwQVhwaFVQQWd1TzBMWUFPT2N3eE5GcWxxNHVwYVlhakdaOUY0?=
 =?utf-8?B?bUEvS1FxYU9PSE9SVHFlNStYZytmMmN3RG9jL0FMTlVENmR3a09CbFo5cEN4?=
 =?utf-8?Q?KDsQkvVq+e4ttF9Y=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0527da43-481e-494d-1ca5-08df5a1d8820
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:59.3700
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BEs5C462yEUGDoue1ifd6M6yTL2pE7SIQ2ghyEnIDWqzOGNt3CGZxRNVhcSXvHr1VXdeIJwud1wpkNhSQBrGxsCqru04cGFVAh2TsGkeMd0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR03MB11916
X-purgate-ID: tlsNG-16d1c6/1797278703-F4E0677B-10DDA0DB/0/0
X-purgate-type: clean
X-purgate-size: 1992
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGluaXRpYWxpemVyIGxpc3Qgb2YgbWVtX2JhbmtzIGluIGZpbmRfaG9zdF9leHRlbmRlZF9y
ZWdpb25zKCkgY2FsbHMNCmtlcm5lbF9pbmZvX2dldF9tZW1fY29uc3QoKSwgYm9vdGluZm9fZ2V0
X3Jlc2VydmVkX21lbSgpLCBhbmQNCmJvb3RpbmZvX2dldF9zaG1lbSgpLCB3aGljaCBpcyBjb3Zl
cmVkIGJ5IE1pc3JhIEM6MjAxMiBydWxlIDEzLjENCigiSW5pdGlhbGl6ZXIgbGlzdHMgc2hhbGwg
bm90IGNvbnRhaW4gcGVyc2lzdGVudCBzaWRlIGVmZmVjdHMiKS4gVXNlDQppbnRlcm1lZGlhdGUg
dmFyaWFibGVzIHRvIG92ZXJjb21lIHRoaXMuDQoNCk5vIGZ1bmN0aW9uYWwgY2hhbmdlcy4NCg0K
U2lnbmVkLW9mZi1ieTogRG15dHJvIFByb2tvcGNodWsgPGRteXRyb19wcm9rb3BjaHVrMUBlcGFt
LmNvbT4NCi0tLQ0KIHhlbi9hcmNoL2FybS9kb21haW5fYnVpbGQuYyB8IDExICsrKysrKysrLS0t
DQogMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCg0KZGlm
ZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9kb21haW5fYnVpbGQuYyBiL3hlbi9hcmNoL2FybS9kb21h
aW5fYnVpbGQuYw0KaW5kZXggMGM0NmExYjRkOC4uYmYxMTM1Zjg0NSAxMDA2NDQNCi0tLSBhL3hl
bi9hcmNoL2FybS9kb21haW5fYnVpbGQuYw0KKysrIGIveGVuL2FyY2gvYXJtL2RvbWFpbl9idWls
ZC5jDQpAQCAtMTAyOCwxMiArMTAyOCwxNyBAQCBzdGF0aWMgaW50IF9faW5pdCBmaW5kX2hvc3Rf
ZXh0ZW5kZWRfcmVnaW9ucyhjb25zdCBzdHJ1Y3Qga2VybmVsX2luZm8gKmtpbmZvLA0KICAgICAg
KiA0KSBSZW1vdmUgc3RhdGljIHNoYXJlZCBtZW1vcnkgKHdoZW4gdGhlIGZlYXR1cmUgaXMgZW5h
YmxlZCkNCiAgICAgICogNSkgUmVtb3ZlIHhlbixyZWcNCiAgICAgICovDQorICAgIGNvbnN0IHN0
cnVjdCBtZW1iYW5rcyAqZG9tX21lbSA9IGtlcm5lbF9pbmZvX2dldF9tZW1fY29uc3Qoa2luZm8p
Ow0KKyAgICBjb25zdCBzdHJ1Y3QgbWVtYmFua3MgKnJlc2VydmVkX21lbSA9IGJvb3RpbmZvX2dl
dF9yZXNlcnZlZF9tZW0oKTsNCisjaWZkZWYgQ09ORklHX1NUQVRJQ19TSE0NCisgICAgY29uc3Qg
c3RydWN0IG1lbWJhbmtzICpzaG1lbSA9IGJvb3RpbmZvX2dldF9zaG1lbSgpOw0KKyNlbmRpZg0K
ICAgICBjb25zdCBzdHJ1Y3QgbWVtYmFua3MgKm1lbV9iYW5rc1tdID0gew0KLSAgICAgICAga2Vy
bmVsX2luZm9fZ2V0X21lbV9jb25zdChraW5mbyksDQotICAgICAgICBib290aW5mb19nZXRfcmVz
ZXJ2ZWRfbWVtKCksDQorICAgICAgICBkb21fbWVtLA0KKyAgICAgICAgcmVzZXJ2ZWRfbWVtLA0K
ICAgICAgICAgZ250dGFiLA0KICNpZmRlZiBDT05GSUdfU1RBVElDX1NITQ0KLSAgICAgICAgYm9v
dGluZm9fZ2V0X3NobWVtKCksDQorICAgICAgICBzaG1lbSwNCiAjZW5kaWYNCiAgICAgICAgIHhl
bl9yZWcsDQogICAgIH07DQotLSANCjIuNDMuMA0K

