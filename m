Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C0A606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=sTs+6Otk
Received: from list by lists.xenproject.org with outflank-mailman.1520707.1708351 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbVCe-0008SO-UE; Thu, 10 Dec 2026 03:52:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520707.1708351; Thu, 10 Dec 2026 03:52:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbVCe-0008SH-Qr; Thu, 10 Dec 2026 03:52:20 +0000
Received: by outflank-mailman (input) for mailman id 1520707;
 Thu, 10 Dec 2026 03:52:19 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xbVCd-0008SB-IS
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 03:52:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbVCc-001vor-0A
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 04:52:18 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1a21e4-2eae-0a2a0a5409dd-0a2a4509e442-8
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 04:52:17 +0100
Received: from [52.101.46.65]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1a21f0-be1a-0a2a45090019-34652e410d6b-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 04:52:17 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by DS0PR03MB7725.namprd03.prod.outlook.com
 (2603:10b6:8:1f5::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 03:52:13 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 03:52:13 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qg+kfNTjdt59/2gTxKVtOVKnSlvsDzpRY1UB29pV9WbIZEVK4oeDkdOWccu+YIhYAGj4MO2EknXqzPaTiYqas5SliWrlTDVJPqTqcKQaim2fSgCRhLCUwwwzCIIgbVQxig17GGNH3+RBuQKHMOSBaZwiCuOcdVqMsr1zSRu8GO8rtm/gKbdYIMPx3LFn1U9rXBhcC5r5Q3i5u3G/R/qmIWme6Su1lOPAv+Wg+3M6as1WnisqRbuZtwNN9Dx4zLoreoUfNbfQLNJg0VY6mVcUfCEXGcMQdqHe7tk7oerImbsLAdm9xRdnqQLq3ORY1Qvavu+kxQPJlbZKDX+2jfeyNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jTT1yr2JNi9UGJvfuNiRQJkHEE+Ee0wI8LtjFnMdNBE=;
 b=RqB0hMa7EA98SsBVagMrF+iOOH3mKFawYIH2FVRiaUWK1e439Sy7ycagVkySnuKb0HbZP/FVjMOkHT3MflsMMoORksmF2pLvsAQpgCY2GAhrhT/IcO0QyNKQAU0s+3DYPWP4YOZ3MBV4uhPIS8RdBohl6O148fsJut6SUydh90JbNONKsfVNadBBNN20R5ap4qnwRz3pHevSIj52hgyZfG0JDbk2q6sXZdVyoBJj42nMRvhOMHT6PQoL5yH787G/XUqgLG69Um0XZHLEUE3NMpPh4jmwfc05OKM7xyAkOlQHepagsFWi1hDaZJA0R1qXq0NySQSROxdFaAOPzgOXRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jTT1yr2JNi9UGJvfuNiRQJkHEE+Ee0wI8LtjFnMdNBE=;
 b=sTs+6OtkHAXb27rvzYskTLumgYBqvoLI1fev4pLsrD1EcnaQRZxx6HMIklNnxex7cbjZcb4t9ZyiwdTo/4yVSK9M+C4LXIxRKI6Dd5on1PBUQZvMWyAM4Aws73xIZnon+szAFw6IauiQiDpwColB9CnkwZY5hAKm17HC8q6mANA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org,
	Andrew Cooper <andrew.cooper3@citrix.com>
Cc: teddy.astie@vates.tec,
	chunjie.zhu@citrix.com,
	jbeulich@suse.com,
	roger@xenproject.org,
	Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH] x86/vvmx: Advertise virtual NMI support to L1
Date: Thu, 10 Dec 2026 11:52:03 +0800
Message-Id: <20261210035203.466847-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1796116987.8631fc262581453bbf619ec5b2062170.1a230ea3e5f0004629@vates.tech>
References: <20261130041047.17741-1-chunjie.zhu@citrix.com> <1796116987.8631fc262581453bbf619ec5b2062170.1a230ea3e5f0004629@vates.tech>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: KL1P15301CA0049.APCP153.PROD.OUTLOOK.COM
 (2603:1096:820:3d::6) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|DS0PR03MB7725:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f78272f-0301-45d4-e5e4-08df5670f996
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|18002099003|22082099003|10067099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	zkJ/9bL6treX8os1r3RVw0bKEL/dnSrJAEv3Q56zp6f3MjYtIZXWm9W/It6I9Rz5iSvAxCRaYgWMU7xBhdq/KoYkR77/VspsGR6Oo1yhD0/2qw0E253brHzOBJ8GYJAS/SCAx1NqEHidNUBs6eXlH++SA6ZAqYGWCybauuJqgWxB7eb3p6eaEuv2aJtiy8BltLrHs1HHFS9McXzymUyKOf+U9qdJVRphxl4qlEzvhPk/pCAGR1VqmmioL92mzd3Ir+aY+v5wmUU/1wLZLZ0apRy7eqnzNdXGtVQ4OXYQCAntZkdA02QZUFZ3jgzE10D+a1QVkKizdqlvI6+11y4P1JhvnIEuRw5gSZ382DA2npN4TyN12tjoTkfrkF3EGG073vzFYeYflavF4rh2hBKr714X1PCpiow89dgYgBWfxV0KQ1EJy2qTsttE0oEmk9g3G45NFQWiE1TomX4a1go7tXZ539r6j4aBA6+UUWD2Dtb5VPIDbwtRRzUsCEYdAD0DwzMAwVaUBaclD349PEjhx5FvjQ22AyHNVikGwfUK5MCcsvdn5HeIjcTpXlhNKvr71iS/Na5HhSnl5nGoz6LOYGUbhyltSZA5ChlVXIiCTMUonB9c58IZQKsUNSGHf4CTP+GpZSwDNth3rQ3MZNtMFCUH1kA2CPUT1bJJB5oTz9c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/SZHPYhUxOkOFmE7MEvme27025JeID9nVrdXfZaORJQfal6rkHL2vGwRoolx?=
 =?us-ascii?Q?GYdR/Hlqc0fM0ihUgriVKnxOrmtLbYVCzMGe2nZAVnWJ2bhBiPlGgwZ5iV9v?=
 =?us-ascii?Q?0oBtVW27CNyFJU+2g8PrIN+DfejKBUu9lakSSDesW/jxt6XmywoO6oFBYvOJ?=
 =?us-ascii?Q?1tPXNATO+Kt8803RPho0Hy7QjYx7gFe6Ml3Df/6z/StSqABEBbgEU+UH3jTE?=
 =?us-ascii?Q?oIL5TTYdJv8yHhJOKjawaoqL9h0QHj8z3GW0gTRfflucdSLkhOonI/r9Dg1l?=
 =?us-ascii?Q?jzOgkAHKrwQIFu3Kmzle+sXh8PoEQuSQpXFqoV4HQS99N8z0E9d6lcPiMNxJ?=
 =?us-ascii?Q?1jxfdqUpJt1HgIM40a79o+p2z2Gkc2flTOH8lgbLumQNGnUUWP5teLw7AD6+?=
 =?us-ascii?Q?NidAGW70R9Kr/3OwBWQn6mMrcT0X5cp4nxWlLrmMN3PrYACi2dZQiIVQVMvY?=
 =?us-ascii?Q?6loQKs9nSxAQ3n16EGEwYOoMf+MwG0DBth1u4U7TDtIdZ/my76PNeCJG/Cnz?=
 =?us-ascii?Q?YMRkUnOseuBhJ6rX1K+uT1y7KI/T74B5Gix64Z4FSr/wyGMEeTy6Qu8+JGaw?=
 =?us-ascii?Q?drfAIc1FtGL+rryAMWULkehN45uJVPBSRfrYiQ+B9A9/aIT7zASWqMMzUb5o?=
 =?us-ascii?Q?XGviiO9WuqqJ9hW/bkMc6EIQWdSBl+V1VZ5dg8FEMcXkL5CcMUIF6HKkyZZ+?=
 =?us-ascii?Q?6JE8wiOVuHfyjPrNd1jlweb/U9UgzfaKZCFr2hKZHxstEm8FJgYnc385Xx+L?=
 =?us-ascii?Q?w2oTkmRRVpQxdR5O33FcO4KzWA2kYdKv1WmmcH8YEOnTQDp0KSTcwU2jpV3u?=
 =?us-ascii?Q?bYvrjqGKbk4WoNb1tOUYjhgC2Au59x+s6zCBRvsOBWsb0yMUyYNwbH4oQTtR?=
 =?us-ascii?Q?QwgBtEwzSDv7Sd9/Khkahv3jcIs9f5MZokoDWtpKpT9j6vb3btkew6ijlzzZ?=
 =?us-ascii?Q?jYm0siWA46z5LoG0SQ6MAVG2POEQP6INE+U4JFgQu2tCEdVoM668K/JKGOHN?=
 =?us-ascii?Q?vO6o1OIjqvifjxcgxLkdWjK1OfjFkfrlEc1zYYVjTjU3o3AXOnpLtL7gOd/2?=
 =?us-ascii?Q?PLv9IBN7K1KryoBitzApaa9CrKr0WrgCsuPAxY+ooXuO6wwV6HKOEFM5/LhX?=
 =?us-ascii?Q?JbrD0VF9sLLLKjXZThawRjAQKfkV7uKFpd++NqFAhjCvW7Y0N6dM0OM1cWxz?=
 =?us-ascii?Q?kWmFgdSjMNHtPgnI/5Wzp8Kg7+7NdLHq+xdZ8FkgHJ1dysm0qgmdAAPS8aIT?=
 =?us-ascii?Q?2kdA6l5zhTo+4RQ3X1BlH/GhM7pd4q3wMEEBfO4dTzURADKZK2dYGxoGZwRo?=
 =?us-ascii?Q?+LGCPCM50AbBL/EviCxIMRSssXLnzWrWUoqnTle9/6doYIRcCof6x7iU7xlU?=
 =?us-ascii?Q?3OetCnLpgbNmzToYz9No2Kcv+xXNyv5JbhCixy5QGtGkWeC9xDetz2PgL1qp?=
 =?us-ascii?Q?oNJ+eGbVLRvQcozqCZ7LiS978bwYDDxNhE0LX1Fw3BaCS+mrjR0paqhY1mcr?=
 =?us-ascii?Q?I4kVrPugCxpE0trkwg6FC9dlbqD9Sa32hie1evkuc+qV/Babz4fxOXachPVU?=
 =?us-ascii?Q?MDsxcWkojvKafau1Klb1RkBECran5iv5V7S4z4vj0d1ASu6jUYzUws1IaGVL?=
 =?us-ascii?Q?/A6JXxTZb10sHoOklDQjT96LajveQTmLxY9qw92qQUV7ZNX99KsuXHlhUwCQ?=
 =?us-ascii?Q?VWA3weosMdPWQIwUXbBl/gD+O9xygHiYwJtBntWLeFlbIkrNxGdMpcEbppDx?=
 =?us-ascii?Q?mO/su9iZ2g=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f78272f-0301-45d4-e5e4-08df5670f996
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:52:13.4463
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D4HNvQtgfSclwZColl9P57A0GCXvJuAP/st0MgTVik0PCMLYjbwOCdonSAB+oEixXyUVGCT46X2tTPk5a4ySlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB7725
X-purgate-ID: tlsNG-bad1c0/1796874737-BD8C1034-32E602B5/0/0
X-purgate-type: clean
X-purgate-size: 418
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D

Ping.=0D
=0D
This has a Reviewed-by from Teddy.  Could one of the x86 maintainers=0D
have a look, please?=0D
=0D
Andrew, the code is yours, and the commit message still carries a=0D
placeholder for your Signed-off-by.  Could you confirm that I may use=0D
it?  Once you do, I'll send a v2 with the placeholder replaced and=0D
Teddy's Reviewed-by added.=0D
=0D

