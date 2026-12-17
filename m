Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE0E606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pm1xCCbb
Received: from list by lists.xenproject.org with outflank-mailman.1538075.1717270 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZ9-0003gg-32; Thu, 17 Dec 2026 19:55:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538075.1717270; Thu, 17 Dec 2026 19:55:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZ8-0003gU-Vr; Thu, 17 Dec 2026 19:55:02 +0000
Received: by outflank-mailman (input) for mailman id 1538075;
 Thu, 17 Dec 2026 19:55:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZ7-0003eO-Pb
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZ7-001whD-6N
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:01 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e08-e002-0a2a0a5209dd-0a2a450ce782-36
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:00 +0100
Received: from [52.101.85.33]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e12-f479-0a2a450c0019-346555212c5f-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:00 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:54:55 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:54:55 +0000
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
 b=BgHbi096urg03F9HSHnGdChqcgRL6/GbfgpSXv7MpzyxldvPnsL0T9sYa9wYSpx/4QBzmSbbiPt8Cyj3DylC5nbfdu4Gl7H06iUrvBM3vV+nSbt4FaKIuk8uLdZoM9TevKDiG779xKsBfMWykqJLNIfJ+IdGgfXLQt0rWoYIY+i8wTbVnCi7XRVk5bLH4kJ/Zrbju2P9bY6l/MOel1hk9Q2Y/EL63+2wt2mASD47Posac/V5JaqapkkRftT9NpKrxSP5+PJf82oMGMWY3el7nJ4XfZtJgfPfHVybU2rQqIlwi1h5Vvu0LPXd6APhIyzYT7H251kBaz5PbqzLi0owCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xKbYRzAJEicjG8AEQh8KpLiKUq94iaYByJjGTfulvHg=;
 b=KHMJrab4YNTirrj4KnyfiocLUxlYwPB6Z9S8BKL+n0h+9IYtAcYiazEvBVkm2LEtRjYKEeO3VFtiKanwwGvYMbHqJSy2YHN6d3Z1YLWWTYoM+FlOoFwXlBr7UGXRcxo1MfCrV+cr1wLOm9qOwxaq+L7R+A/FTCSlhQ3XeIz7Ap77VG3aojP7/UJTdYpNML0us5hAE+J2D1E5ye5XK/oauqqW4hsvKpjHDzddWkj+IcucPNx4wyUnWLnxBxUgDoit1GhENiB2iey94icw0/iekR3UkiwxLHyUNOH6pEvrhIJ2s06ISchAcnGbqyncbIZ+aPCZ6OTFNFJlgv7Qn81N2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xKbYRzAJEicjG8AEQh8KpLiKUq94iaYByJjGTfulvHg=;
 b=pm1xCCbb7iIXTZHkho3OofQt2Vdq0Bv+jhHeX9xX1mRtTaqtDmW+mlbTxiWm9bwQXQWTFdD/gjVlqpSx4OFxHXdm/3kS+0E16d/drEnOCp92/etapd5m8CfuQAKIocV79H+5neewy9F8/i+WLGh+Uwl76UhCrHDrBqfo0RptLDY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 03/39] x86/p2m-pt: report the frame and type of an entry that isn't present
Date: Thu, 17 Dec 2026 20:50:25 +0100
Message-ID: <20261217195101.15369-4-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0037.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::34) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 52a42786-6554-4743-67ec-08df5c779f76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1HSoGamp4px21LmK6ifUiHWJXzHd1OVYpYKcOS0AYCDBiHJoKuZFOBX9TdGMNEIBIgaL4iMCnRiHdDgSExfn3vhJq7g0IXSY99Ew8HhfeOikS2UfZcV16VfcT0umsav8R/L41bwAQSuzwwG+1KKCIYzRcUwR8dhJGxkt3RTBwZEphPyWAv/AXmJkPLAFQDeoBpWSSn9iU0ihLDmU93w9Wvaj14x6fsFdwHbst+AbgGZPpv+NSnyjjEVc2UpfUHxUVLvZbgLE3jgILy+LQebdhSmBD1aOYNk59CLaY67A9ztGRlV1/yJI1Zj7OKY+ukiuGScI759csrno8/XuurTrVzFY82X/Vvf7gMb4oGuJNkXQE6HQ4dy8F+MXdFVndUvp8SRZBCtc6GLii2k8smYojbVkWNo0rJXCAT7t99TDnHlIrBQ9u0IArYMVeMWUZr2wjwJ5/cReROscoza7Pbor4xxscIqnWiQ7oDlxetyEMRFuY0ad3HwhRRpwq1sauTHhtnz/6tyFG41S0NReCqtxRvklN6Qn0alFkM0uZtjVOlbfNpxRlUCdOqhjS537wPOqE1vvzC8hPtlMoGqptW/4C0GWUMkD+PdGwhchAjD4t8srxWoLcBvIuz+gLWF8eqqqldjQQXNiWSZ1ylkLa4CdCI/knlp8FrvnG3flEncxqO0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?76T3h57niZ4b1YMx8oznNhBGtHYBjg5BoUw+dyty1EzHtWa4VZPbxK/N2Ov+?=
 =?us-ascii?Q?fflKDQUNt2FEuED6PIrS/3mEjk52CKpeAjFE+oAOfIayuonXtK+/4PdQKO7X?=
 =?us-ascii?Q?KH6UlvRC06hVVTW2cT+JhumWReBeQRlulpgR1H5tH9NHHMKsQpnrCtN27SqQ?=
 =?us-ascii?Q?CHhDQ71SGloEBdFwDHg1v6GBH17FKoECSCx5MZB/DTBCh/uQV3eo5fkp/lF7?=
 =?us-ascii?Q?jx7D5psytxEs6O1TtYX5MCZ0ioWmPkCvNDYq94p1+ZOOupolcU+i7L+63nPc?=
 =?us-ascii?Q?3kARf0Fp44dzlxkYis2YymWIYBnsxXuSMHQMX/3P51Lg6PBmoUf8vutW7N7O?=
 =?us-ascii?Q?vnz5aY4eYhQdcpvCiMMQ09Ibl4XWZ5azlgqcT6RiZtnf+W6/fcEJ/GvqR7Kp?=
 =?us-ascii?Q?JsQXeeubRjVBGmEe7DxofPLKdWei/KeA8c3yraMOlg+Uw5B+i4NnBWNecssG?=
 =?us-ascii?Q?NHni2Z0rcEEQsozzxbY3FtQ+Su7YlDZPjuUbq6bM2hIc8qzVcipERru5FEiC?=
 =?us-ascii?Q?ZFHOGwybjrvebWWki6NOtSqjYZjhT4WrwbGNtRjL9/w2yGXemVFE/YGG3NKL?=
 =?us-ascii?Q?Ah9Ops1yQjWHiAv1F01+TgDyD/6wJX0+9ScNcbNkoDYxkpGQYxoMKpOuOaxY?=
 =?us-ascii?Q?fYmzVSI7dW5TA6JUU8MFCMs6OLSLBFBQrsbvs86eYxyXv55U6PauG8L/b65r?=
 =?us-ascii?Q?p6h4fp/24U2NXVQA2zlz/nIhfpqzDTxJHcxCFSPr072DSrXnaxdpPtUMB9j4?=
 =?us-ascii?Q?IFPvKK4Vrs9425PdFRGB1rEGZkoFwOGSCRY0kUaT+HGmeZMccE1qGbLCmx0f?=
 =?us-ascii?Q?pFmn9HGCR9hsux/KPcL+GJs+qbmnwTDLjwplPUZu+E89zFI+/6mDxWrb8bt7?=
 =?us-ascii?Q?B0yMh76umwQATyolurROYECiBr17t0DneyXYVje7WbM6yb8Y4xlFEtLP2flc?=
 =?us-ascii?Q?2j5VWlnRZzBx7TwLCWOrQPgOfe+nB4OeoHO4AJOByN3vhJS281IKD+OKAZSo?=
 =?us-ascii?Q?jgy3B13+oyG1zM4oRvjmGsYp+VkchHdx5P+hFy2jaAG4/CKNmg9U2DmL8a/Z?=
 =?us-ascii?Q?TrMuop+nl8OV62JESwOAXrrPlLnDYe221Ly6okl0dPhMRdUejI7lOIVz8pe8?=
 =?us-ascii?Q?6ZkocROlKESSeZ/IuUrAXEBpUr3+itHZgJ2piQ74su2nXnwmCvLchbfwSnfY?=
 =?us-ascii?Q?pCxHdcVSamsz8pU6txlnQQWdp1zrgKrX8iBjKq/NEGYJ3Xz5LTqlv8yFjCLb?=
 =?us-ascii?Q?F9mwUlDTXEtZbMd5RXQ25UGBh60yQglhJIjZETYOnx0vRg7t8uieDRqHOMDe?=
 =?us-ascii?Q?DDEnx7NY1IZCVBP9iCB9s5VVuO4nTKAfQHuciIaMwtrpfsVKJJ91fS29TQS4?=
 =?us-ascii?Q?s3HZ40Wwdd8nvbdmC9w0Y09M3JTpNYcqAOtTtLCncl5NVz08vuDP8gQR6vja?=
 =?us-ascii?Q?KyGBU7J3xXMjQ5p0EbIkPIqL8ROGcsYHidZCRU2YHy5Vbf0FY166HOUDISX4?=
 =?us-ascii?Q?b3kqGgPSanLr8brrf14/nyIg5iG37DvDpigxpxHQTu18dRfW6oIZ5OmQP8da?=
 =?us-ascii?Q?zuO1zbOJlWH524IHTbvEuftr/0983eqbZ87ZwGVkXvIAjvCpZ7t9OT8JfjMm?=
 =?us-ascii?Q?JASwQrl8/UsBSFWUqN1Sm5GEcriiaBu7wTmYFuiqkFsSKjzmhzh57iCP5KcE?=
 =?us-ascii?Q?bL1T3vhXksMtKZoVz9fZXDgwRO63UzbypFYTo5SQL3m1GqGI?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52a42786-6554-4743-67ec-08df5c779f76
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:54:55.7658
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XR2YGrkG0T6GHWheXBQmBZRLe9aokeWziFWCcJCJtMCQVQjUdTyP+Pt/8tQLIzFKvCJh9mdp6ScqAUjvzZduTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-d25034/1797537300-772D8A5B-E80893E6/0/0
X-purgate-type: clean
X-purgate-size: 2581
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A lookup with NPT or shadow paging reports a 4k entry that isn't present
as a hole, unless its type is a paging one.  EPT reports the frame and
the type of the entry.

This hides p2m_ram_broken from the callers testing for it.  It also
hides the frame of a page that XEN_DMOP_set_mem_type gave the type
p2m_mmio_dm: setting that type again writes the entry without a frame,
and the page is no longer in the p2m.

Report such an entry as EPT does, without filtering the frame by the
type.  A guest access to a p2m_ram_broken gfn then crashes the domain,
as it does with EPT.  It used to be forwarded to the device model, as an
access to p2m_mmio_dm.

Drop the filter of a superpage's frame by type too.  It has no effect:
of the types a present entry can have, only the grant and foreign ones
aren't p2m_is_valid(), and they are never mapped with superpages.

Fixes: 4d94df82fb32 ("x86: Add broken memory type in p2m table")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index a83660c38379..65562d13f378 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -859,7 +859,7 @@ pod_retry_l3:
             unmap_domain_page(l3e);
 
             ASSERT(mfn_valid(mfn) || !p2m_is_ram(*t));
-            return (p2m_is_valid(*t)) ? mfn : INVALID_MFN;
+            return mfn;
         }
 
         mfn = l3e_get_mfn(*l3e);
@@ -898,7 +898,7 @@ pod_retry_l2:
         unmap_domain_page(l2e);
         
         ASSERT(mfn_valid(mfn) || !p2m_is_ram(*t));
-        return (p2m_is_valid(*t)) ? mfn : INVALID_MFN;
+        return mfn;
     }
 
     mfn = l2e_get_mfn(*l2e);
@@ -914,7 +914,11 @@ pod_retry_l2:
 pod_retry_l1:
     flags = l1e_get_flags(*l1e);
     l1t = p2m_flags_to_type(flags);
-    if ( !(flags & _PAGE_PRESENT) && !p2m_is_paging(l1t) )
+    /*
+     * Report the frame and the type of an entry even when it isn't present,
+     * unless its type is p2m_invalid or populate-on-demand.
+     */
+    if ( l1t == p2m_invalid || p2m_is_pod(l1t) )
     {
         /* PoD: Try to populate */
         if ( p2m_is_pod(l1t) )
@@ -934,7 +938,7 @@ pod_retry_l1:
     unmap_domain_page(l1e);
 
     ASSERT(mfn_valid(mfn) || !p2m_is_any_ram(*t) || p2m_is_paging(*t));
-    return (p2m_is_valid(*t) || p2m_is_any_ram(*t)) ? mfn : INVALID_MFN;
+    return mfn;
 }
 
 static void cf_check p2m_pt_change_entry_type_global(
-- 
2.56.1


