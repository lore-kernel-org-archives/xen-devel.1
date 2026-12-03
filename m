Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79C9606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:53:20 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1511591.1703981 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ0gd-0002If-IE; Thu, 03 Dec 2026 06:52:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511591.1703981; Thu, 03 Dec 2026 06:52:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ0gd-0002IY-FT; Thu, 03 Dec 2026 06:52:59 +0000
Received: by outflank-mailman (input) for mailman id 1511591;
 Thu, 03 Dec 2026 06:46:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Edwin.Thankachan@electrifex.com>) id 1xZ0a8-0000yC-CC
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 06:46:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ0a7-00B2n4-Du
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:46:15 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b111029-2eae-0a2a0a5409dd-0a2a4508d7da-32
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 07:46:15 +0100
Received: from [3.110.59.161] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b111035-f659-0a2a45080019-036e3ba1e2af-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 07:46:14 +0100
Received: from 40.107.57.116_.trendmicro.com (unknown [172.26.73.106])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id C173BC015282;
 Thu, 03 Dec 2026 06:46:12 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.116])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 A7E1FC00042B; Thu, 03 Dec 2026 06:46:01 +0000 (UTC)
Received: from PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c04:1::423) by PN0PR01MB8029.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:47::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:45:59 +0000
Received: from PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::2c5b:ef39:8bf1:e941]) by PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::2c5b:ef39:8bf1:e941%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 06:45:59 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796280361.687000
X-TM-MAIL-UUID: f76833d9-9c1d-428c-a77f-865b140d7f0b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ksbC0Crif+WhXQtRxhz/ku8NZI7sFJ+vIRkJX9uai3lQGxOwwPCF1sDIuyCT2eQqs5jNBvR9wgzbG4Ta1EW5JReGRzoj9OdZ65cUMqhXvB10134UmG0Aq6AgEvK5Jzt7pUNiidthOV6acR5KOyUZX8mK5RsQzRHdru9jfSb1DlyRcjja9/8d1/57DTw/QJNZbVnxI7AkiYmV6JZWT+SpBsQSJ9aAlLbXV5BcSPqKw/QUU5nfgq9c5pPFElvf2gaN4be7K0YyyWw5iLR+afHFAJ1HCW/b0aIy+8+KyXSHUVVUMmbKexQYcjD4wdjnIO0282zfIVHWTheFealYcRTdXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oUO7IAy+cFbpS4tmA9D1sJyxMm0dpOZW7VlKVAzUt/I=;
 b=zTQSVm++nssAD0Dv37bq6YbsDQw3zimCHCbIh5j0mFYHI61BNrhBaHJ2Gb5vS7VmYYbwSJOQayAcZTXHeRPENgB0o3Hg2w0Y+wlWerDBxpNqofhj7X3ZOTsOEQBUxNAaD9V03OobbIbyWab0bhIYmhvuk4B0ThrZPwPwuUJdyx0M74Rg/sL+agGwMZzkwaptwCdHSelKSuX4rF2DIzgpJu5sCAXSFOesdqfRZPtc150ZYyqio7fMTI5w6fG+XgyBX3sJSqGDJheAGgxT05GFtQbc794EgpN5atIIqXLxHdOvT2WIhaUvGsmh+LnFEgD2xwg08OI+Rl1RqqggaGX3JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, "Volodymyr_Babchuk@epam.com"
	<volodymyr_babchuk@epam.com>, John Ernberg <john.ernberg@actia.se>
Subject: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmit
Thread-Topic: [PATCH] drivers/char: imx-lpuart: use interrupt-driven transmit
Thread-Index: AQHdgvHepBPH+4z8Ck6P1/2DDWGQnw==
Date: Thu, 3 Dec 2026 06:45:59 +0000
Message-ID:
 <PN1PPFAD8E819240FB132FD32571E662DE3EC4B2@PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN1PPFAD8E81924:EE_|PN0PR01MB8029:EE_
x-ms-office365-filtering-correlation-id: 5643dbef-9b28-4fb2-4104-08df5109172b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003;
x-microsoft-antispam-message-info:
 G5qmRTkYFoJuLaeqJEHAhTNcVAUvc9HZK7YRb3DmsPimHvg/Ogvwutr60D8WWLRUBCJIjNzmf+gyjZNGhsAJqd0cvKLJdT8A93NjiYC9b1nn6sgLRUHpqaLDWKKnHfEjFXHSTYWDcM9y0Xnr2/QhjF5DcBE0ZPn2gFmpzpwnGWbo5L3lEou79TG1T4CfRSvRoxtwjmLFgcSxLuVGdTEbqvyg2ioLKqCVo32X2OwvZW46XtJen0okSjJUI0CC+RadHuD3BwQ4hPR6iSqemmfmm3KsxoqtN+oLNBl7DSa7moyKkEBdz3K9Dr9WlBu2mHju9hQclZrupgYdX69Pv2AnXkYbhTE0paMSHzIsN4vQ1HEG/Nas0Ytz+k2YCp6GrMf/Fvaknutaa9VoOvDRuOH/9hw+4D2xZyrNiIW5wbho2HRfjSUHTW/Ar0tMXt1vnd74bU5yM6YovBJDHOdYVogVCIzdNNPwQaAzynU/zE1O1hXMq40hC2ZDW/0xEHuaAQIn5w2UCjCGbDAmmZ1X1iAXcrbTawqF3xS0s4ZYZFkGb0uEgNe15aTjeyTXgJw5NAD2oBn+ZBbSF2i8CJU366/cb/md2CraKNzCk3wEDpuTtIHxU9sLnttawfA8uc1g+yP782knkZPUBx8/gCK6a5YqtB1G4EKf5I+8W2OSMcdZwPSd/2moZIc1bzEidUDVX+hel9J0mPSaXJoD/zX2FH35bAYnzGFp/RiMUNAbwIREvaw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?AOIyKB5GUce4gXL5PLra69JQZj3143542kSRm5E6FKrq9vHSaNoWL3/2XU?=
 =?iso-8859-1?Q?Z1JHOenOHBlCx7lV77fYd7Q/hFOg2BIsyqofUmYQBv/yBAUN60iqSFqZ88?=
 =?iso-8859-1?Q?3tS/ZrpgQ9zEtUiR1JojWVvcRRFGF9cSZKn4fjA8SXrgfLrB8zSLtaP0sv?=
 =?iso-8859-1?Q?B8V9Z2c2kt2Nai+1WDf4ka8oWtm1UpVFB6KgEMt5qRRih+e2P1IdhIDvaE?=
 =?iso-8859-1?Q?QSQB2NieN4UQuEHPU0Yic/5KoGLegzBu5H1YcT0bXn8W916p5gZYr8r+a/?=
 =?iso-8859-1?Q?MAX/ItMnHvH1jFTOKCs+KAncgIGUbkJ193EITQJdykf04FY6vgJ+mIp3S6?=
 =?iso-8859-1?Q?494vJ/RjroWfnP+KvSf+i62GQqdqkmEfwWYhoKavF8vZgtSLGfKYnFEg4/?=
 =?iso-8859-1?Q?Cs6lfRzHP6/+g1kkRzY0REEz9ZlQS0C3Nsp0g9TS/mgZmqPsnc9QIQSDEh?=
 =?iso-8859-1?Q?sv0s4oalSDHoVu76fCWkIEii+tkiPN/q+OT8+84ZwzpPSfv+jGQbs2/7XY?=
 =?iso-8859-1?Q?N+EURxSxkzhdrakJvGvWmDxDImy/hudrm1onZhC/DjeDOvS3N2iugkliLW?=
 =?iso-8859-1?Q?00zioedEMXdPzQnkSWmjvqwL8PN0GqFco2QJpbBpGGO5C/BQufg0efT6nZ?=
 =?iso-8859-1?Q?1i8N/1wJ1HQJRfYAe602Rx2akO1dhrTVmKXwLThsIucDCYO4y2J4ycugAd?=
 =?iso-8859-1?Q?4SKHWkKDGZJqLZo8adwuQ8bgNaa13RlIed5DPi/TH0HVDRHjEK84g0+dyn?=
 =?iso-8859-1?Q?7AU31wKaCkZNTj5q4CRJ4Gwr+McYur/GC0cUpE5r9KqAF8ZTg85m+0a8Sp?=
 =?iso-8859-1?Q?4qRVVjxy8QUf+LoobvxeVg+tctk/AUI2D1YvGqyTJfWnEecwWaY3rosK7p?=
 =?iso-8859-1?Q?7kVcGzAdHP1Pvp1wVrUqFsHtvwjWuu57qpHdDwO3ajpvjvZZBqRFiWVeE9?=
 =?iso-8859-1?Q?53W1qj9WgO+oTI3hrcweKMwksUwCnpd1Z78TW9dSaZ4Eo0DgOb6BYhbUfj?=
 =?iso-8859-1?Q?/VBFpj9pVzqErtkjRzN9S638+s8v/CNsy5qYiIbytgI0UCTZwAwapDExIy?=
 =?iso-8859-1?Q?TxPOFfwQcnWvp4mwKtycg1ntaItCyHAdyNdmNZOiIPPBvdOE9rRxBXjvT7?=
 =?iso-8859-1?Q?DIr0kyDnPHDYxptXX6+k2JqdPAcqqFjfkXB/QF+yDyI7VSv7u/mNwc+cwQ?=
 =?iso-8859-1?Q?RebaCW95n0tqNplPu+AQtY55rU3Oc92Tmufc36QOI9ltp9gtTv72rapyb3?=
 =?iso-8859-1?Q?jqj9ND5urhY5ei1nigoNbGj+wR9w9tZmX+iSaP0INLvSHRQBocYZRL5cGO?=
 =?iso-8859-1?Q?tAsyGO8qnqdhhQ92stI+09N9jjrw3GI6mg5DxXxI97MTFBDo5++k+Kr1dx?=
 =?iso-8859-1?Q?R8Ahkk5cPSLa3c5REH0V7ZDh2/FsXHlSKAuk4R4FkhKhpRvLPu86hniJ4L?=
 =?iso-8859-1?Q?zJilv8WJy0aTe4frqc9gqtQjQKQjcZEwSGI3cpPpt4SGjo/um5o2odqlyk?=
 =?iso-8859-1?Q?hU4PjM0OlRZbT62FvYNpxpFGdubzINLJIlIgttk4tH3OgyqbnyLFfCohWV?=
 =?iso-8859-1?Q?hZKRRCkI12XeOX5Ud+y62hcfsWodxnE2YK/zQEGHL4lqMf+ddI0WGeI4G3?=
 =?iso-8859-1?Q?+tLDHlzhgDBkZsfXBUKKjAPwCbDQPTNO5lFcX4AxSpqCUWYkFN/hUUHMrm?=
 =?iso-8859-1?Q?MnNjLWygl4zpOl80s/hlb5jQwE9FkahTUScwBf3DrJleEQrR4xnqC8bfcr?=
 =?iso-8859-1?Q?RqPjSnpHF8DKk7dC3Sjs7Y6e/ihUAECb/Cy7m+Onnb8yf9KZ7sL/rZjr6Z?=
 =?iso-8859-1?Q?juQ65OfZdKSTGif+bltdmhcgGOk1eVw=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	M94DYUJj54Bs2x/qn56aUYTG7WbPvHrxQCcQAY922F1xMefrYF0H9+FV3bqnp1zJ92D5y1ggpxgLqNJ+Qx5oH7fTyRJJqMS7NAPyBooCSfbCCBPKdN1Ci4+jhdwCjSieWS0ME9Fh7f59ZtnBuAH2hckresZ7k9dVaetYjOS49AzsfanBImW1M3/ekSuh5lJO6Jm1uBmHzqUY8j5BWDI3AfsSSx7sAthI6gWpjvoCZsAyZvyTd93A8oOFljZO4fuCQrvVPGtAzHQQezmGVLcwG3rAqzOe0dWq22u9N1NSiGI/9LddijcVFPzQkrm38SOoug3j7/qVVY6IZJgfVSQHow==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	2qLMcRUOvqVZ4xyYhyteqB0az/XV0+0sPTdbxLXxtP/DE4gw1WdNQEhznj3mybdPCiAcAAP/2q2fYGGw4qaouZITGMXxrmzle/oPfhSzG0jZo96dbhiPbK70kCql6XnxCters6UCb6n0EtJLJ+o0y7Gtha2q0rybmNtW6Ux/qopuaKTkNTWOktpzQAlmx9ow8MnBV0IwCBWlks2WszoPUSuL0wyT+7hTSfWPSscio8DZVFAeThd11QoSeT4txD6a3N4M1mrqaK3pGHc+1B8al+BVYej0mJzeShZ2w2M+1DZOB94Nr4hDB/cUM85zYgZBIR9+93db/5T98B3u47YMDxA7QtQwjkFfz60E/WXbu5XS69U3sWS0ro7d66OTazxsDX9NEBWR21RYZxQAoh+hDLgOB18tLq9VZW2vLzGIU9YXJhu5RGAvQwPRhEocGMnRhD24fy08JqFGFgKaK4HuKYrdywVq8rTetJ24HMfyJeofASMbcSpr+JQhg9WJpTCp5/6Z4IOZe5k+dPY29Xjw6n/OL9N6uruGMbaoNxNv0XJ8/SAEaewWeIfRJGZRiCBIkJQ0nerElsx0iWdjF544WJ2st8Ntw8F+R6IlOFmeJw8=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN1PPFAD8E81924.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 5643dbef-9b28-4fb2-4104-08df5109172b
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:45:59.4569
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yTVxD58RsJ5zEExu071Wg52usQyh0LYxOnkd6d09vOPDGJOHRHqF58i/tllcaTZ+lomrfBIxZlx3m6gQhGGT2brG0N73RM8rvAtyPYHutEM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN0PR01MB8029
X-TM-AS-ERS: 40.107.57.116-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30358.005
X-TMASE-Result: 10--2.363300-7.000000
X-TMASE-MatchedRID: 7lnRtf4KFAwq9lzRfJe5WNcjNr80SqOVfq7xWexVq1z+QhABknJfPXdz
	BI1g/lBgeLbIdIgehmztth/T6kFT+oqWhQKvNixmnRTJpY7VAKfriyrp6Rgprd/66wd3jiH4VPi
	5ynFTclQTNRdS/SfTvG/Fp5Mj6NfVcJ5HutGz4wKDhqUecocKp4QqSf+DDBcRqZlPA2f9lnaLz4
	gav4lvdTKT8fDhc32NYAJCe3YZT9T+9dw2XYJcwOT5AnjO7TXtUd1JKREWJmTW6I4Shu1jquihC
	Tu0kel4rOgtKN46VjcLgXaeIFHdZeerSjt0aAEbgngGSNsNcydaOxpgjiWHdYsAMg/4cQi8qqzK
	7ijvP6FE7U7RiONbudc6x022E23J54mqM5qAVssDrPQBuiDNRQ==
X-TMASE-XGENCLOUD: 389dc134-276b-45f0-ba70-95919bd8c1f7-0-0-200-0
X-TM-Addin-Auth: T8en1pS02n+u3a6f7l/cFzsOGXePbRHYfBiUiezsaktgkltbRmixzc2QA0q
	7NsZKYZqh546sD+L4G92PVCpNgMssyf07u5NT1JU2M6HNbmsQaclud9ZomXWEgqJDd8Grn5BXgp
	fVHTtEf+l5DSY6IDDgdvVG6bJ9N2MuoAGsqlnbvU0aZknyZHBZQn/PGQd0Wv5F4E8al4FiTrMBz
	Dkx4PmwNsRaTsFffKwhq+qtY8JhnM19ZATcHHZyIOwNH2WFmwJTcDH4Q4SrBah5rAKqePFpNN6N
	XzAlDZXcAJD4AAJbId3OUiej3syW+qMB179eCxDJtoDfZ5hhbsY9caJToDSJ5JTAt6Vzw9XVeev
	IzO0=.J06YrNfiFFLOgILHhIBtV8fDcOBKDuKl8hPbPdRQnQ3FeQ9xBRzRT5lMFRMgzKL8u0Toe
	UGafqtVT/HiDRl3B7aUtDIjp6r95hcyYy0bdC34Y+3wZd2xQhBfPBA+9S1rOYycLoRJC452iiYO
	vA/AUh6DuVmlRBbASTyql729IVdX5MTN+D+J+NQvuvY2nMKQDMz7dbyFcAy0cuvt5K2amuOYT58
	WL8uYHGTyRlUrgUwF9w/OPLQDPHp5x3LBZSSSSKoPugGhvh7TN/72rfjyqhRuCtUdOxX3DbLj38
	CEMNCeil+v2B8HwMiXufOgbWsJukZ74KtwCRgYJUBjdkgS7g==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: A1372B12279EB142E2966E927F4816B1
X-purgate-ID: tlsNG-c1860d/1796280375-D6D4087B-546B9C68/0/0
X-purgate-type: clean
X-purgate-size: 2724
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver handles the TX interrupt but never calls=0A=
serial_async_transmit(), so every console character is written=0A=
synchronously. serial_puts() holds the port's tx_lock with interrupts=0A=
disabled meanwhile. Each console line therefore keeps a CPU spinning=0A=
with interrupts off until it has been transmitted, which takes about=0A=
5 ms for a 60-character line at 115200 baud.=0A=
=0A=
Call serial_async_transmit() once the interrupt is set up, as ns16550=0A=
does, so printk() only queues characters and the TX interrupt drains=0A=
the buffer.=0A=
=0A=
This requires ->tx_ready() to return the number of characters the port=0A=
can accept, as the serial core expects. It returns the raw UARTSTAT_TC=0A=
bit instead, which serial_tx_interrupt() would take as a count of=0A=
4194304 characters. Return 1 when TDRE is set, which is also what=0A=
->putc() waits for.=0A=
=0A=
Fixes: 44e17aa60d47 ("xen/arm: Add i.MX lpuart driver")=0A=
Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>=0A=
---=0A=
Tested on an i.MX95 board (Xen 4.21 based tree, which adds an i.MX95=0A=
compatible entry): Xen, dom0 and three domUs boot.=0A=
Build-tested on staging for arm64.=0A=
=0A=
Example of the stall: with guest_loglvl=3Dall, each=0A=
XEN_DOMCTL_memory_mapping call logs one line. Timing the dom0 privcmd=0A=
ioctl over 16 s, the call took 5.66 ms (median) before this patch and=0A=
0.071 ms after.=0A=
=0A=
One interrupt per character is enough for a console; using the TX FIFO=0A=
depth in ->tx_ready() could follow separately. When the transmit buffer=0A=
overflows, characters are dropped instead of stalling the CPU, as with=0A=
the other interrupt-driven UART drivers; "sync_console" keeps the old=0A=
behaviour.=0A=
=0A=
 xen/drivers/char/imx-lpuart.c | 4 +++-=0A=
 1 file changed, 3 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/xen/drivers/char/imx-lpuart.c b/xen/drivers/char/imx-lpuart.c=
=0A=
index cf034d7ed062..469d791894bd 100644=0A=
--- a/xen/drivers/char/imx-lpuart.c=0A=
+++ b/xen/drivers/char/imx-lpuart.c=0A=
@@ -98,13 +98,15 @@=0A=
     temp |=3D (UARTCTRL_RIE | UARTCTRL_TIE);=0A=
     temp |=3D UARTCTRL_ILIE;=0A=
     imx_lpuart_write(uart, UARTCTRL, temp);=0A=
+=0A=
+    serial_async_transmit(port);=0A=
 }=0A=
 =0A=
 static int imx_lpuart_tx_ready(struct serial_port *port)=0A=
 {=0A=
     struct imx_lpuart *uart =3D port->uart;=0A=
 =0A=
-    return imx_lpuart_read(uart, UARTSTAT) & UARTSTAT_TC;=0A=
+    return !!(imx_lpuart_read(uart, UARTSTAT) & UARTSTAT_TDRE);=0A=
 }=0A=
 =0A=
 static void imx_lpuart_putc(struct serial_port *port, char c)=0A=
=0A=
base-commit: 0f5037b465b647428b66ba2d413f44315d5b97d0=0A=

