Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A95606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lWaDXS6l
Received: from list by lists.xenproject.org with outflank-mailman.1538207.1717501 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaM-0005po-RN; Thu, 17 Dec 2026 19:56:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538207.1717501; Thu, 17 Dec 2026 19:56:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaM-0005nf-9X; Thu, 17 Dec 2026 19:56:18 +0000
Received: by outflank-mailman (input) for mailman id 1538207;
 Thu, 17 Dec 2026 19:56:17 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaK-0005cJ-W0
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaK-00AR6u-Ca
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:16 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e3d-2eae-0a2a0a5409dd-0a2a4501e4ae-40
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:16 +0100
Received: from [52.101.43.45]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e5c-5bcc-0a2a45010019-34652b2d219b-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:15 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:13 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:13 +0000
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
 b=rmKYenD5PBJ6Mbx+dKjQlkK0X6czakXoOnpenDIBr6b2vESyfOfOdamwb52Jh8OhHNcD+DM4usgKk8ok1qjGgl+z9X+6Ydf+9CuW2QO839GqFS0qZTk0musadtca9QdILLnEeFUgW4KVowjb1voFCE/s7L2UhyeW2XRk/3KYSZt4JfjjuNsDSZELuhKYm/TYiUao2rvwcNEPOSWtSLhMuSfyN7PlOqGJ6pukV9TUdecMhwlMRYT2QCcgwm+NVoC6fN7tEApDuFjJpLPGGjWfwPvPc9S+Up3iCFBDSKvVYWxKrnI1A+a76ks4Cj631JJ4Zn7pKFZ/rRve4D0e+n0skQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0/PWhmUU67hXj9yIbnnQ/AJl9pQBLcvRdrQyTjEaTrI=;
 b=XH7fJ6jUdmSICZTnmVK0k/JaTKPTNj6sO2AB0WElDzeDVAA0IIKIpJHOuUx14bPbL8MCrR94LkNBs7788fC7eAlEI99fOUObsohV0AuClMTZbZVKq5Y7Wk9D5fjdF4jp+UcsGR75593ARM72lHuqLGiM4mZMu6Y2nFxKVKjfHbiRNcotw9dt05W2zWc2zH0O4raxiKXS+fjAMkJQxbrCNQMym7mnHNaJap2+CPkHH+UDl2Ee4rFe0RAJAIHMK+qWyG+iJGsTH2/bR0hMlWHQ8f4W5m90btM4QzVjLtuhQazWLm4tG0C/Bg22eIOHXGzDesvlDRYTcAfe1kUps+ue9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0/PWhmUU67hXj9yIbnnQ/AJl9pQBLcvRdrQyTjEaTrI=;
 b=lWaDXS6laR6M+pJtNihg7hBzR1Ooc9PbmwHHOMUtdalOW4s2By/4t2Q2DIktuX5mpOls3O71OGmkwdF32oiU2xzwEAECBpyA4NEt7t8hoKzWq/99Cp4pFn5l5mJuLv97kWTDDMDP6X/5UlWwPbjXH72KaBuXaKsHUXFRLssHxtY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 29/39] x86/p2m: introduce common type-change marking logic
Date: Thu, 17 Dec 2026 20:50:51 +0100
Message-ID: <20261217195101.15369-30-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA4P292CA0011.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::17) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: d8a613d4-e7fc-48d9-9102-08df5c77cddd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7PXNjTiMpJZ4IuKdo8GwO5avrpHNMHcBXCm6xj8hK7lXz4HXEAoq6/hMJjHBlq/mFughyQe8gVS2mFT0zAZF2vVclaZ4jI2VYzAXT+Bh5j+eTPJN9nnYxWtNAY3K9zVJz4A0p1zaNL8KZfyw90FufYXaRLeRgfxy6ZUqu+CtQRFHXVir6CAaPACDV9k0Su+KI1zM/0cI3sR8OPZzNCOPWdSHbQfWCs6oLGkqeIFOwkYFQymwBHiqXIiU5H7SK9cAHKT5uPKgrGTGOrzI6K46yi/U6dpPy5ZvXvCyjXEK2i/faVLyyh9tGvJ2CJ+egdivb15pcZUvWivNtZbiVHGsg2XT9Vp9Bxi649iJ70k2pq4uP607E2oRGH1xO0V5tXWaq5WWA31jVKgbTzV2OMMg0fnXjnYbnV83IjHOieCLh3v0dhpvormms7QgaxqFtgfb7xcd72nVAGIcvCAUspEttZnD/62GhHOMC5AdYZf4QnM310VIbH5B8ZKgrvJlygNkXBKhR9TLwXn4mvIiEGoOaNTu1ECszRxr04Q3bHVS3BZwmWpFYuuZJni6k6OZSWR8Q1aBhBjZWRg1U1bs43RxDvktkBDur9eeDmbDqncNaTYcbK9dXlELcfMvCWeDV0uV0gGHS6j+6cT7sLGNQEUBlkhU42eEdGp2PvHgl4zgRqE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?75baX0rY96IyS/fQ+v7+d5LVRObEBxV0+8DiKAnBKfibtYyeMca89P113Spv?=
 =?us-ascii?Q?TVIA9Q1Uvv6AhbKCywaHJrgbIoSVS7XL+2wuiv1dVE3F4wnfuifi6V4CjOKs?=
 =?us-ascii?Q?gbjADpTtG8prHqp624fmXUY5PYSaD57Wo7qYrZ8CJMJAp0ZRAETf/HyRcZEE?=
 =?us-ascii?Q?0FKqEcRKWLe6SPLHitLatgf+wYlyFsV1+Vh8QdoG4pbxg8wRfLDBfBHgu3Ou?=
 =?us-ascii?Q?v2sZ2eQPALpYmC47tHhV3RpRkJM8J9gluQfeXXymhVkioEUDGuLpaSL0659v?=
 =?us-ascii?Q?xs+S4yCLJp6WuJdOvPzEnYm+fmDlG8mrTmLp5MRHKqQe+OpaHZUKC2X8FyVH?=
 =?us-ascii?Q?m9wlP11qHWaZTGK4KHTrufTinKUYFkCQPsX4mTvjbSu1Q7qsQLiCPLazQ/Ot?=
 =?us-ascii?Q?73rHwL9Np8rLXlQQmM9rHMPn4cKbr55HCy/kT3QepYupv915Qto31itr/vgN?=
 =?us-ascii?Q?56Cb72ScLw9L1n1FIqsKUV1oDUXn2/OwjSetecbSDIdpW1FLs4I6Wht7ZgY2?=
 =?us-ascii?Q?6y43yFe8JNMz1K0xUyt3UjRtmz1SOEfxQKaDbEjmwzYy6FtWV6eSKEQAgr9G?=
 =?us-ascii?Q?PABm+AvBaQirxxqekR8MFfp63xxZRokWLFOFC70OuFWe4dwU4kq/MMnS4oya?=
 =?us-ascii?Q?ZJzSwFTHKfirGxuoJJ7s/IbcaAtntFMQF7gshvJhosgNYnQ8a4U1kKyKOiwY?=
 =?us-ascii?Q?P6hRvubfrwFdibT+xqpiW9DkSnoIpMBAUHlU2FAEwN2LJBoLOpq1rvAk2SmU?=
 =?us-ascii?Q?4qUslYYrM8iIEAGEBgCH0Dw7zqJvn0t2Bjsf/n7A7xAj/yyEYNgyiLxeFTpJ?=
 =?us-ascii?Q?t0u6fELGmDEv4ncfl8dpRKzHXfvDKQP3B06K8XztIwPMPupSG/m+8mVieOO5?=
 =?us-ascii?Q?YNZR4KSYBOaMgjZ00GV8Igr0ITKEA8dlZjABvRGSeHPDERy7Eqr49Chc2SaA?=
 =?us-ascii?Q?3clrAxVEqPnuFGKqjjlvOQ5k+gDwFyGTdxl1Rxogqkb6HcEB+sXOlNFxxzpT?=
 =?us-ascii?Q?azez29bv4iAUWoSgO1Hl/V1Loz4Lwgf9sEE8cQzNluY87rJHxt1G/BHVGudk?=
 =?us-ascii?Q?oYxBPA63K//uAqF0T6F5/vVO8RAz2gGy07TZJp7zRpYTxc9Wk27Bc4CqAVNC?=
 =?us-ascii?Q?jDFman9dqFXZN0FiUGZ7T8W4SAEDurItPruoaOHGKGSlulD5SAztLmYd0aus?=
 =?us-ascii?Q?zrtfoOlAFvE6gXs0V/5wIWE5itUXgNcKk64+qw7kcNMSCEhV4GbjDTrOifkG?=
 =?us-ascii?Q?LsetLyaNjGqlmpZOXC21Un4FN3cNHep/km1xF2vRF0ncckycVSeMh0wVRk/I?=
 =?us-ascii?Q?pV5Xvsxb/KuA7mscM6G9WE1Duk6vp390VPbz7FG92n4+RDeadn5Mzvs8SVIM?=
 =?us-ascii?Q?QetpbjoA7SzFHku3TchTTnJdbFtH1C2hj1pIj12+/7dg81O+xGN75T0/RE+F?=
 =?us-ascii?Q?5JO9NLgJ6lEncog/nxyW2sFZX8qw09EvUfBy9K2+Ydz6Mt1yQTrJXdOLBg8y?=
 =?us-ascii?Q?4h7nrvjdJgyl+8YJUNBIbhYtOFaEvdIhPmV/sJAhE1PWbD5guC54eO7AyZJw?=
 =?us-ascii?Q?zB0I29uFaKCd6S+/1/gv43LRSTnUlAFlcdN99UA66u99CGWhJhCyZebey88S?=
 =?us-ascii?Q?9GCOBBqP6Da1xiNrNQUdrdjMQxoqaDi7zLgQY7Sk1zv7dSssXGOTSK8uveN6?=
 =?us-ascii?Q?8/nDYwWgVrfujtpyMggRp6D+VuxGBeXrAQ1BURvtXtWkshw+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8a613d4-e7fc-48d9-9102-08df5c77cddd
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:13.6407
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RGYOUIuEJFJQpvogudyqGanKsGVxpS8VCG483m+78TN2w+B3INQadLh71qE6EUDUeVryAQ9S0FnoU9LYYG59rg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-d62444/1797537376-BD8E95FD-83269ADF/0/0
X-purgate-type: clean
X-purgate-size: 28837
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both formats change the type of all mappings, or of a range, by marking
entries for the re-calculation of the types below them.  The loop over a
range is the same code in both.

Add the two operations to p2m-tables.c, plus one marking the root table
for a change of EPT's memory types.  They come with helpers that the
re-calculation and set_entry code reuse:

 - write_entry() does the bookkeeping, the write, the cache write-back
   for an IOMMU sharing the tables of the host p2m, and the flush of
   the nested p2ms.  The write goes through the write hook if the p2m
   has one.
 - alloc_table() makes an entry refer to a new table.  The table maps
   what the superpage did if the entry was one, and is empty otherwise.
 - pte_set_perms() sets the permissions of an entry from its type
   and access, through the layout.  The adjust_perms hook lets the
   hardware restrict them, which EPT is going to use for PML and for
   superpages that must not be executable.

Use the operations for NPT and shadow paging.  The functions of
p2m-pt.c stay as wrappers, for the hooks.

Functional changes:

 - A global change flushes the TLBs once, when the p2m is unlocked.  It
   used to flush them right away as well.
 - An entry is marked for re-calculation by clearing its U flag only,
   not the A flag as well.  do_recalc() and p2m_next_level() still clear
   both flags for now, and do_recalc() no longer reports a marked entry
   with A set as bogus.
 - A superpage split on the way to a range requests no TLB flush by
   itself, as the new entries map what the superpage did.  Marking the
   ones in the range requests it, unless they inherit the mark of the
   superpage.
 - A range beyond the page tables, or of a p2m without any, fails with
   -EINVAL up front.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/p2m.h |  43 +++
 xen/arch/x86/mm/p2m-pt.c       | 156 +----------
 xen/arch/x86/mm/p2m-tables.c   | 480 +++++++++++++++++++++++++++++++++
 xen/arch/x86/mm/p2m.h          |  12 +
 4 files changed, 546 insertions(+), 145 deletions(-)

diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index 3260c9f74d93..645047ab1d27 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -271,9 +271,47 @@ struct p2m_domain {
      */
     p2m_pte_t sve_mask;
 
+    /*
+     * A present entry needs re-calculation if the bits in the mask match the
+     * given value.
+     */
+    p2m_pte_t recalc_mask, recalc_val;
+
     /* Types need re-calculation if the masked bits match the value. */
     p2m_pte_t type_recalc_mask, type_recalc_val;
 
+    /*
+     * An entry can be executed if the bits of x_mask are set and those of
+     * nx_mask are clear.
+     */
+    p2m_pte_t x_mask, nx_mask;
+
+    /*
+     * Paging-write bit, if the format has one.  It lets the page walks of
+     * the guest write to a page with the access p2m_access_r_pw.
+     */
+    p2m_pte_t pw_mask;
+
+    /*
+     * Extra bits set along with the permissions of an entry.  They don't grant
+     * the permissions themselves.  read_extra_mask is set if the type allows
+     * reads, write_extra_mask if it allows writes.
+     */
+    p2m_pte_t read_extra_mask, write_extra_mask;
+
+    /* Cache attributes of a p2m_mmio_direct entry, writable or not. */
+    p2m_pte_t mmio_mask, mmio_ro_mask;
+
+    /* PAT bit of a superpage, if the format has one. */
+    p2m_pte_t sp_pat_mask;
+
+    /*
+     * Adjust the permissions 'perms' of an entry of type 't' at 'level' to
+     * what the hardware needs.  NULL if the format needs no adjustment.
+     */
+    unsigned int (*adjust_perms)(const struct p2m_domain *p2m, p2m_type_t t,
+                                 unsigned int level, unsigned int perms);
+
     /*
      * Write a p2m entry.  The caller does the bookkeeping and the cache
      * write-back for the IOMMU.  NULL if the entry only needs to be stored.
@@ -905,6 +943,11 @@ mfn_t p2m_tbl_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
                         p2m_type_t *t, p2m_access_t *a,
                         p2m_query_t q, unsigned int *page_order,
                         bool *sve);
+void p2m_tbl_change_entry_type_global(struct p2m_domain *p2m);
+int p2m_tbl_change_entry_type_range(struct p2m_domain *p2m,
+                                    unsigned long first_gfn,
+                                    unsigned long last_gfn);
+void p2m_tbl_memory_type_changed(struct p2m_domain *p2m);
 unsigned long p2m_tbl_audit(struct p2m_domain *p2m);
 
 int p2m_pt_handle_deferred_changes(uint64_t gpa);
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index a5a77e219133..498374bb42c9 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -53,7 +53,6 @@
 #define clear_recalc(level, ent) level##e_add_flags(ent, RECALC_FLAGS)
 #define _needs_recalc(flags) (!((flags) & _PAGE_USER))
 #define needs_recalc(level, ent) _needs_recalc(level##e_get_flags(ent))
-#define valid_recalc(level, ent) (!(level##e_get_flags(ent) & _PAGE_ACCESSED))
 
 static unsigned long p2m_type_to_flags(const struct p2m_domain *p2m,
                                        p2m_type_t t,
@@ -301,75 +300,6 @@ p2m_next_level(struct p2m_domain *p2m, void **table,
     return rc;
 }
 
-/*
- * Mark (via clearing the U flag) as needing P2M type re-calculation all valid
- * present entries at the targeted level for the passed in GFN range, which is
- * guaranteed to not cross a page (table) boundary at that level.
- */
-static int p2m_pt_set_recalc_range(struct p2m_domain *p2m,
-                                   unsigned int level,
-                                   unsigned long first_gfn,
-                                   unsigned long last_gfn)
-{
-    void *table;
-    unsigned long gfn_remainder = first_gfn, remainder;
-    unsigned int i;
-    l1_pgentry_t *pent, *plast;
-    int err = 0;
-
-    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
-    for ( i = 4; i-- > level; )
-    {
-        remainder = gfn_remainder;
-        pent = p2m_find_entry(table, &remainder, first_gfn,
-                              i * PAGETABLE_ORDER, 1 << PAGETABLE_ORDER);
-        if ( !pent )
-        {
-            err = -EINVAL;
-            goto out;
-        }
-
-        if ( !(l1e_get_flags(*pent) & _PAGE_PRESENT) )
-            goto out;
-
-        err = p2m_next_level(p2m, &table, &gfn_remainder, first_gfn,
-                             i * PAGETABLE_ORDER, 1 << PAGETABLE_ORDER,
-                             i, 1);
-        if ( err )
-            goto out;
-    }
-
-    remainder = gfn_remainder + (last_gfn - first_gfn);
-    pent = p2m_find_entry(table, &gfn_remainder, first_gfn,
-                          i * PAGETABLE_ORDER, 1 << PAGETABLE_ORDER);
-    plast = p2m_find_entry(table, &remainder, last_gfn,
-                           i * PAGETABLE_ORDER, 1 << PAGETABLE_ORDER);
-    if ( pent && plast )
-        for ( ; pent <= plast; ++pent )
-        {
-            l1_pgentry_t e = *pent;
-
-            if ( (l1e_get_flags(e) & _PAGE_PRESENT) && !needs_recalc(l1, e) )
-            {
-                set_recalc(l1, e);
-                err = write_p2m_entry(p2m, first_gfn, pent, e, level);
-                if ( err )
-                {
-                    ASSERT_UNREACHABLE();
-                    goto out;
-                }
-            }
-            first_gfn += 1UL << (i * PAGETABLE_ORDER);
-        }
-    else
-        err = -EIO;
-
- out:
-    unmap_domain_page(table);
-
-    return err;
-}
-
 /*
  * Handle possibly necessary P2M type re-calculation (U flag clear for a
  * present entry) for the entries in the page table hierarchy for the given
@@ -417,9 +347,6 @@ static int cf_check do_recalc(struct p2m_domain *p2m, unsigned long gfn)
             l1_pgentry_t e = *pent, *ptab = table;
             unsigned int i;
 
-            if ( !valid_recalc(l1, e) )
-                P2M_DEBUG("bogus recalc state at d%d:%lx:%u\n",
-                          p2m->domain->domain_id, gfn, level);
             remainder = gfn_remainder;
             for ( i = 0; i < (1 << PAGETABLE_ORDER); ++i )
             {
@@ -463,9 +390,6 @@ static int cf_check do_recalc(struct p2m_domain *p2m, unsigned long gfn)
         p2m_type_t ot, nt;
         unsigned long mask = ~0UL << (level * PAGETABLE_ORDER);
 
-        if ( !valid_recalc(l1, e) )
-            P2M_DEBUG("bogus recalc leaf at d%d:%lx:%u\n",
-                      p2m->domain->domain_id, gfn, level);
         ot = p2m_flags_to_type(l1e_get_flags(e));
         nt = p2m_recalc_type_range(true, ot, p2m, gfn & mask, gfn | ~mask);
         if ( nt != ot )
@@ -821,81 +745,14 @@ p2m_pt_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
 static void cf_check p2m_pt_change_entry_type_global(
     struct p2m_domain *p2m, p2m_type_t ot, p2m_type_t nt)
 {
-    l1_pgentry_t *tab;
-    unsigned long gfn = 0;
-    unsigned int i, changed;
-    const struct domain *d = p2m->domain;
-
-    if ( pagetable_get_pfn(p2m_get_pagetable(p2m)) == 0 )
-        return;
-
-    ASSERT(hap_enabled(d));
-
-    tab = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
-    for ( changed = i = 0; i < (1 << PAGETABLE_ORDER); ++i )
-    {
-        l1_pgentry_t e = tab[i];
-
-        if ( (l1e_get_flags(e) & _PAGE_PRESENT) &&
-             !needs_recalc(l1, e) )
-        {
-            int rc;
-
-            set_recalc(l1, e);
-            rc = write_p2m_entry(p2m, gfn, &tab[i], e, 4);
-            if ( rc )
-            {
-                ASSERT_UNREACHABLE();
-                break;
-            }
-            ++changed;
-        }
-        gfn += 1UL << (L4_PAGETABLE_SHIFT - PAGE_SHIFT);
-    }
-    unmap_domain_page(tab);
-
-    if ( changed )
-         guest_flush_tlb_mask(d, d->dirty_cpumask);
+    p2m_tbl_change_entry_type_global(p2m);
 }
 
 static int cf_check p2m_pt_change_entry_type_range(
     struct p2m_domain *p2m, p2m_type_t ot, p2m_type_t nt,
     unsigned long first_gfn, unsigned long last_gfn)
 {
-    unsigned long mask = (1 << PAGETABLE_ORDER) - 1;
-    unsigned int i;
-    int err = 0;
-
-    ASSERT(hap_enabled(p2m->domain));
-
-    for ( i = 1; i <= 4; )
-    {
-        if ( first_gfn & mask )
-        {
-            unsigned long end_gfn = min(first_gfn | mask, last_gfn);
-
-            err = p2m_pt_set_recalc_range(p2m, i, first_gfn, end_gfn);
-            if ( err || end_gfn >= last_gfn )
-                break;
-            first_gfn = end_gfn + 1;
-        }
-        else if ( (last_gfn & mask) != mask )
-        {
-            unsigned long start_gfn = max(first_gfn, last_gfn & ~mask);
-
-            err = p2m_pt_set_recalc_range(p2m, i, start_gfn, last_gfn);
-            if ( err || start_gfn <= first_gfn )
-                break;
-            last_gfn = start_gfn - 1;
-        }
-        else
-        {
-            ++i;
-            mask |= mask << PAGETABLE_ORDER;
-        }
-    }
-
-    return err;
+    return p2m_tbl_change_entry_type_range(p2m, first_gfn, last_gfn);
 }
 
 /* Set up the p2m function pointers for pagetable format */
@@ -912,6 +769,15 @@ static void p2m_pt_init(struct p2m_domain *p2m)
     /* U clear: the entry needs re-calculation, which only covers the types. */
     p2m->type_recalc_mask = _PAGE_USER;
     p2m->type_recalc_val = 0;
+    p2m->recalc_mask = _PAGE_USER;
+    p2m->recalc_val = 0;
+    /* An entry can be executed unless NX is set. */
+    p2m->nx_mask = put_pte_flags(_PAGE_NX_BIT);
+    p2m->read_extra_mask = P2M_BASE_FLAGS & ~_PAGE_PRESENT;
+    /* Direct MMIO is UC-, or UC if it is read-only. */
+    p2m->mmio_mask = _PAGE_UCM;
+    p2m->mmio_ro_mask = _PAGE_UC;
+    p2m->sp_pat_mask = _PAGE_PSE_PAT;
     p2m->set_entry = p2m_pt_set_entry;
     p2m->get_entry = p2m_pt_get_entry;
     p2m->recalc = do_recalc;
diff --git a/xen/arch/x86/mm/p2m-tables.c b/xen/arch/x86/mm/p2m-tables.c
index 803b8a0d08d4..673e9f7c5934 100644
--- a/xen/arch/x86/mm/p2m-tables.c
+++ b/xen/arch/x86/mm/p2m-tables.c
@@ -5,8 +5,12 @@
  */
 
 #include <xen/domain_page.h>
+#include <xen/iommu.h>
 #include <xen/mm.h>
 
+#include <public/hvm/dm_op.h>
+
+#include <asm/hvm/nestedhvm.h>
 #include <asm/p2m.h>
 #include <asm/paging.h>
 
@@ -48,6 +52,317 @@ static inline mfn_t pte_decode(const struct p2m_domain *p2m, p2m_pte_t e,
     return p2m_pte_mfn(e);
 }
 
+/* The IOMMU can only share the page tables of the host p2m. */
+static bool iommu_shared(const struct p2m_domain *p2m)
+{
+    return p2m_is_hostp2m(p2m) && iommu_use_hap_pt(p2m->domain);
+}
+
+/* A table entry allows everything, and suppresses #VE. */
+static inline p2m_pte_t table_flags(const struct p2m_domain *p2m)
+{
+    return P2M_PTE_READ | P2M_PTE_WRITE | p2m->x_mask | p2m->read_extra_mask |
+           p2m->sve_mask;
+}
+
+/*
+ * Return the permissions of the entry, as its own permission bits.  The NX
+ * bit, in a format that has one, is set in the result if the entry can be
+ * executed.
+ */
+static inline p2m_pte_t pte_perms(const struct p2m_domain *p2m, p2m_pte_t e)
+{
+    if ( !p2m_pte_present(p2m, e) )
+        return 0;
+
+    return (e & (P2M_PTE_READ | P2M_PTE_WRITE | p2m->x_mask | p2m->pw_mask)) |
+           (~e & p2m->nx_mask);
+}
+
+/*
+ * Whether replacing 'old' by 'new' leaves stale copies in the nested p2ms:
+ * the entry changes frame, loses a permission or the bits of
+ * write_extra_mask, or gets marked for re-calculation.
+ */
+static bool nested_stale(const struct p2m_domain *p2m, p2m_pte_t old,
+                         p2m_pte_t new)
+{
+    const p2m_pte_t allowed = pte_perms(p2m, old);
+
+    /* An entry without permissions has no copy in a nested p2m. */
+    if ( !allowed )
+        return false;
+
+    return !mfn_eq(p2m_pte_mfn(old), p2m_pte_mfn(new)) ||
+           (allowed & ~pte_perms(p2m, new)) ||
+           (old & ~new & p2m->write_extra_mask) ||
+           (p2m_pte_recalc_pending(p2m, new) &&
+            !p2m_pte_recalc_pending(p2m, old)) ||
+           (p2m_pte_needs_type_recalc(p2m, new) &&
+            !p2m_pte_needs_type_recalc(p2m, old));
+}
+
+static int write_entry(struct p2m_domain *p2m, unsigned long gfn,
+                       p2m_pte_t *p, p2m_pte_t new, unsigned int level)
+{
+    struct domain *d = p2m->domain;
+    p2m_pte_t old = read_atomic(p);
+    int rc = p2m_entry_modify(p2m, p2m_pte_type(p2m, new),
+                              p2m_pte_type(p2m, old), p2m_pte_mfn(new),
+                              p2m_pte_mfn(old), level);
+
+    if ( rc )
+        return rc;
+
+    if ( p2m->write )
+        p2m->write(p2m, gfn, p, new, level);
+    else
+        write_atomic(p, new);
+
+    /*
+     * Sync the cache for an IOMMU sharing the page tables.  An entry whose
+     * types need re-calculation is skipped.  Type changes are only between
+     * ram_rw, logdirty and ioreq_server.  Changes to/from logdirty won't work
+     * well with an IOMMU anyway, as IOMMU faults are not synchronous.  Changes
+     * to/from ioreq_server are fully flushed before returning to the guest
+     * (see XEN_DMOP_map_mem_type_to_ioreq_server).
+     */
+    if ( iommu_shared(p2m) && !p2m_pte_needs_type_recalc(p2m, new) )
+        iommu_sync_cache(p, sizeof(*p));
+
+    if ( nestedhvm_enabled(d) && !p2m_is_nestedp2m(p2m) &&
+         !p2m->defer_nested_flush && nested_stale(p2m, old, new) )
+        p2m_flush_nestedp2m(d);
+
+    return 0;
+}
+
+static unsigned int type_perms(const struct p2m_domain *p2m,
+                               p2m_type_t t, mfn_t mfn)
+{
+    switch ( t )
+    {
+    case p2m_invalid:
+    case p2m_mmio_dm:
+    case p2m_populate_on_demand:
+    case p2m_ram_paging_out:
+    case p2m_ram_paged:
+    case p2m_ram_paging_in:
+    default:
+        return 0;
+
+    case p2m_ram_rw:
+        return P2M_PERM_R | P2M_PERM_W | P2M_PERM_X;
+
+    case p2m_ram_ro:
+    case p2m_ram_logdirty:
+    case p2m_ram_shared:
+        return P2M_PERM_R | P2M_PERM_X;
+
+    case p2m_ioreq_server:
+        return (p2m->ioreq.flags & XEN_DMOP_IOREQ_MEM_ACCESS_WRITE)
+               ? P2M_PERM_R : (P2M_PERM_R | P2M_PERM_W);
+
+    case p2m_grant_map_rw:
+    case p2m_map_foreign:
+        return P2M_PERM_R | P2M_PERM_W;
+
+    case p2m_grant_map_ro:
+        return P2M_PERM_R;
+
+    case p2m_mmio_direct:
+        return rangeset_contains_singleton(mmio_ro_ranges, mfn_x(mfn))
+               ? P2M_PERM_R | P2M_PERM_X
+               : P2M_PERM_R | P2M_PERM_W | P2M_PERM_X;
+    }
+}
+
+static unsigned int access_perms(p2m_access_t a)
+{
+    BUILD_BUG_ON(p2m_access_r != P2M_PERM_R || p2m_access_w != P2M_PERM_W ||
+                 p2m_access_x != P2M_PERM_X);
+
+    switch ( a )
+    {
+    case p2m_access_rx2rw:
+        return P2M_PERM_R | P2M_PERM_X;
+
+    case p2m_access_n2rwx:
+        return 0;
+
+    case p2m_access_r_pw:
+        return P2M_PERM_R;
+
+    default:
+        return a & (P2M_PERM_R | P2M_PERM_W | P2M_PERM_X);
+    }
+}
+
+/*
+ * Set the permission bits of the entry 'e' from its type, frame and access,
+ * with the bits that go along with them.
+ */
+static p2m_pte_t pte_set_perms(const struct p2m_domain *p2m, p2m_pte_t e,
+                               unsigned int level)
+{
+    p2m_type_t t = MASK_EXTR(e, p2m->type_mask);
+    unsigned int perms = type_perms(p2m, t, p2m_pte_mfn(e));
+
+    e &= ~(P2M_PTE_READ | P2M_PTE_WRITE | p2m->x_mask | p2m->pw_mask |
+           p2m->nx_mask | p2m->read_extra_mask | p2m->write_extra_mask |
+           p2m->mmio_mask | p2m->mmio_ro_mask);
+
+    if ( perms )
+    {
+        e |= p2m->read_extra_mask;
+        if ( perms & P2M_PERM_W )
+            e |= p2m->write_extra_mask;
+
+        if ( t == p2m_mmio_direct )
+        {
+            /* A superpage of direct MMIO must be writable. */
+            ASSERT((perms & P2M_PERM_W) || level == 1);
+            e |= (perms & P2M_PERM_W) ? p2m->mmio_mask : p2m->mmio_ro_mask;
+        }
+
+        /* Let the format adjust the permissions of the type. */
+        if ( p2m->adjust_perms )
+            perms = p2m->adjust_perms(p2m, t, level, perms);
+    }
+
+    if ( p2m->access_mask )
+    {
+        p2m_access_t a = MASK_EXTR(e, p2m->access_mask);
+
+        perms &= access_perms(a);
+        if ( a == p2m_access_r_pw )
+            e |= p2m->pw_mask;
+    }
+
+    if ( perms & P2M_PERM_R )
+        e |= P2M_PTE_READ;
+    if ( perms & P2M_PERM_W )
+        e |= P2M_PTE_WRITE;
+    e |= (perms & P2M_PERM_X) ? p2m->x_mask : p2m->nx_mask;
+
+    return e;
+}
+
+static p2m_pte_t split_child(const struct p2m_domain *p2m, p2m_pte_t e,
+                             unsigned int level, unsigned int i)
+{
+    p2m_pte_t marks = p2m->recalc_mask | p2m->type_recalc_mask;
+    p2m_pte_t child = e;
+
+    if ( level == 2 )
+    {
+        /*
+         * At level 1 bit 7 is not the superpage bit.  In a format with a PAT
+         * bit it is the PAT bit, copied from the one of the superpage.
+         */
+        child &= ~(P2M_PTE_SUPERPAGE | p2m->sp_pat_mask);
+        if ( e & p2m->sp_pat_mask )
+            child |= P2M_PTE_SUPERPAGE;
+    }
+
+    child |= (p2m_pte_t)i << ((level - 2) * PAGETABLE_ORDER + PAGE_SHIFT);
+    child = pte_set_perms(p2m, child, level - 1);
+    child = (child & ~marks) | (e & marks);
+
+    /*
+     * A superpage that isn't present has no valid memory type.  Mark a
+     * new entry that is present for re-calculation.
+     */
+    if ( !p2m_pte_present(p2m, e) && p2m_pte_present(p2m, child) )
+        child = (child & ~p2m->recalc_mask) | p2m->recalc_val;
+
+    return child;
+}
+
+/*
+ * Make the entry at 'p' refer to a new table, splitting the superpage *pe
+ * into it if it is one.  *pe is set to the new entry.
+ */
+static int alloc_table(struct p2m_domain *p2m, unsigned long gfn,
+                       p2m_pte_t *p, p2m_pte_t *pe, unsigned int level,
+                       bool *split)
+{
+    p2m_pte_t e = *pe, *table;
+    bool superpage = pte_is_superpage(e, level);
+    mfn_t mfn;
+    unsigned int i;
+    int rc;
+
+    if ( !superpage && !p2m_pte_empty(p2m, e) )
+    {
+        ASSERT_UNREACHABLE();
+        return -EINVAL;
+    }
+
+    mfn = p2m_alloc_ptp(p2m, level - 1);
+    if ( mfn_eq(mfn, INVALID_MFN) )
+        return -ENOMEM;
+
+    table = map_domain_page(mfn);
+    if ( superpage )
+    {
+        for ( i = 0; i < P2M_TBL_ENTRIES; i++ )
+            table[i] = split_child(p2m, e, level, i);
+    }
+    else if ( p2m->sve_mask )
+    {
+        /*
+         * An empty entry suppresses #VE.  A format without the bit needs
+         * no write: the table from the pool is zeroed already.
+         */
+        for ( i = 0; i < P2M_TBL_ENTRIES; i++ )
+            table[i] = p2m->sve_mask;
+    }
+
+    /* No entry refers to the table yet: sync it as a whole. */
+    if ( iommu_shared(p2m) )
+        iommu_sync_cache(table, P2M_TBL_ENTRIES * sizeof(*table));
+    unmap_domain_page(table);
+
+    e = pfn_to_paddr(mfn_x(mfn)) | table_flags(p2m);
+    rc = write_entry(p2m, gfn, p, e, level);
+    if ( rc )
+    {
+        ASSERT_UNREACHABLE();
+        p2m_free_ptp(p2m, mfn_to_page(mfn));
+        return rc;
+    }
+
+    *pe = e;
+    if ( split && superpage )
+        *split = true;
+
+    return 0;
+}
+
+/*
+ * Map in *next the table that the entry of 'gfn' in 'table' refers to,
+ * allocating it or splitting a superpage if needed.
+ */
+static int next_table(struct p2m_domain *p2m, p2m_pte_t *table,
+                      unsigned long gfn, unsigned int level,
+                      p2m_pte_t **next, bool *split)
+{
+    p2m_pte_t *p = table + p2m_tbl_index(gfn, level), e = read_atomic(p);
+
+    if ( !pte_is_table(p2m, e, level) )
+    {
+        int rc = alloc_table(p2m, gfn, p, &e, level, split);
+
+        if ( rc )
+            return rc;
+    }
+
+    *next = map_domain_page(p2m_pte_mfn(e));
+
+    return 0;
+}
+
 /*
  * Look 'gfn' up.  Returns its frame, or INVALID_MFN if it has none, with the
  * type, access, suppress-VE and order of its entry.
@@ -151,6 +466,171 @@ mfn_t p2m_tbl_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
     return mfn;
 }
 
+/* Mark the entry *e for re-calculation.  Returns whether it was changed. */
+static bool mark_entry(const struct p2m_domain *p2m, p2m_pte_t *e, bool type)
+{
+    if ( !p2m_pte_present(p2m, *e) ||
+         (p2m_pte_recalc_pending(p2m, *e) &&
+          (!type || p2m_pte_needs_type_recalc(p2m, *e))) )
+        return false;
+
+    *e = (*e & ~p2m->recalc_mask) | p2m->recalc_val;
+    if ( type )
+        *e = (*e & ~p2m->type_recalc_mask) | p2m->type_recalc_val;
+
+    return true;
+}
+
+static int mark_table(struct p2m_domain *p2m, p2m_pte_t *table,
+                      unsigned int level, unsigned int first,
+                      unsigned int last, unsigned long gfn, bool type,
+                      bool *marked)
+{
+    const unsigned int shift = (level - 1) * PAGETABLE_ORDER;
+    unsigned int i;
+
+    for ( i = first; i <= last; i++, gfn += 1UL << shift )
+    {
+        p2m_pte_t e = read_atomic(&table[i]);
+        int rc;
+
+        if ( !mark_entry(p2m, &e, type) )
+            continue;
+
+        rc = write_entry(p2m, gfn, &table[i], e, level);
+        if ( rc )
+        {
+            ASSERT_UNREACHABLE();
+            return rc;
+        }
+        *marked = true;
+    }
+
+    return 0;
+}
+
+/*
+ * Mark the entries at 'level' covering 'first_gfn' to 'last_gfn' for the
+ * re-calculation of the types.  The range must be within one table.
+ */
+static int mark_range(struct p2m_domain *p2m, unsigned int level,
+                      unsigned long first_gfn, unsigned long last_gfn,
+                      bool *marked)
+{
+    const unsigned int shift = (level - 1) * PAGETABLE_ORDER;
+    unsigned int l;
+    p2m_pte_t *table;
+    int rc = 0;
+
+    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
+    for ( l = p2m->root_level; l > level; l-- )
+    {
+        const p2m_pte_t *p = table + p2m_tbl_index(first_gfn, l);
+        p2m_pte_t e = read_atomic(p), *next;
+
+        /* Not present: no entry to mark below. */
+        if ( !p2m_pte_present(p2m, e) )
+            goto out;
+
+        rc = next_table(p2m, table, first_gfn, l, &next, NULL);
+        if ( rc )
+            goto out;
+        unmap_domain_page(table);
+        table = next;
+    }
+
+    rc = mark_table(p2m, table, level, p2m_tbl_index(first_gfn, level),
+                    p2m_tbl_index(last_gfn, level),
+                    first_gfn & ~((1UL << shift) - 1), true, marked);
+
+ out:
+    unmap_domain_page(table);
+
+    return rc;
+}
+
+static void mark_all(struct p2m_domain *p2m, bool type)
+{
+    p2m_pte_t *table;
+    bool marked = false;
+
+    /* Only HAP marks the tables this way. */
+    ASSERT(hap_enabled(p2m->domain));
+
+    if ( !pagetable_get_pfn(p2m_get_pagetable(p2m)) )
+        return;
+
+    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
+    /* A failure only stops the marking. */
+    (void)mark_table(p2m, table, p2m->root_level, 0,
+                     P2M_TBL_ENTRIES - 1, 0, type, &marked);
+    unmap_domain_page(table);
+
+    if ( marked )
+        p2m_tlb_flush_request(p2m);
+}
+
+/* Mark the root table, so that the type of every entry is re-calculated. */
+void p2m_tbl_change_entry_type_global(struct p2m_domain *p2m)
+{
+    mark_all(p2m, true);
+}
+
+/* The memory types changed: mark the root table to re-calculate them. */
+void p2m_tbl_memory_type_changed(struct p2m_domain *p2m)
+{
+    mark_all(p2m, false);
+}
+
+int p2m_tbl_change_entry_type_range(struct p2m_domain *p2m,
+                                    unsigned long first_gfn,
+                                    unsigned long last_gfn)
+{
+    unsigned int level, root = p2m->root_level;
+    unsigned long mask = P2M_TBL_ENTRIES - 1;
+    bool marked = false;
+    int rc = 0;
+
+    /* Only HAP changes types this way. */
+    ASSERT(hap_enabled(p2m->domain));
+
+    if ( !pagetable_get_pfn(p2m_get_pagetable(p2m)) ||
+         (last_gfn >> (root * PAGETABLE_ORDER)) )
+        return -EINVAL;
+
+    for ( level = 1; level <= root; )
+    {
+        if ( first_gfn & mask )
+        {
+            unsigned long end_gfn = min(first_gfn | mask, last_gfn);
+
+            rc = mark_range(p2m, level, first_gfn, end_gfn, &marked);
+            if ( rc || end_gfn >= last_gfn )
+                break;
+            first_gfn = end_gfn + 1;
+        }
+        else if ( (last_gfn & mask) != mask )
+        {
+            unsigned long start_gfn = max(first_gfn, last_gfn & ~mask);
+
+            rc = mark_range(p2m, level, start_gfn, last_gfn, &marked);
+            if ( rc || start_gfn <= first_gfn )
+                break;
+            last_gfn = start_gfn - 1;
+        }
+        else
+        {
+            ++level;
+            mask |= mask << PAGETABLE_ORDER;
+        }
+    }
+
+    if ( marked )
+        p2m_tlb_flush_request(p2m);
+
+    return rc;
+}
+
 #if P2M_AUDIT
 /*
  * Audit the table at 'table_mfn' against the M2P.  Returns the number of
diff --git a/xen/arch/x86/mm/p2m.h b/xen/arch/x86/mm/p2m.h
index 73440f9abdd6..33cc7f18ac8b 100644
--- a/xen/arch/x86/mm/p2m.h
+++ b/xen/arch/x86/mm/p2m.h
@@ -102,10 +102,22 @@ static inline bool p2m_pte_needs_type_recalc(const struct p2m_domain *p2m,
     return (e & p2m->type_recalc_mask) == p2m->type_recalc_val;
 }
 
+static inline bool p2m_pte_recalc_pending(const struct p2m_domain *p2m,
+                                          p2m_pte_t e)
+{
+    return p2m_pte_present(p2m, e) &&
+           (e & p2m->recalc_mask) == p2m->recalc_val;
+}
+
 static inline unsigned int p2m_tbl_index(unsigned long gfn, unsigned int level)
 {
     return (gfn >> ((level - 1) * PAGETABLE_ORDER)) & (P2M_TBL_ENTRIES - 1);
 }
+
+/* The permissions of an entry, calculated from its type and access. */
+#define P2M_PERM_R (1U << 0)
+#define P2M_PERM_W (1U << 1)
+#define P2M_PERM_X (1U << 2)
 #endif /* CONFIG_HVM */
 
 #endif /* __ARCH_MM_P2M_H__ */
-- 
2.56.1


