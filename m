Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83018606A323
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:37:56 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1509619.1702235 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfqO-0002E7-EM; Wed, 02 Dec 2026 08:37:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509619.1702235; Wed, 02 Dec 2026 08:37:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfqO-0002E0-BL; Wed, 02 Dec 2026 08:37:40 +0000
Received: by outflank-mailman (input) for mailman id 1509619;
 Wed, 02 Dec 2026 08:37:38 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xYfqM-0002Dk-O4
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:37:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfqM-00AWbd-4T
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:37:38 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fd8d2-bab6-0a2a0a5309dd-0a2a4509aa64-0
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:37:38 +0100
Received: from [3.110.59.156] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fd8d0-be1a-0a2a45090019-036e3b9c889b-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:37:37 +0100
Received: from 52.101.225.106_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id BDE5AC012E12;
 Wed, 02 Dec 2026 08:37:35 +0000 (UTC)
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown
 [52.101.225.106])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 7F4C8C011004; Wed, 02 Dec 2026 08:37:31 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MA5PR01MB10815.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:164::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 08:37:29 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:37:29 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796200651.521000
X-TM-MAIL-UUID: e85159a5-3bf8-4ae9-8811-50ee702dca96
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g+xwbY9+Vt+zoMuUNb5xZqk6/RKP8WjCrRo2pxDrxlZTB9QJgLBm9GykldnnkDZ9yeddkS/S9hWd3aEi5E5EuIH8TyPm/KOrTFsLcvYSxEkHcteRcI0KK4GPWXfwsosf3o/2zcObZyJfn8unZb+1s8WtD5uapkJWY85vgVAWc2Mms425kTXz3PqoPs6j2/4s0znwHneInqvmn/yD5yhsHBcYv52J003HO//CmUlolfqTGffA1ZsEBIBdIasiU4eAk6N6vexkzA04COrMj3wzsCTGpZk+pzoZH0H1WZSW4bOf7gYdqMub3dicfssB3wEbqRccpRd3M5K6epg5eBu5Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2fTHhfpbd7JkyBHUdRbxOx0f19Y9F5Fg3FNbpC9QfUQ=;
 b=t+/LfiEE8wApqhsJBLz5nt4WPsAP/ZB2KsEAQMR692tvIxJtU+UEwEsi6r4oANLkB0VrdfcuahWLWKiJNdUyy6g0u1NYzrZw5ddomG0jd6rMLQB4ICTzfcXzzDQoOM3Ptegg3TIW7r18t7wmxOg30rWMXzmINfOZhKXQ7rSSEPBmjXuFa7mQrua7lxMzwiS9iyl5aKJ0KcmpwROf4EyZhRYkGe0rEb9x0vlAiLuAJj3uHiYkr1c4tsZ3KJ+yZa+MWVlXdY6rF8tvkswiM60p1jzfsLtNr9WQPrGhM9bN1tZYjw/pldwUES1r6/5i6xGHF98COto2Crg4SD2rL1YhTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Alistair Francis <alistair.francis@wdc.com>, Connor Davis
	<connojdavis@gmail.com>, Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, Jan Beulich
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, "roger@xenproject.org"
	<roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>, Doug
 Goldstein <cardoe@cardoe.com>
Subject: Re: [PATCH v2 1/3] xen/riscv: implement udelay()
Thread-Topic: [PATCH v2 1/3] xen/riscv: implement udelay()
Thread-Index: AQHdgjPfhR+iYjBthUC39lT4lb4ZsbdJaTEAgAACgQY=
Date: Wed, 2 Dec 2026 08:37:29 +0000
Message-ID:
 <MA0PR01MB9217CED3A5071290D72A9F13FD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB92172A4B42B995BB702BE6BDFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <1796199983.8631fc262581453bbf619ec5b2062170.1a235dca8b7000637a@vates.tech>
In-Reply-To:
 <1796199983.8631fc262581453bbf619ec5b2062170.1a235dca8b7000637a@vates.tech>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MA5PR01MB10815:EE_
x-ms-office365-filtering-correlation-id: 504487ed-b7b0-4ad7-c735-08df504f8045
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|38070700021|10067099003|56012099006|261022075727099003|261021123027099003|261026121527099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 Ei4PBkNWgJurdWWl51dzNSgY7aziDIU303abBmxLY0mfMKq43wfr60bdZmnGQYl4DB8PV0QEmgEbL8BIprrHwUI3a88CWgER0mjTyUmwNOyxE3T2vz6XhjdYnKo6fps+VwCg9yHiyfoskdW+X2GxlH1E8gmjk0xJiPs433OZfZNLYfoUdZecV9oN+Onm8LPDReYov1F1+jYTACfUSHOPK1IxJzyyvHnP95SJDeR7KSuJPUjoxps4TAcOWqSWRkuiIXREXyxyTZN5ftOXNL/EiuUnGU4GCilxOc+AVLRD3EhcDWxwa+46w44ZgYJXmnnyGfnKpnsxlqJr6JqpDgHQ5hlGIMJ5TrhDNjMwOaIvQtSwkTHL+fcyxNbPtxX+NOemQ+9OfdyLO0UbJeSiMStp+sNFQShOwbG+zEt6aoeMvTD7iwiYfAsVwiIFsyAgeUnx2dFjD8esGdnpZoIvgIwYYeN5ai8rA0D+qMPGcnA4/+aEcvmbksWWmLzwMc5lK2bgPHTyGsQ4cKTUNH28mVD4WiHZy4u0vlBrZKmRQeFFlz3XGBHqYHPzo4K7gx3rvIEsI5PXI1o0qGuLfMJoFlc+LhQYi0SDv11gNR384QL7eJj9NmlSCnmRGIIx3Ca79R6zdBcNneWQOqa+qbhYOM6DnwM2og6PHf9w195PptV+FEokhWPI85EA2CzshLfa3XM57rywGT6M6pzniJYd7xRmBCidsRH9zOh7kWW5OFXi79k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261026121527099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?QS6FUzoRdFwMMbGjVw9iM/zZPBvwm225B+V9Vl5ubQMOmf7zmrWROO7MBR?=
 =?iso-8859-1?Q?K1dTO8FFSEUNXhMa2WMSHdLl5o9DLxdeYFEAKGylMaW3vK29kef69Ck3Ix?=
 =?iso-8859-1?Q?03LJvLxJONldYJ87K9fLGDE4I5dVO1n+gt6c0iPXAbmKyreciN1eWR0NgJ?=
 =?iso-8859-1?Q?Y6XEh8wsW1sejM7bNcSkumO7+AOqXRpoxjr7BbfpbIh36Q/fgN/J/gHwUV?=
 =?iso-8859-1?Q?m8Pbk9SYim5H3VxNGxA22mY67scXmpxMMDHXlAjXakghVJ5TSw/K4WvbXz?=
 =?iso-8859-1?Q?afIbUbSrOaOlg4pd/PcD9tvsQYlOCdgyFBZKdYANS/QaMUyMJEtJ1S/Iwy?=
 =?iso-8859-1?Q?lKRwXPbx42JAh3XZ7e3tFpThZm/zIaAVAPdBISN873Je5wULdmhrV79qt0?=
 =?iso-8859-1?Q?FSvnS1gjvZlNOiy838b0+UfhztZPSa0HYBt9ahA3p4Pu6jGm4JXtwZg/92?=
 =?iso-8859-1?Q?5jkVCOwnRR2fIB3C+DTiokczhBHh44rfF5Im+fSb3v45dyV6JGKud+ZL+m?=
 =?iso-8859-1?Q?0VRsNJVYjvuOGH4b9ZwkkGg2/kFSVq19Ex5BVU99RMTa6u90az/DvThOe5?=
 =?iso-8859-1?Q?soNH2Bn9R3WWWVQcQFbSYvaJowzdgwTBP2g+nQupihISeiDawscCRCgkNY?=
 =?iso-8859-1?Q?8h5QZYUBiUv8CTlpFR34ZSQVY9TLKrESQF8EF1ZddJ1S/6lMrm5dsSxZpS?=
 =?iso-8859-1?Q?JwIyB5oFB691HlqMk2DOdkOjamghq/UvkSlAGmoVnIN5C51XEzbxU8Dh+2?=
 =?iso-8859-1?Q?7H7sOQtGp+rQIcnRMvin4FSQYwAz+dCIinG9qz9Z1Q+9aAk/mA3FKSNx/Z?=
 =?iso-8859-1?Q?X111zHfVvieeM7Xb0XBztCIksVcaAalwEf+NfB+Oa4TO2e55NOo8p+Odqd?=
 =?iso-8859-1?Q?T9YFA5ZOxiUeJjphmVvNMHfQcnC2dICr/j787nhxufegB/lgFOjXPVXHaq?=
 =?iso-8859-1?Q?Y+2e6ddOFpUUNeT4UO5rYUvroFCuolhJIZHryTPvD8iFvwTU8u/Gpl0ez0?=
 =?iso-8859-1?Q?jBgYlOIPe68u0fGT/jDSCzp0gAFeREHVBJQpwaslN9aOjNM6hCt1fku9qf?=
 =?iso-8859-1?Q?20ypw519EHlXSbNodvonMN0gC9fyJ8DYIF3UmzqggIBhx4dyF1LaXGmAvN?=
 =?iso-8859-1?Q?XSwo7sy73ekati/DZx9ojAhZk0lp/n4VX2qgqsvu734KfMA5GpyKYVGrdf?=
 =?iso-8859-1?Q?O2p2w5PLB2NCchqAhBv56g7a5lGC4aXZ0fhoOtlDy4NxIVX+hBtWmRk9w8?=
 =?iso-8859-1?Q?2eTYopWQYwvGRpymH84CgBqomZ5TpICy9Ad7RHbc3gLoeHNSmvW06BNa+5?=
 =?iso-8859-1?Q?REDTxMCcsU8OcqtvfEzxhD+GlvwfX7PI/NPRBoqCTWoL0czhEjSmccDGoS?=
 =?iso-8859-1?Q?RIaDiqKFfKA7Bk1vfR62nUByakSbnBGJp3SBwl+duS8zfoc+wjBCB4UF9B?=
 =?iso-8859-1?Q?GvMiQcDSZU6uh5DnL6DEIQVrelwq45p0heZx1vm1AqO148mzCOvITFkPfj?=
 =?iso-8859-1?Q?mpYWpUo+sZgdGzWuUrUJsAYaMHV5bD+I9ayEog0g0Op8JTL8HMCAXvPsv5?=
 =?iso-8859-1?Q?brj/fQloxJWJsy3Ft3ybrQ9qdxAbAgGUO2scuILWfHaKOpRJFN+bxxAGeP?=
 =?iso-8859-1?Q?l46OWyznTQLIagWnkZu0oLdcBSb68Hd0m/sH/MPu0z6wScmWbwVL4kMWr1?=
 =?iso-8859-1?Q?reFAskzDJNqEZ9NdBTeqNfW5WqBhRcVjN0Ilp+jaE3Hoec2hNNBXQMiXjX?=
 =?iso-8859-1?Q?FPDX0qnErtIRaSltHiHUq70DAsemQ/fHc46rA6c31ZIVywgy4QEMC8xVTR?=
 =?iso-8859-1?Q?rLg3DYOJqSHxJbgswREh9SrAnuAYx38=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	C5DUZQKBVwW8sqnHgSy26sB7m9kpkyDz6i2VEu2xRdKh1zuZyWDNvVFggIY452GtTG99Vb0Ai8ayyKihgo2cZIuXXPt0bJjdGEnH91PtNSLGyTsFnf58x4d8Eu+mxqegY4mM5qzUcZLwHktm+UrriXctIeBSKEEAkwk6yz0SwGZnPvKtSr5jashDOiyruWgoSlRzAycwIhjJbqXZIqriSuaRkdmRZ96mfPHG8nfbr6una7Q/zFUoaZDluIQp9fwxTq8jKABnCGO2MtKyeDR2T1PpGLaISzyK0gnVBOXTa2fKbiAX8IERNTaSw5RhMbwjKR6S2rk3XVbatgrq7txU1w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	U9ZK+ho5ovQNRNXbX9uSaeWRV1X9Xuv7ZuaZTiOwygszZ1PrLJIOPD7X8eqLNLQP+IafT4ztSHpcPyeIjHBwKymm0bxmgJ1PbI6KoB8VngpwR5g7yU0rZT6ywQosxNF26dU4X2mVYKKLkd/fqYqtK9Nz62Wfoz7r842g2wgTsD5QgcOr1HBYqvpV3A3s4lGxYPcnlkZPECnCsWp3JnVdpwD+NdrSVz/68DZclNYeA5zx8qSI8SZwoKfv2mtWvewGCDS5zNgNs5i/qTm+TAUv1FVz2vGs5iW3Wj7TVqKWvlHnBDrAbgerT7kwFHZCUDVELOnuExob2uiQXdDftvRaXGbmpxOQtUwA77KDZeVCGQkwQKx3TOxL1FuZ/FGnlwLdc2/1UWrZcHOfkJIm10d/DaQdcHo6fSaEXDuMR6h2iYy4VdNTo8DOgu6xV/tnkl7oDZFHENAJUifOFbkikFmhzsy8yh+1/Aq9OZj2cFxwBmu3hXLjQdtAmVAhKgrhuuLIquh0RrBMIH19m7W2OhKlgkBEZgY8s+ZYdkMeCpSw5Ww2rqPbH3G7IxAHLCcODJgQmlk+9TS5YOebLvjdfgi3GQzI5oNC2KibdSc8Uk+4Od0=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 504487ed-b7b0-4ad7-c735-08df504f8045
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:37:29.3989
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Sk2yXrr5uSzHV6Ii8whXiW9urxf6eB02SQi1v0ySYI5N8qtuo4lHIwCIYnM3679pJx00ArX+JWT9yFhrOJghm4YLjFZDSL5Pu57/tExGL2g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA5PR01MB10815
X-TM-AS-ERS: 52.101.225.106-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30356.005
X-TMASE-Result: 10--4.182000-7.000000
X-TMASE-MatchedRID: cgbqQT5W8heAwZh6w+bkjZebF50LnN6WN0X64jGy2dZ4WR9/dMaInPEg
	j3UGiKNtroemFU6CMMtmhfa1ap5YZWoxVPTyxCjM0RneM2u5ms9XGVnGh7t0Fqv5PrwLk2vv0VW
	gir8zmNvkms33+H4Rda8gZ7E8wbcE/ZFV6pAF27Kt2o05YemAmEOMSIAomdGVZ20BGDQhwv0tG3
	A6PI/0V6JYuGaIjh0/EXXdqJ+iIE9KQmvWQtbUeTl6LlwLelExp6ihyjAxNLzudQY2f9MyadN/c
	nQn2XoU
X-TMASE-XGENCLOUD: 6c798772-ede7-48dc-b9af-a59b82cc61a3-0-0-200-0
X-TM-Addin-Auth: xSkiIsl9AuOYKmoNtk6jmsQosMkQIeW+qF7ZRFNjC4kK1dTCtwLMFNs5Uck
	qLFdQ2U8kSAXA5oGcQ8GiDrYJ6zBDoDEEV2uIXeNytV9PATg8MHGNzX/Ar3JlRxKXpFlEOlRoWZ
	d3BV9ua1W41LucUrZw6/myRlVIqBlX/9D8haIZQXTPc0x9y4rOqblH24DTVZTjEZ3xKPSjr8AHL
	L8N4ghOVjybFq1bLavvplxDjx7Ga3AxYU/ggq6z2oqbOsn0ucx140RKpPvJi2JPNmEC+ojfy2oE
	ZCs8/2XmW0xpolxnbySJfeb8xUN3uVMlz9HcHhtzh0s5oDZ/cqgfDlfYyg==.naLqhHWFip/5BJ
	UOTefIdVwelvY4o27kF9hNoN+mVb1ueAwkkEnsYpndEIy6cAOZ/NMPD1H07hnJthCd/QbFIgZXH
	hU8KsAe58Te/v1ynf1sWL2wWTfhvs/kuRPNPzribQGq9b/3nrPZ+8I1sn9hqLOiUVtBSBJGXL/E
	C4LYy0CjEQ0se4olFlwFc05E+j4pLkXAqNXELzFFMM08glxt/kUTFv+vdeSYD776jANb7RACXfz
	Mx4WgMQA6fpvjxg2rHlZYm7H0crUbk5IHITJR62rvk3DB8PBjArLkCr37JN8pATKyYNcQV2+NMo
	KXFfjEpY8xj/5J87tF5T5sGOvSIw==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: B4A9E9E2FC753060DC968FCAD8BB8992
X-purgate-ID: tlsNG-bad1c0/1796200658-BD4C3034-CA6850E3/0/0
X-purgate-type: clean
X-purgate-size: 506
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026, Baptiste Le Duc wrote:=0A=
> Do we need a new file for a single function? cpu_khz and get_s_time()=0A=
> already live in time.c, and Arm puts its udelay() there too=0A=
> (xen/arch/arm/time.c). Moving it there would avoid the new file and the=
=0A=
> Makefile change.=0A=
=0A=
x86 keeps its udelay() on its own in xen/arch/x86/delay.c, which is the=0A=
layout I followed, but I'm happy to move it into time.c in v3 if that's=0A=
preferred.=0A=
=0A=
Thanks,=0A=
Anandu=0A=

