Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77CF606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=DwMNrl4s
Received: from list by lists.xenproject.org with outflank-mailman.1543845.1719128 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSR-0007kG-KW; Mon, 21 Dec 2026 11:21:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543845.1719128; Mon, 21 Dec 2026 11:21:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSR-0007k9-Hs; Mon, 21 Dec 2026 11:21:35 +0000
Received: by outflank-mailman (input) for mailman id 1543845;
 Mon, 21 Dec 2026 11:21:34 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSP-0007k1-1w
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSM-00GcYi-9L
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:30 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290ba6-e002-0a2a0a5209dd-0a2a4504ced2-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:29 +0100
Received: from [52.101.125.101]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bb7-b57f-0a2a45040019-34657d6511f3-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:29 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:23 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:22 +0000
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
 b=d3rF66RG7CwBbzuEkWTAuZuxnItsv4w5pZFGT/GfbN69aHAvbcD/a4Yj64HK40UK+Xaywm1wcyQ3e8s8hVk9AHeNoWBCb5nC5Ga9u7K0hZf7fj4WNsfD31nPYeUatGiF5XGsBkuv9wdxrLrGR0l+awvsMfeBC8xkt6CchrtHxHVS2r6RVf1ChHtadjIYx3ZjPK+zJdSIRVVoqTIFH6LigwbFQkGuMtlA85JXYCKGx5yomkT8pmkIJB2CPUudtLjxJpGJjKmVG9fOoftle3pmJ5dJBmjI6nFptp4cmxp9y/xKI6GLtX5R6PTat8MAo7DWIyDrWQL4xMMzDsn68wXupg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C4RTDGJYf1yNLSy7tW8Y5JO2AZ5u4gXNdsP5Id66uOw=;
 b=T9n2oIiBGwrZZ9h94+ZRu2zqL90cs9QpYr1DU3/CbAa5dYvg9sM4fO/Nr+SOUy+v8ZzZzDrEOe8a2ZqEQrygofyjbvz8op7kZ1NOTH4OsvZG8TvJLEnOgCpLp6EU85ZMhs+2Cv/S1vl074W43VXoi7XTMkwrdsC2A3JyEBiEE1GtwuK5uzBD33CnAsFDjM2Ma4GRniAwIySkldLXfyFFP0bY9/QKvSw/3Qlxx4j/udt2+atQloesqg63yzTAt/TmH4wcvq6VSp7+w8XhORk0dHj6Hd8nypDl9FCSZq0b/NcV4zbbeQfHu9v8DS/qaeq5q0kwSYWvbYqtg26MnSv40w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C4RTDGJYf1yNLSy7tW8Y5JO2AZ5u4gXNdsP5Id66uOw=;
 b=DwMNrl4sVRWBpYj8xkvdtfYpIltAuV3ydH55einhMMV+Q+Y+45AqXESUJlFe2vAC/OWenPcPepvtoGRb7BmcSUfWj3aO6KRE2LcYXphR9DbSKpnvl0sOOU+a+2n1sgFrOOH5hZ6l/Ehx7hYCxRyQK9NcO846lB15jGuoHfw/KRQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>
Subject: [PATCH v4 00/30] NUMA support for ARM64 Xen
Date: Mon, 21 Dec 2026 20:20:36 +0900
Message-ID: <20261221112107.338468-1-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0205.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::9) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: 833602de-aa44-4163-9faa-08df5f548b35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261026140227099003|261102130727099003|261026121527099003|261102123227099003|5023799004|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info:
	j/CiL2x18X+LF6tcrfy44mDgeHxe3KoTjDwKpMZ+o+kz7JrFltI58+WOgbAFaZN33AJOk0nA6h/UIzZwRBhvdbOLCViegmc3/sPlZv9/sXp1uf+LPSo/pF73vsnqHyvio2JYLmGSxLi70ym+PdOZHpniFMsqwh7Pw55JsIhhjQMKsk8/5p+St6BxDcnZfFQqQLA02xqOpbF/A/HtETW4D1e9FgnJkJ8PZKYjvNQvLr17cOTmvE35l2YcYG17vPPx47VaedqI5Cfo6U/uIZBf9/4EzhqTy5c7d1/TsEGePftkHrrNkK3A6ORocAjhWN6TnPkOG9NjaROp08QxeJGXSZrpkCjRpwGukFI7YjOsZLOKmwDxK5Ug2W4AdSuWZNpVlG2pXPHiykh5FNbMtD3/AetF/6wChxR1NfxcG8W6n3kN8dSPDUUSEnPk9Fb1Zp+C0oyyoUsdnznNLXn11TDTM47xpKo4Kj8O8RVQYYZUBxvXe7sZn0KrvVsT2XFF+yR5nWnUnkkfp8fA/fszeO6mFgwkUrSc3tfKNDJv1MorqiHIamelVyFjb2vHBZtxqUJAMmPb+bDM6lxdVqXlR8CEfddb/JGh7U0R380BAgNRDwFdG0zcsC+6BtAbnm0xXQjkcYjlZQ4Vdkpk1dfNo/4GQdvpo1Xh0tFPu6oh9nR2izo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261026140227099003)(261102130727099003)(261026121527099003)(261102123227099003)(5023799004)(56012099006)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LG1QO4YiO6WenxGe98yrg87IQSFupO1d3ZVy9CAzDCZU1VoDD7zxOdwR7Vxm?=
 =?us-ascii?Q?srVAsTOZcAjOWnjOCEIlg44KT+OtlH1rxRmnGhq7I8YCeEZZxvyyMq0+XhFu?=
 =?us-ascii?Q?9wpU2hxG8YzjBTDF8Kzd6vdjf3IBNxAYUN6mDAQCy/VgCQc+SFazf1ajG5PW?=
 =?us-ascii?Q?B09LI7Hk482BZf/mg3piJraXo8jghEoOJDpqBYYe8mphAxR1iiQ0S/tL4UmF?=
 =?us-ascii?Q?tmclU0zZ8C/eHQKNDiw5JX6DqA3V6QiKgF9WBMYKMq3uYcsd+/K1tqLqFcP0?=
 =?us-ascii?Q?NsO+YChDvLDW2vAUXQvlP4ia+1yf0iAxJSC1b3dJKnaVZuYuWnXJBvEjKM6O?=
 =?us-ascii?Q?vzmLjkDLUefO9U1sQGVvTblRR1rLElWDypaO1mO17aPbngB/76DpRx8UwPII?=
 =?us-ascii?Q?weoU9uYRgxzMCpvw04/995k9n6Dj42RF8uTGDlZh7KGIBqzhfoGt84xPOuKU?=
 =?us-ascii?Q?x05KqxEJHC1Y3oC+ERMbMIzjYPF475IS7N1+A4/GWdctQaZnWPk4TKefbEhW?=
 =?us-ascii?Q?HS/6laPuwj0ZjVKf9NzH9guYMa0rMEDXz1FYHGnZ6a0knukFSFY7OK/qWUI5?=
 =?us-ascii?Q?+PTSbldnJ1MFRL4vNmQnkk0AZX/FN//lVgGL0Jk8Q0+x1mZDgpyPPmKNb4dB?=
 =?us-ascii?Q?izx0EbUhbbMTXV/W/4skw9hr9rL3zq1ttmP1tle05B2xM/kI334GyoCNBaan?=
 =?us-ascii?Q?YNI2vmwdQeQ7MQuNIl4xd+6dmEBSG/9UpBAuOTk+/UvOwXptBHYsc+BFBNTE?=
 =?us-ascii?Q?c0kCTWTgomMPL05I2Rtn/suklX+JrIHd6/rYMCxlaedhuTSD7+nv6DS9YH4+?=
 =?us-ascii?Q?QP44GbMlu5o0Ga4gVD+8mZtk1MXoQiWveE+mPJLDF/+BfBU5A61VMdi0FpgH?=
 =?us-ascii?Q?BHPfZc+GobXUNppXjimCHXhO0WnfvQVfryodluPzcULkxWasDplg5uz7hRxK?=
 =?us-ascii?Q?V+u84IOItOWkghlTDLxOmTw9XfNisxQJoYFOU1VHrGxbYmpez6TLJij297V5?=
 =?us-ascii?Q?LegygOZcKxY7GBO+dIgkDtoqb8vLKSkbG2j1OTyasWu5ODiz0ZuDbOMH70j/?=
 =?us-ascii?Q?Ub8lT5ZY8r9U+rmu1YfbmfrFDe5RcAuvuopT6/bw6bnJ5UutSUbnIDKm7yyp?=
 =?us-ascii?Q?5LOc5tcvkUiHCZ1Rg1Nv8o5DiGuWUjMoTR0fXP0PNuYmVZHa/iND1YLUFWRl?=
 =?us-ascii?Q?P1zidWPdWd0Zsgmo5XTAKBBzmxRbwyUc0FJrprpCAFN35tZnzYjYSYcf4ROa?=
 =?us-ascii?Q?R2vTsBC3QOsfQGBP3QFUO8W8G7PzcO7N4uB9joJToy5i5wNh0wRNxgA5XS6A?=
 =?us-ascii?Q?02XiUg69bCPjuoaCNkTJtr75Dr7mMwpG+3GjBLM3QkRiXhwMZRctXf20QK6D?=
 =?us-ascii?Q?O8qa6Zp5aJYG5NODrjSMVxQdDvAogPGv7g2i1cbcFJJoZwb185R64VE6c77C?=
 =?us-ascii?Q?FRRQp08M2qc63RWgbtAfkmrau4Z2nt1fWzLDlhIonCzN0zoz0UXpDS7d0RkL?=
 =?us-ascii?Q?ivmH9RIjflts57NH6rG+qFuapIL0V9JRrGbvJVTwfksiK8zHWLYp+s2V3rWV?=
 =?us-ascii?Q?L0QlFN9QlT3oWv7+Nip2pLmMoVyZaqUY8kKyeHxzlzZ46W4KP5kXZEmKp47z?=
 =?us-ascii?Q?bQIfJDOLEzA092IyaTkVqZl4IWI4mORUuxUsIE1rnP9n2bKwEu16/SnGW/Xx?=
 =?us-ascii?Q?yElqPNgbel8KfEMdim87wQMRmKuK19ql4dRbFVT4tj414znbJVlJVJ+fJOc+?=
 =?us-ascii?Q?0ddo8GjAN4xIFqXA2RAaZk0gGESrv98c9QRqmTca/YZ6PKCSh4kvn7jB7Kl8?=
X-MS-Exchange-AntiSpam-MessageData-1: Gk8J/uOyKkDRtw==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 833602de-aa44-4163-9faa-08df5f548b35
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:22.8773
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XnLlo5T3vYiuttZl7PpSOE4GpzapLqmTAV8HOjmuBOkgl1VO+FhsTHzgchaamm68S0PzjBz6K7hivC4l+f57bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-ebf023/1797852089-50EDEB50-CD924D3A/0/0
X-purgate-type: clean
X-purgate-size: 7627
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Version 4 of this series brings NUMA support to Arm64 Xen for
both Device Tree and ACPI boots, with most of the implementation
shared in common code so it can be easily adapted to RISC-V.

When booting Xen from Device Tree:
- Memory and CPU NUMA node assignments are specified via the
  `numa-node-id` property on memory and CPU nodes.
- Inter-node distances can be provided to Xen by defining a
  `distance-map` node.

When booting Xen from ACPI:
- Memory-to-NUMA-node assignments are specified via SRAT Memory
  Affinity structures.
- CPU-to-NUMA-node assignments are specified via SRAT GICC
  Affinity structures.
- Inter-node distances can be defined via the SLIT table.

Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.
- Assign vPCI devices to appropriate NUMA nodes.
- Extend `xvmalloc_array()` to allocate 3D arrays, and use it to
  allocate 8-bit-per-element memory for the NUMA distance-map table.
- Allow the boot CPU to belong to a NUMA node other than node 0.
- Allow selecting the NUMA Kconfig options without `CONFIG_UNSUPPORTED`.
- Dispatch to `dt_numa_parse_distance_map_v1()` on `numa-distance-map-v1`
  in `dt_numa_distance_table_init()` to prepare for a future
  `numa-distance-map-v2` binding.
- Do not log an error when a `distance-map` node is absent from the
  Device Tree.
- Reduce stack usage by avoiding potentially large tables on the stack:
  - `map_vcpu_to_node()`: compute the target node directly instead.
  - `make_distance_map_node()`: dynamically allocate a table of the
    required size.
- With `dom0_nodes=relaxed`, allow migrating vCPUs from heavily loaded
  nodes to less loaded nodes, matching x86 Xen.
- With `dom0_nodes=strict`, if memory cannot be allocated solely from
  the nodes specified for Dom0, log a warning and fall back to nodes
  with available memory.
- Move prototypes of functions required when NUMA is enabled from the
  x86-specific header to the common `xen/include/xen/numa.h` header.
- Validate `numa-node-id` values for memory and CPU nodes.
- Further align the series with Xen coding style.

Changes in v3:
- Split off the CPU topology patches into a separate series:
  "Device Tree based CPU topology support".
- For the distance map table, now we only allocate enough memory
  to match the actual number of NUMA nodes.
- Separated the distance map table functions into generic and
  Device Tree-dependent parts, keeping future ACPI support in mind.

Changes in v2:
- Fix vNUMA memory allocation algorithm to support ARM
- Allocate vNUMA memory from the associated pNUMA memory
- Include the XSM Policy module size in the required memory
  calculation for Dom0 Bank 0.
- Enforce a minimum chunk size of 4MB during Dom0 memory
  allocation.
- Define the cpu_to_core() and cpu_to_socket() macros in
  cpu-topology.h instead of processor.h, as processor.h should
  strictly focus on processor hardware information.
- Make cpu_nr_siblings() an architecture-specific function.
- Refine the code to conform with the Xen coding style guidelines.

Thanks,
Hirokazu Takahashi

Hirokazu Takahashi (30):
  xen/arm: Introduce minimal NUMA helper functions
  xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA config option
  xen/arm: Map populated CPUs to their respective NUMA nodes
  xen/xvmalloc: Extend xvmalloc_array() to support 3D arrays
  xen/device-tree: Read NUMA node distance from Device Tree
    'distance-map'
  xen/arm: Enable PCI passthrough on Device Tree NUMA systems
  xen/common: Allow building ARM32 Xen with CONFIG_NUMA
  xen/acpi: Update SRAT definitions to ACPI 6.6
  xen/arm: acpi: Allow __acpi_map_table() to overwrite existing mappings
  xen/arm: acpi: Initial framework for ACPI NUMA support
  xen/arm: acpi: Apply SRAT memory affinity information to membanks
  xen/arm: acpi: Parse CPU NUMA node information from MADT and SRAT
  xen/acpi: Read NUMA node distance from ACPI SLIT
  xen/arm: Introduce dom0_nodes boot command option
  xen/arm: Set Domain-0 node affinity from dom0_nodes option
  xen/arm: acpi: Support PXM values in dom0_nodes parameter
  xen/arm: Reflect physical NUMA node IDs in Dom0 memory DT nodes
  xen/arm: Balance Dom0 vCPU assignment across NUMA nodes
  xen/sched: enable dom0_nodes=relaxed option for ARM
  xen/arm: Export Dom0 vCPU-to-NUMA node mapping to Device Tree
  xen/arm: Generate distance-map node for Dom0 Device Tree
  xen/arm: Balance Dom0 memory allocation across allowed NUMA nodes
  xen/arm: Use dedicated function for Static SHM Device Tree creation
  xen/arm: acpi: Generate SRAT for Dom0
  docs/arm: Support numa and dom0_nodes boot options
  tools/libxl: Fix vNUMA memory allocation algorithm to support ARM
  tools/libs/guest: Allocate vNUMA memory from associated pNUMA nodes
  tools/libxl: Add 'numa-node-id' property to DomU memory nodes
  tools/libxl: Add 'numa-node-id' property to DomU CPU nodes
  tools/libxl: Create 'distance-map' node in DomU Device Tree

 docs/misc/xen-command-line.pandoc       |   7 +-
 tools/libs/guest/xg_dom_arm.c           |  58 ++-
 tools/libs/light/libxl_arm.c            | 103 +++++-
 tools/libs/light/libxl_vnuma.c          |  13 +-
 xen/arch/arm/Kconfig                    |   1 +
 xen/arch/arm/Makefile                   |   1 +
 xen/arch/arm/acpi/boot.c                |  60 ++++
 xen/arch/arm/acpi/domain_build.c        | 151 ++++++++
 xen/arch/arm/acpi/lib.c                 |  13 +-
 xen/arch/arm/domain_build.c             | 448 ++++++++++++++++++------
 xen/arch/arm/include/asm/acpi.h         |   3 +
 xen/arch/arm/include/asm/domain_build.h |   3 +
 xen/arch/arm/include/asm/numa.h         |   8 +
 xen/arch/arm/numa.c                     |  30 ++
 xen/arch/arm/setup.c                    |  10 +
 xen/arch/arm/smpboot.c                  |  34 ++
 xen/arch/x86/dom0_build.c               |   2 -
 xen/arch/x86/include/asm/numa.h         |   8 -
 xen/common/Kconfig                      |  25 ++
 xen/common/Makefile                     |   1 +
 xen/common/device-tree/Makefile         |   1 +
 xen/common/device-tree/bootinfo-fdt.c   |  33 ++
 xen/common/device-tree/device-tree.c    |  55 +++
 xen/common/device-tree/domain-build.c   | 144 ++++++--
 xen/common/device-tree/numa.c           |  96 +++++
 xen/common/domain.c                     |   3 +
 xen/common/gen-numa.c                   |  71 ++++
 xen/common/numa.c                       |   3 +-
 xen/common/sched/core.c                 |   4 +-
 xen/drivers/acpi/Makefile               |   3 +
 xen/drivers/acpi/cpu-acpiid.c           |  36 ++
 xen/drivers/acpi/cpu-topology.c         |  15 +-
 xen/drivers/acpi/srat.c                 | 286 +++++++++++++++
 xen/drivers/pci/physdev.c               |  36 +-
 xen/include/acpi/actbl1.h               |  73 +++-
 xen/include/xen/acpi.h                  |  32 +-
 xen/include/xen/bootinfo.h              |  23 ++
 xen/include/xen/device_tree.h           |  17 +
 xen/include/xen/dt-numa.h               |  29 ++
 xen/include/xen/fdt-domain-build.h      |   8 +
 xen/include/xen/numa.h                  |  22 ++
 xen/include/xen/xvmalloc.h              |   5 +
 42 files changed, 1758 insertions(+), 216 deletions(-)
 create mode 100644 xen/arch/arm/include/asm/numa.h
 create mode 100644 xen/arch/arm/numa.c
 create mode 100644 xen/common/device-tree/numa.c
 create mode 100644 xen/common/gen-numa.c
 create mode 100644 xen/drivers/acpi/cpu-acpiid.c
 create mode 100644 xen/drivers/acpi/srat.c
 create mode 100644 xen/include/xen/dt-numa.h

-- 
2.43.0


