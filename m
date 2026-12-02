Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752FC606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=delyuqt4
Received: from list by lists.xenproject.org with outflank-mailman.1509433.1702073 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYepA-0007O6-AN; Wed, 02 Dec 2026 07:32:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509433.1702073; Wed, 02 Dec 2026 07:32:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYepA-0007Nw-5T; Wed, 02 Dec 2026 07:32:20 +0000
Received: by outflank-mailman (input) for mailman id 1509433;
 Wed, 02 Dec 2026 07:32:18 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYep7-00079J-W0
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:32:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYep7-007PRQ-Bv
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:32:17 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc97e-bab6-0a2a0a5309dd-0a2a4507a8e4-10
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:32:17 +0100
Received: from [40.107.74.122]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc97d-b4ea-0a2a45070019-286b4a7afd51-4
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:32:16 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB2549.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:20f::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:32:10 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:32:10 +0000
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
 b=O2EYseYedpQil3gjETmnS6P0SFemg/3zgs5mE8F1uLOl7MTIg9V0cCUJlch+vuDBRhxeg/LjsmsTv/sEQuQ8DfUB2KBkx0ZJJI0iSyHVFsFS04Lz9F2myMZkFYNggWAJbzV7GCTyVheVaBmTzvKY2AXYq0gTOL7LaicAEIRmqFYAbiqrhzI+v3V3OWa9nA7Ez9jAx2aaJXsFuuX09+IeozNPP9s5/sQRTcrwjNsTzo2l4yxE1nriNMhP4G8qFy+di2fRztWMa65bkFhSvplvouHBHwydowtahiYQMQYTO4sMX+DRYNsOJNUX0AiKuk0akbi3C8QiAfqQaQ6pP1Pjkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4nykLJsCuzOVOum0DhlQSkCjGC6EAL3ZVLStPuYF1Bc=;
 b=N0B9tWbOYeuqaYwKpiH6ysYm1GMeVpp85KK9SkiRiej5MMtLJwIg+HCAysEZiH4adBeqEm1JpLd3lLUC0vElNR1pB9eyQNS2QZS0OrM2DOM0IwW976o+ll65V51EvZxNgMYk6FgoUSeoMF8sZlzSwzsBPo2s/ToeWVW6AYHEL/X35zoQkKcagyQJX5/Qvau+tkdr6DuvlDfAFtvp3afoJcPFkkLVHd9CrC/cPTr5xSOg2tPuUYqveLPegbU0PuuGP3wppQ8mK9iMecK8ryVKeQWPnSSDdPBraittj1TuR0Ex+EFD5ev059ZLNFSS9EyER/3HkUzT2MR7Htna7SzwKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4nykLJsCuzOVOum0DhlQSkCjGC6EAL3ZVLStPuYF1Bc=;
 b=delyuqt4Rta4AZzO25N4T5gM1DEiaQ8nm9Yk1/Gtcjq0E320W0kTnwgT9WmmjAQIs+fKTW3ZfZ3uPIU85LcVrq9RR3RJXLOI+2+fHlt0tfczUVSZp3t1V/5j5ctoLxbIN+LkJyDEmPOWIWETXUrLIacugmRjU2ti3Zo1QpWPYvM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH v14 3/4] xen/sched: Make cpu_nr_siblings() architecture-specific
Date: Wed,  2 Dec 2026 16:31:34 +0900
Message-ID: <20261202073135.160416-4-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073135.160416-1-taka@valinux.co.jp>
References: <20261202073135.160416-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0112.jpnprd01.prod.outlook.com
 (2603:1096:405:378::14) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB2549:EE_
X-MS-Office365-Filtering-Correlation-Id: d86ffea3-14e9-4880-df8a-08df50465eb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|18002099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	va7scjwar8HALhETqjyCT0RvJFwKisyXm2LJC17LRUXtMQTxwqyb004f+A97f9OycL1hP1NHR1um5tL+I5fjaxBs3dRk6M0fJW0IpUKTajB5uZv4y2dFxxVWGKkE4IHHgkR+2E3xabUQwnAaXSmOoX19lq/3noIXnNYSBT3tZ0xPRR9n0r8vJWJjwbt0iJuI6nWHrCD01sAHi6Jk9uu20gqkyBS8+cN2nFF1R6Fzp1po6OPvVtmuU2ReeUvbiPfCHwWtW6HzU4Oa/JPiCwgprjFygQQzU5KaSVgXpCl/BpXwoJh2/rTmhGgT28x1WgFdQByV+ZnWx5iE7Aza6sy/XjcNvwY2NOCQeLf2+bZ2Swz9wI179MOBskR9F3ccd7DYEJz2BVkTOf1PJcMhC9rC+9CNKkzHmeRL+U9w5nnMtOTKKHRMSu+M8eJ3VbJQfA+KcD1Zy7d/RJe3tThOCyeW4r4hF2Yo5MCS/1IVSgUz5s3npzk7m07L05w9yAq5tizf0UW4ovFoz0F+J0rAxVFAQBhe8vum8J4fZqZti1IxHr7kcdiTS9YaHg4ZkCzxE7VcOIj1Gg5gzHhnrWtNGzvJSIi7AMX0GMc7wdGMOaSCgEuHwZ3zk8D7KK6PZJFILdYtzoX4ihvKw1Suck3taGD7mqDPMs+G+gKLXoczY88cjlI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oQLsNwFfU3j/U7kIe7dunirUQBC2aKR4mo9GNrIh00lZDdIJyge97jBlPZam?=
 =?us-ascii?Q?KCpJQOP7/RIL4fBQPnCQRhLDJJjkHjC+8exuU0ksdCKBfSLpuQG1ILN2EVS+?=
 =?us-ascii?Q?0++IbLJlUhTK2vh18aMFjvldnDPriIrowAQ9lJe42d9SDQ2Gk3KAAhx3yLQw?=
 =?us-ascii?Q?2ysHepKrFjf/NDRWYElyebohmxQN51M1UtgP4mYwwcK4/Qktl2eK3r/mKAo6?=
 =?us-ascii?Q?o3C9oX1Py44okhtSRQaQTeoj4d+SQuJ7aScy/zkH83CunC2tXSNMp/FC+hu5?=
 =?us-ascii?Q?9ortY8iSb+dIU18BKVIxfSfAbcyDgX26XnvGViEzBD5EruQlK3CXBpkmEesj?=
 =?us-ascii?Q?gNMddpbZf9AhMWt3QpOaSNTb6mNmFova+6G0+6n65oYG6O8LzT0Hj7WvRxDm?=
 =?us-ascii?Q?qNzBSvyd6z6ueS0Exn9pweZRP/Jxv/3sQ+1F29TJ+8ANI8zfk6m5tJQUKoYM?=
 =?us-ascii?Q?vbAvX1uIZUROPaHGhWFJv7qHwMnsUeU4+SPtXge0HDXaG60aVz5y268ccosI?=
 =?us-ascii?Q?OpwoQf0Eu8zTyPLeGM19LAmhFvmpm6VZ0g/Zra+QuJ6n0tg2WTX7f1v8PeSx?=
 =?us-ascii?Q?SwtXPNEIJ3dhkoQFfivJKgJhKURfFtXJEwMpTIcPj0wDsujzv19yK66NAl80?=
 =?us-ascii?Q?cLDp90q9iipbsl+EAvLtwCB0Nrc5aeTtQ6oQnQCG3Gh7p70V23YMjVcKsRdy?=
 =?us-ascii?Q?+PF+RuA8W6QLyej3byZQla267fN3sffBCxg023osqsW3TAkwJlvIl/lWe6dc?=
 =?us-ascii?Q?S/BZcdWCAASbLblFVbA+B4xyJpvhNF/UsKu4MkPX/N73Kc5nOxjxw8lnA09n?=
 =?us-ascii?Q?au5I3eMqsLwxTZXx4S2iWGWnUc/fx5yNVaJIQns0PQRyortmH+Qu09n6GSo+?=
 =?us-ascii?Q?hnyMvgOXDgb4lBO2XOEG0Hp3nne+dwUKSUmNEFUbAsEf01w44rUniw81vNGs?=
 =?us-ascii?Q?/lzF+2p+4aOnYzN653VxBk9yv2vlXlhsVeLMggOceRJubqfCWNMjGIA/5E4S?=
 =?us-ascii?Q?JiB0op0/oUg7hpPVxGhsubkhjR8t/60NpncHD8yxDbWkzJe7EKCvNBMjPgcV?=
 =?us-ascii?Q?RwJX6lMJFBxpuRPbxpvp5bwFcWoIfsrf7c3a3Iqy/yZDagXQA2i5BzSd2erB?=
 =?us-ascii?Q?iBRgh2k7ATRJnrAu5ZfNrgTsfznWXN7u5HiPeCdgWhxu9tn64yX2mm99MQdX?=
 =?us-ascii?Q?pvdRcag84tdo65oSdpTj4PRuvXzQMKqwCEhRj88nqxeRYAr8u0lwVjx3Pm4T?=
 =?us-ascii?Q?gYAYE0SFoXEYwfqKRLiYthi2N/2thpg3Z7SRUBK/LUgaVs5C0Ry188e0llIW?=
 =?us-ascii?Q?O1avbAO44xS97LWg9tOjMhmAHxZqduE04njyxfbxumBZL70I/eSTmSJYxejM?=
 =?us-ascii?Q?U4Zn7QTW0bZxxrHX8ARUyBJ+cyiD2WM8X/5Hm8k4iXhODrxj/bUY5jyfhhm+?=
 =?us-ascii?Q?0bMcY1wrMu+WXYKzGRhWWQe9+/Idav5IpqJDpJJ+B5tYKlpRi3iZ4VvjKHed?=
 =?us-ascii?Q?468CxdnYct6hcp4f3Gwwjp2lPgzxwsYZTHTAxO4Fj97MXJc6dRRQtA9sTIi3?=
 =?us-ascii?Q?cl4l8UxT9wnyuQ6dGz9rfp3Ds8udJoROhoU9nfOn+OSlE0geDoj1wHMSc7gB?=
 =?us-ascii?Q?rR9wrTSqbpiCgMlexAsHnDLzdfE6NMxh8clfe2KZnRNebTmYlHrjH+sMJy/W?=
 =?us-ascii?Q?35r9hxrnyoHq/zG5M2du8H601oNhNDW7Vuo7/5fZ8hClIRRUUw+84hPiKpDr?=
 =?us-ascii?Q?2Ea5XWNGfkmxJIsj/sszzNTH5lMlozyqVeHQOCf/TJtubgvNRRn1dSWvyp65?=
X-MS-Exchange-AntiSpam-MessageData-1: 3YyKCgI4pHZpNA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: d86ffea3-14e9-4880-df8a-08df50465eb0
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:32:07.8077
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8KHtCnTtQPDGmaXjMPj9+q6CemTRPdruyqmw+PPfoV0P34GWCrS5pxKmhb1L/hLFbSL9k/HNmFoHKU7vs5g8jA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2549
X-purgate-ID: tlsNG-ef75cf/1796196737-A6EDEAE4-E2F68514/0/0
X-purgate-type: clean
X-purgate-size: 3435
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make cpu_nr_siblings() an architecture-specific function.
This patch provides the implementation for x86 and a common
version for Device Tree-based architectures.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Acked-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Juergen Gross <jgross@suse.com> # scheduler part
---
 xen/arch/x86/include/asm/processor.h |  1 +
 xen/common/sched/credit2.c           | 25 +++----------------------
 xen/include/xen/cpu-topology.h       |  5 +++++
 3 files changed, 9 insertions(+), 22 deletions(-)

diff --git a/xen/arch/x86/include/asm/processor.h b/xen/arch/x86/include/asm/processor.h
index 4b17e13a97..049b917c49 100644
--- a/xen/arch/x86/include/asm/processor.h
+++ b/xen/arch/x86/include/asm/processor.h
@@ -106,6 +106,7 @@ extern void intel_init_arat(void);
 
 #define cpu_to_core(_cpu)   (cpu_data[_cpu].cpu_core_id)
 #define cpu_to_socket(_cpu) (cpu_data[_cpu].phys_proc_id)
+#define cpu_nr_siblings(_cpu) (cpu_data[_cpu].x86_num_siblings)
 
 unsigned int apicid_to_socket(unsigned int apicid);
 
diff --git a/xen/common/sched/credit2.c b/xen/common/sched/credit2.c
index be20ca316b..0ccd469e0c 100644
--- a/xen/common/sched/credit2.c
+++ b/xen/common/sched/credit2.c
@@ -29,25 +29,6 @@
 /* #define d2printk printk */
 #define d2printk(x...)
 
-/*
- * TODO: Abstract this properly, and figure out what Credit2 wants to do with
- *       the fact that x86_num_siblings doesn't even have the same meaning
- *       between x86 vendors.
- */
-static unsigned int cpu_nr_siblings(unsigned int cpu)
-{
-#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
-    if ( cpu_topology )
-        return cpu_topology[cpu].num_siblings;
-#endif
-
-#ifdef CONFIG_X86
-    return cpu_data[cpu].x86_num_siblings;
-#else
-    return 1;
-#endif
-}
-
 /*
  * Credit2 tracing events ("only" 512 available!). Check
  * include/public/trace.h for more details.
@@ -885,9 +866,9 @@ cpu_runqueue_match(const struct csched2_runqueue_data *rqd, unsigned int cpu)
 
 /*
  * Additional checks, to avoid separating siblings in different runqueues.
- * This deals with both Intel's HTs and AMD's CUs. An arch that does not have
- * any similar concept will just have cpu_nr_siblings() always return 1, and
- * setup the cpu_sibling_mask-s acordingly (as currently does ARM), and things
+ * This deals with Intel's HTs, AMD's CUs and ARM's SMT. An arch that
+ * does not have similar concept will just have cpu_nr_siblings() always
+ * return 1, and setup the cpu_sibling_mask-s accordingly, and things
  * will just work as well.
  */
 static bool
diff --git a/xen/include/xen/cpu-topology.h b/xen/include/xen/cpu-topology.h
index e70d14b581..5beb52c6c2 100644
--- a/xen/include/xen/cpu-topology.h
+++ b/xen/include/xen/cpu-topology.h
@@ -27,6 +27,7 @@ void init_cpu_topology(void);
 
 #define cpu_to_core(cpu) (cpu_topology ? cpu_topology[cpu].phys_core_id : 0)
 #define cpu_to_socket(cpu) (cpu_topology ? cpu_topology[cpu].phys_socket_id : 0)
+#define cpu_nr_siblings(cpu) (cpu_topology ? cpu_topology[cpu].num_siblings : 1)
 
 #else /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
@@ -40,6 +41,10 @@ static inline void init_cpu_topology(void) {}
 #define cpu_to_socket(cpu) (0)
 #endif
 
+#ifndef cpu_nr_siblings
+#define cpu_nr_siblings(cpu) (1)
+#endif
+
 #endif /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
 #endif /* XEN_CPU_TOPOLOGY_H */
-- 
2.43.0


