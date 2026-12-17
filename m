Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB69606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QGDCng4j
Received: from list by lists.xenproject.org with outflank-mailman.1538292.1717579 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaq-00028C-PW; Thu, 17 Dec 2026 19:56:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538292.1717579; Thu, 17 Dec 2026 19:56:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaq-000260-Cz; Thu, 17 Dec 2026 19:56:48 +0000
Received: by outflank-mailman (input) for mailman id 1538292;
 Thu, 17 Dec 2026 19:56:46 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHao-0001iJ-DN
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHan-00ARBJ-Q8
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:45 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e6e-2eae-0a2a0a5409dd-0a2a4508baf8-18
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:45 +0100
Received: from [40.93.194.51]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e78-f659-0a2a45080019-285dc2331222-7
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:45 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV3PR12MB9233.namprd12.prod.outlook.com
 (2603:10b6:408:194::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 19:56:33 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:33 +0000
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
 b=OV4A6juGOxDO0Hl3jZql07wu02zE1udkIXzWIancdUCF54uLS6AsXLbeCrPX1DqBYZpzF3CzTlTj7JWOSWnswd+T55+6yOHzTZAY+3CwV2WLmH7YyN4JGSIqr+6oI+NQgIkbbeF7zOdhlOdng8m+8PMUcHV/AZWZXM/ti5kLQEUEEVkuPyOEU6dU1G37LstqZLkW7ujUfktVu6BGZ4Qlylk6YUG3doJ3lzwqzBq2Ksho1OHKnOIR7FI7nXWw6yy1kAZVu9sp0wkoerZDF1VaxilgXOy4d5k+YkmCHXi1LKPW4FZjtIrZrUuke/BDn0/mcMy/3Tah8HiOneaQzn7Kdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vGiFOJK6KV5vejGGdJzyVB+M43twg9THZmrHewYpfRg=;
 b=ZI95MRK8ppqr73aa9lL0ZRwdBFTrOFbFav5vM+JjfVor5/zOlfqku/T+giv3UWXm3yM0gvU8++2nEC7dCj077OTXEdEFGFH5l/NQcV68sbjVXDS7lML+ztd2FrYb7gp3QCLEv5HA2m21Y3mGJRlD52r7VdOTfSsVTqBBkE00AK/pq2T+LukGYs4wJ0RXn1I7CpZ0zOiQnC3prtoruJfO2J/SngtkUBFg6j1NOq6PXobULRWvl1CCYiKrKq4urPU7+MxupBSa7Efoqaz1L3XxSX3BQ2YhzCAN+Zx+62gPi8CYPpjlYgT2cIs/H2KD2R5xoMoaDSeb9mMlKP5ttcC4Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vGiFOJK6KV5vejGGdJzyVB+M43twg9THZmrHewYpfRg=;
 b=QGDCng4jb21dLnoL8F8wAaz5u4PBLhlntVJu6MZH0kI0TvjcaRhQgIyF8xBZy1zck+RDhegMhV21rSzpHBivwLfft6YBjx3tKm+/P4200aeQijRfQrgQNFBaMAn+UyjA6bng+rn8XPHWrO0ta/iSNNxJa/KmdBMw32G+U8HweZs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 37/39] x86/p2m: introduce common set_entry logic
Date: Thu, 17 Dec 2026 20:50:59 +0100
Message-ID: <20261217195101.15369-38-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF00000911.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::325) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV3PR12MB9233:EE_
X-MS-Office365-Filtering-Correlation-Id: 194c08bd-fc3d-4dc3-2c48-08df5c77d966
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|5023799004|56012099006|11063799006|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WcR6RClUE4VdcQJIWoavIR+QUi3So3TFfHSW40+ta+VTdkSRsPnw4ItiR1TlBfhVCt+iUu6ZIbBzDdS0ldvLatP/kU+yuFMJJD1LURHA6ICBBJ7WuzecCeB/IvRoHhu3QXhNJXdj3Kw0QV/W/4L251zlQlv18ULYKBb3eRIlZz+v6JjUI0T7h/hKhWRGy9rljl/4UukLqBic+wjDhe5aBnbYk6kuApNCo14biOuivZw2XLJ7IlmoduKLnTUsw62niqiKC3NhkbDG4V1l8dqShe1z83IvcRNhvpQJKpiPk2s2MwR+DKqIp169SpCKjHyEENV69E8VQh2OEWE5aZIbdC99njGcuerVpJRn5yQj3ucPyNPNN7fqNLy3C9PiwdHmUr0CZSfgOw2PVO54TlXg97G82NP0Q0wUq8/Kg8k3c01actBSrnKidPjcXOqpJnDBuVhEDR5w7JdhTSJ86nEUd/rD6IFfN/7/9M8rcWQ5czeuSSs7bpUZCwaV1To2P2Q4Cb028xaL2FU1Ywf/btYbuWoxZV/LzVSVUngiqPxiPkPd8KOvRgDU3nFm5ck05MUioMovlvRiL0VggrisvOZnMoSixupweffJCev3zJFnjV3WH+CgL0uNFWFRfYfUiG4iu1vRN3ygvK3/bPyFV+kyCN6tfpsrsttaueGlG12Npgg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(5023799004)(56012099006)(11063799006)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lWZQIXNdeeavfuFImjBQnRS+gQzceFxDXXuKTsMVdodUwusD9Na3ZS//ABnQ?=
 =?us-ascii?Q?bnevcQG4iVcRDZnSpG3qa8Hf7ds/awNsVVb9q/rt6iTSWdFJN7xEbNIrk3BQ?=
 =?us-ascii?Q?zSSG/bzvCv7pGkmsHhmh45v6UOyHcui/7YV1YmNYgdZ87rM/u0AWECLYBl1K?=
 =?us-ascii?Q?3EsLk7QOFk7v2pVSzGa2CQhcw4cLxVJqq5t+Gk82F3H2R+cMhpDGKuzUjxrx?=
 =?us-ascii?Q?n+xFZKkctRtlJpmot+C3ZFudoCVOwko45A2wysrtUMFpEHe9Q9wzveOR2vJ4?=
 =?us-ascii?Q?Y92Es1hb+BMl6ULDhMXdmDYHTWRHhnOHcRxNNRz9Prjh5N0S/jkKAzubT7Yk?=
 =?us-ascii?Q?KeyPIxiKuV7kxcf40PXCHr/wQmaM2BR41mCVEDtdkxajzCcbKCpNv+C4nExF?=
 =?us-ascii?Q?a5NReqABn2VKzujlLL9XSbwrB2hf6BRKnBJb4L4eV/iUYy/7ZlBBEdyejUt1?=
 =?us-ascii?Q?yd+pXpqMe8A7XkYL1gK0vyEbfiw6KEZw8gM8HLSh4L3sVXim4OpO3n1+6HGl?=
 =?us-ascii?Q?4vMYt08FOIW6D3JI/yLD4eYRxsTix9f6UufcLZ4vP5F90GLVrTIlKlE47mdo?=
 =?us-ascii?Q?L0XUgmknTgWGRaZq6KzHnQ6oVe92JJPRpUKYEx+rAdUBq8wgl4SZYLAU8X2M?=
 =?us-ascii?Q?fHqySTaGhWr/F5XUTVcZJ7UzKeE5x+b7j0VetHCtfIPOZb9Y3kjwaVuXW+a2?=
 =?us-ascii?Q?rqkbX2I3I77sKuhUjTu2DgUX0opXqaOiTzomPmoVdX0FSK+Wlfn6GveSw6IX?=
 =?us-ascii?Q?TuVG+WRUcxL5PU3hb9yG1LWW9wxF79ZwMvVv4RIc84dAajkAGoJ5vOsl8c64?=
 =?us-ascii?Q?MWNWOBXRcaCzBzWh/svFMf8nEFoJzAtLzwk3sGKVlqJ5OQyEmzXeSKh31Uly?=
 =?us-ascii?Q?I7Ybv+eKXf5tuWxugVP8sbh6y8OwuLWlDMp1y2WvBYPcDo55yk9ZUD8xY+wa?=
 =?us-ascii?Q?Px7fVdvSLMgSKjzQrpY3NnbC1D5zpPBURh3Mhl+dpVMRw8wDEoh9gV/7MHsA?=
 =?us-ascii?Q?6h0lO4/q34jlTJ6yG2X6Dg396rH21JZmYd1B7KIKyfV18vC+aqq77ZrKO3kD?=
 =?us-ascii?Q?ViEsSpV3qI6hJJMyw3TDqgIa/hb1uvQFX6LH0C9B8rdqGIXT+Fx+FH7L++cH?=
 =?us-ascii?Q?GgUPz6tBXCkPjijixtjjQMVyWj5+fLJRkSzyfnRhGknX1LAVsGWXhFDya7ZD?=
 =?us-ascii?Q?l5OsiH3zWyt6ajByqoB3iOvdR0eoxrJ/g0Il2crKMhIS0AR+50xcsIU+bjeX?=
 =?us-ascii?Q?g4urDrOutyFb5RQXXgZ5qlxJDHzCZmLY357ncMSzGbPCFwnV+qEH1JgUBLlS?=
 =?us-ascii?Q?eqweLAMGmW5vJf3iIvqOow/TKukGr8uipn8o9KHLUaZKjZTcuLOSMM6L+4gX?=
 =?us-ascii?Q?FH0oNMtLnt3xkgHT7wooM9n7APf1fotTzyS4y7/CcNxwBTAJJ/SWcUTaWvq7?=
 =?us-ascii?Q?B9n1T9j8NgmTw1iq7A0pGOqejgxkNA/6RFq5SGO0kLiowroXTcnWB17DSM3+?=
 =?us-ascii?Q?JwDmO4bYOBx1hwEwMR0gj51rS1FyMwqV3yqjhoBa7CcsZTt84z/DlZGzhehU?=
 =?us-ascii?Q?MDm/cWtZ9NaIVsBTXLiwrnD8CmuFXtHnXSC7PXAr147MtIjBYwOjCDnQXdzD?=
 =?us-ascii?Q?0wwk52LBXewYqba4pM+otAOhL5eqB+E0qe4jRn/zgSRJCR8mzJK5+qYUnP1K?=
 =?us-ascii?Q?WeFHvjEFaEBMGDRgq4DdZ7RHy0acZu86H9z1ZQ+B9g6w9oiA?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 194c08bd-fc3d-4dc3-2c48-08df5c77d966
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:32.9878
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9s2wgTjxzXqFk9H3/j2wEJ3Z/wSZTVylszbkk7kXqN8vlgnthhOA2fS5N4yT1hRfRAy/aBAWpdGEzr4TMAfZ1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9233
X-purgate-ID: tlsNG-c1860d/1797537405-D4B7187B-58841C47/0/0
X-purgate-type: clean
X-purgate-size: 34285
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

p2m_pt_set_entry() and ept_set_entry() do the same work, each in its own
copy: carry out the changes pending on the gfn, walk the tables,
allocate the missing ones, split superpages on the way, write the
mapping, free what it replaced, flush the TLBs and update the IOMMU.

Add p2m_tbl_set_entry() to do that for any format, with the writer, the
allocation and the re-calculation the shared code already has.  The
entry is built by make_leaf(), from the layout.  The checks on
the request, the propagation to the alternate p2ms and the conditions of
the IOMMU update are EPT's.  The trace and the checks on a superpage
mapping are those of p2m-pt.c.

Use it for NPT and shadow paging.  p2m_pt_set_entry() stays as a
wrapper, for the set_entry hook.  The old writer, walker and
p2m_type_to_flags() go.

Functional changes:

 - A request is refused with -EINVAL if the order isn't 4k, 2M or 1G.
 - An entry above level 1 that neither refers to a table, nor is a
   superpage, nor is empty fails with -EINVAL and an assertion.
 - The TLB flush is requested once, if the old entry was present or a
   superpage was split.  That includes a failed write of the mapping.
 - The IOMMU update compares the frame as read from the old entry, and
   is never skipped when the request maps nothing.  The only effect is
   on unmap calls for gfns that have no IOMMU mapping: some are added,
   some go.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/p2m.h |   8 +-
 xen/arch/x86/mm/p2m-ept.c      |   2 +-
 xen/arch/x86/mm/p2m-pt.c       | 501 +--------------------------------
 xen/arch/x86/mm/p2m-tables.c   | 292 +++++++++++++++++++
 4 files changed, 301 insertions(+), 502 deletions(-)

diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index 411b88a35e5b..ef30c9385b43 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -305,6 +305,9 @@ struct p2m_domain {
     /* PAT bit of a superpage, if the format has one. */
     p2m_pte_t sp_pat_mask;
 
+    /* Bits set in every non-empty, non-table entry. */
+    p2m_pte_t leaf_mask;
+
     /* Bits that the memory_type hook returns. */
     p2m_pte_t memtype_mask;
 
@@ -622,7 +625,7 @@ static inline void put_gfn(struct domain *d, unsigned long gfn)
  *
  * This is also used in the shadow code whenever the paging lock is
  * held -- in those cases, the caller is protected against concurrent
- * p2m updates by the fact that write_p2m_entry() also takes
+ * p2m updates by the fact that the write of a p2m entry also takes
  * the paging lock.
  *
  * Note that an unlocked accessor only makes sense for a "query" lookup.
@@ -951,6 +954,9 @@ static inline p2m_type_t p2m_recalc_type(bool recalc, p2m_type_t t,
 }
 
 /* The operations shared by the page-table formats. */
+int p2m_tbl_set_entry(struct p2m_domain *p2m, gfn_t gfn_,
+                      mfn_t mfn, unsigned int order,
+                      p2m_type_t t, p2m_access_t a, int sve);
 mfn_t p2m_tbl_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
                         p2m_type_t *t, p2m_access_t *a,
                         p2m_query_t q, unsigned int *page_order,
diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 9ca78577c9f4..fc6f04dd8a9e 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -514,7 +514,7 @@ int epte_get_entry_emt(struct domain *d, gfn_t gfn, mfn_t mfn,
          *
          * Note that on AMD we cannot force a cache attribute because of the
          * lack of ignore PAT equivalent, so the behavior here slightly
-         * diverges. See p2m_type_to_flags for the AMD attributes.
+         * diverges. AMD only sets attributes for direct MMIO: p2m_pt_init().
          */
         *ipat = true;
         return X86_MT_WB;
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index f14c04a17f17..c9531b8116a8 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -14,8 +14,6 @@
 
 #include <xen/vm_event.h>
 #include <xen/event.h>
-#include <xen/trace.h>
-#include <public/hvm/dm_op.h>
 #include <public/vm_event.h>
 #include <asm/altp2m.h>
 #include <asm/domain.h>
@@ -25,282 +23,14 @@
 #include <asm/p2m.h>
 #include <asm/mem_sharing.h>
 #include <asm/shadow.h>
-#include <asm/hvm/nestedhvm.h>
 
 #include "mm-locks.h"
 #include "p2m.h"
 
-/*
- * We may store INVALID_MFN in PTEs.  We need to clip this to avoid trampling
- * over higher-order bits (NX, p2m type). We seem to not need to unclip on the
- * read path, as callers are concerned only with p2m type in such cases.
- */
-#define p2m_l1e_from_pfn(pfn, flags)    \
-    l1e_from_pfn((pfn) & (PADDR_MASK >> PAGE_SHIFT), (flags))
-#define p2m_l2e_from_pfn(pfn, flags)    \
-    l2e_from_pfn((pfn) & ((PADDR_MASK & ~(_PAGE_PSE_PAT | 0UL)) \
-                          >> PAGE_SHIFT), (flags) | _PAGE_PSE)
-#define p2m_l3e_from_pfn(pfn, flags)    \
-    l3e_from_pfn((pfn) & ((PADDR_MASK & ~(_PAGE_PSE_PAT | 0UL)) \
-                          >> PAGE_SHIFT), (flags) | _PAGE_PSE)
-
 /* PTE flags for the various types of p2m entry */
 #define P2M_BASE_FLAGS \
         (_PAGE_PRESENT | _PAGE_USER | _PAGE_DIRTY | _PAGE_ACCESSED)
 
-#define RECALC_FLAGS (_PAGE_USER|_PAGE_ACCESSED)
-#define _needs_recalc(flags) (!((flags) & _PAGE_USER))
-
-static unsigned long p2m_type_to_flags(const struct p2m_domain *p2m,
-                                       p2m_type_t t,
-                                       mfn_t mfn,
-                                       unsigned int level)
-{
-    unsigned long flags = (unsigned long)(t & 0x7f) << 12;
-
-    switch(t)
-    {
-    case p2m_invalid:
-    case p2m_mmio_dm:
-    case p2m_populate_on_demand:
-    case p2m_ram_paging_out:
-    case p2m_ram_paged:
-    case p2m_ram_paging_in:
-    default:
-        return flags | _PAGE_NX_BIT;
-    case p2m_grant_map_ro:
-        return flags | P2M_BASE_FLAGS | _PAGE_NX_BIT;
-    case p2m_ioreq_server:
-        flags |= P2M_BASE_FLAGS | _PAGE_RW | _PAGE_NX_BIT;
-        if ( p2m->ioreq.flags & XEN_DMOP_IOREQ_MEM_ACCESS_WRITE )
-            return flags & ~_PAGE_RW;
-        return flags;
-    case p2m_ram_ro:
-    case p2m_ram_logdirty:
-    case p2m_ram_shared:
-        return flags | P2M_BASE_FLAGS;
-    case p2m_ram_rw:
-        return flags | P2M_BASE_FLAGS | _PAGE_RW;
-    case p2m_grant_map_rw:
-    case p2m_map_foreign:
-        return flags | P2M_BASE_FLAGS | _PAGE_RW | _PAGE_NX_BIT;
-    case p2m_mmio_direct:
-        if ( !rangeset_contains_singleton(mmio_ro_ranges, mfn_x(mfn)) )
-            flags |= _PAGE_RW | _PAGE_UCM;
-        else
-        {
-            flags |= _PAGE_UC;
-            ASSERT(!level);
-        }
-        return flags | P2M_BASE_FLAGS;
-    }
-}
-
-/*
- * Atomically write a P2M entry and update the paging-assistance state
- * appropriately.
- * Arguments: the domain in question, the GFN whose mapping is being updated,
- * a pointer to the entry to be written, the MFN in which the entry resides,
- * the new contents of the entry, and the level in the p2m tree at which
- * we are writing.
- */
-static int write_p2m_entry(struct p2m_domain *p2m, unsigned long gfn,
-                           l1_pgentry_t *p, l1_pgentry_t new,
-                           unsigned int level)
-{
-    struct domain *d = p2m->domain;
-    unsigned int oflags = l1e_get_flags(*p);
-    mfn_t omfn = l1e_get_mfn(*p);
-    int rc = p2m_entry_modify(p2m, p2m_flags_to_type(l1e_get_flags(new)),
-                              p2m_flags_to_type(oflags), l1e_get_mfn(new),
-                              omfn, level);
-
-    if ( rc )
-        return rc;
-
-    if ( p2m->write )
-        p2m->write(p2m, gfn, (p2m_pte_t *)p, l1e_get_intpte(new), level);
-    else
-        safe_write_pte(p, new);
-
-    /*
-     * No flush for an entry marked for re-calculation: no access can use it,
-     * and the processor drops a cached copy when it faults on it.
-     */
-    if ( (oflags & _PAGE_PRESENT) && !_needs_recalc(oflags) )
-        p2m_tlb_flush_request(p2m);
-
-    if ( nestedhvm_enabled(d) && !p2m_is_nestedp2m(p2m) &&
-         (oflags & _PAGE_PRESENT) &&
-         !p2m_get_hostp2m(d)->defer_nested_flush &&
-         /*
-          * We are replacing a valid entry so we need to flush nested p2ms,
-          * unless the only change is an increase in access rights.
-          */
-         (!mfn_eq(omfn, l1e_get_mfn(new)) ||
-          !perms_strictly_increased(oflags, l1e_get_flags(new))) )
-        p2m_flush_nestedp2m(d);
-
-    return 0;
-}
-
-// Find the next level's P2M entry, checking for out-of-range gfn's...
-// Returns NULL on error.
-//
-static l1_pgentry_t *
-p2m_find_entry(void *table, unsigned long *gfn_remainder,
-                   unsigned long gfn, uint32_t shift, uint32_t max)
-{
-    u32 index;
-
-    index = *gfn_remainder >> shift;
-    if ( index >= max )
-    {
-        P2M_DEBUG("gfn=%#lx out of range "
-                  "(gfn_remainder=%#lx shift=%d index=%#x max=%#x)\n",
-                  gfn, *gfn_remainder, shift, index, max);
-        return NULL;
-    }
-    *gfn_remainder &= (1 << shift) - 1;
-    return (l1_pgentry_t *)table + index;
-}
-
-/* Free intermediate tables from a p2m sub-tree */
-static void
-p2m_free_entry(struct p2m_domain *p2m, l1_pgentry_t *p2m_entry, int page_order)
-{
-    /* End if the entry is a leaf entry. */
-    if ( page_order == PAGE_ORDER_4K 
-         || !(l1e_get_flags(*p2m_entry) & _PAGE_PRESENT)
-         || (l1e_get_flags(*p2m_entry) & _PAGE_PSE) )
-        return;
-
-    if ( page_order > PAGE_ORDER_2M )
-    {
-        l1_pgentry_t *l3_table = map_domain_page(l1e_get_mfn(*p2m_entry));
-
-        for ( int i = 0; i < L3_PAGETABLE_ENTRIES; i++ )
-            p2m_free_entry(p2m, l3_table + i, page_order - 9);
-        unmap_domain_page(l3_table);
-    }
-
-    p2m_free_ptp(p2m, l1e_get_page(*p2m_entry));
-}
-
-// Walk one level of the P2M table, allocating a new table if required.
-// Returns 0 on error.
-//
-
-/* Returns: 0 for success, -errno for failure */
-static int
-p2m_next_level(struct p2m_domain *p2m, void **table,
-               unsigned long *gfn_remainder, unsigned long gfn, u32 shift,
-               u32 max, unsigned int level, bool unmap)
-{
-    l1_pgentry_t *p2m_entry, new_entry;
-    void *next;
-    unsigned int flags;
-    int rc;
-    mfn_t mfn;
-
-    if ( !(p2m_entry = p2m_find_entry(*table, gfn_remainder, gfn,
-                                      shift, max)) )
-        return -ENOENT;
-
-    flags = l1e_get_flags(*p2m_entry);
-
-    /* PoD/paging: Not present doesn't imply empty. */
-    if ( !flags )
-    {
-        mfn = p2m_alloc_ptp(p2m, level);
-
-        if ( mfn_eq(mfn, INVALID_MFN) )
-            return -ENOMEM;
-
-        new_entry = l1e_from_mfn(mfn, P2M_BASE_FLAGS | _PAGE_RW);
-
-        rc = write_p2m_entry(p2m, gfn, p2m_entry, new_entry, level + 1);
-        if ( rc )
-            goto error;
-    }
-    else if ( flags & _PAGE_PSE )
-    {
-        /* Split superpages pages into smaller ones. */
-        unsigned long pfn = l1e_get_pfn(*p2m_entry);
-        l1_pgentry_t *l1_entry;
-        unsigned int i;
-
-        switch ( level )
-        {
-        case 2:
-            break;
-
-        case 1:
-            /*
-             * The PAT bit carries over: _PAGE_PSE_PAT of the superpage
-             * becomes _PAGE_PAT of the new entries.
-             */
-            if ( pfn & 1 )           /* ==> _PAGE_PSE_PAT was set */
-                pfn -= 1;            /* Clear it; _PAGE_PSE becomes _PAGE_PAT */
-            else
-                flags &= ~_PAGE_PSE; /* Clear _PAGE_PSE (== _PAGE_PAT) */
-            break;
-
-        default:
-            ASSERT_UNREACHABLE();
-            return -EINVAL;
-        }
-
-        mfn = p2m_alloc_ptp(p2m, level);
-        if ( mfn_eq(mfn, INVALID_MFN) )
-            return -ENOMEM;
-
-        l1_entry = map_domain_page(mfn);
-
-        /*
-         * The table isn't reachable yet, and its entries need no bookkeeping:
-         * write them directly.
-         */
-        for ( i = 0; i < (1u << PAGETABLE_ORDER); i++ )
-        {
-            unsigned long epfn = pfn | (i << ((level - 1) * PAGETABLE_ORDER));
-            /* The flags of each entry are derived for its own frame. */
-            unsigned int pflags = p2m_type_to_flags(p2m,
-                                                    p2m_flags_to_type(flags),
-                                                    _mfn(epfn), level - 1) |
-                                  (flags & _PAGE_PSE);
-
-            /* An entry needs re-calculation if the superpage does. */
-            if ( (flags & _PAGE_PRESENT) && _needs_recalc(flags) )
-                pflags &= ~RECALC_FLAGS;
-
-            l1_entry[i] = l1e_from_pfn(epfn, pflags);
-        }
-
-        unmap_domain_page(l1_entry);
-
-        new_entry = l1e_from_mfn(mfn, P2M_BASE_FLAGS | _PAGE_RW);
-        rc = write_p2m_entry(p2m, gfn, p2m_entry, new_entry, level + 1);
-        if ( rc )
-            goto error;
-    }
-    else
-        ASSERT(flags & _PAGE_PRESENT);
-
-    next = map_domain_page(l1e_get_mfn(*p2m_entry));
-    if ( unmap )
-        unmap_domain_page(*table);
-    *table = next;
-
-    return 0;
-
- error:
-    ASSERT(rc && mfn_valid(mfn));
-    ASSERT_UNREACHABLE();
-    p2m_free_ptp(p2m, mfn_to_page(mfn));
-    return rc;
-}
-
 /*
  * Handle possibly necessary P2M type re-calculation (U flag clear for a
  * present entry) for the entries in the page table hierarchy for the given
@@ -312,16 +42,6 @@ static int cf_check do_recalc(struct p2m_domain *p2m, unsigned long gfn)
     return p2m_tbl_recalc(p2m, gfn);
 }
 
-/* Reconstruct a fake p2m_access_t from stored PTE flags. */
-static p2m_access_t p2m_flags_to_access(unsigned int flags)
-{
-    if ( !(flags & _PAGE_PRESENT) )
-        return p2m_access_n;
-
-    /* No need to look at _PAGE_NX for now. */
-    return flags & _PAGE_RW ? p2m_access_rw : p2m_access_r;
-}
-
 #ifdef CONFIG_SHADOW_PAGING
 /*
  * The shadows of the old entry are dropped first, and the shadow tables are
@@ -359,232 +79,13 @@ static void cf_check shadow_write(struct p2m_domain *p2m,
 }
 #endif
 
-/* Checks only applicable to entries with order > PAGE_ORDER_4K */
-static void check_entry(mfn_t mfn, p2m_type_t new, p2m_type_t old,
-                        unsigned int order)
-{
-    ASSERT(order > PAGE_ORDER_4K);
-    ASSERT(old != p2m_ioreq_server);
-    if ( new == p2m_mmio_direct )
-        ASSERT(!mfn_eq(mfn, INVALID_MFN) &&
-               !rangeset_overlaps_range(mmio_ro_ranges, mfn_x(mfn),
-                                        mfn_x(mfn) + (1UL << order) - 1));
-    else if ( p2m_allows_invalid_mfn(new) || new == p2m_invalid ||
-              new == p2m_mmio_dm )
-        ASSERT(mfn_valid(mfn) || mfn_eq(mfn, INVALID_MFN));
-    else
-        ASSERT(mfn_valid(mfn));
-}
-
 /* Returns: 0 for success, -errno for failure */
 static int cf_check
 p2m_pt_set_entry(struct p2m_domain *p2m, gfn_t gfn_, mfn_t mfn,
                  unsigned int page_order, p2m_type_t p2mt, p2m_access_t p2ma,
                  int sve)
 {
-    struct domain *d = p2m->domain;
-    /* XXX -- this might be able to be faster iff current->domain == d */
-    void *table;
-    unsigned long gfn = gfn_x(gfn_);
-    unsigned long gfn_remainder = gfn;
-    l1_pgentry_t *p2m_entry, entry_content;
-    /* Intermediate table to free if we're replacing it with a superpage. */
-    l1_pgentry_t intermediate_entry = l1e_empty();
-    l2_pgentry_t l2e_content;
-    l3_pgentry_t l3e_content;
-    int rc;
-    unsigned int iommu_pte_flags = p2m_get_iommu_flags(p2mt, p2ma, mfn);
-    /*
-     * old_mfn and iommu_old_flags control possible flush/update needs on the
-     * IOMMU: We need to flush when MFN or flags (i.e. permissions) change.
-     * iommu_old_flags being initialized to zero covers the case of the entry
-     * getting replaced being a non-present (leaf or intermediate) one. For
-     * present leaf entries the real value will get calculated below, while
-     * for present intermediate entries ~0 (guaranteed != iommu_pte_flags)
-     * will be used (to cover all cases of what the leaf entries underneath
-     * the intermediate one might be).
-     */
-    unsigned int flags, iommu_old_flags = 0;
-    unsigned long old_mfn = mfn_x(INVALID_MFN);
-
-    if ( !sve )
-        return -EOPNOTSUPP;
-
-    if ( gfn >> (L4_PAGETABLE_SHIFT + PAGETABLE_ORDER - PAGE_SHIFT) )
-        return -EINVAL;
-
-    /* The request must be aligned to its order. */
-    if ( (mfn_eq(mfn, INVALID_MFN) ? gfn : gfn | mfn_x(mfn)) &
-         ((1UL << page_order) - 1) )
-        return -EINVAL;
-
-    if ( tb_init_done )
-    {
-        struct {
-            uint64_t gfn, mfn;
-            uint32_t p2mt;
-            uint16_t d, order;
-        } t;
-
-        t.gfn = gfn;
-        t.mfn = mfn_x(mfn);
-        t.p2mt = p2mt;
-        t.d = d->domain_id;
-        t.order = page_order;
-
-        trace(TRC_MEM_SET_P2M_ENTRY, sizeof(t), &t);
-    }
-
-    /* Carry out any eventually pending earlier changes first. */
-    rc = do_recalc(p2m, gfn);
-    if ( rc < 0 )
-        return rc;
-
-    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
-    rc = p2m_next_level(p2m, &table, &gfn_remainder, gfn,
-                        L4_PAGETABLE_SHIFT - PAGE_SHIFT,
-                        L4_PAGETABLE_ENTRIES, 3, 1);
-    if ( rc )
-        goto out;
-
-    /*
-     * Try to allocate 1GB page table if this feature is supported.
-     */
-    if ( page_order == PAGE_ORDER_1G )
-    {
-        p2m_entry = p2m_find_entry(table, &gfn_remainder, gfn,
-                                   L3_PAGETABLE_SHIFT - PAGE_SHIFT,
-                                   L3_PAGETABLE_ENTRIES);
-        ASSERT(p2m_entry);
-        flags = l1e_get_flags(*p2m_entry);
-        if ( flags & _PAGE_PRESENT )
-        {
-            if ( flags & _PAGE_PSE )
-            {
-                old_mfn = l1e_get_pfn(*p2m_entry);
-                iommu_old_flags =
-                    p2m_get_iommu_flags(p2m_flags_to_type(flags),
-                                        p2m_flags_to_access(flags),
-                                        _mfn(old_mfn));
-            }
-            else
-            {
-                iommu_old_flags = ~0;
-                intermediate_entry = *p2m_entry;
-            }
-        }
-
-        check_entry(mfn, p2mt, p2m_flags_to_type(flags), page_order);
-        l3e_content = mfn_valid(mfn) || p2m_allows_invalid_mfn(p2mt)
-            ? p2m_l3e_from_pfn(mfn_x(mfn),
-                               p2m_type_to_flags(p2m, p2mt, mfn, 2))
-            : l3e_empty();
-        entry_content.l1 = l3e_content.l3;
-
-        rc = write_p2m_entry(p2m, gfn, p2m_entry, entry_content, 3);
-        /* NB: write_p2m_entry() handles tlb flushes properly */
-        if ( rc )
-            goto out;
-    }
-    else 
-    {
-        rc = p2m_next_level(p2m, &table, &gfn_remainder, gfn,
-                            L3_PAGETABLE_SHIFT - PAGE_SHIFT,
-                            L3_PAGETABLE_ENTRIES, 2, 1);
-        if ( rc )
-            goto out;
-    }
-
-    if ( page_order == PAGE_ORDER_4K )
-    {
-        rc = p2m_next_level(p2m, &table, &gfn_remainder, gfn,
-                            L2_PAGETABLE_SHIFT - PAGE_SHIFT,
-                            L2_PAGETABLE_ENTRIES, 1, 1);
-        if ( rc )
-            goto out;
-
-        p2m_entry = p2m_find_entry(table, &gfn_remainder, gfn,
-                                   0, L1_PAGETABLE_ENTRIES);
-        ASSERT(p2m_entry);
-        old_mfn = l1e_get_pfn(*p2m_entry);
-        flags = l1e_get_flags(*p2m_entry);
-        iommu_old_flags =
-            p2m_get_iommu_flags(p2m_flags_to_type(flags),
-                                p2m_flags_to_access(flags), _mfn(old_mfn));
-
-        if ( mfn_valid(mfn) || p2m_allows_invalid_mfn(p2mt) )
-            entry_content = p2m_l1e_from_pfn(mfn_x(mfn),
-                                         p2m_type_to_flags(p2m, p2mt, mfn, 0));
-        else
-            entry_content = l1e_empty();
-
-        /* level 1 entry */
-        rc = write_p2m_entry(p2m, gfn, p2m_entry, entry_content, 1);
-        /* NB: write_p2m_entry() handles tlb flushes properly */
-        if ( rc )
-            goto out;
-    }
-    else if ( page_order == PAGE_ORDER_2M )
-    {
-        p2m_entry = p2m_find_entry(table, &gfn_remainder, gfn,
-                                   L2_PAGETABLE_SHIFT - PAGE_SHIFT,
-                                   L2_PAGETABLE_ENTRIES);
-        ASSERT(p2m_entry);
-        flags = l1e_get_flags(*p2m_entry);
-        if ( flags & _PAGE_PRESENT )
-        {
-            if ( flags & _PAGE_PSE )
-            {
-                old_mfn = l1e_get_pfn(*p2m_entry);
-                iommu_old_flags =
-                    p2m_get_iommu_flags(p2m_flags_to_type(flags),
-                                        p2m_flags_to_access(flags),
-                                        _mfn(old_mfn));
-            }
-            else
-            {
-                iommu_old_flags = ~0;
-                intermediate_entry = *p2m_entry;
-            }
-        }
-
-        check_entry(mfn, p2mt, p2m_flags_to_type(flags), page_order);
-        l2e_content = mfn_valid(mfn) || p2m_allows_invalid_mfn(p2mt)
-            ? p2m_l2e_from_pfn(mfn_x(mfn),
-                               p2m_type_to_flags(p2m, p2mt, mfn, 1))
-            : l2e_empty();
-        entry_content.l1 = l2e_content.l2;
-
-        rc = write_p2m_entry(p2m, gfn, p2m_entry, entry_content, 2);
-        /* NB: write_p2m_entry() handles tlb flushes properly */
-        if ( rc )
-            goto out;
-    }
-
-    /* Track the highest gfn for which we have ever had a valid mapping */
-    if ( p2mt != p2m_invalid
-         && (gfn + (1UL << page_order) - 1 > p2m->max_mapped_pfn) )
-        p2m->max_mapped_pfn = gfn + (1UL << page_order) - 1;
-
-    /* The IOMMU only reflects the host p2m. */
-    if ( p2m_is_hostp2m(p2m) && need_iommu_pt_sync(p2m->domain) &&
-         (iommu_old_flags != iommu_pte_flags || old_mfn != mfn_x(mfn)) )
-        rc = iommu_pte_flags
-             ? iommu_legacy_map(d, _dfn(gfn), mfn, 1UL << page_order,
-                                iommu_pte_flags)
-             : iommu_legacy_unmap(d, _dfn(gfn), 1UL << page_order);
-
-    /*
-     * Free old intermediate tables if necessary.  This has to be the
-     * last thing we do, after removal from the IOMMU tables, so as to
-     * avoid a potential use-after-free.
-     */
-    if ( l1e_get_flags(intermediate_entry) & _PAGE_PRESENT )
-        p2m_free_entry(p2m, &intermediate_entry, page_order);
-
- out:
-    unmap_domain_page(table);
-    return rc;
+    return p2m_tbl_set_entry(p2m, gfn_, mfn, page_order, p2mt, p2ma, sve);
 }
 
 static mfn_t cf_check
diff --git a/xen/arch/x86/mm/p2m-tables.c b/xen/arch/x86/mm/p2m-tables.c
index 46a74a539990..ef40e81ed060 100644
--- a/xen/arch/x86/mm/p2m-tables.c
+++ b/xen/arch/x86/mm/p2m-tables.c
@@ -7,10 +7,12 @@
 #include <xen/domain_page.h>
 #include <xen/iommu.h>
 #include <xen/mm.h>
+#include <xen/trace.h>
 
 #include <public/hvm/dm_op.h>
 
 #include <asm/altp2m.h>
+#include <asm/hvm/hvm.h>
 #include <asm/hvm/nestedhvm.h>
 #include <asm/p2m.h>
 #include <asm/paging.h>
@@ -280,6 +282,26 @@ static p2m_pte_t split_child(const struct p2m_domain *p2m, p2m_pte_t e,
     return child;
 }
 
+/* The recursion is bounded by 'level'. */
+static void free_subtree(struct p2m_domain *p2m, p2m_pte_t e,
+                         unsigned int level)
+{
+    if ( !pte_is_table(p2m, e, level) )
+        return;
+
+    if ( level > 2 )
+    {
+        p2m_pte_t *table = map_domain_page(p2m_pte_mfn(e));
+        unsigned int i;
+
+        for ( i = 0; i < P2M_TBL_ENTRIES; i++ )
+            free_subtree(p2m, table[i], level - 1);
+        unmap_domain_page(table);
+    }
+
+    p2m_free_ptp(p2m, mfn_to_page(p2m_pte_mfn(e)));
+}
+
 /*
  * Make the entry at 'p' refer to a new table, splitting the superpage *pe
  * into it if it is one.  *pe is set to the new entry.
@@ -364,6 +386,276 @@ static int next_table(struct p2m_domain *p2m, p2m_pte_t *table,
     return 0;
 }
 
+/*
+ * Map in *table the table with the entry of 'gfn' at level 'target'.  No
+ * table is left mapped on failure.
+ */
+static int walk_tables(struct p2m_domain *p2m, unsigned long gfn,
+                       unsigned int target, p2m_pte_t **table, bool *split)
+{
+    unsigned int level = p2m->root_level;
+    int rc = 0;
+
+    *split = false;
+
+    *table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
+    for ( ; level > target; level-- )
+    {
+        p2m_pte_t *next;
+
+        rc = next_table(p2m, *table, gfn, level, &next, split);
+        unmap_domain_page(*table);
+        if ( rc )
+        {
+            *table = NULL;
+            break;
+        }
+        *table = next;
+    }
+
+    return rc;
+}
+
+/*
+ * Return the entry for 'gfn' at 'level', with frame 'mfn', type 't' and
+ * access 'a'.  The entry is empty if the frame isn't valid memory and the
+ * type doesn't allow that.
+ */
+static p2m_pte_t make_leaf(const struct p2m_domain *p2m,
+                           unsigned long gfn, mfn_t mfn, p2m_type_t t,
+                           p2m_access_t a, unsigned int level, int sve,
+                           p2m_pte_t old, bool split)
+{
+    p2m_pte_t e = 0;
+
+    if ( mfn_valid(mfn) || p2m_allows_invalid_mfn(t) )
+    {
+        /* INVALID_MFN is clipped to the bits of the frame. */
+        e = (pfn_to_paddr(mfn_x(mfn)) & PADDR_MASK) | p2m->leaf_mask |
+            MASK_INSR((p2m_pte_t)t, p2m->type_mask);
+        if ( level > 1 )
+            e = (e & ~p2m->sp_pat_mask) | P2M_PTE_SUPERPAGE;
+        if ( p2m->access_mask )
+            e |= MASK_INSR((p2m_pte_t)a, p2m->access_mask);
+
+        e = pte_set_perms(p2m, e, level);
+
+        if ( p2m->memory_type && p2m_pte_present(p2m, e) )
+        {
+            p2m_pte_t memtype;
+
+            BUG_ON(mfn_eq(mfn, INVALID_MFN));
+
+            /*
+             * A superpage whose memory type isn't uniform is left marked for
+             * re-calculation, which splits it.
+             */
+            e |= p2m->memory_type(p2m, gfn, mfn, level, t, &memtype)
+                 ? memtype : p2m->recalc_val;
+        }
+    }
+
+    /* Suppress-VE is not inherited from a superpage that was just split. */
+    if ( sve == -1 )
+        sve = split || p2m_pte_type(p2m, old) == p2m_invalid ||
+              (old & p2m->sve_mask);
+    if ( sve )
+        e |= p2m->sve_mask;
+
+    return e;
+}
+
+/* Check that 'mfn' suits a superpage of type 'new' replacing 'old'. */
+static void check_superpage(const struct p2m_domain *p2m,
+                            p2m_pte_t old, unsigned int level,
+                            mfn_t mfn, p2m_type_t new)
+{
+    unsigned int order = (level - 1) * PAGETABLE_ORDER;
+
+    /* The type field of an entry referring to a table is not looked at. */
+    ASSERT(pte_is_table(p2m, old, level) ||
+           p2m_pte_type(p2m, old) != p2m_ioreq_server);
+    if ( new == p2m_mmio_direct )
+        ASSERT(!mfn_eq(mfn, INVALID_MFN) &&
+               !rangeset_overlaps_range(mmio_ro_ranges, mfn_x(mfn),
+                                        mfn_x(mfn) + (1UL << order) - 1));
+    else if ( p2m_allows_invalid_mfn(new) || new == p2m_invalid ||
+              new == p2m_mmio_dm )
+        ASSERT(mfn_valid(mfn) || mfn_eq(mfn, INVALID_MFN));
+    else
+        ASSERT(mfn_valid(mfn));
+}
+
+static unsigned int pte_iommu_flags(const struct p2m_domain *p2m,
+                                    p2m_pte_t e)
+{
+    p2m_access_t a;
+
+    if ( p2m->access_mask )
+        a = MASK_EXTR(e, p2m->access_mask);
+    else if ( !p2m_pte_present(p2m, e) )
+        a = p2m_access_n;
+    else
+        a = (e & P2M_PTE_WRITE) ? p2m_access_rw : p2m_access_r;
+
+    return p2m_get_iommu_flags(p2m_pte_type(p2m, e), a, p2m_pte_mfn(e));
+}
+
+/*
+ * Finish a set_entry: flush the TLBs and update the IOMMU.  'rc' is the
+ * result of the write, or of the walk if it failed after splitting a
+ * superpage.
+ */
+static int set_entry_post(struct p2m_domain *p2m, unsigned long gfn,
+                          mfn_t mfn, unsigned int order, p2m_type_t t,
+                          p2m_access_t a, p2m_pte_t old, p2m_pte_t new,
+                          bool split, int rc)
+{
+    struct domain *d = p2m->domain;
+    unsigned int level = order / PAGETABLE_ORDER + 1;
+    unsigned int iommu_flags;
+    bool old_present = p2m_pte_present(p2m, old);
+    bool modified;
+
+    if ( old_present || split )
+        p2m_tlb_flush_request(p2m);
+
+    /* The IOMMU only reflects the host p2m. */
+    if ( rc || !p2m_is_hostp2m(p2m) ||
+         (!iommu_use_hap_pt(d) && !need_iommu_pt_sync(d)) )
+        return rc;
+
+    /* Both frames are read from the entries. */
+    iommu_flags = p2m_get_iommu_flags(t, a, mfn);
+    if ( (mfn_valid(mfn) || p2m_allows_invalid_mfn(t)) &&
+         !pte_is_table(p2m, old, level) &&
+         mfn_eq(p2m_pte_mfn(old), p2m_pte_mfn(new)) &&
+         pte_iommu_flags(p2m, old) == iommu_flags )
+        return 0;
+
+    /*
+     * A split superpage counts as modified, unless it was populate-on-demand.
+     */
+    modified = old_present || (split && !p2m_pte_pod(p2m, old));
+
+    if ( iommu_use_hap_pt(d) && !this_cpu(iommu_dont_flush_iotlb) )
+        rc = iommu_iotlb_flush(d, _dfn(gfn), 1UL << order,
+                               (iommu_flags ? IOMMU_FLUSHF_added : 0) |
+                               (modified ? IOMMU_FLUSHF_modified : 0));
+    else if ( need_iommu_pt_sync(d) )
+        rc = iommu_flags
+             ? iommu_legacy_map(d, _dfn(gfn), mfn, 1UL << order, iommu_flags)
+             : iommu_legacy_unmap(d, _dfn(gfn), 1UL << order);
+
+    return rc;
+}
+
+int p2m_tbl_set_entry(struct p2m_domain *p2m, gfn_t gfn_,
+                      mfn_t mfn, unsigned int order,
+                      p2m_type_t t, p2m_access_t a, int sve)
+{
+    unsigned long gfn = gfn_x(gfn_);
+    unsigned long fn_mask = mfn_eq(mfn, INVALID_MFN) ? gfn : gfn | mfn_x(mfn);
+    unsigned int level = order / PAGETABLE_ORDER + 1;
+    p2m_pte_t *table, *p, old, new;
+    bool written, split;
+    int rc;
+
+    /* Clearing suppress-VE needs a format that has the bit. */
+    if ( !sve && !p2m->sve_mask )
+        return -EOPNOTSUPP;
+
+    /* Check the alignment, the range and the order of the request. */
+    if ( (fn_mask & ((1UL << order) - 1)) ||
+         (gfn >> (p2m->root_level * PAGETABLE_ORDER)) ||
+         (order % PAGETABLE_ORDER) )
+        return -EINVAL;
+
+    if ( level >= p2m->root_level )
+    {
+        ASSERT_UNREACHABLE();
+        return -EINVAL;
+    }
+
+    ASSERT(order == PAGE_ORDER_4K ||
+           (order == PAGE_ORDER_2M &&
+            (!hap_enabled(p2m->domain) || hap_has_2mb)) ||
+           (order == PAGE_ORDER_1G && hap_enabled(p2m->domain) &&
+            hap_has_1gb));
+    ASSERT(!p2m_is_foreign(t) || order == PAGE_ORDER_4K);
+
+    if ( tb_init_done )
+    {
+        struct {
+            uint64_t gfn, mfn;
+            uint32_t p2mt;
+            uint16_t d, order;
+        } trc;
+
+        trc.gfn = gfn;
+        trc.mfn = mfn_x(mfn);
+        trc.p2mt = t;
+        trc.d = p2m->domain->domain_id;
+        trc.order = order;
+
+        trace(TRC_MEM_SET_P2M_ENTRY, sizeof(trc), &trc);
+    }
+
+    /* Carry out any eventually pending earlier changes first. */
+    rc = p2m_tbl_recalc(p2m, gfn);
+    if ( rc < 0 )
+        return rc;
+
+    rc = walk_tables(p2m, gfn, level, &table, &split);
+    if ( rc )
+    {
+        /* A superpage split before the failure may need a flush. */
+        return split ? set_entry_post(p2m, gfn, mfn, order, t, a, 0,
+                                      0, split, rc)
+                     : rc;
+    }
+
+    p = table + p2m_tbl_index(gfn, level);
+    old = read_atomic(p);
+
+    if ( IS_ENABLED(CONFIG_DEBUG) && level > 1 )
+        check_superpage(p2m, old, level, mfn, t);
+
+    new = make_leaf(p2m, gfn, mfn, t, a, level, sve, old, split);
+
+    rc = write_entry(p2m, gfn, p, new, level);
+    written = !rc;
+
+    /* Track the highest gfn for which we have ever had a valid mapping */
+    if ( written && t != p2m_invalid &&
+         gfn + (1UL << order) - 1 > p2m->max_mapped_pfn )
+        p2m->max_mapped_pfn = gfn + (1UL << order) - 1;
+
+    rc = set_entry_post(p2m, gfn, mfn, order, t, a, old, new, split, rc);
+
+    unmap_domain_page(table);
+
+    /*
+     * Free the tables the old entry referred to, if any.  This has to come
+     * after the flush and the removal from the IOMMU tables, so as to avoid
+     * a potential use-after-free.
+     */
+    if ( written )
+        free_subtree(p2m, old, level);
+
+    /* The entry was written even if the IOMMU update failed: propagate. */
+    if ( hvm_altp2m_supported() && written && p2m_is_hostp2m(p2m) )
+    {
+        int ret = p2m_altp2m_propagate_change(p2m->domain, gfn_, mfn, order,
+                                              t, a);
+
+        if ( !rc )
+            rc = ret;
+    }
+
+    return rc;
+}
+
 /*
  * Look 'gfn' up.  Returns its frame, or INVALID_MFN if it has none, with the
  * type, access, suppress-VE and order of its entry.
-- 
2.56.1


