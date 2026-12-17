Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80842606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M9/vzqr3
Received: from list by lists.xenproject.org with outflank-mailman.1538172.1717449 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHa5-0003IZ-Dc; Thu, 17 Dec 2026 19:56:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538172.1717449; Thu, 17 Dec 2026 19:56:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHa5-0003HV-7I; Thu, 17 Dec 2026 19:56:01 +0000
Received: by outflank-mailman (input) for mailman id 1538172;
 Thu, 17 Dec 2026 19:55:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHa3-0002yt-9e
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHa2-008Z2Y-Mk
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:58 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e26-bab6-0a2a0a5309dd-0a2a4503cc8c-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:58 +0100
Received: from [52.101.43.6]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e4b-fae8-0a2a45030019-34652b06378e-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:58 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:55:55 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:55 +0000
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
 b=avEYhLe/vtbIBlQQW+5sVeAiXMiazTRinrFopoAc0hM4pKCDSFZyTFEZK+k7kY9NL2C2NMO1QaGdnpSmXYMM1EpcHBFssd4rBi333M6uNHYRgxrsgDSsiItCMCfvMSQH/cQR8ReHskhjlCzN2CjmwTCl/bnPaNsT9/15j78Ui8CTSnYjqlJVTZRoeYkrvHk2QnZY42XaX6GyEzhxmGy4oZ/EZpCOgId3mR7aOam0y/ZxpDD0Nf/b7sQFiuRxrLfT5Nod3ypr0mXfi9I6KC9+ciWnP2+zc6nOjlPlTiTvp9GJYKnSW1DLpqE7pC/igT09osLZgrZbHfM5Lq2felJQLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+p/yBek3bG3xjwEVYYxxeU/s0u90y6STRbj3hD4jThQ=;
 b=G7BMR4MFD3R36C6C/cbzRpvScmSqV9dwXnUjTCJBdKSei8aIS18dxQNJHBRFrr7ulp5hfbbXxlp81sKc+XUopO754TD4AY+TWeUeARz9tFWchZti98HVPAaM2stvAGoqGY3VzNpGcwmAIemo1IEtaYnUYjA0GdQ/SMPW1N7Hr91TPIhw5gXs9RZ5AanOMUZ+/2+0Lm46sFRWvY0kUCONEEsrtHHEKmf0Erw2NLOUNmuakoQg1UMqmYgaNDIU3qs1n74CEnmBubxJPUIMdryoSMm0rpw9ppMmgRqgOLKxnF+sfTtoraCKxJF29d/SAP8z8GEbozbOifW8DUFTyUjtKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+p/yBek3bG3xjwEVYYxxeU/s0u90y6STRbj3hD4jThQ=;
 b=M9/vzqr3n9UEgpDvZbRTbAnZyWJyafMdFO6csWFpn7am72KyD1aQajA9RXtOndo4i/b/2DHdid5t1S6anhmosRLYScUtX0MWR8oei5GoJEh+qoBLgqHlKRsMyKB4iiMART7JeIuoW0XXFmUDozLUADCKuUJiLo64Jmg7Oi78q0Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 23/39] x86/p2m-pt: derive the flags of the entries of a split superpage
Date: Thu, 17 Dec 2026 20:50:45 +0100
Message-ID: <20261217195101.15369-24-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPH2EPF0000012E.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::608) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: 2392ac2b-a37a-48d1-6132-08df5c77c323
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xJI0FdYN7VxraLAaJup8hyM7MPiiExnXE0NtI6htygcaLo2oLbGqH0GU1SIraiYVjBFXouQ8Aa0df+JwQvILb9HV8jp/zO4NlNbNfd/lhlZ2ejIm3MYxwjfU2ExOWa4l8ZXI/QJFIYaqiLormRz5xUSILMCcUA04NJ+G3q5rpnTdi4HkDxRWjC45ZS6NVLg6rjW/634UMSdAX7rS5gwpxVIPDUuCo+BxBs2Zloj8STDz42mRy4hpzutENuhsGNWmp4vZyp88zkXmWdX7MXCzhJCplEz42z70YwsBQ5vgFp9r/Q2/ogd6tIkWnhBDubALnS3LQTmv31qMSJ3/kDMWirpCjcwrGm73XIm+OHDpEwY8QdxIe3jQEjO+grscXpXPDa4twG6+JETTIZQCVp7Sq1H9Xv0F0qlDxXQydlmpFXW+pGTY9z/1xf1WJGmXqss6Gvc0J5ZgbMQeJhr10y0mxJjlLePFXML+gqQJuPHBErhfVHGXBL92hCxP1tIVcGax20ir69gWds3W1ttJvrymPqQ5EVfqs6qqKPDsxLbz4jbdQPseoCgo6QJhq3F1Mw9825WwAoLS0+Bp+GmUUOaHFqqG2sb21XYjIPLZADbGRS+ByWeKgQWlBZ1fsSE6UGrWMjPuonrsN/qFf8jyW0L0LQHkMn3dpkNaJCg4OEdFUGI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DpMFP50gEI1dDbsbImiwRcV6Utos7Rba6MZGhr8bDNtXFHYog6v0KxCePzZH?=
 =?us-ascii?Q?+4XPCkzzDcNmvSwrOV/FvPZan/q47IuRItcACwQSRvVgkM+GMKvLfBFksUUS?=
 =?us-ascii?Q?SccPeEPFKA9ekJpuFafX7adqSqb3rXR9vc62IOXa/CnWsoPYop1ccMSa6+qu?=
 =?us-ascii?Q?rK3cEY2lh4IBohC0sbQCLXzAudOTAtPqAHBM/GDkzjRrOaaZGTri7iv4v7Ke?=
 =?us-ascii?Q?v7/rd5U04keccu76K3p/n8g3gudjrgp/R3p+tBwvEg49HVAYuTAV1dn58QCM?=
 =?us-ascii?Q?NjhDlqNau+yfePQ5bU4EAu2d300GUOkq1Vlol3c01/0plrCUNTrKy2G5hTuV?=
 =?us-ascii?Q?qcMGx/L89lfoxIbYaretyL8uUnh2m1Stop0WykGR3/UsYUTp3NISmCQQpRWv?=
 =?us-ascii?Q?gglMNH9IGhleeS6OKMVE0MjhHKZw+5qYElmhwsJZpWzPQCNHujyO62OoapJO?=
 =?us-ascii?Q?cnMY8cA7YwS9s5Z0D03r0+XHQVVTJUrEFnrZo1h7BxHxAIL0/DSay0eZu3yh?=
 =?us-ascii?Q?OrPPRhhHD2H4qe85pau5OXXYcSEyR1nLNqqBiB03prrZ3u4oH/hrG0XCfM+e?=
 =?us-ascii?Q?iKeX38/HmQfkFgBj9B8sSumXI+z9Vjt0dU9E48mbotDsllKukM+9bS5bxxtK?=
 =?us-ascii?Q?aC6+GaCVQdihiK/UiyEPWmsyxXa0L2Cr6evmX0679xuyq1JR4tIvBGNU1Bge?=
 =?us-ascii?Q?SjT50YNcQY57wHruVPr6L+4nn7iA40C2NdDYdQfi4+MyNxOfBx+a6eOXBiH9?=
 =?us-ascii?Q?dplxT1KI63v4O3S064Z+HCRypfDx5LAHjpsZmkwrugeI7gJ24DpW/vHZDKpP?=
 =?us-ascii?Q?YB50hDaUht17/Gg/8YWivYWgrjky60+n+mf6ZC7zh/SQptCSjET2QcKCwVwT?=
 =?us-ascii?Q?HTgvzF+zJAUfiDnZ7V+OAhLFiv7du/IM0d7AizF4JzZ/L6Y4uNCP7holdODk?=
 =?us-ascii?Q?u1QoYII+Z/VnzqaBfNZfhWmQDVWVIags4I8rcQCvRl6w4YxsrPn4xvT1TgIj?=
 =?us-ascii?Q?lLJas9WaLPg4mchcYqqbnwHbRCt5FoQRidhCWexn76Jj6A5Xt5P3png/sTwd?=
 =?us-ascii?Q?bzZcW7YmbSNaECQsD5lwf5l5ljogM2fuL/hJEN4qmiK88Ct6CgqXjGQ1knCA?=
 =?us-ascii?Q?khHcsY7QYUOcAA0MmUiJ6yzFhDaeNbMpT0L8R+TaDGon+/MuiAngt8eZXPDG?=
 =?us-ascii?Q?u5wGXsF1/h5tl1kT27ae9jHtq1Md5fRvB7bLn1jwYgMJBdiQ3ZVDd1fKjCy9?=
 =?us-ascii?Q?/CBYRxwh89XfxalYDLbbfmUM05vsGBwHv12e8qk2ozmSWnsWuyy39I3Ae/B6?=
 =?us-ascii?Q?hVSVIt2+pRH3VUOFcsqusB8J4R1pfH7TSRb3l1jAGw6mjvNR/bSl9tYwRwv9?=
 =?us-ascii?Q?EYcnaabTG4tHRsc7MQkgQgzRKk51TNLiKpCkasgZ8uBxhht1iIFk14skoyln?=
 =?us-ascii?Q?FSACtJnwlZ5IrwTM7zlWmtBtn5C9+QHQHdPncyBNZkWhrvEw6iWA3ZFjRY/D?=
 =?us-ascii?Q?J9EqhVVWWA9vOFxUcyrYBcMm61vyoRkY7B/W8Vo9nBY67za7u6JCa0XnMNBm?=
 =?us-ascii?Q?vliccdJclUzzkGev/awiYcBqC5Jr+ZSPSg77cFHOrcyRlbMyDmM/Is+uPxo0?=
 =?us-ascii?Q?e7P+b0SyKKCRrfWpmbkv87Vlg02f+ftdD7mldUGDGt13IZfzUdUDjKz+gbbX?=
 =?us-ascii?Q?otPsgj4/SqbDrHbMQ/Moy5D/Nu3XS8N9lxDKtwnFOX2RtV/5?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2392ac2b-a37a-48d1-6132-08df5c77c323
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:55.6146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aQK2niy0capSJHv1NmUbevh5vJ48igoQC5aOk+1w27TLKR9465Lz+PbHVpnch5/UavkCNgPR9loKUQe+IVQGag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-33051d/1797537358-6E0D14E9-73933F2A/0/0
X-purgate-type: clean
X-purgate-size: 2593
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

p2m_next_level() gives the entries that replace a superpage the flags of
the superpage.  EPT derives the permissions of each new entry from its
type and frame.

The two differ for a direct MMIO superpage with a frame added to the
read-only ranges after it was mapped, as for the MSI-X tables of a
device.  With NPT the new entry for that frame stays writable.  Shadow
paging has no direct MMIO superpages.

Derive the flags of each new entry, as EPT does.  The entry for such a
frame becomes read-only, and UC instead of UC-.  No change for any other
type.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index 34a65d439697..09f2e50c5abc 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -248,8 +248,8 @@ p2m_next_level(struct p2m_domain *p2m, void **table,
 
         case 1:
             /*
-             * New splintered mappings inherit the flags of the old superpage,
-             * with a little reorganisation for the _PAGE_PSE_PAT bit.
+             * The PAT bit carries over: _PAGE_PSE_PAT of the superpage
+             * becomes _PAGE_PAT of the new entries.
              */
             if ( pfn & 1 )           /* ==> _PAGE_PSE_PAT was set */
                 pfn -= 1;            /* Clear it; _PAGE_PSE becomes _PAGE_PAT */
@@ -270,8 +270,18 @@ p2m_next_level(struct p2m_domain *p2m, void **table,
 
         for ( i = 0; i < (1u << PAGETABLE_ORDER); i++ )
         {
-            new_entry = l1e_from_pfn(pfn | (i << ((level - 1) * PAGETABLE_ORDER)),
-                                     flags);
+            unsigned long epfn = pfn | (i << ((level - 1) * PAGETABLE_ORDER));
+            /* The flags of each entry are derived for its own frame. */
+            unsigned int pflags = p2m_type_to_flags(p2m,
+                                                    p2m_flags_to_type(flags),
+                                                    _mfn(epfn), level - 1) |
+                                  (flags & _PAGE_PSE);
+
+            /* An entry needs re-calculation if the superpage does. */
+            if ( (flags & _PAGE_PRESENT) && _needs_recalc(flags) )
+                pflags &= ~RECALC_FLAGS;
+
+            new_entry = l1e_from_pfn(epfn, pflags);
             rc = write_p2m_entry(p2m, gfn_x(INVALID_GFN), l1_entry + i,
                                  new_entry, level);
             if ( rc )
-- 
2.56.1


