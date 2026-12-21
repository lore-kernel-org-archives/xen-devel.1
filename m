Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E019F606A332
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=NUPXMhWz
Received: from list by lists.xenproject.org with outflank-mailman.1543967.1719394 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTY-0001pZ-Nd; Mon, 21 Dec 2026 11:22:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543967.1719394; Mon, 21 Dec 2026 11:22:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTX-0001nQ-VG; Mon, 21 Dec 2026 11:22:43 +0000
Received: by outflank-mailman (input) for mailman id 1543967;
 Mon, 21 Dec 2026 11:22:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTW-0001W3-Ee
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTV-00Gd1X-Qx
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:41 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bfe-8faa-0a2a0a5109dd-0a2a4507dc86-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:41 +0100
Received: from [52.101.228.85]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf9-b4ea-0a2a45070019-3465e45590f3-7
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:41 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:38 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:38 +0000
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
 b=V7c1obbtzoI3bOTpMp/qEfOvasY8EsWueaWGOgRm8hCoROBi66EtsUERG0crehN837BJlYVOD01WgN6/NlWM6ViplUjfRRBa4KZUYmxBkIk8WAdJ3oseFnBMKb/RyE+MIE4WpYSAROyaQcwTTNW7HJBj8N+brNpQ5qWHhPOPy/7JgMx0Ohp8dApPeS38xcrpdUI3uZbbuamk8OIWtIZrVJF/2FZWETKJF+V6XTR7cMpbMisWz9CXXF/RC2Gstt90DnbNtAfG6ssO+Ha1RhktnBzEP4F9YLLMrJ8IIpRLpIN/HKlQXkNHCSXgZnvBLBKx7QKrkyN81/7DtEC43fLaYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OPtC4N2plfdqXlH/JGEpLZ3cRplhdtSKBK/CC7pOSek=;
 b=rhpBRzGHVDkDLYrBKyMIClC9cOdtzH09Dicbobi0H/Wc2HFgQ7ZJZbZs/M/w8GJfSyY1pqVlFzjftQLtE/l23vXxCMRMN+jM8/YaSqnBqtB9ZhqfsGl8Y86kKE+f6UFlYswhqdyYJxRVmnjX9hWEwUEGeYyXqdL1bjnv+WSEjfsFSC+gjmj9eOlw0Ufl31IoJW5IpxCIOPP1P6Jx4Prv4n4KaPYeCZ+OJhCC9W5s/n8sIjxiaI8/hpVLuhdlo32qx0OjnJBxORQLSbcCWRwnaMiFzSysHojuyyDqX1TBLoohjAbQJbCikIv96W0bYXjdCC1/9l6XXcOGlVeIe6greg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OPtC4N2plfdqXlH/JGEpLZ3cRplhdtSKBK/CC7pOSek=;
 b=NUPXMhWziKSil2erk7aJ96q+MFvzLL6vC6sGqLkV8lT5yW6gaIPokuFW8dL6hjYCbF12YS2ISp+8Qg6YIYqiB7bhOj+Jc5XrXzYpDkJM4pprWiLTJP2mumHBM+fP/GIr2B9d0PEzEeELAS2enNFdKrcB8kMr8XfoDY6BWOfANiI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v4 30/30] tools/libxl: Create 'distance-map' node in DomU Device Tree
Date: Mon, 21 Dec 2026 20:21:06 +0900
Message-ID: <20261221112107.338468-31-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6P286CA0042.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::13) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: b70496fa-c01a-4630-9f5b-08df5f54b867
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	QdSNTOB+IOCkoO8uKHjVi9+YBmUhq1rp/OMbyoYYXEQ3qktriCWQEKN+sd6O4Tcf6wQP1/aop/bPpIBS7hgHc0L9hZDc4weKtB4S2LRY4jKoy0247ZEoQsyJwpSBPKvhdjFNIH5gk9s4uvYJd4tZs18u09nt+SrwwTtV7GzzM1M6oNKD1aq1tphYiX9q327GuRhbGv4M9dkZZRq+CV4g+zO0M7PuNNkDQLOhRaDpaLUVDrgHTaY8GEWx/YSbQ5TQR45j5VR7zlsrW90o70+FABPdiqCxw9SNCLnB9kB7bZI+0x1XcIsj+iixkHy44dp56hmQ0ZUsRItMESMXJxNLP4SZym4V4POeAklhTNyO5AhWzvPBz4AEIHgPn+QNFUO1u3x/Rpb7BIIP6/dyYjtNFF6EJtFpvOOzG5evHTHio/POhuKY4I34y8aWnRk4ug3VChPhT56GzCQSr7Q5rO221QZbXzZHrTBpZGTB7Lfz/WBFK6GZewxNt2kXYy/PU/duomlIW8+wXM9i0RbN6W9/eiBcQnUmLvXwPgWEqO5acBVIR6rviK5R/C+B/quNh1dHlH/idKscrBwL6xfaXB1lgJEHsLhgzwzxkxJzLXp5vfejZViuFHtzpBb2aa5YRkHUSYZAbX3bwP9ilGCExlQgvSNPSbI+br7Wr7yvRg4n/i0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pPLcVzNt2/rc+c9HgRN3st/7gTa1JjfS/MrngN00UPcU0SSreYN+ZKCjVuM0?=
 =?us-ascii?Q?z+lG/yAFzU3RknFd0LIro3o4LIaGkYk/xwyvgJxu1nYCnXIdUX2Jyp2Vd5xn?=
 =?us-ascii?Q?skDC5B/MGOXgZb2hxhPdJxYpKkpnWiJ5lHPfyfNn0axO1HzoXfeI0iTCsLqk?=
 =?us-ascii?Q?FfPBy26XhT/qC8wmoiAuOTfLFsVbGuQz2HJwxtAsQfcqJJxtbQdq5a37AgLZ?=
 =?us-ascii?Q?MmAja9KMbaI4da88LGQIcQLUMnsyOBsVyAmOKirKgXe3vOy2f6oO6cvcPLy0?=
 =?us-ascii?Q?q1E5TTv2YMPKrLxpVO4zx3JA328rpCVsY1/VLMAS1pm4sg7LYbmXT152iTbE?=
 =?us-ascii?Q?iXgJKVnuwrDRQoGH1fZ1slm6Sv9TO7+jwtXAGnthwIyRgfRr4/LxrFNXCKEm?=
 =?us-ascii?Q?o86m2V8rBjgb97QBJeBpZmS277ZrKCXdMowBB6z8fT2QmIHf575q6/RxlrVK?=
 =?us-ascii?Q?IMoJ8MaaR9O7XQ9mItFoH/kI6ZNZr3Xc6jAMnxAcYhM9GZ3tBA52XROauKH9?=
 =?us-ascii?Q?79qYc+D0TN6DnfwkwVzs19mr2wYUU2gVl0ZdQENYKyzNAqE+2Bum4pA85TVy?=
 =?us-ascii?Q?a0edBWOwN8WisiP5OnJt5CM8z4qeGC6Bg2Bzun6qE0nGZzeuwvu8ndPXcP5o?=
 =?us-ascii?Q?tJ1ehenjT5cTJAtm5ydIw98k2xJnYhBJ0CnTMyHz/28GNHrivpMWfnRIaLmu?=
 =?us-ascii?Q?kke8tVQy4nPMajDJc+lL1jbm5jTerL14E2rdXd621+W7PvkinTVNX6fYi6zV?=
 =?us-ascii?Q?/1Wg12bxlWKasvv1Z/TY4oh9ny+reVFGgwrzoYFn6PAyN92l/WZil6Gn/Juy?=
 =?us-ascii?Q?V2I5xOj4ah1Q7nVzWgXRTgpsUi31Xc4U2gNbbLOV56zlGSQ7B5o3evP/gfIU?=
 =?us-ascii?Q?iUNsvfkzTPI5hWvn3h/YaGJSBGNnERDN+rNq6jJyKwBQRu718hCdMPKcsEsP?=
 =?us-ascii?Q?A7oD1465JCsctxr43ZGBsIVrzqNtX8zGyFZgEW+UBuSBkvErNI7cDDuWZ02h?=
 =?us-ascii?Q?DNOW8MyWapvUjm2v+TTfKoiMKU/1eeHepzcCGebI1g8Nzzf6dJxGXYo6v0vp?=
 =?us-ascii?Q?QsFJdWnyEN2nVQ2fz5S1kt4d2FNk7wg0NCtkZ1J+Nx/1ym5H3cCTmSJXG1Aq?=
 =?us-ascii?Q?TznIBwb9c6dERtmqr9bMqGiRQkDzUH7t93Kz1u8vAASMvkmZ363azHzbJCUQ?=
 =?us-ascii?Q?Zo/8XgrIrmflNzBwbFIhob3NjZYqb+Dq8Y43AGMSUENxSQlHH7V8gIkO+NPR?=
 =?us-ascii?Q?TsCGO2ZRdaVIpe2TdSq2AjFOLiB175VXCLTUwYhrkvD+2jOwbhugr+afpk2e?=
 =?us-ascii?Q?Gw9o+7Xi19xx92ZVYdPxKxtmNIHd7F/XO1UiqKRhcV0gAIKW39GbGnNWUWae?=
 =?us-ascii?Q?SQ6ryWJbBr85j7luP1Bc2GpklEgTPER6lv5yO/nmECBZXXSQR7AZxbvSZHog?=
 =?us-ascii?Q?cViwDHGErQnFq3HJp/W4ze5mtvCJPEC/YxKTb3awISvdraaebPCt4Y3P+9r3?=
 =?us-ascii?Q?FY6mp6nPEefRsPO5uBK/tJFiUIU6QUrZsd6WjsCHc4div4uvGrVjSx1pto9t?=
 =?us-ascii?Q?vwOj94QIqXkwdopMtgNUXantBzA4YChEBlktMhFaSwuS13REj9+UZ+sL7Vcl?=
 =?us-ascii?Q?dl4KqVEpoxh6frQhOCVd8SPzlGQcYKL0eaM30UUvwtUDbNxoPdTkBGLb9byL?=
 =?us-ascii?Q?O70wcPWhxbLcImE89NuoLw6jvNfNbqnHLDvjn6Q3tHv1ZvXsG4c6RMHLn8U5?=
 =?us-ascii?Q?ZGpn3NaHSfMV/B9FVY7J4wjDxw5Fp418Nro9E5Mnj3XfXzXJKab9AbEcinOn?=
X-MS-Exchange-AntiSpam-MessageData-1: AQVB4SPDeXP2VQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b70496fa-c01a-4630-9f5b-08df5f54b867
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:38.6653
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BTi6JI5AjDiYaSGHI3BAt3KWAy4yLTNQQOEteg+pTap6rqzW1UxDeAYK0hDW5/Uwu9gTBwMDx92fJh2Tvqug1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-ef75cf/1797852161-A66DAAE4-529E9D9D/0/0
X-purgate-type: clean
X-purgate-size: 2118
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create the 'distance-map' node in the Device Tree passed to DomU.
This information is retrieved from the virtual NUMA configuration
in the xl domain configuration file.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 tools/libs/light/libxl_arm.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
index 46deaf2e19..18f0a7cd13 100644
--- a/tools/libs/light/libxl_arm.c
+++ b/tools/libs/light/libxl_arm.c
@@ -762,6 +762,39 @@ static int make_memory_nodes(libxl__gc *gc, void *fdt,
     return 0;
 }
 
+static int make_numa_distance_map(libxl__gc *gc, void *fdt,
+                                  const libxl_domain_build_info *b_info)
+{
+    int i, j;
+    uint32_t *matrix;
+    int nr_nodes = b_info->num_vnuma_nodes;
+    int idx = 0;
+    int res;
+
+    if (nr_nodes == 0) return 0;
+
+    res = fdt_begin_node(fdt, "distance-map");
+    if (res) return res;
+
+    res = fdt_property_string(fdt, "compatible", "numa-distance-map-v1");
+    if (res) return res;
+
+    matrix = libxl__malloc(gc, sizeof(*matrix) * nr_nodes * nr_nodes * 3);
+
+    for (i = 0; i < nr_nodes; i++) {
+        for (j = 0; j < nr_nodes; j++) {
+            matrix[idx++] = cpu_to_fdt32(i);
+            matrix[idx++] = cpu_to_fdt32(j);
+            matrix[idx++] = cpu_to_fdt32(b_info->vnuma_nodes[i].distances[j]);
+        }
+    }
+
+    res = fdt_property(fdt, "distance-matrix", matrix, sizeof(*matrix) * idx);
+    if (res) return res;
+
+    return fdt_end_node(fdt);
+}
+
 static int make_gicv2_node(libxl__gc *gc, void *fdt,
                            uint64_t gicd_base, uint64_t gicd_size,
                            uint64_t gicc_base, uint64_t gicc_size)
@@ -1431,6 +1464,8 @@ next_resize:
 
         FDT( make_memory_nodes(gc, fdt, info, dom) );
 
+        FDT( make_numa_distance_map(gc, fdt, info) );
+
         switch (info->arch_arm.gic_version) {
         case LIBXL_GIC_VERSION_V2:
             FDT( make_gicv2_node(gc, fdt,
-- 
2.43.0


