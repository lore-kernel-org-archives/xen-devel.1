Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E14606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 13:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zC2ILffO
Received: from list by lists.xenproject.org with outflank-mailman.1549834.1722978 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5oi-0006JF-4z; Fri, 25 Dec 2026 13:58:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549834.1722978; Fri, 25 Dec 2026 13:58:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5oi-0006J8-2I; Fri, 25 Dec 2026 13:58:44 +0000
Received: by outflank-mailman (input) for mailman id 1549834;
 Fri, 25 Dec 2026 13:58:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xh5og-0006IY-OC
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 13:58:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh5og-00EOq1-5N
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 14:58:42 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b2e760b-e002-0a2a0a5209dd-0a2a4502de18-38
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:58:42 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b2e7691-4900-0a2a45020019-d155802bed51-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:58:42 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso34772575e9.1
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 05:58:42 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.4.190])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm394190135e9.7.2026.12.25.05.58.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 05:58:40 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207121; x=1798811921; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVPbs6zvVHEOrRLMZT2fOWlmgs2ptPjPYF+rwyykR0s=;
        b=zC2ILffO82KX3leusMCVoCTgqDaBbFmJgIeLsLlQjVMjNaaA85lsQ+3svcR58nedjt
         kVAEGf8BjmKVgBHfiuShgaEpnx1fRLS9SAd/RW4PISOoQE3KSD8zg7YCHJ04N9/qV3RT
         2R6NreUVJfRunVv8YUvYQrJfd25M6M6yOQ8ru7UkuqEr2IOkMFlKFtjRdt/9laiNnTCk
         6aKgu/EsbsIJtFfLnC9WdwrWnj1wf5Lykr9RJntJQPDw4EgLrxdU4NWMO11cj/PhDdvj
         DKguLWHAgFUGPAqOht+C8lmix5Z+HTUo48vLV3Xh7///6W+Jud18BS8/oySPXDUw/d2F
         yaWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207121; x=1798811921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVPbs6zvVHEOrRLMZT2fOWlmgs2ptPjPYF+rwyykR0s=;
        b=1yPXjh0EzTwWaq+TnosfE+LydoDC+nODInsetCoLbcmwCpDnBDNt9yMk3YmIIvfpi/
         IP4y4Z6xdq+Q0KZPc0q2I/Y2hEWi9Q/szJX1wo14mpiRdJfOELAzXgYh4D6IxdUHKctE
         k5Ve08jMuOd8CAz5wsD90q7vPwJW0jH+OX+Vzbw8g63GVWOyaussMkXo8eiREKWdpRlM
         SFW064foZUb8NXTGm8fUj8jX6w7ntY4SiyVDUWRh1JH0Re4e8mI8C7udnq4A7wHzP3a+
         f3e0phrshS4Zc80oHug4GIfYqxV1SyUMY5L7wVC5WnAx+/+NWdALrRQxIH6jZxshAYBM
         e+gg==
X-Gm-Message-State: AB4q+uGiOSaokKC0Vb4Xq7nJfyjTVb1E2E+KKS2VtdPgijktdRMX/DMF
	4gXufJiEuDKYStTpUMJFqxfb42s8KLix2Y6GsTEYz7G+pxg9fyXQpCsfy4ILow==
X-Gm-Gg: AZFdTZdka4au3n5jpXpGtX3tTVeWiVnTadWZC/EJi2DEULIBTFPZ2D9f5tu/BMEv7Dg
	EEQFPud9WErkVBynzYYyFAQ44GjeLqRhUM2zwuCmMQmSJ7qOHSd/ZXw8SDDUaUUBnuc7TGS7GEo
	uO8Nx7oGoFDDiuGZiOmOzqOj+U6nHBFGVp62eTWJKmMKf9c9NVxtbX9iIKtl7iSUyiv6pNfCg+H
	RJLcl7F6udjX/YnCw3RkeQMHO0HRc/BVlhGEKTfprdlFchcxrlIV/iQohRZD82bNNX1htDmznT1
	2V/eGqSAmYtCPmW8ziMEOaZlu0tY8LEH+/qXHoAjNt6TbCt+1Tv/bDmHIFoK/QOQRUagvF90N+w
	pe+NOd86huvMZSSjRf15QfdbLmqNfM5vBHXLBZqslHqe2o5NuuMdsBJmoERReId3UTSquVbNUxe
	uikBejwAy0WIBhajtt3cbLLDtJzddBDFXyprsbTqokcOyr+Huc/VaeakXkzAUHkrkY5yl4fAgv1
	S/mMJXfvAxIB1JitWK1supEPl6Nyd5mAEuBGp3NNKCWUBwCTNNu19dMGt8kWk9aac6XhR0dDczi
	70+ACGduK6rm7lMVrZTUTJHlED/cnw6P4NF1hqKn/vWdXCD8PQFmYJhaFSKXnXrX/64tg/zkhZI
	2yhRGv+D3fVLV4JcBs9wAtJgcGPYiH2V1/JS137bNh8IXTdXq
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr204421995e9.1.1798207121350;
        Fri, 25 Dec 2026 05:58:41 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: haseeb.ashraf@siemens.com,
	jbeulich@aol.com,
	sstabellini@kernel.org,
	julien@xen.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	roger@xenproject.org,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	dpsmith@apertussolutions.com
Subject: [XEN][PATCH v10 1/1] xen/memory: add XENMEM_remove_from_physmap_batch
Date: Fri, 25 Dec 2026 18:58:22 +0500
Message-ID: <20261225135822.285684-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225135822.285684-1-haseebashraf091@gmail.com>
References: <20261225135822.285684-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798207122-32B976C6-03D6884A/0/0
X-purgate-type: clean
X-purgate-size: 24697
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Removing guest pages one per hypercall costs a p2m lock round trip and
a TLB invalidation per page. This is expensive when Xen runs under
another hypervisor, where invalidations trap, and it prevents use of
range TLBI.

Add XENMEM_remove_from_physmap_batch to remove several pages from a
domain with one hypercall. Each entry receives the result of
XENMEM_remove_from_physmap. As with XENMEM_add_to_physmap_batch,
errors are reported per entry in errs[] and the operation is not
transactional, so -EFAULT can follow removals that completed. Entries
are staged on the stack in chunks of up to 128, and the hypercall can
be preempted between chunks.

On Arm, each chunk is looked up, referenced and unmapped under one p2m
write lock; a missing or duplicate GFN gives -ENOENT. If the removed
pages fill at least a quarter of the GFNs from the lowest to the
highest removed one, or on Arm32, that range is invalidated with one
call of the range helper. With FEAT_TLBIRANGE that is one stage-1
invalidation and at most four range operations, or a flush of the
whole VMID for a range larger than TLBI_RANGE_MAX_PAGES (8 GiB), as on
Arm32.

In a sparser batch, and without FEAT_TLBIRANGE, where a range costs a
TLBI per page including the pages that were not removed, invalidate
the stage-2 entries of the removed pages one by one and the stage-1
entries once, with one VTTBR switch. A batch of N pages then issues
N+1 TLBIs, where N removals with one hypercall each issue 2N, so a
batch never costs more than the same number of single removals. Arm32
never takes this path, as its range helper flushes the whole VMID; its
version of p2m_force_tlb_flush_pages_sync() only exists to build, and
asserts that it is not reached.

The interface includes a zero-required padding field. Architectures
that do not select HAS_PHYSMAP_REMOVE_BATCH return -EOPNOTSUPP; older
hypervisors return -ENOSYS. The XSM check matches single-page removal.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
Changes in v10:
- Do not inline xenmem_remove_from_physmap_batch() into do_memory_op(),
  whose stack frame grew by 1 KiB for every subop (Stefano Stabellini).
- Allocate the page references of the Arm helper (1 KiB at 128 entries)
  with xmalloc_array() before the p2m lock is taken, and return -ENOMEM
  before anything in the chunk is removed (Stefano Stabellini).

Changes in v9:
- Squash v8 2/3, which invalidates the stage-2 entries of the removed
  pages one by one and the stage-1 entries once, into this patch.
- Invalidate the range from the lowest to the highest removed GFN only
  if at least a quarter of its GFNs are removed pages, otherwise each
  removed page on its own, so that a sparse batch never costs more than
  single removals (Julien Grall).
- Describe the flush of the whole VMID for a range larger than
  TLBI_RANGE_MAX_PAGES, and reword two comments (Stefano Stabellini).
- Say that Arm32 never calls p2m_force_tlb_flush_pages_sync(), and assert
  it in the Arm32 version of the helper (Stefano Stabellini).

Changes in v8:
- Without FEAT_TLBIRANGE, invalidate each page right after its
  removal, as XENMEM_remove_from_physmap does, instead of one range over the
  span, which costs one TLBI per page of the span. Keep the single range
  call with FEAT_TLBIRANGE and on Arm32 (Stefano Stabellini).
- Stage the entries on the stack, in chunks of 128, instead of three
  runtime allocations, and keep the page references inside
  guest_physmap_remove_page_batch(), so that its interface no longer
  has a pages[] argument (Jan Beulich).
- Let compat guests reach do_memory_op() with a case label next to
  the other pass-through operations, instead of a case of their own
  (Jan Beulich).
- Use one case label and IS_ENABLED() in do_memory_op(), so that the
  code is parsed on all architectures (Jan Beulich).
- Rename the field size to nr_gpfns (Jan Beulich).

Changes in v7:
- Invalidate the range from the lowest to the highest removed GFN with
  one call of the range helper, instead of one call per run of GFNs
  (Stefano Stabellini).
- Add a zero-required padding field to the interface (Stefano
  Stabellini).
- State in CHANGELOG.md that Arm with an MPU returns -EOPNOTSUPP
  (Stefano Stabellini).

Changes in v6:
- Combine the Arm helper and the hypercall in one patch (Stefano
  Stabellini).
- Hold the p2m write lock across lookup, reference and removal (Jan
  Beulich). Use the same gfn_t conversion for removal and invalidation
  and avoid runs across gfn_t wraparound (Stefano Stabellini).
- Return -EOPNOTSUPP where the hypercall is not implemented, including
  compat guests (Jan Beulich). Use a pointer to const, xvfree() and a
  single unlock path.
- Document that entries remove the mappings present when processed and
  chunks are not atomic; move the next free subop number to 30.

New in v5.

 CHANGELOG.md                       |    4 +
 xen/arch/arm/Kconfig               |    1 
 xen/arch/arm/include/asm/mmu/p2m.h |    5 +
 xen/arch/arm/mmu/p2m.c             |   52 +++++++++++++
 xen/arch/arm/p2m.c                 |  139 +++++++++++++++++++++++++++++++++---
 xen/common/Kconfig                 |    3 +
 xen/common/compat/memory.c         |    2 +
 xen/common/memory.c                |   96 +++++++++++++++++++++++++
 xen/include/public/memory.h        |   46 ++++++++++++
 xen/include/xen/p2m-common.h       |   19 +++++
 10 files changed, 356 insertions(+), 11 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index 110925bc74..e161b9c549 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -25,6 +25,10 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
 ### Added
  - On Arm:
    - R-Car Gen5 PCI host controller support.
+   - XENMEM_remove_from_physmap_batch, which removes several pages from the
+     physical address space of a domain with one hypercall, instead of one
+     hypercall per page. Arm with an MPU and other architectures return
+     -EOPNOTSUPP for it.
 
 ### Removed
  - On Arm:
diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
index b9c5c40678..7ad676940b 100644
--- a/xen/arch/arm/Kconfig
+++ b/xen/arch/arm/Kconfig
@@ -85,6 +85,7 @@ config MMU
 	bool "MMU"
 	select ARCH_PAGING_MEMPOOL
 	select HAS_LLC_COLORING if !NUMA && ARM_64
+	select HAS_PHYSMAP_REMOVE_BATCH
 	select HAS_PMAP
 	select HAS_VMAP
 	select HAS_PASSTHROUGH
diff --git a/xen/arch/arm/include/asm/mmu/p2m.h b/xen/arch/arm/include/asm/mmu/p2m.h
index 8a16722b82..81ed3ad675 100644
--- a/xen/arch/arm/include/asm/mmu/p2m.h
+++ b/xen/arch/arm/include/asm/mmu/p2m.h
@@ -12,6 +12,11 @@ struct p2m_domain;
 void p2m_force_tlb_flush_sync(struct p2m_domain *p2m);
 void p2m_force_tlb_flush_range_sync(struct p2m_domain *p2m, uint64_t start_ipa,
                                     uint64_t page_count);
+struct page_info;
+void p2m_force_tlb_flush_pages_sync(struct p2m_domain *p2m,
+                                    const xen_pfn_t *gpfns,
+                                    struct page_info *const *pages,
+                                    unsigned int count);
 void p2m_tlb_flush_sync(struct p2m_domain *p2m);
 
 void p2m_clear_root_pages(struct p2m_domain *p2m);
diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
index 8cbd504fdc..5d94c7b8d9 100644
--- a/xen/arch/arm/mmu/p2m.c
+++ b/xen/arch/arm/mmu/p2m.c
@@ -353,6 +353,58 @@ void p2m_force_tlb_flush_range_sync(struct p2m_domain *p2m, uint64_t start_ipa,
     p2m_restore_vttbr(ovttbr, flags);
 }
 
+/*
+ * Force a synchronous P2M TLB flush of the pages at gpfns[i] for which
+ * pages[i] is set: the stage-2 entries of each page, then the stage-1 entries
+ * once for all of them.
+ *
+ * Must be called with the p2m lock held.
+ */
+void p2m_force_tlb_flush_pages_sync(struct p2m_domain *p2m,
+                                    const xen_pfn_t *gpfns,
+                                    struct page_info *const *pages,
+                                    unsigned int count)
+{
+#ifdef CONFIG_ARM_64
+    unsigned long flags = 0;
+    uint64_t ovttbr;
+    unsigned int i;
+
+    ASSERT(p2m_is_write_locked(p2m));
+
+    /*
+     * ARM only provides an instruction to flush TLBs for the current
+     * VMID. So switch to the VTTBR of a given P2M if different.
+     */
+    ovttbr = p2m_load_vttbr(p2m, &flags);
+
+    /*
+     * Same sequence as flush_guest_tlb_range_ipa(), with the stage-1
+     * invalidation once after the stage-2 ones. See Arm ARM (DDI 0487 M.d),
+     * D8.17.6.1 (Invalidating TLB entries from stage 2 translations).
+     */
+    dsb(ishst); /* Ensure prior page-table updates have completed */
+    for ( i = 0; i < count; i++ )
+        if ( pages[i] )
+            tlbi_ipas2e1is(gfn_to_gaddr(_gfn(gpfns[i])));
+
+    /* The stage-2 invalidations have to be complete before the stage-1 one. */
+    dsb(ish);
+    tlbi_vmalle1is();
+
+    tlbi_complete_broadcast();
+
+    p2m_restore_vttbr(ovttbr, flags);
+#else
+    /*
+     * Arm32 batches always take the range path, as its range helper flushes
+     * the whole VMID.
+     */
+    ASSERT_UNREACHABLE();
+    p2m_force_tlb_flush_sync(p2m);
+#endif
+}
+
 void p2m_tlb_flush_sync(struct p2m_domain *p2m)
 {
     if ( p2m->need_flush )
diff --git a/xen/arch/arm/p2m.c b/xen/arch/arm/p2m.c
index a39351ede9..e17925c8aa 100644
--- a/xen/arch/arm/p2m.c
+++ b/xen/arch/arm/p2m.c
@@ -3,6 +3,7 @@
 #include <xen/lib.h>
 #include <xen/sched.h>
 #include <xen/softirq.h>
+#include <xen/xmalloc.h>
 
 #include <asm/event.h>
 #include <asm/flushtlb.h>
@@ -50,25 +51,24 @@ mfn_t p2m_lookup(struct domain *d, gfn_t gfn, p2m_type_t *t)
     return mfn;
 }
 
-struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
-                                        p2m_type_t *t)
+/*
+ * Get a reference on the page mapped at @gfn, if it is RAM. The caller must
+ * hold the p2m lock, for reading or for writing.
+ */
+static struct page_info *p2m_get_page_from_gfn_locked(
+    struct domain *d, struct p2m_domain *p2m, gfn_t gfn, p2m_type_t *t)
 {
-    struct p2m_domain *p2m = p2m_get_hostp2m(d);
     struct page_info *page;
     p2m_type_t p2mt;
     mfn_t mfn;
 
-    p2m_read_lock(p2m);
     mfn = p2m_get_entry(p2m, gfn, &p2mt, NULL, NULL, NULL);
 
     if ( t )
         *t = p2mt;
 
     if ( !p2m_is_any_ram(p2mt) || !mfn_valid(mfn) )
-    {
-        p2m_read_unlock(p2m);
         return NULL;
-    }
 
     page = mfn_to_page(mfn);
 
@@ -80,8 +80,6 @@ struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
     {
         const struct domain *fdom = page_get_owner_and_reference(page);
 
-        p2m_read_unlock(p2m);
-
         if ( fdom )
         {
             if ( fdom != d )
@@ -92,9 +90,20 @@ struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
         return NULL;
     }
 
+    return get_page(page, d) ? page : NULL;
+}
+
+struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
+                                        p2m_type_t *t)
+{
+    struct p2m_domain *p2m = p2m_get_hostp2m(d);
+    struct page_info *page;
+
+    p2m_read_lock(p2m);
+    page = p2m_get_page_from_gfn_locked(d, p2m, gfn, t);
     p2m_read_unlock(p2m);
 
-    return get_page(page, d) ? page : NULL;
+    return page;
 }
 
 int guest_physmap_mark_populate_on_demand(struct domain *d,
@@ -181,6 +190,116 @@ static inline int p2m_remove_mapping(struct domain *d,
     return rc;
 }
 
+#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
+/*
+ * A range flush also invalidates the GFNs between the removed pages. Use it
+ * when the removed pages fill at least a quarter of the GFNs of the range. A
+ * sparser batch invalidates the removed pages one by one, which never costs
+ * more than removing them with one hypercall each.
+ */
+#define P2M_BATCH_DENSITY_DIV 4UL
+
+/* Whether to invalidate the removed pages of a batch with one range. */
+static bool p2m_batch_use_range(gfn_t lowest, gfn_t highest, unsigned int nr)
+{
+    /* The flush of the whole VMID of Arm32 costs the same for any range. */
+    if ( IS_ENABLED(CONFIG_ARM_32) )
+        return true;
+
+    /* Without range operations a range costs a TLBI per page. */
+    if ( !cpus_have_const_cap(ARM64_HAS_TLBI_RANGE) )
+        return false;
+
+    return nr * P2M_BATCH_DENSITY_DIV >= gfn_x(highest) - gfn_x(lowest) + 1;
+}
+
+int guest_physmap_remove_page_batch(struct domain *d,
+                                    const xen_pfn_t *gpfns,
+                                    int *errs,
+                                    unsigned int count)
+{
+    struct p2m_domain *p2m = p2m_get_hostp2m(d);
+    struct page_info **pages;
+    gfn_t lowest = INVALID_GFN, highest = _gfn(0);
+    unsigned int i, nr = 0;
+
+    ASSERT(count <= XENMEM_RFPB_CHUNK);
+
+    /* Allocate first, so that a failure leaves the batch untouched. */
+    pages = xmalloc_array(struct page_info *, count);
+    if ( !pages )
+        return -ENOMEM;
+
+    p2m_write_lock(p2m);
+
+    /*
+     * p2m_write_unlock() flushes, so nothing should be pending. Flush
+     * anyway, as the flush below only covers the entries of this batch.
+     */
+    p2m_tlb_flush_sync(p2m);
+
+    /*
+     * Look the page up and remove its mapping without dropping the p2m lock,
+     * so that the mapping cannot change in between. The reference keeps the
+     * page from being freed until the TLBs have been invalidated.
+     * __p2m_set_entry() only sets p2m->need_flush for a removed entry.
+     */
+    for ( i = 0; i < count; i++ )
+    {
+        pages[i] = p2m_get_page_from_gfn_locked(d, p2m, _gfn(gpfns[i]), NULL);
+        if ( !pages[i] )
+        {
+            errs[i] = -ENOENT;
+            continue;
+        }
+
+        errs[i] = p2m_set_entry(p2m, _gfn(gpfns[i]), 1, INVALID_MFN,
+                                p2m_invalid, p2m_access_rwx);
+
+        /* The entry may have changed, even if its removal failed. */
+        lowest = gfn_min(lowest, _gfn(gpfns[i]));
+        highest = gfn_max(highest, _gfn(gpfns[i]));
+        nr++;
+    }
+
+    /*
+     * Invalidate the TLBs for the entries that may have changed, which are
+     * those that had a page. If the removed pages fill enough of the range
+     * from the lowest to the highest GFN, one call covers it, and the GFNs in
+     * between are invalidated too, which is harmless. The range helper
+     * selects the method: range TLBI, or a flush of the whole VMID on Arm32
+     * and for a range larger than TLBI_RANGE_MAX_PAGES (8 GiB). Otherwise
+     * invalidate the stage-2 entries of the removed pages one by one, and the
+     * stage-1 entries once.
+     */
+    if ( p2m->need_flush )
+    {
+        if ( p2m_batch_use_range(lowest, highest, nr) )
+        {
+            ASSERT(gfn_x(lowest) <= gfn_x(highest));
+
+            p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(lowest),
+                                           gfn_x(highest) - gfn_x(lowest) + 1);
+        }
+        else
+            p2m_force_tlb_flush_pages_sync(p2m, gpfns, pages, count);
+
+        p2m->need_flush = false;
+    }
+
+    p2m_write_unlock(p2m);
+
+    /* The TLBs are invalidated and the lock is dropped, the pages may go. */
+    for ( i = 0; i < count; i++ )
+        if ( pages[i] )
+            put_page(pages[i]);
+
+    xfree(pages);
+
+    return 0;
+}
+#endif /* CONFIG_HAS_PHYSMAP_REMOVE_BATCH */
+
 int map_regions_p2mt(struct domain *d,
                      gfn_t gfn,
                      unsigned long nr,
diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index a619f2cef1..e687b59e8f 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -152,6 +152,9 @@ config HAS_KEXEC
 config HAS_LLC_COLORING
 	bool
 
+config HAS_PHYSMAP_REMOVE_BATCH
+	bool
+
 config HAS_PIRQ
 	bool
 
diff --git a/xen/common/compat/memory.c b/xen/common/compat/memory.c
index 2ec3a3a1db..54adae70b7 100644
--- a/xen/common/compat/memory.c
+++ b/xen/common/compat/memory.c
@@ -246,6 +246,7 @@ int compat_memory_op(unsigned int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
         case XENMEM_maximum_reservation:
         case XENMEM_maximum_gpfn:
         case XENMEM_maximum_ram_page:
+        case XENMEM_remove_from_physmap_batch:
             nat.hnd = arg;
             break;
 
@@ -603,6 +604,7 @@ int compat_memory_op(unsigned int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
         case XENMEM_maximum_gpfn:
         case XENMEM_add_to_physmap:
         case XENMEM_remove_from_physmap:
+        case XENMEM_remove_from_physmap_batch:
         case XENMEM_access_op:
             break;
 
diff --git a/xen/common/memory.c b/xen/common/memory.c
index 4afa2271b7..bd6e0dfd3d 100644
--- a/xen/common/memory.c
+++ b/xen/common/memory.c
@@ -1147,6 +1147,60 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
     return 0;
 }
 
+/* noinline: the buffers must not enlarge the frame of do_memory_op(). */
+static int noinline xenmem_remove_from_physmap_batch(
+    struct domain *d, const struct xen_remove_from_physmap_batch *xrfpb,
+    unsigned int extent)
+{
+    /*
+     * Entries are staged in per hypercall buffers because the guest handles
+     * cannot be accessed with the p2m lock held: the target may be the caller.
+     */
+    xen_pfn_t gpfns[XENMEM_RFPB_CHUNK];
+    int errs[XENMEM_RFPB_CHUNK];
+    int rc;
+
+    if ( unlikely(xrfpb->nr_gpfns < extent) )
+        return -EILSEQ;
+
+    if ( unlikely(xrfpb->nr_gpfns == extent) )
+        return extent ? -EILSEQ : 0;
+
+    if ( !guest_handle_subrange_okay(xrfpb->gpfns, extent,
+                                     xrfpb->nr_gpfns - 1) ||
+         !guest_handle_subrange_okay(xrfpb->errs, extent,
+                                     xrfpb->nr_gpfns - 1) )
+        return -EFAULT;
+
+    while ( xrfpb->nr_gpfns > extent )
+    {
+        unsigned int n = min_t(unsigned int, xrfpb->nr_gpfns - extent,
+                               XENMEM_RFPB_CHUNK);
+
+        if ( __copy_from_guest_offset(gpfns, xrfpb->gpfns, extent, n) )
+            return -EFAULT;
+
+        /*
+         * The pages are looked up, their mappings removed and the TLBs
+         * invalidated with the p2m locked, see the helper.
+         */
+        rc = guest_physmap_remove_page_batch(d, gpfns, errs, n);
+        if ( rc )
+            return rc;
+
+        if ( __copy_to_guest_offset(xrfpb->errs, extent, errs, n) )
+            return -EFAULT;
+
+        extent += n;
+
+        /* Ask for a continuation if there is more work to do. */
+        if ( xrfpb->nr_gpfns > extent && hypercall_preempt_check() )
+            return extent;
+    }
+
+    return 0;
+}
+
 static int construct_memop_from_reservation(
                const struct xen_memory_reservation *r,
                struct memop_args *a)
@@ -1787,6 +1841,48 @@ long do_memory_op(unsigned long cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
         break;
     }
 
+    case XENMEM_remove_from_physmap_batch:
+    {
+        struct xen_remove_from_physmap_batch xrfpb;
+
+        if ( !IS_ENABLED(CONFIG_HAS_PHYSMAP_REMOVE_BATCH) )
+            return -EOPNOTSUPP;
+
+        BUILD_BUG_ON((typeof(xrfpb.nr_gpfns))-1 >
+                     (UINT_MAX >> MEMOP_EXTENT_SHIFT));
+
+        /* Check for malicious or buggy input. */
+        if ( start_extent != (typeof(xrfpb.nr_gpfns))start_extent )
+            return -EDOM;
+
+        if ( copy_from_guest(&xrfpb, arg, 1) )
+            return -EFAULT;
+
+        if ( xrfpb.pad )
+            return -EINVAL;
+
+        d = rcu_lock_domain_by_any_id(xrfpb.domid);
+        if ( !d )
+            return -ESRCH;
+
+        rc = paging_mode_translate(d)
+             ? xsm_remove_from_physmap(XSM_TARGET, curr_d, d)
+             : -EACCES;
+        if ( !rc )
+            rc = xenmem_remove_from_physmap_batch(d, &xrfpb, start_extent);
+        else
+            ASSERT(rc < 0);
+
+        rcu_unlock_domain(d);
+
+        if ( rc > 0 )
+            rc = hypercall_create_continuation(
+                    __HYPERVISOR_memory_op, "lh",
+                    op | (rc << MEMOP_EXTENT_SHIFT), arg);
+
+        return rc;
+    }
+
     case XENMEM_access_op:
         rc = mem_access_memop(cmd, guest_handle_cast(arg, xen_mem_access_op_t));
         break;
diff --git a/xen/include/public/memory.h b/xen/include/public/memory.h
index bd9fc37b52..fc1993bb0d 100644
--- a/xen/include/public/memory.h
+++ b/xen/include/public/memory.h
@@ -302,6 +302,50 @@ struct xen_remove_from_physmap {
 typedef struct xen_remove_from_physmap xen_remove_from_physmap_t;
 DEFINE_XEN_GUEST_HANDLE(xen_remove_from_physmap_t);
 
+/*
+ * A batched version of XENMEM_remove_from_physmap: remove several pages from
+ * the guest physical address space of a domain with a single hypercall.
+ * Each entry gets the result XENMEM_remove_from_physmap would have returned.
+ *
+ * The entries are processed in order, a chunk at a time. A chunk is processed
+ * with the p2m of the domain locked, so each entry removes the mapping that
+ * is present at its GPFN when the entry is processed. The interface carries
+ * GPFNs only, it does not check that a mapping is the one the caller saw
+ * earlier, and the chunks are not processed atomically with respect to other
+ * changes of the p2m.
+ *
+ * The return value is 0 if the list was processed, and then errs[] holds the
+ * per entry results, or a negative error. -EOPNOTSUPP is returned where the
+ * operation is not implemented, and callers can fall back to
+ * XENMEM_remove_from_physmap. A hypervisor that predates the operation
+ * returns -ENOSYS, so callers should handle both.
+ * Processing is not transactional: a negative return may follow completed
+ * removals, including a chunk whose result copy failed.
+ *
+ * arg == addr of xen_remove_from_physmap_batch_t.
+ */
+#define XENMEM_remove_from_physmap_batch 29
+struct xen_remove_from_physmap_batch {
+    /* IN */
+    /* Which domain to change the mapping for. */
+    domid_t domid;
+
+    /* Number of entries in gpfns[] and errs[]. */
+    uint16_t nr_gpfns;
+
+    /* Must be zero. */
+    uint32_t pad;
+
+    /* GPFNs of the current mappings of the pages. */
+    XEN_GUEST_HANDLE(xen_pfn_t) gpfns;
+
+    /* OUT */
+    /* Per entry error code, 0 on success. */
+    XEN_GUEST_HANDLE(int) errs;
+};
+typedef struct xen_remove_from_physmap_batch xen_remove_from_physmap_batch_t;
+DEFINE_XEN_GUEST_HANDLE(xen_remove_from_physmap_batch_t);
+
 /*** REMOVED ***/
 /*#define XENMEM_translate_gpfn_list  8*/
 
@@ -740,7 +784,7 @@ struct xen_vnuma_topology_info {
 typedef struct xen_vnuma_topology_info xen_vnuma_topology_info_t;
 DEFINE_XEN_GUEST_HANDLE(xen_vnuma_topology_info_t);
 
-/* Next available subop number is 29 */
+/* Next available subop number is 30 */
 
 #endif /* __XEN_PUBLIC_MEMORY_H__ */
 
diff --git a/xen/include/xen/p2m-common.h b/xen/include/xen/p2m-common.h
index 0eb0619912..13c45006d4 100644
--- a/xen/include/xen/p2m-common.h
+++ b/xen/include/xen/p2m-common.h
@@ -12,6 +12,25 @@ int __must_check
 guest_physmap_remove_page(struct domain *d, gfn_t gfn, mfn_t mfn,
                           unsigned int page_order);
 
+/* Maximum number of entries of one guest_physmap_remove_page_batch() call. */
+#define XENMEM_RFPB_CHUNK 128U
+
+/*
+ * Remove a batch of pages from a domain's p2m table.
+ *
+ * gpfns[] lists the frames, at most XENMEM_RFPB_CHUNK. For each of them,
+ * in order, the page that is mapped there is looked up and its mapping
+ * removed, with the p2m write lock held all along. errs[] receives a result
+ * per entry, -ENOENT if there is no page. The TLBs are invalidated before the
+ * lock is dropped, and the references taken on the pages are dropped after
+ * that, before this returns.
+ *
+ * Returns 0, or -ENOMEM with nothing removed and errs[] not set.
+ */
+int __must_check
+guest_physmap_remove_page_batch(struct domain *d, const xen_pfn_t *gpfns,
+                                int *errs, unsigned int count);
+
 /* Map MMIO regions in the p2m: start_gfn and nr describe the range in
  *  * the guest physical address space to map, starting from the machine
  *   * frame number mfn. */

