Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC501606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F0EfX532
Received: from list by lists.xenproject.org with outflank-mailman.1538216.1717512 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaQ-0006Uk-0l; Thu, 17 Dec 2026 19:56:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538216.1717512; Thu, 17 Dec 2026 19:56:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaP-0006Rd-GL; Thu, 17 Dec 2026 19:56:21 +0000
Received: by outflank-mailman (input) for mailman id 1538216;
 Thu, 17 Dec 2026 19:56:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaO-0006D5-9a
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaN-001wrA-MF
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:19 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e3c-8faa-0a2a0a5109dd-0a2a4506e8de-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:19 +0100
Received: from [52.101.61.22]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e61-195a-0a2a45060019-34653d165d73-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:19 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:16 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:16 +0000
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
 b=AgYAcOR1b7ZCUvdo8zjkX5vyQwhTVidyNT+tZoUoPEoLi5poaBZJT0Vx8fHnWXAZKbYp/aUydupgA3o7IA+WHAe6YSV+cX1brXklpa5Vq7fUp9GHD4BRz2Cyastf8Ye5jAdabp6P05hcp0ZWM26lqNidY7WUqUpT38M0HaMNuo7/GL0luvpDkjGrlTr926jw4vOYe0sJU1cgRRlG/9i21zM5Od2FmsWX1AhDn5unqe8bL5venrzIJrOCx+PBJa+4mEIdB8DBiZHDbQ3gmzD8h+m/qpV1bA+qviYFX2dhZFTXaiHVGPkKEaxH8/a77RUyFlsYpo8XZiK/H6rtmFdXaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IChqoxsBRw0bR8zF0Lft5icc3DwTVYUC85Ww7u7Trn8=;
 b=WJC14G/G0y+633sZ3vlqQ4WJnMvZ8MP64oHN3sIw5hL4Izi4I9uoIXVcv/en/gy9fwbbFhC2XQgtAhH9MAV1YC2yZFg8bf3iAgPl9xbuwXPAorweAufeII5bFbIuoNfxELDViHRtb+IADOXZeOOVIhLfXHGqmXQ8bcYhlEzaW9iKIlkaE4C8fuKcDxS3Yy9+toWLFT8kPHpuX/ITA0EjTVFGB3moz9Tt4ZKwatOoCrm9HBePw4R57dls6ALmrwTIGcQ4cXozrCR/XI4HWkSe0y6RHtL41vxonaH8juY7VsjxJdhFFkqSKjbP44ui1KlvRplKx7eEPNlmTlI7b7GsKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IChqoxsBRw0bR8zF0Lft5icc3DwTVYUC85Ww7u7Trn8=;
 b=F0EfX532S8au+D/Du7bjHMiEy1cXrTXYlYfRNWqAPAFdFsgAZ8r914nVbIoh3pau1vQ420SGHbh/axcXBXQtgDSw8rsBvot5jjhjNnPGoBR1b8qjNgAWEbzI8zx4DuoxqGnPv80qaxnQ+IvBPcrMe9CzjoEzLTXzVXloYQr1oHQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 30/39] x86/p2m-ept: switch to the shared type-change marking
Date: Thu, 17 Dec 2026 20:50:52 +0100
Message-ID: <20261217195101.15369-31-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA2P292CA0014.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:1::10) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a6f785d-d759-4b7a-d8bf-08df5c77cf60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TmNajG6I9fYXvBXvb2u9OCiQGaujL+yZKhpXUUbAEEaGqjPJzNvgxaejrsJnlrlgvq/9iqKWvHV813euB8JRebLR4z2LnZPZ9MELbyi8jwuR/bKuzYEG2m9r+E+qamKTPanWSLeR7/r4KJGxGLrRRsLZN3jg0IOQoh5QhIWuovjBxjSN6oaqpr0LcHJV5DnENW6J4f5HCyNte6jBuITiIbFl/mUOL3gMSOyhv1JUvcetgxdHaIwcFNJEUm1HtglkZHy57RkqgiWluJxXGV4k/4c0ypyQNl7DKgIo4d0lh4pBVxXV8gep/g0hNZge3qJzsLCwPPVyuPpMngQbrL1pQz6n8vRn3KhYtKCCY+Rlhf/drFOLDWqyyGD60148fFYMAz74GxcddkIir03I70P/ejtVIIxKCdOEwUi698vdcNGzJVISvK1jLegzB1NOaCwyRXfYse16oQLtiJzt4hRYZFtLT3pniN6J3wl1gRb6L8VbxSCBlyhra+PCjwkfZ8TsWTwzveJHE5zFQSQ/7pgKn3Zf0VZKsKWAPgnEfOfcxFVAR9O5KmFsFv1zmJexAAjJqGp1LMCWkd8kDjOFtPGbQPvE2vkW7R2F8eBjrF9yK3tuj/ZVDNtKLZyS32dLmoNtlE5gSn2Xmts3M8+tnjSi+RaFTbebfWoBeO4e0xPtzt8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?i03TkOM+NbH8/Vabi7JfyK69GheIVyjlPh4f5rehTI0DanqTIe86DrlJjXTw?=
 =?us-ascii?Q?dJDObdOmhAChtFFZM8bCDhs6PykhGLDDUaOAvvgOPUwfMIbd1aPP9wdpFXQ8?=
 =?us-ascii?Q?IaUJPZ2UnaNFQT+r/uFPuFz5IG9TwW8FrxYz9GI0ag2cuuAfsopfsYITgilN?=
 =?us-ascii?Q?2p4yxGjk/UDNhNbtjYrNzcUgnQx/FkBzn2bppd8KA8pNdggTUwJBlrLsUQs/?=
 =?us-ascii?Q?9kg1sgv+xtAuZW4LR4/IzEzTCyG0SyXetYCxgIEKRYRHuorGKFi5rXyRjQ5u?=
 =?us-ascii?Q?411DVmoJgSW2R5FE3SF2O6n9FU1l53VOGt1GO21Fuiq4BZEsQx6TY2eMtQyc?=
 =?us-ascii?Q?HkuJJtfeGj0fBOmlGvW0kVa9Zyms9LWFp2+RjBPe1xdIUAR7f7RabkmA6YEc?=
 =?us-ascii?Q?MfceeVlXlKxtGuDXMw7kfajg3RZ/RI0CcqehpgzcIJx9sHlZO5BsnuGTZ0QV?=
 =?us-ascii?Q?lfDJVeHj2rQBV6bbExbWJCWOa1oS4M26HTk0FUNCjzNeo1FtL8hBxwSHP6Vz?=
 =?us-ascii?Q?NT9QKRjO83AI0HAdGYJdychv1YY8tTUvnF6c/841S+EHsgbQqWglQYoZ909E?=
 =?us-ascii?Q?/KQmEI91IDibjL5jCX3CksXyCLC3039V0dddhEMJjzz4s6NlkxIh9jeHkt7D?=
 =?us-ascii?Q?osMCsTxyvjRtbS93FG0mVHaacd44gotTDnnvNXCngFMnsKYKRpTwaDbVfdc1?=
 =?us-ascii?Q?W+nEhD3XuJFZA4eKV3/DCV0w2iBXrVfpjk/V9rtJ4LdfDb9pyPwi7otqUKTz?=
 =?us-ascii?Q?XOQX4opFhK0nFdY51ZuNT9APHQ92HmiuGuVoNzhpuxWBKGMtraYkslkoMbJm?=
 =?us-ascii?Q?lH0VoI3v9Voskn1sJxy2hNgrofMkci5/3+Wxhi0ozwzQ5nAwaumYLWSSHUnw?=
 =?us-ascii?Q?RDVzsNaTtcrmLXsEUZ+zTLJ58lCp3lxr3ZWomyzB6FDwjbO+1yQDrNKkho22?=
 =?us-ascii?Q?eJbBXZu7BhCxg6H8pwdGCfYqy1oN/KmrGtfvzNlKiDfX05UqcraxPOVRrNRh?=
 =?us-ascii?Q?Bnc4E1hyVuNIVumXHyJCUOIYEH7XuMHrk5ZFlL8fkVzvVrsIL9Q3FIhxzD5m?=
 =?us-ascii?Q?cB4/ZpnMtzhudsKWRRSEQkCpc35xWVkJX5CY4avqUTYJvfLYNuKxBECMgtoD?=
 =?us-ascii?Q?JSToG1Jt53iEEIKLsmB59xXAiXkpU61Vf16/iDOKnyG4uSEh9Hy+rPfvWjSF?=
 =?us-ascii?Q?KpKBHHmSMVoSqDrCapDOZta/VsAxk0RDif0UE9Yl7F0hQAq4BUwHEoV1ywt2?=
 =?us-ascii?Q?usySktssgzygIO173Y6+fn3kJsfgdVqEJlj1y+8oIfO1sVieA2yXT7N8RyxD?=
 =?us-ascii?Q?8VDoopRZ0KzEx8yCUSzz5QHn2WDxl0tdZVBC9Ee6aeg2cZBiBGJdliPuT0S6?=
 =?us-ascii?Q?z+WRWwnhJIOyD4O7RIJwJCE5b/KCM9fhIxQx37SA+JWe9HOrEkPDFbN+qXvc?=
 =?us-ascii?Q?ElZjEUeg//aifxSqXIq4ppgCGAl4HCCov4sEo68IPqUvLnnjMaw56Gt8vL9L?=
 =?us-ascii?Q?DacJoCuYf4It66IH2kWNnkRT0aswCcB6wlp7Sz31Cv3LPsYTWyhDiksgjfq+?=
 =?us-ascii?Q?DLMC2iHwQxQvjqy9Q4E0ZUSK86tVCEIGQYIWok+WcC0i4kOxB6QWzDrjs4PR?=
 =?us-ascii?Q?FWv5GuHhVMpDqr4iLwz62cbYteOepHhRoAiqJRWX8gbE/WTxj2MAba0q9s4U?=
 =?us-ascii?Q?PWBDfCB2Cf20AKmIj8a0rtR3wXOWv8FdFUewoYuPB+B+3h+Y?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a6f785d-d759-4b7a-d8bf-08df5c77cf60
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:16.1502
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X5otTFDtNUMDIRDuKM4PPY3ubDmvx4gZJLDISNA8nKISJe2B/ouoB8McQVbyFowL9v8sTFM0/NPMw05e+azInA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-16d1c6/1797537379-FEC7777B-8F09A98E/0/0
X-purgate-type: clean
X-purgate-size: 9604
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe for EPT the layout the shared marking needs, with the
adjust_perms hook, and use it for the two type changes and for the
change of the memory types.  The functions stay as wrappers, for the
hooks.  ept_invalidate_emt_range() goes.

Functional changes:

 - A superpage on the way to a range is split one level at a time, and
   only along the way.  EPT split all of it down to the level of the
   range.  If a table can't be allocated, the levels split so far stay
   split.
 - A populate-on-demand superpage on the way to a range is left alone.
   EPT split it for nothing.
 - A failed write stops the marking.  A range change returns the error;
   a global change and a change of the memory types have none to return.
   EPT asserted and went on.
 - With nested virtualization, splitting a superpage more than one level
   down flushes the nested p2ms once for each level split, unless the
   flush is deferred.  It used to flush them once.
 - A table that the marking allocates to split a superpage gets the page
   type of its level, as with p2m-pt.c, instead of no type.  The type
   of a page of the HAP pool is only printed, when hap_free_p2m_page()
   finds the page odd.
 - A range change that fails no longer requests the flush unless an
   entry was marked for re-calculation.  EPT requested it on any error.
 - A range beyond the page tables fails with -EINVAL.  EPT indexed past
   the root table, after an assertion in a debug build on some paths.
 - Whether a p2m has page tables is told by its root table, not by the
   root frame that the VMCS of the first vCPU sets.  The root entries of
   a p2m without a vCPU are now marked for re-calculation, where a
   global change and a change of the memory types were skipped, and a
   range change failed.

The entries of a split are the ones ept_split_super_page() wrote, except
for the accessed, dirty, paging-write and snoop bits.  Those only differ
in cases that no entry can be in.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 167 +++++++++-----------------------------
 1 file changed, 37 insertions(+), 130 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 2ed050314e71..6591b3de4877 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -218,6 +218,28 @@ static void ept_p2m_type_to_flags(const struct p2m_domain *p2m,
         entry->x = 0;
 }
 
+/*
+ * Adjust the permissions of a type for EPT.  With PML a 4k log-dirty page
+ * isn't write protected: only its D bit is left clear.  A superpage is still
+ * write protected, to be split to 4k pages on an EPT violation.  Superpages
+ * aren't executable if they have to be shattered to protect against
+ * CVE-2018-12207.
+ */
+static unsigned int cf_check ept_adjust_perms(const struct p2m_domain *p2m,
+                                              p2m_type_t t,
+                                              unsigned int level,
+                                              unsigned int perms)
+{
+    if ( t == p2m_ram_logdirty && level == 1 &&
+         vmx_domain_pml_enabled(p2m->domain) )
+        perms |= P2M_PERM_W;
+
+    if ( level > 1 && !p2m->domain->arch.hvm.vmx.exec_sp )
+        perms &= ~P2M_PERM_X;
+
+    return perms;
+}
+
 #define GUEST_TABLE_MAP_FAILED  0
 #define GUEST_TABLE_NORMAL_PAGE 1
 #define GUEST_TABLE_SUPER_PAGE  2
@@ -443,82 +465,6 @@ static bool ept_invalidate_emt_subtree(struct p2m_domain *p2m, mfn_t mfn,
     return changed;
 }
 
-/*
- * Just like ept_invalidate_emt_subtree() except that
- * - not all entries at the targeted level may need processing,
- * - the re-calculation flag gets always set.
- * The passed in range is guaranteed to not cross a page (table)
- * boundary at the targeted level.
- */
-static int ept_invalidate_emt_range(struct p2m_domain *p2m,
-                                    unsigned int target,
-                                    unsigned long first_gfn,
-                                    unsigned long last_gfn)
-{
-    ept_entry_t *table;
-    unsigned long gfn_remainder = first_gfn;
-    unsigned int i, index;
-    int wrc, rc = 0;
-
-    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
-    for ( i = p2m->ept.wl; i > target; --i )
-    {
-        int ret = ept_next_level(p2m, 1, &table, &gfn_remainder, i);
-
-        if ( ret == GUEST_TABLE_MAP_FAILED )
-            goto out;
-        if ( ret != GUEST_TABLE_NORMAL_PAGE )
-            break;
-    }
-
-    if ( i > target )
-    {
-        /* We need to split the original page. */
-        ept_entry_t split_ept_entry;
-
-        index = gfn_remainder >> (i * EPT_TABLE_ORDER);
-        split_ept_entry = atomic_read_ept_entry(&table[index]);
-        ASSERT(is_epte_superpage(&split_ept_entry));
-        if ( !ept_split_super_page(p2m, &split_ept_entry, i, target) )
-        {
-            ept_free_entry(p2m, &split_ept_entry, i);
-            rc = -ENOMEM;
-            goto out;
-        }
-        wrc = atomic_write_ept_entry(p2m, &table[index], split_ept_entry, i);
-        ASSERT(wrc == 0);
-
-        for ( ; i > target; --i )
-            if ( ept_next_level(p2m, 1, &table, &gfn_remainder, i) !=
-                 GUEST_TABLE_NORMAL_PAGE )
-                break;
-        /* We just installed the pages we need. */
-        ASSERT(i == target);
-    }
-
-    index = gfn_remainder >> (i * EPT_TABLE_ORDER);
-    i = (last_gfn >> (i * EPT_TABLE_ORDER)) & (EPT_PAGETABLE_ENTRIES - 1);
-    for ( ; index <= i; ++index )
-    {
-        ept_entry_t e = atomic_read_ept_entry(&table[index]);
-
-        if ( is_epte_valid(&e) && is_epte_present(&e) &&
-             (e.emt != MTRR_NUM_TYPES || !e.recalc) )
-        {
-            e.emt = MTRR_NUM_TYPES;
-            e.recalc = 1;
-            wrc = atomic_write_ept_entry(p2m, &table[index], e, target);
-            ASSERT(wrc == 0);
-            rc = 1;
-        }
-    }
-
- out:
-    unmap_domain_page(table);
-
-    return rc;
-}
-
 int epte_get_entry_emt(struct domain *d, gfn_t gfn, mfn_t mfn,
                        unsigned int order, bool *ipat, p2m_type_t type)
 {
@@ -1108,70 +1054,19 @@ out:
 static void cf_check ept_change_entry_type_global(
     struct p2m_domain *p2m, p2m_type_t ot, p2m_type_t nt)
 {
-    unsigned long mfn = p2m->ept.mfn;
-
-    if ( !mfn )
-        return;
-
-    if ( ept_invalidate_emt_subtree(p2m, _mfn(mfn), 1, p2m->ept.wl) )
-        ept_sync_domain(p2m);
+    p2m_tbl_change_entry_type_global(p2m);
 }
 
 static int cf_check ept_change_entry_type_range(
     struct p2m_domain *p2m, p2m_type_t ot, p2m_type_t nt,
     unsigned long first_gfn, unsigned long last_gfn)
 {
-    unsigned int i, wl = p2m->ept.wl;
-    unsigned long mask = (1 << EPT_TABLE_ORDER) - 1;
-    int rc = 0, sync = 0;
-
-    if ( !p2m->ept.mfn )
-        return -EINVAL;
-
-    for ( i = 0; i <= wl; )
-    {
-        if ( first_gfn & mask )
-        {
-            unsigned long end_gfn = min(first_gfn | mask, last_gfn);
-
-            rc = ept_invalidate_emt_range(p2m, i, first_gfn, end_gfn);
-            sync |= rc;
-            if ( rc < 0 || end_gfn >= last_gfn )
-                break;
-            first_gfn = end_gfn + 1;
-        }
-        else if ( (last_gfn & mask) != mask )
-        {
-            unsigned long start_gfn = max(first_gfn, last_gfn & ~mask);
-
-            rc = ept_invalidate_emt_range(p2m, i, start_gfn, last_gfn);
-            sync |= rc;
-            if ( rc < 0 || start_gfn <= first_gfn )
-                break;
-            last_gfn = start_gfn - 1;
-        }
-        else
-        {
-            ++i;
-            mask |= mask << EPT_TABLE_ORDER;
-        }
-    }
-
-    if ( sync )
-        ept_sync_domain(p2m);
-
-    return rc < 0 ? rc : 0;
+    return p2m_tbl_change_entry_type_range(p2m, first_gfn, last_gfn);
 }
 
 static void cf_check ept_memory_type_changed(struct p2m_domain *p2m)
 {
-    unsigned long mfn = p2m->ept.mfn;
-
-    if ( !mfn )
-        return;
-
-    if ( ept_invalidate_emt_subtree(p2m, _mfn(mfn), 0, p2m->ept.wl) )
-        ept_sync_domain(p2m);
+    p2m_tbl_memory_type_changed(p2m);
 }
 
 static void ept_sync_domain_prepare(struct p2m_domain *p2m)
@@ -1385,10 +1280,22 @@ int ept_p2m_init(struct p2m_domain *p2m)
     p2m->type_mask = (ept_entry_t){ .sa_p2mt = 0x3f }.epte;
     p2m->access_mask = (ept_entry_t){ .access = 0xf }.epte;
     p2m->sve_mask = (ept_entry_t){ .suppress_ve = 1 }.epte;
+    /* An entry with an invalid memory type needs re-calculation. */
+    p2m->recalc_mask = (ept_entry_t){ .emt = 7 }.epte;
+    p2m->recalc_val = (ept_entry_t){ .emt = MTRR_NUM_TYPES }.epte;
     p2m->type_recalc_mask = (ept_entry_t){ .recalc = 1 }.epte;
     p2m->type_recalc_val = p2m->type_recalc_mask;
+    p2m->x_mask = (ept_entry_t){ .x = 1 }.epte;
+    p2m->pw_mask = (ept_entry_t){ .pw = !!cpu_has_vmx_ept_paging_write }.epte;
+    /*
+     * The A and D bits are set ahead of the MMU, which ignores them unless
+     * EPT A/D is enabled.
+     */
+    p2m->read_extra_mask = (ept_entry_t){ .a = !!cpu_has_vmx_ept_ad }.epte;
+    p2m->write_extra_mask = (ept_entry_t){ .d = !!cpu_has_vmx_ept_ad }.epte;
 
     /* The hooks. */
+    p2m->adjust_perms = ept_adjust_perms;
     p2m->set_entry = ept_set_entry;
     p2m->get_entry = ept_get_entry;
     p2m->recalc = resolve_misconfig;
-- 
2.56.1


