Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50366606A331
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:08:19 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1539382.1717770 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeR8N-0000D5-VL; Fri, 18 Dec 2026 06:08:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539382.1717770; Fri, 18 Dec 2026 06:08:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeR8N-0000Cy-S9; Fri, 18 Dec 2026 06:08:03 +0000
Received: by outflank-mailman (input) for mailman id 1539382;
 Fri, 18 Dec 2026 06:08:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Edwin.Thankachan@electrifex.com>) id 1xeR8M-0000Bu-1g
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 06:08:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeR8L-00GTSx-Ay
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 07:08:01 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b24cda3-e002-0a2a0a5209dd-0a2a45069ed0-34
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 07:08:01 +0100
Received: from [3.110.59.161] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b24cdbf-195a-0a2a45060019-036e3ba181b9-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 07:08:00 +0100
Received: from 52.101.227.105_.trendmicro.com (unknown [172.26.73.106])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 37C09C000841;
 Fri, 18 Dec 2026 06:07:59 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.105])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 91FBBC000429; Fri, 18 Dec 2026 06:07:52 +0000 (UTC)
Received: from PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:502::15) by PN6PR01MB12217.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:2fe::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 06:07:50 +0000
Received: from PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::62a3:daba:4028:455b]) by PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::62a3:daba:4028:455b%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 06:07:50 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797574072.597000
X-TM-MAIL-UUID: a75fd90d-254c-4906-9628-7bfd31e0c1ac
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cv8b1OABgNp6YV/6OmBo86ldl5BTHmg2FShRz9/wCXhbiO4T/qXnBl3/d/zwphrhiMstHsCjEkh1j9oNQA/evfyMFPgJfCicfGHs44fyCrMNyjmt8s02vLQYIE3Ov3OrYAXW+vSA2Dgmo7T7DLCou3I7Z7f0ntPIA1q1th0lHONbTfZG+YWJK2wZdJe67Hh9V3oXInFALy3lydNMVxQ1bGkEruCUf7Nz/4Gft7ye4eKYbm1Rmaq/DSb80SY5lcXkLeoAw/eUjMi2oPE0lDanXwNHjBs2fteoN+oWcIIXn0yhmB6unVnw9RbrY+g/vdFBav8eIFSDw4nlTfWoqhqndA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SBs2qYrJ1LNJX9WfrJdoHTWAboZgPCifjvdMri9PCUA=;
 b=K5NA6+vY4NL8mrQgqR1zEU97eGJP1RneHHxpZ7FlqhiG/gb9XUOgsKkh7OkZoO6BVBttvEIZn65XjZOepimv6MDLdfiWqWG2BjmCwPR41rbmNUzlQNdhFbKKFLKvEeO89U61lgkfa68vS0FzSHpxYuh/agW/RdoknL3phcr74sm6MflejaQZ2eUlFeBHOVfRZlAD1EVXp+quxxqHxr03Ux8YGqQohOpL4Jh3RDTcoe42JgDUjpvVtWQsvyuRQRFl5aeZ8SE/Om7VXj0DIt9KunAup6rpFNEFWRPstJm3W+MiNR2Cj9LfUXCIyBU0woWq6NEdY36IEBHSc10GobqQLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>, Xen-devel
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "Orzel,
 Michal" <michal.orzel@amd.com>, Volodymyr Babchuk
	<volodymyr_babchuk@epam.com>, Wig Cheng <onlywig@gmail.com>
Subject: Re: [PATCH] drivers/char: imx-uart: use interrupt-driven transmit
Thread-Topic: [PATCH] drivers/char: imx-uart: use interrupt-driven transmit
Thread-Index: AQHdjrAgNoVm0tJRUEqRA44mDjM9PbdiTfY8
Date: Fri, 18 Dec 2026 06:07:50 +0000
Message-ID:
 <PN7PR01MB791051D115068258DF5691EB05EC5C2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
References:
 <PN0PR01MB9221AF3861CCF77DCB6ED21CFD5C2@PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <PN0PR01MB9221AF3861CCF77DCB6ED21CFD5C2@PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN7PR01MB791051:EE_|PN6PR01MB12217:EE_
x-ms-office365-filtering-correlation-id: b6f8bedf-06aa-47b3-b1b9-08df5ccd3f0f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|38070700021|261028144727099003|10067099003|56012099006|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|22082099003|18002099003;
x-microsoft-antispam-message-info:
 xnyoUsgfjs6WUazgxghJZlsjVGPY0ACB/YhAM5iYDV9oZ9QXp8dlNbOq7g0G509fWM/FLouCaAtUtdre03FlnP0e2eGabjFSsUEOqDQzOktIyO57Qh+8P7vUSiz1Ow4WkMJwK1N1ZQcocow9hliQm8TEcXY0xiqswJD86Tor98qpY2XOoN30WvVoO+46PG0z3RD34epa/ZszfTEknK91U+Fin+LGCs+ys2VhzAMiRWJgUcxrxp37mmcO8ExYoADn0OLtPlAvopMniEjAHTOv1RbnfA1lqsCOB8+0S0zCalt+Qm8fUtQPht8jPbEEWx4qHPBbIpK1h4liiOrnonHlQtI4dTtXiRryUXgZQlXPHOQumfhXmmBSD9URurCPoqO5ZSps7QXWnVZutOjD5oBBQnhc5PuOEJpCxy48g6DDxHtUkYidXiS0T+ifUnAB9PAAK2Iel9O0YbsVBOacXwzAsdkmGv8oVirf0LqGx+WfAadIXCnQzK2gtiTSNxvDUmBqMrw1UYLIxcMFM7x7ZAhe42yZCWy4BEEQfcGVkCUVNm1GIWy/aNlOqs02fXjZNWMPGkxjCacg0ckOwgFo2z7gay0qB1ILAOxF1NDslJbe8D0lTWdYUIVNMDEaEQ0SP0VQMY+vaZQIVQLG3Sra9Sm4nzGuDvJSljEEG5KQbTSl7uA//EP+UX0h5ZVY8BdwyyLU9KrWFyaBQQ/zKX4qRc9xO+dnZIU6ziwz20fuPuK8jrY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(38070700021)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?BdRyaAyCqwbeEreexGzIE+eVDiCw/vhZ6ZUJ25eUgiyxuBz/zxD2l7utUa39?=
 =?us-ascii?Q?1+eViCz05NN3qeKL3D8N7Lo95d8c1JM5Y0CMbcqgn7t7dXI4YajJOMZ4+EJZ?=
 =?us-ascii?Q?tRkNEewhy1MbneVwCfMSrShlw+EOcKzEOOmoOt4/WSgniDtHM77E+yRoktuK?=
 =?us-ascii?Q?v3qBtNV4nVYSyLgCrYvh/HLaKvcGrhGNCU6HEr1938Kkz4ATYQzbCbn1HqHb?=
 =?us-ascii?Q?6kdJP8FfLEwMQWvMFFUkuS0gGQu/ouNROBrFZU2ZXRnAi2hNsEd3/kFnB007?=
 =?us-ascii?Q?hc+Ypf0m00dn4fXVTAxkSNM5rWyfHXngdwidwA3YGIzAgv7Oq99LOscWzWzL?=
 =?us-ascii?Q?jiWP9UyjxLEVLn1dPgij7HK7N2LY5lNI6t/yIonW0iJCVRYZp+9YOWE3vHov?=
 =?us-ascii?Q?qHzeT96tCmCQqQrsVNWdu4H9HMXphKO8bPi8EWWLsFsNMnVlsj4hK6pUGW3X?=
 =?us-ascii?Q?Z3vseC74a9Q7Mu6BiSjH3DzIghTBuVkoOFwy6hVbDycs4MPfA46aNpbgvOHY?=
 =?us-ascii?Q?1+7aGHH8XhSoVP2UPb1gt5uzlE5voNU+DAx+MLzo2USNDefD3wXkZMDhZOvY?=
 =?us-ascii?Q?0fTlWOBd9Y28rOw97K35+3dZTUv7pt73tDUM+cM0qNSleac6dQtAIkFBi13g?=
 =?us-ascii?Q?hv3chOCNRizQx8cJYrFfeMtPhawL54vI56Nu+094XNinAvXF8nd0JIHDC37Y?=
 =?us-ascii?Q?/yr7+cGn0plGwUP2PvBNQQ7vfwkn/XckZxWfLrwRsVQ5umcl5vmcbYSPhQki?=
 =?us-ascii?Q?qHPiTKhk+s+sQPPZed5VnZWZV14C1SjJ8FKUXjSHgQU+oycA9YlamMyMKfCD?=
 =?us-ascii?Q?QDAlGPf+RwpBhUtJswQHxb5Ng/xje9LaW9r192HbPmKwUlKStIAqH8jEgSmg?=
 =?us-ascii?Q?A3U3e4jfddi052kGqnYdq+wK384ODJUrCl758dQNKNOloWwMPIMTd9MJUKMP?=
 =?us-ascii?Q?aCZRaKF3Uuey82eb7WMT4qGp6VPthlN/qCgWuzgdKJK+40QaftxYVzdNch0d?=
 =?us-ascii?Q?xl5jfu0VC9GHHhrpLkXKcsbcCMU5rXi50Q4WPzbN2JE5VtdS19H41A20CJGb?=
 =?us-ascii?Q?FC94nv4zzTWy7PrU4FjksBY/AM47gAIVG2ye9XMO1EoSERIwODG8S15XyiHk?=
 =?us-ascii?Q?d/jzDhTDPGt7rbaxTQwfZfd+0zpnL09VYzH3JbnL0YffmvcSyeErf9RE0PZ5?=
 =?us-ascii?Q?dH0VKQS4hTK5zTX0ysn5NPkUFgbOSEHHP3EObf5I/JdrMkBn4+RtrJlc6iCx?=
 =?us-ascii?Q?mb80NwZYsHTU28R1j4UhBqSOksHozcFaxI/hvt4nDcJlz69nCGcVAmr7/DLH?=
 =?us-ascii?Q?U8EzIbyyI66isQThE1nMDJgtYklT8tG22j/uVs0iD7PHqyJIVQPuE/ZrVJZi?=
 =?us-ascii?Q?o2lcSby9mDGh5G+0BMfEFotxQxKRbXCNFIyalRFDs6NBp8Yt5SVhX1+ctJ+6?=
 =?us-ascii?Q?ockbP/ufRNk+KnU/Ba9IVxQ8+ZCPdSXUJnHipaCCcAipXlpWDiQbslNLNOXt?=
 =?us-ascii?Q?w6Xm5JIfduVeJaSw+3z7IkTBurTbvunvgKNdGxDV5bSZNKqCWiZ9aL14GSmV?=
 =?us-ascii?Q?r2JRvzsCL/Iwf0O4/j2QQLL4TtlsyvB8/pYQKQJOO8Za1XxfFW1/d4RAv3Sl?=
 =?us-ascii?Q?a+ykxPpNd4BB+v5YxY7Ma/8Ui2dTLGQ/NhQ+eBaIboBhowM2m+5LWKMXC4kL?=
 =?us-ascii?Q?HnjRArAvPLDYy3fz1fuYvyGrLRC3ssHoeA0wevtJ3UYMgPKm113YCLq1aLC8?=
 =?us-ascii?Q?YCAVuEzOWlg6ksriXJ8iooT24IWs3fmAoUqNsJQ4i06Pu/83UNI4?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	RVPZfFR+mCrwi0VrAZ0x+5Y/9FLjqFHVUIolQdhsQkb8XdJb00zTuNInm7p0WdDsIq7cZgNUijiOI6ij3lsdgw4k82qEWd+PWIGumqSjbsMTgdbEj4W9ZgAn99RMvnMaAx6UBQR+QTQ7VMCJUMEehAI/fTH0oz++nLt1XAAgF+pMZncH5XF3SIoqWRW9F26zdSL6wMqQqECntiK2YDvJiicDRMOdRSQv/yxrJosZ8OCd6d2a3+w8Lxe0vvklzSteR3PdeSp8V47CKRqLgAuarTJbvmnMRpVUKRrtOxYUa3GC2/7FtWiI7AZ/MLnuwUBiq+z2eQNF6sGJkcXXoG/eow==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xrUvK+YSEZY+XxI/j3G2CA88eEyUABclmsfqzXWEmufSSgozrfEV/WQW7WBUB9BJ6uko0FwlkhbVvZachKHPADJORUP9mOt9KnLYFbXyGfixO2XJP3Dba5H5Dsv8UDvLkdiM8XmkBhYSi/srmC3dlZYt4mTtHd1Rguq5eGiVIj3jBoWAvMSoB8yoLjeNdkvmyIc2luLHtJuCR5QS6TIZhKUjSWKNKmt/ZAfUmsi63eWPlYZvX2AibaXQMcma6PC21v+DDRA3JWBi3+augxpw/CZukTjARL1fUUvUw/CFXGYcnrTDem5fsZCNVd53LAt4sJMVkxYXNHQSBaCmsDRXlqaoysy1cm5eKS4vkS4XfBgBj3MZlgVl6zHcFvt8RbvLxa3RjFUCpSnvTKfeuGVsSF9zQDaLnF+bmSqVQVq+NBrsNgwLBAF+ENTccboD3bLm2B6iOEvinajyZS/9gTDZeBNW+NA4endsxI3ofy4aqVY8Pwy8+FpBFHFcNG7sP0o0iVo/eDewO3Dcy+P6VzR6502BWt3n4q5i6rylHHluCpRJRXdtEiEDDksPXwfVV4dhNZipI1hRQsdPVDXogA21KGES1HM5BINi8jUnIS10yHA=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b6f8bedf-06aa-47b3-b1b9-08df5ccd3f0f
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 06:07:50.5695
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9+lVIhxv0M6M9kUie7/+jdb7gpPb8oYbQqXip43+q/EL+wqBrh+fLHBMcTkJcRCgOOs7Hv5QwYVQqfYz4Ot9eRG0qvCwFB+6TO4U5ffIFUo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN6PR01MB12217
X-TM-AS-ERS: 52.101.227.105-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30388.004
X-TMASE-Result: 10--5.684200-7.000000
X-TMASE-MatchedRID: +f/wAVSGjuhTzAVQ78TKJRhvdi92BBAu6YqtscC96xeH0MMI5nuArRmV
	/0Fs2be4NSKCnCzENdsyo2y0hacd72ychE78+cDj9JNGx29afWiQKI1UMqfu3Ohx8G7lh2rgTpF
	efx3hzlY0wUXjpr0ztLcUPTda9grjbPOoHCeKl4xzoxCmHXb7+o6Y3KWHZUQHZGFgboWLscjEfC
	r9GIfl6VtzIOiRIwELX0yCxleP9igWmVwQ4nb0sBkPtuOr7qUwGfYM6pQwWy94MCaOUDLFfZo1P
	Rr5Fwp4wuvocj5sdrm0XIQ6FFtGKvBowhexpCYwES46qCSbf/XUc4ZgdtFwAWKaajCLWxID9/Ko
	qEGR9U4lTScbe2l74JsI6K9TYesL5o4up6otKKy0OoR0C/kHnlbFvatcFYtXPUIiItyGuK3upYh
	xUUjrs+CbsYTVqXMj
X-TMASE-XGENCLOUD: 1b9203ff-59b2-43b6-9d7d-ca3c73cf3d07-0-0-200-0
X-TM-Addin-Auth: Ed/VahISufEXBzwlbTVGy+F4bIwyHesWiTC0cpL7XN0C3P1g/Ss559tGwsu
	UtR0sFNn50yunCbk694OadhcFLEpzjHk79eTu6QBAr0oN7JGrvxSQbxiZxqr95L8xSGgDzxe1Cr
	Z2Cskj8ntqZMsBLWlwn/bkmNFeddvnhDPATj9k8gtsUNWrN/gyLRKtCheiBaaru8q2dCInRI1VM
	SklAHrJiXcfKvTObr3dl/QsgWJDEz701a07WMSOd5ahGRGYPy+po9UImrlPDesSOIcHw2jr44O/
	0Xz1W/McgaQR4MSgl8Y9T4xwlBDVmgNTHIY9WcBwd6ETXVIcXTb0wzOiX6hRG2UDcgvV67fKBZh
	3Xhs=.3MP3IjmCqtkzbCEPsqecuk5YzABdqgrnT6PUT4iOu+k+mSRj/7F9+iB3C+px7JFNEICJQ
	Y9Qz9IUoCX/ErAKEMRO0VkB+rRjYEvItdeG6W1S7Nb7eSESMVU/tqh7KK1YZcd4HDkStszJCbjW
	Mkwhg9WadR0XyqHq4iNUa0843o3TDeZb840Udloyhe2c5PfdLrOI3WuLV9UEndCxlDzGkdL359l
	o/bcUdqFZPST1XKB161vith62DmxE6GfySIKsCV7PmMlLnO/wZIERrxk6p+lD2WhbFnFWQ4bzM3
	2uO8pZwRgt3ZxVOSatkwTvN9WerfZsuibG/0KidX027gxucQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: B24B8BE0BD58EF21E49E46883536D1DA
X-purgate-ID: tlsNG-16d1c6/1797574081-F7CCD77B-97C709A5/0/0
X-purgate-type: clean
X-purgate-size: 2493
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 05:50, Anandu Padinhare wrote:
> The driver handles the TX interrupt (start_tx/stop_tx and the TRDY check
> in imx_uart_interrupt()) but never calls serial_async_transmit(), so the
> console is always written synchronously.
[...]
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>

Reviewed-by: Edwin Thankachan <edwin.thankachan@electrifex.com>

________________________________________
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Sent: 18 December 2026 11:20
To: Xen-devel
Cc: Stefano Stabellini; Julien Grall; Bertrand Marquis; Orzel, Michal; Volo=
dymyr Babchuk; Wig Cheng; Edwin Thankachan
Subject: [PATCH] drivers/char: imx-uart: use interrupt-driven transmit

The driver handles the TX interrupt (start_tx/stop_tx and the TRDY check
in imx_uart_interrupt()) but never calls serial_async_transmit(), so the
console is always written synchronously.  For every character,
serial_puts() waits for room in the TX FIFO with the port's tx_lock held
and interrupts disabled.  At 115200 baud a 66-character line keeps the
CPU busy this way for about 6 ms, and dom0 console writes wait just as
long.

Call serial_async_transmit() once the interrupt is set up, as was done
for imx-lpuart in commit e1b61f9f54f7 ("drivers/char: imx-lpuart: use
interrupt-driven transmit").  ->tx_ready() already returns 0 or 1, so
no other change is needed.

Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
---
Tested on an Adlink LEC-IMX8MP (i.MX8M Plus) board with staging
bc0508cfb9; the patch applies unchanged to current staging.  Writing
66-character lines from dom0 to /dev/hvc0 took about 6.05 ms per line
before and 0.15 ms after (0.12 ms of that is the shell loop itself,
measured against /dev/null).  All lines arrived intact, and debug keys
and console switching work as before.

 xen/drivers/char/imx-uart.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/xen/drivers/char/imx-uart.c b/xen/drivers/char/imx-uart.c
index 2dc531a84e..ff1912c640 100644
--- a/xen/drivers/char/imx-uart.c
+++ b/xen/drivers/char/imx-uart.c
@@ -86,6 +86,8 @@ static void __init imx_uart_init_postirq(struct serial_po=
rt *port)
     ucr1 =3D imx_uart_read(uart, UCR1);
     ucr1 |=3D UCR1_RRDYEN;
     imx_uart_write(uart, UCR1, ucr1);
+
+    serial_async_transmit(port);
 }

 static int imx_uart_tx_ready(struct serial_port *port)

base-commit: abfac67ceddcd55ea2c6080e40fbdc77941f4fae
--
2.53.0

