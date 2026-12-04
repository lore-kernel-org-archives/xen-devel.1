Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007D3606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:03:46 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1513579.1705149 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJa0-00032L-N5; Fri, 04 Dec 2026 03:03:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513579.1705149; Fri, 04 Dec 2026 03:03:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJa0-00032E-KG; Fri, 04 Dec 2026 03:03:24 +0000
Received: by outflank-mailman (input) for mailman id 1513579;
 Fri, 04 Dec 2026 03:03:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xZJZz-000328-H7
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 03:03:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZJZy-006FwZ-Pc
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 04:03:22 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b122d77-2eae-0a2a0a5409dd-0a2a4508e9b2-4
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:03:22 +0100
Received: from [3.110.59.173] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b122d79-f659-0a2a45080019-036e3badbe19-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:03:22 +0100
Received: from 52.101.227.97_.trendmicro.com (unknown [172.26.63.112])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 54B7CC0008D9;
 Fri, 04 Dec 2026 03:03:20 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.97])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 923D5C00042E; Fri, 04 Dec 2026 03:03:16 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN5PR01MB207177.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:36b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 03:03:13 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 03:03:13 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796353396.598000
X-TM-MAIL-UUID: c60895b7-6961-4849-8553-7bd10d3b7e08
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s781SCt+Psfn2Fz7vwFQCDxsCvqoI/tXqxDBqSBtDqBmPNWbYKeIOIC7NGsrkNAF/ZPrAq2QAC8CM04GCUZ7fu9jui7i5PXn/efiM4Z5TAY/H6E5HMkzOOHX9ooC49ZnUBc8oGQPZKJqnvZMLWgkJhzvJxMkq+3df2r55rX4egCl8EoEm/tkZuD1u22njipKc59VwxhXtlFo1N7VjLEy7Mj7nANg9oiOw78GpXdnEcMwuguju7ScqV9ssJxTcl7dqsUOBf8YEl6w5v9RqDd8XPA/AKorFoCuz5YMGIyknMFY/Ja1N2DIYh/cY0MI1IQ+ixxtloqOOC5odaUhsulSRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yhFeCDFLeB11FwRM91gBKwsUHdyn7VPfudL/sghBSHU=;
 b=wc8PE2m0Cz3oC8SKxgFWudYQDayKqMkOhxLph9u+0obkaDztvSUMs3xuKct+zoEfE/uvpnoJFQe+VEkX2pf+cIYZd8Ytx+sljLhTmzD284IeBx7CRP0fac8lxIGElhhu5nuHnxiZWzaP1sP8BtKqZ/ZsV/aXTWGF8Y3c6z6W650m9FCwF5nOp6nXBYul5w3qqKEvj2WDR0RBV2s/gkMbe54lAfu20VW+WmjnHS55Mt3TA2AKUzuoqCiET7BtyDoOMz6F0MU6MWlygn5kQZPqPWD7rKrV/+Yp0g3gWecQlZHX2y0J4e7DQzbt1gX/eGV7tyl2aDpULD/zz78SxL+ByQ==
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
Subject: [PATCH v3 1/3] xen/riscv: implement udelay()
Thread-Topic: [PATCH v3 1/3] xen/riscv: implement udelay()
Thread-Index: AQHdg5wAZEZ6JwOWHEy/X8GfOU18EA==
Date: Fri, 4 Dec 2026 03:03:13 +0000
Message-ID:
 <MA0PR01MB9217BEF7A8E1E5A23E75DA76FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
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
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN5PR01MB207177:EE_
x-ms-office365-filtering-correlation-id: 52ce5d9b-0908-486d-47c6-08df51b322f4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|22082099003|261009223027099003|18002099003|261028144727099003|10067099003|56012099006|261021123027099003|261022075727099003|261022105027099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 4MqVq7ZUzUTgCOSr91xvm4OO06XbEFupZ10YT+pLK9qUni8g1lxRaygip6Gkw1tX7jJ1nwILuNJFnja+Szo7N7xJBB3aMzGyAlVg4AyoQ7moyWyGLjOTfNO8DIP1AQWNcQ+OEp9hFqcW5g+eUB8dd4Kvi6zEeVGlKSjYbm7jgAQNwBWetHKFkfGnacjsrgsfXzYzGNE0S44ur12/mGhqXqdbubuobzdq3SSIn+xEJq2HqNmkoONmfIWSy02Q5qq5qV1cFaFwIAl1HosayumKxekOG1RwUWSD3LbmIwypbSUNjiSRN9ABATcLNhhMGKnOqYOAgrj8X3OVDQbfn++tTS9gkv7Re9YefqBrFaJ/yHYhrOMQSzieKfKR+EtHzPzPueZvsu94PE27tT48nhzWObZPeB+O4yVUOwL3Z8LapcVUinTKJ7yomJk4oWvSKVUk3ZdSWmHM+JVE8vDzghOzdxR8puylQORXGmmH/73Qh5n7zMNBflVe2oHCeQaWldtCAz5S4ICBoH0F0MenEjiwoUEGnXLKBNweA3QzOjuRjVIzU42lvRToNBirJ9MuhEvTIws5LjPs6fUcQvAFZvDbDhkKyWhuwKSYEu5cxuLvJ4ipWV/AULbfoeBsuTyLMgFmtbV5at11djYt6VCBxi6E8zsCp0e4UtUr9WeJYqoRkV1Hz7gcJc5wdkxSd03zNAAPII4lGCcJpMPOIHcNk9EULAFhUpXgspibLLkHFOid61Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(22082099003)(261009223027099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?FlcXzhkFa08yQE16PF4aAayGW9yedHZgcJQgq/+2e3QEusXkJmW/k5h1yx?=
 =?iso-8859-1?Q?kvlBpulB5Z0M1f+tlzqW+FIuMt1ct3A1+eEhFzgL7AKWTwunlxKYlgi2WN?=
 =?iso-8859-1?Q?QHvz45CElbhBg+qpgTI0QHPnXTcdqN07aILnjXbjQApvBZToba4AygGQ1L?=
 =?iso-8859-1?Q?wN64SqSS1lPJkY+gUyUf+SgfJS4tQhDkwHd/pu3tsjj91KNxwuzMJf7nNv?=
 =?iso-8859-1?Q?y5P/8CUUCYmblCZiaW1sSWg/CweEVeh4JVtSZ+pKaVHTaAf3OoFibR2qHh?=
 =?iso-8859-1?Q?gMBwtiqStJRN2lSEjimXEuF1t+hQTG7gUrW4DXVOCWTOHlw7gkM4UpPCr2?=
 =?iso-8859-1?Q?ZnsqjTpKSu04Ck0ZF8MFGO0wpv2R19mhbYs5iqKFlCi99cvryEx3EsbwK6?=
 =?iso-8859-1?Q?YJg96+SKNGI1pjd8jgjo4+eZYyDIf7jvNngWB3FMVRcNVl4H6oW1r/c/7M?=
 =?iso-8859-1?Q?LRmIR+r2Dx+V04h0iksxhVXTr6WG8g8Kq1Dn0SJ/Zn+Se3ScHoVXruQ0o/?=
 =?iso-8859-1?Q?uRpfv7LzTc2OSLFuetGVvhZ3lN7nnK0saOHJRgPyh9gjXQj6McMCH2lANm?=
 =?iso-8859-1?Q?lfDJf1mcPqE3QLw1ktx3Jv9iR8VmG3Rpq2ivFbk9NRMF/JyvqfCriNl83w?=
 =?iso-8859-1?Q?NiXLDuHntBjjIa+THNX7HVv3cuxCcJrx6wzL2sqCFxykRbeJvqkcnizUDz?=
 =?iso-8859-1?Q?P5VglDmOqzxfg7B+ra3eWa6RJkAApyNPdzvIGRI/k2rpfvH4qdzarPHg8C?=
 =?iso-8859-1?Q?hxH2CtFetNIk52KkRlfPSqqctvF9yearzgcBT1V1+iGtDR9YAA5+h9I3GG?=
 =?iso-8859-1?Q?YeGNLIWPz2tZY1Kq/ho9iDI8rJ3V92xu5frzdQMvoAYccJOoS+W2jaanOW?=
 =?iso-8859-1?Q?mzUE812NoKQEVXNSscyMSrlU4qrCeFl0bHG2wc3DQUplA4IBDZTB4qzZ7p?=
 =?iso-8859-1?Q?DJQLSukmt0S5H0Ije2HQQhUZ/rTs0qwm4S38FVPqvOeerihelThAuVETtb?=
 =?iso-8859-1?Q?TJpZZgY+deyLBtt2jwCJBDXLMuaRTN5BO6hNiUx72idV8linn4sD1AZoN2?=
 =?iso-8859-1?Q?ut4Fp7iK06rcqUm0xfYOTo3CvbEZ3NJmww9wRj95EB5VMwD+pwAC5F8gBs?=
 =?iso-8859-1?Q?AgdnS9uOk7V2gWgS/S9TH9AuO+m5Oxrdw0XbGh56eWmfH4KEAyfhjdj7l3?=
 =?iso-8859-1?Q?vVh9reTg4vQ5N70anjYP8n+bPAqcviSdYuusqwuzD+ocpm0qS74rBNUpo3?=
 =?iso-8859-1?Q?oxknJv3G9jGjXWgLGopa8lX+UP5o1Y6afLDhFJsqQBIz/d3WKRMNgOJ0cQ?=
 =?iso-8859-1?Q?kcCGApKWAh9hNEB6QNCKjFsHSzWFrbLtYG90gg0xYEjr4dPBvc7Y55HoqF?=
 =?iso-8859-1?Q?Tj1XQtVsB9+KzU//tlu1OSfkaylGzk4FY5jKBTWvW4Vc+p4Vu+A/fZ0KUc?=
 =?iso-8859-1?Q?Q+cfPeqnDECbTc2A1ayh/ac/bOdXY5Rtu0Z4yyGct6JQbU+P1cIqLdc39h?=
 =?iso-8859-1?Q?6BesnozCHLrfgsYzl8Wn1z2KxvAOFwGEBmTYgAf1MtGbFKUgvQDzp114lz?=
 =?iso-8859-1?Q?LOvkoZr5jKgvDqu9BdvEvMHZSCmNihGiVuMTkriEkZotRST2gx/fiCVLNM?=
 =?iso-8859-1?Q?8lzHG6nKrFQt87E7sulGh4vXAibnHrUhVjQLu+ysdicRz1vEOoo+YxDHQS?=
 =?iso-8859-1?Q?kwkUSQ7ju2dOZ+uN/BEA7mS0dLLXJ1Kyay5hs9Tuk19obEExck4jxVkhoU?=
 =?iso-8859-1?Q?ODN+Dj2Kf1Sv3nJHZIbcIwHG/TYllRi2lVYTNbM31PoDDXRlHhQeW4xYqF?=
 =?iso-8859-1?Q?Xti4428MFmMaDg+iEW1jwn1MvcAZLMQKdOvr5SwHjimZ4BPaJmFE?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	ih57+mWBo5bzIVc7c8pwqlHxzQ98ayKb0gYNBnI0OR3mpmxsRmA/ljBsbeXmionWW614DYJzIY6PMIIFpKXh1kLdZq8Et6SBewm7a97UIFipRMw3tQmSx0yOIwi+DCGDCp6x0DPSfmUYjeuLI27czU4Y1v1UkudzweEI05rpvBfNNggEGC5qODGwZegoHdpgol+O6pNYa8fQh4yVnRqOdGWn5arjGS8f6EJOVzQP12ky9R80lpcq0jOL7c0EWirV72+uGmjOEJivgJp0KxUpyh19z/xoaVnjskr+K2nub1K39qIVKCAd1Hq/fJ2VUHsrZR3SJVo3oQzXRc1r6dPfzw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	dqgyRaklWNT4jEnguwdmQgyw/IoQvwuoVt0ao2anuBKS2KAVsvqXlTdAympYuow37p11Tw2wKzv5qILXFmP/ewJKd9ahpZCNh+h6btlHJFYxQnvMC3tGvl0En9/5PHdnIudE9R9xst7gq7ZAvCZN6/fP5H1/poexYSw0UozDrkmP8+7aQpHK56FtXzqdtZnQVb3cRyoEsNBU5eoYOKhFlM7AZHYrdcMjup7K4MgOaTMrUCzGFxEWha+FcF2Jle4fRNTEOrkPezxsFgA1YlFxfx94lMiVJVoMF2pi6YiCm9/NBas3LZ5QWL+xf+MYiAhkCSxDSpBwhM2M2kOuNgMYc0OPzDYxSRlnP3xip6gh0mjx6FcDm8GUx5ZNi6gvE5nlaLRMerHJYfwxCkkGDAfM1B2/+bXgHIt43f450mFVjy48PZ3fDBZHNx3Xztuu6TLLz3ceuwNrMRIcWKm/R8OfSVfOvl88nENMQIEfKX9zTrtnJFKZ+UyDMXx9AHgDnsIR/UNCHADS5HB9aauN2NJZrDeKpS4zDMWBPHgEaRbqPngwk1Nwur6zB3vlc80iLWFWAo/pXD/jdDVcNq8R22VvLhNxfLUoorGAUolrnWMPXVY=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 52ce5d9b-0908-486d-47c6-08df51b322f4
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:03:13.6931
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NAV8/RPth4662dnQ2J3cCQFQkARgO6SSp9eAQaONwnETNywKWe75PEajOGoDAgBMNMn1OSsFFn+NzrEBJ/9DX4x5hdkK0XYM/J2hmeK92pQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN5PR01MB207177
X-TM-AS-ERS: 52.101.227.97-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30360.004
X-TMASE-Result: 10--2.990400-7.000000
X-TMASE-MatchedRID: u5vvmxoVVveSCdEIB96XGlOLy7rRXaBmlNA/bMkIkUweAsR8O4v6Tlv5
	EFijKdFzmzGNvblenMmjSObaz/okhYdBoDXHz1XDnRTJpY7VAKeDPlWYpnzHzmshUDcgZ8ILoMQ
	NBr66IpTHdg5R8UXlifBmTPc+CMZfp1z8Un0IiaueKdOylUhP2SEHZL8Sp4Drt1CSfPp/+EXAeQ
	FPmpHKqJdLEE/lXK7VCZs5kYna0i3otZZFLzrVX2sCVKm5hjwdo4NJa7SjFsrxf20B5UzKOYmRx
	7OV7pazLQGfvzJ0+VViyuQOZndK/eaOLqeqLSisN4qgJZ8je0id4FR/gSGhyrs+DbDulKLrBycl
	qmaeZf93TFfYiLgmkA==
X-TMASE-XGENCLOUD: 92b8ca6a-0059-4eb4-bb38-518e023c9b17-0-0-200-0
X-TM-Addin-Auth: 39KfwaCnVykEOQSm3vsH1qotf8dTCZ/I3KEo0KUcvILQOFhe9aUFN32dOO9
	yRGl+lVbaevCEvYMtMaUdUv1wF+ryh9VjDJVu/hC0rIx4mxfeg8QSa1i7HXylt1t4JOp1KY22X8
	7Yx77XANNjG4/CUB5DveELis52CwIeBpwVybZBr3BiLVVLb4zFcDsGNwbrxKuvzBOQuQL7+Aoll
	p4uTV7Ww1uPefINBMzR00wu+kP3Zem1lAiUYZZyn8alWLgDXHOXkfNV+TqTkiJPG8SmAltpaAvU
	QuOGShSZLSqHULgzZt+ZMXj9AexZ/ZbDhTJs/TtuKpqWpwc3f71I5M+U/A==.k2qr2jPyE8fvWt
	mvUkwF98+rbdEBadcKTrgxf6C3Ya1yUlCh6n48+XjUrLuOO5hb4GsABfPW3MBP1oKpofVzYI/W8
	G2kHZi9me/QLrGehUdoHjeRoOAQQITrdZdzZg7xCEMMc8DL+VKo/sQjG0SyMDM6odpBh6A9+dmm
	GkUfzz82sDaRWo7tpWSunwBR8NHmKhfdonrhI3ZgKZfDcNESVn8eUdh1hAfPBnPm6gSqIYtV1hD
	c4vNxV/rlMUSFuXhlBSlfdyW85aZr871DAuqQxttZn22t3c8khHTbFUOOq1l+f3NTwVK6Xi3rW8
	YYkEZQS1/gpzNnQ/hADEnE6dqM9g==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 29E9DB37FFF0BBB4344F9F79B64B029E
X-purgate-ID: tlsNG-c1860d/1796353402-CC57487B-12284330/0/0
X-purgate-type: clean
X-purgate-size: 2808
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used=0A=
on RISC-V, for example to honour the delay in machine_restart().=0A=
=0A=
Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V=0A=
__delay() does. Convert the delay to timer ticks once, multiplying=0A=
before dividing and rounding up so that short delays aren't cut to zero=0A=
ticks, then spin until that many ticks have passed.=0A=
=0A=
cpu_khz is only set by preinit_xen_time(). Before that it is 0, and=0A=
udelay() returns without waiting.=0A=
=0A=
Assisted-by: Claude=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Changes in v3:=0A=
- Move udelay() into time.c (Baptiste).=0A=
=0A=
Changes in v2:=0A=
- Reword the commit message and return early when cpu_khz is=0A=
  0 (Baptiste).=0A=
=0A=
 xen/arch/riscv/stubs.c |  7 -------=0A=
 xen/arch/riscv/time.c  | 16 ++++++++++++++++=0A=
 2 files changed, 16 insertions(+), 7 deletions(-)=0A=
=0A=
diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c=0A=
index 3a7953593d..98231e39cc 100644=0A=
--- a/xen/arch/riscv/stubs.c=0A=
+++ b/xen/arch/riscv/stubs.c=0A=
@@ -240,13 +240,6 @@ int guest_physmap_remove_page(struct domain *d, gfn_t =
gfn, mfn_t mfn,=0A=
     BUG_ON("unimplemented");=0A=
 }=0A=
 =0A=
-/* delay.c */=0A=
-=0A=
-void udelay(unsigned long usecs)=0A=
-{=0A=
-    BUG_ON("unimplemented");=0A=
-}=0A=
-=0A=
 /* guest_access.h */=0A=
 =0A=
 static inline unsigned long raw_clear_guest(void *to, unsigned int len)=0A=
diff --git a/xen/arch/riscv/time.c b/xen/arch/riscv/time.c=0A=
index 97ebe402ae..252371ab8f 100644=0A=
--- a/xen/arch/riscv/time.c=0A=
+++ b/xen/arch/riscv/time.c=0A=
@@ -1,5 +1,6 @@=0A=
 /* SPDX-License-Identifier: GPL-2.0-only */=0A=
 #include <xen/acpi.h>=0A=
+#include <xen/delay.h>=0A=
 #include <xen/device_tree.h>=0A=
 #include <xen/init.h>=0A=
 #include <xen/lib.h>=0A=
@@ -9,6 +10,7 @@=0A=
 =0A=
 #include <asm/cpufeature.h>=0A=
 #include <asm/csr.h>=0A=
+#include <asm/processor.h>=0A=
 =0A=
 unsigned long __ro_after_init cpu_khz; /* CPU clock frequency in kHz. */=
=0A=
 uint64_t __ro_after_init boot_clock_cycles;=0A=
@@ -29,6 +31,20 @@ s_time_t get_s_time(void)=0A=
     return ticks_to_ns(ticks);=0A=
 }=0A=
 =0A=
+void udelay(unsigned long usecs)=0A=
+{=0A=
+    cycles_t ticks, start;=0A=
+=0A=
+    if ( !cpu_khz )=0A=
+        return;=0A=
+=0A=
+    ticks =3D DIV_ROUND_UP((cycles_t)usecs * cpu_khz, 1000);=0A=
+    start =3D get_cycles();=0A=
+=0A=
+    while ( get_cycles() - start < ticks )=0A=
+        cpu_relax();=0A=
+}=0A=
+=0A=
 /* Set up the timer on the boot CPU (early init function) */=0A=
 static void __init preinit_dt_xen_time(void)=0A=
 {=0A=
-- =0A=
2.53.0=0A=
=0A=

