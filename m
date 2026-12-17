Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACFD606A329
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G7VVnYo2
Received: from list by lists.xenproject.org with outflank-mailman.1538171.1717442 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHa3-00030m-R0; Thu, 17 Dec 2026 19:55:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538171.1717442; Thu, 17 Dec 2026 19:55:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHa3-00030U-JV; Thu, 17 Dec 2026 19:55:59 +0000
Received: by outflank-mailman (input) for mailman id 1538171;
 Thu, 17 Dec 2026 19:55:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHa2-0002lO-0z
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHa1-008Z2Y-Dk
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:57 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e26-bab6-0a2a0a5309dd-0a2a4503cc8c-24
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:57 +0100
Received: from [52.101.43.6]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e4b-fae8-0a2a45030019-34652b06378e-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:56 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:55:52 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:52 +0000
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
 b=LSx6a1nDyfP0r2y1g0U3qRfcuhRxxYwLKu5A+CcEl7OHVyJGjArTsPmZpUCEZDCU9c+Qvb+M4zG4lGk6BkAohC9m4/8VbvzXUV2zh+xThOrS7eDNc1wIW8U2bHFCcQFps0EITgfvCZA4CQuP58xwI3ROpe4vf2ZSpa+k2OBLyGhVvC615U57kl+g/pb3N/pnLO4t3bM/yLYhxcZvKt7S6gmcbWl7V2DHM0JYTR8MPUbEvnPHVWtWY6peqO2XbZjqORT3mHG54ozKgq+dCvq4ef+BRwezLxTqsfjmj0+AXPFxB1TrhNgqcrTMYPmu45jCWnaQSy3J1AmS+YIvdN/IQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UfadISdKtH2X1yFTIwPpJ7gC+FV8EQDg7z0MFrs0I70=;
 b=YIw8ribTPk6z6/xAcNm3jAS8t/kn4PqnSEfT/6quItK+U6Xj3JchGgenNmpwKuk3+/DA+TpKJwLWQSzepNwS8MdC8VLovuPKiJtIxDyLisewoDDK0rsoPh304EJ+NvZdyRiOTaUnrGtdbtepEaMOb8AMCTyLAYXWbQ/+Blohq01xkBsWU3DNd/+ptooqe1vfotuBorE2lyPoLvzYIr6WkMHOSf0rqGE9a3mRQbXXue3OSmfsHKxZMiQYDDaYy2Uk2oFSf1xYlChqBkMdtTYtTIlN4xISIqyEMs2TbR+JlVWZX2KO6JeGmZ3JJRznkx11mvXwD1MUkcOPuyXfvpXsVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UfadISdKtH2X1yFTIwPpJ7gC+FV8EQDg7z0MFrs0I70=;
 b=G7VVnYo29HNKQUz9y+rzLGs472A673+q/ozzl2qigbE91ai3hBzJkF1TjB7onxk49ffdydUvS0ZJvhNhUKIGIZ/MYU6vJ+vPB27D0dPx5xqwhzO08Cr74YE6H3RN+BMX8+AyWwjypmZxlSjGsWLMKNPKn6PkcI58WVcrOBeeXrk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 22/39] x86/p2m: audit the p2m from the shared page-table code
Date: Thu, 17 Dec 2026 20:50:44 +0100
Message-ID: <20261217195101.15369-23-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0176.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::10) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: e6bc0e24-d1ed-4b0d-6289-08df5c77c16d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Au6WqnaVLZEmgoVbHZbRC6bFHvYGeXciOQNEHMyQyiV/d8q4k9LUjCdjh9ELrGURVU8rtWSkUPcLrLMjllKf+xgyCw1dxjagfyqnm2LUhYlmhepc1Cx5IhYki0j2jiIxgqh6JesncebBLT7WP2FU5UAqrQjztMgvyjB9zwYtJJurUdY6vCrcybL2ylvFbvN1uVcSF5zcwQKEC8F+ejDrMnXqIzSUfAsySgUNeyoIa54E627xROfY9mwpQ/y0vA3EkaTYXCQaA2k9cXXfTKv1SZCycjYY7xfFWzq/BLiVQnvTuWtT+V16ub5AsQONbG0m8qhGeYZGBWFPoB4R0zQeKd2856yqSf9rlo31vISmxuuSSw87XuxrLAQ4GuRTquzSy9TGQzSxAkheyl1CbWIchRjPaTUhzgDM4yYj9DcbOMLLeBmUbzaVhs/cxK2kbj0/F5U9ZT5/nqTiUvqG8uzPQg/Q1b6+kFpZ/No/B31UKrUwXjAIdw+JzCz0kqx+/DrtU3KQdSw+37EL4RZViDzz+K458vdz5OliT6NAmMFwI2n92CMw/XbxvbzfeBgVZuDje0DOYJT3nGFJlT7nxHq1nHIKELePv7jvQ6MtZWW980YDmsdjeKR9LA84pJpdlQoVKE+o95WcREWo4T8QF/yqrwm3QJrRd3JRAGHpOp/5oEw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rN+ZOiaeVFoUdii8erb/5DdZxYLTRhSEOzwxdXmLdCkNHD48FHuH7qXWWNX0?=
 =?us-ascii?Q?rLmFKHPU7PWY4iE2VJKUT6tDt+CtUfSiV06VPqA/ZcvyJZwHXd807DJxwCFd?=
 =?us-ascii?Q?WA6ilspUANejaetmyq2bN8GRB6RVsbDcFFizY+4uaNwue9Ut9Eq/z5GRmCdZ?=
 =?us-ascii?Q?6viPR1iPjSiGCdtj6D3u+8Hg6IrKNUNhkaWAPx4TtNVr2yNE30A8jRVaiytZ?=
 =?us-ascii?Q?pp08uFpFmxaJq0ZXywUP7h4sOgOspULKROMstD+wOty+yBIUuran4WJazXMz?=
 =?us-ascii?Q?uvREIx6NHP7k/rMnYgT4a2Qdvsp0u3nuWg+2DvikdgmmOHj2i4WHCCCUbKJN?=
 =?us-ascii?Q?KGISkIJY0HYSqOJDQejVoiVj4hKu6y06O1+Gcdc/G7RgEcj+BuL0oZpXwBRT?=
 =?us-ascii?Q?fyXTPKrToS8L5U0ryNx9ZtilEqSciyAKnBWbhBlYhbrLRNSXT1hMbALC6HKX?=
 =?us-ascii?Q?6qfjORkg7nXbV2lNQ7d09j+HC92pRm0R5ACO4TjdhqAdFhUGKFjtZW4MjSDp?=
 =?us-ascii?Q?Kq/AutqoiCPHFpFK8h3PEJxdxqtAKKNsmOd7sOuG749PAg83RbMHJH4JNH7h?=
 =?us-ascii?Q?mNrahjtKwTDd0dv8+Q/GRxoCvRd2OhXT10buG+2mlmX2I9v4+MeJR8xaFkBb?=
 =?us-ascii?Q?5GIHWXn7xeHfWnjhbR9wcaBT5WXWSon84lZOOPpIwLEF0ZLmwSmiA+ZRr12s?=
 =?us-ascii?Q?kNQBUxmHmqRf/nOLlYR35YCqqh6wLzi6kqX21hS0v5bzo8LasqEPLNs8gQxQ?=
 =?us-ascii?Q?XFtUl5gOadA+3+vjmc97xnFsM3DwJE2A6ytV9yNRNg7+SfrQcjaeB9dZX8qL?=
 =?us-ascii?Q?UymdGNqGFJIY6ba6OmKhCzmpINumXo11oiCGUk/DIcl7n+pLRvXpxzZJxY3X?=
 =?us-ascii?Q?iPdy0vAetYyipMSWitjUYcvpKjggCLiCKiYV9JJQi6qr/sDChvEMTK4AEpph?=
 =?us-ascii?Q?lNdknQWaeCA6mTPx4idovwe1pMyIdU2fq1Cg5Aa1USvzpguBgcEcDHy8NlcE?=
 =?us-ascii?Q?jkwjSCdedq0IdGQDKq8aEMqKnRmWuQaNg/tTfWCxlESlJF+KnvjMPGFzdA1I?=
 =?us-ascii?Q?a0TGB6hsZmyyZkbuK66qc5GwhPiKCvoCFZ/H4hNEfMZ1bjHBV1GTWKz1tndc?=
 =?us-ascii?Q?WmQ/e3UAulJaoCwC9FpdsrIE04QTQxkqgW/WAgWW+SDRItppIbrFceUgXPeF?=
 =?us-ascii?Q?Z8aZNY73drtVwHhRsy32pgGorj+1cXepwOY5TW2N4vMKfyf65zqZWoFhYEyB?=
 =?us-ascii?Q?gGMoJcBhGe9ms5hW72QmDsSlEDQ3F5rPCqfnRzoUTbiMtN2FNRhE3AYlxM5z?=
 =?us-ascii?Q?pqxRFrYiZ1ZnlZV6CBk1K49nv+vZmFUZekaGPEXndnEvSozZk931IW/bjIPs?=
 =?us-ascii?Q?f/jBeSmrGeZJSSUBqvh04kgomxIitJSFpgx3ApcOZqS+sSV1kZEGI+WAh44U?=
 =?us-ascii?Q?/mqnHVBjOt+h7/q1LlgB3jPjzCA0WW4ADsn6ix9PquiH0OQQofy1YCivzp6T?=
 =?us-ascii?Q?HTGcXCWC4+1GfvZUXNMVNfsagE+tbhps6u2j3VWGFf7IkUbN+d6lCoGMIvps?=
 =?us-ascii?Q?jiVkh/kW4Yy6C6tdtpDgHUwS/UFhYbk1hhGzXj6BYHakbkgtaYfGNRJEyyBI?=
 =?us-ascii?Q?n8Exoo+82r2iDkslxTs2bDCZoQuLAvfHukDsv7bYJB9g3V1K/zpNl1KsazC+?=
 =?us-ascii?Q?BpxuZl9zqB7sagPtG9lwuBUfflkFqyf6xKhgprktcm6nldR7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6bc0e24-d1ed-4b0d-6289-08df5c77c16d
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:52.6724
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N6Bg6gkTywTaW4z2ZmeFqnb8N8shTdZOIJXZWvIFza+3qD0fcNXKIadDnglUGXFduWe1cS+aEzALzri2YwPjLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-33051d/1797537357-754844E9-C6F6D90C/0/0
X-purgate-type: clean
X-purgate-size: 13487
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The audit of a p2m against the M2P has its own walk of the tables of NPT
and shadow paging, with a nested loop for each level.  EPT has no audit.

Walk the tables in the shared code, using the layout of the format, and
call that directly from audit_p2m(), so that EPT is audited too.

Each level was checked in its own way.  Use one rule for every level:

 - Direct MMIO, grant, shared and foreign mappings are skipped, as are
   entries of the paging and broken types.
 - Any other mapping must be of a valid frame that has its gfn in the
   M2P.  That includes an entry that isn't present but has a frame, as
   a lookup reports it.
 - Populate-on-demand entries are counted at every level.
 - Only the first mismatch of a mapping is printed.  All are counted.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/p2m.h |   4 +-
 xen/arch/x86/mm/p2m-ept.c      |   3 -
 xen/arch/x86/mm/p2m-pt.c       | 151 ---------------------------------
 xen/arch/x86/mm/p2m-tables.c   |  99 +++++++++++++++++++++
 xen/arch/x86/mm/p2m.c          |   4 +-
 5 files changed, 102 insertions(+), 159 deletions(-)

diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index 5e0b01371b08..c7b8f247ae24 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -307,9 +307,6 @@ struct p2m_domain {
                                               unsigned int level);
     void               (*write_p2m_entry_post)(struct p2m_domain *p2m,
                                                unsigned int oflags);
-#if P2M_AUDIT
-    long               (*audit_p2m)(struct p2m_domain *p2m);
-#endif
 
     /*
      * P2M updates may require TLBs to be flushed (invalidated).
@@ -907,6 +904,7 @@ mfn_t p2m_tbl_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
                         p2m_type_t *t, p2m_access_t *a,
                         p2m_query_t q, unsigned int *page_order,
                         bool *sve);
+unsigned long p2m_tbl_audit(struct p2m_domain *p2m);
 
 int p2m_pt_handle_deferred_changes(uint64_t gpa);
 
diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index ff2bc1146a22..598f9aefdc54 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -1401,9 +1401,6 @@ int ept_p2m_init(struct p2m_domain *p2m)
     p2m->change_entry_type_global = ept_change_entry_type_global;
     p2m->change_entry_type_range = ept_change_entry_type_range;
     p2m->memory_type_changed = ept_memory_type_changed;
-#if P2M_AUDIT
-    p2m->audit_p2m = NULL;
-#endif
     p2m->tlb_flush = ept_tlb_flush;
 
     /* Set the memory type used when accessing EPT paging structures. */
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index fd91ec9219a1..34a65d439697 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -863,153 +863,6 @@ static int cf_check p2m_pt_change_entry_type_range(
     return err;
 }
 
-#if P2M_AUDIT
-static long cf_check p2m_pt_audit_p2m(struct p2m_domain *p2m)
-{
-    unsigned long entry_count = 0, pmbad = 0;
-    unsigned long mfn, gfn, m2pfn;
-
-    ASSERT(p2m_locked_by_me(p2m));
-    ASSERT(pod_locked_by_me(p2m));
-
-    /* Audit part one: walk the domain's p2m table, checking the entries. */
-    if ( pagetable_get_pfn(p2m_get_pagetable(p2m)) != 0 )
-    {
-        l2_pgentry_t *l2e;
-        l1_pgentry_t *l1e;
-        int i1, i2;
-
-        l4_pgentry_t *l4e;
-        l3_pgentry_t *l3e;
-        int i4, i3;
-        l4e = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
-
-        gfn = 0;
-        for ( i4 = 0; i4 < L4_PAGETABLE_ENTRIES; i4++ )
-        {
-            if ( !(l4e_get_flags(l4e[i4]) & _PAGE_PRESENT) )
-            {
-                gfn += 1 << (L4_PAGETABLE_SHIFT - PAGE_SHIFT);
-                continue;
-            }
-            l3e = map_l3t_from_l4e(l4e[i4]);
-            for ( i3 = 0;
-                  i3 < L3_PAGETABLE_ENTRIES;
-                  i3++ )
-            {
-                if ( !(l3e_get_flags(l3e[i3]) & _PAGE_PRESENT) )
-                {
-                    gfn += 1 << (L3_PAGETABLE_SHIFT - PAGE_SHIFT);
-                    continue;
-                }
-
-                /* check for 1GB super page */
-                if ( l3e_get_flags(l3e[i3]) & _PAGE_PSE )
-                {
-                    mfn = l3e_get_pfn(l3e[i3]);
-                    ASSERT(mfn_valid(_mfn(mfn)));
-                    /* we have to cover 512x512 4K pages */
-                    for ( i2 = 0; 
-                          i2 < (L2_PAGETABLE_ENTRIES * L1_PAGETABLE_ENTRIES);
-                          i2++)
-                    {
-                        m2pfn = get_gpfn_from_mfn(mfn+i2);
-                        if ( m2pfn != (gfn + i2) )
-                        {
-                            pmbad++;
-                            P2M_PRINTK("mismatch: gfn %#lx -> mfn %#lx"
-                                       " -> gfn %#lx\n", gfn+i2, mfn+i2,
-                                       m2pfn);
-                        }
-                    }
-                    gfn += 1 << (L3_PAGETABLE_SHIFT - PAGE_SHIFT);
-                    continue;
-                }
-
-                l2e = map_l2t_from_l3e(l3e[i3]);
-                for ( i2 = 0; i2 < L2_PAGETABLE_ENTRIES; i2++ )
-                {
-                    if ( !(l2e_get_flags(l2e[i2]) & _PAGE_PRESENT) )
-                    {
-                        if ( (l2e_get_flags(l2e[i2]) & _PAGE_PSE)
-                             && p2m_is_pod(p2m_flags_to_type(l2e_get_flags(l2e[i2]))) )
-                            entry_count+=SUPERPAGE_PAGES;
-                        gfn += 1 << (L2_PAGETABLE_SHIFT - PAGE_SHIFT);
-                        continue;
-                    }
-                    
-                    /* check for super page */
-                    if ( l2e_get_flags(l2e[i2]) & _PAGE_PSE )
-                    {
-                        mfn = l2e_get_pfn(l2e[i2]);
-                        ASSERT(mfn_valid(_mfn(mfn)));
-                        for ( i1 = 0; i1 < L1_PAGETABLE_ENTRIES; i1++)
-                        {
-                            m2pfn = get_gpfn_from_mfn(mfn+i1);
-                            /* Allow shared M2Ps */
-                            if ( (m2pfn != (gfn + i1)) && !SHARED_M2P(m2pfn) )
-                            {
-                                pmbad++;
-                                P2M_PRINTK("mismatch: gfn %#lx -> mfn %#lx"
-                                           " -> gfn %#lx\n", gfn+i1, mfn+i1,
-                                           m2pfn);
-                            }
-                        }
-                        gfn += 1 << (L2_PAGETABLE_SHIFT - PAGE_SHIFT);
-                        continue;
-                    }
-
-                    l1e = map_l1t_from_l2e(l2e[i2]);
-
-                    for ( i1 = 0; i1 < L1_PAGETABLE_ENTRIES; i1++, gfn++ )
-                    {
-                        p2m_type_t type;
-
-                        type = p2m_flags_to_type(l1e_get_flags(l1e[i1]));
-                        if ( !(l1e_get_flags(l1e[i1]) & _PAGE_PRESENT) )
-                        {
-                            if ( p2m_is_pod(type) )
-                                entry_count++;
-                            continue;
-                        }
-                        mfn = l1e_get_pfn(l1e[i1]);
-                        ASSERT(mfn_valid(_mfn(mfn)));
-                        m2pfn = get_gpfn_from_mfn(mfn);
-                        if ( m2pfn != gfn &&
-                             type != p2m_mmio_direct &&
-                             !p2m_is_grant(type) &&
-                             !p2m_is_shared(type) )
-                        {
-                            pmbad++;
-                            printk("mismatch: gfn %#lx -> mfn %#lx"
-                                   " -> gfn %#lx\n", gfn, mfn, m2pfn);
-                            P2M_PRINTK("mismatch: gfn %#lx -> mfn %#lx"
-                                       " -> gfn %#lx\n", gfn, mfn, m2pfn);
-                        }
-                    }
-                    unmap_domain_page(l1e);
-                }
-                unmap_domain_page(l2e);
-            }
-            unmap_domain_page(l3e);
-        }
-
-        unmap_domain_page(l4e);
-    }
-
-    if ( entry_count != p2m->pod.entry_count )
-    {
-        printk("%s: refcounted entry count %ld, audit count %lu!\n",
-               __func__,
-               p2m->pod.entry_count,
-               entry_count);
-        pmbad++;
-    }
-
-    return pmbad;
-}
-#endif /* P2M_AUDIT */
-
 /* Set up the p2m function pointers for pagetable format */
 void p2m_pt_init(struct p2m_domain *p2m)
 {
@@ -1035,10 +888,6 @@ void p2m_pt_init(struct p2m_domain *p2m)
         hap_p2m_init(p2m);
     else if ( IS_ENABLED(CONFIG_SHADOW_PAGING) )
         shadow_p2m_init(p2m);
-
-#if P2M_AUDIT
-    p2m->audit_p2m = p2m_pt_audit_p2m;
-#endif
 }
 
 
diff --git a/xen/arch/x86/mm/p2m-tables.c b/xen/arch/x86/mm/p2m-tables.c
index f57386ddd228..803b8a0d08d4 100644
--- a/xen/arch/x86/mm/p2m-tables.c
+++ b/xen/arch/x86/mm/p2m-tables.c
@@ -10,6 +10,7 @@
 #include <asm/p2m.h>
 #include <asm/paging.h>
 
+#include "mm-locks.h"
 #include "p2m.h"
 
 static inline bool pte_is_table(const struct p2m_domain *p2m,
@@ -150,6 +151,104 @@ mfn_t p2m_tbl_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
     return mfn;
 }
 
+#if P2M_AUDIT
+/*
+ * Audit the table at 'table_mfn' against the M2P.  Returns the number of
+ * frames whose M2P entry differs.  The recursion is bounded by 'level'.
+ */
+static unsigned long audit_table(struct p2m_domain *p2m,
+                                 mfn_t table_mfn, unsigned int level,
+                                 unsigned long gfn, unsigned long *pod)
+{
+    p2m_pte_t *table = map_domain_page(table_mfn);
+    unsigned long pages = 1UL << ((level - 1) * PAGETABLE_ORDER), i, j;
+    unsigned long bad = 0;
+
+    for ( i = 0; i < P2M_TBL_ENTRIES; i++, gfn += pages )
+    {
+        p2m_pte_t e = read_atomic(&table[i]);
+        p2m_type_t t;
+        p2m_access_t a;
+        mfn_t mfn;
+        bool reported = false;
+
+        if ( pte_is_table(p2m, e, level) )
+        {
+            bad += audit_table(p2m, p2m_pte_mfn(e), level - 1, gfn,
+                               pod);
+            continue;
+        }
+
+        if ( !p2m_pte_present(p2m, e) && p2m_pte_pod(p2m, e) )
+        {
+            *pod += pages;
+            continue;
+        }
+
+        /*
+         * Check every entry a lookup returns a frame for.  That includes an
+         * entry that isn't present but has a frame.  Above level 1 only a
+         * superpage is such an entry.  The paging and broken types are exempt.
+         */
+        if ( level > 1 && !pte_is_superpage(e, level) )
+            continue;
+        mfn = pte_decode(p2m, e, &t, &a, NULL);
+        if ( mfn_eq(mfn, INVALID_MFN) || p2m_is_paging(t) || p2m_is_broken(t) )
+            continue;
+
+        /* Not memory of the domain: the M2P doesn't have the gfn. */
+        if ( t == p2m_mmio_direct || p2m_is_grant(t) || p2m_is_shared(t) ||
+             p2m_is_foreign(t) )
+            continue;
+
+        ASSERT(mfn_valid(mfn));
+        for ( j = 0; j < pages; j++ )
+        {
+            unsigned long m2pfn = get_gpfn_from_mfn(mfn_x(mfn) + j);
+
+            if ( m2pfn == gfn + j )
+                continue;
+
+            bad++;
+            /* Only report the first mismatch of an entry. */
+            if ( !reported )
+                printk("mismatch: gfn %#lx -> mfn %#lx -> gfn %#lx\n",
+                       gfn + j, mfn_x(mfn) + j, m2pfn);
+            reported = true;
+        }
+    }
+    unmap_domain_page(table);
+
+    return bad;
+}
+
+/*
+ * Audit the p2m against the M2P, and the populate-on-demand count.  Returns
+ * the number of bad frames, plus one if the count is off.
+ */
+unsigned long p2m_tbl_audit(struct p2m_domain *p2m)
+{
+    unsigned long pod = 0, bad = 0;
+
+    ASSERT(p2m_locked_by_me(p2m));
+    ASSERT(pod_locked_by_me(p2m));
+
+    if ( pagetable_get_pfn(p2m_get_pagetable(p2m)) )
+        bad = audit_table(p2m,
+                          pagetable_get_mfn(p2m_get_pagetable(p2m)),
+                          p2m->root_level, 0, &pod);
+
+    if ( pod != p2m->pod.entry_count )
+    {
+        printk("%s: refcounted entry count %ld, audit count %lu!\n",
+               __func__, p2m->pod.entry_count, pod);
+        bad++;
+    }
+
+    return bad;
+}
+#endif /* P2M_AUDIT */
+
 /*
  * Local variables:
  * mode: C
diff --git a/xen/arch/x86/mm/p2m.c b/xen/arch/x86/mm/p2m.c
index 7c94af846713..e339f5853954 100644
--- a/xen/arch/x86/mm/p2m.c
+++ b/xen/arch/x86/mm/p2m.c
@@ -1810,8 +1810,8 @@ void audit_p2m(struct domain *d,
     p2m_lock(p2m);
     pod_lock(p2m);
 
-    if ( p2m->audit_p2m )
-        pmbad = p2m->audit_p2m(p2m);
+    /* Audit part one: walk the domain's p2m table, checking the entries. */
+    pmbad = p2m_tbl_audit(p2m);
 
     /* Audit part two: walk the domain's page allocation list, checking
      * the m2p entries. */
-- 
2.56.1


