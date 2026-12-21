Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0D8606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Ff6tZYlu
Received: from list by lists.xenproject.org with outflank-mailman.1543846.1719139 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbST-0007wb-SC; Mon, 21 Dec 2026 11:21:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543846.1719139; Mon, 21 Dec 2026 11:21:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbST-0007wU-Nf; Mon, 21 Dec 2026 11:21:37 +0000
Received: by outflank-mailman (input) for mailman id 1543846;
 Mon, 21 Dec 2026 11:21:37 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSS-0007wE-SU
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSS-00GcYi-5u
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:36 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bb9-e002-0a2a0a5209dd-0a2a4502bf9a-22
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:35 +0100
Received: from [52.101.229.98]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bbd-4900-0a2a45020019-3465e56251f2-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:35 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:31 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:31 +0000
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
 b=X76ayaRvlvPGuRY2aa0aKstUCsv6pE9PDXZdWo5d2oTcqzlrboDgeFgQ1uVuK+lG+ogWookmWJxAOzXC+oa7xFggK3G9ObouPKmtFbhyDi4n4zmwEWc1FPn2TpoEpZfL43lTfe9f63u3zFP704Y4TQ9Uq2DKD1K5lWHuOrRCLl0ZYI+iYpPtJB0WwLQTuy6v44jfwlTT2PF93cP3RZJ+86eU5OPG+1odw/cuvyfkAh+4U7b84ZgcawEuIr9AdE6xt2fLWkk/s5TyHGjjNUg2ZcgZccFt1L7yJJSgUPIfI0xgmnWa0MPxMJ9/Dkri+zpZBJE77pWdZw/W8dLVnu9P/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l7TzSEV04pE0K8EfZnCWvYMcEBQidGl1IvEIOyiL8aQ=;
 b=Ozkmikc+L1Yy5lgfk5b3Z6hZz0kT96dylrKmQ+S+/xA+ihoKSPbuA6b/lWU49/XAP2ZCKXPwdkEOX7jni9tP3FcNpQxwx+apWltq0WwdkTXDN9F535dS077Q5azkLo34Yy2HuHOG8dkf+lOS9ijI2dKxIutKrM48cR8+TRIoB73z7F0tLFOqScrT1rARcjhvPvsLuDpy3BKurVESK0G/p5hKBACPdOjRoKiyE81ktvs+aDMoSszg3VUsBBDffSx4eb6rtsDNHBuaZ1X81TNYlVt5C4k7KGtCWP5hIK5/ttsjGgUsoi04xuuRltbyqQjmwKnxZIzKB3uGo+mo/Sxu1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l7TzSEV04pE0K8EfZnCWvYMcEBQidGl1IvEIOyiL8aQ=;
 b=Ff6tZYlu5AGor4dcDPghSmaWBIa3CXXXCJ7r7WAWKJ/UXyeNtWKH058xXRZU8FTLkLw7qq59mpANcsEz5nCZfuZKkzsRqOnL4n4kTq8YEnUPwzj0XDX5NEnWPX1mq7gFPnJOOSfUQVy2PNJ+qmZXoiCxIuHYrfYuJA4mk6gORaA=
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
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v4 01/30] xen/arm: Introduce minimal NUMA helper functions
Date: Mon, 21 Dec 2026 20:20:37 +0900
Message-ID: <20261221112107.338468-2-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0202.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::10) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: aae3d47a-afba-4e6f-7caf-08df5f549067
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|10070799003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261026140227099003|261102123227099003|56012099006|260925021911599003|260925021311599003|260925022911599003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	zLahJg3tx4LvWzwTSPuVkLt3DmQup5BFReoXwlPc8vEIpY2w85gVNKgFqQhqYKlenaNuYKvCcd5tvV5pdKaFe4Z/XE0qhcGuneu+MMqEohFreF9+PWV5OT/ZgXCyUUiIGsMXPtwSOsh5MpJw1hn108aHxVfctLUvNI93XaFhAe1suQsqkjQe4Z7OnJj4CyrdEQXWWJlzi/xJdsT/su3axm9I/I9NM1DZISHk92htLOqDUG5lvnkKjwP67rRJ5jBqqPrAdQwu/vTD6lFyO+nP/NHnaUoH0QK0dypO70oOpCIgedgEO/6K8OHdSellBEzWO4dfQijV5u/98Tk4Mw67PZy8Y7LvJf7Gg/9ur3t9sWE02WPkVzbpX5B+ln/Ek5/BaG7ndt2exvwKK13NqHDtJZu4N7qNHg+qULf/2Kc1wL47wg3yEuc0LLP/GttMsg2zqL3Cp36XN3fRm7FDI3OH7WuGdwZVf3zvkwK9KuXB0PfG3igHi+Et8qJzxk0MLaNwLkyQkswNQfc6GDbvOrDRwIQMYS4Dwsk7sWq01SeZH5MIMdME2M0qTbPGcF+6VFFhK3qPpRwR2B48AecDVePOfKV/Z5b0ca3l26yo6cRHQxA/ii837m4oiK4zmBsLFp4IfPwogvL76VqqMYwBhY0iGCH5hmaHQRlunMpGywlilzA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261026140227099003)(261102123227099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vpGsxZwPsynzRe3AELpqLtfkvrmvZ99tTSeHemcjwNuBxHSYcjj2wGJ0ZaPV?=
 =?us-ascii?Q?l0PFO/+cyBrEK24U8YChuwYGSvhq9PlDMCwH5lYmMoY+4qvWS8pO4GoQj6VP?=
 =?us-ascii?Q?yldGWpfzXLS8aCnxwC2b5NMHEAuSikeCT6XnBlqnPa5kNFoUtRd/FmFcNAdb?=
 =?us-ascii?Q?Fb1Q9iwDCTr+NYLiB+XaL6R59Ym9XenHVXUkSj8ecD791avpk1snpmEhZjJd?=
 =?us-ascii?Q?VNoatOJwwsmAijSJJaGTxjqVM7S/BcAJlqgJ+O4NzwSslShFSknexZSrT1Dg?=
 =?us-ascii?Q?eT37HjNir6aPazZZJcTui24hML4v/kW2ac56bOq+f6uqg1ICkQonVJ7YrIYL?=
 =?us-ascii?Q?eVHKL0yxg1TKtG9L69uie+Hn3vir8UqFrl7/7pwEOOw0f5Q8ely5D6CVHBDv?=
 =?us-ascii?Q?IxOWHVFZq5dzSk49mX4+WYO+e0iPyF2Ct3IJKXtSFjHhraD5BOQAV5GkMNXA?=
 =?us-ascii?Q?njU2VPPwSix2am7/mdfwxCq2diT6Ge0s7/WiRIcFkbnLDz3we4WpMvSP5edP?=
 =?us-ascii?Q?c507MN4RDJMntmIRYPnR5e1+2KzsxyCp4lrBEx/P/18EBFIf7VJWrqwb5vo5?=
 =?us-ascii?Q?5bLxIdpBjb/eBNLr1L0I94MmbOI3rSaz/vsTuNg9kPZoJi8x/P9KRsNV+qf6?=
 =?us-ascii?Q?ig6Y3P8CKcUtfkR/Sm0GNY2H5jWP891X8x4qjtDlRBPhWWe0AegnUhQ02n3K?=
 =?us-ascii?Q?ZQ9UePaj+TDTEttDqYw5enOwLoKg7EHvn8fLlln4A2C9AFl08WR4xZXZjfca?=
 =?us-ascii?Q?nlvIlZ97yjrdDOzjh6RcJEMH1tGJpJ2B/EIB93ITiTQFac8lSq9RenIKPMuN?=
 =?us-ascii?Q?0j+Fuj1EvMrowNO/+qWmCXzZgpv15v2UH8WZt4TgXW2qyHZqj3obmDdrKP9a?=
 =?us-ascii?Q?vefNE9kRdkYM/pL0uGkt4Zj0GUycdzPWSnxMoEN1RU6jiWhaF4QZpMWWvfHO?=
 =?us-ascii?Q?YBkOQl2roXOlOSLlCZnQwQZGHTEf7J5gnV1/RoN6uPqL9UUCEAm70bnOOrs2?=
 =?us-ascii?Q?sYZfIlLpJe5ZPuJ7z7lb6ltB8LDwMoEHBv55dNfzOUdOfIIfyZdhOPE/VFzQ?=
 =?us-ascii?Q?c6y9KixHY9sOnuWyAZgl//LtXfMd0s85CG1891M+0kn+tcLyl8jGxrB8kJHl?=
 =?us-ascii?Q?fwlOkqcH8PuPfGpKcBLJ7XfJ1+uwS2pJe2VKRruAbVAwEVgVcZgEwUpfJBVc?=
 =?us-ascii?Q?0mPMBpPNN8GFyskBpYsFgX19rVM2dj7riARH3IgshdiwcOk21uo0gW8x4Ndp?=
 =?us-ascii?Q?yv7X/tQkwsSKSHgl2oXyKABk50c2Kvnjl7PYUMYDOoblzAivQAZfJSpU7qCV?=
 =?us-ascii?Q?JgSEABHgXqBPJEflIWRWX7cNLT2UkeQpz6q+NfzGsOulFX1LFoMqhGTuwCH3?=
 =?us-ascii?Q?d1mOzJEhvSGjYD4DG/571NN+BGDM927gCWPsmYt7kKnyPYd5+dLDngd55Ns+?=
 =?us-ascii?Q?yqfxNdrThSypPy4aC6e91iOdSJMZAPZJbgZJiCBzUHXiTIfo9p/Zszlrw9sO?=
 =?us-ascii?Q?KzwozBrHINAtpvk2eLPtmIoEAlxUlL4SOv/1Eia7I+uGmX7ChvyKVjwTgml4?=
 =?us-ascii?Q?S5KwLkj+9pk3cYZI9xB47WytmQNHPp1Bcaja65aCVahcmpMHdgl6nsKh+uXT?=
 =?us-ascii?Q?T94wqyOgein2b/3Uzgsg8Mf1XBsl0TaCiN0IrcHlMPj9xpBz/HP2UcaUnFWD?=
 =?us-ascii?Q?MfysIG8/HPKKi0eotPtByFna25+Z+kHqflCwOXWWSnW7jEFiNztCQOQOLbpz?=
 =?us-ascii?Q?TLfzFiwEbb33oYAiyikDfmy1G/DIymlXtRniR/zQX0fLEupI/90TU0gMaBdV?=
X-MS-Exchange-AntiSpam-MessageData-1: PLWXbzYCXcggUQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: aae3d47a-afba-4e6f-7caf-08df5f549067
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:31.5384
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8HIOyMvDjIzDrOSRIX5oAnUIKKg9wddy85IC7/q9t8hsxwZPvpFxpCrehEe2qiXYHtf1h3b2V/uNJ/e4/bbkWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-720697/1797852095-3238B6C6-442B07CF/0/0
X-purgate-type: clean
X-purgate-size: 5414
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Provide a minimal set of NUMA helper functions for Xen on ARM.
Actual NUMA information will be populated from either the Device
Tree or ACPI tables in subsequent patches.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Move prototypes of functions required when NUMA is enabled from the
  x86-specific header to the common `xen/include/xen/numa.h` header.

 xen/arch/arm/Makefile           |  1 +
 xen/arch/arm/include/asm/numa.h |  8 ++++++
 xen/arch/arm/numa.c             | 45 +++++++++++++++++++++++++++++++++
 xen/arch/x86/include/asm/numa.h |  3 ---
 xen/include/xen/dt-numa.h       | 17 +++++++++++++
 xen/include/xen/numa.h          |  8 ++++++
 6 files changed, 79 insertions(+), 3 deletions(-)
 create mode 100644 xen/arch/arm/include/asm/numa.h
 create mode 100644 xen/arch/arm/numa.c
 create mode 100644 xen/include/xen/dt-numa.h

diff --git a/xen/arch/arm/Makefile b/xen/arch/arm/Makefile
index 2e4fcd4350..8b718e623d 100644
--- a/xen/arch/arm/Makefile
+++ b/xen/arch/arm/Makefile
@@ -43,6 +43,7 @@ obj-$(CONFIG_LLC_COLORING) += llc-coloring.o
 obj-$(CONFIG_VM_EVENT) += mem_access.o
 obj-y += mm.o
 obj-$(CONFIG_VM_EVENT) += monitor.o
+obj-$(CONFIG_NUMA) += numa.o
 obj-y += p2m.o
 obj-y += platform.o
 obj-y += platform_hypercall.o
diff --git a/xen/arch/arm/include/asm/numa.h b/xen/arch/arm/include/asm/numa.h
new file mode 100644
index 0000000000..c74c2a9c0c
--- /dev/null
+++ b/xen/arch/arm/include/asm/numa.h
@@ -0,0 +1,8 @@
+#ifndef _ASM_ARM_NUMA_H
+#define _ASM_ARM_NUMA_H 1
+
+#include <xen/types.h>
+
+typedef uint8_t nodeid_t;
+
+#endif /* _ASM_ARM_NUMA_H */
diff --git a/xen/arch/arm/numa.c b/xen/arch/arm/numa.c
new file mode 100644
index 0000000000..d3a332fb5d
--- /dev/null
+++ b/xen/arch/arm/numa.c
@@ -0,0 +1,45 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Helper functions for ARM NUMA.
+ */
+
+#include <xen/bootinfo.h>
+#include <xen/dt-numa.h>
+#include <xen/init.h>
+#include <xen/numa.h>
+
+#if CONFIG_ACPI_NUMA
+#error "ACPI NUMA isn't supported yet."
+#endif /* CONFIG_ACPI_NUMA */
+
+bool arch_numa_disabled(void)
+{
+    return false;
+}
+
+unsigned int numa_node_to_arch_nid(nodeid_t n)
+{
+    return numa_node_to_dt_nid(n);
+}
+
+uint8_t __node_distance(nodeid_t a, nodeid_t b)
+{
+    return 10;  /* temporary */
+}
+
+int __init arch_numa_setup(const char *opt)
+{
+    /* parse "numa=" option */
+    return 0;
+}
+
+bool __init arch_numa_unavailable(void)
+{
+    return false;
+}
+
+void __init numa_fw_bad(void)
+{
+    printk(KERN_ERR "%s NUMA info is broken\n", numa_fw_nid_name);
+}
+
diff --git a/xen/arch/x86/include/asm/numa.h b/xen/arch/x86/include/asm/numa.h
index 7866afa408..a1365526c4 100644
--- a/xen/arch/x86/include/asm/numa.h
+++ b/xen/arch/x86/include/asm/numa.h
@@ -8,11 +8,9 @@ typedef u8 nodeid_t;
 extern int srat_rev;
 
 extern nodeid_t pxm_to_node(unsigned int pxm);
-extern unsigned int numa_node_to_arch_nid(nodeid_t n);
 
 #define ZONE_ALIGN (1UL << (MAX_ORDER+PAGE_SHIFT))
 
-extern bool numa_disabled(void);
 extern nodeid_t setup_node(unsigned int pxm);
 extern void srat_detect_node(int cpu);
 
@@ -22,7 +20,6 @@ extern void init_cpu_to_node(void);
 #define arch_want_default_dmazone() (num_online_nodes() > 1)
 
 void srat_parse_regions(paddr_t addr);
-extern u8 __node_distance(nodeid_t a, nodeid_t b);
 unsigned int arch_get_dma_bitsize(void);
 
 #endif
diff --git a/xen/include/xen/dt-numa.h b/xen/include/xen/dt-numa.h
new file mode 100644
index 0000000000..e369fe313d
--- /dev/null
+++ b/xen/include/xen/dt-numa.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef XEN_DT_NUMA_H
+#define XEN_DT_NUMA_H
+
+#define numa_node_to_dt_nid(n)  (n)
+
+#endif /* XEN_DT_NUMA_H */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/include/xen/numa.h b/xen/include/xen/numa.h
index 9dd4b4941e..8ef22b1086 100644
--- a/xen/include/xen/numa.h
+++ b/xen/include/xen/numa.h
@@ -38,6 +38,10 @@ extern cpumask_t     node_to_cpumask[];
 #define parent_node(node)       (node)
 #define node_to_cpumask(node)   node_to_cpumask[node]
 
+#if !defined(arch_want_default_dmazone)
+#define arch_want_default_dmazone() (num_online_nodes() > 1)
+#endif
+
 struct node {
     paddr_t start, end;
 };
@@ -53,11 +57,14 @@ extern void numa_init_array(void);
 extern void numa_set_node(unsigned int cpu, nodeid_t node);
 extern void numa_initmem_init(unsigned long start_pfn, unsigned long end_pfn);
 extern void numa_fw_bad(void);
+extern bool numa_disabled(void);
 
 extern int arch_numa_setup(const char *opt);
 extern bool arch_numa_unavailable(void);
 extern bool arch_numa_disabled(void);
 extern void setup_node_bootmem(nodeid_t nodeid, paddr_t start, paddr_t end);
+extern unsigned int numa_node_to_arch_nid(nodeid_t n);
+extern uint8_t __node_distance(nodeid_t a, nodeid_t b);
 
 static inline void clear_node_cpumask(unsigned int cpu)
 {
@@ -143,6 +150,7 @@ extern mfn_t first_valid_mfn;
 #define node_present_pages(nid) total_pages
 #define node_start_pfn(nid) mfn_x(first_valid_mfn)
 #define __node_distance(a, b) 20
+#define numa_disabled() true
 
 static inline nodeid_t mfn_to_nid(mfn_t mfn)
 {
-- 
2.43.0


