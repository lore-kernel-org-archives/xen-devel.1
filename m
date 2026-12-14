Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6883A606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:58:07 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1530055.1712804 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6Yq-0001Ss-Cp; Mon, 14 Dec 2026 13:57:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530055.1712804; Mon, 14 Dec 2026 13:57:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6Yq-0001Sl-9r; Mon, 14 Dec 2026 13:57:52 +0000
Received: by outflank-mailman (input) for mailman id 1530055;
 Mon, 14 Dec 2026 13:57:50 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Edwin.Thankachan@electrifex.com>) id 1xd6Yo-0001RJ-LM
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:57:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd6Yn-00DhhM-GF
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:57:49 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b1ff5c9-8faa-0a2a0a5109dd-0a2a4507b1c4-46
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 14:57:49 +0100
Received: from [3.110.59.159] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b1ff5db-b4ea-0a2a45070019-036e3b9f83bf-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 14:57:49 +0100
Received: from 52.101.227.143_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id BA711C001C23;
 Mon, 14 Dec 2026 13:57:46 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.143])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 2C598C00042D; Mon, 14 Dec 2026 13:57:42 +0000 (UTC)
Received: from PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:502::15) by PN7PR01MB977046.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:504::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 13:57:40 +0000
Received: from PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::62a3:daba:4028:455b]) by PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::62a3:daba:4028:455b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:57:40 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797256662.181000
X-TM-MAIL-UUID: 9cd37a86-6b72-4fa0-8e3c-9be26151db60
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x5bMstlEjpuO7K7jsmZWBGopnT3vWD79WjykVJWHsB6YIdtGsputCA4sYlgEAuS+G9CnnuzRPNviPUibGiw9GgO63NpMmlvMI7bE62P9sZ7Sq5t62BUH1c4qrzVIDthf14e2CZAQCQUBhQtf1DXSPuXQ8VftQte9FMsxwNR+Z/EmARva3XFlp89qB6edjvA/JemS8y2nU4TAcgXDKNfs/nDU/ZYt4devOnzE17oZ+fjnP/L55RqK1EmbNYwrCagfkNkn+bNkjxI3taCwuu618/A1jsStIUuuVCiul0VFFHjoHnjUHhLYmj5A3Vo5PFzEbQrYBjVYSHf3WD8/3pF6pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XiJuvOi8SfZpyrUUPpRwFXmP9VFBIZSfmnDmW4T/n+M=;
 b=Tm/G/GO4yCEbfCT0zj4C5pL36sxv00VCN1KJ4g3pfprI7hx+a6r5jbftFAAGItdCbDojeVOumkbRsfTODceXEPlhP3SnalPH3wvt+CdpkjPq3IRjx/OS4CwlhuOmlmA/X0wmQK9niHkDsjVXJJgX4rUJ8jqXRcakSJdblqHidis8Dbmqbe2ykBVNN2wT/3i1+Qqaqfbu+gKy/U9/QI8KSAj/FNWjNemS5XRDqDIBWP5QKyOK+J0uGOXXpMjJemdhavyf2VJCJVwcyU6ZuNrMSHCwjhAh3uGhGNnY+YjzlzMRULp3pqdxJWOTOyEw2ISE7Tj/3u/6y09LVFwDBSMz1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
To: John Ernberg <john.ernberg@actia.se>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, "Volodymyr_Babchuk@epam.com"
	<volodymyr_babchuk@epam.com>
Subject: Re: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmit
Thread-Topic: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmit
Thread-Index: AQHdgvHepBPH+4z8Ck6P1/2DDWGQn7dRqEeAgAr23/o=
Date: Mon, 14 Dec 2026 13:57:40 +0000
Message-ID:
 <PN7PR01MB79105197AE7C516647D790893EEC502@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
References:
 <PN1PPFAD8E819240FB132FD32571E662DE3EC4B2@PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM>
 <200d8734-3d7b-4a5b-84d8-46d21555aa75@actia.se>
In-Reply-To: <200d8734-3d7b-4a5b-84d8-46d21555aa75@actia.se>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN7PR01MB791051:EE_|PN7PR01MB977046:EE_
x-ms-office365-filtering-correlation-id: 05258242-6e5d-47c3-78b6-08df59ea37b1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|8096899003|56012099006|4143699003|261009223027099003|13003099007|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 h6VPJ4WMVlaP1Gwio8AeAC7UnE9lHgnIqqlooiue+Qz5wLWdU54QSMSy9tAZvFghD1GGjqMcuaJUciC81EdSBzssmxV+67jD/WOpBl9h1RnKkuQ7AEQvC0eJ4/J3yv1DXsEctxuiCssxAMYTd3FFEY7TSVpxNhyYspmDCfLteYa8fncilKt+DAckPytEYfWBnZ78DiWJQHZlr3FC4et808EUyNHGmX1gWjhMoEXg/2tcw3rbC6ipixj/mSA/aOwhYxdup2hsRsAOdMRTEdFsnJsDLHyeEjXY6zxABYW/CL68sEWmHOQCtwEoERnpoOU21b4I4aBCuJBHseI6vXcXxRLp1hozHTq6eGuIEU2EsnhRVcUiFQzQ3RW0Xk/eEWSNcnDQWb7wemw74qgaz8RT4YE7Vd76EVokigK7J9rP49svqdu/+c7D1ZM4hZeBKLCO6xaMTZVhOhH4oFAaq2z7ZEHu//gU1k4BmBOdBo3/3xXKk/HRK8ShJRxq+6OpLhdlx+2FBFwrUZzKzt9/lIop/aD+hM2B3dtKdxixxyBGbEB1I20fOgytTyf0G3woAPtmGbPkF8xLWjU9HXr2jtNi+NAWDY8OwdymYpNBbJEQhz6CCTyi/vZxVmNnWsV9aECNbQVQ4ElmJQZFqTq7jPukOi5srNcbNYYqU10mwOVKexE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(8096899003)(56012099006)(4143699003)(261009223027099003)(13003099007)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?fZoJ6mvs1/frQPHBWixBwtAv1mZsXtWnsnWfrhhP2TrXlPkwNY3RsxXoBgeH?=
 =?us-ascii?Q?0h6e9+qZHlaa6SCLbcJVcIFSuAZl8ea5dPdXQC4+JoVtpYl8qPx4B/Zh17j6?=
 =?us-ascii?Q?Rxw5K6O0fRgPDJ/I1d2bFgGeGgQahxqN9HNyjYmw+PIiBcCvE0f+qmkwdaKn?=
 =?us-ascii?Q?Z18BG0rpaMxTwUhQSoMaPHiG1alQnzlKnRbUBCgrNn8y+JR2apCRdkqtJGo9?=
 =?us-ascii?Q?amPvwe4mOmMXrRQdHZQ/Qq8fiHrfy6h+EzlL9vDOLgPygzInWlmZ8fVG+9H4?=
 =?us-ascii?Q?D3tNt2xzrp3nNwQ50BelNa19rklgjvTob+uCwVm5VKHq8w9bmTfn+xHV6pLE?=
 =?us-ascii?Q?YZfgWEWd4QtOoj7pyssoDvymyiygLqEqgoos/YHR9APBuUaVvf+t6xrOBtQt?=
 =?us-ascii?Q?2dRG7Hc9c8EKpQL7aY04f+f7T+Wi0hHpcYB96/VinkeEpEf0xYshA/SeGi/f?=
 =?us-ascii?Q?KkXvMn6FuhgmUpfXYIWnre06zEv7m3MwR8JcKPjsbFrxiI2mPM2uWPHm0p0i?=
 =?us-ascii?Q?eKqIzkTzvMlz+fqeaYD5tmdgtCW3x5ACsWMIxRC9U11hx3UFRmh2b/b/OY9M?=
 =?us-ascii?Q?QKx4KASNiKTmWceuyy4S0OeZu8Y9CgPI95AlbUBY8ggYMeyOxzZm+qbLxaMB?=
 =?us-ascii?Q?QkjrhLRpk/wm+BFRXhVlQooZyBX/spazxZHSaXZnGI57+0saeZi0kySCsSvM?=
 =?us-ascii?Q?FJJFCojl9IR9A34F985vE1X3HM0DPjXJ3dbFH8Aa5oTOmzoM4U8r1TbZIOGa?=
 =?us-ascii?Q?Z+tCIvwDlRrKXZnuO3gEvmDNX7lnrnAAsnbPeaOsTAdb2K0TGOZsuDmi+3D3?=
 =?us-ascii?Q?BjzPi3CnvWXD7Rw1K5zNpb23XEC/yC0rlWZLlK2yj8kWr2Ol6nArYw12J7He?=
 =?us-ascii?Q?Y9wU7XU6HEc3Aa1pI1MM8ogaBVaskpGPM6iI/ANj0y35rMiUXV06D+jTrnx2?=
 =?us-ascii?Q?WuS35HOWWy3OGP3SbaP8DBkGISLEplJiMk2ns2gnd7MOxOQ1Zac1CTp9Cvso?=
 =?us-ascii?Q?3qd6GRMk0u/QPQdCqu6U7nkLdmPOEjfQYIqQl/JC33FPGpXPnKIVNMXRJZZ4?=
 =?us-ascii?Q?Wfz9LTSFBmGoL5vI51PI+a8igANrVvCY6z2y4cWA6NojUqG/m3ruhOep7NX6?=
 =?us-ascii?Q?WInuUlsSZe2Tj0i+Rta394EZKgTmm2j659m9e9tO1fdq9LPcArPlNbpE+gFj?=
 =?us-ascii?Q?GMq3I7EAxzCQfjns753o+VJJrIdNmJGHFX/U8X8OEJWZ3hxBugncvVCa2n7b?=
 =?us-ascii?Q?12ket/Btrp+Y5tvaKIA8oUExcj2TIGT8Sc0+iWHZTUtO9IXskNq+EG/fcvPO?=
 =?us-ascii?Q?kbgY8bmc8el6z4VTV9xr9mlGTnIZ1fjeN10FCzl5tIT40aUScKcDJlYy9VLv?=
 =?us-ascii?Q?0nJx9aUGAmRXIuoz9Rn8sjXo6T5NHZbpPidIJUeBjhbmgpaxVfPcF6YBZFlL?=
 =?us-ascii?Q?1HAisBev3dQYBtWsEiDsA/PGeGVx3jKSY4s95q2VX2Jbb5nwaV/GY/jHtCd2?=
 =?us-ascii?Q?amg5Sfy/wp8pVQ/z8vgxvSn/qS23ZDjKTGMsB8mInF+jT1d7+l9danUlrui0?=
 =?us-ascii?Q?Ss8Q7zbdLwohTCsZgESofuSQN5ELw4td1e7rVDoYsp8Ytpxm3harB8IvqlYI?=
 =?us-ascii?Q?yPf+hAO8JQ+bAIuEnIZ8QgZmiefc/BQV/3u4mZ4d5uGWEhl0Hxm9V/s7AMVH?=
 =?us-ascii?Q?SglG0mbvEhw7tyoZFnHZsPq3lHSDb/rtXITw71gPa9KebnIAs4mI8bPN2IAe?=
 =?us-ascii?Q?T5h6BL4Xk1y9q307bDuyY4gZUz8RqT+rNpb5uy6O6+y364k/e5Pq?=
Content-Type: multipart/alternative;
	boundary="_000_PN7PR01MB79105197AE7C516647D790893EEC502PN7PR01MB791051_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	jHrDOD1UrKWo0kOfYIKmVV9VnLzZxHAg6M37xzeZYCA34NtO3ZB+WGFalGX0rzh2UIgzTdJjSVz/zLCu69GzAsGW7QRGxGTw8SI5Kuk3soo+LFtoQchK6XQweNpKp7DVqRO/fm6cZuTXab5qmJv4za/9gXEovWy38MlpphmOhPAV7Va4Ld+47Eoy5g4hFZjHhQKgj+eGO85qqau1XGjMS59Y4L9fyRfLQlBN0vHC9x4MYIZ8HJS5VoVMneyHUdI0kwU3wQ0P66x1mRNMzagM8GOPgSNyh5kYcrWf3EwGjYC0fEi/evoZeV527/MhSjmmWAi3h8UtcUBe833paTBiSg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Xzh7QU+VE5TlKUmIwN8OYlQ0Pc83QnfsK6MtI8g7bHzdeo2PL381fF1PttkyauQteUHLLaLLFj3Kfkm5kiFDo1eydxI1JWf/hgyIBHjqupy8crW/dM+iJAgk3UyxUPnNacsQbhzFCb80Oy05Iw8PcX6obznhBaKLkHrbeUpgeY87FyA2NStWfqHPxlklX9pkDNQ29EaTLdQpXSKuojrG43VQ1bIKAMJ4w6TOhV9/dswi3R/ZdjjB6ND2D8qCnQRf45IcYld7gu8qy0/doeVnZ7AndUG5tc2ysmVfpgptpcgzyeX0UkuA9PR1znxXpPAsFr8/sxLfgCE/hpyoNSGaU02sS2qpOKLv/Q9p4Z0N4h2PhMKoHMnZysA/TMiavjfYx7kc7vhCgcSaqQrkEoCthR7hzxE6e+eAJbmfGX42ijCAtly2/fhJYaW3CUZbWzFTDbSGfyXR/m/EXkuM2s+xZRkFnTt4AnIaoOlpV0CC64G6bZleDcMrAq+j3GBaOAS9VPTLbVV31w7a5KgF3YTX7qgtAyocC9XT9OkbBL1i42hpMnjcNytzSz0ZTndSLnHGTQu7UNN6gWTGNsjzFY3jeMPYmkthU/xmDpfZs+h3+Uo=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 05258242-6e5d-47c3-78b6-08df59ea37b1
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 13:57:40.1016
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: l3kQaXKvhi8XEjGKua6qV6/dKtpaf+b2gU6tgSlL714ZcLWeuf/eUlP8rrx/nc5MByHBIaoEiHsTVBTJ0JEp7nLmSaPuq7XvKpPSor4qgNc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN7PR01MB977046
X-TM-AS-ERS: 52.101.227.143-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30380.005
X-TMASE-Result: 10--33.476000-7.000000
X-TMASE-MatchedRID: oCj5caaCQyn+nt1v6Hl2KJ0UyaWO1QCnu86I0octj5IW3Ufu9XSzcSIe
	gevydcQ31WnuGlPkgleG+OJbHrs5DrIWXMPdzMaIiu6u4shZ+fFwmiXfobatoOJuyIv820NCZo1
	NtJkQCWI/81QIL0Fj7eIIoRYumX2/AGZnlVkeiev0k0bHb1p9aDrXh1RlDGfgyBFcP7Tck4RhXN
	g2WciqrqP9r25WA3awWlU7HdqZqd6GG4DiNxDA8O2Lo+MDYwP264sq6ekYKa3f+usHd44h+K/sz
	oJrUd8r6XFkdlUCIyD4/oytsN2LVXSlFDDBiWgxi2jNQHuhUFfmljAKHMq/CaRu78+FtOOxVwl7
	NZX+kmz+e23e355lsieOUpqlkdBbAZWfo7AQiXWpSoJx15avkdZEjr6xrP/hog2BwTM0j2NZY4C
	iEEGppeTK0ykvOL9CUvoGgnl6RSPfAiKsQB+OJtFwf6moh27dvxkGqqKUD5RlVyPq39qKgh0whf
	CLzuZV0d8wVypPKQKUrG1oBGYwm5Gzr/iMmCNwWZxYhPYYrMnWfN4Q+Eg7Qm9dF9aLjMz7WDJu+
	XreobI31LGWoESXDLRchDoUW0Yq8GjCF7GkJjARLjqoJJt/9XwuCMDi78rn0FSNJl5my8S4hQkw
	8hg8feI1IZ9tGthuBUyCnkBfDeAo9FEPVb4DMjudE/QO+BwrthRFAcCnfMqUTGVAhB5EbQ==
X-TMASE-XGENCLOUD: 9a57079c-503b-4620-9e87-d2bce8c21daf-0-0-200-0
X-TM-Addin-Auth: uuN5h2+fSmWNRyf1RgvTTzV3A/ToDqfLM3jDDkh+7W7V6o4pYjUCKLkoJfU
	U3n4gEiO2WylaQRCTPrf3mGyp1Zudz27tbZow+ph9vF59clhVkIonCmSdY5F4yEeu6XZqfNBNQX
	wbjuBxNu+oQg3JhKaG7k7KyHiIoQ07260rB3SEMquvoBJdEF0BDftooBERAKY0ChW4oLPez9rnZ
	qg0mCrM29kp8y3mOCKT+C0f5Xf5wxrEXcWAy2OZ7gxLC3iyL9mRWDPGrdh3Ib1ZauRWJ5snTeFI
	qB74sRq2DF0Ajq8fh8OcgpDh7Kag1MrucRNKENCACkMVo8G20qbj4e7dNsxCXsPIF+8Xj5wQEYX
	7rZM=.pHOoMVMgRiSPEcu61h+GztYfVr8EFkiXGKnHcKVL+0VultAzU0zdE68aU9bFf5AZIOd7w
	JzpSJtAni3rre8E7DfPMhviKPLs8yDfUWC1XVxMV2e/cxVXHX92eEzmWstBGnqGoAT11dl3JEnw
	UfwXCa5AJfuTZso9rPYC2A9O4FUlJYEUOYrE1Z596L3Zsj03uVd69P1fMj6DKb6JJqj60p9RkJc
	VLpkDusHPlWxOfda3vge5SKlZLi8JDkzBC//qihISqNlKN0WpGtPRwCZTq7bRpk0wyNHKncE+fz
	KmcvTY+laR1Guyuzr6ZK7sgZZIiO3Ih5abk+hihryRbT/YBA==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: A5E2F21B92ED4B44AF24670B926CC100
X-purgate-ID: tlsNG-ef75cf/1797256669-36AD8AE4-DF58F759/0/0
X-purgate-type: clean
X-purgate-size: 8240
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_PN7PR01MB79105197AE7C516647D790893EEC502PN7PR01MB791051_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi Stefano,
John's Reviewed-by and Tested-by are in now. Could you ack and commit this =
when you get a chance?


Best Regards,

Edwin Thankachan
Embedded Software Engineer

Electrifex Technologies Pvt. Ltd.,

Email: edwin.thankachan@electrifex.com
Web: http://www.electrifex.com

________________________________
From: John Ernberg <john.ernberg@actia.se>
Sent: 07 December 2026 19:57
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>; xen-devel@lists.xen=
project.org <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>; Julien Grall <julien@xen.o=
rg>; Bertrand Marquis <bertrand.marquis@arm.com>; Michal Orzel <michal.orze=
l@amd.com>; Volodymyr_Babchuk@epam.com <volodymyr_babchuk@epam.com>
Subject: Re: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmi=
t

[You don't often get email from john.ernberg@actia.se. Learn why this is im=
portant at https://aka.ms/LearnAboutSenderIdentification ]

Hi Edwin,

On 03/12/2026 07:45, Edwin Thankachan wrote:
> The driver handles the TX interrupt but never calls
> serial_async_transmit(), so every console character is written
> synchronously. serial_puts() holds the port's tx_lock with interrupts
> disabled meanwhile. Each console line therefore keeps a CPU spinning
> with interrupts off until it has been transmitted, which takes about
> 5 ms for a 60-character line at 115200 baud.
>
> Call serial_async_transmit() once the interrupt is set up, as ns16550
> does, so printk() only queues characters and the TX interrupt drains
> the buffer.
>
> This requires ->tx_ready() to return the number of characters the port
> can accept, as the serial core expects. It returns the raw UARTSTAT_TC
> bit instead, which serial_tx_interrupt() would take as a count of
> 4194304 characters. Return 1 when TDRE is set, which is also what
> ->putc() waits for.
>
> Fixes: 44e17aa60d47 ("xen/arm: Add i.MX lpuart driver")
> Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>
Looks correct to me, and works well on our imx8qxp boards.

Reviewed-by: John Ernberg <john.ernberg@actia.se>
Tested-by: John Ernberg <john.ernberg@actia.se> # imx8qxp

Thanks! // John Ernberg

--_000_PN7PR01MB79105197AE7C516647D790893EEC502PN7PR01MB791051_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
white-space: pre-wrap; margin-top: 0.1em; margin-bottom: 0.2em; font-family=
: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-=
serif; font-size: 11pt; color: rgb(0, 0, 0);">
Hi Stefano,</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
white-space: pre-wrap; margin-top: 0.1em; margin-bottom: 0.2em; font-family=
: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-=
serif; font-size: 11pt; color: rgb(0, 0, 0);">
John's Reviewed-by and Tested-by are in now. Could you ack and commit this =
when you get a chance?</div>
<div id=3D"Signature" data-signature-name=3D"replies">
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<p style=3D"margin-top: 0px; margin-bottom: 0px;"><span style=3D"font-famil=
y: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans=
-serif; font-size: 10pt; color: rgb(0, 0, 0);">Best Regards,</span></p>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 10pt; color: rgb(0, 0, 0);">
Edwin Thankachan</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 10pt; color: rgb(0, 0, 0);">
Embedded Software Engineer</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 10pt; color: rgb(0, 0, 0);">
Electrifex Technologies Pvt. Ltd.,</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 10pt; color: rgb(0, 0, 0);">
Email: edwin.thankachan@electrifex.com</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 10pt; color: rgb(0, 0, 0);">
Web: <a href=3D"http://www.electrifex.com" id=3D"OWA4227827f-ad7e-be55-9afb=
-cc83947446dc" class=3D"OWAAutoLink">
http://www.electrifex.com</a></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> John Ernberg &lt;john=
.ernberg@actia.se&gt;<br>
<b>Sent:</b> 07 December 2026 19:57<br>
<b>To:</b> Edwin Thankachan &lt;Edwin.Thankachan@electrifex.com&gt;; xen-de=
vel@lists.xenproject.org &lt;xen-devel@lists.xenproject.org&gt;<br>
<b>Cc:</b> Stefano Stabellini &lt;sstabellini@kernel.org&gt;; Julien Grall =
&lt;julien@xen.org&gt;; Bertrand Marquis &lt;bertrand.marquis@arm.com&gt;; =
Michal Orzel &lt;michal.orzel@amd.com&gt;; Volodymyr_Babchuk@epam.com &lt;v=
olodymyr_babchuk@epam.com&gt;<br>
<b>Subject:</b> Re: [PATCH] drivers/char: imx-lpuart: use interrupt-driven =
transmit</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">[You don't often get email from john.ernberg@actia=
.se. Learn why this is important at
<a href=3D"https://aka.ms/LearnAboutSenderIdentification">https://aka.ms/Le=
arnAboutSenderIdentification</a> ]<br>
<br>
Hi Edwin,<br>
<br>
On 03/12/2026 07:45, Edwin Thankachan wrote:<br>
&gt; The driver handles the TX interrupt but never calls<br>
&gt; serial_async_transmit(), so every console character is written<br>
&gt; synchronously. serial_puts() holds the port's tx_lock with interrupts<=
br>
&gt; disabled meanwhile. Each console line therefore keeps a CPU spinning<b=
r>
&gt; with interrupts off until it has been transmitted, which takes about<b=
r>
&gt; 5 ms for a 60-character line at 115200 baud.<br>
&gt;<br>
&gt; Call serial_async_transmit() once the interrupt is set up, as ns16550<=
br>
&gt; does, so printk() only queues characters and the TX interrupt drains<b=
r>
&gt; the buffer.<br>
&gt;<br>
&gt; This requires -&gt;tx_ready() to return the number of characters the p=
ort<br>
&gt; can accept, as the serial core expects. It returns the raw UARTSTAT_TC=
<br>
&gt; bit instead, which serial_tx_interrupt() would take as a count of<br>
&gt; 4194304 characters. Return 1 when TDRE is set, which is also what<br>
&gt; -&gt;putc() waits for.<br>
&gt;<br>
&gt; Fixes: 44e17aa60d47 (&quot;xen/arm: Add i.MX lpuart driver&quot;)<br>
&gt; Signed-off-by: Edwin Thankachan &lt;edwin.thankachan@electrifex.com&gt=
;<br>
Looks correct to me, and works well on our imx8qxp boards.<br>
<br>
Reviewed-by: John Ernberg &lt;john.ernberg@actia.se&gt;<br>
Tested-by: John Ernberg &lt;john.ernberg@actia.se&gt; # imx8qxp<br>
<br>
Thanks! // John Ernberg<br>
</div>
</span></font></div>
</body>
</html>

--_000_PN7PR01MB79105197AE7C516647D790893EEC502PN7PR01MB791051_--


