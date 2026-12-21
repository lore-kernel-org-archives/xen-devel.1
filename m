Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595EC606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=GEtdIPMq
Received: from list by lists.xenproject.org with outflank-mailman.1543897.1719297 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTA-0005IQ-0q; Mon, 21 Dec 2026 11:22:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543897.1719297; Mon, 21 Dec 2026 11:22:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbT9-0005GG-Nc; Mon, 21 Dec 2026 11:22:19 +0000
Received: by outflank-mailman (input) for mailman id 1543897;
 Mon, 21 Dec 2026 11:22:18 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbT7-0004uF-VM
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbT7-00Gcr4-AC
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:17 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bde-e002-0a2a0a5209dd-0a2a45029088-46
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:17 +0100
Received: from [52.101.125.96]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290be5-4900-0a2a45020019-34657d601216-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:16 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:14 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:14 +0000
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
 b=yFuyCY7r8pBx46PRwNioOau0ljZOGclQLwEWb/ZBphrP3sK9Tzuo8eu+5AtsHqBtYSA55bRmRWCFyQ4g6g7yr0yk1u/Xg4ZolNBn46HCLYmKszmkHL80RGaN11UlwRU8v5XxURAuusOH2lWCHE3CYcQFl0+qojxeWnJWIWW21O4wXLd1VtJ03XTqJFPzrG4W4L6LOh73FCW9UBBHg8BC8Pc5CeuSj5C2t87vlpriNqtbHhu2vVxlHW8kSCbO5t0pkWw7Ik2Mf5eFe2T1xeNQEnfYS1OriK4U9YY+baTE0vb8JQu6N1YJXoi18jMJHzmO7sKnAbKokYX7o/Q436Y7eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bBTR39M46O8aWShpUf8ig/kDu6tHGnmKIfXWlnqPW9E=;
 b=GnibT1TXvyjZIbEZpEfJ18Q4b9XM2cX2uQGtK9IjXL3+NcDpG3GjfenW20DMAbMp+baT1kMFYBdlkjuTdFz3ahow2d4vm7IMi5dLZROY8L68yaxN3fWm0S8e5uMjDM0jh82/j74jdnIMzq0cAUwYlHeZo2lFyz6WacRAkQ0NV5DCuHSFN8x8GNHGwuhuEnMXb1a1Mper1PV67NL/C34sJQE5/34D49lBha2tF7tCpP8x7rsRUFiLj+EQFshxz9OqO7EkDKj3JwfOWK/CpGb/LpU7zITkrN9NyrHvFoQV9oYH+v4KLQ5N8WuoWMQnM6YcRbJeeryAQiI7kT4OXvzI+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bBTR39M46O8aWShpUf8ig/kDu6tHGnmKIfXWlnqPW9E=;
 b=GEtdIPMq+QcZ3S88M6GyKK3m9CTkahapL+l2LFtSiAFWzCAOJiwKIPJWyMBrtTxfQFBiLbiH7dS52GSdI+L19DHXPAPXBHDss7VwCL0xkPyZ7ZhbWycov9oENp+6UYntM4tpu2Ph5jElbFs8jMnbBOrh4X4YmVOxW875gzGjDbs=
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
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Dario Faggioli <dfaggioli@suse.com>,
	Juergen Gross <jgross@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH v4 19/30] xen/sched: enable dom0_nodes=relaxed option for ARM
Date: Mon, 21 Dec 2026 20:20:55 +0900
Message-ID: <20261221112107.338468-20-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P301CA0033.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2be::13) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f4f3e60-0a41-4e6d-3a34-08df5f54aa15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	shXDwi5eFHW2cyNutq5oyIZ3LDCxLYlSQBVkF5MpWFclze+gaY4x4EkCvpbdPW1MX8L9u1TEk4NALaxrrWkDnX7otHvcRxdhtqUQLHgTY/blvJXoAH4Q3QTaueDUShYgfbBA8gFlJs7iPwRPDfRkLZPt22Mi70qrGLaqBYzMqJ7lGHUpRzmU7sbUrwN6wqyRQElEjiwoTHtMQi29R2LFyflTmb86SNnNpvijzdslICbGKIHkRG4hNx31pVf+GC680ayGYUZ5Db6J+m1CpilpmOH8EbFCw7KI6o1AixFi7eo+eJNIrDB6l18d248OZceie0BUg5CqzpbqIk0wLINlV7g6jwTIq1D1yuS68H04M21n7kdzhsiZEksr7c/0vOKlpiy07msIykAJpp4K5LR2MckqTcsDPzAJ6V9NEFXrAaNQwtQGOHyHWppWudlD0wkPgDMxGeHJNpLggnveAo5zOk5aupd5C9O9owNZOuNY+JFNoneSxQGsjzmaCiZ2hFs/ysdA6473PVHE9ERM8SAoYrUuzLfvIhZekbExMxtcu3W6bGP+1LuUmLhaTT8Adimh1vDGMCts+8jiC8ZerLQQR4Fg+9iVJ07Ygmoz/YQtdurl6XwXde+uiWzjMHAOm4lsDzljQmZS4Jd2oGD3DMF9jg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZHIflJWI1rc9cKHY4exUbywboyW+0A/sOhnVDv6s0PVi+YRu8NTciW3ECZ5G?=
 =?us-ascii?Q?LwI0nHgH4ug/VM8BpO3LL9ONtva3pefPmBQNnu5PsO7GhkrrNaj0dnyC/iSO?=
 =?us-ascii?Q?lJjN4IKgL/u9uoxPHJAYkPlclzr9OX/oD4xGWcHrrZjasQO8DGwr7fX4Miqy?=
 =?us-ascii?Q?MksXPD43sE+fUboFuRXHNnITft2xTF6qTMrrWSG+i32JpllMQ82ftTzvntwz?=
 =?us-ascii?Q?L9lvj72abibpHoBdk2MtOwzt4KlxVmNp3539Be2rnpuqsMbAxAf83AlRAQ3Y?=
 =?us-ascii?Q?vSMT8vn0yu4TJ4KVuroAnSb+WxBW3rT57da41d2YHFglU9RI+fV9YdiUnwrQ?=
 =?us-ascii?Q?AYEi1OFYsx6iWdkF53PVke+3aj00bznm786ozhBYwOt7j3m/NSNPSJ9AxJZK?=
 =?us-ascii?Q?Stmt+8cXC2kubGZ0ls+2tFH7/87hHVnJ/j2i3K0yTBPWspVWkq989XpvUQA+?=
 =?us-ascii?Q?h58/+DC9NqOeeZyM55aGbo5lG6wOGitpvu7nuzTlSmcbHMKoef8kjNk7WloO?=
 =?us-ascii?Q?8bPFF5Rmu2yoFy8+0Qjjk10WvX2Rq2AyGIZD93rbVjIh5x5qZLMIdJraoX6n?=
 =?us-ascii?Q?5J/U3to4jD5ieq1uAPZWHp4G0J2ixHgkw4KeNP7Q+wOyL5fBPSo00KIBvr5j?=
 =?us-ascii?Q?eeBSRWO3CufO/OMBSFM35pRzHIfFC+b9qh7yMu0B2UIwy2tZePT5QuLpLm5q?=
 =?us-ascii?Q?I1LPw7owFdH28JAKAzyB0hxa/wNZGBQLer6qJbqfg7R05CHQvKWkJjQVUhBL?=
 =?us-ascii?Q?KkCCZyRTYbaE4qy5rHbogOmJ8Tn72IBbeX+VsYoRzgBZJLkh1UOO/avyz9bC?=
 =?us-ascii?Q?VwLAmacz5/wWBY2W7CWzAWIV/0i2e1vGRqiS6GkIBc3XbzUyhGbM77z/RXmu?=
 =?us-ascii?Q?TqXpqNVpmVNrAyVV7lWqATGRSfCd1z+j6HppEXkSG7dteVSzDEJ46nnhnhqp?=
 =?us-ascii?Q?Eh56VTaYkvNjiSJSdWnbP71nquJqc5xf4ycADKKhWvbO9Fx6XjlqDWQfyyKB?=
 =?us-ascii?Q?O66nBDRYVzhbc0Ux4Rruy+RiAwyoOilvGgSxLMuP+WZkKkBiFe5coLjfZDp4?=
 =?us-ascii?Q?Kaafmczmw40I036GqQp4OycwnX7mGWBMQW3t5ax9T4qUfolYtNAP4TLK1B3v?=
 =?us-ascii?Q?i8DgljG7gXZ3HS31JrUjSKMUUQlUZaTAiM6zmRhilJGdQas+HweWb3B5ieQl?=
 =?us-ascii?Q?dVgndk0ebfAttpwaeTuYmRrTDW1iFfeE5gMaUcsqcbt50VwDD9/fHEjRUcda?=
 =?us-ascii?Q?Jg+f1mxwxaixkWzk5xzBB4J5bNncksbAY5s3/PruMD0hNTbDH9zSxyoE3NAZ?=
 =?us-ascii?Q?kJZkN7ydZNCBump5PTi5Iuw2fmUdphwcqeWGM/x5ytv7dLBpilksILmHB/wh?=
 =?us-ascii?Q?oQlly5qpm70zhG8d3Huu6OsZjeaRRfmVQachCElK5hPdigmwvqqQ7eEHowew?=
 =?us-ascii?Q?/InCIkHXBiBwh5h5GziTS5rmEP00NkuQ5AeNZYPV1ws5eD4Ofky6IP/lNHvs?=
 =?us-ascii?Q?sJEnnfVf8q2P30NthgNcfZ2XpjXuTaGBBBRpPfLRxC4oYx5lHvejS3TTGrd8?=
 =?us-ascii?Q?fyXV/wy9+WpPFEfhLXDEFDjPGbxxXRu3tpLBmJM8DD6V0rWMT2yKoOoTGToc?=
 =?us-ascii?Q?BhH2F0nw09Oj6HI/ohhJAOtr21wvkC9a0dR+MgGaXxDDE7fjKos5nx/to/bf?=
 =?us-ascii?Q?Xd+BQi8uIC6euJbwEeeQ5HmC8wDj4RQhHtgDhy42bz8T4kjM107y2DuQIsEP?=
 =?us-ascii?Q?5oz6TA1YsQNLr9yYpBYOF5xlDDPwqNcrBKDheG8DnIGBdZk4JkqwxxuvijeZ?=
X-MS-Exchange-AntiSpam-MessageData-1: 6cgPudz824O9vQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f4f3e60-0a41-4e6d-3a34-08df5f54aa15
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:14.6126
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iYx4MlTMT5c2QcGxLFdtI/X6A58S7WJ17cRHMWkRVyxvnWXxE81VulUptdHAmijYdzOlKNAQxpAH/ob4W4vurA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-720697/1797852137-F178D6C6-3FB84D2A/0/0
X-purgate-type: clean
X-purgate-size: 4192
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On ARM Xen, similar to x86, specifying the dom0_nodes=relaxed option
allows you to control scheduler behavior. When the relaxed option is
enabled, if the physical CPUs of a specific NUMA node are under high
load, vCPUs assigned to that node can migrate to other NUMA nodes
with lighter load.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- With `dom0_nodes=relaxed`, allow migrating vCPUs from heavily loaded
  nodes to less loaded nodes, matching x86 Xen.

 xen/arch/arm/domain_build.c | 9 ++++++++-
 xen/arch/x86/dom0_build.c   | 2 --
 xen/common/domain.c         | 3 +++
 xen/common/sched/core.c     | 4 +---
 4 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index 6a10a9f87d..ccc0792126 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -71,7 +71,6 @@ static int __init parse_dom0_mem(const char *s)
 custom_param("dom0_mem", parse_dom0_mem);
 
 static nodemask_t __initdata dom0_nodes;
-bool __initdata dom0_affinity_relaxed;
 
 #ifdef CONFIG_NUMA
 
@@ -2138,6 +2137,7 @@ void __init create_dom0(void)
     };
     unsigned int flags = CDF_privileged | CDF_hardware;
     domid_t domid;
+    nodeid_t node;
     int rc;
 
     /* The vGIC for DOM0 is exactly emulating the hardware GIC */
@@ -2205,6 +2205,13 @@ void __init create_dom0(void)
     dom0->node_affinity = dom0_nodes;
     dom0->auto_node_affinity = false;
 
+    for_each_node_mask(node, dom0_nodes)
+        cpumask_or(&dom0_cpus, &dom0_cpus, &node_to_cpumask(node));
+
+    cpumask_and(&dom0_cpus, &dom0_cpus, &cpu_online_map);
+    if ( cpumask_empty(&dom0_cpus) )
+        cpumask_copy(&dom0_cpus, &cpu_online_map);
+
     if ( vcpu_create(dom0, 0) == NULL )
         panic("Error creating %pdv0\n", dom0);
 
diff --git a/xen/arch/x86/dom0_build.c b/xen/arch/x86/dom0_build.c
index 80308ca9af..cb87b4cd3e 100644
--- a/xen/arch/x86/dom0_build.c
+++ b/xen/arch/x86/dom0_build.c
@@ -169,7 +169,6 @@ custom_param("dom0_max_vcpus", parse_dom0_max_vcpus);
 static __initdata unsigned int dom0_nr_pxms;
 static __initdata unsigned int dom0_pxms[MAX_NUMNODES] =
     { [0 ... MAX_NUMNODES - 1] = ~0 };
-bool __initdata dom0_affinity_relaxed;
 
 static int __init cf_check parse_dom0_nodes(const char *s)
 {
@@ -207,7 +206,6 @@ static int __init cf_check parse_dom0_nodes(const char *s)
 }
 custom_param("dom0_nodes", parse_dom0_nodes);
 
-cpumask_t __initdata dom0_cpus;
 static nodemask_t __initdata dom0_nodes;
 
 unsigned int __init dom0_max_vcpus(void)
diff --git a/xen/common/domain.c b/xen/common/domain.c
index 5e08889ecc..f6f8c5cf3f 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -66,6 +66,9 @@ DEFINE_RCU_READ_LOCK(domlist_read_lock);
 static struct domain *domain_hash[DOMAIN_HASH_SIZE];
 struct domain *domain_list;
 
+cpumask_t __initdata dom0_cpus;
+bool __initdata dom0_affinity_relaxed;
+
 /*
  * Insert a domain into the domlist/hash.  This allows the domain to be looked
  * up by domid, and therefore to be the subject of hypercalls/etc.
diff --git a/xen/common/sched/core.c b/xen/common/sched/core.c
index 64a27f27d9..4596c20166 100644
--- a/xen/common/sched/core.c
+++ b/xen/common/sched/core.c
@@ -615,12 +615,11 @@ int sched_init_vcpu(struct vcpu *v)
          */
         sched_set_affinity(unit, cpumask_of(processor), &cpumask_all);
     }
-#ifdef CONFIG_X86
     else if ( d->domain_id == 0 )
     {
         /*
          * In absence of dom0_vcpus_pin instead, the hard and soft affinity of
-         * dom0 is controlled by the (x86 only) dom0_nodes parameter. At this
+         * dom0 is controlled by the dom0_nodes parameter. At this
          * point it has been parsed and decoded into the dom0_cpus mask.
          *
          * Note that we always honor what user explicitly requested, for both
@@ -632,7 +631,6 @@ int sched_init_vcpu(struct vcpu *v)
         else
             sched_set_affinity(unit, &cpumask_all, &dom0_cpus);
     }
-#endif
     else
         sched_set_affinity(unit, &cpumask_all, &cpumask_all);
 
-- 
2.43.0


