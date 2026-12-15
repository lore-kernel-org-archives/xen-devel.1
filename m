Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6ED606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:50:30 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531531.1713989 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOEk-00044h-LQ; Tue, 15 Dec 2026 08:50:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531531.1713989; Tue, 15 Dec 2026 08:50:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOEk-00044a-Iq; Tue, 15 Dec 2026 08:50:18 +0000
Received: by outflank-mailman (input) for mailman id 1531531;
 Tue, 15 Dec 2026 08:50:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Edwin.Thankachan@electrifex.com>) id 1xdOEj-00044S-PZ
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:50:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOEj-009lTt-68
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:50:17 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b20ff45-e002-0a2a0a5209dd-0a2a4504aa54-12
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:50:17 +0100
Received: from [3.110.59.172] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b20ff47-b57f-0a2a45040019-036e3bace1f5-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:50:16 +0100
Received: from 52.101.225.104_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 9D7B0C000087;
 Tue, 15 Dec 2026 08:50:14 +0000 (UTC)
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown
 [52.101.225.104])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 1E344C000429; Tue, 15 Dec 2026 08:50:10 +0000 (UTC)
Received: from PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:502::15) by PN2PR01MB8685.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:f0::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 08:50:08 +0000
Received: from PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::62a3:daba:4028:455b]) by PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::62a3:daba:4028:455b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 08:50:08 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797324610.123000
X-TM-MAIL-UUID: f289495e-1d51-4f66-9f15-a81e677d5700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aOsyw2P5KxJe0UalUltoZJsvSCBOZxbZSofPHf0cJZ/WqqaOnmzGILghbtD0JSxxgeLIRoOAta3oaKVQak5A+5hwyeajPmXmC+YEGfGWvytk9XcvK45DuQGNFziFkgBGcurt10iFwW1WwzesjZ/yU/V3Z57tSSJJZbC/aHn0KMoFZZiximtF944K3b8NHeZ5RKbtRXTydftEil/DNRY1zX2B8tMdvu3GFZoiLwBLgJDXdxelRixfqm9g4QllAx7lsHeJbFEglvdKeD9Sjk6pkRQCqMbcYQLMghY8ANEAr+2y+Sx3/kiAPeeM1QcUlFm6/AqEVkaueOFsekT/u+J/5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SOCpFBH2ZjJ8pmNqq1LOGgbOxMLS1FMzZ3ngneWSh6Y=;
 b=A5+YpdtSqJFBE+SAOQnb+NnjGVLGaRh87XIWEEEzXE6jL8JZf633mmB3SM/CR74cSsFP4mztKWMDRpf4BGAJcnr7CmIcHtVIKLIEo+6nD8dNwBcHyIBy1B/OaeUnl6mAlNvlWppyOFDFD2VIsa/WZxoDzJEDgshiL4vkaIIvpftEeuNVqE3rv/y8icJn7Sh/jklazRY+U7Xz1mSeVtYJe2uApQxzCE5wG6DEB6fkNKMVjTZZ9ZCHyYPrr1Dm52WccmJFQN9y4z5FAmW65CluPE8rqcPAJu0dz8bwlh3AZSbmXK3pQBGpaRHYoD6z975kPI1tz5FY2giBGsGS7tuMFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>, John
 Ernberg <john.ernberg@actia.se>, Peng Fan <peng.fan@nxp.com>
Subject: drivers/char: imx-lpuart: add i.MX95 compatible
Thread-Topic: drivers/char: imx-lpuart: add i.MX95 compatible
Thread-Index: AQHdjHElPyXgLUeBS0uOSfYFTR73Mw==
Date: Tue, 15 Dec 2026 08:50:08 +0000
Message-ID:
 <PN7PR01MB79105120034FE2DBFC070BC3F8EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN7PR01MB791051:EE_|PN2PR01MB8685:EE_
x-ms-office365-filtering-correlation-id: 77480ddb-61fa-46fa-5ca3-08df5a886c1e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|38070700021|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003;
x-microsoft-antispam-message-info:
 db+GSBgFec6ph5pSkZ2By9DUbisgdNK81XdaoltsRtNjdhtWtasSchNuB98DhN5JzQZurubCkihuKkuIpsKX16SUeVPGAfqPz0heQnBGP0hTVDGK64OJySpwMNNPavfAxdoj5KqluoW0/MMrmX2JEFtiU3tRJRniCCqiCUiIunsXGyWpSeOhUVuwaT6NI6nOVaUSsrQ8+VVGL529gZZZ1gKtMXXFnzEmtYENzIepcsZhq5Ro5OdTw2vPjxnLvvVPOCi2VzlLYD3ATPspcLebCntF30tzditfan+0uFTB/N86o4+mEC0EXB6gWxK0MlAosJJgTpW9puYklRhk9JyMOOunA4m4zv/dGU8OKZCowddT3/lIPil4npdNlFNWEJyLOsMcuDEMFUDI5/p6So6F/d9vX/MbqKICXI9HrPlIt6Lg0CgVNS6hEIHtNl0wCLaNnp/utVEGzc5kvHdWQpNQhIA7r5y5R1GTHEJxdW0D6wWm+2Hn5SZivimD5vAIy2Gffnmly9mCakAh0KcazuEtfjOq5isvwt1aeL34XYhqPzmS6sBJycG0jaAlTh8FNBj7hBDPgZv9LX7SQqOaeLmDfHGG/7Xc9MZ+VkW1uSR3/DCt1bRMl0EOLsZ7bWXu8e65Ct6NQwCmHsstr73Ly6okzA+vlMLYe/GsB86wMMogs981iihDm+1zA9hwX8X4c8JgBSF2aJql8FfWiuSD+Zf2bZe0fw624edvtw5OiWf5ZvU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?u/SWWTIPu1IArQ14RbHFytz0uP/2y35/FAZIJgWVmHMBkvz4O/BH7hIXwa?=
 =?iso-8859-1?Q?K6hf01wQNskC9mINHVeMe47h7iny2cFoFwRnJmqEbA+nAc/IELlNo9DpgW?=
 =?iso-8859-1?Q?C8b4H37wb6term9S40u0iulFpE3I9wWxETDSAm5NYAsVvOpLwNoNP4nl6G?=
 =?iso-8859-1?Q?4GHX+p5ef9fVM1kc71FF9H+qyjLh6LmaEY36owkTC/1PHb04k9dPXK6Kqv?=
 =?iso-8859-1?Q?gNZPv5YPMxidUP4Bg1r6ullOOJTwVaE9BRoXj8LhjtzARGtf6jnb1zh78R?=
 =?iso-8859-1?Q?ymBoNUarzb5CuuEIsYKFHZTWCBHLB9BPLFh4QItUfZLzToi5cFQly9BIsH?=
 =?iso-8859-1?Q?rbdnteecKsFdOEZxgXW6MI3juJ9J3TQtOw9rthrSAMAyTRliqflSPfiOak?=
 =?iso-8859-1?Q?K5/BQ/5T1p1rIFPtz2HowJmMmAz4QunDNkX5wvifRci1xXOvSlwJtBgBgb?=
 =?iso-8859-1?Q?F1LasXTZtppEj//HdbvYu1MdgU4dRblMuLPysP2D7omG55RR4tpy8hbvjC?=
 =?iso-8859-1?Q?ciaROMADOfEz1U1NMIJqMaJ+POSdY1uArRpJ4UG8uh4hFoFZvmAdnuywJ2?=
 =?iso-8859-1?Q?tjlEN2OwgMFsdaSnHHfp9pH0jEh5XiT9ojfaVBEmWEKRselZ9SUYO8N0db?=
 =?iso-8859-1?Q?Zi9N6AhmhG3qwDrqOnpP+D2W1Askg5Z0pIdr4ahy7WXJsjXjzfWemk1iuD?=
 =?iso-8859-1?Q?3t1qNcgJ0AH5TWJTrr7na+zGp1m+NrhzY5DBXBcS0itNiiiFS2xkMFVocg?=
 =?iso-8859-1?Q?2NHvEHw+3dLa2Uj73gkAuATz6RtBYFcvLQI9sXPBjKpOl9F5JLZDxDqg9L?=
 =?iso-8859-1?Q?7dyibnsVmJu/KByohdrlsBJp13ZsFxzxCHQniwW8XQEmdTHOZBtJBk7bYJ?=
 =?iso-8859-1?Q?lOc58MS47PjX6nWOvBbHjEZw47nCTxQmixM4xjRRgbdjxD4lGdMtP8vGfg?=
 =?iso-8859-1?Q?dU/4woUYwxrnqm9uxYNAXpEt10c7rpvIqfFUUSau4fO2iBcD7giwxtMf++?=
 =?iso-8859-1?Q?GbNrGMcB2Q4Q2ubXYvbnje2c8ZPA4XCM8rb67/tb0IE4tN+Qi+3ckA1tmY?=
 =?iso-8859-1?Q?vHUxHeJkYRQjS5lfDuuc5ggGhodKnoj4HLQh/N9q0DyETTVG94nOV46cNj?=
 =?iso-8859-1?Q?LdJWlGEt/uEN7PnexNALdx0ZDvLunsu1a0aee3Qsidd7qZrhghLY0mUxhQ?=
 =?iso-8859-1?Q?r+Y1WxiDkTkBjwCN/EFumEuv9bgqLIbWJpFHmQsPlqEXycz26GItMfITR+?=
 =?iso-8859-1?Q?vUbaTxT74+q6atlmgfFlUhJdoJ1lgPOk7eMoae+VdVDVrhqCW0NxtgacsX?=
 =?iso-8859-1?Q?x08VisAOPRZcWlVMIxxPHC8wUTKfjEjEit7wRQ0vzgXSotmvUiIEBUrfcB?=
 =?iso-8859-1?Q?KDCSgh+XQdkQyJI1uFybtSaZNNpjFXYyTnTPjXNCTcFMbrHT9nTx/9DRhO?=
 =?iso-8859-1?Q?y+Lz/7EA/xISRNftEjE1yjo41Mm3mJmRgIs0tM+p2J4qOWi8V5Alw1A8ah?=
 =?iso-8859-1?Q?0V0MCg59GxZWXrJcPtoVuUBparzXcnCTLddt0T6mHe1RfVBwXsqwJhnYN/?=
 =?iso-8859-1?Q?xba77hyGOcNqYqanSr3Aw3wQUYVrH1AUwEWilOZPn5DUNrouB8Nhpx0QAW?=
 =?iso-8859-1?Q?M2baf7AjE7NqQ64r1Nf7jj9YTjLjc9np/FlEHjk7kSESHFGS7YJvOafK7f?=
 =?iso-8859-1?Q?WHJKQXRZqkcn6DFlU2EmsJjzl62cD9SucqHJrZEA3KdJ1PjQLrrw4cHS1t?=
 =?iso-8859-1?Q?o0aLty+XWoVVsWj4HJzU2SnUEX4TG1P0vWKDshqaQBlsigV7w9x44B4Kfo?=
 =?iso-8859-1?Q?bWXXiylyGxW0qXW+KSYBIuNBNDSARKXet1ZD4sqIiIHbojaEVvBH?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	WTsYD/ynsgmA6DQdN7LsXOoVtf5O614D6BLiaf9VPY22ct5Xu2eHk9vsI7X/dNXKGFFb34cf7DJoZ0aCvSq5gv5CrthHFrsBc7T+QefcdHyGEqHBhaOnXt2folOMX2PhFK5CgAHNlu4QpZFBZDoo4QDggfV684Z8I3GiEwf7xRmeQKiJOpn7vzsibokle0TaPPx7XdEEfjIY5cLh3wx1FnMp/R2xmEtLomZ+o9lJPo5FyFRuel54KjVNqnMCjkBJplOUau4PIxgQmW2gc0PGCLFIbJPCKhYEOd/AnVDDLQeuB0Ose8Cw7uwmoOe4SgOEURZXZCS2NkGm0SllWoEL9A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	wK1KqcK4WI8FgY9azUef4GOmJdCuVgWwCDoG0+PvNMtnVahbXjbxmwSG4uVt0SunNwAtKwo5Uw+eqcd/aLxuDUzRazv622dR4K+0TpFzWoGxdZa/ov2fP9EwLiyBgkwr0kLLOTCJdu9oPUDTATo0uWw6FmJv2hyQRxnPmNbrmNGgN9jxHAD7utZCeLtF9v0PqteSMikf+abp/GjjA/KIn9DnaVX5shC55xK3IgthasoquV5YJndLPALV91FowYicI7BOp2Xz4b6hWIsiQKIRx/JRk+nxL2P/qhEFVoZVEAgtLk7T/wYZyLMtSHHJVpbmlmDWDdaRUxfZZ/g/thMFNYbHOkxn6JsyfZddVqINC8pwGDXMEsEA9v+ZwLfT3EXLSzGDoYr/41I6xUV6fZIUhIQNWrPca+64YJ1zZcAJ12QCSpOqfpOzXP3PH6Yj3IUiPkwB192JLbFUS/5THHGrt3RjCs1KM7UTMTy5mgFEoPZ++TPEbYoPfxti5A9vhRRiOUorLhGhfLgOCMnA7PNmYEvZ+CH8MOzcnYN688TZHR2V7vOjHEdDG++tSK54wR8vKlPCHOt3c8V3BGUqsTkWfSnnybpzU09FKSXKscC6LZU=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 77480ddb-61fa-46fa-5ca3-08df5a886c1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:50:08.5388
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rPztShqi3FM2EjvaBbp8pg40J3Ec+RG2zJHoRdDAf0NqaiK6mWTVufd310xvOKb1PwtwqXi/RFEOvh/gvFoh23y7RTEXhrV5xiISH0g9IlQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2PR01MB8685
X-TM-AS-ERS: 52.101.225.104-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30382.006
X-TMASE-Result: 10--6.191000-7.000000
X-TMASE-MatchedRID: 54gb2yeIOXTJ+P2VFrJmrHiXIXWXK9StuB4bB2c0hCiOlCV7ZOO/7ist
	BoUKtMnk5vU3PxoHxScBbVrnmZTB9IFZMGAyW2sI5PkCeM7tNe1R3UkpERYmZNbojhKG7WOq6KE
	JO7SR6Xis6C0o3jpWNwuBdp4gUd1lAbmp67STK7dWPx536TZMQCnjnnPkFB/028gAxP/Ts6JWB1
	5Xa8khts1XkPHvi0TOCAPPPHnclyanE0h9wxJsxNZARDJF6fVU7SwQkZ/yTJk=
X-TMASE-XGENCLOUD: 870bdf72-7721-4611-84c0-3f7d541667df-0-0-200-0
X-TM-Addin-Auth: BCvaV5mwk19W8YtebDzAbsfuUb7dmSjxI6NirZud91Fw9PQBjlGUMzZppB7
	ytwTBGqmqGFr1Vk5Zd+J8CbcBA01xdB12gCMXtanT9gJHTtVM6Jvd7oihhqG37wpHAFOl3FhVha
	soONV2vhWK2nt88mY16mYj7im2c7MaeYnjfrkA4gm4hRMu5q8wHrMA1VbP406Nsxp+nG6W9e8g7
	eCoo+/g9yx5BPkWjAaYPPXMD0yBPLQV/WcfE0406GkOAVsXu6AHjLGokoIbXE7q8EL9+oflnf6E
	zT+bz3iTp2EJhjnt8j4oPoeOhgIOd15K3jQc8Z4loyYiPZmAqFo/tpr5zkumkLecx8aMgmC9Bp/
	cFsA=.Ngq4UIQEfADfjYbLaQkJXO+Zesi+oHwukOvh/dP37cFiuJJzWQKiv/WU1ZJNUqaJsBWuV
	Bfq+IbbaFIArB0zwMg5Y5FK2P2F0TxUWEA//ryDevS+pX7lGWyJSBkA+gi1csPmuTAytqLF3vW1
	xbN5ROiu4tbJ4z1efICKlEp1tIF/IsEYpbhQri7BScSVz5da6gIsA4kDSUMN9zpvCmmEqbMLHlV
	BGKBrLmxksrY0h3R4fkktwH6OhrsvELgHxuoMYP1O8l6nfG4MlXXbSNQltb2a2TWSDAHOmPhEnJ
	g51+dHn2NqlTUfWject0Xg0mLOyjCkzSo4XPX8ZAGlHv+dcQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 626C3F224097257DA58E10F84C17A1BB
X-purgate-ID: tlsNG-ebf023/1797324616-585C7B50-D428D181/0/0
X-purgate-type: clean
X-purgate-size: 1429
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LPUART on i.MX95 uses the same registers as the one on i.MX8QXP=0A=
for everything this driver does. Add the compatible used in the Linux=0A=
device tree, "fsl,imx95-lpuart", so that the driver can be used on=0A=
i.MX95.=0A=
=0A=
Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>=0A=
---=0A=
Tested on an i.MX95 board with a Xen 4.21-based tree that carries the=0A=
same line (as does NXP's tree): Xen, dom0 and the guests boot with the=0A=
console on the LPUART. Build-tested on staging for arm64.=0A=
=0A=
Linux binds these nodes through "fsl,imx8ulp-lpuart". I added the=0A=
i.MX95 compatible because i.MX95 is the only SoC I could test. If=0A=
preferred, I can match "fsl,imx8ulp-lpuart" instead, which would also=0A=
cover i.MX8ULP, i.MX93 and i.MX94.=0A=
=0A=
 xen/drivers/char/imx-lpuart.c | 1 +=0A=
 1 file changed, 1 insertion(+)=0A=
=0A=
diff --git a/xen/drivers/char/imx-lpuart.c b/xen/drivers/char/imx-lpuart.c=
=0A=
index 469d791894bd..3a141fa27e4d 100644=0A=
--- a/xen/drivers/char/imx-lpuart.c=0A=
+++ b/xen/drivers/char/imx-lpuart.c=0A=
@@ -239,6 +239,7 @@=0A=
 static const struct dt_device_match imx_lpuart_dt_compat[] __initconst =3D=
=0A=
 {=0A=
     DT_MATCH_COMPATIBLE("fsl,imx8qxp-lpuart"),=0A=
+    DT_MATCH_COMPATIBLE("fsl,imx95-lpuart"),=0A=
     { /* sentinel */ },=0A=
 };=0A=
 =0A=
=0A=
base-commit: e1b61f9f54f747f54d9e22de7eb3b0dad59ed1c0=0A=

