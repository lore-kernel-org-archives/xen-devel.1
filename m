Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B32606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:31:36 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1507286.1700295 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXs6m-0000Ue-EY; Mon, 30 Nov 2026 03:31:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507286.1700295; Mon, 30 Nov 2026 03:31:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXs6m-0000UW-BZ; Mon, 30 Nov 2026 03:31:16 +0000
Received: by outflank-mailman (input) for mailman id 1507286;
 Mon, 30 Nov 2026 03:31:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xXs6k-0000UQ-Nv
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 03:31:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXs6i-00GjZf-TH
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 04:31:12 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0cedf1-8faa-0a2a0a5109dd-0a2a4508ca58-24
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 04:31:12 +0100
Received: from [3.110.59.172] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0cedff-f659-0a2a45080019-036e3bace1bd-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 04:31:12 +0100
Received: from 40.107.51.143_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 591CBC0010C6;
 Mon, 30 Nov 2026 03:31:10 +0000 (UTC)
Received: from PNZPR01CU001.outbound.protection.outlook.com (unknown
 [40.107.51.143])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 6906CC000429; Mon, 30 Nov 2026 03:31:06 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PNVPR01MB13585.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:34d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 03:31:04 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:31:04 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796009466.429000
X-TM-MAIL-UUID: 1b234c65-7ee7-4c8d-82ad-28f1fde4219e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mLnLaCpLm0IgvgKgpgkkrt81Gvq8YjmS2OOs2OpGsmetrZBXTEa3FnbMftFAFGcRswZMCLnv/8tLLbjiJavnnVB+k6EvyryD0hgqENEQrSXVmV56oTLn1q0N3yZI8Vo/DDJuhGApYBQnT+f1PH7olDDUit8+0kzEtZMlJRqhCFoBu6iZcIH9+6HSmkcUQugqlhReEPWoFzzEeg+o/XPEZ2AsLRCrHmgnJkyOQSA49cb50DgOIEL2XR59PAendYq2+1Q9Du66BHGqZfep0UkyyWUR4+l2fG1rlsQ6o9PFCioLR5h3smDgba5s85lcy1SkUftyLxVf6Psh63sn6IIj3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SOslFVTPz5y195EX+WtOdWK9anavPXHyU2Ad6Mq5q2I=;
 b=DFSIiipLn7Ooihj5NCeMMS8Z4WQW2IIhiifsqjuOuNUWYCJW25L2tLR+qIp8QkmX/Yaxoc58QCJeAxYtHT8xTlTk/E6SJugdgpD+C08BS7WGvPmz+bHlquZTU10uvBo66yTUosjDoJ8uscHCP2fhn/CT7ZAre4GQly/BmeiMINxnSCcm7sxfGOVW6zmnRzpMA/hY526WfDxWdlLt6kendeuHCuyyX3P8UyL3r1iFqKVShYy/SBZHXcCM/GhvxQC66fxrksnTeHjIenvbV9OOKMXwCsWKzsjimwhDqQtI/fW9ie4jP1ZIE906727XQsCjruLqW99hkOG/2178H3eVZw==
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
Subject: Re: [PATCH 0/2] xen/riscv: make machine_restart() reboot
Thread-Topic: [PATCH 0/2] xen/riscv: make machine_restart() reboot
Thread-Index: AQHdflcCVjVULQ1VPEqVO8X9w+aVs7dB5gyAgAQTVBc=
Date: Mon, 30 Nov 2026 03:31:04 +0000
Message-ID:
 <MA0PR01MB9217A2552963F806D34DCED8FD4E2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB92178FEAFBB95A225781351CFD412@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <1795785333.8631fc262581453bbf619ec5b2062170.1a21d259ada000bb85@vates.tech>
In-Reply-To:
 <1795785333.8631fc262581453bbf619ec5b2062170.1a21d259ada000bb85@vates.tech>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PNVPR01MB13585:EE_
x-ms-office365-filtering-correlation-id: c4c44a73-53a1-46c7-f87a-08df4e925d19
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|38070700021|10067099003|56012099006|261026121527099003|261022075727099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 DgF/2MsnHr98GfzbgIJZJ9VLLf+4W6Ltai4L7w6lsxcnbZPAM2p4xhIJZOAHENjkeZlG225ew+eXxRJ2wwzeWQkrCexmI1ew3TnthblDwQaY7wE57Sa+4+/gAq3KyEbJv4dKnMN/7cDkQQh0I3HYKS+DYinkbyhgn/wlPNdIFsudWzge2fchNZhboDTAdAkavgXyFRADpIdxekm3+0c3i/1oPWZOZ16fxFSaaNv6YkotkdWzvSovqBkHZp/UUgm7u73GEFWh/rTOi1Xynac97Zs/X5rCYVMwBhtHTa30VjMBBHheL8Xr4qa98gbrfW2TNm6ZhP0zEmC8dc6z+HwjqYnQeg7bS3sC3AW7QogJAUSpjq8i32nEeJLNMcSP25Tci2WCHBS955NO4uEgf+uVjwR0UbNeGQOjMphaToVAaG83jFYDCuAtczeiX4HC+gcot8STVKDimGgVy2ieWKBcL2OTAf/uM/ebMu37UJDaOH7c3CYuRtWHLUkRRAMmDTRRmf4/bram3Eo0NFuV2ewvrrFF62RpENbcg2zUYoOL5pvVdgpYTjDySj4KpJ8Hososa0XvCBjCnG9vlW/EbmGgs2vXNSWQKj9hod75jiOoo7q9hOoUtIRBuUHtE5wriLsijrdLdDgvYQYvvDvplWuGB9JP/FFNvuWi3Kw8Ig7yKU2S4/Ar0OTb9WkW/2lz/xYJudtyVcaPZTR6EKBQ2agZww==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?d7W3E5W/HLX1ZTp1GfEEZ3hN49qOEi1OJ2WA5N9ZlG7rlKKZcuCrvgLs82?=
 =?iso-8859-1?Q?z+ZH+JqIR7Ymmh/M5EN9kWeFrLvslWHF51tlbkj5EHjNdSSDhzXKbaA//p?=
 =?iso-8859-1?Q?BspsmQ3WEvjWZC7qu8ob2+n5Fjh9t20jfy4ySBkNDreVWzGy43G2+5g5Ps?=
 =?iso-8859-1?Q?g6kRB92US9r2Y3XIAGzxmnuABiENbCJ7ElxcAHMj0+C1jLvXa4wTEcjg/Y?=
 =?iso-8859-1?Q?ufA+OqKmO1y828DBzplK31MN/Nxy3q72jo++ZnFhhCitEhX+OfEcfmWWpe?=
 =?iso-8859-1?Q?f0IniCGRUJyuKrPjc3FpwBPH7ZXOtWGkc6IOWTd87x1/xBQgcPIFXg17QK?=
 =?iso-8859-1?Q?KOCQu3n4535DOBL+5jaWFN/vsc4N3jNBwnp3oiLi8cKck6eYazrU5Z5cr7?=
 =?iso-8859-1?Q?4oDFLoWQdjI7t08ZQI34gaGmB+ihS5OSk//uiT77jmrBnolUjeNFQ+DUtL?=
 =?iso-8859-1?Q?9rWB9zFluPEBy9W+a6qM4JpyDOqa0OHVPqqESh3rD7KvgPa/q9l3knEVWt?=
 =?iso-8859-1?Q?Y2UBKaFSWSwWc41PWnCmsZPqIvOWpzEwYw8zKm2ypJWwtoDyWMpq83mIHh?=
 =?iso-8859-1?Q?t9KpCJzh9YgcQvOgjiqyRXfG5LifvnCNUCv2mNrPZyb/VFjigKDZRDZdtz?=
 =?iso-8859-1?Q?SVdxzfGqxW5Y9ia1w2pWai9qOABo9SzI+tbP6KetHywQIpVeutV0SohNoF?=
 =?iso-8859-1?Q?pKsSxoL9yAvCqizouHa2hyXZXuECfRey2fERGElLll1M7nVU+L6XSZ0/Ql?=
 =?iso-8859-1?Q?W28i0miZZBaxXndfnr8H12JxXOAvJwgTnDC/T7LP8ovWuP9IMtduG8YbZ/?=
 =?iso-8859-1?Q?3nHxbvzXMWiP0ymGvvOCVGq2V116FOrQSq7oQFRpznmWsNe/HQW+IFJ0nv?=
 =?iso-8859-1?Q?SllKB9sJnAOBc90Y9V8nqqgwFv3E2P8Bv6bE8hFma6p4zktn+dMpBUotxJ?=
 =?iso-8859-1?Q?NiFZQMtn2S4okKNIER16egRTzwx4iMGxxTv3vrOTdrh4zVheiM4pbB+53P?=
 =?iso-8859-1?Q?bjOygazXH3EzW7lqY662wOFxNLw5FKxucck81Zb0m6rLPeuUO/0SpRlJ1G?=
 =?iso-8859-1?Q?q5qhJdJx2Ign/lRm+/2qnWFrfLu2Czuu7t4znmII/6Ch+yqJwibxvebN+w?=
 =?iso-8859-1?Q?7fLkQz7kjyiW/OyqYwkHk2fHHDO7UFYUynMLp1GpH8NcttwwOJJCXKDUfz?=
 =?iso-8859-1?Q?J9VmIjrrCEOxcwpkpjiMLYA8fzoFX8ENIFUx3YdyhlJbwnuI1dHdLO4OeJ?=
 =?iso-8859-1?Q?JzSDcpVv/mNzYTfDsjGujTkgZK2iEr91gKAOEbYDbXqC15j+Pgr4Kdif5E?=
 =?iso-8859-1?Q?SsNySwmWALLMOzYJT9jPJoBWEjBAtnLiOXsCTPof7j3QOC4DIdArUhRRa5?=
 =?iso-8859-1?Q?S/I39XbOabA1MGoT+bYela85WZcyy9DRFoFLB7BGufY60CvP8P71ILrRoH?=
 =?iso-8859-1?Q?U2LXJoiy4LnvD+GqYd86jnS55aKYfgADv7SQqiVCBp0+A148cVG07WBwq1?=
 =?iso-8859-1?Q?vwlYVzUCl1Rp/Z0DhQ9HPfmQEpGuApRNf6HPJIj4l82dUxPsNd1NpkaIJa?=
 =?iso-8859-1?Q?LDqREODgJHAzeXZ7eoPLi+Sh1gU7BSGyJGZDhmiD8Q068tSt4z6xy3/tu2?=
 =?iso-8859-1?Q?nbh5BEJt0KEv1L6DZXb2GVhhzcnMK5xs6MiEEseclLPCIw5zb6D/oKRHty?=
 =?iso-8859-1?Q?Bmm/9iEVMp591DpRdLG9zpL81w8fqGt48hvFF4bgI5JOMgPF3/bH1X54dg?=
 =?iso-8859-1?Q?rr7HUUXj+Ggq9FZzkiJXtiQqL/x+Ntju+umhv/WK2b31BUr0QQuLy7U29Y?=
 =?iso-8859-1?Q?WePg9ngDj66KUqVoQyQutLUldrYSEu8=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	S/JHnqjwLLNuD9ypJt1dl1J2ek6q14QAkZWk2zNGvNPFq//UsQlIA63HpAwA2+u9djrukpEhqcEhmj+ps479Eih0wZeUX+BR66BVx1XlPlWMtsJcdwHGORSFd2Ms5B25ih4UohnMB5SCWwy28SN6G9x6AWAx5RbI2hoL+ZSuLPxfj3bsJahdYvGk3eSo+odmMgpa9dzWnB2VWNN/bkr+GRfOW25bs/xAMG8AmYGcOLquPByuL4318fSqRjPrOMKs4DJtB4VhEk6iAwnazKbZSyo1XfLKUri7Vrlm+VZ1X7at/RiEB7UEpAeLfWv5zozUCTV9W26PnhPKic94esLiWA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	E/J1EPo1xM9ALQVE8ntjv7Z0fo22FVd7PfKxAeMCdkBX0fH0eRq0ZzC1koRh/d7DYL4zj4bOHIa4ED6SIwt4970dRuBCcWGfUxq7XzI0W0zQ3e6Mv3rayTN4oZnvq8qLuBUt91dHCtacRJYobbPOOGnLN7b/NALL4iimeefBnZrkW5tuTDeoNtNENHdOZTUqjZUv01+RTCpfXdrg8DUZ4FmGKWnfoXjRAx/4RT5vmZMs6Bg++Ix5cpcwJDQ01yMkVlbbzuGwgSEyRn4VeGxccDYR2YTMcgL/WIN0WVXxxhp/LWqDA3Sxdj7a/llNNLOyMR11C1gfa8ShIhZdnDdE8o59u9E9qByFxPKG9lMCnDbFvRkCzavoBuWbRJVu5ZNS0vZAcUcHqQvCl21umjdKBWY3iDzNLxdJQppuMAs4neywjWaLeovSEhjIklrIlC4uM4iUfCwcLm6llaIs5lzC0XCvl6/B//ALoVDT3CqdFt+hA8+ffPoVd0u06zmzEYkcIZwj6++gXigRHxzZX661n1mutHffREtRw2Z5DaWTUHCftAqC/4kRm5MyGYvmu690HGVMgmAMZGXBOrM59x2VeLp764VqpUVfpotTyeI51G0=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c4c44a73-53a1-46c7-f87a-08df4e925d19
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 03:31:04.3680
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hWJBmXu2dDVJRAFue3KKRHxXFlm6KQBPIvahvFtUuSkC/+/FoweF+aCSd/fuGUfbXzoVycE67BQ1lKSzcMaIYsr3uf8vkT9GBvA+HPU0xVY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNVPR01MB13585
X-TM-AS-ERS: 40.107.51.143-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30352.003
X-TMASE-Result: 10--9.858100-7.000000
X-TMASE-MatchedRID: L8tZF6zWW2pCD2A4wqgJu8IQcQ+ZkTli+HAk4j3F9/Q1m6otIpnh1HE+
	YGvMQ1H230FFlxeD3nk7bSoExspCHV7vYdUZFJC+Jw66cQh/R5fpeBDMMO09LtsyaR1FJJObeRL
	Y0tu72+vyuo2YhFhHLwpWhIBzvUbzOgWfawrHoLqxkiMlzRAr9tUusl/JVaRN1uiOEobtY6rooQ
	k7tJHpeKzoLSjeOlY3C4F2niBR3WUdSaXd7hR6LzIdWWe6SnixiZHHs5XulrMd4vj2W4IDxTnxJ
	qun3snzF+p38MndnJrusRtB/Z90Tgc8VBZ1RYAWvUgi5o0eTadoqh7/INC6IMjkiA0/eb9ueW7I
	OmrzITc=
X-TMASE-XGENCLOUD: 5b46c991-707d-4e48-b31d-716b97df69ae-0-0-200-0
X-TM-Addin-Auth: KqkvHy9HSe8gNxAUQJhjpsc+RC/1dI2jpCzpFqaYaPmJ4sb8H32enKFGriB
	SSx/m13pQ3zpfbYg22uw3Kjg6Opb7ZWD4pPbBOVwAmkdE3IgGnEUIyfl3Mg1HCuuTbjdgBq61X1
	g8Om9gWgrFGBzyb14MwO16LVsNCWsum2qC/RoBhO6H6ms0byQEKM9RWR+ZyxQXPpwGCHwtJ/Xgr
	uoDNsb6tA0YIagiXPHmzW/brdec6mdSSVDYdiKuQNGS2jrr4u7AceXyNBW/r7hra/1dsDrQqknd
	Zq9/Ejy7YqNKhf0Y2nHRCU9nj4MfG59VFFdZcrEqqhYkBSvEmySxuBPtwQ==.2AXtzsuDV2IEcC
	RnTpC/zx4vylYf7go8PJle1eRIKZNEVS4Ovf4J9r/TgBaazZWqn2ZUk2vSUsF/sufquHHOObK5i
	T12G0k5S+rQlyOYBJJjRgKM+/ihVwqF83LQ2DPfooJHLvXD6YjGoLNej4JZMba3iWiVH17okiVg
	uJjzp9o7lsKW3HBe28fcuLXl13Bvypuw9e6+mAYwUJkUpLaIsMT5uorwLdbL1LIsZ8xsI8wEh/W
	mcLjiKpFQEZyMUIE+ULtSLC8wsKAO/l1xRuSDasaVmbtAekq8stjtBvztWFPrgmCDYfX+KT90VV
	0rGSAj3RhkAT6cs8PlnvkE6llkCg==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 2D9DE1A47BC12F20CC0645075B357CCB
X-purgate-ID: tlsNG-c1860d/1796009472-CEB4187B-66B9DA3B/0/0
X-purgate-type: clean
X-purgate-size: 484
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baptiste,=0A=
=0A=
Thanks for the review!=0A=
=0A=
> I'm ok to align with x86 and arm on that point.=0A=
=0A=
Just to be sure I read this right, shall I add -no-reboot to=0A=
qemu-smoke-riscv64.sh in v2, as the Arm smoke tests do? If so, the=0A=
QEMU arguments in your QTB riscv64 machine would probably want the=0A=
same.=0A=
=0A=
I'll also take your suggestions on patch 1 (the commit message wording=0A=
and the early return) in v2.=0A=
=0A=
Thanks,=0A=
Anandu=

