Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEB2606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=OCGHzZuL
Received: from list by lists.xenproject.org with outflank-mailman.1507330.1700332 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvL9-0000Ub-3G; Mon, 30 Nov 2026 06:58:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507330.1700332; Mon, 30 Nov 2026 06:58:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvL9-0000UU-0a; Mon, 30 Nov 2026 06:58:19 +0000
Received: by outflank-mailman (input) for mailman id 1507330;
 Mon, 30 Nov 2026 06:58:18 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xXvL6-0000UO-Js
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 06:58:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXvL5-009EiV-8Q
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 07:58:15 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1e83-e002-0a2a0a5209dd-0a2a4504e3f6-6
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:58:13 +0100
Received: from [52.101.125.92]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1e82-b57f-0a2a45040019-34657d5c2490-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:58:13 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1730.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:187::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:58:07 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:58:07 +0000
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
 b=SguiPpVHjOabROPwHIPx6cHoQBnUKfttD74ktUwLh4Qa9K8kUQRvYMQlzV4g5O4BLoaqS98q0sXkC4asNWBD2KOGoD3j3d32Ugfrissj2FiBle1cmW4lEwl8IETlEDgp+Sh4EOg1GSCMh/RqwhvOclxeQcMtw0xHZZsmlin3WJY900cpQ+7r0wnnVBi6z3Sno9ocxzpI0wzrqG2Je1D1AGqLYOWj5ls87PNP0qFGBgcjPSS97j/x+i6lElKmIMBykzz6t3yYFW20GqGodKMtc2x5OglDPnXdBRjCwjfEuljHzal1j9v9NgFcdQbLR5HMYQEnAZY6/pdjZDvasJdcug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q7TZTEgp24SKv4TWYfRv6xjaabGDnY4G7gYiKO9Dn9U=;
 b=ihhopayPulopdlfHzEFiu5xR5B06ALoqlsmbNNSI0alJJQ4hNxooVELYdwXpTs8qayGHHSodm1RRgxXxIFvXRs3Lvlwyzr011a2ayLmXgFK+mNb9zpqQp95TKtAc/odEHKia1NhLBg4S68YNTvNFPwoqgcl5Z8wINExCpsqgF7COQaQn+GCQ0x9kBtJqvFSyMnk2ey40z6QIQgVuXVf1mGSbxluMjekbxosWv1BEBAUr3MC559sAmcHVgsBb0LWLSBD7lizIZyYvTZQJ4O/uI85eGW8Nf6RwZ32wpHCUOGjHcCIAZ6dHTok8GiqeCrhDtc4pk4ShEiSGr/HxR0bJhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q7TZTEgp24SKv4TWYfRv6xjaabGDnY4G7gYiKO9Dn9U=;
 b=OCGHzZuLcYRaBX8q4enomk8zIubakFiYPh1LLVp4cwS/0LREU1VXBEQX23IBIHp3yLoZ3+0rqORdVmZmC3pWhAUEFupbfKRoN/flxUDeEc/YhAfawmVhBMS3HqyDJ9Kz7Qrv779+7pa7XMXile2YPFaQzPwnPXtvh8xsjmeneN0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>
Subject: [PATCH v13 0/5] xen/acpi,device-tree: Introduce generic CPU topology support for ACPI and DT
Date: Mon, 30 Nov 2026 15:57:16 +0900
Message-ID: <20261130065721.95202-1-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0223.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c5::11) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1730:EE_
X-MS-Office365-Filtering-Correlation-Id: 88717321-933c-44bd-73d0-08df4eaf49d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|366016|23010399003|6133799003|25016099003|261009223027099003|18002099003|29003799003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	w4MH9g+yHa7ib+xHdCVfY/WGM9PPMqzk3XCDIehGunaYT592fDMnNz9fQ4iOg07WeKjRR0G38KAauvDPmJIxwdo8cETji+XeOyobHPbaPowGWzoTAF5tw/HSWi26rTRKVRL9ZEUodxZRbWLQzwej9ZsLpwmZyGZv4hpZbYDvr+vf6cypgVR0cmz9OeM3kxxUugHw0JEiZTfiKXx97FeP2L4wcD4Dfav8MFa0ePVKgmUvn+rhCtc6SD4OnMaH8SeuQqEZViluoMjyM/ZqQII1YXCZJ/3umWbBZTz/ZPr+rwcztmKBJFmvkn/O9R05eb20NuiHzlNDCx7vvAJr9xTaRHm5FS1oE3MfqRt1gwWJpOAoQzVR2JGoLxbVixbPgAICzUSgdt+0+XrFhzR2gKYmptc4rxJUq/+LdzkB8wyg35rKe7RB+FYT8XbCALljL4jiriGBpBzZtKVx/YyWp9UCRoyzPr9J8lDYxg0ZQW/O5RuA2eINR3SonEmxuDYHg6kzNxINw/AsIG0IbtYzw9Vh2KJtMpeLfKqVdiypef18EKpOj+ciKTYOs6zGxY0qfAMbQa6wYzjOlXSd9lYgQrFzalY3ZSteIc82YB3JGlRoK1Y7h8/Aq0l3oS7HbJr4YGh5Q4BWCt3hvI4DX+mjTwLi5A2JvoXY8wFOh0uxP0uRa6M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(6133799003)(25016099003)(261009223027099003)(18002099003)(29003799003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Yk6rb7Oii8gj2mnHsbZ4wFKVPwGTPrEUI8oBBgtQ07jfj6aJYclhHoVgBKgA?=
 =?us-ascii?Q?Am9QYHH42q7wewxnnv/zllKvKceXwvQBBkwC+qNydlZh6iupS3XcSRKzJoU7?=
 =?us-ascii?Q?a3IARdqyEQKc5AB2pWp9obJ/7kRo/POgwHxo/kkAaPRa87NxTjbJ04RRoDgr?=
 =?us-ascii?Q?zQGqa9P2hWeMfsMe5rWf7v3IBU8nRe6dBMUPv/SM8j53NBd4te7HfF14NK3v?=
 =?us-ascii?Q?YagFiXORcJeQF7sjOazV8/avnI2PDJjKiNpEW8fxrcGqw1FCUVupCeHuX3Ba?=
 =?us-ascii?Q?IhP8ShvAc1SDtQ8ikO7VDp9BWYf39zghm2cmmyV7fvOeIt3vMUxFlUr8MGbv?=
 =?us-ascii?Q?Dmake0Q60qhgYnvs62nOmzhUwMJlt++KuJa/l7SZB8JO3bUKsatwQQBbfwOr?=
 =?us-ascii?Q?v7YGxeSh+ltm8xN/BB3K4VfpKfc03VN+tE4TgHAd5ag3C4PkVMnlrLZt2BVk?=
 =?us-ascii?Q?ot2NlqQtX/pFwL0qJCu2vPbpPi6Uq2oSTFWjmV8CcH+zgaRF3sQoh7RwTvVI?=
 =?us-ascii?Q?KmG9Ycc1Op8fuTqs5bTj3fStfHt72qE+f8MSzH5QP6NAsW/QUgFhSwyp4LhB?=
 =?us-ascii?Q?50R6bgBzj2CQcfjOgBpfKyf1GKif7F0sG4vioHIaYyiPclFBU6Mg1rOlHaZ3?=
 =?us-ascii?Q?pP/i8lxtY2YpdLz5Dp0ZTLSKDGWwWJkVqyshHhPGDs9svSGO2Dst/4bBAScw?=
 =?us-ascii?Q?03xKO3WKOGEjQ6CIuPprkNXt3H4TtsdCbfv9HrcTxhC3LrDYT5r/hh3+qp0E?=
 =?us-ascii?Q?6cpuFouXDuY1rnhPWheM7VH8yGWnLg2JZvI4YmV/86f2kszuTaDyJiREoyUk?=
 =?us-ascii?Q?Y54uZHr9BTnz9dIAqgjfZXoBPWz3ZpTGVpYb5mrCjnxU+U+PsK8yQzVHP+Bc?=
 =?us-ascii?Q?xikqJC4TvOLBYlpStJRf9v25UlzDcxgSf020SmbJ1fcPe023XsS+q3LNlAcZ?=
 =?us-ascii?Q?8MV7k875CistIXvlLbX4mWVdPNYhAl2fQ1km2UlTDpC1/8k9dy2eCXMYHzSQ?=
 =?us-ascii?Q?esmhbMegQSsON1Q0MPcsBuuCNYThwBH2zPMOwX8VhWOVH0cqdBy+bRaD9CNJ?=
 =?us-ascii?Q?giEWViLJqZPx0awmzATBHO2vEKBXcowqt98N/dQM9s7xN+l/Ce5QCrgScpRc?=
 =?us-ascii?Q?/e3UNWsegJFXhv6yL8k5qx2A4qzbwdQ6/pSl1oZJbqP8J7mPo3fxk0+ajCsC?=
 =?us-ascii?Q?oeYW5NRvU0MDMX1QhMfWAuz6z8lreWkjV9QlW85E4fzcnugoHraRdDJJJC+T?=
 =?us-ascii?Q?Pq70EaIsdG32AKkOa4iL06iVTXwBCQW7Y3OdTlC6FmSUcp/HlwgjeWkh8Vzv?=
 =?us-ascii?Q?COKM0UQudXOzmjyYaVr2c6Qs6MRYmgX0a8jdARdwJ6jWMwUBRLO1IpVJNr0d?=
 =?us-ascii?Q?nNMq3NgCkx37kNqxTuCihueJtU9dqtr/ys06DKWsVCIjdLq6Nzd8zWF5cPRd?=
 =?us-ascii?Q?qFG+9wkGMrFPlRYHDBpy/ExITC2eS6KsZdmRqr8o+vOjEF7H/7HJEDKC2raJ?=
 =?us-ascii?Q?2hhwqhmpTJNHigiTBUPspBr3/ZwKaTqPnS9x2kbkxcz9Z1dKDU/qFqVgDTGc?=
 =?us-ascii?Q?DrF5jnSRqVrXT6K/ABLDf+y1aYiIRflpF+FmNM6T2kH5615dEnzJsSNyCQkO?=
 =?us-ascii?Q?wSKKfq5XKBrdBUZ2lebjoRCPIwtFkZhiY2nl00W6AwqbykNhJJbGgHZpKnB1?=
 =?us-ascii?Q?vA4AU9d29f7CFEaQeUwVU3QYVHjTw3os/sM21OqzZcGwO1S0BjabU1lF69cf?=
 =?us-ascii?Q?dGDC1FqLSE27JRKzf1IL2DoeLFl5YkYNns+0TEIAH74f7VtW8T+18xP9OX7R?=
X-MS-Exchange-AntiSpam-MessageData-1: gTSxSBhNkAqXmg==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 88717321-933c-44bd-73d0-08df4eaf49d6
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:58:07.6143
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G1QzROn+aLCTZ5uMobvOvbWqLHn4yYbf5l2Mh9BOcvz0rcYf3u5qL6ZP9rdqhyLj08IpZkG29CxCnyj+D6cuSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1730
X-purgate-ID: tlsNG-ebf023/1796021893-C1CD7B50-A1482C4D/0/0
X-purgate-type: clean
X-purgate-size: 15224
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This is v13 of the ARM64 CPU topology discovery patch series.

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
  xen/device-tree: Parse 'cpu-map' node for CPU topology exploration
  xen/sched: Link CPU topology to scheduler
  xen/sched: Make cpu_nr_siblings() architecture-specific
  xen/acpi: Parse PPTT to initialize CPU topology
  xen/acpi: Do not pass ACPI PPTT to Dom0

 xen/arch/arm/Kconfig                   |   1 +
 xen/arch/arm/acpi/boot.c               |   2 +
 xen/arch/arm/acpi/domain_build.c       |  31 ++
 xen/arch/arm/include/asm/processor.h   |   4 -
 xen/arch/arm/setup.c                   |   3 +
 xen/arch/arm/smpboot.c                 |  44 ++-
 xen/arch/ppc/include/asm/processor.h   |   4 -
 xen/arch/riscv/include/asm/processor.h |   4 -
 xen/arch/x86/include/asm/acpi.h        |   2 -
 xen/arch/x86/include/asm/processor.h   |   1 +
 xen/common/Kconfig                     |  22 ++
 xen/common/Makefile                    |   1 +
 xen/common/cpu-topology.c              |  81 +++++
 xen/common/cpu.c                       |   5 +
 xen/common/device-tree/Makefile        |   1 +
 xen/common/device-tree/cpu-topology.c  | 427 +++++++++++++++++++++++++
 xen/common/sched/credit2.c             |  21 +-
 xen/common/sysctl.c                    |   1 +
 xen/drivers/acpi/Makefile              |   1 +
 xen/drivers/acpi/cpu-topology.c        | 343 ++++++++++++++++++++
 xen/include/xen/acpi.h                 |  17 +
 xen/include/xen/cpu-topology.h         |  59 ++++
 xen/include/xen/dt-cpu-topology.h      |  35 ++
 23 files changed, 1070 insertions(+), 40 deletions(-)
 create mode 100644 xen/common/cpu-topology.c
 create mode 100644 xen/common/device-tree/cpu-topology.c
 create mode 100644 xen/drivers/acpi/cpu-topology.c
 create mode 100644 xen/include/xen/cpu-topology.h
 create mode 100644 xen/include/xen/dt-cpu-topology.h

-- 
2.43.0


