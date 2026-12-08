Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AD2606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=d+xpD4YB
Received: from list by lists.xenproject.org with outflank-mailman.1517910.1706788 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaG-0000r8-P8; Tue, 08 Dec 2026 06:21:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517910.1706788; Tue, 08 Dec 2026 06:21:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaG-0000qR-Ld; Tue, 08 Dec 2026 06:21:52 +0000
Received: by outflank-mailman (input) for mailman id 1517910;
 Tue, 08 Dec 2026 03:45:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <songmuchun@bytedance.com>) id 1xam8V-0004h5-Ho
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:45:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xam8U-00Ai5x-Uw
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 04:45:02 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177d3a-2eae-0a2a0a5409dd-0a2a4509ed62-6
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:45:02 +0100
Received: from [209.85.216.51] (helo=mail-pj1-f51.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177d3d-be1a-0a2a45090019-d155d833d54e-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:45:02 +0100
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so2497660a91.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 19:45:02 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.44.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 19:45:00 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=bytedance.com header.i="@bytedance.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701501; x=1797306301; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6j9DQw6RX7VssYTCpxNrKAm1kDjii1Nh06q2Q1jO4mA=;
        b=d+xpD4YB+QI9lklFerTOYaYbk8FfUYdFy5l9aWV2wiiKyLAZkjOutSS3e1Mmi43eqo
         Y/qMmg2kSmwg9rGypL6B1gxlwOiQfy5COulR1APUHSFSI0aH4Xh/vkYIDXom9NjvqI0K
         fIn7DSm8KONaOMnWPKb0wz7LALlOWTyCxwMZbqm0xoUMGQzjufhg9cCLKn+4dhHgjTEQ
         oR1kK/El7T3hnanH4Z6xEVxdenbLasJvPFYlJqhn79pPvN3TZv4lWbVH31f3e+6Se9aa
         U1hgQEa0uE3OMyh6ubus0dL2j6gR4PNKq4Ec1NnFqKTuFue16uy14JFWQuSniwP4QGj6
         yygw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701501; x=1797306301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6j9DQw6RX7VssYTCpxNrKAm1kDjii1Nh06q2Q1jO4mA=;
        b=sEGEThfqK1t8Bi810Gx2pjaZYWsCnoCBi+HO3g5A2ISwIjGyYwzvVY4YtpPqoE2SmA
         t05S6c2xKA1OoF15++lnLMxRsLWWLZjdrfhCS4gZOkDKPVVbpBGZu74ZX8WabbayFXlR
         AWcastH92paZIPLHtzzwWUGHYDyL9mTvWsvrneWJRwTzcWDMehjxTOK4OE3vsN64MgHv
         TZoX/6jr2BG+1IfTfmItrsX+xMssrqKx3Fxs0tRy8AN6LBT7as8UiFk0E07HZGJS0oKF
         /c+/XROFc4WzgRC6M/xg1xceDV+ruQie4VKOKpEKHKV+FDq+cBE320uAxenbDK93EV81
         0mEg==
X-Forwarded-Encrypted: i=1; AL+hErGvo7HJ8Vw4EvEHivkzBlMIaixvWO02OAfX3+M6aI5gw+dlDfaXm6b+Sxjv3WFRkf/JL0Ya+nyTe/o=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFMA28NT3qlhdzV4lBKnvNzQiTWGW65VjHTO6f1l9TWq2G0en0Y
	OjbU+Rr0eFX2Q8IY8iivbDXUZvsOLVb25mvg6wO05dskuDDDLsNbjGFZzpwyv4hpBkI=
X-Gm-Gg: AZFdTZeJwKGYPEk4B0acQgPACBlBEtdZ0XLQMl+IgWg/Ai6iHik5rhqXl97Hk1mMt7L
	ZygLAmhC5APKSPLmuNc8lP0DRqI03BdivwLDTFkJWEArbHzKvhOXooVVGFpgsPQ0Iw8XBc7KQOS
	MszQg8UKkoY94bhtR7XDGCeXTZ3cAN8eVmjUDkUpV1cvxtkIUzJq+bRCe9+gIo8ZsxLIsgsivWb
	DrgqjpTXbrgP9gpFINXV00MuMp3pdjK5G25FO793AXMv+1LRxYONYfYEKmo8yTETlL9uPpsGcwB
	OGFY8vMZhOebbLE3PXixgjjNoa6t8Vmu0LYm7Tw1X6h4KjoMBWT1VDlvALbsRzb8eD2X78AZw1/
	PcjPW7Uf+5zxbO94nE0Mw2a9GCUzDbJ2usXn6DPAPQVUkflfjKfu7t5De1A0WMJvvP7+dhegB/k
	gtZytVnCaH33ES+fnKUQW8yfGN0uohpD6GwxzcjLMQTdkSaEo+c7FDNIJlA66SgLdRsmdZRYfUY
	lZF87mVe7Wef45UTj0vrTAKrvyGM3uUebnWs3OQFjHzZ7n6iG6J5ZHSet/8CM7QuPvVkFLNqfQe
	iWImUTeDLykeMun6KwMf/nABEAQV6yr68wFsaTt0BWco6cYc9iJ8
X-Received: by 2002:a17:90b:3eca:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b5e0653a1bmr12510220a91.11.1796701500654;
        Mon, 07 Dec 2026 19:45:00 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org
Subject: [PATCH v4 3/4] mm/vmemmap-optimization: track optimization state in shared vmemmap pages
Date: Tue,  8 Dec 2026 11:44:30 +0800
Message-ID: <20261208034431.2106799-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208034431.2106799-1-songmuchun@bytedance.com>
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796701502-FD86F034-C8B43D3C/0/0
X-purgate-type: clean
X-purgate-size: 6363
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Updating HPG_vmemmap_optimized in __hugetlb_vmemmap_optimize_folio()
is subtle and counterintuitive.  The flag cannot simply be set after
optimization succeeds.  When TLB flushing is deferred, accesses can
continue using the old head page after remapping.  The flag must
therefore be set before remapping so that it is copied to the
replacement head page, then cleared if optimization fails.  This
couples the flag update to vmemmap remapping and TLB behavior.

A separate state transfer is required in gather_bootmem_prealloc_node(),
which derives the optimization state from section metadata and copies it
into HPG_vmemmap_optimized before the section state is cleared.  This
extra action is needed only to keep the two representations synchronized.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v4:
- Add the deferred TLB flush note to vmemmap_restore_folio() kernel-doc
  (suggested by sashiko-bot)

v3:
- Replace PAGEFLAG() with page-only accessors to avoid exposing invalid
  folio accessors (suggested by sashiko-bot)
- Rename the folio query to folio_test_vmemmap_optimized()

v2:
- Move PG_vmemmap_optimized to PG_owner_priv_1, since PG_owner_2 aliases
  PG_anon_exclusive on THP tail pages (reported by sashiko-bot)
- Document that folio_vmemmap_optimized() returns true only after the
  TLB flush has completed (suggested by sashiko-bot)
---
 include/linux/page-flags.h           |  3 +++
 include/linux/vmemmap-optimization.h | 12 +++++++++++-
 mm/hugetlb_vmemmap.c                 | 12 ++++++++++--
 mm/sparse-vmemmap.c                  |  6 ++++++
 4 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 2b8582838a4e..0da1f1ec2e23 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -132,6 +132,9 @@ enum pageflags {
 	/* Some filesystems */
 	PG_checked = PG_owner_priv_1,
 
+	/* Set on the first struct page in a shared vmemmap backing page. */
+	PG_vmemmap_optimized = PG_owner_priv_1,
+
 	/*
 	 * Depending on the way an anonymous folio can be mapped into a page
 	 * table (e.g., single PMD/PUD/CONT of the head page vs. PTE-mapped
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index b77a3161419e..8f70c7d9e7d6 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -11,8 +11,8 @@
 
 #include <linux/align.h>
 #include <linux/log2.h>
+#include <linux/mm.h>
 #include <linux/mmdebug.h>
-#include <linux/mmzone.h>
 
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
@@ -106,4 +106,14 @@ static inline bool vmemmap_optimizable_pfn(unsigned long pfn, unsigned int order
 
 	return (pfn & (nr_pages - 1)) >= VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
 }
+
+static inline bool folio_test_vmemmap_optimized(const struct folio *folio)
+{
+	const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
+
+	if (!vmemmap_optimizable_order(folio_order(folio)))
+		return false;
+
+	return test_bit(PG_vmemmap_optimized, &page->flags.f);
+}
 #endif /* _LINUX_VMEMMAP_OPTIMIZATION_H */
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..7d43138dd569 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -209,6 +209,11 @@ static int alloc_vmemmap_page_list(struct list_head *head,
 	return -ENOMEM;
 }
 
+static inline void ClearPageVmemmapOptimized(struct page *page)
+{
+	clear_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
 static struct page *vmemmap_dup_page_from_list(const struct page *src,
 		struct list_head *vmemmap_pages)
 {
@@ -216,6 +221,7 @@ static struct page *vmemmap_dup_page_from_list(const struct page *src,
 
 	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
+	ClearPageVmemmapOptimized(page_address(dst));
 
 	/* Ensure updates to @dst page are visible before set_pte_at(). */
 	smp_wmb();
@@ -331,7 +337,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * true once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -382,7 +389,8 @@ static int vmemmap_optimize_folio(const struct folio *folio,
  * tail page back to distinct backing pages allocated for @folio, while
  * non-optimizable entries remain unchanged.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * false once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 {
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 51fa77982ca5..8d3455efbff9 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -189,6 +189,11 @@ static __ref struct page **vmemmap_tails(struct zone *zone)
 	return pages;
 }
 
+static inline void SetPageVmemmapOptimized(struct page *page)
+{
+	set_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
 struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
 {
 	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
@@ -215,6 +220,7 @@ struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zon
 		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
 		prep_compound_tail(page, NULL, order);
 	}
+	SetPageVmemmapOptimized((struct page *)addr);
 
 	page = virt_to_page(addr);
 	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
-- 
2.54.0


