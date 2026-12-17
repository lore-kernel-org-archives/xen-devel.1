Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362B9606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EDwjDKky
Received: from list by lists.xenproject.org with outflank-mailman.1538162.1717420 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZx-000212-V4; Thu, 17 Dec 2026 19:55:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538162.1717420; Thu, 17 Dec 2026 19:55:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZx-0001zs-Mt; Thu, 17 Dec 2026 19:55:53 +0000
Received: by outflank-mailman (input) for mailman id 1538162;
 Thu, 17 Dec 2026 19:55:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZv-0001ae-Tm
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZv-008Z2Y-Ao
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:51 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e31-bab6-0a2a0a5309dd-0a2a4507b736-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:51 +0100
Received: from [40.93.196.29]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e39-b4ea-0a2a45070019-285dc41dc1f1-7
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:51 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:55:47 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:47 +0000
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
 b=KE66uderPMoTjwVfLkk6+LhN7zoJIylH4loiqfTBlr5Ju4w0Wld4O2Hxltgj+qCjYoQUHcgtpD4DcGkUikqfNqpN+5vCkW+uQpKDCRwObrqU/wvzbUDPNjT8njqzjpTfJXuTybI4GDL3N5jnsRwwht6AdqlkwDwLvF5E9ljR7IKiMjwILZmgm/PLLZbjzyTddDdEhX7cE629xYbzcLBOEhM+5g2Q/D/brQOFNsbPZelWzpCjsprx8ATrglt7oxZePZqgS0vaNmu58xAcqciWcPLzLhE3/LzzReK9QQ1GEhLUdattWxHmrzkamz0kHe4vLBzxlF1AzwQksP0YUNhfFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4fvleM9G+tMv8owVjO+aw081T7VpM+GK35HlnnNvAgw=;
 b=CHvlIUYVwL8aG4E6CrGb1T62GkB9zrGWvplAI+SKl+XahYe/Q5iGka1VLadM2ESNWRM2dLD2+gmOscly0NRUXdRWFiVpCRveO4VbENZfzAnu9g8FpOQYn9wo5OYBhOF5VlTd/m8aO/FiHmFVKMQ6pwYJmZ2NYS9zEmpHlEPJeomaYKRvYl2eZbds887fNrTg16LQG1nOyBsWFcRysYn2SuEaefA0iic7S4+GQBkBy62kvKnucCaVcUvQzcyXW06s1JHy3zVJ8n4+y2uYIqJ/Qv7SJzzHK9/GykZm6vhySnQnKe+9NtE8Wc1HJITPuA+obVdt20tWmd5dKoyK8rfJEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4fvleM9G+tMv8owVjO+aw081T7VpM+GK35HlnnNvAgw=;
 b=EDwjDKkyYnFNH1Sl4JIVwyDF3B9SNNDj6VQcr4+Ad49fT9jf9bUFcH3oTC1CdsOETu5sA7rmUh5Cli7He2wwXpcOy7f+C0Okq4u77sbMk1HiIJVGGVO4hTJl3MrHSGbhJFpRos253+k/w97WqSG8E0bCO7c15W6UT7OsqapJ5MI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 20/39] x86/p2m-ept: switch to the shared lookup
Date: Thu, 17 Dec 2026 20:50:42 +0100
Message-ID: <20261217195101.15369-21-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0186.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::15) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f25918e-ce0c-43ec-2665-08df5c77bde2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3ckC1z6EpT+kTuhcUMZ270x+S3XyK2n8dbIOUqGRzBLT+5TkocEsdII2vwar3L5vI2g6dYBKE6fIl//hzaEZ3jfVkI+5udjuWSYZ83WTvM0HV3ATQkLVHXAGAHAl+NqHm1aMDEeBb7fhmMNBKkv97llsrHsTG7UsUKM533O1AjSeEDf0skPKpf1HsyPEdNcRpkIb67yud7jAje2l7ZI8cN20Be2jOCnDVh4vEI5YrF052p+6NcLatt+f4RfCtpFD12IMnmIeyDsasElrPMDtAVWibLleuyMYQUDz3oin7wt+0xvMHVvV+w61vV3pT7wV9xc6KVIRaOVjaZZS+LdLq4OxrjEHwvNwWA0/BxJ0sQiIfgxJOhv7zDXGCiRj4aelBXLW7gCtTvUx80+SjZ7++gXrgqjRh0sBxEHhPknLuCZx90DnJtk6LLKRBy1IX2qQghRkTlnyQzYb0ndrcRni9YRn1/rxs2TIFLX9CdzY9CWyQoILafJqVtEGc1tuTatcpgoOB91W3gk9U92LIQFTG1GdMcR7APOUipFipsV6jZoVSMhQQ8lIoRaBaoEp1n04kBYHXLztwmTbEjhHex7jUlrjFF3TQqyyrW3l7k8AG3XySWlbOubK5uC6h1Z7tiuhkH4Zx+DsxIbvHEhkqxJ3FvFctfYTjh7UuZJVI25bf4g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cysJjWanjORJilpIMZZEcopvjfR4W/oThbU25tCTiE0oR0yN5PewUGoddg+7?=
 =?us-ascii?Q?Hg20nYinG7a/Uy43ycEkk5Q+zjQYI4MgTXuIvQNF7Q2CnA5nJXAMzIF+JPYw?=
 =?us-ascii?Q?7xGKGkLeEwHGt7KYeiNNe/Vvv1M1EpuyYtbbPoJ4NCkRJRtVG1V61oXuwcLK?=
 =?us-ascii?Q?VCdM+/HM8UxDaccy9CBwWDEp3Dqu/1kh+oPt0Gh6ZhGGXXCkaxkzBJlt2lQP?=
 =?us-ascii?Q?ADsLgpcLMeSd41sfat3GvIuZ6l6FXoih9KdTzCBAqs05z+VtKMjUQMvs9yaq?=
 =?us-ascii?Q?ck/eHffeFBfSvj25nt5yl6TNCOupdN3u8udCOGMFZ/Rd8oMEp2xyli7o2RbL?=
 =?us-ascii?Q?N0ii0huzuPJ8UUp63nYv1onqwFf9ZSQ+YAalwkJ8le9mkMDMBjXidKxCC2/k?=
 =?us-ascii?Q?o2aLC45mDLdB5E94siLQFoUMlWW56GJZd5YmOdQc1Usr13eKRThtj7ppax3X?=
 =?us-ascii?Q?a8fcvqvdhZW4lATz/YhH8RsyQyYVZfdJIuh/qJNzt70NXCz5WhRA2xAZHgxh?=
 =?us-ascii?Q?BbvdE6tMHogkg23WnHuJYerPXHVo7AEg5n125nIFKqDzcG4wwtgWkfBlRuam?=
 =?us-ascii?Q?7+ue6V7CEAzsxlZS94FeZllQ9ecAX/mhUYhnWszr2U5bG9CRH/l9m69MJeAo?=
 =?us-ascii?Q?itOTKF+tm/yRFzcyMCY1O4QtoFLI2g1KeOEzzgJHjgkGrqPYjWyvLVBaYcjL?=
 =?us-ascii?Q?TNy1NqPQGG2RpEyFQ604rks4J+GZCcXucQVM6SPFvrLDDJBGsooL2qoNrvw+?=
 =?us-ascii?Q?y0gQ8OL4uwz2tb4AgIUk5e8SlsIVRnN/VrTcg3LQR2oF+3xHPcppAMoSmhrU?=
 =?us-ascii?Q?8cBpgopzCnTVmaK37dFZOHV0a6m0Zgi6hLK0h44UtFfvv8wuQTsFhFVRF7WG?=
 =?us-ascii?Q?wpxOS69yyC2Fdds0K/VZK75fZH2EAQ23pkxdMVrLYPhEYprl6buOcPi6/htQ?=
 =?us-ascii?Q?LjKlbgP2mjYf3k/XUFIaXqx3c6yWpKeaKjoQ+JrgIG8LL1jpGMZ9kvRsSzhq?=
 =?us-ascii?Q?HkwjH3KuyF62P020hlLx/ZdDmkH811U8OXYyMTyQulvd58qv7skcTHrzBxmq?=
 =?us-ascii?Q?nMhlXMoGV9qAO8iH4QkM3JUPIcxqkDFotsafM34fG7TKjsVNPptt4IWx+OwM?=
 =?us-ascii?Q?HCU+3xRxc/NMbJFaFiztCvaaaxhsqh+1G6uARu4b4a2rHyTZ6Hg1hCKSVg3Y?=
 =?us-ascii?Q?bCfUVTyMs/sthfFMUGMVJxwCQ2OtWTbSVzILKNEutoQJogvjpr+3B/575iAE?=
 =?us-ascii?Q?Ap1MFOXXYGfI6FwQbP6HtkO5B6DGMNS8lcby8VkeUB0LjaONndmLM7iA2bi0?=
 =?us-ascii?Q?YD0hC2Lt8kmpchO+79VlrTsh+ivstE/sS7PUb9aF+kwoIA3Z998hCq7Q7XFJ?=
 =?us-ascii?Q?r1nvUZdf3HV0A66+h6pG2zPmI7EiT3ZNdQhW0VLJ4NqWdGhg8t54fUUtMlB7?=
 =?us-ascii?Q?7Y0DdrtV/TBOMMk6db2CVP0d3ZuPLiWOXEfzOZyF+0EMx59pmzCydwY1MoXM?=
 =?us-ascii?Q?YcqWg98pchm48eAVmWC7EnJ7+qh/eEwcdgyjMMiO9kDhgIPr1NrBv3uQOO2h?=
 =?us-ascii?Q?MfdtjdGrj6xTMJ5kZWm45C3Whg4FULCzVaROrajbVvSUTFhalJrEARIwcxDg?=
 =?us-ascii?Q?XzuFxn0TLBrrhpilQRpLX7oXwC4ejPFg4oD+GCklSIgy11/2rJPSS8bYjFVO?=
 =?us-ascii?Q?oezsMQpQKASKmfCI5nRNB5YtLrNEKlzoVoJfJjQb061vwLrn?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f25918e-ce0c-43ec-2665-08df5c77bde2
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:47.0392
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5V70nxP1HxVozB/JStC/HgYkYhoKAw6cQVc+nuyOE+3jDdHWifldjaKg3tqdEE2Tz/wkCTJAc3FrJcE1JCmQjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-ef75cf/1797537351-344CBAE4-004EC304/0/0
X-purgate-type: clean
X-purgate-size: 5759
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the layout of EPT entries, and look gfns up with the shared
walk.  ept_get_entry() stays as a wrapper, for the get_entry hook.  EPT
asserts at init the bit positions the shared code relies on.

Functional changes:

 - The assertions p2m-pt.c had on the frame of a RAM mapping and on the
   paging mode now apply to EPT.
 - After populating a 4k entry, the lookup reads the entry again and
   tests it for populate-on-demand, as p2m-pt.c did.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 131 ++++++--------------------------------
 1 file changed, 20 insertions(+), 111 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 266438610a33..8e7284e57397 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -1051,117 +1051,7 @@ static mfn_t cf_check ept_get_entry(
     struct p2m_domain *p2m, gfn_t gfn_, p2m_type_t *t, p2m_access_t *a,
     p2m_query_t q, unsigned int *page_order, bool *sve)
 {
-    ept_entry_t *table =
-        map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
-    unsigned long gfn = gfn_x(gfn_);
-    unsigned long gfn_remainder = gfn;
-    ept_entry_t *ept_entry;
-    u32 index;
-    int i;
-    bool recalc = false;
-    mfn_t mfn = INVALID_MFN;
-    struct ept_data *ept = &p2m->ept;
-
-    *t = p2m_mmio_dm;
-    *a = p2m_access_n;
-    if ( sve )
-        *sve = 1;
-
-    /* This pfn is higher than the highest the p2m map currently holds */
-    if ( gfn > p2m->max_mapped_pfn )
-    {
-        for ( i = ept->wl; i > 0; --i )
-            if ( (gfn & ~((1UL << (i * EPT_TABLE_ORDER)) - 1)) >
-                 p2m->max_mapped_pfn )
-                break;
-        goto out;
-    }
-
-    /* Should check if gfn obeys GAW here. */
-
-    for ( i = ept->wl; i > 0; i-- )
-    {
-        int ret;
-
-    retry:
-        if ( table[gfn_remainder >> (i * EPT_TABLE_ORDER)].recalc )
-            recalc = 1;
-        ret = ept_next_level(p2m, 1, &table, &gfn_remainder, i);
-        if ( ret == GUEST_TABLE_MAP_FAILED )
-        {
-            /* Report like it's done for a 4k entry without permissions. */
-            if ( !is_epte_superpage(table +
-                                    (gfn_remainder >> (i * EPT_TABLE_ORDER))) )
-                goto out;
-            break;
-        }
-        if ( ret == GUEST_TABLE_POD_PAGE )
-        {
-            if ( !(q & P2M_ALLOC) )
-            {
-                *t = p2m_populate_on_demand;
-                goto out;
-            }
-
-            /* Populate this superpage */
-            ASSERT(i <= 2);
-
-            index = gfn_remainder >> ( i * EPT_TABLE_ORDER);
-            ept_entry = table + index;
-
-            if ( p2m_pod_demand_populate(p2m, gfn_, i * EPT_TABLE_ORDER) )
-                goto retry;
-            goto out;
-        }
-        if ( ret == GUEST_TABLE_SUPER_PAGE )
-            break;
-    }
-
-    index = gfn_remainder >> (i * EPT_TABLE_ORDER);
-    ept_entry = table + index;
-
-    if ( p2m_is_pod(ept_entry->sa_p2mt) )
-    {
-        if ( !(q & P2M_ALLOC) )
-        {
-            *t = p2m_populate_on_demand;
-            goto out;
-        }
-
-        ASSERT(i == 0);
-        
-        if ( !p2m_pod_demand_populate(p2m, gfn_, PAGE_ORDER_4K) )
-            goto out;
-    }
-
-    if ( is_epte_valid(ept_entry) )
-    {
-        *t = p2m_recalc_type(recalc || ept_entry->recalc,
-                             ept_entry->sa_p2mt, p2m, gfn);
-        *a = ept_entry->access;
-        if ( sve )
-            *sve = ept_entry->suppress_ve;
-
-        mfn = _mfn(ept_entry->mfn);
-        if ( i )
-        {
-            /* 
-             * We may meet super pages, and to split into 4k pages
-             * to emulate p2m table
-             */
-            unsigned long split_mfn = mfn_x(mfn) +
-                (gfn_remainder &
-                 ((1 << (i * EPT_TABLE_ORDER)) - 1));
-            mfn = _mfn(split_mfn);
-        }
-    }
-
- out:
-    if ( page_order )
-        *page_order = i * EPT_TABLE_ORDER;
-
-    unmap_domain_page(table);
-    return mfn;
+    return p2m_tbl_get_entry(p2m, gfn_, t, a, q, page_order, sve);
 }
 
 void ept_walk_table(struct domain *d, unsigned long gfn)
@@ -1488,6 +1378,23 @@ int ept_p2m_init(struct p2m_domain *p2m)
 {
     struct ept_data *ept = &p2m->ept;
 
+    /* The layout of an entry. */
+    ASSERT((ept_entry_t){ .r = 1 }.epte == P2M_PTE_READ);
+    ASSERT((ept_entry_t){ .w = 1 }.epte == P2M_PTE_WRITE);
+    ASSERT((ept_entry_t){ .sp = 1 }.epte == P2M_PTE_SUPERPAGE);
+    ASSERT((ept_entry_t){ .mfn = (1UL << 40) - 1 }.epte ==
+           (PADDR_MASK & PAGE_MASK));
+
+    p2m->present_mask = (ept_entry_t){ .r = 1, .w = 1, .x = 1 }.epte;
+    /* An entry with only suppress-VE set is empty. */
+    p2m->used_mask = ~(ept_entry_t){ .suppress_ve = 1 }.epte;
+    p2m->type_mask = (ept_entry_t){ .sa_p2mt = 0x3f }.epte;
+    p2m->access_mask = (ept_entry_t){ .access = 0xf }.epte;
+    p2m->sve_mask = (ept_entry_t){ .suppress_ve = 1 }.epte;
+    p2m->type_recalc_mask = (ept_entry_t){ .recalc = 1 }.epte;
+    p2m->type_recalc_val = p2m->type_recalc_mask;
+
+    /* The hooks. */
     p2m->set_entry = ept_set_entry;
     p2m->get_entry = ept_get_entry;
     p2m->recalc = resolve_misconfig;
@@ -1504,6 +1411,8 @@ int ept_p2m_init(struct p2m_domain *p2m)
 
     /* set EPT page-walk length, now it's actual walk length - 1, i.e. 3 */
     ept->wl = 3;
+    BUILD_BUG_ON(EPT_TABLE_ORDER != PAGETABLE_ORDER);
+    p2m->root_level = ept->wl + 1;
 
     if ( cpu_has_vmx_pml )
     {
-- 
2.56.1


