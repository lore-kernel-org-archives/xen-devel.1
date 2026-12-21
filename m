Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF39606A332
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=S/wSgKrr
Received: from list by lists.xenproject.org with outflank-mailman.1543877.1719273 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbT1-0003ef-J9; Mon, 21 Dec 2026 11:22:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543877.1719273; Mon, 21 Dec 2026 11:22:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbT0-0003YQ-TF; Mon, 21 Dec 2026 11:22:10 +0000
Received: by outflank-mailman (input) for mailman id 1543877;
 Mon, 21 Dec 2026 11:22:08 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSy-0002zq-8y
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSx-0057xo-KI
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:07 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bdf-2eae-0a2a0a5409dd-0a2a450acb80-2
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:07 +0100
Received: from [52.101.229.119]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bda-f2d2-0a2a450a0019-3465e577f1e1-5
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:07 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:04 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:04 +0000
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
 b=DphWyxCP1dszUIYV1uZVlCFK0LOOa90+uxlds6zLhfNngE9srryfluCj4RnahVsF06ruv1mpJwoQsGC4o0KFOdZ3Vn5g8+yfALLu05d8QoDeHpH2q+31EZkJk3a2JfiP/n6YAKoX7bvH16SHwOM0tX+LRpzP/TXWAyg8ifCwXvntdarkhHHKJCZVM5nYDfaVL5LNmStH7tNdvqABpWckheCWCmzLQ9cA/2yUi12b86HW3UaKVSHxG50/+lQ4RtE+MmevgV14aaU6nVrs6Er4nsAGlqKViEVShief16qAnf83MwZ28EBkibdoS7FVq5kJsP7NZJdwbvDKog8UhvNybA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=px8CtKun7Fw4iSEHRR16ZCra/pJUtUpmBOreSLanXsM=;
 b=wyEeYnP+Bh6wZV9L+UM3ZJ9QspJghHweYXjfqKoYQtKp7sUU7j5uuVaT942SKoDtXfK+5R8I7ixV0DqugTPk9e1CAtAIjhXPIdJgyq/mT86xNG5zHCg1ctBTeHKtVenK0qRjlc5NzZ3SPL1P1Aoce+vTXmWPM0vKEDEGEVsFiEMMP+XnSolFozXOuL8mK2wP/nO61Z3Mt6REaspF8hLNPKItbEEhY9D+sVKYPiJoeefzLggggokIe3OCMBV1uKpSMYGBZivWD8TP0KshrZG06reaaVTWd9M7725M1GOSOLvzwjrvlDjsMcUSShm4mAkkKiM2cEHeeP6dglTj9JxA2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=px8CtKun7Fw4iSEHRR16ZCra/pJUtUpmBOreSLanXsM=;
 b=S/wSgKrrzcE3Bv1atVXa32Fz+mscblhBKphN+wyGFYAwW3JXGZ72g6dN2RnVUdlcBSC2QAsRPXJpUA+eRNzEH288evbqph6mFTVO4dv0UpDjIEx6/n2lARzEmy7X0M4lxMuy3tJv9iU3peWZqaDvElcy9UDqWcGH1DFg8xFqH6Y=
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
Subject: [PATCH v4 17/30] xen/arm: Reflect physical NUMA node IDs in Dom0 memory DT nodes
Date: Mon, 21 Dec 2026 20:20:53 +0900
Message-ID: <20261221112107.338468-18-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0061.jpnprd01.prod.outlook.com
 (2603:1096:405:370::16) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: cc1dbce5-98e7-44d3-11b1-08df5f54a3d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	GFAaxa3MKmRZhBvrGlPE5XDmzhPVy/1e+lJfpU0r4gXf6Nf7xFRs3alHlEZEcA8QKg2EtvxyPWRg0fITALZnDsrEhIBzbEQcMSSKzJBfn+QtrwPXqqFaceRpsr+MBzDrSBiJH8aaTQluNfh3h2xwEMf7n2K+BAloOuIZpEmCSmz8Abrs4mSH0kJgn084UUlxPo/8miuv3LdhMkXPZj16L4+f9bwwVAZvE7G7HUlwOInuSMC2/JIlJmyDSVx0KS2SkwX68qmp1TZ7zBQSfNtMObJCXyCMtisu62bZkTwW8xXVkeKYrrIIw0kEJhv6mp6YnzSU5gf+Jgwz6BkzS3AkXTLYE9HYBSiDO2wPkEHTjZgO/2nu2ZcHCH+sY3VG6X1DG2x03Fhqetg9k9Q6s2oT9pKhD/7KfrUJcGM3LmKcYYMXjZJlrQbRamfIvzo3tW5PP5G2jkcfDOWOzyy3K7dzi2+ezuEhQib1yw2tV5iaDhxKY0CHCoH1tTy5vSd/SBaBo7e2p4cBL1nOESC4QCOBHQE31EZsLovAJsB2fCxwJxwad53MUi8O4s1RRN5os718MX+Tb29tG6X9H3TtMGvWEPcPUYBU8l+BRRR9QtfBf9YZAuO81Jp5gjak8rtN0qqJ1ObfVEzT+KCOCI95NB2Siy+90jqf9VW1M5f9/haWtqM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f05BAsG/wPjgB8nAmjB8LbnKrzEvDajH1P8N0aPOicA/LYrkDd8f7CD9V3Vl?=
 =?us-ascii?Q?Pzj3h22VaHwmra2YTtJr9mYfzkIsAcRs0WShXQKIYIJqhv4zeAhu6RDJOlzL?=
 =?us-ascii?Q?1exd5rOu8i7RtvYnUGlFikcgWmgi68FMFEC6aIq84RqmWpZYoNuT+EN/OUdS?=
 =?us-ascii?Q?IjnWiZHL5m2ptfGtwTXZPg5so+PHKRN6H/BgAM/grendWJsQ4TGqelNVim2/?=
 =?us-ascii?Q?DKRvZPngXTYX4mXFcQOk7LoYBAljK1AwoPpjU1k2J6mDtJRQtKAoxmdzbxRG?=
 =?us-ascii?Q?sNlVIUl8A++8NozIPyeiscl5WjjzATRWRt3NIfC2VAU5W1kaYcuN11RYSY6d?=
 =?us-ascii?Q?jFs3H6mq8xM11b4nY2hXTYyzwEEL/n3Ll0zbv3FnQklPTrMGKWlLCItQJ8b7?=
 =?us-ascii?Q?s+DihThDZ7nT8oXju+Qky8W9YkiTEyWYNI9NArHQCwpsQ3d9ZcVeyEoQIECG?=
 =?us-ascii?Q?jGKtGdmvSnjWikl1V+sQkWIPize/lD2+t99MG7iF3VSFZnEe+XWSOuCiLAOR?=
 =?us-ascii?Q?ad8YuHQRdP3L+jen7ws5z0XR3ZKsYr2Kbwb9AOeyUEpgkb/xI6F2TC8Y9jwk?=
 =?us-ascii?Q?TzY8fmNTvNU+LHLVrlzIgbMVRCROqa2dpjAvtzYoMVOuuz73JHzD22rwMGhP?=
 =?us-ascii?Q?JtTTgHPQUxcP7otx9fZFdT5PlN81/Xf2gN+51AqavSxg/K1CswmTOfpxDyLP?=
 =?us-ascii?Q?AOjPosU22+MK9/07YEUmItu27zYT2fg3FkSXCrh1alDrZzgX7T3e2ITZISkL?=
 =?us-ascii?Q?urGQwDEFeTZDmwGw9UimhIhZOIVKC3IK+YjjD7kw8TGZYtNWN73XnlCv96+s?=
 =?us-ascii?Q?GVSefyWJ3bwMMrpHPhddfJVvHnHFXJyKnAPUjohiM8r4BpMk3FQfrCuU1mx8?=
 =?us-ascii?Q?jpEDrIvXZ5LSjQDXBKtgPLy67nqhYvF2z+A24OgMWmGQqoaay7/HTan7w5uI?=
 =?us-ascii?Q?5jV4S3jxK6jLRqPEHNdLlVaf1sxs7eQ9NyH1+SA8vVKJ89FL+1YvsLo9Hhw9?=
 =?us-ascii?Q?23+HvuLokISB+C5VmKJu8G7uhnKuB7RlKsRe+1Q3tjSInlTKrhtYTygFkVJB?=
 =?us-ascii?Q?MxkLyPkG+Hu3uxLgqm2XbEvQ5wE0NK1R2gLwR7mNPJmYCsr2TFDkM2lu1kxD?=
 =?us-ascii?Q?+Aq1ZlrP+j0j5khVzviWi4qenit2Vnk17sTZDWhu3APHY5AVPfg6cqetsgcj?=
 =?us-ascii?Q?rx44MyNmGLsIpwvJ2jKIXU5AjWHpNjYnsw6VmfRtCCGFk7MzZARjHm0Drx/X?=
 =?us-ascii?Q?DEbsWbdIgqH94fNKcgIbBzUPwrzbyEX6zVY0eoRza5yOZDBR8g9pEttw2xTj?=
 =?us-ascii?Q?rvALtohAZY4IXFN2go1gHNd5tt76LyvwLjFkYX1BTY9sT+XRuZiDh0q1nCmn?=
 =?us-ascii?Q?uvuvoCAGIZQjPSPw57IsNDSWcEfaGEvYYT3bm6GxJiinXECGIRga8pH+KLlF?=
 =?us-ascii?Q?b+VVNYNIu8QuXZ9kbi335pEK/M2oJEul8G7e7Vy26/zjkC0EYxdAmmvC68f3?=
 =?us-ascii?Q?CROJ9dk8HxReJQ1LCRii/AKahd6gtZ95G6VWSm60mAj+1/9yPWjcoZg9lx5o?=
 =?us-ascii?Q?QJTGjmyUotKSmxHhl9M/NGlBVd0Q7YqGmCdqq2hcitYKXMrS8cQdhQTjTQhK?=
 =?us-ascii?Q?xcfmtgS3Ez5xQeohHl0yqjmfLV+zqEGwrFR2M5HqXuBfOEd8uVzu5AYHwURv?=
 =?us-ascii?Q?LfSGeXCYjZFf4EN/dwJvPmBakh8zwX54ecuXgSbDLV4RgnAgIwq0NRSoG8zn?=
 =?us-ascii?Q?H0C0l/sKq7kQzhrdLHrR2ftz+LsmNTk0NhMByLmmEfDe5zlaM1dcmAdY4vgb?=
X-MS-Exchange-AntiSpam-MessageData-1: uebDaNQEg9i3UA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: cc1dbce5-98e7-44d3-11b1-08df5f54a3d9
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:04.2744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lTJCDBFWAMjiBieRXI37hY7A/OxkZN/6LpDyjKRaH8wP1nkffVvfTBstzLY5wAZQySXhOPnahhVNeinsPkuQwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-4011c0/1797852127-514C7CFC-02382547/0/0
X-purgate-type: clean
X-purgate-size: 6807
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract the physical NUMA node ID for each memory bank allocated for Dom0
and apply it to the corresponding memory node in the Dom0 Device Tree.
This implementation maps the physical NUMA node IDs directly as Dom0's
virtual NUMA node IDs.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 xen/arch/arm/domain_build.c           | 10 ++-
 xen/common/device-tree/domain-build.c | 93 ++++++++++++++-------------
 2 files changed, 56 insertions(+), 47 deletions(-)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index 5ea77632c4..58bff77ccf 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -11,6 +11,7 @@
 #include <xen/llc-coloring.h>
 #include <xen/mm.h>
 #include <xen/nodemask.h>
+#include <xen/numa.h>
 #include <xen/param.h>
 #include <xen/domain_page.h>
 #include <xen/sched.h>
@@ -228,10 +229,12 @@ static bool __init insert_11_bank(struct domain *d,
     int res;
     mfn_t smfn;
     paddr_t start, size;
+    nodeid_t node;
 
     smfn = page_to_mfn(pg);
     start = mfn_to_maddr(smfn);
     size = pfn_to_paddr(1UL << order);
+    node = mfn_to_nid(smfn);
 
     D11PRINT("Allocated %#"PRIpaddr"-%#"PRIpaddr" (%ldMB/%ldMB, order %d)\n",
              start, start + size,
@@ -258,6 +261,7 @@ static bool __init insert_11_bank(struct domain *d,
     {
         mem->bank[0].start = start;
         mem->bank[0].size = size;
+        set_numa_nodeid(&mem->bank[0], node);
         mem->nr_banks = 1;
         return true;
     }
@@ -267,7 +271,7 @@ static bool __init insert_11_bank(struct domain *d,
         struct membank *bank = &mem->bank[i];
 
         /* If possible merge new memory into the start of the bank */
-        if ( bank->start == start+size )
+        if ( bank->start == start+size && get_numa_nodeid(bank) == node )
         {
             bank->start = start;
             bank->size += size;
@@ -275,7 +279,7 @@ static bool __init insert_11_bank(struct domain *d,
         }
 
         /* If possible merge new memory onto the end of the bank */
-        if ( start == bank->start + bank->size )
+        if ( start == bank->start + bank->size && get_numa_nodeid(bank) == node )
         {
             bank->size += size;
             return true;
@@ -294,6 +298,7 @@ static bool __init insert_11_bank(struct domain *d,
             mem->nr_banks++;
             bank->start = start;
             bank->size = size;
+            set_numa_nodeid(bank, node);
             return true;
         }
     }
@@ -304,6 +309,7 @@ static bool __init insert_11_bank(struct domain *d,
 
         bank->start = start;
         bank->size = size;
+        set_numa_nodeid(bank, node);
         mem->nr_banks++;
         return true;
     }
diff --git a/xen/common/device-tree/domain-build.c b/xen/common/device-tree/domain-build.c
index e58c340746..2a3565ea43 100644
--- a/xen/common/device-tree/domain-build.c
+++ b/xen/common/device-tree/domain-build.c
@@ -541,15 +541,54 @@ static bool __init skip_memory_bank(const struct membank *bank, bool check_ram)
     return check_ram && !is_in_host_ram(bank);
 }
 
+static int __init make_memory_sibling_node(const struct kernel_info *kinfo,
+                                           int addrcells,
+                                           int sizecells,
+                                           const struct membank *bank)
+{
+    void *fdt = kinfo->fdt;
+    int res;
+    uint64_t start = bank->start;
+    uint64_t size = bank->size;
+    __be32 reg[DT_MEM_NODE_REG_RANGE_SIZE];
+    __be32 *cells = reg;
+    nodeid_t node = get_numa_nodeid(bank);
+    char name[32];
+
+    dt_dprintk("  Bank: %#" PRIx64 "->%#" PRIx64 " Node:%u\n",
+               start, start + size, node);
+
+    snprintf(name, sizeof(name), "memory@%" PRIx64, start);
+    res = fdt_begin_node(fdt, name);
+    if ( res )
+        return res;
+
+    dt_child_set_range(&cells, addrcells, sizecells, start, size);
+    res = fdt_property_string(fdt, "device_type", "memory");
+    if ( res )
+        return res;
+
+    res = fdt_property(fdt, "reg", reg,
+                       (addrcells + sizecells) * sizeof(*reg));
+    if ( res )
+        return res;
+
+#ifdef CONFIG_NUMA
+    res = fdt_property_u32(fdt, "numa-node-id", node);
+    if ( res )
+        return res;
+#endif /* CONFIG_NUMA */
+
+    res = fdt_end_node(fdt);
+
+    return res;
+}
+
 int __init make_memory_node(const struct kernel_info *kinfo, int addrcells,
                             int sizecells, const struct membanks *mem)
 {
-    void *fdt = kinfo->fdt;
     unsigned int i;
-    int res, reg_size = addrcells + sizecells;
-    int nr_cells = 0;
-    __be32 reg[DT_MEM_NODE_REG_RANGE_SIZE];
-    __be32 *cells;
+    int res = 0;
     bool check_ram;
 
     if ( mem->nr_banks == 0 )
@@ -571,53 +610,17 @@ int __init make_memory_node(const struct kernel_info *kinfo, int addrcells,
 
     dt_dprintk("Create memory node\n");
 
-    res = domain_fdt_begin_node(fdt, "memory", mem->bank[i].start);
-    if ( res )
-        return res;
-
-    res = fdt_property_string(fdt, "device_type", "memory");
-    if ( res )
-        return res;
-
-    cells = &reg[0];
     for ( ; i < mem->nr_banks; i++ )
     {
-        u64 start = mem->bank[i].start;
-        u64 size = mem->bank[i].size;
-
         if ( skip_memory_bank(&mem->bank[i], check_ram) )
             continue;
 
-        nr_cells += reg_size;
-        BUG_ON(nr_cells > ARRAY_SIZE(reg));
-        dt_child_set_range(&cells, addrcells, sizecells, start, size);
-    }
-
-    /*
-     * static shared memory banks need to be listed as /memory node, so when
-     * this function is handling the normal memory, add the banks.
-     */
-    if ( mem == kernel_info_get_mem_const(kinfo) )
-        shm_mem_node_fill_reg_range(kinfo, reg, &nr_cells, addrcells,
-                                    sizecells);
-
-    for ( cells = reg, i = 0; cells < reg + nr_cells; i++, cells += reg_size )
-    {
-        uint64_t start = dt_read_number(cells, addrcells);
-        uint64_t size = dt_read_number(cells + addrcells, sizecells);
-
-        dt_dprintk("  Bank %u: %#"PRIx64"->%#"PRIx64"\n",
-                   i, start, start + size);
+        res = make_memory_sibling_node(kinfo, addrcells, sizecells,
+                                       &mem->bank[i]);
+        if ( res )
+            return res;
     }
 
-    dt_dprintk("(reg size %d, nr cells %d)\n", reg_size, nr_cells);
-
-    res = fdt_property(fdt, "reg", reg, nr_cells * sizeof(*reg));
-    if ( res )
-        return res;
-
-    res = fdt_end_node(fdt);
-
     return res;
 }
 
-- 
2.43.0


