Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6915F606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:24:03 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1509581.1702198 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfd4-0006hW-JC; Wed, 02 Dec 2026 08:23:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509581.1702198; Wed, 02 Dec 2026 08:23:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfd4-0006hP-GP; Wed, 02 Dec 2026 08:23:54 +0000
Received: by outflank-mailman (input) for mailman id 1509581;
 Wed, 02 Dec 2026 08:23:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xYfd4-0006hJ-2A
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:23:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfd2-00F8dq-Qq
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:23:52 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fd592-bab6-0a2a0a5309dd-0a2a45038f3e-30
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:23:52 +0100
Received: from [3.110.59.165] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fd596-fae8-0a2a45030019-036e3ba589e7-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:23:52 +0100
Received: from 40.107.57.106_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 59874C00056E;
 Wed, 02 Dec 2026 08:23:50 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.106])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 63259C000428; Wed, 02 Dec 2026 08:23:46 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN3PR01MB9326.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:102::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:23:44 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:23:44 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796199826.405000
X-TM-MAIL-UUID: 05b42515-fd81-4738-b94f-c2758b9d39d3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e9CTyEfAEh2lCxwZlPZ8T6g6cXzeA0Qo+TUuW6gOMoocPUvpLPdaw2KNtnm+yVi0GqcpWVf4WmbTCTBKOjMFu11VdokkrL5ET+d1Shz2AYoYmcXFov1fUcXYiTFEnMAsaHOq/krTvjSz4ta4HLyn21klNxsBt0VpOslQqF7a9tYUwHPdxMh2+Mewknm673YQvL4IB/OdGthiRtIsD/Kav4wcnG58D8PvW6JqsRdawR9G6COdWND8jPUwxBrwFK7PJRVft0OxxVZO2N5XAfrIxBFa/N2Q2fb09DhNqpvmeInQQo5se/3Gw8yFS8tRyPsMSfGYCh5H670rOxiwydv99w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YNXgw2Hsyr/1MgLwYN8WzPOLGBUqq2y+MW6+WX2lbd8=;
 b=cS+1wOcWKsordK2DuR2ccdSodqFaFz3bVkI1VMPxaPgjiP9hl+TwPNPWi1fH9Cr5+gNt18PtgCFk6E/CLPMRE28LwFPwWVxPviJVyKT3HgWyrznUJn6PmOhIBGjSSCEtkIf5uj4zqujxp7ousFC8yujzl8XN4ZUc9kBF54BK7FBsByO16odG7RvDFnfdkz9+E+kLdpOOs5ZdHDZzmig/W/Q+XpWhRxdU9lcALU1vK/olwNOqEJeOzxY9goguyMg8IUcki/g7BgR87fblnZZ6QDolrsFAyeZhlDaJbKAV9TnMOCpuusEUdsVAq5G9sltllyMLkpdEaqeyhUUqwqaDjQ==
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
Subject: [PATCH v2 3/3] CI: Pass -no-reboot to QEMU in the RISC-V smoke test
Thread-Topic: [PATCH v2 3/3] CI: Pass -no-reboot to QEMU in the RISC-V smoke
 test
Thread-Index: AQHdgjZx//UpD8eebE6wu5HFOmAiRQ==
Date: Wed, 2 Dec 2026 08:23:44 +0000
Message-ID:
 <MA0PR01MB9217725124C0F74EC3FB8F97FD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN3PR01MB9326:EE_
x-ms-office365-filtering-correlation-id: 25c10c16-38d2-4dfa-9578-08df504d9471
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|38070700021|10067099003|56012099006|261021135927099003|261102130727099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|22082099003|18002099003;
x-microsoft-antispam-message-info:
 MPVZM4FeeFIEb+WCxrXtpFwpNgn2BSkCZnSY2RYAp30+C89f/OGYkuID6IheV2cGCKOfbc/XVjicKG1wE0Eav+6ucZQTMJPlKnl0BFQuoIJCS7KQYdL08UUfK2bnrL8YcJd7ppCEHwvzvv+j+li7BhNkCOy44mjWyhabDCeTlgF1SPjNgMMdRoOYdDIFci5cHdJJ0UIyU1weA/USlfR3ddJI5hrbjkBWAK3CcpXbVZiJEdMHmbIWc+OfQ3LsZ0yelQ+7yhNqHN6q95LIZTA6JJRALm3dnFB2HV57FCnuliLRyxmlxXqCbTzT6wMJl+2I8ui5W8IKmz/up52aDMtPV7D6kexlePMALe2lmxoAyciuQI9Vo6rhFV247L/OjtUYyd5ZAiJlxxla1GCgSnhE5xf39Sr7cRJa/VdacWt6bsSQpeWRCYaKtJytzzgejASnYNBy09viwfGlxY4mUxBaoBObGE8glgDa7VQmT2gS+DVLIMEBC/qWb7eNHgFEeC3bpOrEspODUb3liWQg/9mqinSZr6C2BCuGn/4DXGuhlPLHp00CNXjHrdMVQiC5+eIryD8N4/fzUhgCuCre1JaQvWjKzyVuHEpwS7NYrbXUovHfmw+Kq+qrefnCS7tT19HcSgHR558P7vnSwf9sryy9MV6VgTmBVR7d2hRTy3ntEluTA5uP+SjXqcKNbDXLdVEK6ALEe99zt4Opb/eOuZfZtOt/GkEKDf/iysiewutrOrk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(38070700021)(10067099003)(56012099006)(261021135927099003)(261102130727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?50U/DkWxWPTz6mE0qlLJkKk2B+bkO4YNq6OJwLjNTj+cFwZOvIJ+kpgJNJ?=
 =?iso-8859-1?Q?zRFb8pYzwDENHyZ2nGTuWVJIicpybWTzC7ouAYAEOHTO64OM+8QZ3dMMk2?=
 =?iso-8859-1?Q?TIu9aUWWvhMdq+2ixMyW1Whk1+nmsuor6+qp3YEwHNo7euMPT7G0H1ii36?=
 =?iso-8859-1?Q?nma9rdwJGDLVtm4og/jrrssOIFu7NDFIBWGx441kILY9mDeHnn4pgpvdzo?=
 =?iso-8859-1?Q?D7kgRc0n0WQR4Xs5qDYJeMXHy3iLXFdXFFn61DKyyuowQqsOzTPpXg/Zn1?=
 =?iso-8859-1?Q?gIsvr+JRmuZfJcfV2jthzLVgVzjhMAgksKrF0waUAwznoqn1G7fsHQUD3F?=
 =?iso-8859-1?Q?oEM8j3XxgKQkXgmtcKWDBy87+zygmKuNasKyFcD62wv3FvFKS38juw8mMY?=
 =?iso-8859-1?Q?N81zalz1vkbSU5tDgvhFvpfp/TejUY8UKp6ywB4bHa3yyWePYJGWbceC9b?=
 =?iso-8859-1?Q?V62XJU4aV+aOrLjoAXWnwyCEgfnPqlT4nHT/tdJ4ni7x9BXEGJ5KH2fMs1?=
 =?iso-8859-1?Q?DirleijQfSsrASj2PC1xYT0tV9Rcz/XSQxy1UVDgmQWD1j9peYlzRVRBDI?=
 =?iso-8859-1?Q?ItXoq2J91n7Kc1P/+IRfJGgmJFYLmUfDhohiJsi4K1cvp1aPYjNEcwwuPb?=
 =?iso-8859-1?Q?Uhu04r0LYmAhUFh/XrDzPeg+pSin7zkXyVqPtd3WyFMyetR9qz0vgxKUyS?=
 =?iso-8859-1?Q?evk7qzOqkcZW7OQhrKPRrck+V1wzNw41WatWd8FjlVGuiqF3VUHIg5+qlb?=
 =?iso-8859-1?Q?GLM7riC2ZWq+9HVjDdtFc+JOtymH66bcQB+eBpK+D7niBJnyje2SWjcWLn?=
 =?iso-8859-1?Q?iqgYxpDfSMFI95BDECSXuJpyAOEyj978EBrrDhHP0Hh0bbYANT/u2384do?=
 =?iso-8859-1?Q?MOSxoP6Vpm/qfh7XrHnyD+jiRkwfQ8PY5rmF/I4DK8/KxChJXozxKTQ+TV?=
 =?iso-8859-1?Q?0uwgO/o4/i1FXtTBh+O+kAoGjcdJtUa3EJTosIV3WBF0VlpiIkG1tWOqgZ?=
 =?iso-8859-1?Q?4Ge6ckXK8FZWitDHIjImCmQpKMHIHqIksC0BKdUeTie2XnETnUYJPEVAF7?=
 =?iso-8859-1?Q?WSMw1QpUYp0+Ir/Fq2oMYBJFhFUQUuMDMfJORHarXl5ArX952u08RgsjDi?=
 =?iso-8859-1?Q?dvagKCBwSRTRYUk6g2YeAr/WbMgL//ysatdWnLEOTsOTcwwAYfo+rCE+pV?=
 =?iso-8859-1?Q?6uXKZz1dw+wKkUMl+NPOL20lvo/klfevTbEf8HjhoIoJY8lrwDSdUt//6J?=
 =?iso-8859-1?Q?lyyM/m08nwiKe3TuK9k/5EyhhYbrnFE+4rht/h3M7YZQsAJ0i8ckQ01ArQ?=
 =?iso-8859-1?Q?1yDSVar8ngbri/Sv6qw4pKwQDcgpMFJX6duAZnyW3TVCDFd76wfSoODcrj?=
 =?iso-8859-1?Q?znMF+doVgn/eW6fiG/iHm52k/EmZiJd9QmAVPylW5V2gP5jHHB0pbYPE9k?=
 =?iso-8859-1?Q?b9kV4Swjx0v+LyKHHx27d2OQ40h97I4US/9Q+MlFuGQrXV3eYxTlWgZtUs?=
 =?iso-8859-1?Q?QugLLN8EVUWs0w2++Muki6aAnmeOdXiyERPNQnWeCCYD12AJKb4wpAMiVe?=
 =?iso-8859-1?Q?+hfcGe/sXdiJTFb5nIqGFMregCsEDaT+x5HvPz8JGQjA7RRWs911m1O/9k?=
 =?iso-8859-1?Q?hojNEG0JuswDXe7srmIQcfoceXm8BVU3YM5KLypIuISd40dwyNfAm5IJS3?=
 =?iso-8859-1?Q?qCr89MBxmeMKzSb+J1e38xx8k/p4dB6KpsP8fI8z6ftLTjYVSAlFiUMIgm?=
 =?iso-8859-1?Q?xixV/q7dL5e1qAAm1gCfzZ/tLV0XksUQjkjn8iFuPQ0D46AiIChD0hfPpO?=
 =?iso-8859-1?Q?PRa8hO69YZOm9Qfl2FPKfkfnWVH7OEg=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	P31GjbgOp3Ih7X0rh/JPmFUBGIBuNcZublkwW5S1Dbn8D7W+XsRZazcexWeXLywB4Cfd1SG7dvDhE7iE3kSATHxJjN6MTwOLtX6kXsSwO8sgNRd2JN/sRg5OGlRUQ8R7CIxhlSd4EN56MoqugyYPNxGeZQ2aDylJKVpYabdhdC66gmgL6st1++3hdntYh2gTL8XHf7mPGMNnIyDX76hXqkZpJj7mpYhnc6P69CNPrcMgbglyHt6zjnZtgknGeruD9QIAnLXEVKIr21TgUijTFh3R/nBkpxgWhXu0DZu041JPXKMydA/bn6TWl4jr8M3Q52/UsV+Q+XRE/Ab6YOaMOg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	jFJx8A0Sm2oeweN8HbKL7DbuWBnjhZ5F+Pj3LKlMkotjtPMI1REccEgTfTht2CjwlWB1i8iFllmnO36Nzos0+H6lwgjvTO/wnBjv2LJo431hxNdoea6+AYOcOwgDW0HbaoUMWy2Ld1WOWu+AkYKFVhU4roke7NbKGPz0K+jsKYSXlbgM1L1/zYV/tB9EmbrW0Q9e21mR/ljSecv4HAHorOkPQill4gaKTahM/dhJvl8oNMUoK9qGRD8c6cnXyDC26PPzq7VNBEAI2r5C0fSMakWB49qymA2Mh4+qZ5rZUuze9ZlZiska21/JnNb5ag+G+R1vT7ayoziD074P8jm2BEvuzF0EPQHI+adz7hpMwnvTccAlYh/7WLukKDcmeHdJowqFeZfWgctujSlAVjfYUXzEFgWuJXvq1hV9U1JMs8dN/+QR961+k1U5ELYoNCBxTSGdxH2VX78BbyOOPobLDGu9Mbfztzrg/+C+ynLwdjnKGXPj0wzf+y1V4+nGh6Jz2JT8+554pcjh1zjiIMAYsNAVLbfT9q9yryMahlGHUW+p4Ix1mEQZo9D/iYxyHI4dyihsCkIdkzAQhu+ZvfJLUnMJo0fXk2z8uXeoTQ7BWLM=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 25c10c16-38d2-4dfa-9578-08df504d9471
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:23:44.2728
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3mDTmXLSLFb3DItZoJdPY/8kALaacXlM0bxeS57hZ08SQx7eF8V+kF5YM4Fexa81UhZbjxy3jYi7d9/Q4AKEgcjYYohuQr4IXP2Y2tNBswU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN3PR01MB9326
X-TM-AS-ERS: 40.107.57.106-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30356.005
X-TMASE-Result: 10--7.129200-7.000000
X-TMASE-MatchedRID: ZACetupFJLCYVvcOxH1cSerNhbXpigZAuxdWEFKDsyyW56JO955kYI+k
	Fl9OtRRSjYKPXxWDaYGCaTKYjrLyIESDxak8ZCsRHRrlF9VEpy7peBDMMO09LkJ2NPPC9d6aebY
	p3O4aK9+07MHUzrduCJYclF6GY0z2gr6sNQAMYE6fAuQoTA2IgdztvqTn5fr3MCyfT2VAUIWsgL
	PpvoHoy0zhEfJ/8O2eFMHynIQmEeLotZZFLzrVX2sCVKm5hjwdo4NJa7SjFsr41JTBaHJXm/tFc
	fk+dToZjeD+F5LMZVc58Sarp97J8+Z4i+36jYhbIeFljx6TxcoraB55S041hY98T/QlgYF6balG
	OYQnOkA8d/O2nbACyX7cGd19dSFd
X-TMASE-XGENCLOUD: e9b1eee2-3c29-45f5-b776-4493672b3237-0-0-200-0
X-TM-Addin-Auth: pf5kUY26qYgghVk1zMXXlsnE9wcEnvtrJBoGZgz5ltEG/qKgTSaqYYl3cmF
	tyVqY4aAASkg8ypYyImKPrmJehOBmuI3NQgklEWIPX7CRbEXBppnP8fd4IvQRPPo4xaNchtyuXV
	bX/Pm72BkVqWpGJzQ8dLwrQuWZAAGgfDx1iQKdIXIZhCR2y4QVinLUu+NOXr4FN/hZ1lba67HzN
	wAGss/obqgX4nn1p4lBPBOnEy4MGPbaHYBePrQytHDDTIoCx6qX3VshCUGmcO1nLDoXUH7pht8c
	S8J0RLs1BKMYR/MEIFMR6uR9RWVACyFfBeKXG812SXOo19z4FmRRdBcsHg==.o8RDvSc5T7PUQ/
	KX8QvNj7wsQjKBbS1ZtuAJ+YPReHt7jfZ5B7tNwn7fhJWQJD31GAcrm2hGxH0nKmEA1lwpVy6sa
	jBZltyk6wHIXSBMh5vIOrj4mYBWlI+B8D2YXC6fGGIHP359xyvzoQuYOmxKLU+DZjp+He2t7bp8
	QtX6jAlTMs/6XyVvA8gsewDCcqAdF3KQ6R7s/oiCcdcECxbrFll5ecj1XARVsFVNYlT4fsl/tr2
	o3cd69HyPChV7xv4GWs4Ysh0aiqa3JOm2UzDyXIWvaliPWujRXQ+IxWJWyXUl1E3t1Lo2j5HUyU
	haUulo1fgPXnKrMXtRpDVnbMlD+g==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 1EF92FBFA587F365287E09305CC5EE37
X-purgate-ID: tlsNG-33051d/1796199832-750864E9-36CDCBAB/0/0
X-purgate-type: clean
X-purgate-size: 1446
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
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
---=0A=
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

