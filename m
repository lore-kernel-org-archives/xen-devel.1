Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E787606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:46:54 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531747.1714165 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdQzD-0004G5-Uc; Tue, 15 Dec 2026 11:46:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531747.1714165; Tue, 15 Dec 2026 11:46:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdQzD-0004Fy-RE; Tue, 15 Dec 2026 11:46:27 +0000
Received: by outflank-mailman (input) for mailman id 1531747;
 Tue, 15 Dec 2026 11:46:26 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xdQzC-0004Fn-Km
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 11:46:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdQzA-000Q09-EP
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 12:46:24 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b212885-8faa-0a2a0a5109dd-0a2a4508a6cc-36
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 12:46:24 +0100
Received: from [3.110.59.171] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b21288e-f659-0a2a45080019-036e3babdbff-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 12:46:23 +0100
Received: from 40.107.57.99_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id BEFADC0000B0;
 Tue, 15 Dec 2026 11:46:21 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.99])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 583A0C00042A; Tue, 15 Dec 2026 11:46:14 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MA0PR01MB7378.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:38::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 11:46:12 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:46:12 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797335174.361000
X-TM-MAIL-UUID: d3057215-2deb-4d6a-9cf4-0af453308b4f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YTY1EB6xuD7+9vFQxSriFJPOACkZZskVyUuTCs3j68qk9fc2SW2C6g+0D/6cxb3iVBAgQKqm6slHCPbA1rOg3qZZUNi3jIeS84Td+DEA64V37TCCK0lGS6xWTeWDH4y6ocz+le62Ra7ECPjCcDdkxyrcWt9DbW+wpCdbxz6t42UILoJImRjC9ciYbiDHnow4eLLUxSty+kKV8LNPApTGHRABYLNQITxOgiVOJZI4qAeBJYn9lYrIfDD71UoytCiHLkniOXED7xYnsgH0GhkV3URrJGf7sbgt5c+A02TjLtFScAlTlZFp2bSZ8B+lXOXOa/kEFfLC6yRZK182MUKC9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ILpqFmE8iS+7eNEVdhsS9EtrDzS4B2FpOBiNRD14jJs=;
 b=Gr9lp1iuE/CK7+G6xxqwHqTda0ciRymaXYfIEJuaGaHiS1n+ZWsmKyCDVOtXn8enH7wmvLlAW6oc95lE/01m4R+++1exdT5PBQzlq2h9i7H4jUoHGnuiet3TAYd/+vlbiX9IVVuR+N12CzY8kdqtAHu1nEaHd60mcvU4UWURvim8M2sJ/XdsFwNaAjjWxkqKNiU0zM+OSc9+BUw59NFSelVyxJbn292aTkuDZbNRzvBbsEVPZ3werokYvaQYyZ2wFYOvhgrXnIYNIV+3i/P7xzShDR18JGfi+OE9XLBonZzEutOMSVISUTKRe4kjkDzxUwBOjCQR93U6T0QjpEusDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Andrew Cooper <andrew.cooper3@citrix.com>, Xen-devel
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Bertrand
 Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, Jan
 Beulich <jbeulich@suse.com>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH] ARM/domain: Actually wire up
 VCPUOP_register_runstate_phys_area
Thread-Topic: [PATCH] ARM/domain: Actually wire up
 VCPUOP_register_runstate_phys_area
Thread-Index: AQHdjIFlq/QYrtfaIU+Xp0l7HFtAHrdd9e2q
Date: Tue, 15 Dec 2026 11:46:12 +0000
Message-ID:
 <MA0PR01MB921746E6383F2B1FEBAA359CFD5F2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <20261215104504.1494303-1-andrew.cooper3@citrix.com>
In-Reply-To: <20261215104504.1494303-1-andrew.cooper3@citrix.com>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MA0PR01MB7378:EE_
x-ms-office365-filtering-correlation-id: 38f82eb5-eae2-4f23-8b37-08df5aa10499
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|38070700021|261026140227099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|56012099006;
x-microsoft-antispam-message-info:
 vvCyaDin9uHKS6JvXzRjCy6JpLUmQUt6V1aCRHOMVLqwYut7M//uSOTdRDkT1okhdUq68BD9DvKZNRgYUtZC4Fq1VJOM1JJ8lk4sh97qH1gmNnyI8LK+BZboaQ/6h12YVICTZa+LH8k7q40LMUZeJ3Y8NyE7MYoaOmSRkJcaPzNUgj4ydrSjQrODuSdd+PR7+orMehzCFbmLaVSvg3OPp7wGd+EJLO7bTlfAWZUr4OSMf9HCSqfgIQyG3TR8xbzaUd3Pfsg81J2gLaS0lhcVAcyGjA8QZbdC66VicFRr1vFs0KZTYA7bMmqMm+2gTcXKcdK9kzK3lyLZk7vHHPWmnwaQVPVeNph2IMyqc9TxAeGd9v5EdXzbvK8ufQ2RmOryu2e15nCZH5cK5a8CI2B6eedGWCG04xWOrH0qN43C4lfykSG8fs5WIi32UlQdGjJRzz9vWAK0e2Ymng8wzCBq75UrWHQo2BpHcJc75aI7NzKfwL+tgzoAUrEKd91RH2TSTXi8JImJQUfS1RJ5Z9TdqmoWfpW5nCcdT8lOS6f3o4Sw2VeKfD6mQx4ey6B+sduwv8PaRNNKIkmbRrF1nxVDE3MKwNekViAUs5rIcIJkwZGwIFidCGAsv3NQVnvzIns1wZ/9M5rBCWNzrtXJPEWmt/Re0t6aUTTwyZQM/7HgavKCUT/rjOg3mz7AQ9x+DSi8RNB0qRoqLY/OtlH5PJO3Sv/1ODFReg0Yyczus4zI6+E=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(261026140227099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?tYH6lSAg9Ko/t7NWJd1IPQ3Kqluxw92/+8srFK4wF0OPvF7F1YfFEkIuER?=
 =?iso-8859-1?Q?DZnCQ1w8Vp0ApwkpHTO6m+Yu9h2XlttHBKjdp/LaJgOZ/b+QRbJAy18Auv?=
 =?iso-8859-1?Q?KXtsVvRkzTt5FZ6J+oHJiQqiFblqAdYmdpJjmOY5PkBBWCRli1HxGGwFbK?=
 =?iso-8859-1?Q?e6RtZAEIU0HXR8zxrFuvMeN2AvxyMr39CKZ1oEIGtqqqS2UFVyQQRGqH4L?=
 =?iso-8859-1?Q?NgisGTtkQYJRrBvXx0OHZsQQJzVXeq1RCIGZqp3ax3zy9rR7jSbFOebCpT?=
 =?iso-8859-1?Q?glUDRo1RS0ZwfUiX/idortzZP724Wi/c5iz6MwDBQnkTQCTDdPMLCCD/f4?=
 =?iso-8859-1?Q?42Iott6RES8WP5n1gHk1ZpAM9E7WXpGWVo9pABdF8ArUGUPZVW4aLflkQY?=
 =?iso-8859-1?Q?lILh44HpluFxbSHMDhLipTBUqcuvMLFRWDKv3sM/1ogY67pQ6qp5U1Cm+8?=
 =?iso-8859-1?Q?dAmEpn4VzCWMiH6JJmlp8wVVOSM188A8Bt3RjCl/sYcP07DA+IsTNcTAbd?=
 =?iso-8859-1?Q?1xVFKGs3/PxclI7M6mc/51AHQsoRbuVPJR9SfRW8/Rk+LLjBseOW0AkzsY?=
 =?iso-8859-1?Q?dIPTb6BbOp6Wcruy64bUUSNYd9/C/HPho9rc4p5vvBP3n4ufLQQPKOlf9R?=
 =?iso-8859-1?Q?NW88tDjajxkalqsPp186MPTON3Rd8KpQCfE5WimG5Iyw3jxCBILIr7D3ZD?=
 =?iso-8859-1?Q?Z3LDjFwQ8aW3pkxIhUgOXKGTBepZeAyTTO+sYfDxnSAPpXzEdZEg8MNgrC?=
 =?iso-8859-1?Q?Cb1jd820qaHotDG49FKN7PLz7oiQWXUTl8D5PmiRmRPRdhE9ZO4LXJWEdO?=
 =?iso-8859-1?Q?l8EDLKmIYWayRHsRKuGPaTIxTRkgVR56jAAtUFZ77bQgq0PaW093Dm3Xjn?=
 =?iso-8859-1?Q?P/SfwB8eAdEULVVQJFxezxZSv1l8Wb2RPefLAUmIwH1r0LPFAaV4rQzy+X?=
 =?iso-8859-1?Q?snNtlSBc1WE1iIBh+87ZsMn4ZyUkPcoZ4D+dIcx7Xv0LrcLlP0Up5c0HKz?=
 =?iso-8859-1?Q?LeekzsMTxPiECGhnQ8/1KaD3LKZsBPPEySvtZ9Ux6CaJD8hg/41q2JoJjU?=
 =?iso-8859-1?Q?aCuVqccdmaVaaiAAy/mqpLagMnST6rFtwXvx0ICPiHU0d4vECb7f+iFgBc?=
 =?iso-8859-1?Q?e6XNatuYkgyqb24fGQoxJptXBL7+fXVtv4C+3ouIJNIpBFUF0iF//qfRV3?=
 =?iso-8859-1?Q?kJ3Wc4IBFGBwk3fYsQNKwv9DlLKVQxOQrI5WmncW2Mr1I0Vv/dgC3Nh5+V?=
 =?iso-8859-1?Q?NbAuU3gkRoaPwCi6Q3p3JSFGd6W94lNvc9bLPM72VhkJnYl5MSUyicy9W4?=
 =?iso-8859-1?Q?nbpmf9IA00S0RaT+uCRg+z/ua9cXtwkxKqrwqa27+Q+2hdCAotH2vR3EPg?=
 =?iso-8859-1?Q?DiwKJpMRLUnAKAphpB5REuzL2vxQgoQA2b2MoOxwnW7kxSy9Vq0U9CAcGw?=
 =?iso-8859-1?Q?WOAwiSE1UtkqIZ92dieNMNp9uju6YPYqiUoqk7Rt6b8d9HYW3a4dR6uidj?=
 =?iso-8859-1?Q?SWmoCNARRCncXViCFmfWIBmOqtcthoQY0HEZ6IptlsqCcQ+dEQfunky3OX?=
 =?iso-8859-1?Q?lakEi7plXm2gHZeTPio8lr0iGs97fTtGc0rRc2E+uLAS4fAGDE+6G2UNkP?=
 =?iso-8859-1?Q?F//vSdYXDvUytztlcPiTkhMK1htAHH2xzzITSVjZ7Nv6PjIB9GTLf9rBXX?=
 =?iso-8859-1?Q?M7z69G9eHP2a3TGvaaI8Wfucjrj0ObnrfVm1wKWe89ZUR6X14tozGOJAt0?=
 =?iso-8859-1?Q?f/Bz4FLptTeOCmePgeuNDIImDV9P1N8iL2FMpHJ0oQXLFLeDlipfm7k55u?=
 =?iso-8859-1?Q?9rRFfLqVxOESNtJ//1+vw0vhGFti4rDMu7NWmC5vajOe0/At7dtj?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	gBSqkbo8bSgWzX9hnvp8FoFcZaifE0rvsfFemMYcixLmXCSghEx1Uznq/9iawyMS1am3J2rdFzM0otyYlp08+PE+QpRsCks1dQLpLHsdjTAXJdvfTvOu6NLNhzjTH3uPZLduQzXY7JK3h986TpnuP3lbhWHzONcFV7v8UJQdRv+AMnv4K+C69hTEm7JXCigF8CTKgpnhvHFkFTYJur+Rb1AtpGuJv6qhvkdXkyzIAa0CUGhXNOVTPsn16LHOwLauOQALGyYi5LQA78dTpgn75FXwE123xhQCImgyN3QuQcX/7T3pexNhEZU3AtJ3WiDoLWiv5MtR8vAvzoJ+JnM83g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	v2zd9jcz7Y7ogdP1dK6MPf0z+kpf3Dup1Ss6KuNRzSDACplenfjE8heaaxCMS9ns3ApHy74oKIaWvL6WMceFtv1I/xaLM2VN34LNZlpPn67T3D1Vp0l8n4o0o7kNz+1ju0+RpR/I7E75ZEK3xc0LHFixS1mdE4t+mdkjIl3r5k565n+P5KsNe8v+kqtCOS/FdIFBi0QfoepUIjp7Ptpsb34DrlIoOPqY1BHtwHcqGe5LQcANOelMzvH6V5gqrbFDygaBDqIMeASdsBgjejN9obWIKC+D2QQKv+ioB1GoEdlnGX+LgoM1cPqwuXcHnnCZKV2ZmxmcLIHrEr1VNleplIBJUL1rOMntXBYBtTBM0OGBjh/KLet+VKEeQp4RlT0frN3K8nVXtYZLEMvQRe9/p5z6TEW5JuWr48rpJ45jSNZ8w/UKG2O94+zI9pKffIwgSQDp1E8dKOT3YVzUOWEmoDO+mRD8IeZ6BWkaR6a7+xiM+6yq1vSmli3o6J6VsIF0e+5eENAisdP/QCtD/BpOsUnK7L+RzljhlkqMk0SntQ59Dr4cdTYpCObi/YpbpQlPDcz7iyViIhD8sL3KckQPe0OQ1wSWUrxelcF2wViirno=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 38f82eb5-eae2-4f23-8b37-08df5aa10499
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:46:12.3216
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9fZ3K9KX6NHiko+Mmf/QAOTGYSnkaEx0I2V1gyuekNhjjmqZkOwvGEqMqc01z/CYtVcJYxmYNcrg2Irql9QU/P+U1jabz8KXk+WDb70WnYM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0PR01MB7378
X-TM-AS-ERS: 40.107.57.99-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30382.006
X-TMASE-Result: 10--2.399600-7.000000
X-TMASE-MatchedRID: 7ySqCuYCpfitNGTl6wdhopebF50LnN6WfaT2J+CrlW+VoIF9VXUi6NXY
	nKy9ZqbGOm0Ga7oS97tlvSMRVSGiefeHaT3WKjjQquZVB+P8J0a5R4kK4H1ovVIzPHeqXZhDsBH
	GpO1PA4HYeXOEzfM22f/T23Dz7QtaKiMPzmN80hmfll0weGoCUzOhN3RGo1v1JU0nG3tpe+B5Mp
	lrLPgz94TrA6D7i+1G5I7R5VOlgIMKPBDcU81I3eQowj60L/ykkvvs2BO1hho=
X-TMASE-XGENCLOUD: bf49429a-7cee-4a8b-b6bf-39b2e9f4e044-0-0-200-0
X-TM-Addin-Auth: KQIIgXJ8Z9gSaFp1ZtatKzo7FSEcqEIMZwEyuTSwc8VumsBI4q/GLsMJhEp
	UOQaLMpYGE06qMQr0hfm6EUd4pdFdXK+7yWK5hOALkrsR3aL7yP7MsBkL33C/svT4Ovx6tngpNI
	rAtpD1Do91XKclErMO/+oVJoAFIo+GZRW76ddZ1eqZGSQq1u0/bxPnCBT1MjfYrxacYFehP056p
	fX8uIhN46E4hOwWDIqoJqu1TFohdW7nrHvMiu2Fq4vv26bhtv8yk45BmHLXpvmybi43/AFrNRXz
	UBkNkpcVZgOx3ygDZRKtam3/qGy2vBEUxsTzk7tulp4HSLg1WD08aJZ+GQ==.yJZiTbZBCgV8Sv
	xA6HCE6UZtQVovhbUo9GWAqCdjpTMRSHs6z35z2wQRue7wmoOg+5gKqdPqpKpUNc/t7gyaeG+ke
	bZbd7t5oAjgA0pTFNHgSVU7lpkAIEzSf51bsqlvMavQPV5xvQliPhUOAC8Ytxuv4JKZ+o855raM
	l8ZM8Axjsza7P5eMl27OX8Pu33ahIks6dcF7xIGKZMvhdJl8M0fcKPE3q8sFsUrsKeXEN20UBYB
	UMJFigwvZO4wQoswmxZew20CrDSUWfF/t3iJibsu8wDLFqcf0wMRZpUfJ0CQ3280HsgGr/i2JzP
	2QJRzeSlV5mviOQrWzGKZ7ec3gqw==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 78238C062CE8832E9EBF7C45615A8757
X-purgate-ID: tlsNG-c1860d/1797335184-D4B7187B-26D232BA/0/0
X-purgate-type: clean
X-purgate-size: 791
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 10:45, Andrew Cooper wrote:=0A=
> diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c=0A=
[...]=0A=
>          case VCPUOP_register_vcpu_info:=0A=
>          case VCPUOP_register_runstate_memory_area:=0A=
> +        case VCPUOP_register_runstate_phys_area:=0A=
>              return common_vcpu_op(cmd, v, arg);=0A=
=0A=
Should xen/include/public/arch-arm.h list the new op as well? It=0A=
currently names only the first two under HYPERVISOR_vcpu_op.=0A=
=0A=
Tested in QEMU (dom0 and dom0less domU) and on an i.MX 8M Plus (xl=0A=
domUs), with Linux b3b75d4f18c4 plus Teddy's runstate series: no=0A=
BUG(), steal time is updated, and old guests are unaffected.=0A=
=0A=
Tested-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
=0A=
Anandu=0A=

