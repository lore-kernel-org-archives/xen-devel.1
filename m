Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6476B606A320
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=GP14c2XC
Received: from list by lists.xenproject.org with outflank-mailman.1507334.1700350 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvLa-000145-PT; Mon, 30 Nov 2026 06:58:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507334.1700350; Mon, 30 Nov 2026 06:58:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvLa-00013y-Lc; Mon, 30 Nov 2026 06:58:46 +0000
Received: by outflank-mailman (input) for mailman id 1507334;
 Mon, 30 Nov 2026 06:58:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xXvLZ-00012x-9Q
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 06:58:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXvLY-000YzW-Lh
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 07:58:44 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1ea1-bab6-0a2a0a5309dd-0a2a4503c796-4
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:58:44 +0100
Received: from [52.101.228.92]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1ea2-fae8-0a2a45030019-3465e45c5c96-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:58:44 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1730.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:187::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:58:40 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:58:40 +0000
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
 b=SrKOFtmB5b/vizYsD5yKeNsqwJch7vp6+GpugXNyoGu8C1lgGXHTq90B7HG2NtSKqVVPhrrQ6wz2HpbE4NFAhjB/cnwmauCniZeBhM3IdAM0GUEIrm77tuJVlIavPotfLpFaClMixkKNXYtZciUU234aYEirntk6/xRbzQmg0wq06WmorUM5ZVpmLviG2hb8jt7Iqkb0h41791Grl1MgTtLQKRgCN0X95sK0IbowvGnV0w2q4Vs/eEvOot0Bh5R5O9hesDMWFAOwBTc9HumjQXk7Dcwu7TRGMrujCB/T78fBL5Li8S0rDQhHIafqCmjZu8FEE2VyBoSh1yiXK3K3Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hlNOmnP1S3K/KBogv+LNIvMk1twgrVVK5wOa7Sor/Tk=;
 b=PJx8eG7BQef3XlAa86WpnxD2vThxvhpR7jMK7MYdaGXuGR+EqlFC0rJLa/iNz4bV//0h3Ni+YZM2aRX5mhiYpeKTG0t+EaMMlV72ihgy/UPYfpDZcbd/NgQsJtotwAu1VJe3b/ofvbtscWY6WpCYoYHUmXsgHnlIX7BFtCbHOFA6+KMQvxp1g7lbLYaUbg2mhohnyTkgJoki0gfFL2RUkB9BmhUpiVqArzVulJOKzv70BULumdxR+tdQlHwCZLOm/8EH6H+NR9po68P4WSxmJxYdSORkxiuCPPzBCI7lj9XN1/sgTWBO5iMJ0oscEsufCVs+jzOGq5YJQfNLQ+WkhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hlNOmnP1S3K/KBogv+LNIvMk1twgrVVK5wOa7Sor/Tk=;
 b=GP14c2XCUZbGHoIKuAChbRCEouc94uiZVLoxvGgdCokaCH5Fn2qAYbDZLw9hCusp561HcxIftMyK0Cwu0TNvCqVRjWKZrO7Hq+wZM2ibxgzSDfGH+zyJ1/9/6MKJvI/A3y5QP7OCcPcoqJyyPPduB18nxMPRzFxgdr6YUGG+ODg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Timothy Pearson <tpearson@raptorengineering.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH v13 2/5] xen/sched: Link CPU topology to scheduler
Date: Mon, 30 Nov 2026 15:57:18 +0900
Message-ID: <20261130065721.95202-3-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130065721.95202-1-taka@valinux.co.jp>
References: <20261130065721.95202-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P301CA0102.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37b::12) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1730:EE_
X-MS-Office365-Filtering-Correlation-Id: 55aa61b5-a9d0-4a33-fe59-08df4eaf5d54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|10070799003|366016|23010399003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	GD8OICBgknRckMwLN4Yi7x6nj68iTtxv4EUTMO0PKJE3xaJiWVIpgLxcWOeIJd/Kv/B9CnsUeobds7Oag1EzMQ0Y5t64XU2aNQ925BoZdtQCglqq0/P6SbkweQF7Vut9mhzIdZ9MZgjHZ+8g6eKoCqJOhbgsdlboh4yvvw0/Ya2TVdk2b99J8n5Gb8CIaJrNH/H/ebsxM4w51bW37KCEQ3EE6zUa4XRJ0yzQonaOHduyWIODiZ64LYBu5IdKqRNmVE9xwEXCIbfXeogwLZ36yHA/wVwyXPkcb1HDSiDYa761vPhk1GMyq97JmR4ug7bTkvVQEidDbEPI41+bAUcWRNYCee44W/1SSbh1yN3kAxCS7rWPRlqc1TK5O5dnMEFftfuuSfZvoFVKVsH6a8sB9glssevKg/z+qVs1RYZoEuW9fqlwKkmw3r//4OI/COAefG2ryZTxXQpp0z8XcbfTeUZpAqJTiySNMxiRLTAmqglbGsaSqEncsnbruHsHyfJlwwvrYQxMV3h6YUr39PMmcApZn7/tL7TIAEcfy795VnStn9lflP/3KHMm6/0pvx5T0HpOmhO/rB+m1TqZawguktbc68QhZ9P2Jv3llIvT7JaQwCeEIYc1BYWCtGXzyO9UHRnaaDgxjp0WpO5+I2K3ZCTbGRel6MDvU8CzUlVuees=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(10070799003)(366016)(23010399003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9WBFu35ImXmQikKuS6dDXq5HP+AN03CIWj+GoLk6hLY9tCVs5P4nt3b4TGQW?=
 =?us-ascii?Q?JibuvfOQeAo0J5qmEeeM1pdIWvjDApAEXOdqETCUwZrSzVoJk44zbLZnkHtx?=
 =?us-ascii?Q?8TTVhac1k0Y6H8NQoYlXBGr4mGidZkKc56cagTBygbSxTBGDOdb6Qmye8UAg?=
 =?us-ascii?Q?/ZmFSa8waERKoM0zywwLEcXsi/y4OsT6eqlriBP0Z6zr7iugyCTLxCrzye/l?=
 =?us-ascii?Q?em0EEtS9KZP+EtrjHs1xLveSV7XcaeXa/PJUrufOSaXegdpq9KeR+XnZLFwn?=
 =?us-ascii?Q?YepwcbmIioeeZ/k+vPRcXK9r02JodfWg2nYfGLTfRXv1gMNxZcESlmQf0hnx?=
 =?us-ascii?Q?HK9ruj/WHt6evXET9ZWBV0YTVmwoRq6hCEAMge0EJ804IG1R5S8murlaZLmU?=
 =?us-ascii?Q?vI8kxaw2Boa+e27FnBTAHwEUjQEzJgeEOUuVPPFkscu/vJKPokMj9LRvlpq6?=
 =?us-ascii?Q?mN5QeKJncBQBP+TyzQlHnm7cxfqnE1L82yrTzqxMmsMDfXJoX0bu3AfRVk9V?=
 =?us-ascii?Q?HUS/eWyupI1y2DuKEd+t8ztFEpAb/Wh0IWubuABlRrVWGPq5DwuHRRNsulZo?=
 =?us-ascii?Q?k8wXj+j09WT5YN+4z22DNiP80J3EafZCTNxmm9eooEgioNewWPrIi6jt7UNX?=
 =?us-ascii?Q?yH3zT+HYir359Kj96UPV+wLe1p60/cnMoqK+PkxsGWfxVeryHwkdo9e6RO84?=
 =?us-ascii?Q?/Q1w6CGn3I/qGstGNFjA4kO+Q1uVpOSjDQnXQOVOIcXRYpMMcmq4EwoQxGXI?=
 =?us-ascii?Q?jjgE1/8vH4GlftNxsCL5PtE/vPxyc8j/LLwt3RPctZLjhMHtU4KhKzjyEjd8?=
 =?us-ascii?Q?AtMOuTB0mr6qH3s+wVuFpIkpXP5/rZsreNZoKBMj8dWesX8scRrtN9TEW2q3?=
 =?us-ascii?Q?ZUF+lmEKnqRAlFTGH8i1znB2R3uP+ylaNgK9TwrMv/3dQEcYCJw2F8RxaSwt?=
 =?us-ascii?Q?CkL4KcQVBZxIXVNVy89zp4IprtAZH4CX1KIK7Wan0QDu70aqa60nY+8EWjp/?=
 =?us-ascii?Q?0BTx1auVYJCNCskph2/2Ao4vDWapChElZAKPJyvkerOxP8NE6B564WXwePOH?=
 =?us-ascii?Q?of9LKGemZ03BKnzBGYto9atvYWlN3NsxKDSOV+Ov1iwazGeriP/PbgerEaYq?=
 =?us-ascii?Q?gfwp0B2JOMGFfK/Vk22jX+CNtmjE4+EHYtlNaAWobNXj6q5ukaBolTc2NTj0?=
 =?us-ascii?Q?1zlSUqJ1wuxuoN5chIDG8hzmf/f3M5BPeYGtPW9tkVZr+viJR5iFN+lrvs2p?=
 =?us-ascii?Q?tdWGO2teR9Z7gqZL/jlN6GF0VvVppKur1vRtYFkJ59wyxm3e7VmmYk/QD79c?=
 =?us-ascii?Q?KESFpQQrzcInqxQtfBLF1q2JNRkXLjSV2Ro1IT7/6XAAwrIkFoAzP5XaCqRW?=
 =?us-ascii?Q?DOWZffTuorkjVg076pNVWaw/CN9XmvCrtUmDbrPUYbsP+g6c73lVHfU3QvIM?=
 =?us-ascii?Q?qFjZmpPjSLr1EwIF3unCgsN9/kCWQXC8264HwI0n5F3l9HI4/F5lCrsqwNPY?=
 =?us-ascii?Q?7GlWih0tJv7jy1tIkvBqg91SJFQ2URCFMmLfFAmBYi6rQE+ZpDSJHLg72Axm?=
 =?us-ascii?Q?2uU1yGwNpGPzYViqZGLu1OkaFrNmSFCwv4lGtPPLRC+hZedxoE4mjvV9cmVb?=
 =?us-ascii?Q?mAE0zYDNBZdTTxMrhB+tNl/7HiKUmua4lZbG9XFYG0RUN6wBG09cJ6i10CBt?=
 =?us-ascii?Q?Gl9p68WR9tgNMltGsIiL8nwZXux4Xl34J3UtiU0LtP3O7DtUviG2mU88sRmP?=
 =?us-ascii?Q?sQw4awIXFAvLr0zlsOWjRP64VD8crOCHhes+QY2YClHOv2UVWZKk?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 55aa61b5-a9d0-4a33-fe59-08df4eaf5d54
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:58:40.3659
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e60fbSB9KsIMymDYE29EscsnbxilRUPdR5cMC1C8GAVlerQ/4WSLVz/zK2a30K8OrPJB13iVF2Q4UgcaX6raFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1730
X-purgate-ID: tlsNG-33051d/1796021924-6C8DD4E9-ECA3450F/0/0
X-purgate-type: clean
X-purgate-size: 9664
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make CPU topology information available to the Xen scheduler.
Additionally, ensure that this topology information is displayed
when executing the 'xl info -n' command.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Acked-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Juergen Gross <jgross@suse.com> # scheduler part
---
 xen/arch/arm/include/asm/processor.h   |  4 --
 xen/arch/arm/smpboot.c                 | 34 ++++++++++++-----
 xen/arch/ppc/include/asm/processor.h   |  4 --
 xen/arch/riscv/include/asm/processor.h |  4 --
 xen/common/device-tree/cpu-topology.c  | 53 ++++++++++++++++++++++++++
 xen/common/sched/credit2.c             |  6 +++
 xen/common/sysctl.c                    |  1 +
 xen/drivers/acpi/cpu-topology.c        |  3 ++
 xen/include/xen/cpu-topology.h         | 24 +++++++++++-
 9 files changed, 110 insertions(+), 23 deletions(-)

diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/asm/processor.h
index 8ee8f88fb4..fe4125cd75 100644
--- a/xen/arch/arm/include/asm/processor.h
+++ b/xen/arch/arm/include/asm/processor.h
@@ -614,10 +614,6 @@ void show_stack(const struct cpu_user_regs *regs);
 
 #define cpu_relax() barrier() /* Could yield? */
 
-/* All a bit UP for the moment */
-#define cpu_to_core(_cpu)   (0)
-#define cpu_to_socket(_cpu) (0)
-
 struct vcpu;
 void vcpu_regs_hyp_to_user(const struct vcpu *vcpu,
                            struct vcpu_guest_core_regs *regs);
diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 97e227cd92..41162f8ea1 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -103,17 +103,30 @@ static void set_cpu_sibling_map(unsigned int cpu)
     BUG_ON(!per_cpu(cpu_sibling_mask, cpu));
     BUG_ON(!per_cpu(cpu_core_mask, cpu));
 
-    /*
-     * Currently we assume there is no multithread and NUMA, so
-     * a CPU is a sibling with itself, and the all online CPUs
-     * are supposed to belong to the same socket (NUMA node).
-     */
+    if ( IS_ENABLED(CONFIG_GENERIC_CPU_TOPOLOGY) && cpu_topology )
+    {
+        cpumask_and(per_cpu(cpu_sibling_mask, cpu), &cpu_online_map,
+                    cpu_topology[cpu].thread_sibling);
+
+        for_each_cpu(sibling, per_cpu(cpu_sibling_mask, cpu))
+            cpumask_set_cpu(cpu, per_cpu(cpu_sibling_mask, sibling));
+
+        cpumask_and(per_cpu(cpu_core_mask, cpu), &cpu_online_map,
+                    cpu_topology[cpu].core_sibling);
+
+        for_each_cpu(sibling, per_cpu(cpu_core_mask, cpu))
+            cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
+    }
+    else
+    {
+        cpumask_copy(per_cpu(cpu_core_mask, cpu), &cpu_online_map);
+
+        for_each_online_cpu(sibling)
+            cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
+    }
+
     cpumask_set_cpu(cpu, per_cpu(cpu_sibling_mask, cpu));
-    cpumask_copy(per_cpu(cpu_core_mask, cpu), &cpu_online_map);
     cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, cpu));
-
-    for_each_online_cpu(sibling)
-        cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
 }
 
 static void remove_siblinginfo(unsigned int cpu)
@@ -123,6 +136,9 @@ static void remove_siblinginfo(unsigned int cpu)
     for_each_cpu(sibling, per_cpu(cpu_core_mask, cpu))
         cpumask_clear_cpu(cpu, per_cpu(cpu_core_mask, sibling));
 
+    for_each_cpu(sibling, per_cpu(cpu_sibling_mask, cpu))
+        cpumask_clear_cpu(cpu, per_cpu(cpu_sibling_mask, sibling));
+
     cpumask_clear(per_cpu(cpu_sibling_mask, cpu));
     cpumask_clear(per_cpu(cpu_core_mask, cpu));
 }
diff --git a/xen/arch/ppc/include/asm/processor.h b/xen/arch/ppc/include/asm/processor.h
index 242346cab9..1bf6f6c66c 100644
--- a/xen/arch/ppc/include/asm/processor.h
+++ b/xen/arch/ppc/include/asm/processor.h
@@ -141,10 +141,6 @@
 /* Macro to adjust thread priority for hardware multithreading */
 #define HMT_very_low()  asm volatile ( "or %r31, %r31, %r31" )
 
-/* TODO: This isn't correct */
-#define cpu_to_core(cpu)   (0)
-#define cpu_to_socket(cpu) (0)
-
 /*
  * User-accessible registers: most of these need to be saved/restored
  * for every nested Xen invocation.
diff --git a/xen/arch/riscv/include/asm/processor.h b/xen/arch/riscv/include/asm/processor.h
index 007c22d2e6..5a0d351974 100644
--- a/xen/arch/riscv/include/asm/processor.h
+++ b/xen/arch/riscv/include/asm/processor.h
@@ -52,10 +52,6 @@ struct cpu_user_regs
     unsigned long hstatus;
 };
 
-/* TODO: need to implement */
-#define cpu_to_core(cpu)   0
-#define cpu_to_socket(cpu) 0
-
 static inline void cpu_relax(void)
 {
 #ifdef __riscv_zihintpause
diff --git a/xen/common/device-tree/cpu-topology.c b/xen/common/device-tree/cpu-topology.c
index 0561b4856d..cef80f7240 100644
--- a/xen/common/device-tree/cpu-topology.c
+++ b/xen/common/device-tree/cpu-topology.c
@@ -348,6 +348,55 @@ static int __init parse_dt_topology(void)
     return parse_package(map);
 }
 
+static void __init setup_cpu_topology_ids(void)
+{
+    unsigned int cpu;
+    unsigned int next_core_id = 0;
+    unsigned int next_cluster_id = 0;
+    unsigned int next_socket_id = 0;
+
+    for_each_possible_cpu(cpu)
+    {
+        unsigned int first_cpu;
+        struct cpu_topology *topo = &cpu_topology[cpu];
+
+        first_cpu = cpumask_first(topo->thread_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_core_id = next_core_id;
+            next_core_id++;
+        }
+        else
+            topo->phys_core_id = cpu_topology[first_cpu].phys_core_id;
+
+        first_cpu = cpumask_first(topo->cluster_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_cluster_id = next_cluster_id;
+            next_cluster_id++;
+        }
+        else
+            topo->phys_cluster_id = cpu_topology[first_cpu].phys_cluster_id;
+
+        first_cpu = cpumask_first(topo->core_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_socket_id = next_socket_id;
+            next_socket_id++;
+        }
+        else
+            topo->phys_socket_id = cpu_topology[first_cpu].phys_socket_id;
+
+        topo->num_siblings = cpumask_weight(topo->thread_sibling);
+    }
+}
+
 int __init dt_init_cpu_topology(void)
 {
     unsigned int cpu;
@@ -357,9 +406,13 @@ int __init dt_init_cpu_topology(void)
 
     ret = parse_dt_topology();
     if ( ret == 0 )
+    {
         for_each_possible_cpu(cpu)
             setup_siblings_masks(cpu);
 
+        setup_cpu_topology_ids();
+    }
+
     return ret;
 }
 
diff --git a/xen/common/sched/credit2.c b/xen/common/sched/credit2.c
index 042168e531..be20ca316b 100644
--- a/xen/common/sched/credit2.c
+++ b/xen/common/sched/credit2.c
@@ -9,6 +9,7 @@
  * Based on an earlier verson by Emmanuel Ackaouy.
  */
 
+#include <xen/cpu-topology.h>
 #include <xen/errno.h>
 #include <xen/init.h>
 #include <xen/lib.h>
@@ -35,6 +36,11 @@
  */
 static unsigned int cpu_nr_siblings(unsigned int cpu)
 {
+#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
+    if ( cpu_topology )
+        return cpu_topology[cpu].num_siblings;
+#endif
+
 #ifdef CONFIG_X86
     return cpu_data[cpu].x86_num_siblings;
 #else
diff --git a/xen/common/sysctl.c b/xen/common/sysctl.c
index 8fb5ff0af3..6f1839b359 100644
--- a/xen/common/sysctl.c
+++ b/xen/common/sysctl.c
@@ -28,6 +28,7 @@
 #include <xen/pmstat.h>
 #include <xen/livepatch.h>
 #include <xen/coverage.h>
+#include <xen/cpu-topology.h>
 
 long do_sysctl(XEN_GUEST_HANDLE_PARAM(xen_sysctl_t) u_sysctl)
 {
diff --git a/xen/drivers/acpi/cpu-topology.c b/xen/drivers/acpi/cpu-topology.c
index f9836447b2..32f5b97c3e 100644
--- a/xen/drivers/acpi/cpu-topology.c
+++ b/xen/drivers/acpi/cpu-topology.c
@@ -24,6 +24,9 @@ int __init acpi_init_cpu_topology(void)
     {
         struct cpu_topology *topo = &cpu_topology[cpu];
 
+        topo->phys_core_id = cpu;
+        topo->num_siblings = 1;
+
         cpumask_set_cpu(cpu, topo->thread_sibling);
         cpumask_copy(topo->core_sibling, &cpu_possible_map);
         cpumask_copy(topo->cluster_sibling, &cpu_possible_map);
diff --git a/xen/include/xen/cpu-topology.h b/xen/include/xen/cpu-topology.h
index 27b9bd443e..e70d14b581 100644
--- a/xen/include/xen/cpu-topology.h
+++ b/xen/include/xen/cpu-topology.h
@@ -3,23 +3,43 @@
 #ifndef XEN_CPU_TOPOLOGY_H
 #define XEN_CPU_TOPOLOGY_H
 
-#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
-
 #include <xen/cpumask.h>
+#include <xen/percpu.h>
+
+#include <asm/processor.h>
+#include <asm/smp.h>
 
 struct cpu_topology {
     cpumask_var_t thread_sibling;
     cpumask_var_t core_sibling;
     cpumask_var_t cluster_sibling;
+    unsigned int phys_core_id;
+    unsigned int phys_cluster_id;
+    unsigned int phys_socket_id;
+    unsigned int num_siblings;
 };
 
 extern struct cpu_topology *cpu_topology;
+
+#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
+
 void init_cpu_topology(void);
 
+#define cpu_to_core(cpu) (cpu_topology ? cpu_topology[cpu].phys_core_id : 0)
+#define cpu_to_socket(cpu) (cpu_topology ? cpu_topology[cpu].phys_socket_id : 0)
+
 #else /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
 static inline void init_cpu_topology(void) {}
 
+#ifndef cpu_to_core
+#define cpu_to_core(cpu)   (0)
+#endif
+
+#ifndef cpu_to_socket
+#define cpu_to_socket(cpu) (0)
+#endif
+
 #endif /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
 #endif /* XEN_CPU_TOPOLOGY_H */
-- 
2.43.0


