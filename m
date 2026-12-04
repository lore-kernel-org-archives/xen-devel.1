Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDA5606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:15:37 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1513596.1705166 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJlY-0005XV-0x; Fri, 04 Dec 2026 03:15:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513596.1705166; Fri, 04 Dec 2026 03:15:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJlX-0005XO-US; Fri, 04 Dec 2026 03:15:19 +0000
Received: by outflank-mailman (input) for mailman id 1513596;
 Fri, 04 Dec 2026 03:15:18 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xZJlW-0005XI-7X
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 03:15:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZJlV-000JHs-5T
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 04:15:17 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b122fcc-e002-0a2a0a5209dd-0a2a450b825e-30
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:15:16 +0100
Received: from [3.110.59.157] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b123043-b7e8-0a2a450b0019-036e3b9dd695-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:15:16 +0100
Received: from 40.107.57.78_.trendmicro.com (unknown [172.26.73.106])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 8B490C000A64;
 Fri, 04 Dec 2026 03:15:14 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.78])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 8CFCBC00042B; Fri, 04 Dec 2026 03:15:11 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PNWPR01MB13297.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:31e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Fri, 4 Dec 2026
 03:15:09 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 03:15:09 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796354111.577000
X-TM-MAIL-UUID: b560b1f2-c5b1-4406-84f4-c2931ca924df
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WbT25CMhYDrAOgAP7386+Mh2LKTMqgMgjSabElAjPKTv7Act0iPmxYta46RnsQ9rq1FfrQTpsYNbpd/ryfz9gw6GkKFVXXYPep6j+Tcy9VUMnxoQTYlQl/+XpfYtekJ6/83BfL0/f03AUsWyF+APOKza4LzAYHqRuzNJKhowWUmZYA9D0qa759umiBR9AoOp43K57nj/Tau2dYirnBo0ZXAcCsgh5mnNx17SEJNWDywyJrHuIDZ5idJ0Kg4I1ua3Ypqr/D1bbA3BUegWHpOOvzlXJ7Du1K19WVI2CGPM5KVRn3n5qvD/fr6G3NQ+Dz2vDCh0vGfvznoRWyiPkSLc3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j/wb4xlsGZzPFxOYVpFhtASdfFLzHy06eyAd+RfXdqI=;
 b=BKcz42aKAaDmecQsBK4sUJ1XR9EiJnBKkoLzg4DGEs3OT6yHpYBjyscaVFqHLj4HBDUbBeipUuo0AB3Hc+vGO1+SoRfvTaiI8POMWm4iAT9xkfYbjqb19O3MdJuq3kg4wsLkDf1xi5lHSBCZZe+GPm2+bN8T1H5qtPu17ya8IlpFsXnbyCtYe7CjylhAMM5f3ygCOuW03LfWNYwYGp3i15Yf4kiuEP5Ouw/yP2/164SKBJ+MCyAAGft65a4oAStSdjMxSFm5CL2qL162EXJic9p9r1o8KP426w21KrYPWGndkjxL5ZZzbj3jjuqRaqQVce/xE3t+corTjeQrH2FtFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc
	<baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, Oleksii
 Kurochko <oleksii.kurochko@gmail.com>, "andrew.cooper3@citrix.com"
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien
 Grall <julien@xen.org>, "roger@xenproject.org" <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>, Doug Goldstein
	<cardoe@cardoe.com>
Subject: [PATCH v3 3/3] CI: Pass -no-reboot to QEMU in the RISC-V smoke test
Thread-Topic: [PATCH v3 3/3] CI: Pass -no-reboot to QEMU in the RISC-V smoke
 test
Thread-Index: AQHdg52qXvdUvcND/0CwwxCBiG1RsQ==
Date: Fri, 4 Dec 2026 03:15:09 +0000
Message-ID:
 <MA0PR01MB9217A821A0D788307A664EC7FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PNWPR01MB13297:EE_
x-ms-office365-filtering-correlation-id: 271b69b8-39a1-4a7a-f959-08df51b4cd81
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261009223027099003|261102130727099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261102123227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 YzDiOycn1lGD1axoj88zXDQnXTifBVDrGLP3RLie7MWtmSL1syyC+WERpae0eeOT+GIaw6euV4TH/TE+TDD9iDLTbZFT1C0u3QLGQUvTGOrQ3w8p9crcmmM4HbyzTQ1CNd85UU3AN+4vq9jkHDhuiA6zzIp1u3+8cYIZuDrU0bTaqZOdrd25EDMBRRl8JOCZYu6ck876z8tfVo9FLKY7B3U/m5gNzfB/Nu8s1Hf0syzKIm5nujlGrX2UNuwbtSmAl5UvTokDxzoJGCUnRQBtQlXPrv2V6a1O1kjwPYGwmYM2+vvMS6+vjdPTrB+W1g0bo8A2ieZ9l+irclrfcw8YTph8fJQau6sDp4SbNAWDNf7Ea/tNMoLJmZpw0y7MnODeVh47W0GhOcvfoSsrrShzeTpYIf7NVEaTgtIj8189XiMyB3D8ogpP9ZmjTwU5lgjA1CCGmQhrhZ8xI0hbs5qKrvvzAHH/4732pgTUdKmbleAbgyHQgFG8lA1sg+JQ282bAo5oE1YhfWqXgb8Ojcf7IJW2cxu0ArcDbxtGn66Pi4dM01asMit9eFbPMuVvTu2eevFQP4LL7AKMa2nIHUVFEU6f6YjHAgTWrXbOqhfoDVjivRvboS/mqkH8lJQC0G5rTXRkhu648ngabReNHxPnb+Yg7kGObqdnvGjFNv0WI7os2r19KR0j18geCcTFXOPywFnAcYhqrwnBBje0VaNdrRBB5fCujVdbpZVnMxM28nc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261009223027099003)(261102130727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?18lUYobkzJB1UQbqHBJgPTiIzOJq674eljZzaZ7O8wOZeUr14ZQaxji/fN?=
 =?iso-8859-1?Q?qdXoBTZYPNTRub9o2Mf6mTz3DBEJB5zP19gyGMZC0bBARMQQQMgxUmZUCX?=
 =?iso-8859-1?Q?+Vsnldblu2z62FsrYYvCmNw0HCi+fsGr9n2+Ker5GVE+Nn2gMwlkR7gg0p?=
 =?iso-8859-1?Q?vdnvYMVXsqB+qjGiAB0rS3WPnFPgPOLnt2tKF9PVhOwhASMwMnOE6yf7q+?=
 =?iso-8859-1?Q?Y6p+8Da7rO2mO/usTMinEGLj4Fxqj0B1vkIB12Gjj19AvYRQc6TSP7KUW8?=
 =?iso-8859-1?Q?AmJ91IEWR/3S/P7XUkSn+4J/AoeAiW41rw4N4guMQZCNjXBZPz3jvnfiml?=
 =?iso-8859-1?Q?4WkbEIW8FbPjFHEfnBHuSjNj22fSM9DMU9hQbCWE0i8HO22s5GFBw7MAtJ?=
 =?iso-8859-1?Q?8/qvp5/C2F2zWDsFR/4ytK6MjZACWFoTvJGChQPjGOSZ89jFbUha+sSL0Y?=
 =?iso-8859-1?Q?GqyyWmGtxPj6T9VFJTTiZ9xSSTE7f1lc/n5EN+bd+hChhaX0FryCK/F7/E?=
 =?iso-8859-1?Q?iNTCw3ZNbNls2kJ0L3eW/PWJZrkS/w9dhmovU+ONMz5Qr8oJWLH24O1JeY?=
 =?iso-8859-1?Q?GFzIf4Nb3nEVZurCpNuqBp2BYwOZAMj1c4F9L+ogsCCsDTS2nglxkeqlcB?=
 =?iso-8859-1?Q?RR4GSte+9EwV8hnxngqLas/p6tLyTkSrcWQgSZU1qRbGWzSHhas4HXLef2?=
 =?iso-8859-1?Q?iF6AnNzeMQLC7WfzYtsdq4boU+rsEyKNCwxxjatlg4PVg1Covfs+G8o5Dj?=
 =?iso-8859-1?Q?7iO7t+tdZFgO2pVw01HrmdbYBh4xFxsV5Hc8zEaRLRAlx5S3oGUzHLfQn/?=
 =?iso-8859-1?Q?TGm8AdB9/x6DDcbtg+aDWi4/+aN4XDwjeQAGb+GoxKKciokrNwiFOUFTaC?=
 =?iso-8859-1?Q?YErbSEplirNjetuWNasgzEOateEMSse81/D7XXEa4TetpNcffwb0cQSQfc?=
 =?iso-8859-1?Q?Mx+L6fnBHRQPDg1yaAiUgJGGnaAOEvan8EkZxMxCnoKfDcIio7VYL3FW85?=
 =?iso-8859-1?Q?ntTHs0iDBZz/TR082dDylKkRrZLrA8xsL2wvxzlxaXe+YV1lhv1MIN+uf3?=
 =?iso-8859-1?Q?2Xu8kTz0fDlwVHhK6S/gfEkqmFdGr64wl4YiukUuO0EcPONdOVp3U4WlYI?=
 =?iso-8859-1?Q?umd0CfOfBYkD/HMwIPhJ8FGtuiudGBEGPnbnJH4payXA1MP9cjoMPhlYdq?=
 =?iso-8859-1?Q?Z/0UyiOBggalIv/Fykp1bEnek/9UZnqXgSkkhAHcXmseFoyO45hZXc8xZc?=
 =?iso-8859-1?Q?l/5nJyQKdfhG5Fwvyc95hAHJX0Bx2Fdxz94zKe73rniHW9fckzejCMW8VW?=
 =?iso-8859-1?Q?0k8z7R5bDlzkS+matcReExuOXJD7dXeQ+9KBZVNvVPCxIPrUcjIuVeE+7d?=
 =?iso-8859-1?Q?0ITMieZFpfZv85D3H2tPlGGscJDkGuEUGaUJrPHnlRAe3vGB2UKYhSmkBN?=
 =?iso-8859-1?Q?HsRN6+USI/px504ZFT+LnX6u2HR+8RskJWx++ULpKadodmvMWsay6/y0HL?=
 =?iso-8859-1?Q?nlZ9vX6XMCUpcZLFi4OioCcaAIft3L4tsAO23PkozYJC/4ZzbOj3NZjefd?=
 =?iso-8859-1?Q?XD3xEfTBPsiMd7O37dz3eI2g49Ub7Br1m1cGY8ySiAOUCJSdjKSxiAanpu?=
 =?iso-8859-1?Q?kJotNaZPM2TyIkW5nzGesSx8BPPvdEjgBoQnxWdhvUzXsNHx2CAGflJuuJ?=
 =?iso-8859-1?Q?fYLrSc/VYQYxQPuHstMlwMw+fEiMQ/23gdR87R6AkWoWLo4NQEXmJGkN08?=
 =?iso-8859-1?Q?VHAbrfIW4PUitgCFrcLG0edd+HZvJ6A1kUyc2963egbSTjdwKrUr3RuNze?=
 =?iso-8859-1?Q?PS6qPw8UnHsYQIWXYfJVRE/0H3V1sgDsM5CizcSzjBiZiX0/ambp?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	fM7+eTiMsm8dGs7ZUxSGJiOD3yZhzsKPF2V3+ifjYnOEcZmiLDhU6nuT0Kl+56zJX09uRvIsvvN3bUfHH3aydIv6OFFgkkMOKryNa/4P2s3id42JaxBnLqnq/lFWBl8tXKgYKaxfZElxgCK1rs6j78pc9DNdmpqIF1aYrA/zFm14344X3PB3fhXwJmMcx8YFHuB+UeA7IzqZtLzPuz9kMUfHcQln9WPShJ2DU0LXFFQ2coX0mU98n1vnbeiqmStkPEfQ8KUW/8vEfc24IuQ0WPmB2g/u2QZ6UuqbsCrEH6Bx75qX8CA2nhK2RvEb1TO/CoYFa0ps5eOt5O/K/7NV6Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Ljir0k9uGXy+afyO7Ndo5LVncS/zt+sp7H2o4j4h2EWzjj31OP2TplzSdx7uOJ/rtWTy4S3l7NAchVzb3OQ59sB/G8HaV2793c+sEwZ4G8L84g0Te1Td1isfc8TU8veeKcpAZ+e2pf5iYCfGmcL9ny/nO+DmpQB0V78luUisbquy5vICnY88QMUE7t7ueYY/zG40N6xolKuiZGXILImN0Vjgic0q2FuRrorqtJ0hTR25K16P8UxnbEl+dsai9ah2GJB/7/cfFq4nmZH5VzDMXQeNSl1dOHrmTjn4IM+snBOg3fgzdM6fq80FdUZ/zxBep5ENDJXjj85RS1JFsn8Mo/k4y4VmFtsaFT18oh3mlDDOKeOpvW7UcvdQr6xK+YcqsEH8BrGxZ7ZJ6uxufyYTdnBT0UQda/4FEKqXHxwgnVGXbcMst8BtDN4aRzEsu1Ocv0CxfVY0L5qsqvRDSioG+KU4sXTEBCOEQEVcSn4Srd1qyRT6pRk50wpEvz5JTGdsu3PcB+YTsq6je4YaFQ+yYiLExc51oDx2J1gbg68Af841PyQn9sJ/1YAb6mTUptCNDUgVEFD/oOUOt4FN2R/coSWHcQxRNbZYgwstl6HudaE=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 271b69b8-39a1-4a7a-f959-08df51b4cd81
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:15:09.3084
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /dXH1zed3fbMaFBHFBglg3hgjsJzL4FbxiRbPKJGHeQEHpgpTHF33qlX0DLhACBLHmV3r4wvAe34uXMdpca5FqrbvplbfRx6Urm/rlyneD0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNWPR01MB13297
X-TM-AS-ERS: 40.107.57.78-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30360.004
X-TMASE-Result: 10--7.129200-7.000000
X-TMASE-MatchedRID: ZACetupFJLCYVvcOxH1cSerNhbXpigZAuxdWEFKDsyyW56JO955kYI+k
	Fl9OtRRSjYKPXxWDaYGCaTKYjrLyIESDxak8ZCsRHRrlF9VEpy7peBDMMO09LkJ2NPPC9d6aebY
	p3O4aK98UkKabVokzoFHImCM0zB/6bJyETvz5wOOfAuQoTA2IgdztvqTn5fr3MCyfT2VAUIWsgL
	PpvoHoy0zhEfJ/8O2eFMHynIQmEeLotZZFLzrVX2sCVKm5hjwdo4NJa7SjFsr41JTBaHJXm/tFc
	fk+dToZjeD+F5LMZVc58Sarp97J8+Z4i+36jYhbIeFljx6Txcr4rtWrhjwoTcZUmxmgWbriA4fw
	cWJM72NuOGtdCSjmvn7cGd19dSFd
X-TMASE-XGENCLOUD: 0ed02ff1-fec9-4d03-87e0-0aa9a7bb3569-0-0-200-0
X-TM-Addin-Auth: 2nqg6VwvprTSz1LzSw3bO1sApsZ7LVYwIr2fDvjTP+cr1ZUeq8WDJodBmkW
	YSjCknlD9123S4yjtyegeosfOXnc2qbsRQhBfHNm7hFsi/9m5cnB4ozMtR+GmnhHdYbBK7uxrLq
	v2+RgzmoVw11cI1ATkAIt7rJLK6bm747A79jneUAdTZWjwIgpbIAW7/0ZgktKyz5i1h7vuAcl1L
	egGTeBz1iDOfUgycuoCTPcnaYIi9aPy5T0r8zypj//hHrK8thY/D2mI7R38gows2LOSikCsathE
	q/MbyOmAEcafHiaKnWGBGmPop1hQa16gWSMI1iXgj4OEhC/uQrivy7DoUg==.rfTiN9S3AZIiw4
	0713bapAA7C6DtsxdfcsG10bt+ivxwOICy3LV2KUZ2TaxlF/gUmG3VdpFrzW4Tpqgjm1/tG+ds/
	wYgym/eSgvEDCn4qSPzDHz34bejWxi86MCBsnYKF2HZGHRueAjXzDX73Zo19jLmA1/M0rg8rtwE
	0oAlHZhF0eQLKrV1Lwkk8cqjvsN99mZCsHG3VzE+Ux9sbPIuXVawg9SLvaK/QOoczhAnK8yYdgn
	b95+89a0qMsAq4cjWyskq+8FhPF3ObibIOyrm0IH6JA1D++d+qgopKgwGn+BSj+Rh1+z95ubM60
	c9oSQ3lxYMzs7YM+ZlkVBIvC2AGA==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 379E89E6E84302D9E32147150D1658CB
X-purgate-ID: tlsNG-42698a/1796354116-ABED69EA-487C8C3F/0/0
X-purgate-type: clean
X-purgate-size: 1554
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that machine_restart() reboots on RISC-V, a Xen panic during the=0A=
smoke test makes QEMU reset and boot Xen again, over and over, until=0A=
console.exp gives up at its default 1500 second timeout. Before, a=0A=
panic powered QEMU off and the job failed straight away.=0A=
=0A=
Pass -no-reboot, as the Arm and x86 smoke tests do, so that QEMU exits=0A=
when Xen resets and the job fails straight away again. A successful=0A=
boot is not affected.=0A=
=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>=0A=
---=0A=
Changes in v3:=0A=
- No changes.=0A=
=0A=
Changes in v2:=0A=
- New patch.=0A=
=0A=
Baptiste's QTB series ("[PATCH v3 6/6] CI: drop the riscv64=0A=
expect-based smoke test") removes this script, and he will pass=0A=
-no-reboot in the QTB riscv64 machine too. Until that series is in,=0A=
this keeps the current job failing fast.=0A=
=0A=
 automation/scripts/qemu-smoke-riscv64.sh | 1 +=0A=
 1 file changed, 1 insertion(+)=0A=
=0A=
diff --git a/automation/scripts/qemu-smoke-riscv64.sh b/automation/scripts/=
qemu-smoke-riscv64.sh=0A=
index c0b1082a08..dd7e8efa70 100755=0A=
--- a/automation/scripts/qemu-smoke-riscv64.sh=0A=
+++ b/automation/scripts/qemu-smoke-riscv64.sh=0A=
@@ -10,6 +10,7 @@ export TEST_CMD=3D"qemu-system-riscv64 \=0A=
     -cpu rv64,svpbmt=3Don \=0A=
     -smp 1 \=0A=
     -nographic \=0A=
+    -no-reboot \=0A=
     -m 2g \=0A=
     -kernel binaries/xen"=0A=
 =0A=
-- =0A=
2.53.0=0A=
=0A=

