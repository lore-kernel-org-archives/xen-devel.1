Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F92606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=rtKvbjyk
Received: from list by lists.xenproject.org with outflank-mailman.1543956.1719363 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTR-0000iq-S9; Mon, 21 Dec 2026 11:22:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543956.1719363; Mon, 21 Dec 2026 11:22:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTR-0000ic-NM; Mon, 21 Dec 2026 11:22:37 +0000
Received: by outflank-mailman (input) for mailman id 1543956;
 Mon, 21 Dec 2026 11:22:36 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTQ-0000cm-Pe
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTQ-002hV7-5k
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:36 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf2-2eae-0a2a0a5409dd-0a2a4507d4f8-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:36 +0100
Received: from [52.101.228.85]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf9-b4ea-0a2a45070019-3465e45590f3-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:35 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:32 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:31 +0000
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
 b=kpJUHLZlEtrQOIMXpDWbW0HsTNDAUUR2lLsMTJ+ZJ8OP6IGmjftBdki74dR7n55wLnAkkEwDsdVZalmtgYxDww9dsTK28ykZ/6kBsqUFu/ZtrQz9VhSwBvvpOQzSLKZP4VfXMDwWqoPWSmgOePdNz1Jft7KbpRGDQkY9Yh5DgJs84HS2LkS4cLRJGpdkJ75Xrxi1Eqlvcm++Nyw4RWnkEH040pHtOEq7KmZgt//1BpiWsMWp6KK+qcSTuRF9PIC6VpEJcRwAwl0v9/5eLQ2y0VWcjarU/r9kxs+T4fUr6rNRuowXGAZsnVLTi485gADCMhLqGX3B8KMSwiLxojwWUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NnnrNnjtKFwE173RdNIYBVM2GKwC3Mi9fLxil7K6r04=;
 b=B5JSmY+QwRc3Cth2X/XddmOzNbv+NuHIVnkNvOdAneQeLnsi2tI19YBfUosHIzvomxR448QvWYTbYpX0WKi6cvBJrQ4q0B8zk1fWRVY9MlFADSZZFMfDT4AyZclq0kKPVdWDL7Dy5MQ/nhvzI+lDMK4VGoRBbwEveEPHcqjpGC9AluoxPfS4HUbtaJnHX+UfTt5GEQz1gyPC5n1azvZlJm84K3+Xw3c3zphUfuHYCugeXeCm7t+QrqH4/nhRuzvi3eNXPhbPPUJoR8hA/sYYWjafQXbbVfWVTTV9YyHUhp+0Z5wC8HRTV8dx08WOqsYCoirotNwDtR4258dEED3muQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NnnrNnjtKFwE173RdNIYBVM2GKwC3Mi9fLxil7K6r04=;
 b=rtKvbjykV9sHDJLN+KVJOeQ2sM6oDLCNMiD1+lrrAasO/GzWKz1pV+CFLuQnf4Ys+x10NdUpAG6aoOZ/xIbVkqEezClx3xiXZPVMAAuVQN8UNCVxV7GJok+oPnYb6yLmmsKrJRAqkl05pFZPzGxhGO/YI1EQzGbDEPKBJiyCCgs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v4 26/30] tools/libxl: Fix vNUMA memory allocation algorithm to support ARM
Date: Mon, 21 Dec 2026 20:21:02 +0900
Message-ID: <20261221112107.338468-27-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0350.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::16) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: 076c5c23-6fdb-4513-3d86-08df5f54b46b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|10067099003|6133799003|261021121427099003|261009223027099003|261021123027099003|261026121527099003|261102123227099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	qvb9GUBnmiuR4AyS6bvkagKbuPNeDEaptxptiWtUT6WfLSc+VUyIEanrddme4HY6oUQhwny8PfnBqQb1bPdatRIDwwEe/DkfcRI1xEvpaGOKTLQgmAUoXL2NI6xOihGqurctm8jrwU/LlnpwP1new9WANUo2g2AElSw0wWpnlS3rdHjKNY8b4FP039KMoWsEgb6IART+3NXRyXAt5Rx0cxBzy3x5Q/mA6Ne7BkkRs7F/OLZy3qx0iZCPNhrD3R0sMo7dG8Nps8G2Ubd0LgZI7XpKDgELQdaTR1vGIhRGr0vzVGoiN9rl2eL8grpbvFCJ7rl87eqDPOBcY0e4Td1lJWsSj6yXFmG6Wa254CFni+Q/v4Now7IvSfJGpjoPs3V0G1KUkzYupaYXOkXtHmrspQgAJ+R+8+1hyb16I3jpdGPyWStQIbXu/jjFaHUS3QBZvA9oopxrleFw4v/d72G1dd+tjpGJMlVQzJzTVVGiqvKtQ1mRGe6Ac35YeIHtzT5U5EBWCnr/ICOeqgeH6V2er4NFHq3/RNu0ZQHoDZFP8TxOf5z+bPALOwToOZMiQbHlJLcr3+xWA5IeFP+s3qzwI62xTDHOsDL6w7/xgq3LQwWhcDE6mHn8mc+Fu+Tc4MYbkOw5Q0NulqXiFpXVbD9JOOBnLVGoyiXy40/pQttp79Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(6133799003)(261021121427099003)(261009223027099003)(261021123027099003)(261026121527099003)(261102123227099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UUpLJo/UMoLmKg4cLB827q4XreK/bR95pgPcU/MyVvp1ST8hiQnhkefS7SCH?=
 =?us-ascii?Q?pLAYt+lZWgMWlO8KKqcRaOhltCkKHLPms00dyTY1YAUDbZv77OpqGBIB9kxk?=
 =?us-ascii?Q?6SPCBjphj108dxt3PeTHjeSXjD+RTUYNwWuImy5UbGQgrHw5UhlJEToRk1s4?=
 =?us-ascii?Q?Wn17S7eCy3So+/mwiAk2Gp8GLROph3/wOhkFnKSy3xOxXUXcPXe4eNBGSZAq?=
 =?us-ascii?Q?vhQYkufr58IMuLye+1DZGt2Ld6SYTNdUtxqKr5uOu9Guzwlq0YKPVsWRDchh?=
 =?us-ascii?Q?17B2l5QrJPCxbd4YqbLMBdBPeNBbyA3CGYu3CVwe9f9EGw6aSmw4tH+5/szc?=
 =?us-ascii?Q?6I0GdYwsMoAIMc+rE8WbEPgFoZmubIOFiw9UAUpIe/WbNvARKDMD/Vc1n83n?=
 =?us-ascii?Q?FNEMdX/Co8qIBOfw2KvGP2ef/nG3hOlsKU8JIx7Jgv2Bl5F6+7dzKNvm3y6o?=
 =?us-ascii?Q?MCb04kCUVBww2Tskf5VUUqvTFTxttSmC+Xff5Be3XiVmwUjcnBf1XHMT3QCj?=
 =?us-ascii?Q?HsBR7B15/wB/wMrQncu7N+p3yuoBp+zyzb5a/IAjui2U5IXUB8RC/H8lkBDz?=
 =?us-ascii?Q?D2P4ibqb26UvwNFaLqk9jmNN8QQOsDiwNCQA7XixAAmEbGQSaHb5U02pSsuS?=
 =?us-ascii?Q?DaMNCb4QUFAiT+rUVav+UDFOUGvK4y9G2ANv2YqtEdRpBAZ6cpuYmbCVmqJr?=
 =?us-ascii?Q?58XSryCQvSLR1o/4YltuqUweUNzcnBMw5btDcCKl5J2B7d5HMb0ynDPm06gm?=
 =?us-ascii?Q?d8jpVDtCzOMe+QlAZBn/iTIW6ja96AcqyUpe4A+hZLH4SifozxYrQD/7yXXg?=
 =?us-ascii?Q?B4XmvK+26zpMM4ZQBfj3WrEAs7ETj8W/LUb8Ko8oIDGxHFZ9IHM4Y3HomK7e?=
 =?us-ascii?Q?7axbLCSA0caL//7+fMBaJg4XlcLVsPziNUkO4cmoedYGOgsP/m8AYxqiLeck?=
 =?us-ascii?Q?w8p+FbqLoVSa/9JPUeA+tsRRjoffa5Btp90+sSqguz19Oc7MQoKB0G7/Zvv+?=
 =?us-ascii?Q?bgYpKpK6ViWzpWgJRD0Rk8N4QzdSGh2aJIM3UrTVhX9+bJmJJKYz+1Wh4nj2?=
 =?us-ascii?Q?z1AXJRHJc+OiSOJTTra0UNYWtA7YvOc4PnE/t92847qyDeW5Aa2UQmYmC9/j?=
 =?us-ascii?Q?OCBZYm/xR/Nm3tb4zX8aLK5YOcpy86k6vrDAv9/TI5jKyG/Se+4HlU5orlaX?=
 =?us-ascii?Q?y0iCLUFHfDQXfT/kfUyAkgG92TLr/TN+Uz7ATU0l84pGHvlH+mvG91nZyPzA?=
 =?us-ascii?Q?MNVSTBuivYig7ipYPaYoO/ocYa2TtEJWDopfMC4I2kXT3h0bhC/VusUlMAlb?=
 =?us-ascii?Q?umyg7a8SQPNf5Hl1SiTYbmi8m6dKqXUF0dEgy2H8r6TE0IiYjpWmXEYqJIH/?=
 =?us-ascii?Q?xRHoanHRAGKTuyWNW0M1s+98coqkvfi2T7Bhy25bq1xSyQ196/vWEIRBWBNJ?=
 =?us-ascii?Q?u3sLmQbb5dZN6HRUyeJJVmFfMAY73ge/iOyj2vbmMSOYhYjcLIWJya2rYQDw?=
 =?us-ascii?Q?IiHm7angYf5aR7o/QgiMfumojRRT1nLvW+aHoBdnoYefBaDJwHY1jQQp3rE+?=
 =?us-ascii?Q?ITQso28wNIeOZCDsrMu45eXWGF951LGQaebTE71/TyUclzoVBWWb0J+tH2am?=
 =?us-ascii?Q?JnIA2PWG96GwfQukfggbV0AhdJugraymvAhq3bMjQTuhVNvI32E5WlzIh4ox?=
 =?us-ascii?Q?63kjvj9igkgG2CS8ATPegiRuKXQBOJwFHqDpVEx8ctoi8FTULLeVQpfCexYc?=
 =?us-ascii?Q?UAgTznqPQR2LXbmDBLRO9apHlHyiujoCIvpsGi6t5GR7Kz6zrL4dF9hStcRU?=
X-MS-Exchange-AntiSpam-MessageData-1: H9cB6dlesNs39g==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 076c5c23-6fdb-4513-3d86-08df5f54b46b
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:31.9348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NWzvXGXHU2Ahm45xoqykN2rytxGK7Sxz7s3wKe5/T4yhak04K/TZH/0vDuhnVd2S4HzWH5qHozeThF1qxxmS2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-ef75cf/1797852155-36AD8AE4-68B5F5B9/0/0
X-purgate-type: clean
X-purgate-size: 1586
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When creating a domU with vNUMA enabled, the memory allocation
algorithm was dependent on x86. Fix this logic to make it
usable on ARM as well.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 tools/libs/light/libxl_vnuma.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/tools/libs/light/libxl_vnuma.c b/tools/libs/light/libxl_vnuma.c
index d181574782..70a92a7598 100644
--- a/tools/libs/light/libxl_vnuma.c
+++ b/tools/libs/light/libxl_vnuma.c
@@ -259,8 +259,12 @@ int libxl__vnuma_build_vmemrange_hvm(libxl__gc *gc,
     xen_vmemrange_t *vmemranges;
     int rc;
 
-    /* Derive vmemranges from vnode size and memory hole.
-     *
+    /* Derive vmemranges from vnode size and memory hole. */
+#if defined (__arm__) || defined(__aarch64__)
+    hole_start = GUEST_RAM0_BASE + GUEST_RAM0_SIZE;
+    hole_end = GUEST_RAM1_BASE;
+#else
+    /*
      * Guest physical address space layout:
      * [0, hole_start) [hole_start, hole_end) [hole_end, highmem_end)
      */
@@ -268,10 +272,15 @@ int libxl__vnuma_build_vmemrange_hvm(libxl__gc *gc,
         dom->lowmem_end : dom->mmio_start;
     hole_end = (dom->mmio_start + dom->mmio_size) > (1ULL << 32) ?
         (dom->mmio_start + dom->mmio_size) : (1ULL << 32);
+#endif
 
     assert(state->vmemranges == NULL);
 
+#if defined (__arm__) || defined(__aarch64__)
+    next = GUEST_RAM0_BASE;
+#else
     next = 0;
+#endif
     nr_vmemrange = 0;
     vmemranges = NULL;
     for (nid = 0; nid < b_info->num_vnuma_nodes; nid++) {
-- 
2.43.0


