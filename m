Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F00606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:57:15 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1508468.1701371 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYLXP-0008GY-Rd; Tue, 01 Dec 2026 10:56:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508468.1701371; Tue, 01 Dec 2026 10:56:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYLXP-0008GR-P2; Tue, 01 Dec 2026 10:56:43 +0000
Received: by outflank-mailman (input) for mailman id 1508468;
 Tue, 01 Dec 2026 10:56:41 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xYLXN-0008GL-J9
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:56:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYLXM-004pDP-Pv
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 11:56:40 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0ea7e3-e002-0a2a0a5209dd-0a2a450cc2ae-8
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 11:56:40 +0100
Received: from [3.110.59.166] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0ea7e7-f479-0a2a450c0019-036e3ba68b57-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 11:56:40 +0100
Received: from 40.107.57.140_.trendmicro.com (unknown [172.26.73.106])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 5A2E9C000192;
 Tue, 01 Dec 2026 10:56:38 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.140])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 9D085C011001; Tue, 01 Dec 2026 10:56:31 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PNZPR01MB8122.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:3a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 10:56:28 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 10:56:28 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796122591.642000
X-TM-MAIL-UUID: 49a5c921-6ed3-41ff-9fd7-25ec6f8a5140
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YIQVM4OIZcWa6RdLrA7WhvhC+NgXSi2jQYgETcvaJkniulcSA/NdhXzATwu4tCw1Usz/UjKsMF1KRCMQsjqeWCE7jpO6skuF7rXvQA3LzEDyMgzEFNKX7siV1Ajcwp6HKmy11D7ItTNUYgovGl1kb58KcNd5Io79jrWUlVmo0HpwsltoHvBLuAkywq/yMuSlf/vT5DLBB6Mp+xq7rpEA5tuXI0twLYmaxMxzOFRu6n3QC8NCE3GsD19rIbP6w7eBFkjX0kNiOXsRBb2rZ5Uv2AyEqA43CXKd6ZLXlSLEOIEu+TMrrX2rE9w1qGolp4m6ujH73wh6G9aFv6yUPHmT8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=piRnYsz9EAj8CB/IdXU/6BX1Zp/pBphPuZgpLa1rsLU=;
 b=RFkEyYxy4K1icJeZXLrOtBnu9+/6nG2t2grNznmYOtNPfT+9IFfNFeixl9szQuVvgsWFkS49zcw6rgGmvtJZGjq8KJ7eLkpe774kdCjAdyBCLpSZUNjoWdJeMOWWL/bbuxwG5fOZSteH/+lBIjpz+NuIfKB1cDlcH6MDtJxPFh6dxWpu5+4FWUtNQlrDp4mtJ9ZCVaCRqcNCY9YO3th1pTnGIcIVAeEra2fYP7MQSKe658V5oqMSjC5b7AVYvDOXc1FKR74+9MiMrOIRFEuQ0uGSdkVtTeHCuudcU+EIMxFblbw5+CXvQobbz3tJMNo5alE7tFAq0i/LjYVwsHX0fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Alistair Francis <alistair.francis@wdc.com>, Connor Davis
	<connojdavis@gmail.com>, Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, Jan Beulich
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, "roger@xenproject.org"
	<roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 2/2] xen/riscv: use the SBI SRST extension to reboot in
 machine_restart()
Thread-Topic: [PATCH 2/2] xen/riscv: use the SBI SRST extension to reboot in
 machine_restart()
Thread-Index: AQHdfltgP9/ridJYo0+blCGD9xquebdH/OcAgAALMw0=
Date: Tue, 1 Dec 2026 10:56:28 +0000
Message-ID:
 <MA0PR01MB921760B440AB8203A3799305FD4D2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB92178FEAFBB95A225781351CFD412@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217B2C0DE50511F7EE8989BFD412@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <1796120102.8631fc262581453bbf619ec5b2062170.1a23119c5110004629@vates.tech>
In-Reply-To:
 <1796120102.8631fc262581453bbf619ec5b2062170.1a23119c5110004629@vates.tech>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PNZPR01MB8122:EE_
x-ms-office365-filtering-correlation-id: 89c9d3e6-a6e3-4a3c-b46e-08df4f99c04e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|38070700021|10067099003|56012099006|261022105027099003|261102123227099003|261026121527099003|261021135927099003|261021123027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|18002099003|22082099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 J/sCReBesrnUc0uv2OyDfZgSL+oY6syJxCJ7l5r8ZtZwQW55dig/mH2zFd3YuCLQVnI5mg8Xs/OgFOMWo1PAgGd55qP5hjiumWNvVJmschIerBiH66s7H6QxOpaVImp+CCAh2EvNDEsJjXcz9th51lZwIgkuUZLMwwZCQBGMqU3VBk/0Yw0MEuGUTXxjxfMPLpTgqspObiwNdZ4ohLGgiCtumCu/e/8d+vST3lV4hyCLaMLuKYinbcEEntZowwSZvO73HgeXJipy5FqXz/o3FSdOCg7WQB+Awp+iLJyNSGbFyHCJjdwCPDv1+n14DkP90CYN/+6BLIRq0MJAiHqmhFm8usMTZ4gluG7nldgXjhTuqnjfAyEvCkzxLG/kpQ42Ifuh0SIDXp/9d74oNp8usNOuhqysm0SO8s4+wZzUD5gehv+zQX07bgV2M6TpbnGMACKdOy4TwPuXlBXMUCBJghmvtOL94FN4kMno6/s9axVFJn3Zn9EpANLv5VDk8kdM2U7g0sQc1gXKVL96G7ZggEQw7QPZEz19bXLHscmocT2dCPWaS3d/vLt52ID9lz839RvEkXDnuKIA+rfAVFgg9l95Pit9vBvSHHsKIlR3gUWFn8TXUCha4yC4JSrs1kuPQD3DCFBT+ZzgoYGc4GV9CceoCpBdWqKvTiLlfnqtpypfZWSsBy/FFk/wZr1927WQ8IlfdvwtKT/69QsE8j5dhxv5SSRfJJVWU2lkeM3jWYI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(38070700021)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261026121527099003)(261021135927099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?9BT3ynrCw+L34C3FJyNTIGuIK1N3OXAZ31zv0NRkAK7ncBF5+ngz7imePL?=
 =?iso-8859-1?Q?//t19ws9cWHHV31EaaBV3VscFSduWbUhWkHLbQO5zfbCS66k4yllgJegMy?=
 =?iso-8859-1?Q?YvraznOYnB7+ppJ83gnQGv1+m7HEnjHh3M7haCyJli4uY/aCDF9BojR5nS?=
 =?iso-8859-1?Q?XlU+SNiKAzyZNEd58sVkz5nQ8lltlEXReatsphsFV9fA4qFgB4iMHfPBLb?=
 =?iso-8859-1?Q?F/w0ashE3VArfZ2xntj+YgenWlehUoM/kJ/Hmqoo2wfuTnyg/GCitCB7bZ?=
 =?iso-8859-1?Q?dLOfAM4MToXld20eDJCVKsaWA+TRvLM5NSwq2ybRyscofSSHIGnW0vDaWa?=
 =?iso-8859-1?Q?OTmL99oT+NfTJqqBRP/HJgNVwgiJhD0/EKrG1G94c6iap4kUGXTMRx6k+W?=
 =?iso-8859-1?Q?TFDmbIxsxRHja0kXGkoS194hBcelYK0zHHJgD4lkE1M3yCXSFK331/Gya5?=
 =?iso-8859-1?Q?3JeP7069KvYXAZW/oawwV6ehDjoDczXnw+MtXwa5ufFDckEENrgUn8GRVF?=
 =?iso-8859-1?Q?rPXJ21D/fYE6xeHyBpnTkvigwyCV8Crt2k73K1Us0+hdmSaTr+CjqIRYzm?=
 =?iso-8859-1?Q?ulX9ZKotntnBsk+vhBBd1wU0qqqhp+75C3cyG/hb8hjRJzCKHJL//KszGd?=
 =?iso-8859-1?Q?82uY7CbhQ0GSBCpWmytGOX2E0VxuXKH02l+5IyVNsul3RvrrdqiD9j05l+?=
 =?iso-8859-1?Q?4A1hxMqnLNQg+VW6pK5Nv3e/XpNR6Whv4LQYXcvEVCFPOlItCRQLsaJSRm?=
 =?iso-8859-1?Q?5fPIWWsJBDdo/M44ag96hBVO58VNYCeoP6/uPkbAK5orbKcFz/4Kc2FyJa?=
 =?iso-8859-1?Q?urjioJaVaKRVZJXKF06pUDgp/hf2qRFrFp6a5vUnLY1XwzSYycalF3Yb+O?=
 =?iso-8859-1?Q?kXD0QwlZd9c8zg+f9SRZag10RcIlVvrqANM16Rhu36t9VkWn29qx9h5Env?=
 =?iso-8859-1?Q?Zm0MZyhN1Pt7CDVxv85vXZSRgbdtLdfnZ805W2eSNyQpUwNzGPGhTGLFt6?=
 =?iso-8859-1?Q?+cprbgnl6dOFJIUXz2vgSNc77uEQTL2Jn+mx8XD3T0BjzeWFMFlCKz4e2D?=
 =?iso-8859-1?Q?WdS11xBOvmOb3i3ahGSGAqQ7EIYJtf0+w9nXB1QQofCRr4lxwkCAD62/Il?=
 =?iso-8859-1?Q?HNDsoJmvTOikp4vwEMebcYWFj6HmAvy7NOBeli+qkYj96079Aih9hEN7ad?=
 =?iso-8859-1?Q?U5cVmjhIFU//tLW57wGa87KQ47W2ZcEQTMDZrFcs6soGIn++WVbUzbcFg/?=
 =?iso-8859-1?Q?luBXoevk/KgtzD/EHFXF6hV7OULy0LMdNiq94Qo/sJRZsOyEn4I7/i/PN2?=
 =?iso-8859-1?Q?HVwgU2eczaKJ/ZEAsefGue/aX7I55snpdzqyQvAO7C02YJNgfvnwRpoT2y?=
 =?iso-8859-1?Q?OGp7XJ7SEQMaO5OkR7aFeltCJ4GHMOUvr+e4unEQ9O5kHBOLAqRf8aY4MJ?=
 =?iso-8859-1?Q?Oxk+BmYdAS2unpocJBl2i7h0Srb8be41rZvZ87WZUfnpK37UXBd+g8o6Gl?=
 =?iso-8859-1?Q?PAXNy+fkKAdF/ybebabovGySSdp7VxwsAi/zEWOogI286wAar+tJyV+NK9?=
 =?iso-8859-1?Q?NlauCfztRRok1G1xQ/Xp+YD1gKCOPbu1hCjne8QNrRvXeUw6oN/bBBej+c?=
 =?iso-8859-1?Q?3BdvKzPMQlPbWsJTSeGdIqDkZg6bfohBD2AxsQz/hN5dU1eRbRlIRAhsjS?=
 =?iso-8859-1?Q?OFFjEEVvzWoUfGhMkwStt0dVru7mJ5aW5qSG9sK+g56LzTs0LF6yf7f9oS?=
 =?iso-8859-1?Q?6gtPY4Rnt8XTkAWV1YnPSccFKowmA4aI2FSIJ9cbvoehgIOUhSTAWOwnUZ?=
 =?iso-8859-1?Q?gWAIU6FKTQ9pYW/yzLdwmgwA/PlbIJ4=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	dmHWlGjmMRa4NE2xZurr4jpjFk+lVm+pZhI8AQspEOmqMfg1gLIM0GzwXg0YFDL4EPRyLJfKp0xtU6MPuAgROLkk2oXFxLOviwy4XdMAgGm9gxQdV9nxl1hBYtz8+T8bTkpIRWDrSne7Kj0ptIXPfxAOVxw8EgE6onXRFZKEYBFOw+yrWqHtGDieLLrIoOMm8oXJX7jwmNBhPW4QhwvGxZofXWWCkn0Mq35CnadHRJdI81tdXFFNHOyReDSHKBFT2mf+8C9TFvJvYEIHdwVYSHN3R/u16JDcSFFQW8ujlNAyJOrRJOfiZ04ind1oJuF32HaHQtbW9fxbeHVSvxfI1g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	W5I3Dp4noI538OO4MXDsJ76rwhgiHTDYQuxUFX6X9QOK/xTsedpl/Kmigmq1+aiAe/+kbZpu6fgisrFPy2ZGLs3TQ/LEHbr8Q2av8FSm8dQUdOSdRG5N3UkFI9EQHfktG84+NWy6ISLEA3bkkdwMeQOV8zjKasxDjToe3ca6BwcB3NmyBxPv2HRlI++8TTf07m5UV0C9lQO77HSujcMuj+2de0ETwHbcY7MQurvj0wqQYb16wg7ExdSuQUj07GlN3kihBf2U4E1uTbEdHwUqzAIs6HD29xq8sUXtXnyvDvSKWQO5R0VxrIFsNSp+nlP3Dpw+Xp55fOFv3V+V2SiEjgoUf+0DwiFN7NPl6Dhx/FctDCeOZxZ2mWM8NBxNexilwdX+5AFjiqRMXBzu5xYhm4yCxHrdeaDqRFxON9sA/PBt7kiChDBLKANvPsnObVVjrcwLzpo+RguiKKWWehmd3mPndjJOqP3Vb6nbnX8n71kGVMxm1KKMtJ0TG0JMcvQLPMtBJRQDK35//tbcz00luCHTXVnkvXQHK800BgSyCDgR8RtA6oQCOLNr/H0jgV0RmAE0eczoXtALxkfTbbLBQSxLaLzR6B1WzuIs7TPs5TE=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 89c9d3e6-a6e3-4a3c-b46e-08df4f99c04e
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 10:56:28.4423
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VnPTk5oXR4Tw05aT9KfeIRwtXtBcqR4imIu3Gv5U8d0NkWaccu32sACdJc+fckBnTh/It6D2sLjJB1WFjW4/5Yu+1qkspQPQCiPFbYp/KPI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNZPR01MB8122
X-TM-AS-ERS: 40.107.57.140-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30354.006
X-TMASE-Result: 10--20.275900-7.000000
X-TMASE-MatchedRID: VfovoVrt/oaAwZh6w+bkjZebF50LnN6W8gdMDxJ5J+XJFyBd+JiSypTH
	XAQ1KMZZ7ooZVxnFd4KV93/yNOj5sXnyaV1NZjkof1QXvhpZtbg0+RFTXU1T0IcsURasYLF1Tqd
	FOI1il2Ms0oej/XN+bwIX3FyA1B7JP0EwYmdzWtqmPpX7HISiruANPlCdI2Onihqn73ZjfGhu/d
	xdVs8D7D11EggBd6N9jSCXr+hdXqXotZZFLzrVX2sCVKm5hjwdo4NJa7SjFsr41JTBaHJXmyND3
	2ScUnMwjeD+F5LMZVdIkEj2f2VroVo7GmCOJYd1O50T9A74HCu2FEUBwKd8ypRMZUCEHkRt
X-TMASE-XGENCLOUD: 7924b1f0-84d8-4ae8-8f11-d1141b148d33-0-0-200-0
X-TM-Addin-Auth: hHg9+Ype5ka0fwgsY5VqPAWxWtjXGauB9d35Mvwok1IhEGmOkO+XDZc9hTU
	t2g0oFTYguNNE5N9aZb59CgKbvOsJmlQWuPkcAUxVL5KYWLnVbtHRaZsU8qT0hSyG3yO4U4Dz+I
	Ji+tT6X+LmYaPioG2mVpPk8erOliCx2NZl/+3iziBp/SmBqwJ+AwwOzeh4l+HCJAG0eKf4Pg/fx
	mfW+AoCSUJnrJObA4OwGzUH2n6IATX9t+zHj4C0BgMbumS8quYV132NOhzhpuIejugbHQy9CxAL
	Yi8dJr4zUEqQr3fcSJX52da1YM/Xce+5BtripN8h9WmcH+vvhI3jCMrHZg==.Njx338F/XS14Dk
	jA8lXLe2+2qixjoAzuniUrZDC2Zd4VkxFl+USsrBPScmw7HRbvmw8D3uTO66q7eOzOWbU4zJbOb
	7hDxd7cpRwSYMlSqh2Xto7HttC6G5JjngW325AdKO3Fw5v8fWm8yiFTR8c+qZ2MBh1BuTLRL4to
	RdYOud8fqwlZKfb+PDy1WMW+dRhSo9TmoL5IJvKdN+7dWQ/oWmpnf5eaMLjK1ux/blvShqSUzAS
	SJk7641Zxeh41GMHOgxZRNsDIQPaNj3YkoEcpzQmpfcnnkHTnRO5EtfMZBNYGI+lm/nnZyh0bWP
	vKzZhd1Jt82ljyBuDEi3aIUUBasw==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: F0BE722DDF8C9ADEE166166AF45CB014
X-purgate-ID: tlsNG-d25034/1796122600-5093EA5B-DAF6DDB9/0/0
X-purgate-type: clean
X-purgate-size: 1008
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026, Baptiste Le Duc wrote:=0A=
> So I would go for something like:=0A=
>=0A=
> void machine_restart(unsigned int delay_millisecs)=0A=
> {=0A=
>     /* Flush pending console output and make later printk() synchronous. =
*/=0A=
>     console_start_sync();=0A=
>=0A=
>     mdelay(delay_millisecs);=0A=
>=0A=
>     /* OpenSBI halts the other harts itself before resetting the system. =
*/=0A=
>     sbi_system_reset(SBI_SRST_RESET_TYPE_COLD_REBOOT,=0A=
>                      SBI_SRST_RESET_REASON_NONE);=0A=
>=0A=
>     /* Fall back to halting if SRST isn't supported or failed. */=0A=
>     machine_halt();=0A=
> }=0A=
>=0A=
> What do you think?=0A=
=0A=
Agreed, I'll do that in v2. panic() already calls console_start_sync()=0A=
before machine_restart(), but other callers such as the 'R' debug key=0A=
don't, so it belongs in machine_restart() itself.=0A=
=0A=
v2 will also have the -no-reboot change for the smoke test as patch 3.=0A=
=0A=
Thanks,=0A=
Anandu=

