Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71901606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=YS3jffKs
Received: from list by lists.xenproject.org with outflank-mailman.1543965.1719389 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTX-0001kE-PN; Mon, 21 Dec 2026 11:22:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543965.1719389; Mon, 21 Dec 2026 11:22:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTX-0001jG-Ac; Mon, 21 Dec 2026 11:22:43 +0000
Received: by outflank-mailman (input) for mailman id 1543965;
 Mon, 21 Dec 2026 11:22:41 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTV-0001Iz-A2
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTU-00Gd1X-KN
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:40 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bfe-8faa-0a2a0a5109dd-0a2a4507dc86-16
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:40 +0100
Received: from [52.101.228.85]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf9-b4ea-0a2a45070019-3465e45590f3-6
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:40 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:37 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:37 +0000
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
 b=kHSxiaSSRyEySLqCOraFdHPwcPuIjn3C6xTEkuDXWN/E2V01KSQP6aYy1QnqslH3mTFMvdgKUn3GpBYKQt+atg3jKlUfpwOXdFlIRSjyHpy1DrDXgBmwhd+0Wfr3++eln2u6MtXE9ndMcRK5EmXcEQO0wenkA1dPY61zRl8nYrpS0hOK5J5Z9ZuVjNgOYHkaFKh7O4OB/otjNlwZ4+WMsRgwS7/xk4YHhUq6vkWzY77XwqQH4W8liD2XpNFU/O8i+fqZtdzZsrooTSOTt1avwnbM6gmBw35kWoGCpw//+BKVgnEZRE2WYwpx53mOfPlAUl4Yz8W8yu/sLSoiVC7Ewg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DKxalNCWDet3do3fj0uosyLCLpL7aN1S6JS0fa2zWvQ=;
 b=gibyg63OfNtM9jCCnZxsAaDfRA37OFpv5vbF8lE0bawISES9NsmsBzJ0esldunm1dmG8/VM1ncPNh1+7aB8xq+bgdMhPsvq7jNn/PF60iTUg6FmYMe8yNjmuNDyhxqEg9zYtwsMa39GDveA4Yp5unPwXrkyKD13hf4gZGqQ7d1Un0ttSRxHxFiN24QLqaZYpvtVBhSIf87bRonAPy4jbFQg9dFt2TMkqWIiqCZPOgaVPHIeVkjuv6CenAIsnxt4ZeJOzu1Fl7cBTGkKYrUsU4cRoDadeZQxRSuTVrNlz14ZWdnxdRS+HpizuHGhcWOFVWVf6ZTeJYiXZweOSscX+eA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DKxalNCWDet3do3fj0uosyLCLpL7aN1S6JS0fa2zWvQ=;
 b=YS3jffKsV33Uad5a2NhMnUZC1VfJz12M1pM/p5h0k4se9KFCN4Xizyuc9DCMpmGThqfJk3T9hRm7p806C/MFcPQf/s2TxJIyf6KKOD4E4Xloq+KV7n61msiYfpmkh2VUfzbAsIQoJ6/Be+QYe2VSKNBUD/Ij/sP0Uj4JLLVGesw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v4 29/30] tools/libxl: Add 'numa-node-id' property to DomU CPU nodes
Date: Mon, 21 Dec 2026 20:21:05 +0900
Message-ID: <20261221112107.338468-30-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6P286CA0037.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::11) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f510e84-87e4-47e1-ad53-08df5f54b764
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	AQ3nrB95Rm+HX2efCLKqC73ouiqLapdml7jjsadBBZZEDyxcFbfTa/KOnygkUNYsLY/ZjLwzTRgC9u3RvHLz2PdUypU3lUPGWtTemofqXYKSz6gC/ROsAvCqXuqLjbCf7aedp+jYE1ow6Od406vw2kynfEj5CxyFOnWDq5j8+9WiNfVTAFN7Xf5fr9Lb00VAct2qXrQKp/pmCcvU6Ph4d9sJ48DKy9SLQC5C+6R6Iem0PC06ejK32TPy677z/BY8ZA6jAtD/ApslCD9ehN75ckS0GwA+Ow4tpllHi8TXUneSUg2hmvL0cL7SyRS4m5MQWVbQ/nrrCNI3lp/2vOTjS0Iv03xxkQ3F+wjXQzPZMMBlmPYvdelAPHLbv6Pw58sEgJgEqChELO6OEdi6ker6cfpnc6Syo3mbgfnD8lfV3ODBl8VNFhI09b9dCrImIMzD9zm7kZjOcXnCBpHkiYlMxobMMGk4nlpIwECAo5ScTQ3pA7BbBts3yvmgWZB1PpLFVhekuj2z7IQr2fVrHOf+0z9GXxNxbgDX66Zn6uQalJyYC2pCtSp9zoTmKtrez2WGRNwJ/dxA/SkSBiCFH87D6/2VsQzqcZ0wZWPFUb4s/f/JpGIsXcGkSfxbwJZtxWbu9JFZ65+Dx8bq2hS/hpekJDaOXs9yIVsqKftdfip9oxA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hY2IrNpIO6vtbcWGM+YuTz0b+Jmm97jz4lBlE6cuJ/ZUDTiwIK1EupPo71WI?=
 =?us-ascii?Q?pZZuZWO2+0XD12HXJd5VlnQaFUyCm9450lrDscLtfvE8OZpR1AMtHt8si7pi?=
 =?us-ascii?Q?5gn2PWbEH4zeiReEbZnsiqlVEWihHiHzXVy050uWizXLjjkW9Q1PuX0756QK?=
 =?us-ascii?Q?g5AbMS6Zn3SM/VEW4X3pik7bcEDFaWyRqWXou6pzPBw7q+SBpvQhei9TbmCI?=
 =?us-ascii?Q?WWLXjn4OyOTbeRU6kQBoFbkVcl2OoUH2vLaIPDkyO1dSRQuIXOZvXxeb7yp1?=
 =?us-ascii?Q?l7l1GXf4HEp4m3j3IEh+06gr7+oXgdNuQoYdy1nCKV/bjNE29Z/lLfCgHQYk?=
 =?us-ascii?Q?8kzl63eaY83jKkEDISd+DBWQnOj/eBzAnR+XAJv6RiCvoII+DhAReRNKaWWS?=
 =?us-ascii?Q?Y9urrTbrHuGq4j683ZCZt/omBRpvz3DIzfYjFZlQ+Yw3iS+yDmWcfow0xAbq?=
 =?us-ascii?Q?XIBPypa9zimIet3n2k/jucSyuR2MKhj/QdFppGBBDlgjmyL5rJPFVOb2zqln?=
 =?us-ascii?Q?l/Smglyl2kCxndeIiJtmD4gCn7nCqWxv3wZw6ua41Smk9X9JgD6Yg6lsqL+7?=
 =?us-ascii?Q?EeDc7qKCzqs2dQc65+6Ahwoho/528YJmO5C8KXvAOe09MdQ7rPA135Ez7D0p?=
 =?us-ascii?Q?0qq4BcMte5l1+0eiI0Cxhfa5xzpF0xm9yc0oJqcBNY9G75V2gTgm/CTFPnBN?=
 =?us-ascii?Q?x4nrkwdf0FUcHpBkg0ZpH6hxfKs5sRd7lFveLUwmG82wSnlvClPkxHopQptW?=
 =?us-ascii?Q?fQSGHZoHCajwlfkmWFtbk571V2TG6loSpTnPA5w5pPY8xZvvpTN0hT4OyLt0?=
 =?us-ascii?Q?61u9ZnSCdnBNQLPtIYyQbfXVqYXPc5aTj1jm7KmQqKgHXS6HIcvR1DHnD6Ll?=
 =?us-ascii?Q?EOsQbKQY8BqrACHxcYDZM4xhOK90wSRQJ3OrIEW4kWWyun1ekp4umRy3ENwT?=
 =?us-ascii?Q?H4MAnto+SOF5uUgq7LJUSXMzsTJdbKuYR9n509EmTRFPA6Xn7ceslyoOvnPj?=
 =?us-ascii?Q?ztigRfbkZUnAHPucn78CbdLMxQQOt9UmSsDDve3tkcDz3V1EXoeGFZVF6ix6?=
 =?us-ascii?Q?xUwr0jnAwwZ+9vaXWESFlW9GSKgQvJ76vMrs+m3VX3pGWJOR/bLS/2cDYQIh?=
 =?us-ascii?Q?uBOEbG/xZITOLXxNTNusT4uLUZ4Ti3OyXT1M5saZSRcVee+HPJVsFksZG28n?=
 =?us-ascii?Q?f1f0P/218FEL5pL1biJzWo0Opve+mEOvCG5vxJZYoCcCVZF/yyAa7O9ZGCPG?=
 =?us-ascii?Q?MB+sodJETtboVsvYdC1dnY9fzEcPfXn63fjHCRZ3FjW6bAFWjTlLMxbuWri/?=
 =?us-ascii?Q?mxvE3dKs6z4daiE9Bn2ZYztPZy8w5bxtjKedrU/DuIDflGzIm4dXm5y7+Ttf?=
 =?us-ascii?Q?uVc1RGXnGtD6CxlYGH+TYLCs4TEzKwtEZnHnHQcDCND60BNXBAhVOmXiBIRj?=
 =?us-ascii?Q?UmLBEsn3knM+tGLYiEO3FNa1EcDnqVYrOWYmA/fDDojEqqR0RJpKl9FR+xkM?=
 =?us-ascii?Q?O5j9lNVdHTm1XmkL6iZYtF2FY0uM/uWZ0+DVNSmgEQatSVzqgysr2id04qJU?=
 =?us-ascii?Q?qS9YXIGvk+ZDTjTD8d2ucVlRigST8MLuXtO4pBgHgU8X8xYSId8gPRLwqHsa?=
 =?us-ascii?Q?SeS7HwvGmdBaRn1TDyRk3iDQKrQSVBFA7nAQx3hZCzf19lfn+vsMtBHMSxyb?=
 =?us-ascii?Q?JIdo8xL/0IagWG1Uj4wnSlH64X+FfvrVvEG0ztKJwEQEAyafu55pPa9s8wwr?=
 =?us-ascii?Q?LqQHwSaHam2mE+B0uV/Dsdh5PgnMtffC02qXGbvl5n2KCCb3CKHC7LPwhO0l?=
X-MS-Exchange-AntiSpam-MessageData-1: 6GyBcca4G/lPNg==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f510e84-87e4-47e1-ad53-08df5f54b764
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:36.9588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5E5LLXOABUr3I/oog2e3odiuLYtEO8fKw7bGU5S7JkGK/8ZxiYn0ApoW2xKZ7vAEgF1Q12jfvBFnlBE4+bR7pw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-ef75cf/1797852160-A4AC8AE4-79EB5419/0/0
X-purgate-type: clean
X-purgate-size: 2356
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the 'numa-node-id' property to the cpu nodes in the Device
Tree passed to DomU. This information is retrieved from the
virtual NUMA configuration in the xl domain configuration file.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 tools/libs/light/libxl_arm.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
index 025030a4e3..46deaf2e19 100644
--- a/tools/libs/light/libxl_arm.c
+++ b/tools/libs/light/libxl_arm.c
@@ -595,7 +595,8 @@ static int make_chosen_node(libxl__gc *gc, void *fdt, bool ramdisk,
     return 0;
 }
 
-static int make_cpus_node(libxl__gc *gc, void *fdt, int nr_cpus,
+static int make_cpus_node(libxl__gc *gc, void *fdt,
+                          const libxl_domain_build_info *b_info,
                           const struct arch_info *ainfo)
 {
     int res, i;
@@ -610,7 +611,7 @@ static int make_cpus_node(libxl__gc *gc, void *fdt, int nr_cpus,
     res = fdt_property_cell(fdt, "#size-cells", 0);
     if (res) return res;
 
-    for (i = 0; i < nr_cpus; i++) {
+    for (i = 0; i < b_info->max_vcpus; i++) {
         const char *name;
 
         mpidr_aff = libxl__compute_mpdir(i);
@@ -631,6 +632,17 @@ static int make_cpus_node(libxl__gc *gc, void *fdt, int nr_cpus,
         res = fdt_property_regs(gc, fdt, 1, 0, 1, mpidr_aff);
         if (res) return res;
 
+        if (b_info->num_vnuma_nodes) {
+            unsigned int vnode;
+            for (vnode = 0; vnode < b_info->num_vnuma_nodes; vnode++) {
+                if (libxl_bitmap_test(&b_info->vnuma_nodes[vnode].vcpus, i)) {
+                    res = fdt_property_u32(fdt, "numa-node-id", vnode);
+                    if (res) return res;
+                    break;
+                }
+            }
+        }
+
         res = fdt_end_node(fdt);
         if (res) return res;
     }
@@ -1414,7 +1426,7 @@ next_resize:
 
         FDT( make_root_properties(gc, vers, fdt) );
         FDT( make_chosen_node(gc, fdt, !!dom->modules[0].blob, state, info) );
-        FDT( make_cpus_node(gc, fdt, info->max_vcpus, ainfo) );
+        FDT( make_cpus_node(gc, fdt, info, ainfo) );
         FDT( make_psci_node(gc, fdt) );
 
         FDT( make_memory_nodes(gc, fdt, info, dom) );
-- 
2.43.0


