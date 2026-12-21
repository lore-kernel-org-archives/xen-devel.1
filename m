Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEB8606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=TlE8IRXu
Received: from list by lists.xenproject.org with outflank-mailman.1543852.1719170 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSn-0000Ow-6e; Mon, 21 Dec 2026 11:21:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543852.1719170; Mon, 21 Dec 2026 11:21:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSm-0000NW-Ux; Mon, 21 Dec 2026 11:21:56 +0000
Received: by outflank-mailman (input) for mailman id 1543852;
 Mon, 21 Dec 2026 11:21:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSk-000055-Fm
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSi-0057qz-RX
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:52 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc9-bab6-0a2a0a5309dd-0a2a4509e2e0-18
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:52 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bce-be1a-0a2a45090019-3465e578ce35-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:52 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:48 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:48 +0000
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
 b=Aw8jCY80QU1qvlIoC29/2O91OfoD+5q1SILQGas8Ooo0pGtj9qu6VkutkDTtah/jkEfjUO9rvh9EWdt85wiQQ9qvJgoW4MZA0cQypIulhBri5XUTKro9RAG6ACYWUyfZeUFO7rmmrlKwQHn6Oej9dh08LT76mDMr+gr6oYQWCXlwoxAQ5poL0OJ5+BkHp55m0VPmtnrBxOD7Nx/hptdQuPMAD7/a9F1kDGFBOW7pTnG066iYSuwi0i/2cEzrHzsVVc/rPAaui8mSquuaANDKdutbaqFd7p9Ghk1CiT/8Au5ZreHOkUlo7p2YJWR1C4oD7reYYpDfKflA4Yem10seHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y3EKYg2lDu08rKlk1hFdbkZwaBjZs+WFzfnp/+/C66M=;
 b=HgNbxL2NkRg0DvkD7i9LcYzROqxH7PTFYeIkkXKBAHBa3nEX1ExxlAo1+ykEtJCuJE5btIQm3AJZtRcmtwocWzwKb5iLISxk7Ps5BlKLeHrAAa995DJEgQRBkYPMzi6Z721a9SZS1TZpx90EIxxqR8UgXaXoklzPEyhm7JMvsdyDCtv5FMxoqtGqZciDRVLB5fkKlCS7GNT6RJS1uJnIO/Zs3JNuxFDbD+MPKu5GqMMcr6dWKExY3Q8eW/hVL/cmSKH6b5chb5w0c68YjzCxTrtgLZHwHIFF4q1LP1H5e44k7qDtne8/gFDRgkWixCJ7l56RTTLq56cqFc0t6u4Q3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y3EKYg2lDu08rKlk1hFdbkZwaBjZs+WFzfnp/+/C66M=;
 b=TlE8IRXutRGVt1QO8mkFgkGD367crxAhokxdx+7I2NSgrrqqPpHqr+LH2aD3iX4Aihg3pBefw5km3W9S+dxddkITyQ1WfvOmwsuKc9JLaRUwFM/W98W5Dpp4+UYqNpZBeZMl0u716KOh9MarnpHCJaXsfrTv8Fp11TPDr9Fz69A=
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
Subject: [PATCH v4 05/30] xen/device-tree: Read NUMA node distance from Device Tree 'distance-map'
Date: Mon, 21 Dec 2026 20:20:41 +0900
Message-ID: <20261221112107.338468-6-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0118.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::14) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 12e0f897-409e-4ccf-3a0e-08df5f54967f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|56012099006|261102123227099003|260925022911599003|260925021311599003|260925021911599003;
X-Microsoft-Antispam-Message-Info:
	JQHXDF0wuAwg5k1oeqvmj7fgWKwKK3ECU5An2RfPIRnEY2G4qhl2mqb3v5mFkGNF4Wwi253+HTfyrzkwAcCiWsK3h/fxuW7G7KZUtO2JgYAMU8Ry4bO9anSSHli3LZ/wTIITkUBb6cHk/GKpJdm91lVtKOOeh2irrJJTE3ewA8L6xHDAwIL81nH36f0D5OA8LMmQvQbhchZ5fE9iL0f0yLx6giBL0nvsXmD2LvGQV8S1eXGB/X1qjdCWvYH0iuqwV9KnQitg5Vy+HflVlmBvTTmv6XvaIk0VKhlKHd3OHb9BI5wnn3sqTkPkuICfkh/2v8wGkWZS+QE+sJ8ZY3KzQZJwH7uuvx6S86r175MD56AajiKfGskhRfR77R9JiNu8i1EVPawH1Xk/xXSvH7rx4GVH/3RaZwrqhJHMrZGAcEnpgbGcTjlcNHyCHQNSDI6e0wOF8KQZEg768xUg3LDSK+R8sYN9VAdFvWs0xBcSHaGg1rzAIdK5TSeKAKJB/bTdLfNeNaAWIu9mk8EFR/3519CwL2pqx4iaXazsiPwwGL8efXVn091ruls6zIxgumdBglRyJKQk3oHS1oLxbOFak9/cX45yjLrN5sB+Txe+150xYxR6mKroT95LGJnGZ6zItrA824UO5de9VImS8uWHkqTDXQAHJR+okbEomCn8p74=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003)(260925022911599003)(260925021311599003)(260925021911599003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vL0qaw9hide4o9wXDR+ovmW89YghdGj7wSdKdv4oORAiZJjw15L/6pSE/Gmc?=
 =?us-ascii?Q?pVkIh17pByNcVf1MdcF4/VYtt3TQoyWH5YWI0HCxaS1Lr/uvpc6Kk0uYhCrw?=
 =?us-ascii?Q?5oymztSLnGzrvMdvbeQvxRrQlT3GADW+dtIp1g1TYIh1MgaywtCL04LvznSC?=
 =?us-ascii?Q?IS8XssP8F8Dn+cLFSgB6O9/yikujZKqYKA0bqmeXZ82tV1TJPZj4yYl5deF1?=
 =?us-ascii?Q?Sf2KDEVUoSfLI8zfJB0DhLNMsHpFyX9fBLcRw59SwTcfqgas5ap0ML7KMvNZ?=
 =?us-ascii?Q?8I6/1GqYspIIXIrD25Jd7SnTXLWhR7xr7xln/n00HU6ddIsrGVjAWJUwiy4K?=
 =?us-ascii?Q?13RA6vRsgeMoSYgvXuD9oNALCDrbWETZAyjSb1KhthPGeOvO/+dG0xCTYxe/?=
 =?us-ascii?Q?blSBl4OrWlZ539EE3Ne+7Zbz5lnsl9p951wHeOoO9Tc65tXv1te3wmjqZyzZ?=
 =?us-ascii?Q?U4bgYB/uxRWmGyBSt4cj0F0LbH0quOol2rp9wCY16SdNMRResb7bSdW8PP+G?=
 =?us-ascii?Q?ghF8W0Xis3vEOBF19FY0Bmd8DAehZshJi+4fdgK4TLVRWvz6vbYq/0VD65qQ?=
 =?us-ascii?Q?HOQYKx0Gj6jlKLvTntMehltBPOWR7H9X4NRt2h2ZP6hSED/uIU6RQeZQv/WZ?=
 =?us-ascii?Q?ADGtYZIZnrcZQ2Q+Fz3bsQbCK59/lMZD0UaGKrrqu07kD3MdgQ2S42Qz2HY1?=
 =?us-ascii?Q?dBc6wDMWTtin3Gr+lSKxjlwbFb9O3/iGEJCdQC1rw+fDvwQFd062VVSI8qDv?=
 =?us-ascii?Q?I5eUz3l0Ru9QNcRrsZCHqOvjuMKhMrQ78WC05ZhjdhVh4Hi+W5jV6YjE6FRN?=
 =?us-ascii?Q?79NMZrPLsfuJxNaNKZDYgE5z82Jg37dnfS4g4gIRqdiT2xIgYUKJmNNEwHB+?=
 =?us-ascii?Q?NbYQZ9DyxEa84SpdCF9M7Qb/O+HrYeElD2IRhHbAXDxLkgOVDrCHxN6VeQKw?=
 =?us-ascii?Q?YE8LLA5Twpd6hp+H2e7i2IlkU7tHmPLbZP+jY6Na7caDWzKAyQKAtXZWq3DM?=
 =?us-ascii?Q?B7vHlfIQum+L6x7vNmuJ4rPSR3Enu2Zw68V6saUZdqmQ8+9wG+xl61W8RHMm?=
 =?us-ascii?Q?ogkzBLLCZGFiFqYtU7NaWKVInqVmwwT9+aCSwDAM+bdGU4CTcZAGuoGGMAJs?=
 =?us-ascii?Q?hJb3NYolnDIX3ZssQvpqvh3glh/GexqPRrfaqCrCBhxWIbeAHZ1jXGG7gevr?=
 =?us-ascii?Q?xy8+XrT//DELtz7jMEZ+FQbB1pYzLab5gaFF3TH4tjPmAGwTkmZdPRX1/kpu?=
 =?us-ascii?Q?s+O8vKxE7icMFlMoV5w/fDejk2p7kboEYN8RegUgsi2++KoxwOSTqwbJXFxO?=
 =?us-ascii?Q?wZqjWLatVyVO9ACku7wdX+r0BosBMSQCjwcaLt4nFDEi4crw/RrM6qP9si3Q?=
 =?us-ascii?Q?GmypW9mbzPrvjDhq9lbrErNiUMVlFRvH/YE5Dn9s+TH9itjUVSfUymzuwtaB?=
 =?us-ascii?Q?2Z6Sk1AcTd+Qm2J9PmdkosQBP/AcPB19fvUprc3WmjOepwD1bP1523XBn8H3?=
 =?us-ascii?Q?FJhs9MN51qy8CIthCgjP5zcX60IQmKor0WLmRNFhhycoB5wxZJm4cu3fxgfk?=
 =?us-ascii?Q?dvFj4plassUKEqNakjm4AeejjxMhXIAWBrBpm57SAyIvgBoR9HOm0Sf75IUj?=
 =?us-ascii?Q?J3G+o/IrMsOWFAgY8UF+1P/Qg/vblvUQrTti6M6tb4EV3SbHafT2Hcp8nvcy?=
 =?us-ascii?Q?CDpPMiqPor3FGkRqK3rG8zWLh+OMZAIj9oge5Y6IRXp8zq+sYxJU0PovZsg9?=
 =?us-ascii?Q?4PsIErAoST/SI8Nt9dPLhj3v5clU+fB6yudE0z5aWZk4dBYDHQIgc7rKjm2P?=
X-MS-Exchange-AntiSpam-MessageData-1: HoSDLfovoBUQag==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 12e0f897-409e-4ccf-3a0e-08df5f54967f
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:41.7438
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LwKVPlbxT00GWy6/AdXFT6ZwExwTKVLoCLVKGA+rUMQRGynsab7Xg9Dj4onfoh9nRurcCWBDxOVgjYLThN/+EQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-bad1c0/1797852112-3B6D2034-C6B00529/0/0
X-purgate-type: clean
X-purgate-size: 8273
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the distance between NUMA nodes from the Device Tree's
'distance-map' node.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Dispatch to `dt_numa_parse_distance_map_v1()` on `numa-distance-map-v1`
  in `dt_numa_distance_table_init()` to prepare for a future
  `numa-distance-map-v2` binding.
- Do not log an error when a `distance-map` node is absent from the
  Device Tree.

 xen/arch/arm/numa.c           |  5 ---
 xen/arch/arm/setup.c          |  2 ++
 xen/common/Makefile           |  1 +
 xen/common/device-tree/numa.c | 59 +++++++++++++++++++++++++++++++
 xen/common/gen-numa.c         | 66 +++++++++++++++++++++++++++++++++++
 xen/include/xen/dt-numa.h     |  2 ++
 xen/include/xen/numa.h        |  7 ++++
 7 files changed, 137 insertions(+), 5 deletions(-)
 create mode 100644 xen/common/gen-numa.c

diff --git a/xen/arch/arm/numa.c b/xen/arch/arm/numa.c
index d3a332fb5d..145f38cb04 100644
--- a/xen/arch/arm/numa.c
+++ b/xen/arch/arm/numa.c
@@ -22,11 +22,6 @@ unsigned int numa_node_to_arch_nid(nodeid_t n)
     return numa_node_to_dt_nid(n);
 }
 
-uint8_t __node_distance(nodeid_t a, nodeid_t b)
-{
-    return 10;  /* temporary */
-}
-
 int __init arch_numa_setup(const char *opt)
 {
     /* parse "numa=" option */
diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
index f55c259cb1..0746ebea7d 100644
--- a/xen/arch/arm/setup.c
+++ b/xen/arch/arm/setup.c
@@ -364,6 +364,8 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
         device_tree_flattened = NULL;
     }
 
+    numa_distance_table_init();
+
     init_IRQ();
 
     platform_init();
diff --git a/xen/common/Makefile b/xen/common/Makefile
index 25a9feef10..fcbf329316 100644
--- a/xen/common/Makefile
+++ b/xen/common/Makefile
@@ -17,6 +17,7 @@ obj-y += domid.o
 obj-$(CONFIG_HAS_SHARED_INFO) += event_2l.o
 obj-y += event_channel.o
 obj-$(CONFIG_EVTCHN_FIFO) += event_fifo.o
+obj-$(CONFIG_GENERIC_NUMA) += gen-numa.o
 obj-$(CONFIG_GRANT_TABLE) += grant_table.o
 obj-y += gzip/
 obj-$(CONFIG_HYPFS) += hypfs.o
diff --git a/xen/common/device-tree/numa.c b/xen/common/device-tree/numa.c
index a3e61d4c64..5094fbe92f 100644
--- a/xen/common/device-tree/numa.c
+++ b/xen/common/device-tree/numa.c
@@ -3,10 +3,69 @@
 #include <xen/bootinfo.h>
 #include <xen/bootfdt.h>
 #include <xen/device_tree.h>
+#include <xen/errno.h>
 #include <xen/init.h>
 #include <xen/libfdt/libfdt.h>
+#include <xen/nodemask.h>
 #include <xen/numa.h>
 
+/*
+ * Derived from Linux kernel 7.0's $drivers/of/of_numa.c
+ * Parse the '/distance-map' node from the flattened device tree
+ * and extract the 3-tuple triplets <node-a, node-b, distance>.
+ */
+static void __init dt_numa_parse_distance_map_v1(const void *fdt, int node)
+{
+    const struct fdt_property *prop;
+    const __be32 *matrix;
+    int len = 0;
+    unsigned int entry_count;
+    unsigned int i;
+
+    prop = fdt_get_property(fdt, node, "distance-matrix", &len);
+    if ( !prop || len <= 0 )
+    {
+        return;
+    }
+
+    matrix = (const __be32 *)prop->data;
+    entry_count = len / sizeof(*matrix);
+
+    if ( entry_count % 3 )
+    {
+        printk(XENLOG_WARNING "Invalid distance-matrix\n");
+        return;
+    }
+
+    for ( i = 0; i + 2 < entry_count; i += 3 )
+    {
+        unsigned int nodea, nodeb, distance;
+
+        nodea = dt_next_cell(1, &matrix);
+        nodeb = dt_next_cell(1, &matrix);
+        distance = dt_next_cell(1, &matrix);
+
+        numa_set_distance(nodea, nodeb, distance);
+
+        /* Set default distance of node B->A same as A->B */
+        if ( nodeb > nodea )
+            numa_set_distance(nodeb, nodea, distance);
+    }
+}
+
+void __init dt_numa_distance_table_init(void)
+{
+    const void *fdt = device_tree_flattened;
+    int node;
+
+    node = fdt_path_offset(fdt, "/distance-map");
+    if ( node < 0 )
+        return;
+
+    if ( fdt_node_check_compatible(fdt, node, "numa-distance-map-v1") == 0 )
+        dt_numa_parse_distance_map_v1(fdt, node);
+}
+
 /*
  * Initialize memory affinity by registering bootinfo memory banks into Xen's
  * NUMA subsystem.
diff --git a/xen/common/gen-numa.c b/xen/common/gen-numa.c
new file mode 100644
index 0000000000..0f887c01cd
--- /dev/null
+++ b/xen/common/gen-numa.c
@@ -0,0 +1,66 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Derived from Linux kernel 7.0's $mm/numa_memblks.c
+ */
+
+#include <xen/acpi.h>
+#include <xen/dt-numa.h>
+#include <xen/init.h>
+#include <xen/nodemask.h>
+#include <xen/numa.h>
+#include <xen/xvmalloc.h>
+
+static uint8_t *__ro_after_init numa_distance;
+
+uint8_t __node_distance(nodeid_t from, nodeid_t to)
+{
+    const unsigned int nr_nodes = last_node(node_online_map) + 1;
+
+    /* Out-of-bounds or invalid nodes */
+    if ( from >= nr_nodes || to >= nr_nodes )
+        return NUMA_NO_DISTANCE;
+
+    if ( numa_distance )
+        return numa_distance[from * nr_nodes + to];
+
+    return from == to ? NUMA_LOCAL_DISTANCE : NUMA_REMOTE_DISTANCE;
+}
+
+void __init numa_set_distance(unsigned int from, unsigned int to,
+                              unsigned int distance)
+{
+    const unsigned int nr_nodes = last_node(node_online_map) + 1;
+
+    if ( (from == to && distance != NUMA_LOCAL_DISTANCE) ||
+         (from != to && distance <= NUMA_LOCAL_DISTANCE) ||
+         distance > NUMA_NO_DISTANCE || from >= nr_nodes || to >= nr_nodes )
+        printk(XENLOG_WARNING "Invalid distance[node%u -> node%u] = %u\n",
+               from, to, distance);
+    else if ( numa_distance )
+        numa_distance[from * nr_nodes + to] = distance;
+}
+
+void __init numa_distance_table_init(void)
+{
+    const unsigned int nr_nodes = last_node(node_online_map) + 1;
+    unsigned int i, j;
+
+    numa_distance = xvmalloc_array(uint8_t, nr_nodes, nr_nodes);
+    if ( !numa_distance )
+    {
+        printk(XENLOG_ERR
+               "Failed to allocate memory for numa distance-map table\n");
+        return;
+    }
+
+    /* Fill with the default distances */
+    for ( i = 0; i < nr_nodes; i++ )
+        for ( j = 0; j < nr_nodes; j++ )
+            numa_distance[i * nr_nodes + j] =
+                i == j ? NUMA_LOCAL_DISTANCE : NUMA_REMOTE_DISTANCE;
+
+    if ( acpi_disabled )
+        dt_numa_distance_table_init();
+    else
+        ; /* TODO: Initialize the distance-map table with ACPI SLIT */
+}
diff --git a/xen/include/xen/dt-numa.h b/xen/include/xen/dt-numa.h
index 6f9fc762dd..6acb18ca25 100644
--- a/xen/include/xen/dt-numa.h
+++ b/xen/include/xen/dt-numa.h
@@ -8,10 +8,12 @@
 #ifdef CONFIG_DEVICE_TREE_NUMA
 
 void dt_numa_memory_affinity_init(void);
+void dt_numa_distance_table_init(void);
 
 #else /* CONFIG_DEVICE_TREE_NUMA */
 
 static inline void dt_numa_memory_affinity_init(void) {}
+static inline void dt_numa_distance_table_init(void) {}
 
 #endif /* CONFIG_DEVICE_TREE_NUMA */
 
diff --git a/xen/include/xen/numa.h b/xen/include/xen/numa.h
index 0c24b65bb9..97aefab0d2 100644
--- a/xen/include/xen/numa.h
+++ b/xen/include/xen/numa.h
@@ -13,6 +13,8 @@ typedef uint8_t nodeid_t;
 
 #define NUMA_NO_NODE     0xFF
 #define NUMA_NO_DISTANCE 0xFF
+#define NUMA_LOCAL_DISTANCE      10
+#define NUMA_REMOTE_DISTANCE     20
 
 #ifdef CONFIG_NR_NUMA_NODES
 #define MAX_NUMNODES CONFIG_NR_NUMA_NODES
@@ -137,6 +139,10 @@ extern bool numa_update_node_memblks(nodeid_t node, unsigned int arch_nid,
                                      paddr_t start, paddr_t size, bool hotplug);
 extern void numa_set_processor_nodes_parsed(nodeid_t node);
 
+extern void numa_set_distance(unsigned int from, unsigned int to,
+                              unsigned int distance);
+extern void numa_distance_table_init(void);
+
 #else
 
 /* Fake one node for now. See also node_online_map. */
@@ -163,6 +169,7 @@ static inline nodeid_t mfn_to_nid(mfn_t mfn)
 
 static inline void numa_initmem_init(unsigned long start_pfn,
                                      unsigned long end_pfn) {}
+static inline void numa_distance_table_init(void) {}
 
 #endif
 
-- 
2.43.0


