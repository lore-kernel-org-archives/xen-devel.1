Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9708D606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDfnuLRt
Received: from list by lists.xenproject.org with outflank-mailman.1532319.1714520 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRNQ-00037s-2p; Tue, 15 Dec 2026 12:11:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532319.1714520; Tue, 15 Dec 2026 12:11:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRNP-00037h-Vx; Tue, 15 Dec 2026 12:11:27 +0000
Received: by outflank-mailman (input) for mailman id 1532319;
 Tue, 15 Dec 2026 12:11:27 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xdRNO-00036E-To
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 12:11:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRNO-000ztw-AA
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 13:11:26 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b212e64-bab6-0a2a0a5309dd-0a2a4505b580-36
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:11:26 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b212e6e-4cb1-0a2a45050019-d155dd33c005-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:11:26 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso422987f8f.2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 04:11:26 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.64.209])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc6b55sm3244554f8f.37.2026.12.15.04.11.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 04:11:24 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797336686; x=1797941486; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LshkuQA7YJD9nNNOcPIWZ1dOL4sVNvFNhoKz+85YEFs=;
        b=pDfnuLRtjv4oQKsfsa/XikmmxiXbHI8mPsCpTibWeLyzeB8in+KUbf3CQ4Izc4nyPs
         FNULsmvXSO6/xMogoEW90kxAhzu2QQWYyaLOr3WZiNNcAHeNlnJQOHZQWVaexu9zwE20
         q1TGWKDVWWFayEcgQY3Al0fJq7Nh8ntq3swnPTPZ0r10paK1RQsHFu2Bdn134+wMg6EU
         KWf2K0aDqixFhN+h/eYr8Esfw6uCa9JeFNF1XX/OcAbid/Ax+ygT+WApk2UYX1EM+AqP
         vSYg/j862HlGy265d0zoKK4Y2vZesz9GFOBtIXPmjZbHyVdsL1Q1+zYhU4gzO+kLwr0f
         M+sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336686; x=1797941486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LshkuQA7YJD9nNNOcPIWZ1dOL4sVNvFNhoKz+85YEFs=;
        b=ocKd7npl44OGw+HXWlLiy/s9QgJwR9WLczJ9abVW/Z5cHT+Iw7pKrJImEXKtTuyhpD
         v0qKXyO5gwGNFWR9UiKx26ThASQf71uvt4sTtt+wZ0LbvVsH8chSMPYeYUDlDAkqPCn9
         EcHn1se36fZoNkfrgI2eKT2XkTT7azV64DGGnyvL9OqlTUbqRLxZfBdzZHsyxExe4zQF
         N3edkOHONAG8YHwe8Ii7C+fTvxkR4URWhe85NBRrBH9QvsZJp1wTtgamTnh5SbUQSPUH
         zOAml+5XT9MQqM/JIEaUJucQLCoSIm3qKWHJpAPt6UTXXVIBFvkRxppqkUm6Ay1NodVh
         JXlw==
X-Gm-Message-State: AB4q+uFs+8u9gv+IIypmJaj30rJ2StyzfQZRTTo35iP7f2QT56SMjUSU
	je8qtkJH9Sz/qIg5Yjd82TYzCRk6pfOVWaM1PQ6UAgPYJeBMlKFgBsxZ+PPZ3Q==
X-Gm-Gg: AZFdTZc9tkc1COjIxpcWo3O5lNylwYeAszK7PawmcWOzizSTDxQIaBZ98iAR+4ABrLR
	AEYgtQ/c1/HhJ1BSEmAvRkrKnFxLHjUxkjky6FmY9lsXh/InIB76UsBe8ybYlHTrrlJqjbtYn1X
	B7bU4bf/tYOMlWXDsrOWbkkvKhqf1xJehhDrDmFvR4cI7zrcCgynYRXQEUTcxdFvDZyUZupfhTX
	cQB1Q8iPU/WK2wjYPbuAD6ZNthovZixJWjKCKLPbKbCWVtukI/IUsowZYgU4Yg70lpBsexo6eFu
	GndEAEA9TY3rXh+YSmiS0VFq2C+n5NUqH1+E9YGI/3GoCnQB1JI/XV8cv7qrlGa98+9dkXzvwH5
	h+e5hIv6C+GnfOKeGsQwu2XsDMsd9eFt2ge9nZBUJZ7l5NNUnWuMFB6kLM+A+py+7KWxBQbPxFT
	6/00zhgB1YbjcxmV9JAggXxJjfgXufBmczggQVJzy1Pp6s0pjoT41FjMcSVY0NhuphtXYVSNUBN
	BmSCEDrhJSLHPA3kABYbYRzfCNRRYZT+Dvnl0z2IqPCLwR2pRIU6dPBezJfcluw/Y9MtL+TqWR/
	Tvi6g8o1yPokCc9l9KPHxKrSg8SH2Ui+Sl8ia34E6kcNYeIsjt2TI+r3zpof1snU6s/sz6QOc3t
	JgD2ZvgHLgUc4mED4pOW9FW2nfmGoNYZzDbq8rd8vxmTTAw==
X-Received: by 2002:a05:6000:178a:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4e9240c7e5bmr3814206f8f.32.1797336685288;
        Tue, 15 Dec 2026 04:11:25 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: haseeb.ashraf@siemens.com,
	sstabellini@kernel.org,
	julien@xen.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	jbeulich@suse.com,
	roger@xenproject.org,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	dpsmith@apertussolutions.com
Subject: [XEN][PATCH v7 1/2] xen/memory: add XENMEM_remove_from_physmap_batch
Date: Tue, 15 Dec 2026 17:11:12 +0500
Message-ID: <97423e5278c6418e7759ddf7f111808c12db5f8c.1797310505.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797310505.git.haseeb.ashraf@siemens.com>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1797336686-243112A1-B8AFFFE6/0/0
X-purgate-type: clean
X-purgate-size: 18191
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Removing guest pages one per hypercall costs a p2m lock round trip and a
TLB invalidation per page. This is expensive when Xen runs under another
hypervisor, where invalidations trap, and it prevents use of range TLBI.

Add XENMEM_remove_from_physmap_batch to remove several pages from a
domain with one hypercall. Each entry receives the result of
XENMEM_remove_from_physmap. As with XENMEM_add_to_physmap_batch, errors
are reported per entry in errs[] and the operation is not transactional,
so -EFAULT can follow removals that completed. Entries are staged in
chunks of up to 256, and the hypercall can be preempted between chunks.

On Arm, each chunk is looked up, referenced and unmapped under one p2m
write lock; a missing or duplicate GFN gives -ENOENT. The range from the
lowest to the highest removed GFN is then invalidated with one call of
the range helper. A chunk thus costs one stage-1 invalidation and, with
FEAT_TLBIRANGE, at most four range operations. Without that feature the
helper uses one IPA TLBI per page below 512 pages, and a full-VMID
flush beyond that and on Arm32. The page references are dropped after
the invalidation. p2m_get_page_from_gfn() gets a variant for callers
holding the p2m lock.

The interface includes a zero-required padding field. Architectures that
do not select HAS_PHYSMAP_REMOVE_BATCH return -EOPNOTSUPP; older
hypervisors return -ENOSYS. The XSM check matches single-page removal.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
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

 CHANGELOG.md                 |    4 +
 xen/arch/arm/Kconfig         |    1 
 xen/arch/arm/p2m.c           |   93 +++++++++++++++++++++++++++---
 xen/common/Kconfig           |    3 +
 xen/common/compat/memory.c   |    4 +
 xen/common/memory.c          |  130 ++++++++++++++++++++++++++++++++++++++++++
 xen/include/public/memory.h  |   46 +++++++++++++++
 xen/include/xen/p2m-common.h |   20 ++++++
 8 files changed, 290 insertions(+), 11 deletions(-)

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
index 9b744e5012..11da9d6a56 100644
--- a/xen/arch/arm/Kconfig
+++ b/xen/arch/arm/Kconfig
@@ -89,6 +89,7 @@ config MMU
 	bool "MMU"
 	select ARCH_PAGING_MEMPOOL
 	select HAS_LLC_COLORING if !NUMA && ARM_64
+	select HAS_PHYSMAP_REMOVE_BATCH
 	select HAS_PMAP
 	select HAS_VMAP
 	select HAS_PASSTHROUGH
diff --git a/xen/arch/arm/p2m.c b/xen/arch/arm/p2m.c
index a39351ede9..839c3bb529 100644
--- a/xen/arch/arm/p2m.c
+++ b/xen/arch/arm/p2m.c
@@ -50,25 +50,24 @@ mfn_t p2m_lookup(struct domain *d, gfn_t gfn, p2m_type_t *t)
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
 
@@ -80,8 +79,6 @@ struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
     {
         const struct domain *fdom = page_get_owner_and_reference(page);
 
-        p2m_read_unlock(p2m);
-
         if ( fdom )
         {
             if ( fdom != d )
@@ -92,9 +89,20 @@ struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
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
@@ -181,6 +189,71 @@ static inline int p2m_remove_mapping(struct domain *d,
     return rc;
 }
 
+#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
+void guest_physmap_remove_page_batch(struct domain *d,
+                                     const xen_pfn_t *gpfns,
+                                     struct page_info **pages,
+                                     int *errs,
+                                     unsigned int count)
+{
+    struct p2m_domain *p2m = p2m_get_hostp2m(d);
+    gfn_t lowest = INVALID_GFN, highest = _gfn(0);
+    unsigned int i;
+
+    p2m_write_lock(p2m);
+
+    /* A flush that is still pending covers more than this batch. */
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
+    }
+
+    /*
+     * Invalidate with one call the range from the lowest to the highest GFN
+     * that may have changed, which are those that had a page. The GFNs in
+     * between are invalidated too, which is harmless. The range helper
+     * selects the method: range TLBI with FEAT_TLBIRANGE, one IPA TLBI per
+     * page below TLBI_MAX_PAGE_OPS pages without it, and a full-VMID flush
+     * beyond these limits and on Arm32.
+     */
+    if ( p2m->need_flush )
+    {
+        ASSERT(gfn_x(lowest) <= gfn_x(highest));
+
+        p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(lowest),
+                                       gfn_x(highest) - gfn_x(lowest) + 1);
+        p2m->need_flush = false;
+    }
+
+    p2m_write_unlock(p2m);
+
+    /* The TLBs are invalidated and the lock is dropped, the pages may go. */
+    for ( i = 0; i < count; i++ )
+        if ( pages[i] )
+            put_page(pages[i]);
+}
+#endif /* CONFIG_HAS_PHYSMAP_REMOVE_BATCH */
+
 int map_regions_p2mt(struct domain *d,
                      gfn_t gfn,
                      unsigned long nr,
diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index 7707048032..4abc11edf5 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -161,6 +161,9 @@ config HAS_KEXEC
 config HAS_LLC_COLORING
 	bool
 
+config HAS_PHYSMAP_REMOVE_BATCH
+	bool
+
 config HAS_PIRQ
 	bool
 
diff --git a/xen/common/compat/memory.c b/xen/common/compat/memory.c
index aff7934549..1461c42df8 100644
--- a/xen/common/compat/memory.c
+++ b/xen/common/compat/memory.c
@@ -344,6 +344,10 @@ int compat_memory_op(unsigned int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
             break;
         }
 
+        case XENMEM_remove_from_physmap_batch:
+            /* Not available to 32-bit guests. */
+            return -EOPNOTSUPP;
+
         case XENMEM_access_op:
             if ( copy_from_guest(&cmp.mao, arg, 1) )
                 return -EFAULT;
diff --git a/xen/common/memory.c b/xen/common/memory.c
index 8f4561cd2d..671c791a3d 100644
--- a/xen/common/memory.c
+++ b/xen/common/memory.c
@@ -1160,6 +1160,92 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
     return 0;
 }
 
+#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
+/*
+ * Number of entries processed under one p2m write lock.
+ * Entries are staged in per hypercall buffers because the guest handles
+ * cannot be accessed with the p2m lock held: the target may be the caller.
+ * The buffers stay within PAGE_SIZE so that they come from the xmalloc pool:
+ * a vmalloc area is unmapped, and flushed from the TLBs, when it is freed.
+ */
+#define XENMEM_RFPB_CHUNK 256U
+
+static int xenmem_remove_from_physmap_batch(
+    struct domain *d, const struct xen_remove_from_physmap_batch *xrfpb,
+    unsigned int extent)
+{
+    struct page_info **pages = NULL;
+    xen_pfn_t *gpfns = NULL;
+    int *errs = NULL;
+    unsigned int chunk;
+    int rc = 0;
+
+    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*pages) > PAGE_SIZE);
+    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*gpfns) > PAGE_SIZE);
+    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*errs) > PAGE_SIZE);
+
+    if ( unlikely(xrfpb->size < extent) )
+        return -EILSEQ;
+
+    if ( unlikely(xrfpb->size == extent) )
+        return extent ? -EILSEQ : 0;
+
+    if ( !guest_handle_subrange_okay(xrfpb->gpfns, extent, xrfpb->size - 1) ||
+         !guest_handle_subrange_okay(xrfpb->errs, extent, xrfpb->size - 1) )
+        return -EFAULT;
+
+    chunk = min_t(unsigned int, xrfpb->size - extent, XENMEM_RFPB_CHUNK);
+
+    pages = xvmalloc_array(struct page_info *, chunk);
+    gpfns = xvmalloc_array(xen_pfn_t, chunk);
+    errs = xvmalloc_array(int, chunk);
+    if ( !pages || !gpfns || !errs )
+    {
+        rc = -ENOMEM;
+        goto out;
+    }
+
+    while ( xrfpb->size > extent )
+    {
+        unsigned int n = min_t(unsigned int, xrfpb->size - extent, chunk);
+
+        if ( __copy_from_guest_offset(gpfns, xrfpb->gpfns, extent, n) )
+        {
+            rc = -EFAULT;
+            goto out;
+        }
+
+        /*
+         * The pages are looked up, their mappings removed and the TLBs
+         * invalidated with the p2m locked, see the helper.
+         */
+        guest_physmap_remove_page_batch(d, gpfns, pages, errs, n);
+
+        if ( __copy_to_guest_offset(xrfpb->errs, extent, errs, n) )
+        {
+            rc = -EFAULT;
+            goto out;
+        }
+
+        extent += n;
+
+        /* Ask for a continuation if there is more work to do. */
+        if ( xrfpb->size > extent && hypercall_preempt_check() )
+        {
+            rc = extent;
+            goto out;
+        }
+    }
+
+ out:
+    xvfree(errs);
+    xvfree(gpfns);
+    xvfree(pages);
+
+    return rc;
+}
+#endif /* CONFIG_HAS_PHYSMAP_REMOVE_BATCH */
+
 static int construct_memop_from_reservation(
                const struct xen_memory_reservation *r,
                struct memop_args *a)
@@ -1800,6 +1886,50 @@ long do_memory_op(unsigned long cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
         break;
     }
 
+#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
+    case XENMEM_remove_from_physmap_batch:
+    {
+        struct xen_remove_from_physmap_batch xrfpb;
+
+        BUILD_BUG_ON((typeof(xrfpb.size))-1 >
+                     (UINT_MAX >> MEMOP_EXTENT_SHIFT));
+
+        /* Check for malicious or buggy input. */
+        if ( start_extent != (typeof(xrfpb.size))start_extent )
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
+#else
+    case XENMEM_remove_from_physmap_batch:
+        return -EOPNOTSUPP;
+#endif /* CONFIG_HAS_PHYSMAP_REMOVE_BATCH */
+
     case XENMEM_access_op:
         rc = mem_access_memop(cmd, guest_handle_cast(arg, xen_mem_access_op_t));
         break;
diff --git a/xen/include/public/memory.h b/xen/include/public/memory.h
index bd9fc37b52..37ccf08876 100644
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
+    /* Number of pages to unmap. */
+    uint16_t size;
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
index 0eb0619912..6fab762554 100644
--- a/xen/include/xen/p2m-common.h
+++ b/xen/include/xen/p2m-common.h
@@ -12,6 +12,26 @@ int __must_check
 guest_physmap_remove_page(struct domain *d, gfn_t gfn, mfn_t mfn,
                           unsigned int page_order);
 
+#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
+struct page_info;
+
+/*
+ * Remove a batch of pages from a domain's p2m table.
+ *
+ * gpfns[] lists the frames. For each of them, in order, the page that is
+ * mapped there is looked up and its mapping removed, with the p2m write lock
+ * held all along. errs[] receives a result per entry, -ENOENT if there is no
+ * page. The TLBs are invalidated before the lock is dropped. pages[] is
+ * scratch space for count entries, it holds the references taken on the pages
+ * until they are dropped, after the invalidation, before this returns.
+ */
+void guest_physmap_remove_page_batch(struct domain *d,
+                                     const xen_pfn_t *gpfns,
+                                     struct page_info **pages,
+                                     int *errs,
+                                     unsigned int count);
+#endif
+
 /* Map MMIO regions in the p2m: start_gfn and nr describe the range in
  *  * the guest physical address space to map, starting from the machine
  *   * frame number mfn. */
-- 
2.43.0


