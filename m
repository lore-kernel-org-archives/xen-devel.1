Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E517606A332
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=YCHA3cEI
Received: from list by lists.xenproject.org with outflank-mailman.1543920.1719324 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTH-0006vF-83; Mon, 21 Dec 2026 11:22:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543920.1719324; Mon, 21 Dec 2026 11:22:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTG-0006tN-QD; Mon, 21 Dec 2026 11:22:26 +0000
Received: by outflank-mailman (input) for mailman id 1543920;
 Mon, 21 Dec 2026 11:22:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTE-0006Ob-P7
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTE-00Gcwt-5e
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:24 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bdf-8faa-0a2a0a5109dd-0a2a4505d95e-36
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:24 +0100
Received: from [40.107.74.114]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bec-4cb1-0a2a45050019-286b4a72bcd2-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:23 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:20 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:20 +0000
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
 b=y8LBhIgtzyqd1ur82oVhi7xPikwv8QJDH7ztla2WoaRZ71o9jzPXOn2sgaeAwcR3vlz0dK9oQARiGwR7yLV/VGXjz3rl+rd+ucb89o5WkM7h92V+pS0MPp2+7y3F2XLslSlary0octEuGdck0UqWpxtWtG/h059bs/yKq5ehIwcGoEexGhAmo28bKwceRksON1C0UiUdF5qfLsJFcNYzWxQdVBr446H4DDNOg+c/fUUpBW71JSCNz9jUlwdDZedSECISP0Jj9MnMmm287Hm0OlYyFrg8zCIrHgwcDnIQV+aSXUFPv3oYCeim+WuYGwZjiib/g5e+LQKcYS+fdDTOsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EwGuxkOrks9sjGhPIvoAwM0+3aiPozgx2OkmutJfIxo=;
 b=hJ3SXR/mAPqWeppTwu5AfiB23Ny5EXiQGKpB3dMM4er/jw9WWE0ewXkmomrW5Xx5UxjAnTSTADbmjhBDD+1laR54brkSraaZF+ailaEPltCbpUroraBmGAX58g9ncxnab9jTsIx3Lf+tA1Tp6m4XSeET3yqZ6yZzFB0tWjQhqcutGR69gxCMh3TUGSGiwMMTU+ctbPpRrIaPvJG1O/AYRWC/VmZruXU5MKxKbVb3pna1wku/lfUJ9vnaEU9x/gokynyXiHCeVTLeckjzOEpdZHD54hMYthiq+Y+XvlKJmVdhPAZ5rXJgJIRcc4f4R8AVOJH6pCXFAuvaFQhtKwHT6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EwGuxkOrks9sjGhPIvoAwM0+3aiPozgx2OkmutJfIxo=;
 b=YCHA3cEILor6I80RbVVWlyAXhE1MQ0jFq5XVLAOqA4wLX3xfbgSudNBgm+XNh/xroKoEYRiL4kIMjJTah3VFJyb9GFEvcwylMG7gaHfXID9NLeY01zAcqWcLu5+KS1xaOnp5O4CY0uArgzqDTg/fsUHPI/HlLei5XCAy5DnFDnU=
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
Subject: [PATCH v4 22/30] xen/arm: Balance Dom0 memory allocation across allowed NUMA nodes
Date: Mon, 21 Dec 2026 20:20:58 +0900
Message-ID: <20261221112107.338468-23-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P301CA0031.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2be::17) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 28a9171f-bb1e-4bdb-d006-08df5f54ad88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|6133799003|10067099003|261009223027099003|22082099003|18002099003|3023799007|261028144727099003|261022075727099003|261022105027099003|261022115727099003|261026140227099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003|5023799004|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	AASAzeo7cKQWaCvRYH2MkOHlPE9sDvdKD0C7qkTT87HXfIfkGjBGqy03teL1tu3Dk9zk0v+q0eCAssP9CASa3YkwAoSo/oequSkbLYgr2BiKj7JsjXC12kVRCGJ1cN23CxzbsWgb0yNklR8X7wjCq3l459plucpGgXMG3l4kxdPns8tO8rfDpCN/L9iGrQVIehsC1TLT4BAtFJzIIxz9ctA6+O0L28IdHuv0y66N+EN8DRcDGOi/xS/5E0J/yRMZ8jRukomjd6VaGB4PBvoNGo1qoae9fg8bt24RI2bH6RnvY/UpDJ7C+SOkcE4K7+NSLga2QXbEEkpS1y8BorOAOV3lrpSMOJOiAwKu6UQhMx6aPxUc4TRX8cwyKp/qLuhFflOVbEaDNO5XQGrMiUQiAXCEaF2vk1QmH3/MUz0E12e83U/BP34Td8USkoyVwO1L8mzh+k8QerRmCzFue01suwwwfqYIYFk74+7BPIpl4vbOM97KqkmHFvy2WqDdQT/h8E/8HH1fzYs+G7zBF0mNvweLz5hHf0lKyfAgzY42/kgU4AQIyuN1bBBWps8CKZoQSXvn1XmNGXWr4D1dx2Tk6WzjXh50vEjfriZNJ4jNL0fDcAzIZUKIb9bsME915eHq5RBz7QunX3rje/mKz2C1aAyQvf90ySo4sbgSymRpsF8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(3023799007)(261028144727099003)(261022075727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003)(5023799004)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ywzeLUTs161yEaedD8lIW4SRNF59kHhQ83Rq/Rbh+U7ARGm69BuU4BHAwTes?=
 =?us-ascii?Q?B9SvSWS67Fw8+LdRlf1u32M1oK/c0YgP+cqoGRcQ13OEOTN2hpo/IHUTu2GO?=
 =?us-ascii?Q?iGPEm4Ilwx7UnaXf4VweMXCK8VYBl8buHt6Z3zKD1RWlrPMWkZsK3S8MYqpU?=
 =?us-ascii?Q?VGrBfXmmVQ/Q5n6+nq8yAJufElAY+TZDNJMCvAj9FsOhFbY5pg6XR+p15Hn4?=
 =?us-ascii?Q?nTjH04xOu259OVfhkX0mFtogJVU/xAh9Pg1YHJjLzbfZHQuIcZHqfAY1Kler?=
 =?us-ascii?Q?jRdwJYE6tQkx927QxxKQPRxHmp8GW1ZK2TIlavDJYKPUNQoWDtp2OVSdyJeX?=
 =?us-ascii?Q?ynZl/SuG4rTK6kRvykzm+MFZUk7dm64sWdB4iJ0DuroLQFYd+R0t4W4yKiKw?=
 =?us-ascii?Q?kdpU7LIeNdXJIfejoD4XN6ZUIw7DBkbqNB5LcexPPVyPH3o8BsjbBhicnnYa?=
 =?us-ascii?Q?RXi8sUs0I55bKd3sH3dymjXxyVy6TfKlDEemSelr2p+sL/d0v/TwzJcQ7y2A?=
 =?us-ascii?Q?gG/CyjBL773xEVLbenETMYA31LpB2g1wDZIYEOVkt938EtBUVtxN3C/YKz83?=
 =?us-ascii?Q?9I8UQDyXn/hfDc5cFx9HS55jUeGWt0RVKb0aj/I5498FqL1IVoc2XLCnX81v?=
 =?us-ascii?Q?80s//zoa8F1TiATs/4AmMTN324RPnyScxy9P7Bx99oI2spLrLmWc44JvH89K?=
 =?us-ascii?Q?rQNErpgnU/6jnAqIjEXC/FgrrRRPm5Q5YVCti/SMt6+z77axd+24tI2e9nHT?=
 =?us-ascii?Q?3LxAwoJl7eh6JjGxfqSQ8Q43lJz9IqDXIDNtODgW5h5f2XBG0eeFrj7BYOOL?=
 =?us-ascii?Q?OT3AnBbTwnRO45V1Y3BPm6fo8FcYduxxmYjQbb6Bu05TAFP0H5+cfG+nJQ43?=
 =?us-ascii?Q?h+wp1mNrgG4zm5nB8EEPG3ASRBDi9DR0vIH5p7Mbmqi9MnLi/KOevFicn/zP?=
 =?us-ascii?Q?6M8qeZlle4wuP8WZ5h+yDwMrzZCDVmLtVtx670ul4/SBi+5xkChcRpWZYLFA?=
 =?us-ascii?Q?PXG/xPiKv1JYuLK2t4iUJqFiF1dJ1DcTROG0u4bEpYRFxLFoED3UD2U78Xde?=
 =?us-ascii?Q?ldiCxW8SrjqGk4MnrFVzwwWZHk6QACqRvv5AQZVAf69FIJhph4mtQigO5p2X?=
 =?us-ascii?Q?E2w29KnVHqjTiASzKwF6r5rjL/tnHTjNNZ4oPIwOSVr9lUw+/b5688RKe4V5?=
 =?us-ascii?Q?X4rTuy/DqhikoherWrxjibACl7MCA/dUUrMZG3jZWdYgAQ0bYBntDNZAmlCt?=
 =?us-ascii?Q?yy8H6Ag8dSg9A6sRcy5pPuYuKZnUdDj5kVLoxYLu0n6jgaq0y/SleIYRcSY/?=
 =?us-ascii?Q?jNN1u+iGVFncPvaYMVY3aLh+hLOqkFmML+SyG+a7TpUtEvPmlFaDqfbRjIYn?=
 =?us-ascii?Q?fElfby+8wp5rFQkzhs3j/9y+FPmsMQS0Uuj/Cv6ioOCCoA+4Mk2M7k3hcY6v?=
 =?us-ascii?Q?wwcti21G4Tm6JCHAzDXGb1dxZ+YwrASrcF9SAf0t0ITfcZxwXJzNFoh9rODe?=
 =?us-ascii?Q?M7/L3SWtqrNfK4Q3F1V2g25loEu0UKqEmNpbR3cOW4lv+ew7u5t2d3ULPO3n?=
 =?us-ascii?Q?yQt3+itlDv4MFoMD2obqCRHtTdsKK0Sc/PDAUO2VHq5qroH80KZSTZ0LbHq0?=
 =?us-ascii?Q?/QvD0WDZhA4mKBBiu0UL+WZG3eBYncbBk8Er+X8w6j67a0z1WsqQVJnqB7eN?=
 =?us-ascii?Q?iQs4TUFKcDm6SPNNmxNokdrEwGT9lNnktkxI/DM0KJzNf+1P/B9ZT5jBIcku?=
 =?us-ascii?Q?Ud1ZtfZpkhFXo0a8zHjzGL7Pyhf3kfBD4dvViKH3LX8l7mjVQO1Sgr1mrYqI?=
X-MS-Exchange-AntiSpam-MessageData-1: eHOZI3N5i3/6vQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 28a9171f-bb1e-4bdb-d006-08df5f54ad88
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:20.5065
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O8XazZA6mS50IkrRk/m/14ruOrPRvhNGo/Q1RqND27lX5TmcXECJEh+CNtTmK1LOPy/46tAJ84j4xANpBvJXJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-c201ff/1797852144-24D1E2A1-5F96A7FE/0/0
X-purgate-type: clean
X-purgate-size: 15944
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allocate memory for Domain-0 exclusively from the permitted NUMA nodes.
When multiple NUMA nodes are available, distribute the allocation in a
balanced manner across each of these nodes.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- With `dom0_nodes=strict`, if memory cannot be allocated solely from
  the nodes specified for Dom0, log a warning and fall back to nodes
  with available memory.

 xen/arch/arm/domain_build.c | 302 ++++++++++++++++++++++++------------
 1 file changed, 204 insertions(+), 98 deletions(-)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index a6f9b3c532..c3f766cd4c 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -321,7 +321,13 @@ fail:
 }
 
 /*
- * This is all pretty horrible.
+ * Allocate NUMA-aware memory for hwdom with 1:1 mapping.
+ *
+ * This function distributes the requested hwdom memory across the allowed
+ * physical NUMA nodes in a balanced manner. It implements a multi-pass
+ * scavenging loop to allow nodes to dynamically back up each other if a
+ * particular node runs out of memory, maintaining a balanced distribution
+ * while ensuring the maximum amount of requested memory is satisfied.
  *
  * Requirements:
  *
@@ -341,54 +347,42 @@ fail:
  * 6. We want to have a few largers banks rather than many smaller ones.
  *
  * For the first two requirements we need to make sure that the lowest
- * bank is sufficiently large.
- *
- * For convenience we also sort the banks by physical address.
- *
- * The memory allocator does not really give us the flexibility to
- * meet these requirements directly. So instead of proceed as follows:
+ * bank (Bank 0) is sufficiently large to hold all boot modules.
  *
- * We first allocate the largest allocation we can as low as we
- * can. This then becomes the first bank. This bank must be at least
- * 128MB (or memory size requested for domain if that is smaller).
+ * The memory allocator does not really give us the flexibility to meet
+ * these requirements directly under NUMA topologies. So instead we proceed
+ * as follows:
  *
- * Then we start allocating more memory, trying to allocate the
- * largest possible size and trying smaller sizes until we
- * successfully allocate something.
+ * We first calculate the total size required for the kernel, ramdisk, and
+ * DTB to establish a safe minimum size constraint for the first bank (Bank 0).
  *
- * We then try and insert this memory in to the list of banks. If it
- * can be merged into an existing bank then this is trivial.
+ * We then enter a multi-pass outer loop that runs until the full memory
+ * request is met. In each pass, we dynamically calculate the target allocation
+ * amount for each remaining active node to ensure a balanced distribution.
  *
- * If the new memory is before the first bank (and cannot be merged into it)
- * and is at least 128M then we allow it, otherwise we give up. Since the
- * allocator prefers to allocate high addresses first and the first bank has
- * already been allocated to be as low as possible this likely means we
- * wouldn't have been able to allocate much more memory anyway.
- *
- * Otherwise we insert a new bank. If we've reached MAX_NR_BANKS then
- * we give up.
- *
- * For 32-bit domain we require that the initial allocation for the
- * first bank is part of the low mem. For 64-bit, the first bank is preferred
- * to be allocated in the low mem. Then for subsequent allocation, we
- * initially allocate memory only from low mem. Once that runs out out
- * (as described above) we allow higher allocations and continue until
- * that runs out (or we have allocated sufficient hwdom memory).
+ * For the initial chunk (Bank 0), we try to allocate the largest possible size
+ * as low as possible, honoring the 32-bit lowmem/DMA constraints. If it fails
+ * to find lowmem space and the domain is 64-bit, it falls back to highmem
+ * without violating the minimum size needed for the boot modules.
  */
 static void __init allocate_memory_11(struct domain *d,
                                       struct kernel_info *kinfo)
 {
-    const unsigned int min_low_order =
-        get_order_from_bytes(min_t(paddr_t, kinfo->unassigned_mem, MB(128)));
+    const unsigned int max_chunk_order = get_order_from_bytes(MB(128));
     const unsigned int min_order = get_order_from_bytes(MB(4));
+    unsigned int min_bank0_order;
+    bool is_bank0 = true;
+    bool exact_node = true;
+    const struct boot_module *kernel_mod =
+        boot_module_find_by_kind(BOOTMOD_KERNEL);
+    const struct boot_module *ramdisk_mod =
+        boot_module_find_by_kind(BOOTMOD_RAMDISK);
+    const struct boot_module *dtb_mod =
+        boot_module_find_by_kind(BOOTMOD_FDT);
+    paddr_t required_size = 0;
+    nodemask_t exhausted_nodes;
+    nodemask_t valid_nodes;
     struct membanks *mem = kernel_info_get_mem(kinfo);
-    struct page_info *pg;
-    unsigned int order = get_allocation_size(kinfo->unassigned_mem);
-    unsigned int i;
-
-    bool lowmem = true;
-    unsigned int lowmem_bitsize = min(32U, arch_get_dma_bitsize());
-    unsigned int bits;
 
     /*
      * TODO: Implement memory bank allocation when hwdom is not direct
@@ -403,88 +397,199 @@ static void __init allocate_memory_11(struct domain *d,
     mem->nr_banks = 0;
 
     /*
-     * First try and allocate the largest thing we can as low as
-     * possible to be bank 0.
+     * Calculate the absolute minimum size required to fit the kernel,
+     * initrd and DTB inside Bank 0
      */
-    while ( order >= min_low_order )
+    if ( kernel_mod )
     {
-        for ( bits = order ; bits <= lowmem_bitsize; bits++ )
-        {
-            pg = alloc_domheap_pages(d, order, MEMF_bits(bits));
-            if ( pg != NULL )
-            {
-                if ( !insert_11_bank(d, kinfo, pg, order) )
-                    BUG(); /* Cannot fail for first bank */
+        paddr_t ksize = kernel_mod->size;
 
-                goto got_bank0;
-            }
-        }
-        order--;
+        /*
+         * ARM32 hwdom kernels (e.g. self-decompressing zImage) require
+         * headroom for decompression expansion, whereas ARM64 kernels
+         * only need headroom for execution space (BSS, page tables, etc.).
+         * Calculate the estimated memory size required for hwdom.
+         */
+        if ( is_32bit_domain(d) )
+            ksize = max(ksize * 4, ksize + (paddr_t)MB(64));
+        else
+            ksize = ksize + MB(64);
+
+        required_size += ROUNDUP(ksize, MB(2));
     }
 
-    /* Failed to allocate bank0 in the lowmem region. */
-    if ( is_32bit_domain(d) )
-        panic("Unable to allocate first memory bank\n");
+    if ( ramdisk_mod )
+        required_size += ROUNDUP(ramdisk_mod->size, PAGE_SIZE);
+    if ( dtb_mod )
+        required_size += ROUNDUP(dtb_mod->size, PAGE_SIZE);
 
-    /* Try to allocate memory from above the lowmem region */
-    printk(XENLOG_INFO "No bank has been allocated below %u-bit.\n",
-           lowmem_bitsize);
-    lowmem = false;
+    min_bank0_order = get_order_from_bytes(required_size);
 
- got_bank0:
+    nodes_clear(exhausted_nodes);
+    nodes_and(valid_nodes, d->node_affinity, node_online_map);
 
-    /*
-     * If we failed to allocate bank0 in the lowmem region,
-     * continue allocating from above the lowmem and fill in banks.
-     */
-    order = get_allocation_size(kinfo->unassigned_mem);
-    while ( kinfo->unassigned_mem && mem->nr_banks < mem->max_banks )
+    BUG_ON(nodes_empty(valid_nodes));
+
+    while ( kinfo->unassigned_mem > 0 )
     {
-        pg = alloc_domheap_pages(d, order,
-                                 lowmem ? MEMF_bits(lowmem_bitsize) : 0);
-        if ( !pg )
-        {
-            order --;
+        paddr_t last_todo = kinfo->unassigned_mem;
+        nodemask_t active_nodes;
+        unsigned int active_nodes_count;
+        unsigned int nodes_left;
+        nodeid_t node;
 
-            if ( lowmem && order < min_low_order)
+        /* Filter out exhausted nodes to find active candidates */
+        nodes_andnot(active_nodes, valid_nodes, exhausted_nodes);
+        active_nodes_count = nodes_weight(active_nodes);
+
+        if ( active_nodes_count == 0 )
+        {
+            /*
+             * If strict node allocation failed to satisfy total memory,
+             * fallback to non-exact allocation across all available nodes.
+             */
+            if ( exact_node )
             {
-                D11PRINT("Failed at min_low_order, allow high allocations\n");
-                order = get_allocation_size(kinfo->unassigned_mem);
-                lowmem = false;
+                printk(XENLOG_INFO
+                       "Hwdom NUMA: Strict node allocation exhausted, falling back to non-exact allocation\n");
+                exact_node = false;
+                nodes_clear(exhausted_nodes);
                 continue;
             }
-            if ( order >= min_order )
-                continue;
 
-            /* No more we can do */
+            printk(XENLOG_WARNING
+                   "Hwdom NUMA: All specified nodes are completely exhausted\n");
             break;
         }
 
-        if ( !insert_11_bank(d, kinfo, pg, order) )
+        nodes_left = active_nodes_count;
+
+        /*
+         * NUMA Node Allocation Balancing Loop.
+         * To prevent memory allocation from skewing heavily towards a single
+         * node, we divide the remaining required memory
+         * (`kinfo->unassigned_mem`) by the remaining number of nodes
+         * (`nodes_left`) to calculate a target chunk size (`target_per_node`)
+         * for each node in this pass.
+         */
+        for_each_node_mask(node, active_nodes)
         {
-            if ( mem->nr_banks == mem->max_banks )
-                /* Nothing more we can do. */
-                break;
+            paddr_t target_per_node;
+            paddr_t node_todo;
 
-            if ( lowmem )
+            /* Target chunk size per node */
+            target_per_node = DIV_ROUND_UP(kinfo->unassigned_mem, nodes_left);
+            target_per_node = DIV_ROUND_UP(target_per_node, MB(128)) * MB(128);
+
+            node_todo = min(kinfo->unassigned_mem, target_per_node);
+
+            while ( node_todo > 0 )
             {
-                D11PRINT("Allocation below bank 0, allow high allocations\n");
-                order = get_allocation_size(kinfo->unassigned_mem);
-                lowmem = false;
-                continue;
+                struct page_info *pg = NULL;
+                unsigned int max_order = get_allocation_size(node_todo);
+                unsigned int order;
+                paddr_t bank_size;
+
+                /*
+                 * Enforce a maximum chunk cap of 128MB for all allocations
+                 * except Bank 0
+                 */
+                if ( !is_bank0 && max_order > max_chunk_order )
+                    max_order = max_chunk_order;
+
+                for ( order = max_order; order >= min_order; order-- )
+                {
+                    unsigned int memflags = MEMF_node(node);
+
+                    if ( exact_node )
+                        memflags |= MEMF_exact_node;
+
+                    if ( is_bank0 )
+                    {
+                        /*
+                         * Low-Memory (DMA Zone) Restrictions for Bank 0.
+                         * 32-bit domains and certain hardware require the
+                         * first boot memory bank (Bank 0) to reside in
+                         * low physical memory.
+                         */
+                        unsigned int bits;
+                        const unsigned int lowmem_bitsize =
+                            arch_get_dma_bitsize();
+
+                        for ( bits = order; bits <= lowmem_bitsize; bits++ )
+                        {
+                            unsigned int flags = memflags | MEMF_bits(bits);
+
+                            pg = alloc_domheap_pages(d, order, flags);
+                            if ( pg )
+                                break;
+                        }
+
+                        if ( !pg && order <= min_bank0_order )
+                        {
+                            if ( is_32bit_domain(d) )
+                                panic("Unable to allocate first memory bank below %u-bit\n",
+                                      lowmem_bitsize);
+
+                            /*
+                             * If low memory cannot satisfy the request, and
+                             * we ignore the DMA zone constraint as a last
+                             * resort and attempt allocation from anywhere in
+                             * physical memory.
+                             */
+                            pg = alloc_domheap_pages(d, order, memflags);
+                        }
+                    }
+                    else
+                    {
+                        pg = alloc_domheap_pages(d, order, memflags);
+                    }
+
+                    if ( pg )
+                        break;
+                }
+
+                if ( !pg )
+                {
+                    /*
+                     * No memory can be allocated from this node. Mark this
+                     * node as exhausted.
+                     */
+                    node_set(node, exhausted_nodes);
+                    break;
+                }
+
+                is_bank0 = false;
+
+                if ( !insert_11_bank(d, kinfo, pg, order) )
+                    break;
+
+                bank_size = 1ULL << (PAGE_SHIFT + order);
+                node_todo -= bank_size;
             }
-            else
-            {
-                D11PRINT("Allocation below bank 0\n");
+
+            nodes_left--;
+            if ( kinfo->unassigned_mem == 0 )
                 break;
-            }
         }
 
         /*
-         * Success, next time around try again to get the largest order
-         * allocation possible.
+         * Prevent infinite loop if a full pass across all active nodes
+         * yields zero progress
          */
-        order = get_allocation_size(kinfo->unassigned_mem);
+        if ( kinfo->unassigned_mem == last_todo )
+        {
+            if ( exact_node )
+            {
+                printk(XENLOG_INFO
+                       "Dom0 NUMA: Allocation stuck in strict mode, falling back to non-exact allocation\n");
+                exact_node = false;
+                nodes_clear(exhausted_nodes);
+                continue;
+            }
+
+            break;
+        }
     }
 
     if ( kinfo->unassigned_mem )
@@ -492,14 +597,15 @@ static void __init allocate_memory_11(struct domain *d,
         panic("Failed to allocate requested %pd memory. %ldMB unallocated\n",
               d, (unsigned long)kinfo->unassigned_mem >> 20);
 
-    for( i = 0; i < mem->nr_banks; i++ )
+    for ( unsigned int i = 0; i < mem->nr_banks; i++ )
     {
-        printk("BANK[%d] %#"PRIpaddr"-%#"PRIpaddr" (%ldMB)\n",
+        printk("BANK[%d] %#"PRIpaddr"-%#"PRIpaddr" (%ldMB) NODE:%u\n",
                i,
                mem->bank[i].start,
                mem->bank[i].start + mem->bank[i].size,
                /* Don't want format this as PRIpaddr (16 digit hex) */
-               (unsigned long)(mem->bank[i].size >> 20));
+               (unsigned long)(mem->bank[i].size >> 20),
+               get_numa_nodeid(&mem->bank[i]));
     }
 }
 
-- 
2.43.0


