Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1311606A338
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:58:27 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1543760.1719014 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfa9c-0007q0-MV; Mon, 21 Dec 2026 09:58:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543760.1719014; Mon, 21 Dec 2026 09:58:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfa9c-0007pt-J5; Mon, 21 Dec 2026 09:58:04 +0000
Received: by outflank-mailman (input) for mailman id 1543760;
 Mon, 21 Dec 2026 09:58:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xfa9a-0007pn-VS
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 09:58:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfa9a-00GJJ8-88
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:58:02 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b28f826-2eae-0a2a0a5409dd-0a2a450ac0b8-18
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 10:58:02 +0100
Received: from [3.110.59.166] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b28f827-f2d2-0a2a450a0019-036e3ba6a5ff-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 10:58:01 +0100
Received: from 40.107.57.126_.trendmicro.com (unknown [172.26.63.112])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 85F72C0001F6;
 Mon, 21 Dec 2026 09:57:58 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.126])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 033C9C000439; Mon, 21 Dec 2026 09:57:53 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN4PR01MB11683.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:2c7::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:57:51 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:57:51 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797847074.013000
X-TM-MAIL-UUID: 0a6f87f8-1b32-4876-b6cc-e07160ad93f8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ch3PBd0FJfWLLKMSOA2/Fj1Oq4ajquJujuhFjC16U8faY6yA9NSVGsu1cUR0aQPSq64m/D8HnixPoiAjvUecLR9/6OWvxcFV/81n9z78ZEox5SggCtuZenm/MMrBl6bFk+CHHWrF6NK0U6pIgyTva4oFuPfjS5va7RpWzkPu8+ZubSMjab4iVJzx/v9msj8uF42dAA9qrust7Li43+pXjeD3RL5TmdwSDGfeCoaHJadnGVOO4lRTSzikBiOPouEOrgKXa0dZpfgTcvNUdEHdtvI80VgaxOqWq3hYHe/txs+rADRMLPbb8mlERmNOrsn8M4Io83PCN/qg9a7nFvKIfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1L+g3A7pJz6MwgK3pepbnt9cUymJdSubFz/5p1Z/oF4=;
 b=kx4wiWk0Ass2cZY6N87F46uLyiYyzRsOmDWiWwYpiRdDQAtuNUrlvH7iWBtbQ4S23P40XTD2Ys75kxyO02ELUcGi1BZ4bTau23GY/gWBiNd/1719dNvX/30S/pGrHr4lCtYCrwNVjH737FuiUGSOAn2TUvsXvqo10myN75+lsoDO9NP3hwKh4KsoKXzDGOjleFzCbBuNgHPunP3ziveqgVadSX1XJ2MUGpcsd62QRFPQwwb0BBHFJvhxCN3XL1H4hn5W4AGxVeRP38XT02loetLB766MRieCJeGEVOjvxSKkQFkAntfdVsiiD7PtP3n073ecHXyONc2wggSoiFeOKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
CC: Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc
	<baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, Oleksii
 Kurochko <oleksii.kurochko@gmail.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"Orzel, Michal" <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/riscv: use the SBI SRST extension to power off in
 machine_halt()
Thread-Topic: [PATCH] xen/riscv: use the SBI SRST extension to power off in
 machine_halt()
Thread-Index: AQHdkTEFNAzzz5d16EesHKGqrn5NxQ==
Date: Mon, 21 Dec 2026 09:57:51 +0000
Message-ID:
 <MA0PR01MB9217C5C2D22325A14A11B077FD592@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN4PR01MB11683:EE_
x-ms-office365-filtering-correlation-id: b6a7521f-2492-4a40-7cf1-08df5f48e063
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|10067099003|3023799007|261028144727099003|261021135927099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|56012099006|38070700021|260925021911599003|260925021311599003|260925022911599003|18002099003;
x-microsoft-antispam-message-info:
 JZyjJgsEa4AjcuFRzSL6hkpxBOdfz2Gx89G4ewq/JZ2K3YeXS04+2k+gLgA64Huia240fku3egnSWPhvj3fFj45tOziBAbGLDDmebxqYt36rT3YHBxirO8MJ3p+/Y2e9CxOhD1WTOCM7frLEfeo34AeKxVnBSS/r0fb4FYUKn+boMwo1l8tXTq5MmxfhLeqBoL9DPnPnF0qTnksLAH4dcdyqgHoVzc2Q8xsvd7PW5X8gem52MZVoXLUVPa1bYpfVWPbHGTjj8eBDYAPtKIcey3GX01jgOMHTWubpl4+/SBo0EBvRe+qRHCBFWPnmwcHtF+ssJmwprAtYdEh7ubi7Py5k33saJrip18Dd9s85I5Hagmhv000p4pO0YLkey1fZAxS7Q1r/JsRY0dJ9cUCZCgM6QzRdS4WfA+kABcL1mgyRCDorOMoxV7K93zEAfE5o+Np8ExXKrQ02dqJRxZcrgMAh1O3sDOiwgZWRTvCBx9SvuuefjNXkrrTiqO1CsykXPDlTxp8uAt/OBT4pZQz2QEWzEEhLnyqkYbxS/n8PtQM2xi4mX2OTppsjad9vtG1jfuvgVCOG4Iv5m85XgXsI9sebOex46G0K2jJN6w2cX/8PpVfVMbq/o85J4EUP60h3LzIZI5Zsqssruvyi4Ib/oBXSPO3z+jBj5JhpEuUxl42j2+SVuhPtCz4Gesgpb+vROGp0rQONeHx2AdUU/SBKMHryLkYTz7ZT6xLdpdNWuk0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(10067099003)(3023799007)(261028144727099003)(261021135927099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(38070700021)(260925021911599003)(260925021311599003)(260925022911599003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?JnV/v5xM52vpNoAtBulIfpfrK6kN/cYjjalBA8gGibgCFtyIsJZ1wKRoJL?=
 =?iso-8859-1?Q?OhQ7LvMFbAIBAxAITDIHBQ7EwiDtYzSDvCJPnanh0Cug1sx6BCjd5Ez/Va?=
 =?iso-8859-1?Q?gvlK/B+QaNveJmfx5Q70ScShdHsbF0jmqDqUB9NIHlIPKflwjJGffg1HEc?=
 =?iso-8859-1?Q?vjqjrfJKirPfiC13qTsmIKKPDp3jrnJXh2LKzh52OjER3g7fTy7+JTASk0?=
 =?iso-8859-1?Q?Kew04/LejMK+4wXJjRRMdxQIm9keOMo8evcf0DhN8qSmWdE1dzJJfcwJoy?=
 =?iso-8859-1?Q?A5JUUGiaCJErMHAiXEGpvQAL4De/pmhoyzyAkWaOhGWopaPeQXkxbZt5FQ?=
 =?iso-8859-1?Q?u5Y3lEC4xIhOGHg0nx3wV0PzyOcBoKqGV4ECVBBnlUDRPepBnApu0sgmxX?=
 =?iso-8859-1?Q?w6HPbrMgOGEpRHqdccxulFE/CpZzLd2+8GZ/wJBe0KhEI7KSLvjGLFp7kc?=
 =?iso-8859-1?Q?j+jr/knby0a/rOLZWQ9ZaUoQB8/osDiWjHxvgJ+ifnFzgWCeMV5r++TOAx?=
 =?iso-8859-1?Q?yleoUQLHjEoxL+DPcqBJ1J9PspO2/RIpoikTxkt1JKr/tGodTR1U96PO/t?=
 =?iso-8859-1?Q?+5m33AMXhbpBw7fDPNTLq7XAK62TpLKEsqn1XiJlRlKz3zuWyeuj9S8qKu?=
 =?iso-8859-1?Q?VQv3f1NyF9wiow1Eq+xjf8mi0ycHt0RNoHXCqwtG6U5wwVIew1B/Wp0qaL?=
 =?iso-8859-1?Q?rwyX/O5g6mxxaCYKHHqOhag+byOU0+AYC0N+WigiPEllNtIrg/H7rfDLWL?=
 =?iso-8859-1?Q?BzbcX0O3a0d+Nd6BEAZV/lCoWprCaYJKVZuSn0j/lOP3vpWOEchzItHsE5?=
 =?iso-8859-1?Q?h7VtvgsJJ0/n7vcnA2VoFOu92IY6rYSpYZmHIAjxw7kd5D76dPzW4Ae52U?=
 =?iso-8859-1?Q?gv2YJqTdem8DYy6MXyImqJFw0jvgUR1W190lpmY/OGsNXr+Yl4gYPjwg+2?=
 =?iso-8859-1?Q?J8G1cTAq0rKUHPgQhfE25INtzcjE4ATQ3tqkuSOTK0xSeLhgRLwnbfTjRb?=
 =?iso-8859-1?Q?iL9CaUhdkTDOV1+UEdJY7T/oLbSTCAdfFSAZlnAdMzeD2ja72JPhF2nCQY?=
 =?iso-8859-1?Q?ISPYlj3/+szHJCvZW4INimXxnjlX5KtrlOZfUkKAs+K31PrDAc/MQatvZO?=
 =?iso-8859-1?Q?lyqYOaGarUjPj3zCZQz76VSOF89o3HzOuVXIqomMcnYAKeEBx6hxQPTHZf?=
 =?iso-8859-1?Q?trH7ZaLa6ALEiZCXhLZ7WBN6LpLF7BS7XKCpR4iDNvOyxM+FsusReuXnsI?=
 =?iso-8859-1?Q?26EbXX4s91k0u763CGJtvRtLxRmPDtDVn/x7aB9bBFxI5+NZHWc1CHH5D5?=
 =?iso-8859-1?Q?tTmSSsGnQlAFAzCGI5j2K9wlW/egO4kZlxeP8b8HJi0NFQXuDA5kZZsKff?=
 =?iso-8859-1?Q?6Ecfb0enBWRo2n4ZCQTa1s1NSKtWU80xc7EePt/ZnVclqgYJGUiM2TZyuA?=
 =?iso-8859-1?Q?2IttcutCJdWaLWfUsACjanrZW1gh+rE2CWKb2k5X+TU0xtrmHihL+gnVtn?=
 =?iso-8859-1?Q?ycsWhuSzPtUpkuk/DOuJ6kBOMDj3hTEypydV3W7ai9z4rSKlszD9/9mhCs?=
 =?iso-8859-1?Q?NgdpMXQI6nQNhf12WEFAwdsC0y5SzBpGakpEXy9YG90VVJ/zmhjDy08o5G?=
 =?iso-8859-1?Q?wro/p6QLIBchfDKH4hNpL8ru9+LUUn2AkJDEiVhkFkLpIA+QCZDLales66?=
 =?iso-8859-1?Q?WuXhjAeDtUDm6VCKnEF1UajEOn71DThVVPhxFajV0OdPU0bPkqKQS/tLOU?=
 =?iso-8859-1?Q?b8u8D1jjxokDqDlyjKoCx4Z+iOS8f/MvnukOUwqbq6rt7kzBSN9Zx8rI3R?=
 =?iso-8859-1?Q?LVB02zmed3yk2XReAPZEY6D5qarw14garVHlviKsLQTtSofcmsdO?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	IuGuVG2Su4Hkw2PbgGShDzwNdWhmuEMPOzp7KOywV6sT9xzOAcyT8Vh1pBw6A6mdXTzLs9IDPQLGp1PpxRRLctxaXT8gK1Vts8lhWzBhtNejsrvw0vVg/wsGfKdd6m+oSgm9XxIDmO5gBc82VhKy7nIFZzkGUtG0Bow6XehYZ8svjpWEDYtbb5oJREDMyHJsjVPMK66h844AZYeYF3FbACmH2LyTP4Bmk5tDH+jTm/3gMdIZanwJPveRIGt4OhcEk9cMlgl3nbd5T28fOyU0dZNl0DiKsKpJcozfJ9G5CjU8smk2ULttZ99ej1k/FYKNn9XtXcu+HP8UccKl7Gxt5w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xczQG2ZnOTA05WiyeJhHq3EqK7/uC29pPyBA87TB8hylGzqzpZ4Ris7CUsKLt6W4/8D5OVBVaG1HdQ5T3pVWvg6hqzOnF4xj0p3r+1lz+tfCelz2d9ITCUM7ei2+oe7bF7EVHHBQ/YDbl33gtG8K2XnSjCCy8VpGNuR0qDhodFDLZMbZgBq98roTLQ9ef/WMaStwVChB9fGYXxOAxMftsnxqqE+Een8WpsDhVBqJvJ9Rm+NQ628CxwYc0b8pG/wUcy7h/zTo0ls/S97nNaD3fo7jk8Jzj/5k8mOM1R6wLhte4YJkEGC7RmwjjcllcFCnuI1eU8svlZHjZpHxhYibsTZ1PBuqZJNb4B3xhw7rEZ/0V49zKf3cnAe6vgTw4nyvc7Gao+8ChlKqlK5Kv1fSs2gNhYb2PqFj2+txN0S31IALBRn++dT0Ba9mOydxan0ixM3/4QqvduDav+UNMVS9rHOxy7Bo1n6g52RIa4C8+8pYvvinl8+tk38EYeKpGBJz33eZJQvWrmKUdE2Ep+mOWTXy241yFPCDBTPe+QvhIT+s31yb+sHZyc8OLiUTbcsWPGrRu7Q906gPEUJb6qMOZI3bypSfGiW21FfY41MoWFM=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b6a7521f-2492-4a40-7cf1-08df5f48e063
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:57:51.6711
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u6l03AUAcfw6VcRR6exYM7dQFGTKwRhaRCWV17qumgEhpBx6lh5hGfcrOX1kFPVkACFvb4iIhIry3Gb9qkA/AOJ2loumEP3/yoKu6zT5ihc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN4PR01MB11683
X-TM-AS-ERS: 40.107.57.126-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30394.004
X-TMASE-Result: 10--13.184800-7.000000
X-TMASE-MatchedRID: 2X9VYDt4MB7ETpOOFxqwI0fsGpJ79clYEAcRQPO2TziW56JO955kYIgD
	86Jhdetw9/vL8o72RwQb25mb1JUxQsgQrXecJrZFYdhOdiv4miZYQBWvYci7djGUDJFOqiWC6E+
	sc5vJuBKnt79zCnnK1HwIYTx/fkhfmxyqvVIUIkdZ8cJol8IyRJSIYuRjwBnj1dSaOHXTV2n92L
	3Q/aGJQ0CNbNcRkkNF/ZJJJlB4Alat12LbDh9v0EWDYc7mWY0QDYubAdPuL6fW6I4Shu1jquihC
	Tu0kel4rOgtKN46VjcLgXaeIFHdZeerSjt0aAEbgngGSNsNcydaOxpgjiWHdTudE/QO+BwrthRF
	AcCnfMrG85JzL631ZxBNwHtBLfcvtwDwiIGMdhHkXuQs0cfFAKMsV7CxOU1E
X-TMASE-XGENCLOUD: 7a1d0fda-9a35-475b-afba-2ce5053b0999-0-0-200-0
X-TM-Addin-Auth: fcPjH9/3ekAUJWWlRotUN1wqrqvAFSaqZ7uOwciNR3maWZ12xnTyP78wK5Y
	KYoKpZuGT+aYVOBctHgV9cDQ6lKUASefSCDnldvbJ4h+hviVYNnqjv8XRxfTvS1vwDiQu/b8PsD
	znuCQUbJ1Kg8mx2PM1BQF8BEuZB9f3mPCszwbYtRKfgzxPlBsxZPg9XsWdJSctozKE7tcvb9nZ/
	tfDbYqnbYYqdleQcZq/E+fOMMU+ksRlXZrkhn36SNSTQ/Pmm6fqm0XC5YHo+9BE7ehDgKqTnrXz
	BhzmdJ2M318cgjrWvxlkHViJn3FZynNPjMu5teZeffBsUUi6U3MCMQVn1g==.BM/Y3BTuk24+Ma
	41+eyfT6wIiHS32NQYAplB2kQ1I/VnMl6bHUDavue9OawTP4yBknW+Ok7uoTBAQsS32JVIaRoC3
	zuCRm/LY7mK1J+IwOR4pCZho3Ola2HWmWWKwiAF57VFW3W+p84753Krv3h+HSPHaOgh632USops
	QaIHH9zKpMFK8Ijc2MNA2YUZKmNS66n4VVgXhGpuVfRv6UN6bgvxDxf98ITlq1u2UpDY46hvXpg
	9g3MUUfEGdpL6C2Dp5dtMIrso9GarcYIerMTy/ZKjZ0zo6vtGJhZquVRvtLztkVxF7OIh9WbLx3
	SEWjuh4wEm3X03PKXiTbiPMjxTHQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: F04D743194D8CEFC5E1AA712E845637E
X-purgate-ID: tlsNG-4011c0/1797847082-4AEDACFC-547AC9E0/0/0
X-purgate-type: clean
X-purgate-size: 3125
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

machine_halt() only uses the legacy SBI v0.1 SHUTDOWN call, which the=0A=
SBI specification deprecates in favour of the System Reset (SRST)=0A=
extension. Commit 5cf9c567c40d ("xen/riscv: use the SBI SRST extension=0A=
to reboot in machine_restart()") already moved machine_restart() to=0A=
SRST.=0A=
=0A=
Request the shutdown through SRST first, and keep the legacy call as a=0A=
fallback for when SRST isn't available or the call returns. Firmware=0A=
that implements SRST but not the legacy extension (e.g. RustSBI) now=0A=
powers off instead of hanging. If the SRST shutdown fails, an error is=0A=
printed before the fallback. Without SRST, only the legacy call is=0A=
made, as before. This also applies when machine_restart() falls back=0A=
to machine_halt() after a failed reboot.=0A=
=0A=
As Arm and x86 do, call console_start_sync() before the SBI calls, so=0A=
that pending console output is flushed. panic() and machine_restart()=0A=
already do this before calling machine_halt(), but start_xen() doesn't.=0A=
=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Tested in QEMU (virt, OpenSBI v1.8, debug and release builds), also=0A=
with OpenSBI built without the legacy extension. With SRST, halt powers=0A=
off through SRST and the legacy call isn't reached. Without the legacy=0A=
extension, the old code hangs and this powers off. When the SRST=0A=
shutdown isn't supported, the error is printed and the legacy call is=0A=
still made. Without SRST, behaviour is unchanged. Not tested on=0A=
hardware.=0A=
=0A=
I left the TODO in machine_halt() as is. It is now only reached when=0A=
neither SBI call powered the system off. Should it stay, or be dropped?=0A=
=0A=
 xen/arch/riscv/include/asm/sbi.h | 1 +=0A=
 xen/arch/riscv/shutdown.c        | 7 +++++++=0A=
 2 files changed, 8 insertions(+)=0A=
=0A=
diff --git a/xen/arch/riscv/include/asm/sbi.h b/xen/arch/riscv/include/asm/=
sbi.h=0A=
index 5b56c6b072..7499019891 100644=0A=
--- a/xen/arch/riscv/include/asm/sbi.h=0A=
+++ b/xen/arch/riscv/include/asm/sbi.h=0A=
@@ -54,6 +54,7 @@=0A=
 #define SBI_EXT_SRST_RESET              0x0=0A=
 =0A=
 /* SBI SRST reset types */=0A=
+#define SBI_SRST_RESET_TYPE_SHUTDOWN    0x0=0A=
 #define SBI_SRST_RESET_TYPE_COLD_REBOOT 0x1=0A=
 =0A=
 /* SBI SRST reset reasons */=0A=
diff --git a/xen/arch/riscv/shutdown.c b/xen/arch/riscv/shutdown.c=0A=
index 7047a0df3e..ee04dea037 100644=0A=
--- a/xen/arch/riscv/shutdown.c=0A=
+++ b/xen/arch/riscv/shutdown.c=0A=
@@ -7,6 +7,13 @@=0A=
 =0A=
 void machine_halt(void)=0A=
 {=0A=
+    /* Flush pending console output and make later printk() synchronous. *=
/=0A=
+    console_start_sync();=0A=
+=0A=
+    sbi_system_reset(SBI_SRST_RESET_TYPE_SHUTDOWN,=0A=
+                     SBI_SRST_RESET_REASON_NONE);=0A=
+=0A=
+    /* Fall back to the legacy call if SRST isn't supported or failed. */=
=0A=
     sbi_shutdown();=0A=
 =0A=
     /* TODO: Cope with sbi_shutdown() not being implemented. */=0A=
=0A=
base-commit: 4d908c5ec815a81eb4c98108ec3eb5492fa62671=0A=
-- =0A=
2.53.0=0A=

