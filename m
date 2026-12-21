Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10470606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=iG5jUHUC
Received: from list by lists.xenproject.org with outflank-mailman.1543872.1719255 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSy-0002wB-6P; Mon, 21 Dec 2026 11:22:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543872.1719255; Mon, 21 Dec 2026 11:22:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSx-0002t8-C3; Mon, 21 Dec 2026 11:22:07 +0000
Received: by outflank-mailman (input) for mailman id 1543872;
 Mon, 21 Dec 2026 11:22:06 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSv-0002NA-GM
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSu-0057vu-Pb
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:04 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bcd-bab6-0a2a0a5309dd-0a2a450ad232-40
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:04 +0100
Received: from [52.101.229.119]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bda-f2d2-0a2a450a0019-3465e577f1e1-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:04 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:00 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:00 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rvcd8nMF9K7lH2CIy+XxkIlyGGyfomhE6YbsMpSQGt9Tbrd0+vW/bMy+PIxehMElLqjwjuKo0KQgJv0oqRIR/xcklvEorfM50I7/kkzE+Xpo2rxqixwvpLLuf/qsFGCXiRYr8fgED0wt4iQbuyZC4hqYKGWj3+KIuJat1CMGl6QmMby+JneVKUurWLy26ic+1+fNH3KDa4diEsnDc13ycKXrRiJoE62uZOEBgd1V2F7j1uCCnSjQpYiFk2kir72DrbDy3KO3RdPHtzBhP3528LBl2gMtPbbNPMFVouNdksbfQKud8MkrdX8DF4y3A/q13qzdIrRUapVoWOF8+3swSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JcP6L56+4NSPWKJfg61Hnn5N9Q2paM2Lk9LKIwnL8Zg=;
 b=mW17KC9VgiVKnLozHNue/vQy0EkkdsGaoJ+fqkIBNddJ10hy3aIWdDQT+QPvQj52nIkudNPDD0UelZp80II900J3iVaK6SSCG+HNirv6xeJhmfEcTMGpAEAF6cB1/ln2zyuBFHLZE3dqtc8uBek6bM+AapajqbzYj3u4ZDg+ONmrJQ9MmZw/L92uH2aFwQLA7XuPl5U8og5vTPsXL0mYy58vwYg18ZrlWhkoBE7t+YvLgvhqBM+hx9fkPfO/1B/rQ1/LG2Kd/3vKg7jEqqo2IajLI2y3nC4LNIYS+7kB/YwBfYjvbSmusYotqy02PGPvDL2JfhSjR8Eprtovf5Igew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JcP6L56+4NSPWKJfg61Hnn5N9Q2paM2Lk9LKIwnL8Zg=;
 b=iG5jUHUCF9i2GK+to6S4e/TbVRdX/yrkBRswUB5AWlwgmrIuGruS3u2deeRPVm8Q99E3pn+EOyK3j+6uKiAuuAhBYYo+ZcHd2uZeE30kjlFRZpM0Lk68K1gTtPt63LjO5ettVoDGEu/uwG5PXbASv8PRGGVLkedgVoEb4zoC2N0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v4 15/30] xen/arm: Set Domain-0 node affinity from dom0_nodes option
Date: Mon, 21 Dec 2026 20:20:51 +0900
Message-ID: <20261221112107.338468-16-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0064.jpnprd01.prod.outlook.com
 (2603:1096:405:370::15) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 83063f8c-d7ab-4026-54f4-08df5f54a18f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021135927099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	SqETVfV5sAEm867L65u2+kIW+X8H9ipYwqJWesquB0ejxsaJaeOlCmMofvuiFIMmH4TvgcuKgW9QQvT6I4cSTXWoKZvuuTkk9j4OVev3egq29kdGE6bfU4ir14KZNukIYAgOWeTaNxPoavrqpkJfnN9NjjS6PQG+m0kDZ4rh5YJMHwPL+8HE6Eqy496x34wxbglgGUYl8ONO6IRk5ZU8PJJ+Zd43zieVv0mhM52wDH7BpJLHZWjntU51lWR4z9ayB2KIjE08aBG9o7KVXe+h+mW3vIK976+RvreUSo9iRSGK8x1DePigBkzBTt3CHmEA8nyChPbwBpD7cNCUWpsZtzDp1o46/FM5SByngAn/rfjCnqIBYw6wv1lVj17a5Rd7tLjoqi4ELjpO4e+kHov8cVzlc+KK8MBj6+NQ8LpE+snT0rfkYi5rE8271wD7nN/4DGTrJwYoIhBIAzRH7pnQQ6QOkVNfmNsm7RngnlAgid496YsscFF4rHM2gkqsiQ9abnn9X/jau9/7fL0BTX0L5CQsqVEZIXcwIr6B9tWjswi9iJmtQLj7wgP7U7tMgh2sNm0OHdA0vEZVLIFY3xm23lJMKvBBa9vCovsKoUK8/NWiUhkBanXhumQp44Fa8ILA0Emd7V7kYmECLn7ltFBsCiwa4qRBWZnM9t8DW7b0lJA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?p2/QPiIDZyvoaq8N7kF0UFF8YU1ibvudfzTVD6zPh+eySLGfORwUk87FDnvb?=
 =?us-ascii?Q?YeqHFjFIWdDVwDjeVtL0LGr3NCyty7/B5B9TqC4PVn6yadRf6piumjq5GcD+?=
 =?us-ascii?Q?vMwSUBfU1IB/ZDJBbR8StVxhcj4foIltSRx660jyKlbIa81XJrm9i7fBjncy?=
 =?us-ascii?Q?Ni7fTQPrHkD0DhTp4+NXbbPRyI502THIuN9A30yWtjvrSbFyruvV//fBI4KQ?=
 =?us-ascii?Q?2e9dpTi308evd6shu3EcibcmatZsdC652tceU40lPdoYNc8mPLDSNK+uhMXi?=
 =?us-ascii?Q?HIsC3vx8ZNNWli31LaE8raxVMByOnepqJCLxS0pagHNpD46iST1Pf4lqzzWu?=
 =?us-ascii?Q?OoVkCWQZsmbjxSwI7hkawgAShxXO500hHLI4xGKSQbaESlPKo7pR/7yGZmI1?=
 =?us-ascii?Q?UtPPo0FGn/ZO81zGWYf8PPD5bEZ3OPKHzNOr9XBIOK5oay6sylUzDS0hbLO9?=
 =?us-ascii?Q?p+TgrNwY8Nl/ydcQ+4saoDCMS/IR2R2pkLQAmLalDKtwt/QgHKaDs3BAM9iA?=
 =?us-ascii?Q?uTjXo7n79zvNh5LaClh5f1sUyByifRwAbx2f5zqS0J/aUG78mLErtySOYqV8?=
 =?us-ascii?Q?O/pAcIAhtKCdGh4KMBZTjQ+yJ/+Yu+uRLwoiW48pm1DGxlMYvmV5ccYfeefZ?=
 =?us-ascii?Q?YoWWSetbrsDsUQndjP2qVqlS4J2DMdvWC1wlpLi2QRTsvPjFdLMhfcDxfZW3?=
 =?us-ascii?Q?rB+Iaf8R0FLJ9ml+l4bT7rpayIDXZeQKcEMHsIDmccR3ueP4tCIT0ckETE3P?=
 =?us-ascii?Q?DFckQiFIuLE3sqR1YSTNM1fZGd0TUFcd2M9pdq5O6d6KJpLAZhnqTh/psTTn?=
 =?us-ascii?Q?X5MSBV0QKWtj0mRwMHNbr0pGwssBc0LMRHYteIWmwdkc3nUvS++WGTT93stF?=
 =?us-ascii?Q?Pp+VcL8718+g4lKptn1hVjpMW9Vgh7OMuGF21vCanS3ZKbCknkERIbcl6Ary?=
 =?us-ascii?Q?JDWO7s0Ithn7byOExaUN988xiZyNboQDPv7A2ueu7ri8dlPjbbeVrL7EJPiP?=
 =?us-ascii?Q?VDP0+dckOpT7WG2egcHnN993DoRym5xWgtMgkVEnzvIjQFhuXHph3MdgKkAx?=
 =?us-ascii?Q?+cI2Lz2+SMHJGnBSpH7L/JZFtlNJUQ2EeluzFEOX/jLgf12Q3KlhiSJuBrBx?=
 =?us-ascii?Q?EBS33uB+VJD3BqGFN+Rrr7SPoHquow9//1VVOxIdm6bO2Wih7SrzWNX0tKvO?=
 =?us-ascii?Q?/wYQ6VgrRDDKgc3PAYTw6L190iBmbIBe4kIY7Y9RNgCFaRsULNCBK8x2fIpL?=
 =?us-ascii?Q?j8EgeEzbXloBTzkKyMibZPAu7Hr98TogSw35AhYaeMcxhlfu+/zHFRWr14VY?=
 =?us-ascii?Q?UTRctWpSYkUZd4w/Zgtq65AOgBUWz31zybgDcWegW6chjHjFHgRsiL+bxIy7?=
 =?us-ascii?Q?iNt4icKzSRJ8aL9HX3KWQB2tST6xtvAdIfbAH5IHTMJnZ6Q1TJhUrgCtNw/y?=
 =?us-ascii?Q?q1oL6NmrzAATEJSvCtsCpY1P5xncOzxwZw1NAmQ1BdRGpRwI6/fKBw8M31zm?=
 =?us-ascii?Q?7n5TpkWdmGTOwqtIwlasR1a99fo+/wBy6h7FJKr3kK08ddhzBMJCj9wxQINN?=
 =?us-ascii?Q?kamvWuAZczpSidVFDrSC0Hd5fEPJ9SzTwOUq3d6YtEbFJN7quyYpdHlrypP8?=
 =?us-ascii?Q?IFoqw88wtQ8KZen04zLUGpKYiLxqi6J8x3X7DBazvavQtOqBAfSgs91UaCnm?=
 =?us-ascii?Q?7mUAEYePURlueFje2WYC7/XAzozNtNoANzqaDBvYrqpClDxVfZ7ke59wCwG3?=
 =?us-ascii?Q?r1UhgcBQfv6qtCAQbpEo90dyVTPTvLcEt8W844bryf2HfpGPUOaDHROI8TuS?=
X-MS-Exchange-AntiSpam-MessageData-1: jHI0dxV7QjM5WQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 83063f8c-d7ab-4026-54f4-08df5f54a18f
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:00.6167
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1wjJZJ+nrosYhigT+Fvtn9yEFRO6UnvA6qsJ6of7cBwyLvHhpRcbjJZ1jhlz4wbIfQeJ8v1j8gneeP2G0dNw+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-4011c0/1797852124-50ECACFC-1899FC26/0/0
X-purgate-type: clean
X-purgate-size: 1182
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set Domain-0's node affinity to run on the NUMA nodes specified via the
'dom0_nodes' boot command line option. If the option is omitted, the
node affinity is configured to use all available NUMA nodes managed by
Xen. When Xen is built with CONFIG_NUMA disabled, the node affinity
falls back to using only NUMA node 0.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 xen/arch/arm/domain_build.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index e14cf4562e..fcda65b8f3 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -2135,6 +2135,13 @@ void __init create_dom0(void)
     if ( llc_coloring_enabled && (rc = dom0_set_llc_colors(dom0)) )
         panic("Error initializing LLC coloring for %pd (rc = %d)\n", dom0, rc);
 
+    nodes_and(dom0_nodes, dom0_nodes, node_online_map);
+    if ( nodes_empty(dom0_nodes) )
+        dom0_nodes = node_online_map;
+
+    dom0->node_affinity = dom0_nodes;
+    dom0->auto_node_affinity = false;
+
     if ( vcpu_create(dom0, 0) == NULL )
         panic("Error creating %pdv0\n", dom0);
 
-- 
2.43.0


