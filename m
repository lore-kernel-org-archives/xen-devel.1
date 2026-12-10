Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40562606A6A5
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RSNdUJ58
Received: from list by lists.xenproject.org with outflank-mailman.1522517.1709635 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQH-0007Tl-Fr; Thu, 10 Dec 2026 16:55:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522517.1709635; Thu, 10 Dec 2026 16:55:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQH-0007Te-D4; Thu, 10 Dec 2026 16:55:13 +0000
Received: by outflank-mailman (input) for mailman id 1522517;
 Thu, 10 Dec 2026 16:55:12 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbhQF-0007TS-Mu
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:55:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhQE-00Dl0c-62
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:55:10 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad966-8faa-0a2a0a5109dd-0a2a4508873a-16
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:09 +0100
Received: from [52.101.46.30]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad96b-f659-0a2a45080019-34652e1e74a2-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:09 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SA3PR12MB9131.namprd12.prod.outlook.com
 (2603:10b6:806:395::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:55:04 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 16:55:03 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=izz57BqlhkXQERRg6EOedgD1yy56kiGgm+HlAJBt2J1KMyT79W2tV+fp53Gu/p47j90HLnY2AF5hpdFbpotiXej149cGyfDXqwPsulNgnBulcL50mtnbQbKswOQUfMewDG0+8u1OUH0xO0xV5hkwoXe1wXj+gYWFjq2hOaeZQH6e0rmJChCAo7xGESnADYM+JqQuMovlBzAnRzMfPhYl/kFgFsj4BLkCtZ6p3Mjhhc49LH5jpcAB5H7nnl4nGgHEVcquMtFWyNueqDXlCl70UO09lp7i9bBIk3sAQvhEp7T3VXWBhE7ZEmO/jXt4a5ro1e3wqi3ljndiQXX/S1yc/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=koTtNWk4Z7MTQlKa+EYNV0koD4AfgWEFgXa/5ccMAzs=;
 b=qChgTGF/Wh5pczpPKDBGC1NnUBmh5tG0jgiNeDwACKqaQDqO9Ahx4WFrtaPQZ82gyjiQfCiEJQu2hN7IPiiuCvlAZneXmGu7E7fy7q7k8CHstCv+5PKL2Wr8XRNJmavE0hVW/FHkw7RURpXuK4OPP0JzurYgu9rvDmAz7y9CtGPzZt2JBP17oZ3lk4pZGTTXojkP5wpt3tAOCjhSV1+eWS1kTJzQBU4lT0iZeLVUJhn6mbHj5Nuw12jgnEpIGp+CaIXvOSHsSti2JaYL7NVcpe6bZogL5YmVvWFMTgZnXo7utQ0bSV/6Y4USbOj6aD9S2TYEzi3TligdxF+bmgo8Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=koTtNWk4Z7MTQlKa+EYNV0koD4AfgWEFgXa/5ccMAzs=;
 b=RSNdUJ58X4h5Ggn7wqabqUUAJ+bXyYyRZmaw7yBfftYe7KrmaaOrpRpj6odHQ434uvpG3jGaYPBHC2kr/8H3LtrDJgdpPdFT7ZylESR58aU7jR4/if21CtNixzjIhQO7t+HskzXJxZguGfA92luLTOfhtJOtXXjY0X+wNdOm21c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>
Subject: [XTF][PATCH 1/4] Add a test exercising the hypervisor's p2m through the memory operations
Date: Thu, 10 Dec 2026 17:54:00 +0100
Message-ID: <20261210165403.49679-2-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210165403.49679-1-roger.pau@amd.com>
References: <20261210165403.49679-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0041.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::16) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SA3PR12MB9131:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c07d93f-8a6e-46c8-b044-08df56de5623
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022115727099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|11063799006|5023799004|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	gatApJy6PyNzjipwyPKSJEinJo6i7a8ILGFjdpin6A4JoRw9RaEEDk8ciSYNxowWLK7d+HnHZSiW0HXrhuzIs21qLa4D1Y4VJmHD7Njwi4UUK5XqFdoxrJO6eQVy0oh5ep+b4bMuXh0olAcriYnL1Wsdh+Br+dLsurwQg9m6AXKhumC4jkxrmweOlLrTMSaOutWx86w5QVcKadBseLI9KIqlxLq3eL5ASuT8gtQIIGOhpmA7lEG6QbMDF90J45mq9AvU7K1BEmmSLx+7kYiS16ZbotWbjJNrxb77OGnkjl63bFiYT73yQjICMOnUd5e31y6IfwDAYTx4xHJztuEIjKnWrAjBii5b1808x/qh+lT1KS0IQ3lSfW4J/j2CkaNwo5WIaBV4gpp5yu/5KTfxY0KUJwh2E8ESsCADPSKebheDhV3ssk/hCKcr2L/qoQc0Xry1fDTVHeCJd6zBWMl7IhcaYwIQ52fkwjAAH/+2e9FQcHDCZTyIFtJ+oyTx1lmwt1F/uy8B0uEBOjosYfKaSyp6tPWc64aYU2IBMGDguMuJOLzHjzEYj2gQJTg7aQTCA53vym0t3TtRADAS3bhqojgm/KpIGXVV9bTrcZROHqvmjJEgAGlUhLxxHF0vyIN/hilCX1FFSp7Q6f8WTRryQhbg90HrTeuMm+Q8dIK6Cvs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(11063799006)(5023799004)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UdSzPp3B9bma/TLF/XRZCKP8obcOhs5dQFG2n5cyCP3JkTBiMsjzJJopPmaN?=
 =?us-ascii?Q?ggamCRL9ZvThfitcXG8FIifao2bX+1PsvegaS3oK2XggVd0uLtInBGaNRk7+?=
 =?us-ascii?Q?R9uhYf/AGSAKbIs6jljSTyUHRzMSuTJX3h6258GVBlno4i5u5gwMJZYFWC99?=
 =?us-ascii?Q?9BfGS18Mi44m0Z+B+bVtHVqDDGHObwhhVZ5ABINN8xIuNnnvTJrk0sq7Jk8E?=
 =?us-ascii?Q?kyQk6czqr+qU7lOZjGtHEihbJ+/z1f//Lys+UqfMhN9Kj4PBeSR7nO/jX1DM?=
 =?us-ascii?Q?A1On8YlQxOKg05tf8vJR3Rj87BQCXG0Yr7IluTpGeQFYRaoiwumd7WxQTXTA?=
 =?us-ascii?Q?JSockjdCF6ULKkcIPp0pF37fwblcQITpOctkcMfWTg+yhrbu6hbxc3MwuPQX?=
 =?us-ascii?Q?3rj/2JuRpciNs98MbKcqDgr4MN10jkGX9wADUkBYd+W8LKPFOmZKmuMkvn3m?=
 =?us-ascii?Q?ce7G+cd52xPinW4RH1Nmy2bvPeBZJkWpq1lZasi54siVOSHCz72J1t5jhNGt?=
 =?us-ascii?Q?7kazQ7YsLafWrv57b2pOl96yq+CqPNHPrQ+nTFETvYMSngS9zXSaZ+lcbvQY?=
 =?us-ascii?Q?qZoFJdmU5rDx45O8BNa7nePEMMP5W+Two0TFjADUbqjux2SgY9CnYfT+lE6s?=
 =?us-ascii?Q?tZoImi8c+8vCdSMy1b7BXHsqZbbxBjdW8WdriJUCjSxZMblwYlT75pfTV9ie?=
 =?us-ascii?Q?t9i1w2uF470t9d/GHxTr1e0nak1khCdaeOkHCoEDGNg7wwQmDQf50JqiRFxm?=
 =?us-ascii?Q?nixAp1Zl5InDPDNaZC4pWDrudcsI2un7ykK8q84ybRCwexcmU/s+KmhueKwH?=
 =?us-ascii?Q?GrKziowQ7ctAXM6CPnWOIq1l9FLByTAjpSV8RE5JOseF0RS7KqP64KzG8Djk?=
 =?us-ascii?Q?zEiRXV1SlVdZk6X64FJSlQnx/cgna0SzWNUR+APQhwXIqBRoGeyw9NXIXM0s?=
 =?us-ascii?Q?ddJqIe7foay443OKkLbs2hYF/XC4ZR0CMXVxowod5lxVBJwPkltHwZ6TiiFS?=
 =?us-ascii?Q?wz/5X6rCWbG84NSHlNIonI2LoQ+oqrrVAMQfIw+K0rajCShvJECAloVUmixD?=
 =?us-ascii?Q?vRj09hhDrlbf/ziZSaIaWTMIts4mgN5g0xPY6biKckLiA/MN50i8L+uiBMm1?=
 =?us-ascii?Q?lFX1i30GHnr8eqQzIG0Gm373/4QB/nHtQ5u+AT7XFpoerioGvv3SRjEUiZkz?=
 =?us-ascii?Q?KAcj3jfm4P6uQwwrqNlpLRL9OOr0Kgt1e4SR/ZRT30w67bX9tt+1zydYHkLl?=
 =?us-ascii?Q?BjLWLy5EkjhXjp8Kibti0pIF9d4QzWegsWmN8cCmKCHXM68uBaqBQwuZSRuX?=
 =?us-ascii?Q?J31hmOuD4VOwO9/Va0MJsBfgvvIQpI4FQcSNlaJr7L68BWej50t9KPD9UY7f?=
 =?us-ascii?Q?Xy6d/bgL0QDEolJoQmuowXKVwR5BSXGgniBsGoo6KKIFmPT8bns06qC1PTh8?=
 =?us-ascii?Q?2iTLJKMmuanFPl7z0KC3/bUp+nmoIjAZWW9tUAZm1eDCwr9r595NP7aNLRTA?=
 =?us-ascii?Q?vAkawMc5hVEDvGnK8wkZZNrhDxpMisE9JQBufKDiW/kwMXx5xfE4NvQa9ktC?=
 =?us-ascii?Q?moQnbPZLFm7HrH+wN+ss41I3C3G+EVE5gkPp6IK2+f6AEWnNTm+lUZDpg556?=
 =?us-ascii?Q?QyN8XVIC00TLD4WZvIrbXAKzy86SwmOZden1hEiYQG1KR8+59SgGwT1OyDfs?=
 =?us-ascii?Q?H0Z8+3H3/fpJUSn7jIrrWbhyTpyD8BLYcNBBFbnc7dK/sCSG?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c07d93f-8a6e-46c8-b044-08df56de5623
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:55:03.8887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wcHdHhnl6bJdX8ANtJCuMR07/BXboq3ZDioQa0Z5Wps9WYo5celfsDMjzEDuTZsw/dHGDe4y/EZNpq/arlM4DA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9131
X-purgate-ID: tlsNG-c1860d/1796921709-CEF5F87B-8CDBD51A/0/0
X-purgate-type: clean
X-purgate-size: 12738
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The test changes the second-level page tables of the guest through its
memory operations:

 - Pages are given back and populated again, at 4k and at 2M.  The 2M
   region gets a superpage mapping, which a 4k change then splits, and
   which is made again over the resulting table.
 - Pages are moved between frame numbers.
 - The shared info page and the grant table are mapped and unmapped.
 - The memory types are changed through the MTRRs.  Xen re-calculates
   the mappings for that if the domain has a device or I/O resources
   assigned, and the p2m holds the memory type (EPT).  Otherwise this
   only exercises the emulation of the MTRRs.

The contents of the pages the test keeps are checked throughout.

The test is HVM only, as Xen keeps no p2m for a PV guest.  The 2M region
lies outside the test image, which has to stay below 2M.

XENMEM_remove_from_physmap and its structure are added to the public
header the test uses.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 include/xen/memory.h |   6 +
 tests/p2m/Makefile   |   9 ++
 tests/p2m/main.c     | 312 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 327 insertions(+)
 create mode 100644 tests/p2m/Makefile
 create mode 100644 tests/p2m/main.c

diff --git a/include/xen/memory.h b/include/xen/memory.h
index 8056dd2..8ccfc1d 100644
--- a/include/xen/memory.h
+++ b/include/xen/memory.h
@@ -37,7 +37,13 @@ struct xen_add_to_physmap {
     unsigned long gfn;
 };
 
+struct xen_remove_from_physmap {
+    domid_t domid;
+    xen_pfn_t gpfn;
+};
+
 #define XENMEM_exchange             11
+#define XENMEM_remove_from_physmap  15
 
 struct xen_memory_exchange {
     struct xen_memory_reservation in;
diff --git a/tests/p2m/Makefile b/tests/p2m/Makefile
new file mode 100644
index 0000000..81e8acf
--- /dev/null
+++ b/tests/p2m/Makefile
@@ -0,0 +1,9 @@
+include $(ROOT)/build/common.mk
+
+NAME      := p2m
+CATEGORY  := functional
+TEST-ENVS := hvm64
+
+obj-perenv += main.o
+
+include $(ROOT)/build/gen.mk
diff --git a/tests/p2m/main.c b/tests/p2m/main.c
new file mode 100644
index 0000000..f7db7cf
--- /dev/null
+++ b/tests/p2m/main.c
@@ -0,0 +1,312 @@
+/**
+ * @file tests/p2m/main.c
+ * @ref test-p2m
+ *
+ * @page test-p2m p2m
+ *
+ * Exercise the second-level page tables of the hypervisor (the p2m) through
+ * the memory operations of the guest:
+ *
+ * - Pages are given back and populated again, at 4k and at 2M.  The 2M region
+ *   gets a superpage mapping, which a 4k change then splits, and which is
+ *   made again over the resulting table.
+ * - Pages are moved between frame numbers.
+ * - The shared info page and the grant table are mapped and unmapped.
+ * - The memory types are changed through the MTRRs.  Xen only re-calculates
+ *   the p2m for that if the domain has a device or I/O resources assigned,
+ *   and the p2m holds the memory type (EPT).  Otherwise this only exercises
+ *   the emulation of the MTRRs.
+ *
+ * The contents of the pages the test keeps are checked throughout.
+ *
+ * @see tests/p2m/main.c
+ */
+#include <xtf.h>
+#include <xen/memory.h>
+
+const char test_title[] = "p2m operations";
+
+#define MSR_MTRRphysBase0 0x200
+#define MSR_MTRRphysMask0 0x201
+#define MSR_MTRRdefType   0x2ff
+
+#define NR_PAGES 16
+#define ROUNDS   1000
+
+/* A prime: the bytes checked fall at different offsets in each page. */
+#define CHECK_STRIDE 251
+
+/*
+ * The 4k pages the test works on, a spare page, and a 2M region.  The region
+ * is outside the test image, which has to stay below 2M.  It is reached
+ * through the identity mapping of the environment.
+ */
+static uint8_t pages[NR_PAGES][PAGE_SIZE] __page_aligned_bss;
+static uint8_t spare[PAGE_SIZE] __page_aligned_bss;
+#define REGION_PADDR MB(32)
+#define REGION_SIZE  MB(2)
+static uint8_t *const region = _p(REGION_PADDR);
+
+static int memop(unsigned int cmd, unsigned long *gfns, unsigned int nr,
+                 unsigned int order)
+{
+    struct xen_memory_reservation mr = {
+        .extent_start = gfns,
+        .nr_extents = nr,
+        .extent_order = order,
+        .domid = DOMID_SELF,
+    };
+
+    return hypercall_memory_op(cmd, &mr);
+}
+
+static int move_gfn(unsigned long from, unsigned long to)
+{
+    struct xen_add_to_physmap xatp = {
+        .domid = DOMID_SELF,
+        .space = XENMAPSPACE_gmfn,
+        .idx = from,
+        .gfn = to,
+    };
+
+    return hypercall_memory_op(XENMEM_add_to_physmap, &xatp);
+}
+
+static bool check_fill(const uint8_t *p, size_t size, uint8_t val)
+{
+    size_t i;
+
+    for ( i = 0; i < size; i += CHECK_STRIDE )
+        if ( p[i] != val )
+            return false;
+
+    return p[size - 1] == val;
+}
+
+/* Each page holds a value of its own, so a page in the wrong place shows. */
+static uint8_t page_fill(unsigned int i)
+{
+    return i + 1;
+}
+
+/* 4k: give pages back, take them again, move them around. */
+static bool test_4k(void)
+{
+    unsigned long gfns[NR_PAGES], spare_gfn = virt_to_gfn(spare);
+    /* The spare page holds a value none of the other pages has. */
+    const uint8_t spare_fill = 0xa5;
+    unsigned int round, i;
+
+    for ( i = 0; i < NR_PAGES; i++ )
+    {
+        gfns[i] = virt_to_gfn(pages[i]);
+        memset(pages[i], page_fill(i), PAGE_SIZE);
+    }
+
+    for ( round = 0; round < ROUNDS; round++ )
+    {
+        unsigned int n = (round % NR_PAGES) + 1;
+        int rc;
+
+        rc = memop(XENMEM_decrease_reservation, gfns, n, 0);
+        if ( rc != (int)n )
+            return xtf_failure("Fail: round %u: decrease %u -> %d\n",
+                               round, n, rc), false;
+
+        rc = memop(XENMEM_populate_physmap, gfns, n, 0);
+        if ( rc != (int)n )
+            return xtf_failure("Fail: round %u: populate %u -> %d\n",
+                               round, n, rc), false;
+
+        for ( i = 0; i < n; i++ )
+            memset(pages[i], page_fill(i), PAGE_SIZE);
+
+        /* Move the spare page to page n - 1, and back. */
+        memset(spare, spare_fill, PAGE_SIZE);
+        rc = move_gfn(spare_gfn, gfns[n - 1]);
+        if ( rc )
+            return xtf_failure("Fail: round %u: move -> %d\n", round, rc),
+                   false;
+
+        if ( !check_fill(pages[n - 1], PAGE_SIZE, spare_fill) )
+            return xtf_failure("Fail: round %u: moved page reads %#x\n",
+                               round, pages[n - 1][0]), false;
+
+        rc = move_gfn(gfns[n - 1], spare_gfn);
+        if ( rc )
+            return xtf_failure("Fail: round %u: move back -> %d\n",
+                               round, rc), false;
+
+        rc = memop(XENMEM_populate_physmap, &gfns[n - 1], 1, 0);
+        if ( rc != 1 )
+            return xtf_failure("Fail: round %u: repopulate -> %d\n",
+                               round, rc), false;
+
+        memset(pages[n - 1], page_fill(n - 1), PAGE_SIZE);
+
+        for ( i = n; i < NR_PAGES; i++ )
+            if ( !check_fill(pages[i], PAGE_SIZE, page_fill(i)) )
+                return xtf_failure("Fail: round %u: page %u reads %#x\n",
+                                   round, i, pages[i][0]), false;
+    }
+
+    return true;
+}
+
+/*
+ * 2M: make a superpage mapping, split it with a 4k change, and make it again
+ * over the resulting table.
+ */
+static bool test_2m(void)
+{
+    unsigned long gfn = virt_to_gfn(region), inner = gfn + 123;
+    /* One value per stage, so that contents left from an earlier one show. */
+    const uint8_t first_fill = 0x5a, second_fill = 0x3c, third_fill = 0xc3;
+    unsigned int i;
+    int rc;
+
+    memset(region, first_fill, REGION_SIZE);
+
+    /* Give the 512 pages back one by one, then populate the region at once. */
+    for ( i = 0; i < 512; i++ )
+    {
+        unsigned long g = gfn + i;
+
+        rc = memop(XENMEM_decrease_reservation, &g, 1, 0);
+        if ( rc != 1 )
+            return xtf_failure("Fail: 2M: decrease page %u -> %d\n", i, rc),
+                   false;
+    }
+
+    rc = memop(XENMEM_populate_physmap, &gfn, 1, 9);
+    if ( rc != 1 )
+        return xtf_failure("Fail: 2M: populate order 9 -> %d\n", rc), false;
+
+    memset(region, second_fill, REGION_SIZE);
+    if ( !check_fill(region, REGION_SIZE, second_fill) )
+        return xtf_failure("Fail: 2M: region reads %#x\n", region[0]), false;
+
+    /* Give back and populate one page in the middle: the superpage splits. */
+    rc = memop(XENMEM_decrease_reservation, &inner, 1, 0);
+    if ( rc != 1 )
+        return xtf_failure("Fail: 2M: decrease inner -> %d\n", rc), false;
+
+    rc = memop(XENMEM_populate_physmap, &inner, 1, 0);
+    if ( rc != 1 )
+        return xtf_failure("Fail: 2M: populate inner -> %d\n", rc), false;
+
+    memset(region + 123 * PAGE_SIZE, second_fill, PAGE_SIZE);
+    if ( !check_fill(region, REGION_SIZE, second_fill) )
+        return xtf_failure("Fail: 2M: split region reads %#x\n",
+                           region[123 * PAGE_SIZE]), false;
+
+    /* Give the whole region back, and populate it as a superpage again. */
+    rc = memop(XENMEM_decrease_reservation, &gfn, 1, 9);
+    if ( rc != 1 )
+        return xtf_failure("Fail: 2M: decrease order 9 -> %d\n", rc), false;
+
+    rc = memop(XENMEM_populate_physmap, &gfn, 1, 9);
+    if ( rc != 1 )
+        return xtf_failure("Fail: 2M: repopulate order 9 -> %d\n", rc), false;
+
+    memset(region, third_fill, REGION_SIZE);
+    if ( !check_fill(region, REGION_SIZE, third_fill) )
+        return xtf_failure("Fail: 2M: new region reads %#x\n", region[0]),
+               false;
+
+    return true;
+}
+
+/* Map frames of the hypervisor at a gfn of ours, and unmap them. */
+static bool test_mapspaces(void)
+{
+    unsigned long gfn = virt_to_gfn(spare);
+    struct xen_add_to_physmap xatp = {
+        .domid = DOMID_SELF,
+        .idx = 0,
+        .gfn = gfn,
+    };
+    struct xen_remove_from_physmap xrfp = {
+        .domid = DOMID_SELF,
+        .gpfn = gfn,
+    };
+    static const unsigned int spaces[] = {
+        XENMAPSPACE_shared_info, XENMAPSPACE_grant_table,
+    };
+    unsigned int i;
+    int rc;
+
+    for ( i = 0; i < ARRAY_SIZE(spaces); i++ )
+    {
+        xatp.space = spaces[i];
+        rc = hypercall_memory_op(XENMEM_add_to_physmap, &xatp);
+        if ( rc )
+            return xtf_failure("Fail: map space %u -> %d\n", spaces[i], rc),
+                   false;
+
+        /* The frame is readable: nothing to check in it. */
+        (void)ACCESS_ONCE(spare[0]);
+
+        rc = hypercall_memory_op(XENMEM_remove_from_physmap, &xrfp);
+        if ( rc )
+            return xtf_failure("Fail: unmap space %u -> %d\n", spaces[i], rc),
+                   false;
+    }
+
+    /* Populate our page again. */
+    rc = memop(XENMEM_populate_physmap, &gfn, 1, 0);
+    if ( rc != 1 )
+        return xtf_failure("Fail: repopulate spare -> %d\n", rc), false;
+
+    memset(spare, 0, PAGE_SIZE);
+
+    return true;
+}
+
+/*
+ * Memory types: set a variable range MTRR over the 2M region and clear it,
+ * then disable and enable the default type.  Xen re-calculates the mappings
+ * if the domain has a device or I/O resources assigned, and the p2m holds the
+ * memory type (EPT).
+ */
+static bool test_mtrr(void)
+{
+    uint64_t def = rdmsr(MSR_MTRRdefType), base = rdmsr(MSR_MTRRphysBase0);
+    uint64_t mask = rdmsr(MSR_MTRRphysMask0);
+    unsigned long paddr = virt_to_gfn(region) << PAGE_SHIFT;
+    const uint8_t fill = 0x69;
+
+    /* Make the region uncacheable, write to it, and restore it. */
+    wrmsr(MSR_MTRRphysBase0, paddr | 0 /* UC */);
+    wrmsr(MSR_MTRRphysMask0, (~(MB(2) - 1) & ((1ULL << 36) - 1)) | (1u << 11));
+    memset(region, fill, PAGE_SIZE);
+    wrmsr(MSR_MTRRdefType, def & ~(1u << 11));
+    memset(region + PAGE_SIZE, fill, PAGE_SIZE);
+    wrmsr(MSR_MTRRdefType, def);
+    wrmsr(MSR_MTRRphysMask0, mask);
+    wrmsr(MSR_MTRRphysBase0, base);
+
+    if ( !check_fill(region, 2 * PAGE_SIZE, fill) )
+        return xtf_failure("Fail: MTRR: region reads %#x\n", region[0]),
+               false;
+
+    return true;
+}
+
+void test_main(void)
+{
+    if ( !test_4k() || !test_2m() || !test_mapspaces() || !test_mtrr() )
+        return;
+
+    xtf_success("Success\n");
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
-- 
2.47.3


