Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1186606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=i7PoZ03u
Received: from list by lists.xenproject.org with outflank-mailman.1543862.1719232 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSu-00026k-7H; Mon, 21 Dec 2026 11:22:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543862.1719232; Mon, 21 Dec 2026 11:22:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSt-00022p-Mp; Mon, 21 Dec 2026 11:22:03 +0000
Received: by outflank-mailman (input) for mailman id 1543862;
 Mon, 21 Dec 2026 11:22:01 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSq-0001KA-LZ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSq-0057xo-17
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:00 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bd0-2eae-0a2a0a5409dd-0a2a4507c948-26
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:00 +0100
Received: from [52.101.229.95]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bd3-b4ea-0a2a45070019-3465e55fd8a1-5
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:59 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:56 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:56 +0000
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
 b=sa6sTKf4M89XDEv394jjYityXTRUErYHAXfVe+jyRVjl9nAlZDYLLqc2pGnqqPxsaS8q/P5i4nk9lTAAz5bTyO9iiDiP+TY8aY9ZyntE+fAOz6A7ZGSnTQGIC6GgS2Br+N43sf/m83CiB8iXkJ86hhf7I6pIFHcGxh23OpmBK+LJMvkUQtDPlhggk5CyZUeQ3qy7H1z3dBy46Y8A5zQxtV8OvnjXlo8DdcFimb4JJoP+tcZydm0r8yZ56cKnrWAnrxx0RPDhPusFKF4Q4ZdCo4oa2Auk9wbblgBZvsAywcwNlm2RF8xDU+aAauBHYSRlkhx83TQUYiazJrAim4/5+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SPysJmGLLon6QiDRCkxMIQQuiW9KOZOvy0HYdL5TmLs=;
 b=LJPYPtoA/odr/c1ohzp26D0vy+XQd7fi53rQH6thcFMmdC2h0ccTNB1i4x0uAyNkr2ozBal/xKWkXPBlVZwgjBTQcRC0CDI4TTdt3Zf0c8DH7Rd7ALyNvos07RnjLMg18Q2bGIzWKuGGTpo0jMFUmC4+9fQNQmKOzaBLQKp/SgPENVKvQnUb4FYddAj3ER5RZzHhOSXIpz6FkWqFToZlk194QvHT5oDPyFAbEFbrMyJJA0JKp+HxoTGbwAUW9tER+VLWtI+LX0PrQ8nSp+d96ixSZbOHKfTEp4GwzmBkk/6zdVigvxDq102+3Gl0zTe91NLvodZvvT84QwoF0Bw7NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SPysJmGLLon6QiDRCkxMIQQuiW9KOZOvy0HYdL5TmLs=;
 b=i7PoZ03uBlRx/tfBbMORBN2o8/lL6KrEwDpVjYHOKsQ3Flc5RUaed10EvPmzZ9G5PACkrK4+ULE9FRNdrTd6ej0jdF9v1VP5WuRvQPyARgNSkOUB4nagUAEW1qG7EGgMWzd9qjZXZ6i4zwnXOIIbxGqqBx/n67LnxWBjY6aUF8c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v4 13/30] xen/acpi: Read NUMA node distance from ACPI SLIT
Date: Mon, 21 Dec 2026 20:20:49 +0900
Message-ID: <20261221112107.338468-14-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0044.jpnprd01.prod.outlook.com
 (2603:1096:405:372::17) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: e8fd0de8-e8e7-493a-a556-08df5f549f70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|5023799004|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	7NAnCUIMZMxE/6j2n/0fzY5NOVi7WgG37+9So9DciNBzCa3amAbZf72JEiKYuZwdQjTSEfFxt5ShmLS1gGHB0QVQThd+X2Xlv6a3BY57mzfhUMIzZ0aZgMk3X7wa8sqD8jRdtFPixlrFdzt2ECQ9g+bv6Lv7Tol4afxgL0UenHpw3TlD6/f36753gXaEgS4zqR048zE5gkO+eApop8TP4xFQoZD4MqVs8IO0du+nFV/BRBUSdxQGxtt0no4md/eW0FzuiNiQqGML204y6MeU5yMdLik8x0o7pbUIRq9deOiALUOBAHg/PytgYVer9yFayM9kOqN031nKC62iTHLR/k/xj9yW/4J4z/jUQbCtA09O/6cCwi+lKNlgyW8mji/DeNfTw/hlSrYKhwcdFAG21ke7QBHRbdzyENY02p0QPunWYJ7E1aHYu/SoLqrshtxRjrfIalNidGf8GeszAT1ZznHj1ZJeqOrFAF7Gcliw56zBkkSemQwzkHpaDt2wkfXXZMeUJP6gCu1yHl4UcSpCZNCOP9fTRh/mKo8LS0xLr6/tNIG29DR1xT53UikdD9ejnvkLyISumYHoQui3G+pN2BbyCt4HjgT9ChOdfiQ7M2eyRENQC8q7fK1VVhWjXHiJrp/aZCSw10RDRbv4qTWCCTq96pcxJDyRtiGvLpK44Zs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(5023799004)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VZ3Br2oJWK/9iblBQ/31VPkI55BF5tgPwUJnrStLqNccCArlT9Jg8mnTqXoD?=
 =?us-ascii?Q?6cbf2HWs1HEXpiHp2QoGIegUFTACv2El7HMKCpJNG69duqt9VLS/8obdb18u?=
 =?us-ascii?Q?2Wolk2KDr4K128M2K5lxt05UKi9zw0T/DBoTjw3t2TjoCeuVYUX1A0BNKKrb?=
 =?us-ascii?Q?l4nRjUPwSQZcHC6Tm1YiGeipSPDIpMpNNH2v913vrd28bVvfw9Y1wYWoaPuS?=
 =?us-ascii?Q?XRVjj/U1TZFREmbBn8T4/vNeJVk/9we/k1njXcGUJ6oiLl3d78lomcW4sQQ3?=
 =?us-ascii?Q?9njBl+BUFUTjMm4ZPFB0U22TrUcCqR+w+6NIvFAF5gBDy3MCA6mtobTztABv?=
 =?us-ascii?Q?MndFSHqlSqE44NSFn1BWIY4G/9Fj37R1r2VFabaUD6/XNyMjWnIbYZL7WP/1?=
 =?us-ascii?Q?vLMne/90vnvL9FoM3fAUdhzn5SURsC2se0OYfOH/bNQ3yDyu2CzZWj3W2X80?=
 =?us-ascii?Q?De+mrcW/z39WgsatRKjFwjQmTG1G1vBe3hVOOfVjvASZCT43ueJngADSOLVf?=
 =?us-ascii?Q?xKDIGgKS8sXlajShJq+xKzL+Vbagi9DaDd+JbFUP/v/XlsvJln3ylYm2v0xb?=
 =?us-ascii?Q?waVUrRwNymUcAP5F+7ixdYoAYf1Og/D6iLZ+kP1udbzygYYprgr+AntFbE3c?=
 =?us-ascii?Q?izxJg2YCAYVGYXGQp5KEQjRxkejOspdWmNbzVrTbDM8h+0hsbL1D0L2QdhAv?=
 =?us-ascii?Q?2T4De5L6isWicfVQ7AjZ+b1Xx5HV6PaDOKSzznIGtAbol6tKsI4yIxWOrwQv?=
 =?us-ascii?Q?T4UTkL+3J2oe6bnVOv4x5xFskLYbh5XHNow6fFh+MCii8lBF5t3CvrNe/vZd?=
 =?us-ascii?Q?bTMzrih6IRymORyPs369HrhkGkhFO92K1Y5Zq7hs6++6NY3Tz/M2da6jfWAM?=
 =?us-ascii?Q?G6WdGMHDm1Z76fDEhosN0EiG3onEPSLyadDlPvYBkR2zo8B6gRRQCv8bA5+b?=
 =?us-ascii?Q?OrFG3cXlOiWVuevLUB66ZjO1PKFVPPj+5y+iekdu2FiyT4uO4L4Xly6XmbIo?=
 =?us-ascii?Q?GqUvNEHfWL4elobqnQ33K2bM/Ld8X1gB4mzZZ3PiY3Cs36rODSeGifRCWsJD?=
 =?us-ascii?Q?Ce3AcmMlYsNiJME91dNj1hCMauJteiQR6UiKPp6riw+55xyXODWLgFvDGg46?=
 =?us-ascii?Q?+8sOFt5Mde1ffC/ttMNH+9APzVlL0ojPYM9phMcwBjCthLVTQM52N2JiIbko?=
 =?us-ascii?Q?3NvTm3HdMlqC3epl7FsTx3SlKxKfBFHhS1FBX66i8O+xPwH27sn1zfpS2ryr?=
 =?us-ascii?Q?7iz743efb8xOQXYPacZSx57ATkIOctXrRMowF8i2COj2lT+NOxUu78qDvYbj?=
 =?us-ascii?Q?ftPsfSsouAZlYe2ZKbqaBLS1KzOiPjiaE0224geuCcTxvZ6TWAUoPHplQ2I8?=
 =?us-ascii?Q?MrMk5fauxbXXPXGbyjrHohfMlBkSnZ8lYUZUTWMjg9yaQhRHscfLlaWdTa4E?=
 =?us-ascii?Q?HAvX3mcP8MW2kGCXFtp9g3jjAJbmKv/J+PuUPKGu5P3J+DMFHxDq+xIXNAIS?=
 =?us-ascii?Q?Bxb5nqVE27Uxr/C+Yj9F7zuiopVIXjhlJRSQ+KnyC4Tmo9tHce2pTCobjDLy?=
 =?us-ascii?Q?dYKLir1yerBqtmcM5DD99sZo8rKg89o6zWKsGFL0vpi58pzx+X9j6aEgcleH?=
 =?us-ascii?Q?NytCLwtvIh57rFwCmcVF2z6wUuhgojvSEmU7ylW5AzmSUC0TWpeXktA+l4DN?=
 =?us-ascii?Q?M4GTo10cqFe9U6sWbKQjp++N67ZmTuLCYaXVNqZ8JK+QGldCNKS0OVSqS1qZ?=
 =?us-ascii?Q?wCJUsw3qhW6f9qC3p9zBmZ3gdV3AT1dWcU6r+B8QwIwkXMagw9vG9QvMiCzc?=
X-MS-Exchange-AntiSpam-MessageData-1: Db5UyKnVOCw2xw==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: e8fd0de8-e8e7-493a-a556-08df5f549f70
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:56.7869
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: byywwNDRYkbXmPerQh84PcB3esGE4n1Nfvrr5vqhedFhGS3ofs/c283efMaTwWXGwFCR/2dhGxwC2VHX60UxPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-ef75cf/1797852119-374D3AE4-BC687790/0/0
X-purgate-type: clean
X-purgate-size: 3969
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the relative distance information between NUMA nodes from
the ACPI SLIT and register it in the same distance table used
when parsing the Device Tree distance-map node.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.

 xen/common/gen-numa.c   |  2 +-
 xen/drivers/acpi/srat.c | 56 +++++++++++++++++++++++++++++++++++++++++
 xen/include/xen/acpi.h  |  2 ++
 3 files changed, 59 insertions(+), 1 deletion(-)

diff --git a/xen/common/gen-numa.c b/xen/common/gen-numa.c
index 4c2283fb18..65fa4b10bc 100644
--- a/xen/common/gen-numa.c
+++ b/xen/common/gen-numa.c
@@ -62,7 +62,7 @@ void __init numa_distance_table_init(void)
     if ( acpi_disabled )
         dt_numa_distance_table_init();
     else
-        ; /* TODO: Initialize the distance-map table with ACPI SLIT */
+        acpi_numa_distance_table_init();
 }
 
 unsigned int numa_node_to_arch_nid(nodeid_t n)
diff --git a/xen/drivers/acpi/srat.c b/xen/drivers/acpi/srat.c
index 4731c036a5..4ef0e19cf2 100644
--- a/xen/drivers/acpi/srat.c
+++ b/xen/drivers/acpi/srat.c
@@ -7,6 +7,7 @@
 #include <xen/bootinfo.h>
 #include <xen/init.h>
 #include <xen/lib.h>
+#include <xen/nodemask.h>
 #include <xen/numa.h>
 
 struct pxm2node {
@@ -89,6 +90,61 @@ nodeid_t __init setup_node(uint32_t pxm)
 
 void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
 {
+    /* Do nothing at this point */
+}
+
+void __init acpi_numa_distance_table_init(void)
+{
+    struct acpi_table_header *table_header;
+    const struct acpi_table_slit *slit;
+    acpi_status status = acpi_get_table(ACPI_SIG_SLIT, 0, &table_header);
+    const size_t base_size = offsetof(struct acpi_table_slit, entry);
+    uint64_t localities;
+    unsigned int i, j;
+
+    if ( ACPI_FAILURE(status) )
+        /* A missing SLIT is benign. */
+        return;
+
+    if ( table_header->length < base_size )
+    {
+        printk(XENLOG_WARNING "SLIT: Table length (%u) is too small\n",
+               table_header->length);
+        return;
+    }
+
+    slit = container_of(table_header, const struct acpi_table_slit, header);
+    localities = slit->locality_count;
+
+    /* Validate table length (guarding against 64-bit multiplication overflow) */
+    if ( !localities || localities > UINT32_MAX ||
+         localities * localities > table_header->length - base_size )
+    {
+        printk(XENLOG_WARNING
+               "SLIT: Invalid locality_count (%"PRIu64") for table length %u\n",
+               localities, table_header->length);
+        return;
+    }
+
+    /* Systems supporting SLIT guarantee contiguous PXM values (0 .. N-1) */
+    for ( i = 0; i < localities; i++ )
+    {
+        const nodeid_t from_node = pxm_to_node(i);
+
+        if ( from_node == NUMA_NO_NODE )
+            continue;
+
+        for ( j = 0; j < localities; j++ )
+        {
+            const nodeid_t to_node = pxm_to_node(j);
+
+            if ( to_node == NUMA_NO_NODE )
+                continue;
+
+            numa_set_distance(from_node, to_node,
+                              slit->entry[localities * i + j]);
+        }
+    }
 }
 
 static int __init membank_assign_numa_node(struct membanks *mem,
diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
index 3754e510a0..aa191f039a 100644
--- a/xen/include/xen/acpi.h
+++ b/xen/include/xen/acpi.h
@@ -171,9 +171,11 @@ nodeid_t pxm_to_node(unsigned int pxm);
 int acpi_numa_init(void);
 nodeid_t setup_node(unsigned int pxm);
 unsigned int numa_node_to_pxm(nodeid_t n);
+void acpi_numa_distance_table_init(void);
 #else /* CONFIG_ACPI_NUMA */
 static inline int acpi_numa_init(void) {return 0;}
 #define numa_node_to_pxm(n) (n)
+static inline void acpi_numa_distance_table_init(void) {}
 #endif /* CONFIG_ACPI_NUMA */
 
 int get_cpu_id(u32 acpi_id);
-- 
2.43.0


