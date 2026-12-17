Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71669606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QdbiB/XK
Received: from list by lists.xenproject.org with outflank-mailman.1538079.1717288 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZD-0004DP-MF; Thu, 17 Dec 2026 19:55:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538079.1717288; Thu, 17 Dec 2026 19:55:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZD-0004DC-Il; Thu, 17 Dec 2026 19:55:07 +0000
Received: by outflank-mailman (input) for mailman id 1538079;
 Thu, 17 Dec 2026 19:55:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZC-0004AS-9l
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZB-008Yrs-Mv
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:05 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e08-bab6-0a2a0a5309dd-0a2a450bbb0c-16
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:05 +0100
Received: from [52.101.61.51]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e17-b7e8-0a2a450b0019-34653d33d797-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:05 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:01 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:01 +0000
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
 b=wgDRuvnzV6o5IucxUTcMNS/C1oh+t6v74TQRiu5TFr0ThDGRWq4F4Xu7Vt6fkxVu+5CoJqoNqgJZTvk63Ucmci8FvhHlDzRO1xYD0U0K1lBSBqbK9lRWJEGiZnGhUj4Fxeb9RHwteMBT8Xo5ujGL2fs061dFRKDExcMoyH+MWRZnLVwuMc5lSt7YL+qLHxZJ4tkbIdk4m/tAxdWT5E2tTlcjTfCnd253qJJ3j9l3j5n69C9oCn4Hz9bQpTr6P3XiZBbM2SrruxGbFt8/SlcwZji+ucjUIV6WzaltlchUyaHngCGjzbcFYyIcTEWALZPuiz7sHhw/JvbBayH3WOB1dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1lzjzBo0L7ck5P1zTZ4hKwffTcnTLatPFy5vlkrQGEc=;
 b=pSgS+WG7l6eGPZe5jV4XPDtHNcYNSmoqocas5/cWcxzE0NMGHLFaNMPU17Dx3StRW08/aPrN9msFLjnvkgfs3Uom/V7p03TGMN6Y8PfWfJNGpQHjfZIflEJm0brl2fR1VFqeFRDOntdScJhdXVSqgLU4W6mjfzyvK2WqwixP1I6AAyD4HiY0hO7603FGu+yAseGLFkP4jcTn0WRB9Rtw4wg7nKcNuCks6UsZ7H8eUBa78Gm5tZHaHAAPV6syrJoy9JlQlcyzPUk5xztvI5mbyZKqVfjW6czsf/8EiFrXxiIWdL9K/t+/TVrDp1VkPWlEi4OlalID7RJYXaBpM8MkoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1lzjzBo0L7ck5P1zTZ4hKwffTcnTLatPFy5vlkrQGEc=;
 b=QdbiB/XKu4wjIShde+t+cSdmgFhnTmoq9Ff20yCe/A+3hqcFQ76qUQwjRXDnzHteUDy2PTday2YiZ9nFNbAxiDjzgkNKoHqtY5oYyiwGr95+NmsKvgeg9abDmU97a9VMrMR5ny6K/oRxUiL9RAvRpq/14OJN3B7WP4IMLi6CDco=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 05/39] x86/p2m-pt: report no access for a gfn without a mapping
Date: Thu, 17 Dec 2026 20:50:27 +0100
Message-ID: <20261217195101.15369-6-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0059.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::9) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: cf142e3f-7c93-4fb6-a5ac-08df5c77a2e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zYuiiZYOSSUCQmFePFxUmGS7g/eDXsXHJs3GTQkAyNuSEnuGLbcmUXJ6mtPWUtLFvgtfRkyW27kNdTb9MS8it1wxT3qesEImfGSr6t6J3HvTzZvT2Dnp2BAO3y0W/YJ/1duGSC7QBdL/v+rnQ7BeUnNcFq1MLns6KIWurqooRY85TguXzJYFPZd/0saGtrgox6/Y2iLikezqjiqNYfEIM7FtG8FLKJhwlSwHMvW43zEpnWNm8u2n+MVr5TctV8eP1Fv39PWA9CFTGP3X1LfGOIzZixkI30OfByJcu1P0efjQR93VCdj4Cy5UcM3woxg7pej1sKeY4CJygDBywRE/65Oqfq2PO6KKr6evfX2KTHfn23pLemylK+L0zC5lojCg1TJpnpI3XccO/EB4KSrh9Rxxks60Jk49dvPcMa8KSgf0QuZjF3g9sDBhjD7RvGuMTF1kax5at9PGAKFjcw7rUb615EBNsMSzMSLYvKcTpCsj6xD8PAsOSMNiEPUJRJqbsl6ZkzFnfsQhQFlaFi3xU50AxLQQqOe8gErfBgI433AZTCPDzFbw9fgSpSxbEiXgPjEEH0X2TESv5VUm8a8hxZ5lsKFvZ/TNycZWLyVY2FjQ4of0k3xP9hFDmYIhHCk5XhQr1rkzE+2+fuF3nI0w/9kbfjSFq/lt+iHSR3U4CM0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tVD5z7b8MrituC1aY10BCUkqnV+Cciq0Sj2/aYP9ATtZkvWL2R83hrwKbWIs?=
 =?us-ascii?Q?kseoyvRSRYdVSl0dPqi7BbyuPnbP6G8QHQW8RDQI0BLdvQOdz7vaf6PcmXvy?=
 =?us-ascii?Q?a4NEGBdbui5mwAKWBB+0PMhuL4sBvudxhPRktXnML5WktzqygUwcMRwHXJzf?=
 =?us-ascii?Q?IVJx3LEGdw//NdHFUK/I+kfFACCIh/CxUXLaE2H/FZqhi2mhfmbYNPpSBIst?=
 =?us-ascii?Q?Gu0wuA9S3Ht6rPaYb71Pgz2YceB20ccdD1jm1ANTY+blw1Hb6cy0Sy+W0Eop?=
 =?us-ascii?Q?0NF8h0LzFy8SPqKpdJh5Eqot8z9NmY0Dfjq3CRNCgbZiYKZ5KRXrTJaIx3FM?=
 =?us-ascii?Q?9d7gxRWZOxNUc6N7jRFPRe8q9f1kA+mK3jOfmp27iQlmdSfAEcR16H8JC9Qs?=
 =?us-ascii?Q?aFADs7XdRogdNO4UgfhhYdF0XwbkZQr1sDQdxx8aSAo7s3SVCPKXKpqG+f1A?=
 =?us-ascii?Q?U4hwqdkZL2xtgydfXwraky7BbBEpx7IdrzH4g7mgNB6wV8IzQkNURzelI97m?=
 =?us-ascii?Q?PfRiZcsm5SFEIvzcV4FpGmPn6g9VkyJe8UGlt/5VsFvkhUiC3o5toLV5TR6V?=
 =?us-ascii?Q?DU0BjHpGEBfZuJy6WZX5PWwcsIX0Wj0EA+rEg4Mdk6DhzqjeEAd2cqD/bp4N?=
 =?us-ascii?Q?CQZ9Suz9jWkHb4B97uDu8Um+7AUArBl2IbrP54kCMeAMaYvmjUMlU9b4krK2?=
 =?us-ascii?Q?dWQir2ndQOrhYgPfZ06DsMMRnalZLSZh/XzSD+VPuOHWSmug4GRCNl3EA+6a?=
 =?us-ascii?Q?Qq8nFO4voL5ZmjWCq+porXb5bW/6ejbnt0GTXftBzhrYzjmaFHy3aoePYyS4?=
 =?us-ascii?Q?by/+/NAyVsoEHjyiARK/s2K5OkjdSJ0nA6G977FEZ1XqOQbdZzH7lItgy5Nw?=
 =?us-ascii?Q?crbWOvaV7ZZ0DOcBXceEocDXSaweQgbzstTe7UJ35isfpGhEIWLjH/lDHzoZ?=
 =?us-ascii?Q?eWxnAmmWO5im1heBLYcoZ24PNuJP7ayNY0tEbdqJzDq7zVZFGaghi5F0ijor?=
 =?us-ascii?Q?EPwQuwZjK4zY2RWenLWRTjY1qXSu+zoNWfyIduKoqvHgkmz16xDZWpJBFbWT?=
 =?us-ascii?Q?WUUynwSbU1jlm/EVHEQVcZZ82j2oVxqWR4cDPHQIyguiqKHxCBtC1ConjrQj?=
 =?us-ascii?Q?DIW/xIhS6xkCX0UfilDuuiPobe85wZVSLkCMOHi4TS4Cy69VEPSdhYqHzhFh?=
 =?us-ascii?Q?l7fW4XTJesjU05U8IEEXQohBNT+bXz8+eZPX46qwLvqTyleEhuG41UskmKey?=
 =?us-ascii?Q?uRFCy0b4UXhDxG2TRd6GTv+ACRIA83GgkkoiJRezImWr0ZF54M+RPcdOgQVF?=
 =?us-ascii?Q?HFEAJsEmfhAa2sC3dRxLiwsXG23mAd7E0DyPFtiOeIFVXhTt2USZikm6118m?=
 =?us-ascii?Q?K+RkIeyGYqBfRdxPKADkgpeOWerbPP0iF6OPQ4WkytWHop8KkkjaBGZmG7lk?=
 =?us-ascii?Q?8BWj31IPj4QqAg4JjFpCfUelkVI/AhVu9PUzw98FvBWhoaQjMy0WPFU9KW6n?=
 =?us-ascii?Q?JvYifJWVyyK4Hd8O1s7IqKKTHKz6nb3cXkZOCqeDEgpY2kBWT1mst9+15HhF?=
 =?us-ascii?Q?kV1H+xytmwzQEGGbJvvJ2fZRxgmwtHV5neTSgFu9kHa2ILmQXOPSaEY1tCRq?=
 =?us-ascii?Q?eXjtzLaMexbgXZInWDJJFjLKZV7mtQOSYwluo79b1c7mAFvlvPkgnNIWBYM+?=
 =?us-ascii?Q?rFFtpWgU07xjjbVqBe0VSwPoFBFJioUMu4xfyNIEU0Hrhqql?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf142e3f-7c93-4fb6-a5ac-08df5c77a2e6
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:01.5391
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W7frs5kGfgDdU8ifghN7VruFHmZ/I9PkJQ0/p3f3V+zWLAwvoqBdBlMGGoXttoavUYCUgTfa0bWg0PtTJ9HgFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-42698a/1797537305-192CC9EA-920AC4B7/0/0
X-purgate-type: clean
X-purgate-size: 2177
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A gfn has no mapping if it is a hole or an unpopulated
populate-on-demand entry.  A lookup with EPT reports no access for it.
NPT and shadow paging report every access.

Report none there too.  Only p2m_remove_identity_entry() tells the
difference: it no longer warns about a hole, as it never did on EPT.

Fixes: beadd68b5490 ("x86/IOMMU: move tracking in iommu_identity_mapping()")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index 65562d13f378..e3b733541293 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -792,8 +792,8 @@ p2m_pt_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
      * XXX Once we start explicitly registering MMIO regions in the p2m 
      * XXX we will return p2m_invalid for unmapped gfns */
     *t = p2m_mmio_dm;
-    /* Not implemented except with EPT */
-    *a = p2m_access_rwx; 
+    /* No access for a hole.  Any other entry reports every access. */
+    *a = p2m_access_n;
 
     if ( gfn > p2m->max_mapped_pfn )
     {
@@ -854,6 +854,7 @@ pod_retry_l3:
             mfn = mfn_add(l3e_get_mfn(*l3e),
                           l2_table_offset(addr) * L1_PAGETABLE_ENTRIES +
                           l1_table_offset(addr));
+            *a = p2m_access_rwx;
             *t = p2m_recalc_type(recalc || _needs_recalc(flags),
                                  p2m_flags_to_type(flags), p2m, gfn);
             unmap_domain_page(l3e);
@@ -893,6 +894,7 @@ pod_retry_l2:
     if ( flags & _PAGE_PSE )
     {
         mfn = mfn_add(l2e_get_mfn(*l2e), l1_table_offset(addr));
+        *a = p2m_access_rwx;
         *t = p2m_recalc_type(recalc || _needs_recalc(flags),
                              p2m_flags_to_type(flags), p2m, gfn);
         unmap_domain_page(l2e);
@@ -934,6 +936,7 @@ pod_retry_l1:
         return INVALID_MFN;
     }
     mfn = l1e_get_mfn(*l1e);
+    *a = p2m_access_rwx;
     *t = p2m_recalc_type(recalc || _needs_recalc(flags), l1t, p2m, gfn);
     unmap_domain_page(l1e);
 
-- 
2.56.1


