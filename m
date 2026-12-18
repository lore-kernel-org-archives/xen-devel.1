Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D0C606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:51:15 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1539357.1717753 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeQrf-0005VE-BA; Fri, 18 Dec 2026 05:50:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539357.1717753; Fri, 18 Dec 2026 05:50:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeQrf-0005V3-6J; Fri, 18 Dec 2026 05:50:47 +0000
Received: by outflank-mailman (input) for mailman id 1539357;
 Fri, 18 Dec 2026 05:50:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xeQrd-0005Ux-NR
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 05:50:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeQrd-009ixB-4F
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 06:50:45 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b24c9a9-2eae-0a2a0a5409dd-0a2a4502815a-10
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 06:50:44 +0100
Received: from [3.110.59.173] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b24c9b3-4900-0a2a45020019-036e3badb3af-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 06:50:44 +0100
Received: from 52.101.227.116_.trendmicro.com (unknown [172.26.63.112])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 5FF27C000D2A;
 Fri, 18 Dec 2026 05:50:42 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.116])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 90A58C000428; Fri, 18 Dec 2026 05:50:26 +0000 (UTC)
Received: from PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:11d::14)
 by PN0PR01MB10053.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:1ec::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 05:50:24 +0000
Received: from PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::53a8:2a3f:e2f0:15a4]) by PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::53a8:2a3f:e2f0:15a4%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 05:50:23 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797573026.592000
X-TM-MAIL-UUID: b14eb451-5e40-4bb0-9522-50926d1a5756
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mwOq6y/BclmfwyatKwwf28acvcyOAFVSBYkc4/e+kz15w1a5xpVdoaAHyvnONeH/ssjk2D2zfW2nIt4mrcnzwFybL8fCjB/mBlOFMoFzAPMVZwEcdqi3KpsNfB3MYuklGdghSY3odbYAVdDQM6kFA8/9yIvJuxHvIoJh51QSo6dcMKOpTHHcaMC6PDZrQruxmgsRmzi5Oll/UJVxXlVFfVMvjaNlnFLL3zWNE6ejq5ZcpOSrCzL5y0x7ZFPzIr2p0Y/Tsag3IM5M07FSL8h8mfF8GN9877P4XXvXuJSQlZV3hDmc3iuo+kV6yK+tzfoWLkkYBc3GYCGFsw8nXuNWjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eCUZLG9ZmYWGR4gf9BwGiouyHBa/ALpdC/afTd9VWQo=;
 b=FP+Tp7D55B714BkgY2Nm5dXbps0tbG/dFuA4pWxbO/pKgmcd5/nz30EUlmtrS8FaiU0HGFGXb5JCQtyfXH4JxEVFv9TvTIu0ZP/zGMg4CwpFbehbXJnA5zfnvyhCtWRLMkEnebA2cSQ4AJsfTrvOHaEqzAkgg9H6FBcHkIrcPP5RaZ2Mb2wuvQtwOC1eWcRuCi8/1pDjkJri7pTqFIpG/SeFV4d891lLm54aYLr1C4vZCChhswvZ6CAa3MMPKWN9lhxPNuTZv8to0tAZv3wuWeME86fDHA5k6n+ExVvu1CBFaeRkkxLYtrQz78u1JA+R4EabJnW8vgS7pFAbt9fFDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "Orzel,
 Michal" <michal.orzel@amd.com>, Volodymyr Babchuk
	<volodymyr_babchuk@epam.com>, Wig Cheng <onlywig@gmail.com>, Edwin Thankachan
	<Edwin.Thankachan@electrifex.com>
Subject: [PATCH] drivers/char: imx-uart: use interrupt-driven transmit
Thread-Topic: [PATCH] drivers/char: imx-uart: use interrupt-driven transmit
Thread-Index: AQHdjrAgNoVm0tJRUEqRA44mDjM9PQ==
Date: Fri, 18 Dec 2026 05:50:23 +0000
Message-ID:
 <PN0PR01MB9221AF3861CCF77DCB6ED21CFD5C2@PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN0PR01MB9221:EE_|PN0PR01MB10053:EE_
x-ms-office365-filtering-correlation-id: e3bfab90-9120-42a2-d01e-08df5ccacf2c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|261009223027099003|38070700021|18002099003|261028144727099003|261022075727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 SXlfOAB06D5UOe0+B+V9zBAcr04DCcbqOVyldvBEmGXFiw9x/3Tdh/2MgAF25mEb0UsdqyUAcXRGyMIEqFRhNCA6x5i8wUH8TVGel76JU0xfmgNVvRSR50Xig61LEc4k0aO9wFRgjzXL1vopctUavU5BJVE/s2S5dlccpJ7yUMASMunkEX1SIcDsT6eN1n9s+vWS6OJxLZgaxUjE1H6UwKFe5R5VWbLk+QPkqb2tILs3pTl3wQdefw9u/4ta6Xfi1O0oZCgTWWtBg3mGcHA6g+/gXv5Zqrijk9AzPh0puEKQk3XZX4ISTmoe5Sd5J6q01df75l5S4vWwp9TccrChzSKOzHwINiFV0ABPmBrKOk28EA8AERJEuDZ2xib5rlpzFgZSXFDPjCEf0FajrW3O7mVVGmZ96sxlUg0a2QbdKbttBa83qnT3dQUx5US4DH95haU0AdNpkiGYG+VXD8S125kUsMuoWXy+Bo2hUn2FFYBsR9GWaTV7zFf4RVt3XBaK2x9ub3Q3LdHgMvB2gecMhvU4Ln3GLtDxInlTueKwXSL2nBIZURxjsS716C4KKrJ2VTI90+xQF4bvUWa8QOMBC/e/dsmpd7jzTDQX5bPGqbGwqaZ1xyV/4PvGqhwGiSu2879TT70jLh71E6k+wFcCnhKE0b9GBZcW0j/C0P7nsjvsm5hZQ4faGa4g04rYF2z/dXcWpittL03/OA5YcUd8m7w5pts6/05xcqni+tMnJgw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(261009223027099003)(38070700021)(18002099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?CsL9D0Zehybqo2ghNSqzdtBIXd7gsyWatYPEfCxomOa1Ht54bKpBjZN9Ns?=
 =?iso-8859-1?Q?5GuHP1TNh3BgobZU8d3gcAyw09lvh7ryeEZxBNBZHjXzoQfMKC4QDY2DKo?=
 =?iso-8859-1?Q?jmIZ/vDW7djH2wWU4vcNIGh0q0ukIXWhzvtzOKwi2YDdPjA9nLKpXhV881?=
 =?iso-8859-1?Q?FfXWYm9SZyyelY+0gERxGosgv50c7/SERlYq3uO/y9z+X+onA7yYEDSZ1R?=
 =?iso-8859-1?Q?rr5HY6xYVXVP5DifoZD/lOArk22VLHUdD7Bp2kPxoVFsv317gsIdr7AXqk?=
 =?iso-8859-1?Q?jbpiegc5rkzmzJndcK3xeQU2eTUQI/YZwHE8505TVCfnoclL6BiVMScUba?=
 =?iso-8859-1?Q?tcTV0Zz/ExvtEJtGQX5fVdrop74mW25ldsi6RT4yo/CPksqP/Q9z7bIBQV?=
 =?iso-8859-1?Q?MzP+LV3fhqDaFY01joDBLMh1UddYU9qZHhY1tQLMq5+cQjbqOs6NeFIe8i?=
 =?iso-8859-1?Q?kmmEEZdGy0LPXtRQWpU+N7YnCBBdmnrb/yUiQT1OSwtIX5A7xjPG6HfjWN?=
 =?iso-8859-1?Q?N5XznjDhqQay+4XTsYTdHlzzHdKzK1BJti4amSUKfm2fiVj0UOllwvsusa?=
 =?iso-8859-1?Q?hm6g+ZMIufRSqZfWVuNd6Kc67c5OrPitBfq5NcE/ugy3iEMJ/QS61Pga7f?=
 =?iso-8859-1?Q?9LTYJEXSEqJbkId9jL4/ytQ7mPUEKBwCH7fdQAu9tT8eIqu+21SMeqD/Gu?=
 =?iso-8859-1?Q?VnGSkjrMxEWVZlPIfXJU9wcXTmoiiKJobStp+4U5vsm2mVQGmOQStqQzrD?=
 =?iso-8859-1?Q?fP5Pg/uN6rP8VlrxmyHQErS4KhZgPvC0e0AYrYPc+ann0Luj07HvrzA/aD?=
 =?iso-8859-1?Q?WhQe7WF9J1bW63te/nrv+qp4W/P/eViZgCysj2yyWrgDEUP+y6IGbiOSYA?=
 =?iso-8859-1?Q?nAxSWds5avvkp+Jc01vFO8XKecCTngaazMR90h0/A0bHxfxwizzN/ulW4C?=
 =?iso-8859-1?Q?Gzdq6eO/sWdKy0+NNQL68Y/vgJp6zXwLV+656ycsI3r5QyGy/diAIGNW+g?=
 =?iso-8859-1?Q?bwaiMIykgpwlyzeBzgl1fc0+s9QX+r4L0QBDI7twLiIOi6l6ibfVXnYfz/?=
 =?iso-8859-1?Q?CcDcVeTSslLvCvFvTdZeUYXB6525C6U9pHSJLlGxjD06fvqLzmkYtba9Ad?=
 =?iso-8859-1?Q?+ZIg4HMC8K0DZsWA7yzct7P9E9u5tQV8ENrgDnA9ghjE9tVG/CeT6zoYuB?=
 =?iso-8859-1?Q?qsCPXh70FrxmpVf8GyZTaNTUmSTXAvpD2RdHTNiP5tMao9n5Ndi3ECQgZl?=
 =?iso-8859-1?Q?O38V2y1BxVu5l9TkbLUjbZM45rYMPdGqqYyLT3pBUt+I5GkqkQM7WHX1WL?=
 =?iso-8859-1?Q?oXkAjBErtgGOa5ZbOeTDSZiL/ucw7mZjtowh+bBQGdwAM5wwWQI2vHTlCd?=
 =?iso-8859-1?Q?HHR2CE6BFsVZfRK3CoXTqwC9QHAi0FD9alpU8l5huaUEfBtuBYuMxGMtM6?=
 =?iso-8859-1?Q?Xr8O5bikp9XhGvnjSdcpzl7La/HTORauSS24lCZcPOxDrfzQwrbqRFpRaW?=
 =?iso-8859-1?Q?KYjb2i/RXalMOV9riZNER6X8y/cQ7OSpN44YUa8N/rTshoQXvjHsyXMz/t?=
 =?iso-8859-1?Q?7Nfd1LG6uHw6FLSXWtlv99stecdF3pOlY31686A44yq4FIYUTUiXqgWFV1?=
 =?iso-8859-1?Q?N4L2YGrMiv6mAiKDBn61UlQIQ9r0BlAD4jIcF846Af1KUqWpKI2SrvLqft?=
 =?iso-8859-1?Q?5RkDfia6BMv1btsNre47BCftjltNxtA4h3PK/WzaL9KIi23dWsjVJK/OhO?=
 =?iso-8859-1?Q?/vFbxxP7UkpC1kMCJrXL2T3JCEkkRCcUsSdH+/9R7Vo3cWA6YJx+ykEwYe?=
 =?iso-8859-1?Q?mf4OWwxd/XpsYYOTaho54Q4KnhKdC4ud5Dssn/X0zlQqBPdIT+A0?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Nx8njwnFWFYfzIlRhkDSD99thKrn/v58tHezm7w3izwJoyS5GEq9QJp89JVKZbEMLQmAviWgOncaxMPk8IEe/GqtPOdG8bJamlNYOMiEqruPiCclauvwjdaSxPjJM6zNMUOaszP50PJSFywBlTZPIpkjL4Awb7yC3kEzSPI9+K40fojyYzKrTX09/HjjvUJ85NeaaJ8plvplVI3bGo+eRzCZJhFFa+42RC03iTKJpuerCW2rjU2a/K1jGTtQxHs9FugwvBO7Wbql6bwaQjOwWk10VVu/6KX5klhyW2sJRNfmdXfpbLy56fZx7uei3l9QltrL5wmQV5tUS5jICDcCPA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	AYQT9kaTxqf9TXkJ2raNnhPpMDBPFqbTGWt3aStPPgb1/+cTKAvEdOD1rD23D/7NNo98m29wWRx5dFBobEF/EVToJsek2KA0vUiHYfilFodRRLuNzy2cjci79oAdLM3KNeAKx6kLTyZjnkqJwz7IV+b5fIQqw9UrSJ+C0ehL47tjIQ35+dCfPp0DAy97fFMwoR6ubnQ5oa9EFijc7QAgE2RNRYPtDFH86rEvmbD0rI+6tfdPvCW8aXyTSnN0NXqPVPBwROKTMM5l+o6JVKR6203/GmI/BMRstKJSPcZFBXKjjF6PrIlZzDWNiJcKzZiREmLZg3+UZV+3mGb7nE1JAEaXqX74qBraLaTtRU3xW8FTAyIT5Yxy1Ip//h0Iq+pTrZASFBVRlC83h5andwCYEIJKe/8014ED+eKSq6tZDDmRHOBTkFCrrKx1H2OtE3LZC3ucRNq+WCBnbKHgM/XjbPIHLG1hOD4pfpbsP20XzeDGpkziym4KPZCcKmrDDBRqlWxG9OE3mwnMH83xViE6j4boFlLnIjsnR/Vj8V3s4EHzXM1jlcZ/RX3+XdnCIjFpE1jK0HrbYpuf0yJdDfI1aplCW4L/UbLcFbdCQ6puO/8=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: e3bfab90-9120-42a2-d01e-08df5ccacf2c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 05:50:23.8235
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QCu/faa1sVOYoi4LPQPthukWK5hDnVFHTXTg2VUTX63Bh2a5Q/VHG6ejeKm2LVehEyckLchqlnX4BsSnRlUipWpuitZZoczPU+ilFkAiIww=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN0PR01MB10053
X-TM-AS-ERS: 52.101.227.116-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30388.004
X-TMASE-Result: 10--5.577200-7.000000
X-TMASE-MatchedRID: ZGKL3ISZtlmGBWthZONSJT5pPCmP5RQtEktOOyJr/gf+QhABknJfPf51
	RyJq5giZZQf4ipzVh8gQlMxB+ZKgGpg0DcUpMHJuqa5qbRSFSo4nfL6KqKSjb9eWNuSKsH9jmHG
	6ZwCU/eaxoVPPEKHuio67zjk2i4+idXYpcDl2V52mPpX7HISirlIzqo1F8yQSayFQNyBnwgugxA
	0GvroilH8aPsMAwRmaSldd4cHL7vY0LNCiK/JLm6SYFFz3IpxkyfjF8MS6pxUKfRG6d6HFrK+eC
	SMeOiOkQF65QdqOJ5iN4P4XksxlVznxJqun3snz5niL7fqNiFsh4WWPHpPFyv6ysYRxAEWz1sx2
	GooVUw6YF42Zsza1inwNRKqY5XZTftwZ3X11IV0=
X-TMASE-XGENCLOUD: 6fcab24d-9c9d-47cc-8591-990f69dfa380-0-0-200-0
X-TM-Addin-Auth: uzzXrag43V2YySID1/JSQ4BYENx9zHQ0qKdO7bJn/sAtRmdmEsyzLa+68sr
	LiAaaWYlanBjgaTll9Ur5n1RvQi5SquyHMF4qzBnz7vdKwvE9Mn19NWU/R+ZpoUeYbjPME/BrLw
	OOuZL32E7X630UUTG98C22beFAVvBv9ZEmmmH916B1cjv4AoWqmvVOj1LVAieA5iHEwPKFAsUac
	lNOwph0E1nBjwnf0WM1oyQVW6oZtfT4YJVnJGr+neJhY5h/Eo5pLxQIyatmeTNWZc36Te4cDOHd
	N/KV/hIh2169HfXY2DK/GjFBU8z2LrVI4fCiR3CvdJFmzK6keAV7g/+FZQ==.s25AqSMN7ggRta
	wRKBB2D6xjqtqb+T/oB5mW3tC0RsRmECCfugyFrcSKNB3IPGhcQ02nstL+Ao3CeRrKhVlhfR8Oh
	ra+6juoPwJX2JacQCj518iqK10bMilvFKHKfSFP3jElLkdD8TJ8IoiScdx+lKgDCZZiNlrwilac
	PUWI3ejbPQDUczJVmL1R1ANDGljuFahyBgRV9DSY3h4GglGYUyCUGutuu14uyaHoK0XTZcPBE4a
	z7NeVEnEsnJVrGB1FWpgAyDbWJqvktEdRZORMiqlSv6uUQcxmsAPUCNOxiO3mZtmekkvlofz6Yz
	uCURqkr3Kl7k/O1X1YYrvVTyqF+A==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: E2241DEF3D394EAC8F8ACAF46DA142EF
X-purgate-ID: tlsNG-720697/1797573044-F9B286C6-7A4065A4/0/0
X-purgate-type: clean
X-purgate-size: 1935
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver handles the TX interrupt (start_tx/stop_tx and the TRDY check=0A=
in imx_uart_interrupt()) but never calls serial_async_transmit(), so the=0A=
console is always written synchronously.  For every character,=0A=
serial_puts() waits for room in the TX FIFO with the port's tx_lock held=0A=
and interrupts disabled.  At 115200 baud a 66-character line keeps the=0A=
CPU busy this way for about 6 ms, and dom0 console writes wait just as=0A=
long.=0A=
=0A=
Call serial_async_transmit() once the interrupt is set up, as was done=0A=
for imx-lpuart in commit e1b61f9f54f7 ("drivers/char: imx-lpuart: use=0A=
interrupt-driven transmit").  ->tx_ready() already returns 0 or 1, so=0A=
no other change is needed.=0A=
=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Tested on an Adlink LEC-IMX8MP (i.MX8M Plus) board with staging=0A=
bc0508cfb9; the patch applies unchanged to current staging.  Writing=0A=
66-character lines from dom0 to /dev/hvc0 took about 6.05 ms per line=0A=
before and 0.15 ms after (0.12 ms of that is the shell loop itself,=0A=
measured against /dev/null).  All lines arrived intact, and debug keys=0A=
and console switching work as before.=0A=
=0A=
 xen/drivers/char/imx-uart.c | 2 ++=0A=
 1 file changed, 2 insertions(+)=0A=
=0A=
diff --git a/xen/drivers/char/imx-uart.c b/xen/drivers/char/imx-uart.c=0A=
index 2dc531a84e..ff1912c640 100644=0A=
--- a/xen/drivers/char/imx-uart.c=0A=
+++ b/xen/drivers/char/imx-uart.c=0A=
@@ -86,6 +86,8 @@ static void __init imx_uart_init_postirq(struct serial_po=
rt *port)=0A=
     ucr1 =3D imx_uart_read(uart, UCR1);=0A=
     ucr1 |=3D UCR1_RRDYEN;=0A=
     imx_uart_write(uart, UCR1, ucr1);=0A=
+=0A=
+    serial_async_transmit(port);=0A=
 }=0A=
 =0A=
 static int imx_uart_tx_ready(struct serial_port *port)=0A=
=0A=
base-commit: abfac67ceddcd55ea2c6080e40fbdc77941f4fae=0A=
-- =0A=
2.53.0=0A=

