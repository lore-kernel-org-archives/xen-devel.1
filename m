Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE97606A686
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:18 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1509503.1702127 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfF4-0005zo-Kv; Wed, 02 Dec 2026 07:59:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509503.1702127; Wed, 02 Dec 2026 07:59:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfF4-0005zh-Hi; Wed, 02 Dec 2026 07:59:06 +0000
Received: by outflank-mailman (input) for mailman id 1509503;
 Wed, 02 Dec 2026 07:59:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xYfF3-0005zZ-9W
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:59:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfF2-00Gwiw-87
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:59:04 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fcfb9-e002-0a2a0a5209dd-0a2a4501ab7e-42
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:59:04 +0100
Received: from [3.110.59.178] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fcfc6-5bcc-0a2a45010019-036e3bb28cfd-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:59:03 +0100
Received: from 40.107.51.99_.trendmicro.com (unknown [172.26.73.106])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id C628CC00056C;
 Wed, 02 Dec 2026 07:59:01 +0000 (UTC)
Received: from PNZPR01CU001.outbound.protection.outlook.com (unknown
 [40.107.51.99])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 A96ECC000438; Wed, 02 Dec 2026 07:58:57 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN0PR01MB6492.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:75::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:58:55 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:58:55 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796198337.693000
X-TM-MAIL-UUID: 3ef6d6ed-c4c2-4ef6-b077-1f6f487de425
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iN6MqpAC7mRV6F8r93fOBuiw7Hmnct6CYPagIzHZ0hhpQJiF8YnRXk+RZrVbX2Kc2Mu0cg7Vtoc+HMzsq6x2SkninUAbD1AdO4yclJ1EWlVCFIIX0+2DXZo8A1nW3kV1OF/WJ5EmsvbdYNoF+0pUB6rB/EviCqadcvfWvMXFB+COYBDS4C8BbzAHNkwl79uIP77JYzl5DI5F3GGq/dTsIbn1zGfkiNE/94oifBvuexgLWI6xOEVZsUGWU3OYAmKlNSwKPd6jY61zITmRHMFMFOI2RS5FBRDnGXfmoAS2hKqbFJe4h4oWHd27FyBClQmpEVcR1b8fTNxdCDegx8+zmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fqEamfCI8ySwwZq5u4Uj7Co+lw9RL0l4LOChaSjlDhk=;
 b=dKRch7KC1qRZiNlbag3dGMsWhsGxQCfW/B/2B38GJ9VJ2C9ZQzZWp3jJbvgCCuwoEDs5+r93fXZK4z60hxXXbya4MoXV460j2mSnGHrythdOhlVH6F33kSJrWe73B8w9ErEYPnVNtlV1f9zAMGKE3Y6aZVh2R02pVDDooC9M0pSYWzTOSfYE5G5LKsWl4xlpV46PITjXELtN8KAhTX2jhkpWt5NEesy7t5/cS7ISpup+hwNmiHTrZ9ynmIp6Z5+GJsmzGFJBxrrGzLUGdpUlQ+1sQxgjALdNMEhw7TbXOIHubjgySeyMvoyz4OhOsv62Flj39lTVB+Tc724pm5XLAQ==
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
Subject: [PATCH v2 0/3] xen/riscv: make machine_restart() reboot
Thread-Topic: [PATCH v2 0/3] xen/riscv: make machine_restart() reboot
Thread-Index: AQHdgjIcmnAfdNs8rkS6gEDB62fE7A==
Date: Wed, 2 Dec 2026 07:58:55 +0000
Message-ID:
 <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN0PR01MB6492:EE_
x-ms-office365-filtering-correlation-id: c7e1c46a-a62e-437b-71cb-08df504a1d08
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|38070700021|10067099003|56012099006|261102123227099003|261021123027099003|261021135927099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261009223027099003|18002099003|3023799007;
x-microsoft-antispam-message-info:
 cZrtU4c2/zwvxgTZUugEWH3NQNyvxxZ+h20auzCUeMt5M06Q2aiQLyRenyoc1XcbYP9VicxAXOz+W5wI40h8v23rnauZhDI8vM9YMSjViB107bLkwiwIrm3ukV0vr7+1OBoeIsgxH6JUpfZ6dIcRx71Vbu7u24KvtJnppbNNP0/cdcLvxKsv+cQ1n8X4+HmlmYHvFPBNmUhjNDYZB4RrV0Fc6lcgRrBWZdngzABul0X3hXnVCpC1MfiL5ByFkp8Aw//ygjL6/AUashdQIUSTXuTjrcdGyKGKx0D6yE0KNXdpY8/HDoHg0ZGv/x4q4UOdns10WP1nRaouIF7Aqjt0CWSXBD3jja5ZaQafK8qSE9z6QIhgs1W9m9Vjr7E9quV26csty0Ns6s7582q2831ILMG37AJaAENpl5HA+ChSKuFKdVfx5+P5LOk4/2WIAqIWD8T7JOHnsDjMcG7ur5aVdqilBdBzZY1qvJIp76rbrnzm69iQp4g9uusuUhVT6PjMNJp5zz44yxs+A3Nz/AcTlyReVgUQ/BtCAqqxsojggmTtT6Aj3eahHJWapIM3ogmZye4B/LVivqGtl7dTD0y5jDfy6PvmXPNGolysafDQBrKd5DyN4luvhA5LpaSotlXZRqN0XWxreq4NZsMoVPSFLMbdZo9CBqtVZrF3gP9GKZM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021135927099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261009223027099003)(18002099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?g05cAbdMiItWACwhrKiJ8RG7twEpzlvt2KbVLH/hEnkzNkW+dHlZPR2+xK?=
 =?iso-8859-1?Q?HgYlMoa9eRWUU+qwe7VCeqMyfbx7s4Qpt618ibYKSyQ0Km5FDqh7l/pEG/?=
 =?iso-8859-1?Q?ari5pdjjcsqc4x4RmXMJsBRsdGO7O1JnFPuF28/hXQizWv2Y8fZJwfcqnv?=
 =?iso-8859-1?Q?75DroE5Lx29+5OE+yoEJNqpRjrweFlvHvjAABktdBtJ876EDbbiZx7w40d?=
 =?iso-8859-1?Q?amvt52CTbrT7zzMIzTB9V+brv0WvxxJ8vfrBbIxBUlET217EvmiyVgSN3V?=
 =?iso-8859-1?Q?OJHmHI90JRgxLRI290Eh7I6SYuzW1WNmZ+32Fg/x2iZ1ZFYUGy78W2ZxzQ?=
 =?iso-8859-1?Q?dfJkBFaQ5Fr3qciiahdOAChWyxpcYjyoPe5W//spqwLGWYrg97lCh52x2P?=
 =?iso-8859-1?Q?xsRfoZ8q/shbcX2xnTXg+pWZKZ9wKn0+61N5yAV/3W5J7H5AtiCS/ZtFvf?=
 =?iso-8859-1?Q?jVjCql1AFknXvfRQfu3XRTcezzSVK1sTVAqevptuo8JrpFWNYpNa2ScSA9?=
 =?iso-8859-1?Q?r+/qX39NCklZhPLnrJ6s95oyYruwp2wwDKvAkVQZolwnNpA2w5xN1WQb2e?=
 =?iso-8859-1?Q?zocJhGZSuuED9rTK1FekX7lKxrIFnFZ81Y88l1/LXAXunuxkkUTgIMFsJO?=
 =?iso-8859-1?Q?KGoFnuLAiL+kgh1+5hWGAvZ+5SFdvCzmddyt04f+ZCDVXny8CUGkRLGTq3?=
 =?iso-8859-1?Q?hIjEIGsgcs5cLFrOtpz6pvKyedGktUOo5Xby/GixVnMl7mI1OoOOanZ5d6?=
 =?iso-8859-1?Q?0ZYU6BBZz7N5HLFrSuckJmPut3RzLg7vmAz+7NTo9IWaRo7SwvrdTeVnUK?=
 =?iso-8859-1?Q?W51dWdyBcbnE53FXBs+Rd0qTrxYF/RmVjPvbRuORRjand53ct91RRPm1/c?=
 =?iso-8859-1?Q?CHb73s72hUiU4vLuDOiENr+Ee9QItn3nPcTLMHObbm2xmzO4IURZSIMBiK?=
 =?iso-8859-1?Q?sZUbmfYtfy5R8lsCBJzuuytNvuIkeD/Z+S7zMsdSTSQVQuW2JsX02m6tIH?=
 =?iso-8859-1?Q?sYNL9g6h9sz+ge33Lh1RJgPXNNXlHSHsx2lBThrMLHexuM5MQtrabNGDFu?=
 =?iso-8859-1?Q?+tMZCeWokMECFmocPES+MocyxIqjQyhnpxBcVM7H7xUSbCwNBfMquw4KjT?=
 =?iso-8859-1?Q?H37xD8wQUzuw4VNkIw4z6OUTBWA7AGSLVTGjrp7vz3q3Cayrbx3Wt1oIe+?=
 =?iso-8859-1?Q?gLlyjPdqr0NCi1kvDCLXSnU5FMfdED8g59QRt/iWDj24xLMfEdghyAFTlQ?=
 =?iso-8859-1?Q?lt5kVUkTdhKvRWzQuR3ugml5pFGjpEE07dYS+lToElpnus5L5NGEHtj27h?=
 =?iso-8859-1?Q?70UfDuaU/tKfjqUn+G4SFuGOY5GSxIULODTWIH1V56k/OT6oLjxP/yewlu?=
 =?iso-8859-1?Q?d8LdLjSLFlz+AWLduVkTVnZbhT0fa3zC2kc3Yp0RGlSFwscLann/WDTUEx?=
 =?iso-8859-1?Q?YwdQHB56gIkEWf6g2k4aCr+W9HSdjdGt0YNrAtO6FLW0Jqb3ujWDeDgy9b?=
 =?iso-8859-1?Q?sYV3rp85kFkm5m/p39nU3KrW0RdvDKvmH+nQe7dXkzsXYcwwOk7bn7QncZ?=
 =?iso-8859-1?Q?zAfKxGNcB/XGYTM8b5yc7olFwwIFAnT652PJK9dQp5UqvQ4WcTQOJVN8gs?=
 =?iso-8859-1?Q?v11zQUVPh5xs8DqDypVs8vAI0S7pVOCXu89jS9MhFcq3dbqtkM4c6aCTqo?=
 =?iso-8859-1?Q?Fb8q33AopXsjtcOnrYNSLbkBJewktg83326rucjhnNwTeb3+qD+jvGp/ah?=
 =?iso-8859-1?Q?c0la0R7ZWkgut5w6TRAHVAjLDs+WviG6qCovGB8n20OxANk91cWcXrhYDm?=
 =?iso-8859-1?Q?npVYUBHmK6tT5P0pRYesk3EcBOW9YVs=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	hirB/N017aZK91rrp/+15WrVEApO2zHdmcpHuP6nJnaxsYAI/1TOUEuTmW7Mj0oigOmxDj2rxwf8KsBs7l4sl6ZdBNoSymDRukhMLlkcaIuambqrdK9GVaf9xjZqk86vGWDVmqTLhK8z+EahASckThtinhmg5tf8f0kWu6tf/CEKhyyRbtaExqmAxeUUxTx5lKKZaQkAoPaZc9/Ytall+cu+uxuybSJ4nMi1yEh5amQqMN26f7RPWC4At5WpIle8X7MRLD3plUunzTqkbIJAfZ2iLr02HhgMSDsqMSMbTe52C65fE0kupKtBIe2SzgM7gyT0rD6bwbTLIw59vjXlJw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	BgUEFzLdt85+oP/AsJR+xwcipmQ3yP1ce3JF2vlalvokStKZw++n6EwKecCB8doC9lMcJCjm13o5iOr/C9GOEvRRrcrHkNxvwAE6Lew66jDVACjPGfdXzlo8O4uP6nfyF5+sC9Vfhv8pq85z+54JNyugXA3a3kEs/7JijHnlbTFtW8sU6TcHz3CRFodqyW90SYsH7eRDWBzekccbocto66pkMGrCKjBe/M0Ajuk4vTXBL7FFqeJA0XmQLcCNRHn0dINCbod1eEcwF1XMuoxahJ21lHZmXEMLnIPO6zBxvFcFICt7+Q4XmtJ3F6Osxpn2qL9stseoRNisXYlpydUkab+gX+UCC/KlD6IiAwtpBodKZWRMB349NZ9wXRwW8wgwOSnbrekpyxFF2C6D4PqOhhfrM9VkqGp/2kRAtmlSNzV8LeQZs2ucRXs+ik6c+Mj0jXXPfJshCtZth0wZnr6JWYtJURgDbu+yukY6n2fLxdqeAFaSv8Oc6rKW6GSn8AEdfgrQsdtA96a/qaWDaQNF4oCu5wc/yvGP/zPNwz3Jwt5e0ZOLG7GAeKKSfxFiZh8PBU4+fR/zas1eKdJWsqyZ8iqV1K00g8pC31vm3GboDME=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c7e1c46a-a62e-437b-71cb-08df504a1d08
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 07:58:55.4089
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JGGa1XmLmt4l6RfGEj+wNEQW8HY85Y1qqHljc9V+3srsKBJ007RpQlDGE8YMG5aBqC+1aqk6ZZKiUUdmNmaXxtPHBeZXxG/zpBZCoWxYsAw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN0PR01MB6492
X-TM-AS-ERS: 40.107.51.99-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30356.005
X-TMASE-Result: 10--24.595300-7.000000
X-TMASE-MatchedRID: GSiycdxM5vuK11wqj6Pyo1OLy7rRXaBmE5QpfytbqHGO06yKU0pqA7IZ
	G8c0DCJeDDbp/UbYJ1MfDOXXRVuDk+yqSEMnDCYinRTJpY7VAKfi8ghUJg9lgYYeyCeJ4Miwn6o
	zg10ezeD4lO2TCbf7qDyazTdxuZuUa50eibWQXx9cYX7dnByQsxxiFja/FdMCE1gA8yAgksVIiy
	hXRNnFIJmWoJDkXBayUQJ7nOmzet2AAgulPRRhqgx+Jtro8Arb96aDQGFXo8U+Jg7sQdznaDRGJ
	noK3ysiHhc64PsTbnpP9ZmCY5fFFJIcQBxupqGIpJgUXPcinGTJ+MXwxLqnFUFGZQj4DiD8v6Zh
	lU4huIbYeXOEzfM22RJvRZeTk0AP2GJEezbbj4eiWLhmiI4dPyDilljGyWFts2R4RgZsli4D/dH
	yT/Xh7Q==
X-TMASE-XGENCLOUD: ae2cae61-8294-4e9b-b079-9e43ec491217-0-0-200-0
X-TM-Addin-Auth: Jdk/f2Lhwiu9jdpKaczcEYexzTREy2+VkjqVA8jCmC7EJlO+pt5tzLmdGin
	tnOGGZgcD4VD+fQ3+l1eGb+VOhAF+cIV4laLEpnhnMNKaeVH+2kr5h8p+Wvg7rn76tSJbLl5rKZ
	X7NjsFKjekGc+E0PXY4IuFPrpcWMJWOwjNmcGi3Z/mKjBoYLf1cE+NK+yG5fEt2JocjTF8DgNZb
	ibMXK4vjukXmWb7Sf1bHBQKrqIRhx5Nj8y2YjytffV49cKfA0I8XTK0DDKjLLpvQdwHDfVOkORN
	1xEx0rMXeaF+Fe1JXfnfZrimfNwUvKPx3LX7wpj2GkR1EDQmg0tuhiWreA==.oasbtnIQi7L97x
	3ozZWRzPPKRBXQzexHIMUAGKhFB9jKC5HFHobOPNVJA9Og8z7CJqSdEBCjKciuHan3lI2D2uKSX
	2SfM1FMPzBjaKLnrOu2dGtmO1SfpknduQ4g7GqKcWOq1XxXEMNR1RiXhfHPbngQrpJjBqf873rw
	3267+hRmwUf/BEeu5+rBaHFu/cb+bhQjSxqjNtk8kr/PBaD9kAEaYMZBTvUpHKHkta18y/gGBPI
	zzRSMI31xSR9XQdlXUuoO/E0N7PlJzyCCAQ9kfT+COxzTPNAe/TC8wM/AhodysETBupIX/E7cPK
	viCrtv4F3BAQWZRIq/JjPKG7gu2A==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 62957A340A50D152635FD6120D541387
X-purgate-ID: tlsNG-d62444/1796198344-4F3425FD-4F70BBD3/0/0
X-purgate-type: clean
X-purgate-size: 2602
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RISC-V, machine_restart() ignores its delay and powers off instead=0A=
of rebooting, so a panic's "Reboot in five seconds..." ends in an=0A=
immediate power-off.=0A=
=0A=
Patch 1 implements udelay() using the time CSR, as Linux does. Until=0A=
the timebase frequency is known, it returns without waiting.=0A=
=0A=
Patch 2 uses the SBI SRST extension, when present, to reboot after the=0A=
delay. Without SRST, it falls back to the legacy SHUTDOWN call as=0A=
before, now after the delay. Like Arm and x86, it calls=0A=
console_start_sync() first, so pending console output isn't lost.=0A=
=0A=
Patch 3 passes -no-reboot to QEMU in the RISC-V smoke test. Without=0A=
it, a panic there would now reboot until the test times out, instead=0A=
of failing the job straight away.=0A=
=0A=
A panic that recurs early in every boot (e.g. "-cpu rv64,svpbmt=3Doff"=0A=
on QEMU virt) is now a reboot loop. "noreboot" still powers off.=0A=
machine_halt() still uses the legacy SHUTDOWN call. I intend to switch=0A=
it to SRST in a follow-up.=0A=
=0A=
Tested on QEMU 10.2.1 virt with OpenSBI v1.8: early and late panics,=0A=
"noreboot", SRST missing or failing, timebase-frequency overridden in=0A=
the DT, and the smoke test script with a passing and a panicking Xen.=0A=
Not tested on real hardware.=0A=
=0A=
Changes in v2:=0A=
- Patch 1: reword the commit message and return early when cpu_khz is=0A=
  0 (Baptiste).=0A=
- Patch 2: call console_start_sync() first and add comments (Baptiste).=0A=
- New patch 3: pass -no-reboot to QEMU in the RISC-V smoke test=0A=
  (Baptiste).=0A=
=0A=
v1: https://lore.kernel.org/xen-devel/MA0PR01MB92178FEAFBB95A225781351CFD41=
2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
=0A=
Anandu Padinhare (3):=0A=
  xen/riscv: implement udelay()=0A=
  xen/riscv: use the SBI SRST extension to reboot in machine_restart()=0A=
  CI: Pass -no-reboot to QEMU in the RISC-V smoke test=0A=
=0A=
 automation/scripts/qemu-smoke-riscv64.sh |  1 +=0A=
 xen/arch/riscv/Makefile                  |  1 +=0A=
 xen/arch/riscv/delay.c                   | 21 +++++++++++++++++++++=0A=
 xen/arch/riscv/include/asm/sbi.h         | 11 +++++++++++=0A=
 xen/arch/riscv/sbi.c                     | 21 +++++++++++++++++++++=0A=
 xen/arch/riscv/shutdown.c                | 16 +++++++++++-----=0A=
 xen/arch/riscv/stubs.c                   |  7 -------=0A=
 7 files changed, 66 insertions(+), 12 deletions(-)=0A=
 create mode 100644 xen/arch/riscv/delay.c=0A=
=0A=
=0A=
base-commit: 091d3c200281ea44846ccdf1e5d39985321c643e=0A=
-- =0A=
2.53.0=0A=
=0A=

