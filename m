Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F63606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=lw440XxG
Received: from list by lists.xenproject.org with outflank-mailman.1518037.1706878 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqRX-0005g1-2I; Tue, 08 Dec 2026 08:20:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518037.1706878; Tue, 08 Dec 2026 08:20:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqRW-0005ft-Tr; Tue, 08 Dec 2026 08:20:58 +0000
Received: by outflank-mailman (input) for mailman id 1518037;
 Tue, 08 Dec 2026 08:20:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xaqRV-0005Sl-72
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:20:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaqRU-00Fp40-50
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:20:56 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b17bde5-bab6-0a2a0a5309dd-0a2a450cee20-10
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:20:56 +0100
Received: from [52.101.69.128]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b17bde7-f479-0a2a450c0019-34654580b910-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:20:56 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by VI1PR03MB6384.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 08:20:51 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:20:51 +0000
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
 b=Q3BO0IxSnp0f77NnI1ArtulXYKxkcegMdxteI2/g8s+d20ofo4z8OyXvvFaTgqH+d4OQDb6NBy5XEV9u+UPuKB1bfTXQLR4KXf0Px8W2MSH4gl8Vaa00NSxGuIfAugvb4JVHaxSk8/1I4YsAgEgQCvJc6bGaPA+7qAuiJU7r+qttPr+15QxGFZ51uqyjKBRLD7V6e1f1J4xCvZSyM4ANheUPaUixq70MjX34bMsMT140bLw41YZHglh3QnAkMBjqX+LNpnGMU9OI+lqfIJzt33eWpc/nWLnvoYWaXEP3Hgdm+bqKRyafy+q+3ciecVTuvQ7shPpnQ55XK3A1UqC63Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Il51yw6dSqQHUZiXNBUkGrUSqHidM4lzUiY6G3Z0/84=;
 b=HYn5lgDQxdKDVNTu0tLW21qYM7XO118PxBrtkrFTnwvSJjaQ/+alSi8TvAM1cU4EHyavYfzxWlHeKMWUje87O6NS5emmWcPSImqPtH0FxDYSCJOkjzrbIFZZnSDbiiHXdAQeFi5ufQVkPPOhnN8k1+MiZPvNfsmiiG/mtPlZPukRzAP+SIMnmFNdvC6tZzoGozvIOrC9oT/B+iHS0W0/IfZzm0kWYteT2neOrHS+Uhply0QSDfQ6YeLDQPwUtaiKdNLhQKLWAgjO6D6NzSA3wGwqu5k0fZ0cDd2NC0tXir/xxwioztmSK4aR6+icWhEp8+Yf1bVzCGxk5kddlvCh6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Il51yw6dSqQHUZiXNBUkGrUSqHidM4lzUiY6G3Z0/84=;
 b=lw440XxGFjm/NEG67+wnhDpvgwP8CHax876z1vprp9UHb1jvP/9DaeUTxy1I4hNTp7pL0WN0M9BIFNd0Jh8UhW1KxNAPSJFa+Y8LCvMtnezhya1Upe2T+/xbDqolj2Z22t2tYydT1369JRdlIwa96gCLMwacv7/xVHVUosNCuuOFhZX4nJaHvHqL3kuFOwRdXF039Lmo3QtZa44ImU95Tm0SX+0mbIJsS++NZvirLyAn9Rpr6EqXRN05EWtLNkdnfAav8eGcIM5/M+xjY04fE00uhMJ9cpSVwwf4r3rsBsJUVe1nttIJXfW5pRpzjXTXBx3C3bBilmn0mlFfswOaCg==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>, Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Teddy Astie
	<teddy.astie@vates.tech>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>, Jason Andryuk
	<jason.andryuk@amd.com>, "stewart.hildebrand | Guest"
	<stewart.hildebrand@amd.com>, Rahul Singh <rahul.singh@arm.com>
Subject: [PATCH v2 1/3] vpci/msix: move helpers to common
Thread-Topic: [PATCH v2 1/3] vpci/msix: move helpers to common
Thread-Index: AQHdhu0JAn++FregDUqftraB6v7lyA==
Date: Tue, 8 Dec 2026 08:20:51 +0000
Message-ID: <20261208-b4-vpci-msix-common-v2-1-1521b1c28756@epam.com>
References: <20261208-b4-vpci-msix-common-v2-0-1521b1c28756@epam.com>
In-Reply-To: <20261208-b4-vpci-msix-common-v2-0-1521b1c28756@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|VI1PR03MB6384:EE_
x-ms-publictraffictype: Email
client-request-id: 76bfabf0-dee9-4204-964d-0e8463895780
request-id: b21acf28-a803-460b-f053-08df55042bce
x-ms-office365-filtering-correlation-id: b21acf28-a803-460b-f053-08df55042bce
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 Nm0XVPiJnPecQscPydZhnRiVpwnxF2gNSYSMI1OAMnUg5GOTgMfBMci/FrzMCgtyUF65ar/S7we/dHuHoQQr7K+Z/JFvf9vOt/k3FYQ5akv22v2DpDc/wYge9vV/c0tRAYpV4odZnBnlFQYoz/DI3ieitO5mpXJWosv+JiuJxsSZ8y2Gl8sW+g/Cng9loFfpYoh0YGR+fZULJxK3At8viwYg+XICvCLv/xdXNwiO67zu4ATmY9Nx6Nv4Ee4g2QpG2nhxAtm0dLw89Zqi3DWurcQdfPwBdBnYtjafTnQtp8mqms0N0ofsrDh6TjX6TSsnXtomLU4g15dAWS0zw4jFf/phvpNxxRWj6O5VU3quUciVFBFUetD+Ck7OOo8HY+B0pQW4Ign68ZpMfBrLhi+s272poAja0xTfTzqMU1DP7wvglat8MfxfvtgWEkKtSjvgMmYfcfZcRj9YwGm0sR82t7mTZ+4tpIVlS0vVPWI0qBYBIoX8v7vNEVg3xkls0ZDoXEfd2yTKFykBghI5JuQa4z0EB8JW8JdHFso2hJ4zC1mVGQx+dJVJf6wk+keOtgqwf7oin+ZfO+Ui+osmstbu8VYpkuPf9DKb755iOIyBkUe3Sfo1Rv1R+vJ20JGvfRmHwtDdq+Kf+k5Cwuk3ucxVr8+6zsqm3Q3EPp1cO/1cnFC4FY4cn15TFQPvOt2wZHsDe2RH4GjUQ4UZq1d7iL7ijw==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MkhnNTRTL3dsOGxHOTh3ajZDd2tlVi8zMGpoU0gxenlLSmo0NGl3cUF1U3VW?=
 =?utf-8?B?RGtseU13TUg4dXBWeFc3ckQyeUlHRWJEcEhWUTBoQ3RrelB3T3JZeStyNWJI?=
 =?utf-8?B?czJCRDR5eE03bnZpb05TbFdhdUVCcHRWME81ZE5TdG1TWGkvSXZXZnN4Z3Ru?=
 =?utf-8?B?STF1UkFlMnRGOE9OdXU5VXloZHNlVFllN0JHRzMwNHBYTS80T1pUbEdtaGlk?=
 =?utf-8?B?ZkVkTXRXaWd3ai9saTF3bUJvS0paNHFEUEoySWtBUU03enNvRm54V0FtTmdy?=
 =?utf-8?B?ZkFDY3czTy9rUS9BdWdoc1dldkxmalBwb01WdU5lSFQrbytSejM3WWQ4Y2Vu?=
 =?utf-8?B?ZFJJd0FVTXF3N1VNQmNraEViT1U0akhUaXZMcXMxWUNqY080dDFTc3ZrNmtu?=
 =?utf-8?B?Y0RNWm1MOW4rNHo1ZnBMZzZyaVNlczRjUzZjNU5EL3lTbDNOam50WVBQZndB?=
 =?utf-8?B?Z3MyYzAxWkZQNzFzZ0xma0pUV0VjOXkxWS96b2I3WnNFdHVQditGeStxT2xz?=
 =?utf-8?B?SjdYSU96Q0RLRUVXdnJINkFpNXRRMVNqeXVIRFBKbnN4YTlRRU5QdWphdy9E?=
 =?utf-8?B?VDVYOGQ1bnlvWDluSkdqTWJ5cjRuajNSeFpDVVpLdmJ1RTN2SHM5ODB6a2w4?=
 =?utf-8?B?OTF5ZlFhYmpabVphcDJxQVNqREJId092c1dtRjBFQVA2MkM2YUdnbHQvVk1a?=
 =?utf-8?B?ZEwvUzU3cWNMNGRBYmFoOGJxRGlpOGFONTQ5eGRhc2k1NU8rUk1PQXJFNDAw?=
 =?utf-8?B?STYvZmx5OURZSW9WN1c0OEZuS1BCSUVxM0NiLy9QK2tDRkNYYkY4andGaVEv?=
 =?utf-8?B?ZzVJeWh0YlBmeU5nZGFtNG8yQTB4VGxwRDB6QnRDbWFza3pCK0x4TTVET0dG?=
 =?utf-8?B?RWtHVU5qMWpZU3FReWZlQWdCZFZpQjdyUFBuZitXNjdENmpwekJQemNzWmdn?=
 =?utf-8?B?MkxxNGROQzY1MVQ4SXlKZXdDeWt6L3Y5UXZqZnZpWU1sMCtWT21jK0pLS1NX?=
 =?utf-8?B?Vm5YcVBRNEVrYTJHempXUWpGVkJnNVBGK2g1b2cydFlLaHdhVDJXOUdoN3NV?=
 =?utf-8?B?Z2RlbnI0YjlOZVZxTllPMWJtRFhhMzBxRmltdGZGZWdaeSt4UHlGQVhNaDZO?=
 =?utf-8?B?MU5QMm1aUms5ckF6Ky9QcHJsOHNGNTc5SENtU2g1Tys1dEs1ems5cCt5dTQx?=
 =?utf-8?B?eEVtejRGK0Q0VWt3bnJXSHZxSm00dEJ1KzdEbW9lZ1RtcUFKaDBVYUlRVENR?=
 =?utf-8?B?TjhwQnVmUmV6bm51ZTZMUUUvUHdtZ0JHOCtKaDBlSFZhUGdDYmZJK2I4bER0?=
 =?utf-8?B?SFdYVnpkVHpCQm1DV2tHYzY4eVNzRFJ1T0w0TTNLTmdFd0lvSnBBSFhvR3U4?=
 =?utf-8?B?ZnU0Yk9oVEtKbXhpNGZHME0yQ0xrVkt4cFExYXBHMVc3d3V2YVJUSXBKV2Ir?=
 =?utf-8?B?dE9RYWxxZVBrM0FtbmpEakl5MjZhUlFyRExaSEZNTE5NTHRoZUNEekg2RURT?=
 =?utf-8?B?U1pJeFVRNkhJMlNWdEVpL2ozN0RHMnlTc3kvNXVkMFYyR2tsbTlXTjZHditw?=
 =?utf-8?B?dHlWa0Q4L3pjZjEzQXJ3eS9iai9IZ1Nmd3o0VDdrN1FXZlY5dGtFT0pUdnhC?=
 =?utf-8?B?cE8yUHhMd2grczRnQXlPVHhUY2E4QWFyL2ZTd2ZVN0xLSnpmMHRqUGJ5Znp4?=
 =?utf-8?B?VTBIV255OWwrdjRHbTQrbVhvanUxTXk0enl5TG4xZml0UU1DRmUwWGxOOXUx?=
 =?utf-8?B?TVczSmlzSmVGeXhBTmIzUjE1ZEZPbUJZMjdvc01HRHVjRjlaTHViRkNYQktM?=
 =?utf-8?B?REVmdVBicUFCTWRuNHFDVTR5NzNlZnVlZWNxRkhJUFpPS0xLZTNwdkc2bUgr?=
 =?utf-8?B?aHNPZmQ1d1dSWjNFbnBXSTlqT3FEMlVzVFRON3c2bXZPSE1BWHhSUDA3dHk5?=
 =?utf-8?B?SW0zYmNLWENKRU9mRE90TzBuRmJjcTdKa1l0d0NVVmM2YU8xQlU1WjBxdndI?=
 =?utf-8?B?bGJwR1NoRmJwK045Z1VtcHdTREpQQVdHc2ZKak5DalBvNnRaKzJwY1ljMVcw?=
 =?utf-8?B?dnlrbEw0bWswcmIyRTk5M2Noekg5dE1VS2FvN3F4R1NjdnNyT1RYSFhQUnpj?=
 =?utf-8?B?MDkrblZoVHlJVnJBVGQ1Sld5SGtMMmlsTTdJYisxdDF6SHVNYjRueEZpWlBM?=
 =?utf-8?B?UXV4bWREUnlyRGZ3R0owenl3WUZieFdYZU5VZWFRdlQyU0tKK2NURkxpZ3Zo?=
 =?utf-8?B?SDgrV2Q2V0VDajlyT0tpOEtRVmx1dnV3UUwzK2l0engveXRrZ05RRHV4THZq?=
 =?utf-8?B?OTR6VXorWWd1TUZxVXZkcklHaEprdmtscm9YNlBtUFBYTnhuNkJCdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E635829FF179BD478B93FAA547155775@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b21acf28-a803-460b-f053-08df55042bce
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:20:51.2633
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IOcXZ72RfYIn4BLHS/yPjcWMeEOkXD8S3sWqqu4jAuy4zGR7KaQCYcoFrEQn+OEIoJ4aksbJYEwoniqhrAejQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR03MB6384
X-purgate-ID: tlsNG-d25034/1796718056-772D8A5B-34C63BEA/0/0
X-purgate-type: clean
X-purgate-size: 7366
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogUmFodWwgU2luZ2ggPHJhaHVsLnNpbmdoQGFybS5jb20+DQoNCnZQQ0kgTVNJLVggaGVs
cGVycyB0byBiZSB1c2VkIG9uIEFybSBhcmUgbW92ZWQgdG8gYSBjb21tb24gaGVhZGVyLg0KDQpT
aWduZWQtb2ZmLWJ5OiBSYWh1bCBTaW5naCA8cmFodWwuc2luZ2hAYXJtLmNvbT4NClNpZ25lZC1v
ZmYtYnk6IFN0ZXdhcnQgSGlsZGVicmFuZCA8c3Rld2FydC5oaWxkZWJyYW5kQGFtZC5jb20+DQpT
aWduZWQtb2ZmLWJ5OiBNeWt5dGEgUG90dXJhaSA8bXlreXRhX3BvdHVyYWlAZXBhbS5jb20+DQot
LS0NCnYxLT52MjoNCiogcmVwbGFjZSB0YWJzIHdpdGggc3BhY2VzDQoqIHNvcnQgaGVhZGVycw0K
LS0tDQogeGVuL2FyY2gveDg2L2luY2x1ZGUvYXNtL21zaS5oICAgICAgfCAyMSAtLS0tLS0tLS0t
LS0tLS0tLS0tLS0NCiB4ZW4vYXJjaC94ODYvbXNpLmMgICAgICAgICAgICAgICAgICB8ICAyICst
DQogeGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYW1kL2lvbW11LmggfCAgMiArLQ0KIHhlbi9kcml2
ZXJzL3ZwY2kvbXNpLmMgICAgICAgICAgICAgIHwgIDMgKy0tDQogeGVuL2RyaXZlcnMvdnBjaS9t
c2l4LmMgICAgICAgICAgICAgfCAgMiArLQ0KIHhlbi9pbmNsdWRlL3hlbi9tc2kuaCAgICAgICAg
ICAgICAgIHwgMjEgKysrKysrKysrKysrKysrKysrKysrDQogNiBmaWxlcyBjaGFuZ2VkLCAyNSBp
bnNlcnRpb25zKCspLCAyNiBkZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdpdCBhL3hlbi9hcmNoL3g4
Ni9pbmNsdWRlL2FzbS9tc2kuaCBiL3hlbi9hcmNoL3g4Ni9pbmNsdWRlL2FzbS9tc2kuaA0KaW5k
ZXggNmZiNjYzYjJlNy4uODE4ZmE3MjkyOCAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL3g4Ni9pbmNs
dWRlL2FzbS9tc2kuaA0KKysrIGIveGVuL2FyY2gveDg2L2luY2x1ZGUvYXNtL21zaS5oDQpAQCAt
MTQ3LDI3ICsxNDcsNiBAQCBpbnQgbXNpX2ZyZWVfaXJxKHN0cnVjdCBtc2lfZGVzYyAqZW50cnkp
Ow0KICAqLw0KICNkZWZpbmUgTlJfSFBfUkVTRVJWRURfVkVDVE9SUyAJMjANCiANCi0jZGVmaW5l
IG1zaV9jb250cm9sX3JlZyhiYXNlKQkJKChiYXNlKSArIFBDSV9NU0lfRkxBR1MpDQotI2RlZmlu
ZSBtc2lfbG93ZXJfYWRkcmVzc19yZWcoYmFzZSkJKChiYXNlKSArIFBDSV9NU0lfQUREUkVTU19M
TykNCi0jZGVmaW5lIG1zaV91cHBlcl9hZGRyZXNzX3JlZyhiYXNlKQkoKGJhc2UpICsgUENJX01T
SV9BRERSRVNTX0hJKQ0KLSNkZWZpbmUgbXNpX2RhdGFfcmVnKGJhc2UsIGlzNjRiaXQpCVwNCi0J
KChiYXNlKSArICgoaXM2NGJpdCkgPyBQQ0lfTVNJX0RBVEFfNjQgOiBQQ0lfTVNJX0RBVEFfMzIp
KQ0KLSNkZWZpbmUgbXNpX21hc2tfYml0c19yZWcoYmFzZSwgaXM2NGJpdCkgXA0KLQkoKGJhc2Up
ICsgUENJX01TSV9NQVNLX0JJVCAtICgoaXM2NGJpdCkgPyAwIDogNCkpDQotI2RlZmluZSBtc2lf
cGVuZGluZ19iaXRzX3JlZyhiYXNlLCBpczY0Yml0KSBcDQotCSgoYmFzZSkgKyBQQ0lfTVNJX01B
U0tfQklUICsgKChpczY0Yml0KSA/IDQgOiAwKSkNCi0jZGVmaW5lIG11bHRpX21zaV9jYXBhYmxl
KGNvbnRyb2wpIFwNCi0JKDFVIDw8IE1BU0tfRVhUUihjb250cm9sLCBQQ0lfTVNJX0ZMQUdTX1FN
QVNLKSkNCi0jZGVmaW5lIG11bHRpX21zaV9lbmFibGUoY29udHJvbCwgbnVtKSBcDQotCSgoY29u
dHJvbCkgfD0gTUFTS19JTlNSKGZscyhudW0pIC0gMSwgUENJX01TSV9GTEFHU19RU0laRSkpDQot
I2RlZmluZSBpc182NGJpdF9hZGRyZXNzKGNvbnRyb2wpCSghISgoY29udHJvbCkgJiBQQ0lfTVNJ
X0ZMQUdTXzY0QklUKSkNCi0jZGVmaW5lIGlzX21hc2tfYml0X3N1cHBvcnQoY29udHJvbCkJKCEh
KChjb250cm9sKSAmIFBDSV9NU0lfRkxBR1NfTUFTS0JJVCkpDQotDQotI2RlZmluZSBtc2l4X2Nv
bnRyb2xfcmVnKGJhc2UpCQkoKGJhc2UpICsgUENJX01TSVhfRkxBR1MpDQotI2RlZmluZSBtc2l4
X3RhYmxlX29mZnNldF9yZWcoYmFzZSkJKChiYXNlKSArIFBDSV9NU0lYX1RBQkxFKQ0KLSNkZWZp
bmUgbXNpeF9wYmFfb2Zmc2V0X3JlZyhiYXNlKQkoKGJhc2UpICsgUENJX01TSVhfUEJBKQ0KLSNk
ZWZpbmUgbXNpeF90YWJsZV9zaXplKGNvbnRyb2wpIAkoKChjb250cm9sKSAmIFBDSV9NU0lYX0ZM
QUdTX1FTSVpFKSArIDEpDQotDQogLyoNCiAgKiBNU0kgRGVmaW5lZCBEYXRhIFN0cnVjdHVyZXMN
CiAgKi8NCmRpZmYgLS1naXQgYS94ZW4vYXJjaC94ODYvbXNpLmMgYi94ZW4vYXJjaC94ODYvbXNp
LmMNCmluZGV4IDBiYmQ1ZDJjOWQuLjk5MDZiMjJkNGUgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC94
ODYvbXNpLmMNCisrKyBiL3hlbi9hcmNoL3g4Ni9tc2kuYw0KQEAgLTIwLDYgKzIwLDcgQEANCiAj
aW5jbHVkZSA8eGVuL3NvZnRpcnEuaD4NCiAjaW5jbHVkZSA8eGVuL2lvY2FwLmg+DQogI2luY2x1
ZGUgPHhlbi9rZXloYW5kbGVyLmg+DQorI2luY2x1ZGUgPHhlbi9tc2kuaD4NCiAjaW5jbHVkZSA8
eGVuL3Bmbi5oPg0KIA0KICNpbmNsdWRlIDxhc20vYXBpYy5oPg0KQEAgLTI5LDcgKzMwLDYgQEAN
CiAjaW5jbHVkZSA8YXNtL2lycS12ZWN0b3JzLmg+DQogI2luY2x1ZGUgPGFzbS9zbXAuaD4NCiAj
aW5jbHVkZSA8YXNtL2Rlc2MuaD4NCi0jaW5jbHVkZSA8YXNtL21zaS5oPg0KICNpbmNsdWRlIDxh
c20vZml4bWFwLmg+DQogI2luY2x1ZGUgPGFzbS9wMm0uaD4NCiANCmRpZmYgLS1naXQgYS94ZW4v
ZHJpdmVycy9wYXNzdGhyb3VnaC9hbWQvaW9tbXUuaCBiL3hlbi9kcml2ZXJzL3Bhc3N0aHJvdWdo
L2FtZC9pb21tdS5oDQppbmRleCAwNDJjNmVlZDU5Li5iNDhlYTVlMzc5IDEwMDY0NA0KLS0tIGEv
eGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYW1kL2lvbW11LmgNCisrKyBiL3hlbi9kcml2ZXJzL3Bh
c3N0aHJvdWdoL2FtZC9pb21tdS5oDQpAQCAtMjYsOCArMjYsOCBAQA0KICNpbmNsdWRlIDx4ZW4v
dGFza2xldC5oPg0KICNpbmNsdWRlIDx4ZW4vc2NoZWQuaD4NCiAjaW5jbHVkZSA8eGVuL2RvbWFp
bl9wYWdlLmg+DQorI2luY2x1ZGUgPHhlbi9tc2kuaD4NCiANCi0jaW5jbHVkZSA8YXNtL21zaS5o
Pg0KICNpbmNsdWRlIDxhc20vYXBpY2RlZi5oPg0KIA0KICNpbmNsdWRlICJpb21tdS1kZWZzLmgi
DQpkaWZmIC0tZ2l0IGEveGVuL2RyaXZlcnMvdnBjaS9tc2kuYyBiL3hlbi9kcml2ZXJzL3ZwY2kv
bXNpLmMNCmluZGV4IGY3MzYwNTRiMmIuLjBlZDM5YTZkZTkgMTAwNjQ0DQotLS0gYS94ZW4vZHJp
dmVycy92cGNpL21zaS5jDQorKysgYi94ZW4vZHJpdmVycy92cGNpL21zaS5jDQpAQCAtMTgsMTEg
KzE4LDEwIEBADQogDQogI2luY2x1ZGUgInByaXZhdGUuaCINCiANCisjaW5jbHVkZSA8eGVuL21z
aS5oPg0KICNpbmNsdWRlIDx4ZW4vc2NoZWQuaD4NCiAjaW5jbHVkZSA8eGVuL3NvZnRpcnEuaD4N
CiANCi0jaW5jbHVkZSA8YXNtL21zaS5oPg0KLQ0KIHN0YXRpYyB1aW50MzJfdCBjZl9jaGVjayBj
b250cm9sX3JlYWQoDQogICAgIGNvbnN0IHN0cnVjdCBwY2lfZGV2ICpwZGV2LCB1bnNpZ25lZCBp
bnQgcmVnLCB2b2lkICpkYXRhKQ0KIHsNCmRpZmYgLS1naXQgYS94ZW4vZHJpdmVycy92cGNpL21z
aXguYyBiL3hlbi9kcml2ZXJzL3ZwY2kvbXNpeC5jDQppbmRleCA1YjAxODU5YWNmLi4wNTA1NmI1
ZWExIDEwMDY0NA0KLS0tIGEveGVuL2RyaXZlcnMvdnBjaS9tc2l4LmMNCisrKyBiL3hlbi9kcml2
ZXJzL3ZwY2kvbXNpeC5jDQpAQCAtMjEsOSArMjEsOSBAQA0KIA0KICNpbmNsdWRlIDx4ZW4vaW8u
aD4NCiAjaW5jbHVkZSA8eGVuL2xpYi5oPg0KKyNpbmNsdWRlIDx4ZW4vbXNpLmg+DQogI2luY2x1
ZGUgPHhlbi9zY2hlZC5oPg0KIA0KLSNpbmNsdWRlIDxhc20vbXNpLmg+DQogI2luY2x1ZGUgPGFz
bS9wMm0uaD4NCiAjaW5jbHVkZSA8YXNtL3g4Nl9lbXVsYXRlLmg+DQogDQpkaWZmIC0tZ2l0IGEv
eGVuL2luY2x1ZGUveGVuL21zaS5oIGIveGVuL2luY2x1ZGUveGVuL21zaS5oDQppbmRleCBjOTAz
ZDAwNTBjLi5kYTFmOWMwYWNlIDEwMDY0NA0KLS0tIGEveGVuL2luY2x1ZGUveGVuL21zaS5oDQor
KysgYi94ZW4vaW5jbHVkZS94ZW4vbXNpLmgNCkBAIC03LDYgKzcsMjcgQEANCiANCiAjaW5jbHVk
ZSA8YXNtL21zaS5oPg0KIA0KKyNkZWZpbmUgbXNpX2NvbnRyb2xfcmVnKGJhc2UpICAgICAgICgo
YmFzZSkgKyBQQ0lfTVNJX0ZMQUdTKQ0KKyNkZWZpbmUgbXNpX2xvd2VyX2FkZHJlc3NfcmVnKGJh
c2UpICgoYmFzZSkgKyBQQ0lfTVNJX0FERFJFU1NfTE8pDQorI2RlZmluZSBtc2lfdXBwZXJfYWRk
cmVzc19yZWcoYmFzZSkgKChiYXNlKSArIFBDSV9NU0lfQUREUkVTU19ISSkNCisjZGVmaW5lIG1z
aV9kYXRhX3JlZyhiYXNlLCBpczY0Yml0KSBcDQorICAgICgoYmFzZSkgKyAoKGlzNjRiaXQpID8g
UENJX01TSV9EQVRBXzY0IDogUENJX01TSV9EQVRBXzMyKSkNCisjZGVmaW5lIG1zaV9tYXNrX2Jp
dHNfcmVnKGJhc2UsIGlzNjRiaXQpIFwNCisgICAgKChiYXNlKSArIFBDSV9NU0lfTUFTS19CSVQg
LSAoKGlzNjRiaXQpID8gMCA6IDQpKQ0KKyNkZWZpbmUgbXNpX3BlbmRpbmdfYml0c19yZWcoYmFz
ZSwgaXM2NGJpdCkgXA0KKyAgICAoKGJhc2UpICsgUENJX01TSV9NQVNLX0JJVCArICgoaXM2NGJp
dCkgPyA0IDogMCkpDQorI2RlZmluZSBtdWx0aV9tc2lfY2FwYWJsZShjb250cm9sKSBcDQorICAg
ICgxVSA8PCBNQVNLX0VYVFIoY29udHJvbCwgUENJX01TSV9GTEFHU19RTUFTSykpDQorI2RlZmlu
ZSBtdWx0aV9tc2lfZW5hYmxlKGNvbnRyb2wsIG51bSkgXA0KKyAgICAoKGNvbnRyb2wpIHw9IE1B
U0tfSU5TUihmbHMobnVtKSAtIDEsIFBDSV9NU0lfRkxBR1NfUVNJWkUpKQ0KKyNkZWZpbmUgaXNf
NjRiaXRfYWRkcmVzcyhjb250cm9sKSAgICAgICAoISEoKGNvbnRyb2wpICYgUENJX01TSV9GTEFH
U182NEJJVCkpDQorI2RlZmluZSBpc19tYXNrX2JpdF9zdXBwb3J0KGNvbnRyb2wpICAgICghISgo
Y29udHJvbCkgJiBQQ0lfTVNJX0ZMQUdTX01BU0tCSVQpKQ0KKw0KKyNkZWZpbmUgbXNpeF9jb250
cm9sX3JlZyhiYXNlKSAgICAgICgoYmFzZSkgKyBQQ0lfTVNJWF9GTEFHUykNCisjZGVmaW5lIG1z
aXhfdGFibGVfb2Zmc2V0X3JlZyhiYXNlKSAoKGJhc2UpICsgUENJX01TSVhfVEFCTEUpDQorI2Rl
ZmluZSBtc2l4X3BiYV9vZmZzZXRfcmVnKGJhc2UpICAgKChiYXNlKSArIFBDSV9NU0lYX1BCQSkN
CisjZGVmaW5lIG1zaXhfdGFibGVfc2l6ZShjb250cm9sKSAgICAoKChjb250cm9sKSAmIFBDSV9N
U0lYX0ZMQUdTX1FTSVpFKSArIDEpDQorDQogaW50IHBkZXZfbXNpeF9hc3NpZ24oc3RydWN0IGRv
bWFpbiAqZCwgc3RydWN0IHBjaV9kZXYgKnBkZXYpOw0KIGludCBwZGV2X21zaV9pbml0KHN0cnVj
dCBwY2lfZGV2ICpwZGV2KTsNCiB2b2lkIHBkZXZfbXNpX2RlaW5pdChzdHJ1Y3QgcGNpX2RldiAq
cGRldik7DQoNCi0tIA0KMi41Ni4xDQo=

