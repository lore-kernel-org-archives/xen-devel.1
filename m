Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5202606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:25:36 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1529480.1712304 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xczUw-00055L-7c; Mon, 14 Dec 2026 06:25:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529480.1712304; Mon, 14 Dec 2026 06:25:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xczUw-00055E-4r; Mon, 14 Dec 2026 06:25:22 +0000
Received: by outflank-mailman (input) for mailman id 1529480;
 Mon, 14 Dec 2026 06:25:21 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xczUu-000558-SV
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 06:25:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xczUu-00A5Ta-1g
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 07:25:20 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b1f8bc7-8faa-0a2a0a5109dd-0a2a4503b632-26
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:25:19 +0100
Received: from [3.110.59.178] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b1f8bcd-fae8-0a2a45030019-036e3bb2afbb-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:25:19 +0100
Received: from 52.101.227.131_.trendmicro.com (unknown [172.26.73.106])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id F1DE4C00008E;
 Mon, 14 Dec 2026 06:25:16 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.131])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 76C93C00043B; Mon, 14 Dec 2026 06:25:12 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MA5PR01MB10942.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:16e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 06:25:10 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:25:10 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797229512.486000
X-TM-MAIL-UUID: 9b23057a-f2a8-4f33-aac7-555603f6d804
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mPPO0sabvfifxFZ/G2Vxf2GTKWsjzj5zjAXstJF0R2Tq/dqF0DTZORXGwDtKyghuvNj8vw4BCyxQp6lwVMjqCDSmL7VLCttrfbgEQIibY69BBa2gBUP6+qjXsHsGKas142htJczX0i72WDGJCsltkEX6sUk+Eod46HRCPmSfFzPtbm1hgMDcDimqcOPKktiKWMlfcPwFrsuRrNqdAAsx2Vj9f+HKkEOOiSxRxFG718O085RWxE4OgJ6vxo2j6dCpj/RHg3SlJegg7ZHVgyRyHT4XCNBHIFIzOzAgBcNtA2Ah+BO0YlmWooFTGAnraclxs5bf/Szxk6Hrcy/m2OSLig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FSWcYY7paqb5OCgO8mmY+gd7wQnxDjxUbf/NJszS83w=;
 b=u7i515xs23Ap9q1qA8vybnEtk422R7COSAf4On5l8PfUwfOFOVTZTmhDMDey9+9uHxA+2SXQ9En80HbjW9aUTLmn+9PDoF01BWxZoBlRNNvogKmQuPzGTurZ5x9fI+MRsk5O5CnBixlWpgccovpsi5tjLH2yTSMPLuV/LdaXfqeeT3IOmFryjnK3nUCy3C8gSFXF2tzgkBs2Hw6vFCdZTY/wNnfMgkhp7Cc/aivqwMz7gWv2kN95RFYSaNZHAz3hIk+3C2xLrfxqlj+2IOH0Y2w1tQ29luWWjTOaqyEkIJ1uuqaEmMpNgg94tnmTXIbPjThMdWDZtkaBeqmPxO/J5w==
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
 Grall <julien@xen.org>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v4 2/2] xen/riscv: use the SBI SRST extension to reboot in
 machine_restart()
Thread-Topic: [PATCH v4 2/2] xen/riscv: use the SBI SRST extension to reboot
 in machine_restart()
Thread-Index: AQHdi5Pev4VAObcE9k68T02Xr9f9Qw==
Date: Mon, 14 Dec 2026 06:25:10 +0000
Message-ID:
 <MA0PR01MB9217BDA41313B1B67539609EFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MA5PR01MB10942:EE_
x-ms-office365-filtering-correlation-id: 1f8af592-cccb-4514-28c1-08df59ab013b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261021123027099003|261021135927099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 3FzBOGJCiLqbkaat90seGM76AD8U4mdzgSazVScxJ56SgkWKTH+el0vluWxqGJ5YQfCLHrZrbCdLqLNoUceXXHkkSRNssBjvq3DrPE0dFirFwnH68FhAIVe22yv2BNxB9Z5+yUM6w/GBolhP7sv7oaGk2Ld9Ceg8ERTXK5r/5KTTduYzE4W8qGpB2dtCSd6qo6fiOARmgJByrWB2FrjiZVIvGYezkflM0w7JPmuW5VYCNzi7tyqiOf8SIVnFg1R+NfZkbynzqx4H9vpF9Hz6WK88XzvCBGhp7Km1M4v080FDr7sc1gZKihPT7d58SRGUr2QbYBlg4BAhv0s1JQdFirlImaHNrpYYlYsT3XvNkudLa4hvsGM+tNtyk14SPaDN+9QR319nrgSz9mv2fwpX69+3tHPzq8UWKSqfiiEll6FzSqP9j2HuN4oL7eTyq05HFcrmpPZHzK2vn45FLcKgxTAYLDRbC/CLxiVO1EzA2sxHZG6OTtGh/yBus627kzqRObaDoWRddstY5qJ0QKOGwqYbsBZGpbTJna8yYVRY+kr8sqy5rx1BPJbJCAsfPNT6tIgbFDnuhmjq8tFPl7I1o7A0BMnB7xp95XWT1JahLWEWj/26pSEAaeL5d6M9+SR4W1B0u0/5aAJn2Apyann+y7En8tA9zcgDiJOHo8bLG67otLgE9o7+IaDEWhIejJRV2HbjqyBRs/5xykBc3jt+iuFmGTF29MF3ZNEyYGhE4xw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?+P4Eg+z+X9wBRjCepHO0d6iAywWUvo2Euj3mgYtydV+3vnD3hOMM2tKnRt?=
 =?iso-8859-1?Q?OTPw07tvO9Vjgkxh4ipO8DJdLeVX4RtguQVrIfUjku7Qfa3XFDpw+loBSM?=
 =?iso-8859-1?Q?CGaadEsfsKdwLPzgjsz4fW6MKQmNC3sIdCYInMlHJy1M2q8uGs5qbJI5tA?=
 =?iso-8859-1?Q?RkCxB0UKodKP5HR8yWTeo8ZScntOabSCn/l/BAkhSQIHVFecoCb/LDDs9a?=
 =?iso-8859-1?Q?+9kMbWQnr4GX1+/Yn2ciFgpgQpu/JHtX4ukYcU7wg5U1EeRxUAK/tpVoxo?=
 =?iso-8859-1?Q?K9z+dhlCzNmUYZwCjUE3h4kLSItJKWHzVCwaSWVu1hyhfCIMhmzrHsrC0h?=
 =?iso-8859-1?Q?mv2Qa+uAE1sXH+qpeHpF0QB/JCAq1j0ip/FuEFZZLFAYtE2K/zZddi+Kcj?=
 =?iso-8859-1?Q?qZa03JzvgIin17PF/Ll36w+DvWyE9X4nw21G7MydjEER8JhnEgIDwlsvfN?=
 =?iso-8859-1?Q?J2aKU+xGISd7LmeGGIc3ZLOntz9ywezSkwOSjrKDb/a7J9YdPdkk1SsPab?=
 =?iso-8859-1?Q?QULZ3/TmWAIV5wM+lNibCHgokz2eRLQXtmORMqUARa/GEX+YxM3BGfYnkO?=
 =?iso-8859-1?Q?KwmoQi7XFtt2S7yHqD3LADSJ0IBpAbErAQO7MUCVZ2862wFpgVg94cBRU7?=
 =?iso-8859-1?Q?v9L281bPMoVJ5tybWWPn8SuE01hE8b9lurvHRMUTyqm+MIXSg7toapQLUS?=
 =?iso-8859-1?Q?WeJNvgxvArlAOLXvTx3jn0yFzBZRtfUgI2KGc3YuMoaAnMr6p1iwpeKEwS?=
 =?iso-8859-1?Q?HV775xgae4WLXCTq7ZDYeCXXxz8V2moqSFbxYZDQP2WmukSfo5w/z9pa5i?=
 =?iso-8859-1?Q?aABcCLqtKbF2Spc3qIRgInBNyPIijgFLtHs+2KvsTyPoRIP14yuhN5iFGt?=
 =?iso-8859-1?Q?Yic+Bi3pUCFhQSVeTzqoUdj1Fr9j8u1h9Fw/wJEPwQxXfHzTanYbNh1OKA?=
 =?iso-8859-1?Q?aWLgjyGZX+gTnNeSBldpCASfp6TFhlsBIBxDL9rm72GiTN/1lY25kJ43N2?=
 =?iso-8859-1?Q?CJiYHzBI4+3N7Z2pwq4P8awdenXHvLnIGyEqYWHTJKTisz5I8yT/a6GaXR?=
 =?iso-8859-1?Q?+fuvP3K7VcZj3wq7rrsO53tOjEZBAzf8AR2r501JEOZ1qg1WofP/AwCd0D?=
 =?iso-8859-1?Q?hwJpu83ynLiZ+G1jBvqsy0dxyHm5eS1FcEK5WNy/llkViwZyblZp3FSq6l?=
 =?iso-8859-1?Q?z4tXct4yZowOg9ZzEE4V1xcCHOJA9l+H6Jf2xc5ftMg9f6tLsLRN1m+iAC?=
 =?iso-8859-1?Q?9O3dtWq9p32npww46TWHzP3x9zq7UEHeXwsWQsjug+XJo1PIa3F0tKX2eO?=
 =?iso-8859-1?Q?aO+KDcFDZffnQrEgGf4qjkB4rkzArw6BPbWY2w1H3bhMfZxCFMdxK7TClP?=
 =?iso-8859-1?Q?CsuElXEW3QTYvn6Sr8xxecS4zVOqb/Er39HEFfhA/Qauw4j5X9qCAvsJ5b?=
 =?iso-8859-1?Q?kvAzsnAYa7TFmHvNzsbrU5QAp+A9YGVFXMnzWOZthks06yzloXW27WFNGf?=
 =?iso-8859-1?Q?lmcI4HDflht6hFxjrh5RjI02Q+16SVa9ZAohz7/hSjdj0HTLizPAJ9/EIw?=
 =?iso-8859-1?Q?k5h2MEFj/XWf34W9I5VwIlBRLDMc7qdd/roHVix3ZnkPq+Q1uvJWo2EEm6?=
 =?iso-8859-1?Q?34L4s0S+0Ulk4eQLt4FbNLaYLLq7BjRYAlrJNYKChju5LV2R4eEFt5fE73?=
 =?iso-8859-1?Q?CQTUgA0jB9I1lwU4d7l3bUCMUjAE2kBh9mPCcGOk7hnkTi5BV+H2/Nxk6+?=
 =?iso-8859-1?Q?fq+rQzPSHwbT4WHUiWuxLCn1WYt2IsIZ4ksYw6JUcx7rPoky8hGxJhe8hr?=
 =?iso-8859-1?Q?C23y5tSRh09s9s+u+oWsAl3745Jw3M7ya7FIq7i3xZF9mChlCi7Y?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Ddk/JWimEB2rlGQsOpAdXwX3OrDPusCLsOF5thwKokhxN4EodtBK+o8YG+AJjUEc+pvMy7nhijH8SIa1mlr4V1s0+ElcWrogwZyzlL7fL9WLxGlyLSQWryoExSmi5kf64Th3AlHrN2QZWIgrR5EVXY0TP61D3q1NXMANMlciU8Xsk42k+yrRvIbx658Y/3dhnAvliU95xn5QlHhb+LM7CSEElXTechac6YeYPi7R4V4o1MzY1cAvFy7MpktNp6V5DPj22mzTI7G5+Ppa5F0urwYBgyPLlKT95nljMj/II2dApYGhQi3CuHo2TxOfPe2F0moG22gvE8eERqnN4JcJ3A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	UmHCELF7J1ZE5oljFHns5HzJOD2rOZlim38wo4w1QM8ZAuDbmwSP5SFaY8WNCjKWzWSOPCU5AwLWpz+mmi/A8NMR8qBH9kn5mgwxpGFirsLvirH/4ohKy9oGhi5/Evy/fK2Sk8Kfg9yfk7dmnOjqF44f2CV8nqTAN90xKGxdCaDMP2q4IfKSgd15Ci0x12OkgPxxdPWdsM8Dl5ywfQkL9ZfT6eZmuPHRAfmPtsv3czgHZ01jRTG2SqeTxPrISmUrtFA52YYUF4Qq2BWYLfFCqujGXJenG3dlsChvkIJxJvnd1dkzfU/cl6fA3oYFFuaCYYeplN5bdOqxei6zt7SX8oAIFFUF8Ny2X6MYAfVa+aJM/nen30hmx/8dlumdg34A4NJXCGbQEbNM/vEKVksBZ8+oVkTjixIFKdrv3bPDuQ83BtQld8KOzwCmPX6jUq1IX9SDjwipPx057jRgnNmsFIl0cnv7EwlZA1obPb0QiS6NRwmizZQRK/7PeDGOYv6Y/N+cSX8slAQxh4WPpFK5DDxiyTY8N+kXfHCUeCreMzzyqa3Na7FSWlFCGyqgtBfBqT/FX/kB8s8mo4lQUM0/lBsVBIoNGynia7Xixd4aJKc=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f8af592-cccb-4514-28c1-08df59ab013b
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 06:25:10.4495
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6sDZ9tcvC79CyGqo2AjwTjWb+FuaF2AwcEzkU+U7QMJ0gz3AyFzG9yVRq7m7mXQLg+3/iIlbuMRyLRiAexB1Arn0YZI2Cfpg4qA9XrsvhNI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA5PR01MB10942
X-TM-AS-ERS: 52.101.227.131-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30380.003
X-TMASE-Result: 10--17.331100-7.000000
X-TMASE-MatchedRID: BvTdQBkZ2RmYVvcOxH1cSVxhft2cHJCz4vIIVCYPZYGGHsgnieDIsAwK
	seLx0LRTpRmvrzqUXIW56hfZUXj5lpg0DcUpMHJuO3Y9BE9+f5HsiuBXRLBWQj7BYhP3HAAZ+I+
	8fkrly5GFBZJVMRPkNYV/t8Ko5Ta0qTjJi0NXG+V+RtIOyYSgjHu3OrRJF3s7aDOM4lhAVBR/82
	cWVDcSxkWIhDR9wrWAUoXNDl2HtB7HmKc8+sjQVFJTtM6CHKVODYubAdPuL6cc9rEVpV2JbAPUy
	WXwDqCxV/PvpAMTDp8JibfKuPyiqP1ZF6t5P2XreGanw3RvPS6bAd2/yitxKqWuxujKcsQpspvr
	N8UagiFNWVtPBgSS6J7SDbBlf4ZUV6oWtqhOi3ukmBRc9yKcZMn4xfDEuqcVCn0Runehxayvngk
	jHjojpEBeuUHajieYjeD+F5LMZVc58Sarp97J8xfqd/DJ3Zya7rEbQf2fdE4G/cHAXeyuhw==
X-TMASE-XGENCLOUD: 2594fa46-6458-404e-93aa-d4e125f6f357-0-0-200-0
X-TM-Addin-Auth: gJ955ybvKzJiW5ftatfQOMtx6sCfxEVRghBBPQlqgzK06yZWZLigqKiT1W9
	SaNVAoSKbK/AQ2cBB8QqWvBKlNkz1JMLCGkJIbTR+SjRU92VFA0LjogLzIDk3MUKlXbJnmPrfg2
	7PS44NeKPpxQ2uaX0r/65iWy4lPUMPAnIgoLwt8IdRlKn8CcAMoXCUqatTPmNwy0wEs7TQjqJK0
	+xOEv8hZdw1yksj/fa0GYDCAjT4agMU1L2v2bBG1jxnQeDOJ3GWP/6p/iawQkAP5vIH575fcARn
	K8v1atpwLfEguQQiLQ9r5Uop4s/cYFVf0tVVvo5+2G8zHQHofRd2x+syoQ==.QL86ZhOsAT4ySx
	4kZ5LE0oqR5rIMA6rLP/1MSnsCxzYo1XXj5tog7nWaBLY9QsSPp7Wy5cBmWp2RRiAlcXlLhgBRL
	SJW7LM82RG9/h7Z/IaQNy5fP+58yjJAL26O/DIVfyaRGO7Qo+z50NGqj3hcI26YZ5Ahe0EwPYEu
	6sM2GkpaxIoxpOl2/JZsMMnzGhDVcg069ltFN7W3ashsf9ff+11kGk60Dl6b4iXT7LAtNd6z/6r
	hEbu5rc4RvhsUnPQWKXdewwP1q3ROhSq9pqsR3GfjN2Q0KX9e93NThLs3WTdaRkM6jyMjkbCRG1
	7NbJkjOHFV7xLHvEnbvqPvGGvqxQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: A732C2255CA74893174760734718EE3B
X-purgate-ID: tlsNG-33051d/1797229519-6FCC34E9-6269ECD9/0/0
X-purgate-type: clean
X-purgate-size: 6315
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

machine_restart() just calls machine_halt(), which uses the legacy SBI=0A=
v0.1 SHUTDOWN call, so every reboot request, including the one after a=0A=
panic ("Reboot in five seconds..."), powers the system off instead of=0A=
rebooting it. Commit 6471badeeec9 ("RISCV/shutdown: Implement=0A=
machine_{halt,restart}()") left SRST support for later.=0A=
=0A=
Probe for the SBI System Reset (SRST) extension in sbi_init() and add=0A=
sbi_system_reset(). Use it in machine_restart() to request a cold=0A=
reboot. If SRST isn't available or the call returns, fall back to=0A=
machine_halt() as before. A failed reset request is logged.=0A=
=0A=
Now that udelay() exists, also honour delay_millisecs before resetting=0A=
or falling back.=0A=
=0A=
As Arm and x86 do, call console_start_sync() first, so that pending=0A=
console output is flushed before the reset. panic() already does this,=0A=
but other callers, such as the 'R' debug key, don't.=0A=
=0A=
A panic after sbi_init() but before preinit_xen_time() gets no delay,=0A=
so it now reboots straight away, and one that happens on every boot=0A=
becomes a reboot loop. With "noreboot", Xen powers off at the panic,=0A=
as before.=0A=
=0A=
Assisted-by: Claude=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>=0A=
Acked-by: Jan Beulich <jbeulich@suse.com>=0A=
---=0A=
Changes in v4:=0A=
- No code changes. Add Baptiste's Reviewed-by and Jan's Acked-by.=0A=
=0A=
Changes in v3:=0A=
- Separate the reset type and reason definitions and drop __func__=0A=
  from the error message (Baptiste).=0A=
=0A=
Changes in v2:=0A=
- Call console_start_sync() first and add comments (Baptiste).=0A=
=0A=
 xen/arch/riscv/include/asm/sbi.h | 13 +++++++++++++=0A=
 xen/arch/riscv/sbi.c             | 21 +++++++++++++++++++++=0A=
 xen/arch/riscv/shutdown.c        | 16 +++++++++++-----=0A=
 3 files changed, 45 insertions(+), 5 deletions(-)=0A=
=0A=
diff --git a/xen/arch/riscv/include/asm/sbi.h b/xen/arch/riscv/include/asm/=
sbi.h=0A=
index 2a245d0b42..5b56c6b072 100644=0A=
--- a/xen/arch/riscv/include/asm/sbi.h=0A=
+++ b/xen/arch/riscv/include/asm/sbi.h=0A=
@@ -29,6 +29,7 @@=0A=
 =0A=
 #define SBI_EXT_BASE                    0x10=0A=
 #define SBI_EXT_RFENCE                  0x52464E43=0A=
+#define SBI_EXT_SRST                    0x53525354=0A=
 #define SBI_EXT_TIME                    0x54494D45=0A=
 =0A=
 /* SBI function IDs for BASE extension */=0A=
@@ -49,6 +50,15 @@=0A=
 #define SBI_EXT_RFENCE_REMOTE_HFENCE_VVMA       0x5=0A=
 #define SBI_EXT_RFENCE_REMOTE_HFENCE_VVMA_ASID  0x6=0A=
 =0A=
+/* SBI function IDs for SRST extension */=0A=
+#define SBI_EXT_SRST_RESET              0x0=0A=
+=0A=
+/* SBI SRST reset types */=0A=
+#define SBI_SRST_RESET_TYPE_COLD_REBOOT 0x1=0A=
+=0A=
+/* SBI SRST reset reasons */=0A=
+#define SBI_SRST_RESET_REASON_NONE      0x0=0A=
+=0A=
 /* SBI function IDs for TIME extension */=0A=
 #define SBI_EXT_TIME_SET_TIMER          0x0=0A=
 =0A=
@@ -84,6 +94,9 @@ void sbi_console_putchar(int ch);=0A=
 =0A=
 void sbi_shutdown(void);=0A=
 =0A=
+/* Returns only if SRST isn't available or the reset failed. */=0A=
+void sbi_system_reset(unsigned int type, unsigned int reason);=0A=
+=0A=
 /*=0A=
  * Check underlying SBI implementation has RFENCE=0A=
  *=0A=
diff --git a/xen/arch/riscv/sbi.c b/xen/arch/riscv/sbi.c=0A=
index 3576e26033..384fe59764 100644=0A=
--- a/xen/arch/riscv/sbi.c=0A=
+++ b/xen/arch/riscv/sbi.c=0A=
@@ -25,6 +25,7 @@=0A=
 #include <asm/time.h>=0A=
 =0A=
 static unsigned long __ro_after_init sbi_spec_version =3D SBI_SPEC_VERSION=
_DEFAULT;=0A=
+static bool __ro_after_init sbi_has_srst;=0A=
 =0A=
 struct sbiret sbi_ecall(unsigned long ext, unsigned long fid,=0A=
                         unsigned long arg0, unsigned long arg1,=0A=
@@ -82,6 +83,20 @@ void sbi_shutdown(void)=0A=
     sbi_ecall(SBI_EXT_0_1_SHUTDOWN, 0, 0, 0, 0, 0, 0, 0);=0A=
 }=0A=
 =0A=
+void sbi_system_reset(unsigned int type, unsigned int reason)=0A=
+{=0A=
+    struct sbiret ret;=0A=
+=0A=
+    if ( !sbi_has_srst )=0A=
+        return;=0A=
+=0A=
+    ret =3D sbi_ecall(SBI_EXT_SRST, SBI_EXT_SRST_RESET, type, reason,=0A=
+                    0, 0, 0, 0);=0A=
+=0A=
+    printk(XENLOG_ERR "SBI system reset failed (type %u, reason %u): %ld\n=
",=0A=
+           type, reason, ret.error);=0A=
+}=0A=
+=0A=
 static unsigned int sbi_major_version(void)=0A=
 {=0A=
     return MASK_EXTR(sbi_spec_version, SBI_SPEC_VERSION_MAJOR_MASK);=0A=
@@ -381,6 +396,12 @@ int __init sbi_init(void)=0A=
             set_xen_timer =3D sbi_set_timer_v02;=0A=
         else=0A=
             set_xen_timer =3D sbi_set_timer_v01;=0A=
+=0A=
+        if ( sbi_probe_extension(SBI_EXT_SRST) > 0 )=0A=
+        {=0A=
+            sbi_has_srst =3D true;=0A=
+            dprintk(XENLOG_INFO, "SBI v0.3 SRST extension detected\n");=0A=
+        }=0A=
     }=0A=
     else=0A=
         panic("Ooops. SBI spec version 0.1 detected. Need to add support")=
;=0A=
diff --git a/xen/arch/riscv/shutdown.c b/xen/arch/riscv/shutdown.c=0A=
index 3513d9af47..7047a0df3e 100644=0A=
--- a/xen/arch/riscv/shutdown.c=0A=
+++ b/xen/arch/riscv/shutdown.c=0A=
@@ -1,4 +1,6 @@=0A=
 /* SPDX-License-Identifier: GPL-2.0-or-later */=0A=
+#include <xen/console.h>=0A=
+#include <xen/delay.h>=0A=
 #include <xen/shutdown.h>=0A=
 =0A=
 #include <asm/sbi.h>=0A=
@@ -17,11 +19,15 @@ void machine_halt(void)=0A=
 =0A=
 void machine_restart(unsigned int delay_millisecs)=0A=
 {=0A=
-    /*=0A=
-     * TODO: mdelay(delay_millisecs)=0A=
-     * TODO: Probe for #SRST support, where sbi_system_reset() has a=0A=
-     *       shutdown/reboot parameter.=0A=
-     */=0A=
+    /* Flush pending console output and make later printk() synchronous. *=
/=0A=
+    console_start_sync();=0A=
 =0A=
+    mdelay(delay_millisecs);=0A=
+=0A=
+    /* OpenSBI halts the other harts itself before resetting the system. *=
/=0A=
+    sbi_system_reset(SBI_SRST_RESET_TYPE_COLD_REBOOT,=0A=
+                     SBI_SRST_RESET_REASON_NONE);=0A=
+=0A=
+    /* Fall back to halting if SRST isn't supported or failed. */=0A=
     machine_halt();=0A=
 }=0A=
-- =0A=
2.53.0=0A=
=0A=

