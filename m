Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB375606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=vV47qOPR
Received: from list by lists.xenproject.org with outflank-mailman.1543963.1719381 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTW-0001TR-4H; Mon, 21 Dec 2026 11:22:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543963.1719381; Mon, 21 Dec 2026 11:22:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTV-0001Sx-Td; Mon, 21 Dec 2026 11:22:41 +0000
Received: by outflank-mailman (input) for mailman id 1543963;
 Mon, 21 Dec 2026 11:22:40 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTU-00016t-04
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTT-00Gd1X-Cx
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:39 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bfe-8faa-0a2a0a5109dd-0a2a4507dc86-8
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:39 +0100
Received: from [52.101.228.85]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf9-b4ea-0a2a45070019-3465e45590f3-5
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:38 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:35 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:35 +0000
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
 b=vzKlbUCW2+11S0MMKYUUmIAd4vSAMhybd9Zg015tNOkuxyEOy9fECa6VaSm+5D+TDcXrcD9TRs8H7o5aLDgReH1BDAm8BUHoUv0OvO4L0oBBirtKOoxe+kSZgrIxTmrKSYchINwh/KQsiH/G4BrbBD2WEwNLdTI8emj5SYkMeyNCmn2UgWcEgexS/bd++9YdnwORbPUHMHgfeNfNt0/fB7ZD1EWemalQA5pFpZbfhosMWaQFq5PvDrIRCnj0ES8I/n7EgLqBkvaFLeUNv9HSrcUY3WXr8/GWy/1eXkhx4AwWWwbP0U7JtYozOEX7MadQHPIANb/7uceEh5UskYvvUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z3meYZXNnZgS9AHJpYmrtXrq+LRbWxgmnELSomVSKtI=;
 b=IGa9DHvhniT4NxXKt+UNVGWAoCt6RAgmLENBf0vgHvlRyZkm/8eEyLZA6ezO7aeUryRDF9rAOOoVwg0csbinqVnoNs8azZXgxYKMOkJvVOJnrBsuahKiq3ym594dMWJlyQw64PfVXodpJOaVzrlP8+WKoSRBx4oBktt05QS9jzFO6P2tSAwnVNmS2rPl7kHWncZ9hzWJNJDr0e6Ai2AEcqVB5cf1cGMCLPHaAluf+ZlCKn9MYqrWDogDdbg4jrR4hG/4mxfiAOmhktSf7Kkt5Jat4yv8Fgybk6tdfQlC2jf8lRmy7Ux1w6ZJsR0+YZSbmZc7pnUp4tVxUxVzscjQkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z3meYZXNnZgS9AHJpYmrtXrq+LRbWxgmnELSomVSKtI=;
 b=vV47qOPRJINPh/Ac5URlRkc9QLOZ+4ER2h8a5xFtaE7Kdbj6nDkgL6Q4KFRmb5CHTWij3Hm1y/JU3uE9glnw8zIiQXT9AOGL8Npabq4Ks7GOp4t7ff7Q58nkv7nxxf0+6uYmjqX5E+PjLcbKpgJUqVBNm48Kn5Do2CiHXnqF3Ck=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v4 28/30] tools/libxl: Add 'numa-node-id' property to DomU memory nodes
Date: Mon, 21 Dec 2026 20:21:04 +0900
Message-ID: <20261221112107.338468-29-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6P286CA0041.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::18) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: fcee872e-6cd4-43b7-9afd-08df5f54b669
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	kwXNjLOyppFGIDm2RIfOVCk0kbKWH4OLy7ydAvaHU4Z8Cm7lRiSqpG3IMm4Ql3m0nvHQ5uhjxSDVZ/WOv7bAHrgZ/q5gBqPi3lijlnqFzh4pYth2sOL6EeFqkbMfu+DrrQCv9ixU3viUP7t5JCeSQeweQVzIaPOZCLaQdAB30sbA8XvocvTEdBlWtFHrRGLu+GR7YRfpQUeqI4fXfJsJhxBpGMuqI6pa3H8DHLpyDs9gGgr9v2aQapxAq1dYoE3ZWCT2yv9CzNuArGt9D0yOmJlvr6rp6x2xG7aphdKApjf5NsRYIE6Lcu7+i9Fu4L5sxKG63PnuwiEaUn1dy3VXPrpsyIPeDOoVYOXRrxpUMXkfyjJY+dFCd1MA6N5OjMdcfoNo1qk7+qppC21DhTfCBqtGtspqdVHFL2tbMXUw9x+Cf8cl3HxlJxEFgFL9tD8RAgGiqZCL33b2QIQaXxmB8ygUwtsbw9V8aS3REt2iTgNXnSzRmMbOoRyMzK0lSJBkpVAtne4oum3zl7vMHCzOpEFGQGVthjNfSnAq14fDFxOtAKqTRs3GGoPtPOkS86/vVzonWcO7O7INBcAsKp93K9wS8FdMvFzooEcytgqtEssHjgC+BKXUqXYGkgG0iKRuBv3uQC3MGX5mIDoPNF61QnSuRoeQ/3f6vOkpn+q0fd4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DtG7iz9Sn7FianO7LGVBmeEb3hFX+UuKvboZKgCdWLjxdv5UoL7gWz6Gz7w+?=
 =?us-ascii?Q?crypK/RMo2y0/iBbSvSe8kMIWPh6zghRzk2rLt85sdxo6y0TOrOnz54jvVLW?=
 =?us-ascii?Q?MfjnzG1D8ENxYe+pvo5yXKmhUPa2Q5zOQu3DMx/6B17KwU77K9Kbm2w8TU9z?=
 =?us-ascii?Q?a+rR9DuJj7TSPhIo19BcQYauUD354sHLduVE53kA61MWU3z9pXhpbHJpBAT+?=
 =?us-ascii?Q?8eUlUP5cyykzdsqSzeNlOhTKc/DuU8rexSZcLQl/891dctrnFl5m1V5SqlFs?=
 =?us-ascii?Q?hrd27bfFiR3irv/uCEYCLWhOWhNoVtn3+I5hxTetas6J6f6/iBrlhsoctW4A?=
 =?us-ascii?Q?jEZQVVBIbITIzV4DDiqohAGlffZ5239GuzWdjZqeb882Gc/0pxFRWrALlS1y?=
 =?us-ascii?Q?V8Qw/OnWHEv2I8YgTzCad2KBCI5ppOm1kor2o4iyIPOcrzK2iE5EiVLW95t5?=
 =?us-ascii?Q?Zq7i8kReKpXmhH5nBtBvvCN99JSEGIIOgKE/tIJsZ3EsjVn70zwSPigLMGSy?=
 =?us-ascii?Q?2NC10kQ1G3hZZykLuzyTIs9kFkZ71OkjRrWfCQh1z0BEu1rgrw+84NlhXp69?=
 =?us-ascii?Q?C/hJGRGBBvZeXDH+ygpebZlENW8PzN+pmVD3GOOis2eysduThEOxsJHPivOX?=
 =?us-ascii?Q?6T+Kcsq4kS0gcgNTaMY8JzKfz2NLQdC0YTZ8kVZb6Ycjf9P8Q8FXy8B71JiI?=
 =?us-ascii?Q?NRvzN5LyfPDq5V63h6pviS9UyO+06yVdzY4ktoH1VKJCLaWCvPjJdSMYt8ww?=
 =?us-ascii?Q?RYBjXlIrXBoVa+eeHHXTUcvEfEyx2200v6MWNGBN7LFgLIkGn4rTo7dsBIwy?=
 =?us-ascii?Q?RuZz1Y+JNzIOfjN1pnZue95+Xy6Y8ptqsBKp8jYO2S5aTJ2vzG9VxsVQXTjA?=
 =?us-ascii?Q?GUiOqoqqWHf0K6NctfIyWW82uPnomn2rosWCE9XL1Npbjo01KEz+Ty1oonxY?=
 =?us-ascii?Q?7pVUGDRKqlkFnion/FB6Q/PCZrEb93psTUoLHaBdj13XsEv5G5tfXsY6dZna?=
 =?us-ascii?Q?gLR1DZeXVrjwKDrMOg+OeOuiW5FKHkzDAyP4K2KPEHjUh/aqloVO9g+Ui8e5?=
 =?us-ascii?Q?6UTYnq/qt73kiiIsixZtClmk5dN8IRdnaB1Ek5ISjxvzxRDV8FvNCXJ27L/L?=
 =?us-ascii?Q?IeO5Hqlv1OxFnh80FqPiR2knVs692FyZ9BMNvm3BIFSaLgmUx4v0AZCzxmIe?=
 =?us-ascii?Q?LtSaKTd/JqGodRgrK4xsfitSHko6SRuv+eDieMfqrCJkdRi1ehMsRSTrLdLh?=
 =?us-ascii?Q?ayJsKE56Zhzh6MXqHxh54UZsfmxlZTkNhgjHM89MmwSS2kyGsXmj2DavmzsC?=
 =?us-ascii?Q?uidnC6Lj/iyjzUuDuL514w9zm3fz5C7Bo6zUoCd2K/pBXU9VGRVSgzGewhX/?=
 =?us-ascii?Q?GhOPyspWFzhP23F8cmXwco2DzbU6Hil4JDp6JZGt5jNOVMLLIFwRzwDLZz6f?=
 =?us-ascii?Q?V983Mo9uumJH1SKi6tTwHh5BfLaYCz8nypFpmuM0LskvTUV4mOhM6JD3qnQR?=
 =?us-ascii?Q?BTI3d9wZFaFh0PD9MzhZfupMLdVDr2x3NwENss8MNT4E7VaDWSaq2HcfAtv0?=
 =?us-ascii?Q?9h/c2+MB+ynWvFb6E8iHl7KIDsAcAiu46R5KBTrxHLOt8tmd/zKZuALBKCaG?=
 =?us-ascii?Q?a2FZQYP6wwr01L5cxptQ8nTdUweFdo7Btj2xuZxIh96HmF0rN+KUcfaTQzjK?=
 =?us-ascii?Q?IiXfg25oxRKp5Dc13yxNUwUXemxXAwSNCPTa4z/CznU45kbGZ63/VNmNWzt5?=
 =?us-ascii?Q?oRzh00EOzD36+bcx0nj10/WewQXnxf0qgcNQZThJkPLPJrUME9G0v3agdTBW?=
X-MS-Exchange-AntiSpam-MessageData-1: JkYI9otEIfsPIg==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: fcee872e-6cd4-43b7-9afd-08df5f54b669
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:35.2822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RQSpKy3QB/l4slRYsFAqeXgFmzSujf8hwGsrtk70l0qYlu2mc7PPYGpnQR3u+aiI1Ue5nTWpCEXxyXMv3pRdoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-ef75cf/1797852159-36CDFAE4-F39F7036/0/0
X-purgate-type: clean
X-purgate-size: 3892
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the 'numa-node-id' property to the memory nodes in the Device
Tree passed to DomU. The NUMA node to which each memory node
belongs is determined based on the virtual NUMA configuration
specified in the xl domain configuration file.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 tools/libs/light/libxl_arm.c | 50 +++++++++++++++++++++++++++++-------
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
index df8a13af5d..025030a4e3 100644
--- a/tools/libs/light/libxl_arm.c
+++ b/tools/libs/light/libxl_arm.c
@@ -694,25 +694,53 @@ static int make_optee_node(libxl__gc *gc, void *fdt)
 }
 
 static int make_memory_nodes(libxl__gc *gc, void *fdt,
+                             const libxl_domain_build_info *b_info,
                              const struct xc_dom_image *dom)
 {
     int res, i;
     const char *name;
     const uint64_t bankbase[] = GUEST_RAM_BANK_BASES;
 
-    for (i = 0; i < GUEST_RAM_BANKS; i++) {
-        name = GCSPRINTF("memory@%"PRIx64, bankbase[i]);
+    if (dom->nr_vmemranges == 0) {
+        for (i = 0; i < GUEST_RAM_BANKS; i++) {
+            name = GCSPRINTF("memory@%"PRIx64, bankbase[i]);
 
-        LOG(DEBUG, "Creating placeholder node /%s", name);
+            LOG(DEBUG, "Creating placeholder node /%s", name);
 
+            res = fdt_begin_node(fdt, name);
+            if (res) return res;
+
+            res = fdt_property_string(fdt, "device_type", "memory");
+            if (res) return res;
+
+            res = fdt_property_regs(gc, fdt, GUEST_ROOT_ADDRESS_CELLS,
+                                    GUEST_ROOT_SIZE_CELLS, 1, 0, 0);
+            if (res) return res;
+
+            res = fdt_end_node(fdt);
+            if (res) return res;
+        }
+
+        return 0;
+    }
+
+    for (i = 0; i < dom->nr_vmemranges; i++) {
+        uint64_t start_addr = dom->vmemranges[i].start;
+        uint64_t size = dom->vmemranges[i].end - start_addr;
+        uint32_t nid = dom->vmemranges[i].nid;
+        uint64_t regs[2] = { cpu_to_fdt64(start_addr), cpu_to_fdt64(size) };
+
+        name = GCSPRINTF("memory@%"PRIx64, start_addr);
         res = fdt_begin_node(fdt, name);
         if (res) return res;
 
         res = fdt_property_string(fdt, "device_type", "memory");
         if (res) return res;
 
-        res = fdt_property_regs(gc, fdt, GUEST_ROOT_ADDRESS_CELLS, GUEST_ROOT_SIZE_CELLS,
-                                1, 0, 0);
+        res = fdt_property(fdt, "reg", regs, sizeof(regs));
+        if (res) return res;
+
+        res = fdt_property_u32(fdt, "numa-node-id", nid);
         if (res) return res;
 
         res = fdt_end_node(fdt);
@@ -1389,7 +1417,7 @@ next_resize:
         FDT( make_cpus_node(gc, fdt, info->max_vcpus, ainfo) );
         FDT( make_psci_node(gc, fdt) );
 
-        FDT( make_memory_nodes(gc, fdt, dom) );
+        FDT( make_memory_nodes(gc, fdt, info, dom) );
 
         switch (info->arch_arm.gic_version) {
         case LIBXL_GIC_VERSION_V2:
@@ -1740,10 +1768,14 @@ int libxl__arch_domain_finalise_hw_description(libxl__gc *gc,
     if (res)
         return res;
 
-    for (i = 0; i < GUEST_RAM_BANKS; i++) {
-        const uint64_t size = (uint64_t)dom->rambank_size[i] << XC_PAGE_SHIFT;
+    if (d_config->b_info.num_vnuma_nodes == 0) {
+        for (i = 0; i < GUEST_RAM_BANKS; i++) {
+            const uint64_t size = (uint64_t)dom->rambank_size[i] << XC_PAGE_SHIFT;
 
-        finalise_one_node(gc, fdt, "/memory", bankbase[i], size);
+            finalise_one_node(gc, fdt, "/memory", bankbase[i], size);
+        }
+    } else {
+        LOG(DEBUG, "vNUMA enabled: skipping memory node finalisation as nodes are already populated");
     }
 
     if (dom->acpi_modules[0].data) {
-- 
2.43.0


