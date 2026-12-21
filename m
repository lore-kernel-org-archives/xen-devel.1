Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8002606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=mBQDi3pD
Received: from list by lists.xenproject.org with outflank-mailman.1543849.1719147 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSf-0008Ff-4u; Mon, 21 Dec 2026 11:21:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543849.1719147; Mon, 21 Dec 2026 11:21:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSf-0008FY-2H; Mon, 21 Dec 2026 11:21:49 +0000
Received: by outflank-mailman (input) for mailman id 1543849;
 Mon, 21 Dec 2026 11:21:48 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSd-0008Ek-Qg
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSd-00GccX-7O
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:47 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bb9-e002-0a2a0a5209dd-0a2a4502bf9a-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:46 +0100
Received: from [52.101.229.98]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bbd-4900-0a2a45020019-3465e56251f2-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:46 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:33 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:33 +0000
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
 b=sgiZdSyL/LeMXcYkyoN3jFaIRCEYFW8szBKc4jlrhZwPC5m7HtckdPrxe2VS90XDQJRRwnFh+xGGZwAP8j+i+j7GBSvuueEkTREZvaDicHQcvlb5GatiOBcG6Tl7OnBLYtcWxRp8OEHYu7ygBKlhDACczWBuJtuifM/2eLU4sa9unUFX9oqySF7vPdi7GoA2AwdLRDOy3cXtA7zEu01OKo393z6ih8XWkZ41Cw66L5GYgXRHuR830fv3SKC3B0YCkpFngyI1m1uowlWDvQEWRmqvmN2fK8P/voyq5Jx+Q3nfxDA3dfCDi9NGQueB/b2ZiKwlWlBkW3QGbUOvPbWYsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fd7yCCL28s3TJHqb2mOiRj3EYd2X3cDh16iH8ltUrxE=;
 b=NXQQc/hl/Bc6huzni4O9AW5lJkQwadRPb0/lXgS9ER9S7CupZ22yvlS1GoHaPMDAngsC8FpMHqZaNVt+Uah0fmRcE3Pip+F/0hajw21FnM2ovYpPXWMNYqJ3EB4SK53K8qnnMekrb2JTfufhDBfMGx3xLaBFb4gYsYd3XAV3RbAcCox4mFThHb6+o0B6TPFWOUeqg4fBjWsM7vk6dwyLykavZmzmPb5MXMK/y/TAf13PiU8c9FhSF1FCIq9VwpoMzjraT747oAY9kXdeGW/yUDwXRg+d1xDKj+cT3hOAi7Li5lZ/wkAs880nEmY/OJv9l8GtCNP60hJKzXH5lPhhUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fd7yCCL28s3TJHqb2mOiRj3EYd2X3cDh16iH8ltUrxE=;
 b=mBQDi3pDuEqWLq0iMe13r1WpsTnyFnjeY09gQ6w8VugyqsDsiRy25zJW4wnD2IJBl6atHeP9CN5H2j08wI3JVGvJH3SG3CClDmqqqXlRPzkwMo1v/2lk06hZkboEScWaAUV8wpPWJHRK7uUbP+R87LnTsmq8Zr6pwBoVeCwj2/c=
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
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA config option
Date: Mon, 21 Dec 2026 20:20:38 +0900
Message-ID: <20261221112107.338468-3-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0124.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::11) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: b83c08d6-8195-4e0d-7c20-08df5f5491bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|10070799003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|56012099006|260925021911599003|260925021311599003|260925022911599003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	ro0q7tZuvuIAXv55WUFa+axEylPEQJq8ZiPXzLqNmPjlfvNUw6B52u7fvbGzerOBnuiiuomj1cWREk3Q3K9ms0IQrWAjh1mA4fIxVtOOsVlmDAkPuwssRedg4Og8SvIA+Tnu7Gd+9tqxg69fpQvcDCF65lVd876Nn9j5ElK6v5KZUONsVfadwqMY+z9XyRzO5YCiDrUsJ9judPVPIbPknqWAnhs72HGgbbdnU9hWjwNazTCu5/DocAA5gX2izmiZlYiscQi5FPlLYhkoFXIgafB72pKy05LRTAjm5yCXebVZNbLezQ9tDqgGvN8Cp09GJzt9Ia2nqL1tCOSszNJrQI6o3u4h8z/ELprabcAzDfel8rruE6miksXm+qp/fzYnvUnvFjcPW8suYAZgDGOGazvvbyyWyNbA5npOUCCCLEBTViDt2HIaksyc7QtEtqKNQ2wkoC+HUxq1uHoW2z1m2Iz14H2pkwBgSSkNUV4VSpooKTz+29XMyyujJqneET7imJ84vSFbuXK5syNBAklC2oFfF0LTtrBQVMa7R0yYwMO+QwriwJvXOVPrtrTCN3a+y0NQSizd7htEw3mnPo+vlWR5BoHmtxPFBJhVqNtzaIFQgSG8i25TNHk4zwEbdDoRO8D0Uq82hZ9ZOr5oysSs+q8TTe1j5IOE3h98a6WgaHA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HTsB0LWlTx4IJ7P9aVvtFjD0oo5uqFOe9vYB7NKoNrhrTuRfzhOTGQ8QoXih?=
 =?us-ascii?Q?2Jp5lvSt45pyVfq8E1OVoFv+GUhgqAcO2ETBcAxfZgViNIbD0rBc/C2eaZjz?=
 =?us-ascii?Q?tPFbJqoIpEBeEZqXt4A1ESxdrzxjyBKo/RXivuPMhLSh7FeGnlfZIYK7bqWV?=
 =?us-ascii?Q?TEHp9MSyNE2IeLmrzXQm+Y16l9GgRsm4SXgPxppVhUmg7qxcA0vhGH4F+X3/?=
 =?us-ascii?Q?I2UJxDCfmh9aWvJ7wHkQGAbNodYUt7KD+wO1pq5EdDX370b2oyIwfRwyCH3R?=
 =?us-ascii?Q?MQJtfM8Cbe8t9F7MhLrbCEqWWR9gjE1Cmfai88CD1SxGkLw95ltuQxisBDOO?=
 =?us-ascii?Q?NvF3A04wsTJUyJfB2iW2owEhA6SaIRD/LLnAO8FoTEbMMhE0/8wEEwSvK6qz?=
 =?us-ascii?Q?iHhnR+88vZkfjN4hTEK+h1rHK2Ao3x0VCguqVE+fJ+8J3a/D3MdlSZfKkgDV?=
 =?us-ascii?Q?cO3455SoVvWkJlNj1TySiYGMBNZ3N8xgtvrkwwkGVGRz+oXCzqxN+/kEf47t?=
 =?us-ascii?Q?SMtFPDcdUVZ0li+JdERxZNEBuyG81l54fg52b6qzkckDnByjBlDTfSJq89lU?=
 =?us-ascii?Q?udtPE/6Yqg4LJmzUDMMmoAOtrFjb4gOljVXQO3+voIbg/4qlrgG4n7mteQfF?=
 =?us-ascii?Q?NBOfDypfWF44jMdcBjrW/NM4xy/lmngswcyA05audOzUSsquIMkWd6nkDeED?=
 =?us-ascii?Q?S0QPdjzG1qhhOya3WFCa2xnn+9bj4GPfl/ZO9cUamhS7dT2QsCRbufIitXC4?=
 =?us-ascii?Q?h6GdkRRbfpsOApzictByd+mbpPGikCBGDKyYdaHc7q7tqXWKiJHzcLOlKo9K?=
 =?us-ascii?Q?XL/M/EsuQDE5gYHAxyWv3dmWJG9UTlZM4cOYtbvYZXid0rUUDFE9HBFAFkCm?=
 =?us-ascii?Q?/tYZK9lZ/Ma+7GP9BxT4MS/kYY0p+Rzrs4ADIz51ONQqUUetydw48qSNd506?=
 =?us-ascii?Q?ERB+xDMeIiIDm/wPydMePSy3I3tHr0tiEen+n8jx6YPohVXzB6WuWFI4blT5?=
 =?us-ascii?Q?iRYt1cxBoemwA+6/EfC5NC8RndUsYSnGj/62FD9Xv+dpNVjJ6/sGkPnbhVl2?=
 =?us-ascii?Q?+oQYYOqCECByhrAsACOenfnzri5An5FgObvAYjIxIxMEavreKyy5HX3oQ00v?=
 =?us-ascii?Q?h7pYB6Y88HBuRREsG+d3knl2ifavMJETfB0acQfs8ZiJi/gXbWsHb2P6hn32?=
 =?us-ascii?Q?VuRZaOtrrpso67UXIhxLhuVDL1FfvupbFpO66Fk3Tsb67aYZue7M0eGDQIlZ?=
 =?us-ascii?Q?b1115G2nlGxAGfw7zROVEd033gKi7xW5sGuE+zXRmwCexPpd2azgn9/sdm0x?=
 =?us-ascii?Q?5JRr+cE8p8pVahT/cl0VivYAOBqAJJca1+ZuuQN6YyZqPR7oBqKcXyM5dDIE?=
 =?us-ascii?Q?RX5lbVn0pvqoknEb7S3jLKspbnW+L3U4NqPvVCh0BW5eaysD2sP0q4Gkhdta?=
 =?us-ascii?Q?ZJOrGXzRho/tQhZ1+EkufeZmH3wn18OMxz28l6DLEy1+igYpJV7PHOU1dzM9?=
 =?us-ascii?Q?NISJXn8RWVH7uIhE0pfxlB0i1L4dFE+CTGfWWO8STCAr9bablehf4pOwAaxw?=
 =?us-ascii?Q?fbTSQAXoD72PasLwRhmjYDpGFwNT3qmPQuOHXAsNJHGcgcRfsFE/gLwr7s6V?=
 =?us-ascii?Q?NaAHfnIETWqcsXe/QrS6qC8fzYxPcHcg1/6yEWCZ+GugEnDO7HmB5+k2hh+7?=
 =?us-ascii?Q?8qBsCuq1xBoQbwtMc1VsI+htOBYFfLJuWolxqfEIKIiADNwrPjMDLfyLEXtz?=
 =?us-ascii?Q?DL7WJ5+Hv1FJSLSQYP6ub3RJqORPuGp3hOH4P93XbmQKKs5UWM3sADZMuPAp?=
X-MS-Exchange-AntiSpam-MessageData-1: YF5GcCo50VlnRw==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b83c08d6-8195-4e0d-7c20-08df5f5491bd
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:33.8282
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qPpMm8UC4igVdpmGCqGs3miFldcq6PhIo65w/5BddVxkYVjhVO5NWdq26bf1VCaFXITktHN38J1TQYX5a73g4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-720697/1797852106-F25946C6-11346B76/0/0
X-purgate-type: clean
X-purgate-size: 10731
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce the CONFIG_DEVICE_TREE_NUMA configuration option for
Device Tree-based NUMA support. This option enables CONFIG_GENERIC_NUMA,
which in turn automatically selects CONFIG_NUMA. While this option is
currently restricted to the ARM architecture, it is designed to be
selectable for RISC-V and PPC in the future.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Allow selecting the NUMA Kconfig options without `CONFIG_UNSUPPORTED`.
- Validate `numa-node-id` values for memory and CPU nodes.

 xen/arch/arm/Kconfig                  |  1 +
 xen/arch/arm/setup.c                  |  6 +++++
 xen/arch/arm/smpboot.c                |  2 ++
 xen/common/Kconfig                    | 19 ++++++++++++++
 xen/common/device-tree/Makefile       |  1 +
 xen/common/device-tree/bootinfo-fdt.c | 33 ++++++++++++++++++++++++
 xen/common/device-tree/numa.c         | 37 +++++++++++++++++++++++++++
 xen/common/numa.c                     |  1 +
 xen/include/xen/bootinfo.h            | 23 +++++++++++++++++
 xen/include/xen/dt-numa.h             | 10 ++++++++
 xen/include/xen/numa.h                |  4 +++
 11 files changed, 137 insertions(+)
 create mode 100644 xen/common/device-tree/numa.c

diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
index 9b744e5012..66c820269d 100644
--- a/xen/arch/arm/Kconfig
+++ b/xen/arch/arm/Kconfig
@@ -23,6 +23,7 @@ config ARM
 	select HAS_DOM0LESS
 	select HAS_HWDOM_SYSTEM_SUSPEND if !MPU
 	select HAS_GENERIC_CPU_TOPOLOGY
+	select HAS_GENERIC_NUMA
 	select HAS_GRANT_CACHE_FLUSH if GRANT_TABLE
 	select HAS_SHARED_INFO
 	select HAS_STACK_PROTECTOR
diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
index 1e7e3ca7db..f55c259cb1 100644
--- a/xen/arch/arm/setup.c
+++ b/xen/arch/arm/setup.c
@@ -21,6 +21,7 @@
 #include <xen/serial.h>
 #include <xen/sched.h>
 #include <xen/console.h>
+#include <xen/dt-numa.h>
 #include <xen/err.h>
 #include <xen/init.h>
 #include <xen/irq.h>
@@ -338,6 +339,11 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
     /* Parse the ACPI tables for possible boot-time configuration */
     acpi_boot_table_init();
 
+    if ( acpi_disabled )
+        dt_numa_memory_affinity_init();
+
+    numa_initmem_init(0x0UL, 0x1UL << (PADDR_BITS - 12));
+
     end_boot_allocator();
 
     /*
diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 93e3245ae4..9db1021ea6 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -50,8 +50,10 @@ integer_param("maxcpus", max_cpus);
 /* CPU logical map: map xen cpuid to an MPIDR */
 register_t __cpu_logical_map[NR_CPUS] = { [0 ... NR_CPUS-1] = MPIDR_INVALID };
 
+#ifndef CONFIG_NUMA
 /* Fake one node for now. See also xen/numa.h */
 nodemask_t __read_mostly node_online_map = { { [0] = 1UL } };
+#endif /* CONFIG_NUMA */
 
 /* Xen stack for bringing up the first CPU. */
 static unsigned char __initdata cpu0_boot_stack[STACK_SIZE]
diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index 7707048032..79694d9356 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -149,6 +149,9 @@ config HAS_FAST_MULTIPLY
 config HAS_GENERIC_CPU_TOPOLOGY
 	bool
 
+config HAS_GENERIC_NUMA
+	bool
+
 config HAS_HWDOM_SYSTEM_SUSPEND
 	bool
 
@@ -228,6 +231,22 @@ config ACPI_CPU_TOPOLOGY
 config NUMA
 	bool
 
+config GENERIC_NUMA
+	bool
+	select NUMA
+
+config DEVICE_TREE_NUMA
+	bool "Device tree based NUMA support"
+	depends on HAS_GENERIC_NUMA && DEVICE_TREE_PARSE
+	select GENERIC_NUMA
+	help
+	  Device tree based NUMA support. The "numa-node-id" property in
+	  the CPU and memory nodes of a Device Tree defines the NUMA node
+	  to which they belong.
+
+	  Note: Implementation for parsing NUMA info from the ACPI SRAT
+	  is currently missing.
+
 config STATIC_MEMORY
 	bool "Static Allocation Support (UNSUPPORTED)" if UNSUPPORTED
 	depends on HAS_STATIC_MEMORY
diff --git a/xen/common/device-tree/Makefile b/xen/common/device-tree/Makefile
index b15b3382d2..e154656780 100644
--- a/xen/common/device-tree/Makefile
+++ b/xen/common/device-tree/Makefile
@@ -10,6 +10,7 @@ obj-$(CONFIG_OVERLAY_DTB) += dt-overlay.o
 obj-$(CONFIG_DEVICE_TREE_DUMP) += fdt-dump.init.o
 obj-$(CONFIG_HAS_DEVICE_TREE_DISCOVERY) += intc.o
 obj-$(CONFIG_DOMAIN_BUILD_HELPERS) += kernel.o
+obj-$(CONFIG_DEVICE_TREE_NUMA) += numa.init.o
 obj-$(CONFIG_STATIC_EVTCHN) += static-evtchn.init.o
 obj-$(CONFIG_STATIC_MEMORY) += static-memory.init.o
 obj-$(CONFIG_STATIC_SHM) += static-shmem.init.o
diff --git a/xen/common/device-tree/bootinfo-fdt.c b/xen/common/device-tree/bootinfo-fdt.c
index 1064cea4e9..20317e1f03 100644
--- a/xen/common/device-tree/bootinfo-fdt.c
+++ b/xen/common/device-tree/bootinfo-fdt.c
@@ -121,6 +121,9 @@ static int __init device_tree_get_meminfo(const void *fdt, int node,
     const __be32 *cell;
     u32 reg_cells = address_cells + size_cells;
     paddr_t start, size;
+#ifdef CONFIG_GENERIC_NUMA
+    unsigned int nid;
+#endif /* CONFIG_GENERIC_NUMA */
 
     if ( !device_tree_node_is_available(fdt, node) )
         return 0;
@@ -136,6 +139,20 @@ static int __init device_tree_get_meminfo(const void *fdt, int node,
     if ( !prop )
         return -ENOENT;
 
+#ifdef CONFIG_GENERIC_NUMA
+    /*
+     * When booted via EFI, the DT data provided to device_tree_get_meminfo()
+     * does not include 'numa-node-id'. The memory NUMA node information
+     * needs to be populated later from the ACPI SRAT in acpi_boot_table_init().
+     */
+    nid = device_tree_get_u32(fdt, node, "numa-node-id", 0);
+    if ( nid >= MAX_NUMNODES )
+    {
+        printk("Warning: Numa node id %u exceeds maximum value\n", nid);
+        nid = 0;
+    }
+#endif /* CONFIG_GENERIC_NUMA */
+
     cell = (const __be32 *)prop->data;
     banks = fdt32_to_cpu(prop->len) / (reg_cells * sizeof (u32));
 
@@ -158,6 +175,7 @@ static int __init device_tree_get_meminfo(const void *fdt, int node,
         mem->bank[mem->nr_banks].start = start;
         mem->bank[mem->nr_banks].size = size;
         mem->bank[mem->nr_banks].type = type;
+        set_numa_nodeid(&mem->bank[mem->nr_banks], nid);
         mem->nr_banks++;
     }
 
@@ -579,6 +597,21 @@ int __init domain_fdt_begin_node(void *fdt, const char *name, uint64_t unit)
     return fdt_begin_node(fdt, buf);
 }
 
+#ifdef CONFIG_GENERIC_NUMA
+int __init arch_get_ram_range(unsigned int idx, paddr_t *start, paddr_t *end)
+{
+    const struct membanks *mem = bootinfo_get_mem();
+
+    if ( idx >= mem->nr_banks )
+        return -ENOENT;
+
+    *start = mem->bank[idx].start;
+    *end = *start + mem->bank[idx].size;
+
+    return 0;
+}
+#endif /* CONFIG_GENERIC_NUMA */
+
 /*
  * Local variables:
  * mode: C
diff --git a/xen/common/device-tree/numa.c b/xen/common/device-tree/numa.c
new file mode 100644
index 0000000000..a3e61d4c64
--- /dev/null
+++ b/xen/common/device-tree/numa.c
@@ -0,0 +1,37 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#include <xen/bootinfo.h>
+#include <xen/bootfdt.h>
+#include <xen/device_tree.h>
+#include <xen/init.h>
+#include <xen/libfdt/libfdt.h>
+#include <xen/numa.h>
+
+/*
+ * Initialize memory affinity by registering bootinfo memory banks into Xen's
+ * NUMA subsystem.
+ */
+void __init dt_numa_memory_affinity_init(void)
+{
+    const struct membanks *mem = bootinfo_get_mem();
+    unsigned int bank;
+    nodeid_t nid;
+
+    numa_fw_nid_name = "DT";
+
+    for ( bank = 0 ; bank < mem->nr_banks; bank++ )
+    {
+        nid = get_numa_nodeid(&mem->bank[bank]);
+
+        if ( numa_memblks_available() )
+            numa_update_node_memblks(nid, nid, mem->bank[bank].start,
+                                     mem->bank[bank].size, false);
+        else
+        {
+            dprintk(XENLOG_WARNING,
+                "Too many numa entries, try bigger NR_NODE_MEMBLKS!\n");
+            numa_fw_bad();
+            break;
+        }
+    }
+}
diff --git a/xen/common/numa.c b/xen/common/numa.c
index 92f8f1cedc..79eb340694 100644
--- a/xen/common/numa.c
+++ b/xen/common/numa.c
@@ -14,6 +14,7 @@
 #include <xen/pfn.h>
 #include <xen/sched.h>
 #include <xen/softirq.h>
+#include <xen/vmap.h>
 #endif /* __XEN__ */
 
 static nodemask_t __initdata processor_nodes_parsed;
diff --git a/xen/include/xen/bootinfo.h b/xen/include/xen/bootinfo.h
index 60ef25f3cf..c5c5ce4c4b 100644
--- a/xen/include/xen/bootinfo.h
+++ b/xen/include/xen/bootinfo.h
@@ -5,6 +5,7 @@
 #include <xen/bootfdt.h>
 #include <xen/kernel.h>
 #include <xen/macros.h>
+#include <xen/numa.h>
 #include <xen/xmalloc.h>
 
 #define NR_MEM_BANKS 256
@@ -55,6 +56,9 @@ struct shmem_membank_extra {
 struct membank {
     paddr_t start;
     paddr_t size;
+#ifdef CONFIG_GENERIC_NUMA
+    nodeid_t numa_id;
+#endif /* CONFIG_GENERIC_NUMA */
     union {
         enum membank_type type;
 #ifdef CONFIG_STATIC_SHM
@@ -222,4 +226,23 @@ void fw_unreserved_regions(paddr_t s, paddr_t e,
  */
 void discard_initial_modules(void);
 
+#ifdef CONFIG_GENERIC_NUMA
+
+static inline nodeid_t get_numa_nodeid(const struct membank *bank)
+{
+    return numa_disabled() ? 0 : bank->numa_id;
+}
+
+static inline void set_numa_nodeid(struct membank *bank, nodeid_t nid)
+{
+    bank->numa_id = numa_disabled() ? 0 : nid;
+}
+
+#else /* CONFIG_GENERIC_NUMA */
+
+#define get_numa_nodeid(bank) (0)
+#define set_numa_nodeid(bank, nid) {}
+
+#endif /* CONFIG_GENERIC_NUMA */
+
 #endif /* XEN_BOOTINFO_H */
diff --git a/xen/include/xen/dt-numa.h b/xen/include/xen/dt-numa.h
index e369fe313d..6f9fc762dd 100644
--- a/xen/include/xen/dt-numa.h
+++ b/xen/include/xen/dt-numa.h
@@ -5,6 +5,16 @@
 
 #define numa_node_to_dt_nid(n)  (n)
 
+#ifdef CONFIG_DEVICE_TREE_NUMA
+
+void dt_numa_memory_affinity_init(void);
+
+#else /* CONFIG_DEVICE_TREE_NUMA */
+
+static inline void dt_numa_memory_affinity_init(void) {}
+
+#endif /* CONFIG_DEVICE_TREE_NUMA */
+
 #endif /* XEN_DT_NUMA_H */
 
 /*
diff --git a/xen/include/xen/numa.h b/xen/include/xen/numa.h
index 8ef22b1086..f58f9f9326 100644
--- a/xen/include/xen/numa.h
+++ b/xen/include/xen/numa.h
@@ -4,6 +4,7 @@
 #include <xen/mm-frame.h>
 
 #ifdef CONFIG_NUMA
+#include <xen/cpumask.h>
 #include <xen/pdx.h>
 #include <asm/numa.h>
 #else
@@ -157,6 +158,9 @@ static inline nodeid_t mfn_to_nid(mfn_t mfn)
     return 0;
 }
 
+static inline void numa_initmem_init(unsigned long start_pfn,
+                                     unsigned long end_pfn) {}
+
 #endif
 
 #define page_to_nid(pg) mfn_to_nid(page_to_mfn(pg))
-- 
2.43.0


