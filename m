Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42344606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=HVbRAydp
Received: from list by lists.xenproject.org with outflank-mailman.1543890.1719291 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbT8-0004xZ-Hs; Mon, 21 Dec 2026 11:22:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543890.1719291; Mon, 21 Dec 2026 11:22:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbT8-0004wR-2J; Mon, 21 Dec 2026 11:22:18 +0000
Received: by outflank-mailman (input) for mailman id 1543890;
 Mon, 21 Dec 2026 11:22:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbT6-0004jt-LK
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbT6-00Gcr4-1z
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:16 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bde-e002-0a2a0a5209dd-0a2a45029088-40
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:16 +0100
Received: from [52.101.125.96]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290be5-4900-0a2a45020019-34657d601216-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:15 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:12 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:12 +0000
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
 b=vXpznpg6ZozSGG/8iYMYsJ2EbOzst8rR3ic1Abhs+X2344ptLapDs+StbiC654T0ZGQ9IlLZR1Vrd3rGukhlVz3prGR1jCsxzocZMNjNcKczOZNQn2lUauQ6QskLM/b0LbNAcsNvRb7aMgY8XdPBIrC2Rj7zMEiLrv/2esiydEXlUPbC3PE2uy5Xggz6e/cWKbYnQU6t3S2Agm7AQs495mKmnD+quhueu70cWZKaSY4EEw9+MDpGpc4PuU+hWE9wPsk9eZL6Gwpr3bZXS3YteVQWeg7KZ0IKg2bd++/vw4gKI5zUrcdIHV7bk+JRKXDCmaUuShil3MCOmZrL1c0G8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RfKV5oI9TJrzzYATU+2kRWo9PTkQJXRGAlesHJ8FBds=;
 b=LuF7cC/BXF3TQPkACoDgo8YCcumcuMwbW3zmkkhuGkzjH5VqbKHyaLdj6HbuHj+HRqAMurJEy6MwIUZIygq0L5NTMOeMIZtj2AlDFK4VmMfFoFxU058X9lFQxNeFGtT7LBp7a91WNFB+UlCdSHgtJIHOjG9mwdGa3dbtNel4tBns6pPp6EYRH2OAR/3yyRHrFPku9Kcz28WDeR0EMO7+piCHEevkKChK5XTLElGU8Yfz2p7bG4IawkHnbJHYYWHafBwP89WW37qCkocRoZU0tr/GLjYaYxE6/FdiISHngjjihcgEA8sDRjzKXveFH9gHkdqTlPukoHWkGneS98v7xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RfKV5oI9TJrzzYATU+2kRWo9PTkQJXRGAlesHJ8FBds=;
 b=HVbRAydpNxuJ+rrxAOJ3J8S7Xpgb58cWngEVfOmGaDoTkKruX2AkOG+l3qx7ycrWXB5DmgP/pNyLKjipR4kSOfvkvC4LPu/BZfsQ7D6t732bFyI18i3NYfMWz5cYJSqtbAT1S0O6Kn2UaWzIstOMfjdPzNdvD9IrQLbvYG7Bv8U=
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
Subject: [PATCH v4 18/30] xen/arm: Balance Dom0 vCPU assignment across NUMA nodes
Date: Mon, 21 Dec 2026 20:20:54 +0900
Message-ID: <20261221112107.338468-19-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P301CA0029.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2be::12) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: b5191d81-6b96-4f3b-1d17-08df5f54a8e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	bnMc8DXxJqUeIV9yltMDF2n5XAWe4QiNTnNUy7krxaQ4YHMZaqDviMIIQE8WdB2IlbWEeHNi+dEDCx/OX+9MN25DHpUPjpd7MYrqyW9AKHJRqOm/vAvIm0cURL+pjCps0PsPCWtpolQ8u6H3uBuUko0WOu1SYVekBSaDnU1GZGVoEfrsV6NQ4Iy4VL8YQbwqH/DpQ3vFdD8eMqd5yxQV/YuEYsS8xk2kimIZuHBN3Lyf5Ob+1qfmKAQVu4e5CrYMFZr4CelyrGREj/k/CFiydLLtROIsvrznnalRAasKLA06dcVtUK8h2ZR9ay7bJh9hLGfF8vAIPErysGMCSOLs3ZPZF9PH0y7NUpMzeu6pdvcqUNZffGkdcDHpuANKQRg3VA+Xt8iah+wStm0i1pz584iAe2loToAvNj4X/Kxoon4hTHRU6KMQKLGWp7U57lbAB1kiiTpjj4jNA7TWVZN4jOeITUTrHx2auVCx7aYeq2ZV5yQgA5jiAISJnamEvBqrXQm0YRhWdopZ9MlQr7l0lO9HafpzDJheCgwWhX1w3PV9mS5hq6/wLJR2AWUSQfDXzheED1SbVM6Jzb+fg2eWqTExIXrUyJvEHJu0OBb7QvStIgnv/G9mk3ngcGHkcQHDiIltFNQmh3RljDgUvAiNORbaRGm3juoZyXxJyBieONA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zWY6Es4MhGP8eKY6mqkRp7rKpY6KoqBIT+wGeVhfGMsU1wzBxHh2qE5S2ekd?=
 =?us-ascii?Q?8MDI5QHRFTkdqOll0RSRz3mK9DlHzQTId2A6r5/75ibfgTNxncNyv237DmkI?=
 =?us-ascii?Q?RyXDX08DQ7xa7dXOXPwv63H1XqheiKpKpAa93eQTqJUa0MvjSToRRPjWpwcS?=
 =?us-ascii?Q?6TTUfWGe/czu/MrtTJj6JJxB7536mBGPEENAYW88xun9CIxC12WPNcUlATN4?=
 =?us-ascii?Q?gR3MnBn2BRFFMwGyFfNoimn3QXTYCJICuD6Hoe655/r2qPCAVZ9PSUA5v5Sc?=
 =?us-ascii?Q?Bcagj/EUd52Bfc8HEIhr+rMy7odogkXzw+vVxUANYFGRh2PmrNx0CSLAjxf+?=
 =?us-ascii?Q?iO04A4/pACpWvsUFTRCYPpZ2GuJLUeikkaaz0gzH/KifM0mNgeNelLgdTOPw?=
 =?us-ascii?Q?TsHLipBTwZ4+AZPCAVufczdREcYeUZVMBsq3Xvdy2Y24XuI35gPfa0vTsWeW?=
 =?us-ascii?Q?riaICfJIASIeaY7BogUU7qH3RSk9Oqzrtv+4x1udNuUlfmeY9lkRfc8Iex1f?=
 =?us-ascii?Q?6faqoSoSX1fbTVNy3w/VlpxUqWqcA5OUh/LuyDZftSO52kOXbZkwSPaUJYFO?=
 =?us-ascii?Q?0Srkh8O9c/iCDtPzT/TdsFkK90VBDQQmFjogPOWaMZF4j3aUiTeodjUXVBT6?=
 =?us-ascii?Q?z+FnUKn2kKMDjQ1I9E2ZhMkRNg/djGaThtlE0/yyuMtxXHZ6Jhk2YZbhMGXa?=
 =?us-ascii?Q?tmcumahdB+PXaHrZ2j3XNDIsyQ6mhagE6OdiimJCr5mdmqiFx0D+enndvpZV?=
 =?us-ascii?Q?TI64U2YGtaX5WQMEeU5DLb6O91XaETa74n5ywTKYOSLFmsDGz2a7Uwz8fL/n?=
 =?us-ascii?Q?DahAyP80eqoL4FdMMyDPMQy0ml0IUXEpkvcJvPbA0DspwQjgwwIs6lLkdQHV?=
 =?us-ascii?Q?ZDXH01JWnGu4HmFMc1vSh7bk4vJuqPDCAyhEp1xEoKnpeoOYYzJIGVQxr8+k?=
 =?us-ascii?Q?qmkSnVh0brw2BJ84dm1Zsmhv4SveSqX0DrRIPKrGeyfqPSejcFxjo05aiXeu?=
 =?us-ascii?Q?m5iGPvd7Bm3R+phIXsAaxM0xu1Z3yPW4lgmpzWX+SHfvY02LHhgrQOmK8XAR?=
 =?us-ascii?Q?g1zmcP/ESABDdtpaoa3T1GFEiJKySpNYwzIh0brV87wVpbXVOLoP8KJl+tcx?=
 =?us-ascii?Q?OA9IJhvO/qtAnIi2qHsWzxvDqAgxTj+ZQ9aVC9UKf4BTCuASbQtN44hG4u6C?=
 =?us-ascii?Q?0pWKHNuTsqpURV5i5OuKXfmxprWRLjWIDvtAUFkXGpYk9FtQ33WcEK3ytOil?=
 =?us-ascii?Q?yVxVOJxkXQMy1OEzUeyJqzXJWIVgCfvthd/3FCck28Ow4m/cLN1EVTcAuZQF?=
 =?us-ascii?Q?WeGIFCLtvW0IlU+43t8dxdmEcJ+MqqXQycvpqIV3T1D8xATk2ds4m3nZDzjX?=
 =?us-ascii?Q?g9Nv3O350i0NJzLa5SU2HfLtSpTygIp3KBDxXTMkxCcvv1sHJzu9jQoc3oU1?=
 =?us-ascii?Q?VhIQn40yih9yF5Dk6yHgDjlYkgMGBnfk5ls0FYckD+xvnHqkh920g3Xefw4s?=
 =?us-ascii?Q?K+GEHUBaeRJjVQD9JxXh2ck2oUMNYUyYNBYa5lFuyNIMTNs6lpSsC9Ypy7hE?=
 =?us-ascii?Q?UV97qBePDx1bb6AWis1hk1U66SK3cBJEwgWOiQrhEeyAkIH1FAjX6OFIX1J1?=
 =?us-ascii?Q?Z/EyoQXSyxNk2MNJAA1GuGsmTzVLwknRTz33IwoMCKKh7YLkY6t/C8WL5HrL?=
 =?us-ascii?Q?SOSDYPskE6puWdh4AWIXq1GQ4167TLbHoQexVqJl9u7cIFoLeMscmXM3h+tA?=
 =?us-ascii?Q?SrBdaWxaPBggAr/YeGODTSCDTdWs3ZKDHcW4yCAQYjkblCOXAXNZNW4HQfmV?=
X-MS-Exchange-AntiSpam-MessageData-1: xUe22+K7/lxg8g==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b5191d81-6b96-4f3b-1d17-08df5f54a8e2
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:12.6777
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: czq/eIe5EWVRSbBA4NdlU0biStPF0e2QKigwPiMb9HsiXAAcaKZ23Jlawq3J9WigZZV/q9/vnE2KkvR1RamolQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-720697/1797852136-F83246C6-21DEBE7D/0/0
X-purgate-type: clean
X-purgate-size: 2164
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Configure the assignment of Dom0 vCPUs to NUMA nodes, aiming to balance
the compute load across the available nodes.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Reduce stack usage by avoiding potentially large tables on the stack:
  - `map_vcpu_to_node()`: compute the target node directly instead.

 xen/arch/arm/domain_build.c | 41 +++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index 58bff77ccf..6a10a9f87d 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -1291,6 +1291,29 @@ int __init make_psci_node(void *fdt)
     return res;
 }
 
+/*
+ * Map vCPU IDs to NUMA node IDs
+ */
+static nodeid_t __init map_vcpu_to_node(const struct domain *d,
+                                         unsigned int vcpu_id)
+{
+    unsigned int nr_nodes = nodes_weight(d->node_affinity);
+    unsigned int vcpus_per_node = (d->max_vcpus + nr_nodes - 1) / nr_nodes;
+    unsigned int node_idx = vcpu_id / vcpus_per_node;
+    unsigned int count = 0;
+    nodeid_t n;
+
+    ASSERT(node_idx < nr_nodes);
+
+    for_each_node_mask(n, d->node_affinity)
+        if ( count++ == node_idx )
+            return n;
+
+    BUG();
+
+    return NUMA_NO_NODE;
+}
+
 int __init make_cpus_node(const struct domain *d, struct kernel_info *kinfo)
 {
     int res;
@@ -1987,6 +2010,24 @@ int __init construct_domain(struct domain *d, struct kernel_info *kinfo)
             vcpu_switch_to_aarch64_mode(d->vcpu[i]);
     }
 
+    /*
+     * If Dom0 has specific NUMA node affinity configured, bind each vCPU
+     * to its designated physical node.
+     */
+    for ( i = 0; i < d->max_vcpus; i++ )
+    {
+        struct vcpu *v = d->vcpu[i];
+        nodeid_t pnode;
+        const cpumask_t *nodemask;
+
+        if ( !v ) continue;
+
+        pnode = map_vcpu_to_node(d, i);
+        nodemask = &node_to_cpumask(pnode);
+
+        vcpu_set_hard_affinity(v, nodemask);
+    }
+
     domain_update_node_affinity(d);
 
     v->is_initialised = 1;
-- 
2.43.0


