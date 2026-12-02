Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5015D606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=hW6kZs5G
Received: from list by lists.xenproject.org with outflank-mailman.1509429.1702045 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYeot-0006cF-Dx; Wed, 02 Dec 2026 07:32:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509429.1702045; Wed, 02 Dec 2026 07:32:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYeot-0006c8-BF; Wed, 02 Dec 2026 07:32:03 +0000
Received: by outflank-mailman (input) for mailman id 1509429;
 Wed, 02 Dec 2026 07:32:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYeor-0006c2-Po
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:32:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYeop-00ExsK-Uq
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:32:00 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc96f-8faa-0a2a0a5109dd-0a2a4502c82a-6
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:31:59 +0100
Received: from [52.101.229.126]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc96c-4900-0a2a45020019-3465e57e1222-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:31:59 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS3P286MB2389.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:150::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:31:54 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:31:53 +0000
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
 b=KLZKiT/uQPgLNpJE8hIQCnDNNSvHbAhSk6hy2g0fHEXjnoPpvBMz5XzoQPrj6DFVa9Q7+hdEgMxtMI826F8BC6U5g+CKUfrHttDsOBg6xO4lpdcygJk1bGsExxXXwgNLGJNCHbBzoGqFThmqE2GSTn5QiSvFIH+OU1ROZt15LlDmouMoHmZMxWGOl8XpVTgt6qbz6BBAAHmwxP442CtZPzsbpebh9NwrL6gBL6g4r6OQM5Wz3MnDnaKwIUPloF2e0RFED3rK6soqaeu5M1fxuEOd2e8/7utxmIvNRwZY9qyIE254PNyIBThcbnmcHhiuMM6fvN3Awu0Rk7piRertzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JQZzy6GeQU1q3BkKj1gVvFO2WqYn3qmKkRibH4BKhK4=;
 b=eQYdWttR6q4rBjBWn9AmjLiCX9nTy7WJhlDdnghN90e4LpusKDhPlP5Uak8uGiYWqCTxksl30wGc29pCSBokKx/sppN8Jb2ZwJJqe7epWUsMbKMNUd9OfSP406K3m2LigkD+bGnBkpsvl6cIKP0lvG8SevBILqyfIlSRaTNNYZqyl7LAlQ29GnhuTPlZgTxXAIBA42zdaii3AzMjv/Eew2JpUdGND3C6yl0pBj3snUVkEG3ylOUqZ6N1R1zJbyVAWYrTjDAWe5pojmH/21SLvltLSUtmes3LZHwxcuUI7CUTj2MJ2eHKSFqXg1Xqmy8I7jay92Fm3OFOlDX8Hho4ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JQZzy6GeQU1q3BkKj1gVvFO2WqYn3qmKkRibH4BKhK4=;
 b=hW6kZs5Gw16EOfLqXkdbxGjWzaRo9gILruxFYnx7aCpNSN1q7JyI6x+xM+gtSVgM9KuUZiU1eXodzAFHVHIq+k6bL1n/m2JeWRwCFwqo4BJVvZyzqYVDhtB2V5oVIojgCBuwGV8kRStoOpz7Fo7VuUBUu7a5B3REVwbhqW4fN+g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>
Subject: [PATCH v14 0/4] xen/acpi,device-tree: Introduce generic CPU topology support for ACPI and DT
Date: Wed,  2 Dec 2026 16:31:31 +0900
Message-ID: <20261202073135.160416-1-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0079.jpnprd01.prod.outlook.com
 (2603:1096:405:36c::14) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS3P286MB2389:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a535e90-e7c1-4e4e-46ae-08df5046566e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|366016|1800799024|376014|6133799003|25016099003|261009223027099003|18002099003|29003799003|3023799007|261022075727099003|56012099006|261028144727099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261022113327099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	3NGDA9Mk19Y25pJ+aWrMi8HD4KDcqApEl3VP9VnIE5f1oU+lplWLBav5DiOCpx2wZnVSnF9ymm+9ZpuiSMe7w2GerfGufRo1kZpvJ+u3jYU8aF5l41sWh7eUxM75Y9AdPriTLGP24G748vbInr4d6+IWDkOqekgOp57sNUkqF62PeWcM+FLfiE6/cfHZxYLICMUae0cTLcsbNmcj9z56byWKyjnHeB2g8nfFTOuPfaONkWVYhRroFR6Q8pN9ys4DE6m8/ZDAVycxygPShhPKkNlE5xgBdPYR6AUSsa9ODmmQnB9hHdRHSQWlfVj1aoGAs3rKcNwgzfLHc5wBEjqYNKqvn5ZKDKet6bl5dHBZggQIr+9IjFQPQa7FWFo06YBZeZ67hHOgLHZossONMvJRHYi8As28bJ0TioKjP1a7tXVuTovfZ++A60dxyUnxdxY03+JeT8QV/UFXTNL46s7vphxEEwcYK1EJHgLI0s9gba8JgYq0YLf6hd33VuRij+Rkuqx0uZipEkBRO9OypN/GPqTIWI9CRf772FjkrB01S67dEg5VN6VR2MaZxUHnT+XAPNaeSUidSKfxgVB/DdioQIKO84F1zy95A60L9c+B3ISzue1ebkRscbGCoB5yLFvBidYWUT3N6fjtmNXiSW6328TT7/ffKHyT6IKVWgNphXU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(366016)(1800799024)(376014)(6133799003)(25016099003)(261009223027099003)(18002099003)(29003799003)(3023799007)(261022075727099003)(56012099006)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6Ju3s/AAMzSHl6ADiXQ+PD4eAc+vfjSP0yfnHcLHAxV716+gE6Xb+tkA8FEF?=
 =?us-ascii?Q?g9zgeIeQjkIMYiYR+hP2dJTq17PClU67sH70krcppMjhBmCCCRuI+CEpgaG7?=
 =?us-ascii?Q?KmFsB0jVmxIJJlpwwY1S43kfVZvvgwBGb8qiLfOmDZkSf2TlHnak1mYO1nJb?=
 =?us-ascii?Q?Qt5kZdKV6sAdLTW++V7yofR9iQxdhdMrS+TM53y+Q2wwHNuehmwMzW4NG+ml?=
 =?us-ascii?Q?BqgCs3vEzqcBaDAnb6RYBFxoPXCBNhMSQEjOHq6ijxhqGs9hsnDP4rsLsIEI?=
 =?us-ascii?Q?u8S60M4wJOmpuY8T6OGHTDJ0jaJxyqsX2LC26KWwl8S3Jl77/GozTS3KAdE/?=
 =?us-ascii?Q?QpowrHN9vNREpnCh3B+XpXqj0jw/1/0dVUU4QpSBkbgk5ZsVmSRr6O4RPop/?=
 =?us-ascii?Q?filztg2SHBZI4zB8085HKBzAdu4eUN+uo3X864POlVGcfmCJVnOWj6CduJGJ?=
 =?us-ascii?Q?08gRgO6vamnm4MJ8+T8vrRtWqUAimxGQU2OLHjtMcfDHiRSOh3NYEDUCWa50?=
 =?us-ascii?Q?gJT6/1aFfI7iE5eRI3GKQKQqECeoOeNIfvgCZCc5MseKd4cIfLB/CguCOrt8?=
 =?us-ascii?Q?zscVljYN4Lnx2w+sDhX+XmSjEpFx4CYDY2jn8AbOK7RFicwHeau6h+zEGTJd?=
 =?us-ascii?Q?3rMxRypTs6IoLR/UJvM5OZLiJT2DTMlgqRlu4tZGK57JNQwLb8u0EwcAbo2t?=
 =?us-ascii?Q?kBvaOHDa7hbxEBiv55jB5xyjYTUN8F2Z1TU787tIsnCUYRDeYhYq3S/ClH69?=
 =?us-ascii?Q?a3uNos6J3401DXpK5hzS7tXYSoSU7LGO3SaVzehgixFqNPVgSJnbYJ410G0x?=
 =?us-ascii?Q?BIZdKyTJMDqsU8bdHmH58048eC4BwMqwDdceDVgVfB47HIpowmkP8gdLqeGI?=
 =?us-ascii?Q?jWVJFUhAzgvOXEuB17iGtsbWUttwxprczt3jmNQQ9J33rOEL9UqQiCQs/Qot?=
 =?us-ascii?Q?6+AtDc8uAbOOr9PUF5Homy5pwo8mcxP16oqNs+lr5WCe+HgK4jFJebRiM4UO?=
 =?us-ascii?Q?CN936dl6cmkFEhe+1O9lxd+BVm3dUzeTRpMf2ArkqdYukf9aah7n1gimS5ia?=
 =?us-ascii?Q?ewg2X2W7rpMo+HucZ+cLM71CO9EKO2CNIIaxJTMb8NmD8X11p6OZhSc8WobD?=
 =?us-ascii?Q?1QeuNybd7vfCABwPOpxoHBZ//HI4h6BaUgLsBG0SHDriUlTsjfXhRj+2cMg3?=
 =?us-ascii?Q?9z3w1XicA1Dw9++RWaRIZg7jEk/lT7mYCKA8LeTGRKzXdsxNKsyGIH18r1bb?=
 =?us-ascii?Q?QUpAJ32ageCO0gmZWaT7ST6VJIZoxDm3fCsMQN6DfwXhif0GY9uoTnTRxKZ4?=
 =?us-ascii?Q?Ywzy9Sew505QRgaF5WDhqT1PgDCLbiyVRttyJYTouwNhan3jSgXP0KwWbjCp?=
 =?us-ascii?Q?b7rR+jVn2QeLIiwDG6kfDrtxUTaqjLetv16bA2N4FZr1YfacEpNEbAO7eekl?=
 =?us-ascii?Q?bJWg8d8HiSCj8dkEp/JP8R692awn66HCMB9I+1UrkFUbnYWVE5z4hBmVB4S8?=
 =?us-ascii?Q?E/WOqaXBvkrWpd+x7UktEFPYhdmZ1ZPfy8BKsfaR7KCWuVxKaGinzenWFv/z?=
 =?us-ascii?Q?IyyvnmfUTzwKzzgq6fwSdgUvQiKMlASLiIZw/yVb74iZpzQL844gt5o/VbO/?=
 =?us-ascii?Q?48pOJ4BwG/LT4cyANcd10misapduHELghZ6kpP0Blbn/khzU721izK1Wkwp2?=
 =?us-ascii?Q?y/m+Q/w9yU3SzIUPpMhSLBqDHqCsEhPPFfE+XqcEiGt5Pqi1w4ike0YW80MB?=
 =?us-ascii?Q?C2V9uGEXgL8uz04zMjp4bKQtNIBR8P4ZxY+VGrZm9VrPLN7RzgZZF9LleDBi?=
X-MS-Exchange-AntiSpam-MessageData-1: EvTQuzdkmeeG8Q==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a535e90-e7c1-4e4e-46ae-08df5046566e
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:31:53.8705
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4gmSgwwBztHUL4stibUUO5a3DUBoCpizUM6hCF2eNdgXvhL/bDmk3dQqEYPgjJGVghGVUN0Wp1iW7zwhTVEX7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3P286MB2389
X-purgate-ID: tlsNG-720697/1796196719-F379D6C6-357C81D3/0/0
X-purgate-type: clean
X-purgate-size: 15751
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This is v14 of the ARM64 CPU topology discovery patch series.

Changes in v14:
 - Verify that topology information is present for all possible CPUs
   after parsing the Device Tree CPU topology.
 - Remove the redundant NULL check from free_topology_table().
 - Remove the stale comment stating that Xen on Arm does not support
   multithreading.
 - Use ACPI_SIG_PPTT instead of "PPTT", and submit the PPTT patch
   as a standalone patch since the issue is independent of the CPU
   topology series.
 - Include only the necessary headers.
 - Adjust code to follow the Xen coding style.

Changes in v13:
 - Do not pass ACPI PPTT to Dom0, as PPTT does not represent the
   topology of Dom0 vCPUs.
 - Make the fix for offline CPUs remaining in CPU sibling maps
   a separete commit f1b08cc03ace ("xen/arm: Fix sibling mask
   setup to only include online CPUs").
 - Rename drivers/acpi/topology.c to drivers/acpi/cpu-topology.c.
 - Exit the loop immediately when memory allocation fails.
 - Avoid printing redundant error messages on -ENOMEM.
 - Do not log error messages on -ENOENT or -ENOTSUPP.
 - Add appropriate XENLOG levels to printk() calls that lacked them.
 - Replace dt_node_name() with dt_node_full_name() in error logs to
   provide more detailed information.
 - Adjust code to follow the Xen coding style.
 - Minor fixes to comments.

Changes in v12:
 - Error reporting for memory allocation failures in init_cpu_topology()
   into a single error path.
 - Emit an error message from init_cpu_topology() when
   dt_init_cpu_topology() or acpi_init_cpu_topology() returns an error,
   explicitly indicating that CPU topology initialization has failed.
 - Drop the Reviewed-by tag from patch 0001 due to changes in
   common/cpu-topology.c.
 - In dt_smp_init_cpus(), add a comment explaining that the boot core
   remains valid even if arch_cpu_init() fails.
 - dt_init_cpu_topology() returns -EINVAL if a leaf node lacks the cpu
   phandle property or if the target node is not a valid CPU node.
 - dt_init_cpu_topology() continues parsing subsequent threads instead
   of returning early when a referenced CPU is not tracked by Xen.
 - Update the log message when skipping an unmapped CPU to reflect
   that secondary CPUs have not yet been brought up at this stage.
 - Remove trailing periods from log messages.
 - Drop the Reviewed-by tag from patch 0001 due to changes in
   common/cpu-topology.c.

Changes in v11:
 - When parsing the Device Tree, ignore CPU nodes if the corresponding
   physical CPU failed to boot, rather than treating it as an error.
 - Drop the dependency on UNSUPPORTED for CPU topology support.
 - Print an error message if memory allocation fails in init_cpu_topology().
 - Fix a compilation error involving cpumask_set_cpu().
 - Call map_cpu_to_dt_node() to record the CPU ID to DT node mapping only
   when arch_cpu_init() succeeds, or if the CPU is the boot CPU (treated
   as successful since the boot CPU is already up and running).
 - Use XENLOG_ERR as the log level for error messages emitted when DT CPU
   topology parsing fails.
 - Add ASSERT(cpu_topology) to acpi_init_cpu_topology() for consistency.
 - Code cleanups:
   * Use dt_node_name_is_equal() instead of dt_node_cmp().
   * Drop redundant "ERROR:" and "WARNING:" prefixes from log messages.
   * Move header file includes into #ifdef / #else blocks where they are
     actually needed.
   * Adjust spacing to comply with the Xen coding style.

Changes in v10:
 - Postpone the invocation of init_cpu_topology() until after nr_cpu_ids
   is finalized.
 - Improve the Device Tree cpu-map node parsing logic:
   * Rename functions and variables to accurately reflect the DT nodes
     being processed.
   * Simplify the parsing algorithm by eliminating recursive calls and
     avoiding passing INVALID_TOPO_ID as an argument.
 - Unify all license headers to GPL-2.0-only.
 - Return an error instead of triggering an ASSERT() when duplicate CPU
   definitions are detected.
 - Replace BUG_ON() with ASSERT() for condition checks in
   dt_init_cpu_topology().
 - Update commit messages to remove details that no longer match the
   current implementation.

Changes in v9:
 - Add bounds checking for the number of private resources in the PPTT
   processor table.
 - Verify the validity of entries when indexing into the map_cpu_acpiid table.
 - Coding style adjustments (following Xen standards):
   * Place logical operators ('||', '&&') at the end of lines when splitting
     multi-line conditions.
   * Place arithmetic operators ('+', '-') at the end of lines when wrapping
     long assignment statements.
   * Enclose bitwise operations in parentheses within conditional expressions
     that combine logical operators.
   * Combine variable declaration and initialization where applicable.

Changes in v8:
- PPTT Table Validation & Hardening:
  * Relaxed processor node length check to allow
    proc->header.length >= table_size.
  * Treated root nodes (nodes with parent == 0) as equivalent to
    ACPI_PPTT_PHYSICAL_PACKAGE nodes.

- Build & Kconfig Adjustments:
  * Removed leftovers of ACPI_CPU_TOPOLOGY definition from
    xen/drivers/acpi/Kconfig.

- Code Cleanups & Style Conformance:
  * Moved INVALID_ACPIID definition to xen/acpi.h to make it available
    cross-architecture.
  * Removed ARM-specific references from comments in
    architecture-agnostic code.
  * Added explicit parentheses around bitwise operations in logical
    expressions.
  * Placed binary logical operators (||, &&) at the end of lines when
    splitting conditional statements.
  * Combined variable declarations and initializations where appropriate.
  * Removed trailing full stops ('.') from printk log messages.
  * Fixed printk format specifier mix-up.
  * Explicitly included <xen/cpu-topology.h> in xen/common/cpu.c.

Changes in v7:
- PPTT Table Validation & Hardening:
  * find_pptt_node(): Added leaf node verification (ACPI 6.3+).
  * acpi_init_cpu_topology(): Added bounds checks to ensure proc->parent
    validly references memory strictly inside the PPTT table bounds.
  * Factored out shared table checking helper functions used by both
    find_pptt_node() and acpi_init_cpu_topology().
  * Added subtable alignment checks and strengthened processor structure
    size validation.

- Graceful Fallback & Allocation:
  * Treated missing topology definitions as benign conditions.
  * Used xvzalloc_array() for temporary memory allocations during
    initialization.

- Build & Kconfig Adjustments:
  * Updated Kconfig to use "depends on UNSUPPORTED" instead of "if UNSUPPORTED".

- Code Cleanups & Style Conformance:
  * Used designated initializers for structure data initializations.
  * Consolidated topology helpers with IS_ENABLED().
  * Removed redundant error checks and reduced unnecessary pointer casts.
  * Switched type-based sizeof(type) to variable-based sizeof(*var).
  * Added leading spaces before labels ( out:)

Changes in v6:
 - Renamed the series subject from "xen/arm: Device Tree based CPU topology
   support" to reflect the inclusion of generic ACPI PPTT topology parsing.

 - Infrastructure & Kconfig:
   * Updated Kconfig to make both DT_CPU_TOPOLOGY and ACPI_CPU_TOPOLOGY
     select GENERIC_CPU_TOPOLOGY.
   * Ensured that if topology parsing from either DT or ACPI PPTT fails, the
     CPU topology table is freed to fall back to the non-topology behavior.
   * Moved the `cpu_topology` definition to `cpu.c` so that variables and
     functions in `cpu-topology.c` can be completely freed after Xen init.

 - Topology Logic (DT / ACPI):
   * Set the cluster ID to 0 when the cluster definition is missing from the
     Device Tree `cpu-map` node.
   * Handled cases where cluster info is missing upon reaching a physical
     package in the PPTT parser by assuming one cluster per socket.
   * Split out the import of ACPI PPTT definitions from the Linux kernel
     (including unused definitions) into a separate standalone patch.

 - Robustness & Safety:
   * Avoided assuming `np` becomes NULL after exiting `dt_for_each_child_node()`;
     explicitly return NULL instead.
   * Added bounds-checking `ASSERT`s for values returned by `cpumask_first()`.
   * Added explicit braces `{}` to nested `if` statements to clarify `else`
     scoping and maintain style symmetry.
   * Enforced an upper limit on the PPTT parsing loop iterations to prevent
     infinite loops on corrupted tables.
   * Treat the absence of a physical package node definition in PPTT as a
     parsing error.

 - Optimization & Efficiency:
   * Optimized `setup_siblings_masks()` to eliminate redundant loop iterations.
   * Dynamically allocate the temporary data storage used during ACPI PPTT
     parsing.

 - Code Cleanup & Refactoring:
   * Replaced the `invalid_topo_id` constant with the `INVALID_TOPO_ID` macro.
   * Initialized all members of the `cpu_map` array with `INVALID_TOPO_ID`.
   * Added a blank line between `<xen/...>` and `<asm/...>` header groups.
   * Reordered `#ifdef` blocks to prioritize generic logic over architecture-
     specific ones.
   * Corrected code indentation.
   * Applied the `static` specifier to file-local data structures and functions.
   * Minimized the use of fixed-width `uint32_t` types, restricting its use only
     where strictly required by the 32-bit ACPI ID specification.
   * Declared `map_cpu_acpiid[]` as static and introduced the helper function
     `acpi_map_cpu_acpiid()` for managed access.
   * Renamed local variables to more intuitive names.
   * Simplified the implementation of `get_logical_id()`.
   * Refactored PPTT parsing to reduce type casting by using `container_of()`
     and switching from `char *` to `void *` pointers.
   * Removed redundant error checks.
   * Cleaned up unused variables and eliminated debug print statements.

Changes in v5:
 - Extracted CPU topology information from the ACPI PPTT.
 - Corrected the erroneous use of CONFIG_CPU_TOPOLOGY to
   CONFIG_GENERIC_CPU_TOPOLOGY.

Changes in v4:
 - Only display the CPU topology configuration prompt in common/Kconfig
   if the architecture defines HAS_GENERIC_CPU_TOPOLOGY.
 - Move the definition of the global 'cpu_topology' pointer to
   common/cpu-topology.c.
 - Update the Makefile to explicitly build objects as .init.o when all
   functions and data within a file are annotated with __init/__initdata,
   ensuring their memory is reclaimed after system initialization.
 - Add an error log in the CPU-to-node mapping function for out-of-bounds
   cases.
 - Use ARRAY_SIZE() instead of raw macros when guarding array accesses.
 - Rename variables and functions to avoid ambiguous or misleading terms:
   - Avoid 'cpuid' to prevent confusion with x86 CPUID features/instructions.
   - Avoid 'node' where it could be confused with a NUMA node, explicitly
     renaming them to clarify they refer to a Device Tree node.
 - Move local variable declarations into the narrowest possible scope.
 - Replace the unsupported "%pOF" printk format specifier with "%s" and
   explicit node name retrieval.
 - Remove #include <dt-cpu-topology.h> from cpu-topology.h, and ensure
   the header directly includes only what its definitions require.
 - Remove #include <xen/device_tree.h> from dt-cpu-topology.h, replacing
   it with a forward declaration of 'struct dt_device_node'.
 - Use 'const' qualifiers for pointer declarations where the pointed-to
   structure is not modified.
 - Explicitly #include <asm/processor.h> in cpu-topology.h to guarantee
   that arch-specific definitions of cpu_to_core() and cpu_to_socket()
   take precedence over the generic fallbacks.
 - Introduce inline initialization functions for cpu_sibling_mask and
   cpu_core_mask in cpu-topology.h, providing separate variants for both
   when CONFIG_GENERIC_CPU_TOPOLOGY is enabled and disabled.

Changes in v3:
 - Use (nr_cpu_ids - 1) as the maximum CPU ID here. The fix for the sparse
   map mismatch issue on ARM Xen has been split out into a separate patch.
 - Switch topology sibling masks to cpumask_var_t for dynamic allocation.
 - Allow the system to keep running with a degraded fallback even if
   the topology table allocation fails.
 - Remove the temporary definitions of cpu_to_core() and cpu_to_socket()
   from RISC-V and PPC processor.h.
 - Minimize the use of #ifdef blocks, leveraging compiler Dead Code
   Elimination (DCE) where possible.
 - Clean up the code to follow the Xen coding style. Please let me know
   if I missed any style nits!
 - Verify successful builds across x86, RISC-V, and PPC environments.

Changes in v2:
 - Generate topology information even when ACPI is enabled. Note that
   this is a temporary implementation and doesn't yet parse the PPTT
   (Processor Properties Topology Table).
 - Added support for cpu-map node in Device Tree that doesn't contain
   explicit cluster node definitions.

Changes in v1 from the previous series "Introduce Device Tree based NUMA
support for ARM Xen":

1. Optimized Memory Allocation:
   The series now allocates only the minimum required memory area to manage
   the essential data for the CPUs.

2. Flexible Device Tree Parsing:
   The parsing logic no longer depends on the definition order of the 'cpu'
   nodes and 'cpu-map' nodes in the Device Tree. They can now be read
   correctly even if their orders do not match.

3. CPU Hotplug Readiness:
   To support future CPU hotplug, the system assumes that inactive CPUs are
   also described in the Device Tree. Xen will pre-load and generate the
   topology information for these inactive CPUs during the boot phase so
   it stays available in memory.

Thank you,
Hirokazu Takahashi

Hirokazu Takahashi (5):
  xen/device-tree: Add Device Tree based CPU topology support
  xen/sched: Link CPU topology to scheduler
  xen/sched: Make cpu_nr_siblings() architecture-specific
  xen/acpi: Parse PPTT to initialize CPU topology
  xen/acpi: Do not pass ACPI PPTT to Dom0

 xen/arch/arm/Kconfig                   |   1 +
 xen/arch/arm/acpi/boot.c               |   2 +
 xen/arch/arm/acpi/domain_build.c       |  31 ++
 xen/arch/arm/include/asm/processor.h   |   4 -
 xen/arch/arm/setup.c                   |   3 +
 xen/arch/arm/smpboot.c                 |  49 ++-
 xen/arch/ppc/include/asm/processor.h   |   4 -
 xen/arch/riscv/include/asm/processor.h |   4 -
 xen/arch/x86/include/asm/acpi.h        |   2 -
 xen/arch/x86/include/asm/processor.h   |   1 +
 xen/common/Kconfig                     |  22 ++
 xen/common/Makefile                    |   1 +
 xen/common/cpu-topology.c              |  78 +++++
 xen/common/cpu.c                       |   5 +
 xen/common/device-tree/Makefile        |   1 +
 xen/common/device-tree/cpu-topology.c  | 451 +++++++++++++++++++++++++
 xen/common/sched/credit2.c             |  21 +-
 xen/common/sysctl.c                    |   1 +
 xen/drivers/acpi/Makefile              |   1 +
 xen/drivers/acpi/cpu-topology.c        | 343 +++++++++++++++++++
 xen/include/xen/acpi.h                 |  17 +
 xen/include/xen/cpu-topology.h         |  59 ++++
 xen/include/xen/dt-cpu-topology.h      |  35 ++
 23 files changed, 1091 insertions(+), 45 deletions(-)
 create mode 100644 xen/common/cpu-topology.c
 create mode 100644 xen/common/device-tree/cpu-topology.c
 create mode 100644 xen/drivers/acpi/cpu-topology.c
 create mode 100644 xen/include/xen/cpu-topology.h
 create mode 100644 xen/include/xen/dt-cpu-topology.h

-- 
2.43.0


