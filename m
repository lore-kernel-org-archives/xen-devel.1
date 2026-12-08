Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15689606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WcwGiwCx
Received: from list by lists.xenproject.org with outflank-mailman.1517912.1706799 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaH-0000zu-9m; Tue, 08 Dec 2026 06:21:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517912.1706799; Tue, 08 Dec 2026 06:21:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaG-0000xi-Vk; Tue, 08 Dec 2026 06:21:52 +0000
Received: by outflank-mailman (input) for mailman id 1517912;
 Tue, 08 Dec 2026 03:45:08 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <songmuchun@bytedance.com>) id 1xam8a-0004hx-OI
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:45:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xam8Z-00HYqi-Tx
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 04:45:07 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177cbe-8faa-0a2a0a5109dd-0a2a450ae3d4-46
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:45:07 +0100
Received: from [209.85.216.45] (helo=mail-pj1-f45.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177d42-f2d2-0a2a450a0019-d155d82db426-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:45:07 +0100
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b58cdb9088so1800615a91.0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 19:45:07 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.45.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 19:45:05 -0800 (PST)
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
        d=bytedance.com; s=google; t=1796701506; x=1797306306; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXxk2zkE2zLXmMKbnPVaS0aFweXhsoiNVNgmQiFh280=;
        b=WcwGiwCxJyoJ1KpLmQgKnGRzrn8DeLKAI0xDKNB1GTXJwtUHeAJKnujzjQQZnVYQ0D
         lRj5H8CPdEtUTzVJMKqw3JkyyI2HNX9wHhiE80I17oXQSxdVPTnIuo+IIaFynfAU6DL0
         RA4YBMofY0tsajJarQqH2yv7+dg5ieYbuhAVe9OGBVOkKxK1NE6fWspbiVF10eNVm9ST
         dB6jgDx5nMZTad+1QrG3zkC0MfGPeGQa2uAtUUoWRqgi6C196AsjdVa9sQ8vr7yDLB+u
         fyCVid1j7ku2BqzwfsQw30XqYO4p9yL/lxEV4t0EBeEWG/y+RwUYXa7HkIV1NKXUNrhX
         Eg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701506; x=1797306306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXxk2zkE2zLXmMKbnPVaS0aFweXhsoiNVNgmQiFh280=;
        b=A3tXg50sSh3iOoPsI3JMClGT10arEmwMpWk0fawPpTviQwpr/uXXJX6SNgcX71JjmS
         7beIKuPTjdyAfdQWOgCwFV0FUqQ/2ncKkEu9OBiNpHAiHWp4tE/TqKNVpHTXbApw5aI9
         v1aFVibi5DhGlA8GuwX01nGzf//5wQYHs5d48HWzvPSOwID3uaLIJqudqHqKSaBXXmkq
         Q+dZOk6ZgEDaLuq0cs3epsL/+4Ctupvej0/cDSGhPfGPFrWSmo8l1rjehDoFIDjQSMuG
         80hu0gH6i31PfGLZlvC7N3HtkW60kkhoDbGUf6iIIrq/jpm+xQE9dtBHwoeIYb6b9kRc
         NfLA==
X-Forwarded-Encrypted: i=1; AL+hErHLkm4kdXQ5H30RFBEWaqXAUDRlfYzccbKNUVjKEfbRQdJVWJVoHh9hBPjBy719SlqVQIp8tRMWxtw=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGWGHw2fwhP/7JJXdy5Tu4dStKIayunEpCs6DhBslchJsDjjRmH
	RD84KnVngn/bSjEA6ThuGNHFLFETimZDnUqg92zJPSgDef+S2hAed1MerYRNGDX6Z6g=
X-Gm-Gg: AZFdTZf/rr6UjFt9A1sbX54jmisQPb1QmqOSCQ8v5igJe7BGDxvCETvdrB1KnMHxkFE
	ZotlBxvaXJwWNUElTNHJSakUGEMMgEmXf/1No9LWbo+h3xCrRbYLpIioP4Jhr4dVxhjGfgNXg+f
	zb95o+CsqCUMk0cJ9coMjVrb07hjOklPtEATid1qv3Ea1zyQbkMuYKiIrRRhclBzCdfLAGXb5/H
	nVYeEkvUSTInUHbBrGKjFC55Exp3KveLB7bWSGF8vVIhzi30VYHMtZ7IdvxTb/wsRuQ66RWKDAg
	GZ9W8USwTG/hHBzM2AezBPcoFEDzCqhami7KQEgy8IkG+5q/GShW99H8KCfDZQ7mOzPcJ2IOZ+j
	3ybndg9sj8zTBFWZIVZDswK76qGN0BJ1f6dvt7EnkniOvnz7wan9miHcv4ZdhBcph6oxHiubTmW
	86WGgsb0XodrY7P/SvzWwCr0wleJZjq4gUMZ27MWx57U+dag9ymjzHOfOkyhl53nHTVB08Od+lo
	NHepKcu3ei4CgZnl3NXrrIy5ofPH27CBtGBQsmfdeTi0kauJkL+mMpRaulNxnv7FBZ20jp0xSfz
	2YoWibYDw+d3btCGib3a+FJY+mSE7jK9VRV+1TwA+KMb9Hxh2zY=
X-Received: by 2002:a17:90b:4acc:b0:3b0:e2a9:3466 with SMTP id 98e67ed59e1d1-3b5e0600a85mr11118964a91.16.1796701505693;
        Mon, 07 Dec 2026 19:45:05 -0800 (PST)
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
Subject: [PATCH v4 4/4] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
Date: Tue,  8 Dec 2026 11:44:31 +0800
Message-ID: <20261208034431.2106799-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208034431.2106799-1-songmuchun@bytedance.com>
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1796701507-502F0CFC-D98F4218/0/0
X-purgate-type: clean
X-purgate-size: 8280
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HPG_vmemmap_optimized duplicates the state recorded in the shared vmemmap
backing page and must be updated on every mapping transition.  Derive the
state with folio_test_vmemmap_optimized() instead and remove the flag and
its explicit updates to simplify the code.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v3:
- Use folio_test_vmemmap_optimized() after renaming the generic query
---
 include/linux/hugetlb.h |  3 ---
 mm/hugetlb.c            | 15 ++++++--------
 mm/hugetlb_vmemmap.c    | 43 +++++++----------------------------------
 mm/memory-failure.c     |  4 ++--
 4 files changed, 15 insertions(+), 50 deletions(-)

diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 14af4396de7e..98338392789f 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -612,7 +612,6 @@ hugetlb_get_unmapped_area(struct file *file, unsigned long addr,
  *	modifications require hugetlb_lock.
  * HPG_freed - Set when page is on the free lists.
  *	Synchronization: hugetlb_lock held for examination and modification.
- * HPG_vmemmap_optimized - Set when the vmemmap pages of the page are freed.
  * HPG_raw_hwp_unreliable - Set when the hugetlb page has a hwpoison sub-page
  *     that is not tracked by raw_hwp_page list.
  */
@@ -621,7 +620,6 @@ enum hugetlb_page_flags {
 	HPG_migratable,
 	HPG_temporary,
 	HPG_freed,
-	HPG_vmemmap_optimized,
 	HPG_raw_hwp_unreliable,
 	HPG_cma,
 	__NR_HPAGEFLAGS,
@@ -681,7 +679,6 @@ HPAGEFLAG(RestoreReserve, restore_reserve)
 HPAGEFLAG(Migratable, migratable)
 HPAGEFLAG(Temporary, temporary)
 HPAGEFLAG(Freed, freed)
-HPAGEFLAG(VmemmapOptimized, vmemmap_optimized)
 HPAGEFLAG(RawHwpUnreliable, raw_hwp_unreliable)
 HPAGEFLAG(Cma, cma)
 
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..e5c1f2a7e586 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1510,7 +1510,7 @@ void remove_hugetlb_folio(struct hstate *h, struct folio *folio,
 	 * pages.  Otherwise, someone (memory error handling) may try to write
 	 * to tail struct pages.
 	 */
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
+	if (!folio_test_vmemmap_optimized(folio))
 		__folio_clear_hugetlb(folio);
 
 	h->nr_huge_pages--;
@@ -1522,14 +1522,13 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 {
 	int nid = folio_nid(folio);
 
-	VM_BUG_ON_FOLIO(!folio_test_hugetlb_vmemmap_optimized(folio), folio);
+	VM_BUG_ON_FOLIO(!folio_test_vmemmap_optimized(folio), folio);
 
 	lockdep_assert_held(&hugetlb_lock);
 
 	/* Callers must clear transient flags before returning to the pool. */
 	VM_WARN_ON_ONCE_FOLIO((unsigned long)folio->private &
-			      ~(BIT(HPG_vmemmap_optimized) |
-				BIT(HPG_raw_hwp_unreliable) |
+			      ~(BIT(HPG_raw_hwp_unreliable) |
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
@@ -1550,7 +1549,7 @@ void add_hugetlb_folio(struct hstate *h, struct folio *folio,
 static void __update_and_free_hugetlb_folio(struct hstate *h,
 						struct folio *folio)
 {
-	bool clear_flag = folio_test_hugetlb_vmemmap_optimized(folio);
+	bool clear_flag = folio_test_vmemmap_optimized(folio);
 
 	if (hstate_is_gigantic_no_runtime(h)) {
 		/* Callers must filter gigantic_no_runtime upstream. */
@@ -1658,7 +1657,7 @@ static inline void flush_free_hpage_work(struct hstate *h)
 static void update_and_free_hugetlb_folio(struct hstate *h, struct folio *folio,
 				 bool atomic)
 {
-	if (!folio_test_hugetlb_vmemmap_optimized(folio) || !atomic) {
+	if (!folio_test_vmemmap_optimized(folio) || !atomic) {
 		__update_and_free_hugetlb_folio(h, folio);
 		return;
 	}
@@ -3481,8 +3480,6 @@ static void __init gather_bootmem_prealloc_node(unsigned long nid)
 		memmap_init_compound_page(page, pfn, zone, huge_page_order(h));
 		init_new_hugetlb_folio(folio);
 
-		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-			folio_set_hugetlb_vmemmap_optimized(folio);
 		section_set_compound_order_range(pfn, nr_pages, 0);
 
 		list_add(&folio->lru, &folio_list);
@@ -4115,7 +4112,7 @@ static long demote_free_hugetlb_folios(struct hstate *src, struct hstate *dst,
 		int i;
 		bool cma;
 
-		if (folio_test_hugetlb_vmemmap_optimized(folio))
+		if (folio_test_vmemmap_optimized(folio))
 			continue;
 
 		cma = folio_test_hugetlb_cma(folio);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 7d43138dd569..b3d0a5c0127a 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -399,6 +399,9 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	if (!folio_test_vmemmap_optimized(folio))
+		return 0;
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
@@ -418,18 +421,8 @@ early_param("hugetlb_free_vmemmap", hugetlb_vmemmap_optimize_param);
 
 static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long flags)
 {
-	int ret;
-
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
-		return 0;
-
-	ret = vmemmap_restore_folio(folio, flags);
-	if (!ret)
-		folio_clear_hugetlb_vmemmap_optimized(folio);
-
-	return ret;
+	return vmemmap_restore_folio(folio, flags);
 }
 
 /**
@@ -467,7 +460,7 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
-		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
+		if (folio_test_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
 			if (ret)
 				break;
@@ -489,37 +482,15 @@ static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
 					    struct list_head *vmemmap_pages,
 					    unsigned long flags)
 {
-	int ret;
-
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-
-	/*
-	 * Very Subtle
-	 * If VMEMMAP_DEFER_TLB_FLUSH is set, TLB flushing is not performed
-	 * immediately after remapping.  As a result, subsequent accesses
-	 * and modifications to struct pages associated with the hugetlb
-	 * page could be to the OLD struct pages.  Set the vmemmap optimized
-	 * flag here so that it is copied to the new head page.  This keeps
-	 * the old and new struct pages in sync.
-	 * If there is an error during optimization, we will immediately FLUSH
-	 * the TLB and clear the flag below.
-	 */
-	folio_set_hugetlb_vmemmap_optimized(folio);
-	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
-	if (ret)
-		folio_clear_hugetlb_vmemmap_optimized(folio);
-
-	return ret;
+	return vmemmap_optimize_folio(folio, vmemmap_pages, flags);
 }
 
 /**
  * hugetlb_vmemmap_optimize_folio - optimize @folio's vmemmap pages.
  * @folio:     the folio whose vmemmap pages will be optimized.
  *
- * This function only tries to optimize @folio's vmemmap pages and does not
- * guarantee that the optimization will succeed after it returns. The caller
- * can use folio_test_hugetlb_vmemmap_optimized(@folio) to detect if @folio's
- * vmemmap pages have been optimized.
+ * On success, folio_test_vmemmap_optimized(@folio) returns true.
  */
 void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 {
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index a45e0cfcb9e9..355fbcf97e33 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2028,7 +2028,7 @@ static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 	 * hugetlb_vmemmap_optimized hugepages can't be freed because struct
 	 * pages for tail pages are required but they don't exist.
 	 */
-	if (move_flag && folio_test_hugetlb_vmemmap_optimized(folio))
+	if (move_flag && folio_test_vmemmap_optimized(folio))
 		return 0;
 
 	/*
@@ -2045,7 +2045,7 @@ void folio_clear_hugetlb_hwpoison(struct folio *folio)
 {
 	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
 		return;
-	if (folio_test_hugetlb_vmemmap_optimized(folio))
+	if (folio_test_vmemmap_optimized(folio))
 		return;
 	folio_clear_hwpoison(folio);
 	folio_free_raw_hwp(folio, true);
-- 
2.54.0


