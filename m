Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E91C606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 14:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYkZ8Xqi
Received: from list by lists.xenproject.org with outflank-mailman.1542042.1718664 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xevGA-0001Nx-NR; Sat, 19 Dec 2026 14:18:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542042.1718664; Sat, 19 Dec 2026 14:18:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xevGA-0001Nq-I2; Sat, 19 Dec 2026 14:18:06 +0000
Received: by outflank-mailman (input) for mailman id 1542042;
 Sat, 19 Dec 2026 14:18:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xevG8-0001AL-Tq
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 14:18:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xevG8-007R2s-At
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 15:18:04 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b269211-2eae-0a2a0a5409dd-0a2a4506a32e-12
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:18:04 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b26921c-195a-0a2a45060019-d155dd2db1a1-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:18:04 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so1080782f8f.3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 06:18:04 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e0354sm4073928f8f.41.2026.12.19.06.18.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:18:03 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797689884; x=1798294684; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=udIiRcApkayLEDePER6z6r/BcOiyoLHVgdFeMlXckzQ=;
        b=MYkZ8Xqi+7ltjBDnGeqn5QZHIsFDOxt0gW8dcCZTCStAW8Z0I6b98AiZvrpNrdWoNa
         XD+DLDddFCtrE4xtZMHjwdWVEOST2y15iTXuasEHiMLhekQD33CytA9fwhcDDY5yccm5
         xpJy2Brl4CyYZVv4+OSlUszZaOOKKpv/p0fexgFBAM66EanzLSJ6CaTZOGLXfzDOJByx
         mDDZebekpMT/IZ9pZh/2+1QXEbdmAEZ1n8kZ/TXqiC9OMf+5/ltBN0dpM7vjlX8tBCdB
         aC1TPDDAb/7UcCIqBvi3ua1JKAEAP19vgL1l44RV4qptUKMBAM/kAc1vXDsYSuI9Fs9g
         JBig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689884; x=1798294684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udIiRcApkayLEDePER6z6r/BcOiyoLHVgdFeMlXckzQ=;
        b=FqHL1F63rkba66i4qMYzlAjfD/lmEwr02MQxtR6EA72SNzIXlK6UUHPkHtpyHpghuk
         oqz66/f7UsgcAkEzATIpOhfPJzIEpPcbJvcXIH305nm4wmelf8cRMZCehMF9MFgYDM0m
         nSQxbpSTCq+BGd+wEazgQmOoM0ofq7+VxoLlSxRPLCKENX0vSWzlw9qFLIUgAJZYKb2P
         G7GeuMXaYHqAaqi9sDxH7wSWrxYtTHQVD42ppZgH2hr7LlqnzVCAamYgZM3893WUZStX
         k7QCLhx6o3T85GozOd5uhSVNPG2krieILTCY4zzhwKTv+h2RhK2lOQOfJ6uY1Dy8N3Wi
         7cYg==
X-Gm-Message-State: AB4q+uG5r4aoe0yzSNXPu6c1+eLpw0EQHlTneZYifzSJlH4SteVOndKo
	EuAUbX12yvdQwTlzPC5FUCwVXVcSnvLDREIIGJy6IPDSIrocb/kFaG8iJvrDDw==
X-Gm-Gg: AZFdTZcYnBviJ3hj0LOzYs5Pr1D9oFkYcZZD3wramSvgLi2lPILC9zESWXNzVd30qpg
	xo/JkeszwQxXPzv2LpOFlMyv7G49JNEoAtfW2gaSKM7VU0KUlUwNQW6HLRS0fOqOiJU/iSO3ZGK
	p8PKIanGaFtvzI4sSrI5SVhI6pn1VzNPd+e8uG7GmJ9FbRCHlj/e+6k9tMgpEf40bJdN4BF3GdS
	ahUFdP2Q9+0+dl0rmBehnqnqkVdaligap3U+sQltieBEKyLL6H7HS9WoRHKApGeklRdzVCcPzPd
	OLDwr+I4xLQtHpjCnFiG8DIPKtda1g+hd753n2A8R+ELBTFD04/29hP4W1kStN0S8mcdUa9Kpf6
	EORyhVmm6N8ATvw1qUmpYEAJPDcmgbobGhfOHQYyvNb4kXyjmxJZXwMzJKWxjC06771/H55sWT3
	pCn7/SJr46yz8kPSguUG9M5qGj1hmjuBAaVtcqyLwDxUHL/af3j1mzIQ3j3HGUnsODaAVGjeRqh
	d5D9FqKJEgmQZKmPe940ipFBPYCGD0ogNfdY5gm5lxd5tPV8+PaYmd4FL1fRJR3QKEI+4ITKGxS
	FLs4efGHc0K1iP/uOz3+ZzWGzgFJbBblTNNrsKtnVeOdI3y8bjn/jCSRnEfoia+y8zxM/N9JxQ=
	=
X-Received: by 2002:a05:600d:82e8:b0:4bc:9068:fc4f with SMTP id 5b1f17b1804b1-4bdb2552e1emr28635425e9.17.1797689883657;
        Sat, 19 Dec 2026 06:18:03 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
Subject: [PATCH v3 2/2] xen/arm: p2m: split level 1 foreign superpages for preemption
Date: Sat, 19 Dec 2026 15:16:25 +0100
Message-ID: <20261219141625.29763-3-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219141625.29763-1-gabi.qs.mail@gmail.com>
References: <20261219141625.29763-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797689884-FDC0F77B-8DDB60C8/0/0
X-purgate-type: clean
X-purgate-size: 6171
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
The hardware domain has no P2M pool, its P2M pages come from the heap,
so it doesn't reserve the page.

Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/include/asm/domain.h |  2 ++
 xen/arch/arm/mmu/p2m.c            | 52 ++++++++++++++++++++++++++++++-
 2 files changed, 53 insertions(+), 1 deletion(-)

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
index bb14d83..809bd23 100644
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
@@ -1088,6 +1092,29 @@ static int __p2m_set_entry(struct p2m_domain *p2m,
     if ( rc )
         goto out;
 
+    /*
+     * Teardown splits a 1GB foreign mapping to put its references with
+     * preemption. Reserve the page for that split now, as the P2M pool
+     * may be empty by then.
+     */
+    if ( !removing_mapping && p2m_is_foreign(t) &&
+         level == 1 &&
+         !p2m_is_foreign(orig_pte.p2m.type) &&
+         !is_hardware_domain(p2m->domain) )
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
@@ -1517,6 +1544,7 @@ int p2m_init(struct domain *d)
     rwlock_init(&p2m->lock);
     spin_lock_init(&d->arch.paging.lock);
     INIT_PAGE_LIST_HEAD(&p2m->pages);
+    INIT_PAGE_LIST_HEAD(&d->arch.paging.p2m_split_reserve);
     INIT_PAGE_LIST_HEAD(&d->arch.paging.p2m_freelist);
 
     p2m->vmid = INVALID_VMID;
@@ -1577,6 +1605,7 @@ int relinquish_p2m_mapping(struct domain *d)
     int rc = 0;
     unsigned int order;
     gfn_t start, end;
+    struct page_info *pg;
 
     BUG_ON(!d->is_dying);
     /* No mappings can be added in the P2M after the P2M lock is released. */
@@ -1589,6 +1618,13 @@ int relinquish_p2m_mapping(struct domain *d)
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
@@ -1596,7 +1632,7 @@ int relinquish_p2m_mapping(struct domain *d)
          * foreign mapping.
          */
         if ( (!(count % 512) ||
-              (p2m_is_foreign(t) && (order > XEN_PT_LEVEL_ORDER(2)))) &&
+              (p2m_is_foreign(t) && (order >= XEN_PT_LEVEL_ORDER(2)))) &&
              hypercall_preempt_check() )
         {
             rc = -ERESTART;
@@ -1609,12 +1645,26 @@ int relinquish_p2m_mapping(struct domain *d)
          */
         if ( !mfn_eq(mfn, INVALID_MFN) )
         {
+            if ( split && !is_hardware_domain(d) )
+            {
+                spin_lock(&d->arch.paging.lock);
+                pg = page_list_remove_head(&d->arch.paging.p2m_split_reserve);
+
+                if ( pg != NULL )
+                    page_list_add(pg, &d->arch.paging.p2m_freelist);
+                else
+                    ASSERT_UNREACHABLE();
+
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


