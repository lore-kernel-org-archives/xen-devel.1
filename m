Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F90606A32F
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiB0W/nC
Received: from list by lists.xenproject.org with outflank-mailman.1540722.1718186 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xedQT-0008UI-Lc; Fri, 18 Dec 2026 19:15:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540722.1718186; Fri, 18 Dec 2026 19:15:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xedQT-0008UB-Hv; Fri, 18 Dec 2026 19:15:33 +0000
Received: by outflank-mailman (input) for mailman id 1540722;
 Fri, 18 Dec 2026 19:15:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xedQR-0008JD-KS
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 19:15:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xedQR-005OGR-11
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 20:15:31 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b258623-8faa-0a2a0a5109dd-0a2a450ca640-44
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 20:15:31 +0100
Received: from [209.85.221.49] (helo=mail-wr1-f49.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b258652-f479-0a2a450c0019-d155dd31c13d-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 20:15:30 +0100
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so1513433f8f.3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:15:30 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c673sm20233319f8f.26.2026.12.18.11.15.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:15:29 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621330; x=1798226130; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IGW5SbCu+oII7u1jmZwV1jmOh1WtSLZD1pgbmFEMb3I=;
        b=AiB0W/nCCocDcD6R7dnUiJeQhxv2sdzTw+YUJlHGxGy5sEVIxoD6X9OvHEbsmJM+kb
         BD+ZNp6QRpvAuBQiOm3vfXiI+RLGtRPJvhkTT4vbLtEC3sjOJzH5nV/1zH2OIcINu1AC
         MBHeXPr+faFrGxQo89KURv17sLci5absXO3liyF2lLy0/vnfJbKeOHwV8pkhs3bRAO+m
         WenqYrgclKWwaUvlbpY27ozjZiTQkP5Au0fpcTjwqBdVvkWEoZNhwOMUcYufjLg74c5N
         /1lzZ4Rcj1vDsT/PId5v/MIv5kMQL64AZZT2RAbtnMxqgTyhtwCb4IhHKOhvAdu9++Y6
         y3+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621330; x=1798226130;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IGW5SbCu+oII7u1jmZwV1jmOh1WtSLZD1pgbmFEMb3I=;
        b=HlVCaIL2oCIAjhtxfPRhTTi3lAVh5hh9W/u33F6AKT8t31T+/xvrsCldi1uLlyWeGs
         /6FHqoCwmtSKWHWfdAdgY/C2o+zFmz1QtoxuucAQJfQ//5YjHt/xCJaGTqkzY2dtftKf
         Xs9VUCkHM+1jc65E+ela3yI0+6LpHcfKHL/CzU68yu5+t4NkV+suOYt01Akk/ZNYQ+Ll
         StTM2s2H5yMDqpVRekb65iF36kSBt3RrfEt+5LSxIty2k4F9NLzngjCHgmy5zp8qFEyf
         uWrZ3M+0858d+IFIJYd2hMMsSibVbWiwaSOeBWZGwLltLJIXWdFgXETkB1ZUSTBBzC35
         t9yw==
X-Gm-Message-State: AB4q+uEj4VSawzZpI9Zy+HgE5nU7qnssKovCXl63n4ze8Od0YbuBoyFO
	XsRN4cW1PXIUmlQ7CiX/ASsD5y3PmJ0Q+LR/3//ZQl/0kVzgb8nwpvz5ZzUwtA==
X-Gm-Gg: AZFdTZflFhjJg0NS3DZ3eJep+CgcmHLHSp8VyFOROjc85sg8i8al7ZjTG395fWZbbXT
	2DUdqWUXWbnPwbdmr+rXL55r2Vf9Ef9wPSBQwbV6yO+ihQROWOyF0wyiIm9VjvZNASaSMSKHoUP
	SAmfJa+l3VgaP8Hk8RBRgDB/+nmHgizgT67NQ//zEUGLeWQvUEmREHYJsnwW0cLVHeGKyMX/wb6
	1n8BScHFEU6fcl99zC3ApxLW4ETD8K0ythlWhJeQshKpD2jh34J01gkZXPZm6WFVdOkWKYWzoiY
	k79i025aoGQPwSVqptvO5+McN2Xix7U5k/PNUJzspsDstpFUzk7OLiHp+u1TauloTThvdCp+UsI
	NUjsaXGuXAArb79Ax3YryS0Xl4TD/C5gcvvkFlDHDUyqodtVfX7tSPLFLCLCvJF2qSyNcgCa+BI
	5HhUC0PRHZm94nCeYRYELqUYmEiZjj2zcclcANyR/H+uwtKBLpuGtf9oFDg+HyVW/a1bv8y5fdv
	CjQx7XXAsU9qIX0HnxG0ve2Y9BsEfRn8FgNVTAn94+NZ4DJ36a1Au+kQ7y3rE1aNhzyLSVx8w7i
	MsY+Zxrcz78JPpKcdSl3g3+IY+ZdHSdFrFr9J/dQBMWH1HPPBetUtUzMHcXEqEl4tEylOD8CDQ=
	=
X-Received: by 2002:a05:6000:260f:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4ed71b4aa2bmr6683526f8f.46.1797621330255;
        Fri, 18 Dec 2026 11:15:30 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
Subject: [PATCH v2 2/2] xen/arm: p2m: split level 1 foreign superpages for preemption
Date: Fri, 18 Dec 2026 20:15:19 +0100
Message-ID: <20261218191519.40322-3-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218191519.40322-1-gabi.qs.mail@gmail.com>
References: <20261218191519.40322-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1797621330-5270FA5B-DFF5C2EF/0/0
X-purgate-type: clean
X-purgate-size: 6685
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Static shared memory can create 1GB foreign mappings, as
p2m_set_entry() picks the mapping size based only on alignment.
p2m_put_page() doesn't have a put for level 1, so the references of
such a mapping are never dropped, the pages are never freed and
destroying the owner never completes.

Putting the references of a 1GB block at once would take too long
without being able to preempt, since relinquish_p2m_mapping() can only
be preempted between entries. By changing the order to 2MB,
__p2m_set_entry() can split the superpage and therefore put 2MB
blocks, allowing the preemption check in relinquish_p2m_mapping() to
work properly. For that, the check also needs ">=" instead of ">".

The split needs a page from the P2M pool, which may be exhausted when
the domain is destroyed. Reserve that page when the 1GB foreign mapping
is created, and give it back to the pool right before the split.

Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/include/asm/domain.h |  2 ++
 xen/arch/arm/mmu/p2m.c            | 60 ++++++++++++++++++++++++++-----
 2 files changed, 54 insertions(+), 8 deletions(-)

diff --git a/xen/arch/arm/include/asm/domain.h b/xen/arch/arm/include/asm/domain.h
index c3d2c49..77573cc 100644
--- a/xen/arch/arm/include/asm/domain.h
+++ b/xen/arch/arm/include/asm/domain.h
@@ -28,6 +28,8 @@ struct vtimer {
 
 struct paging_domain {
     spinlock_t lock;
+    /* One page per 1GB foreign mapping, to split it at teardown */
+    struct page_list_head p2m_split_reserve;
     /* Free P2M pages from the pre-allocated P2M pool */
     struct page_list_head p2m_freelist;
     /* Number of pages from the pre-allocated P2M pool */
diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
index bc6d196..d85e088 100644
--- a/xen/arch/arm/mmu/p2m.c
+++ b/xen/arch/arm/mmu/p2m.c
@@ -142,6 +142,7 @@ int arch_set_paging_mempool_size(struct domain *d, uint64_t size)
 
 int p2m_teardown_allocation(struct domain *d)
 {
+    struct page_info *pg;
     int ret = 0;
 
     /* No dedicated pool - nothing to tear down */
@@ -149,6 +150,9 @@ int p2m_teardown_allocation(struct domain *d)
         return 0;
 
     spin_lock(&d->arch.paging.lock);
+    while ( (pg = page_list_remove_head(&d->arch.paging.p2m_split_reserve)) )
+        page_list_add_tail(pg, &d->arch.paging.p2m_freelist);
+
     if ( d->arch.paging.p2m_total_pages != 0 )
     {
         ret = p2m_set_allocation(d, 0, /* can_preempt */ true);
@@ -797,13 +801,6 @@ static void p2m_put_page(const lpae_t pte, unsigned int level)
 
     ASSERT(p2m_is_valid(pte));
 
-    /*
-     * TODO: Currently we don't handle level 1 super-page, Xen is not
-     * preemptible and therefore some work is needed to handle such
-     * superpages, for which at some point Xen might end up freeing memory
-     * and therefore for such a big mapping it could end up in a very long
-     * operation.
-     */
     if ( level == 2 )
         return p2m_put_l2_superpage(mfn, pte.p2m.type);
     else if ( level == 3 )
@@ -1094,6 +1091,27 @@ static int __p2m_set_entry(struct p2m_domain *p2m,
     if ( rc )
         goto out;
 
+    /*
+     * Teardown splits a 1GB foreign mapping to put its references with
+     * preemption. Reserve the page for that split now, as the P2M pool
+     * may be empty by then.
+     */
+    if ( !removing_mapping && p2m_is_foreign(t) &&
+         level == 1 && !p2m_is_foreign(orig_pte.p2m.type) )
+    {
+        struct page_info *page = p2m_alloc_page(p2m->domain);
+
+        if ( page == NULL )
+        {
+            rc = -ENOMEM;
+            goto out;
+        }
+
+        spin_lock(&p2m->domain->arch.paging.lock);
+        page_list_add(page, &p2m->domain->arch.paging.p2m_split_reserve);
+        spin_unlock(&p2m->domain->arch.paging.lock);
+    }
+
     /*
      * Always remove the entry in order to follow the break-before-make
      * sequence when updating the translation table (D4.7.1 in ARM DDI
@@ -1523,6 +1541,7 @@ int p2m_init(struct domain *d)
     rwlock_init(&p2m->lock);
     spin_lock_init(&d->arch.paging.lock);
     INIT_PAGE_LIST_HEAD(&p2m->pages);
+    INIT_PAGE_LIST_HEAD(&d->arch.paging.p2m_split_reserve);
     INIT_PAGE_LIST_HEAD(&d->arch.paging.p2m_freelist);
 
     p2m->vmid = INVALID_VMID;
@@ -1583,6 +1602,7 @@ int relinquish_p2m_mapping(struct domain *d)
     int rc = 0;
     unsigned int order;
     gfn_t start, end;
+    struct page_info *pg;
 
     BUG_ON(!d->is_dying);
     /* No mappings can be added in the P2M after the P2M lock is released. */
@@ -1595,6 +1615,13 @@ int relinquish_p2m_mapping(struct domain *d)
           start = gfn_next_boundary(start, order) )
     {
         mfn_t mfn = p2m_get_entry(p2m, start, &t, NULL, &order, NULL);
+        bool split = false;
+
+        if ( p2m_is_foreign(t) && order == XEN_PT_LEVEL_ORDER(1) )
+        {
+            order = XEN_PT_LEVEL_ORDER(2);
+            split = true;
+        }
 
         count++;
         /*
@@ -1602,7 +1629,7 @@ int relinquish_p2m_mapping(struct domain *d)
          * foreign mapping.
          */
         if ( (!(count % 512) ||
-              (p2m_is_foreign(t) && (order > XEN_PT_LEVEL_ORDER(2)))) &&
+              (p2m_is_foreign(t) && (order >= XEN_PT_LEVEL_ORDER(2)))) &&
              hypercall_preempt_check() )
         {
             rc = -ERESTART;
@@ -1615,12 +1642,29 @@ int relinquish_p2m_mapping(struct domain *d)
          */
         if ( !mfn_eq(mfn, INVALID_MFN) )
         {
+            if ( split )
+            {
+                spin_lock(&d->arch.paging.lock);
+                pg = page_list_remove_head(&d->arch.paging.p2m_split_reserve);
+                if ( pg == NULL )
+                {
+                    ASSERT_UNREACHABLE();
+                    spin_unlock(&d->arch.paging.lock);
+                    rc = -ENOMEM;
+                    break;
+                }
+
+                page_list_add(pg, &d->arch.paging.p2m_freelist);
+                spin_unlock(&d->arch.paging.lock);
+            }
+
             /*
              * For valid mapping, the start will always be aligned as
              * entry will be removed whilst relinquishing.
              */
             rc = __p2m_set_entry(p2m, start, order, INVALID_MFN,
                                  p2m_invalid, p2m_access_rwx);
+
             if ( unlikely(rc) )
             {
                 printk(XENLOG_G_ERR "Unable to remove mapping gfn=%#"PRI_gfn" order=%u from the p2m of domain %d\n", gfn_x(start), order, d->domain_id);
-- 
2.56.1


