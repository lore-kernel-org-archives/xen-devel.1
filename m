Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59604606A32E
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2vcaL8l
Received: from list by lists.xenproject.org with outflank-mailman.1536400.1716547 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Gh-00027S-73; Thu, 17 Dec 2026 07:51:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536400.1716547; Thu, 17 Dec 2026 07:51:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Gh-00027L-2h; Thu, 17 Dec 2026 07:51:15 +0000
Received: by outflank-mailman (input) for mailman id 1536400;
 Thu, 17 Dec 2026 07:51:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xe6Gf-00026b-Pc
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 07:51:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6Gf-00HBc4-6H
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:51:13 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b239466-bab6-0a2a0a5309dd-0a2a4501ed6a-16
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:51:13 +0100
Received: from [209.85.214.177] (helo=mail-pl1-f177.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b23946f-5bcc-0a2a45010019-d155d6b1d0d4-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:51:12 +0100
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f066274caeso2677855ad.2
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 23:51:12 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.5.58])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56039sm64772075ad.27.2026.12.16.23.51.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:51:10 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797493871; x=1798098671; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xM1aOzKyuo8IpXWTJA+gb2qeg1KUCKPaDnPURhFsxEI=;
        b=b2vcaL8lvqLRF6XHsG9F0wzup5tHF9ABQn2Np84rJGPMSTh0lxsjeeIVYh/Ji0qY5E
         TNFaJa5N1ZUmDLex1dY2tI2lzGt0Tkuk+D0ngUGxfze/RikDXrgcabtdQshU/iMlOd6f
         R/s6uNgjcKtiBzimHMlsl/PtngkZFLF/gC3cF7J6JwjGvnsQVaI8cpw80CrIXdfBJJ2+
         TAqrgJUqs+sM5oi0nDnMOdqZtdM0DO6hszl1f/FeuXbZNyS9lNbMwt0qz3VZ9EUbyEdg
         M8QbMjFjezR9igHf3GgDVEJ0Z5xFrCRwZzIsmyGTMh0sbZfyQA73ec8sJoOe+OuMrxCZ
         1DyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493871; x=1798098671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xM1aOzKyuo8IpXWTJA+gb2qeg1KUCKPaDnPURhFsxEI=;
        b=uX30V+8WFh7EBkHnLNPCP++yp1bzduhEvkAEnXwvA1UxRIkiJW+UknY4KUpuC7bjd6
         wdR0MhD+3kTtE9s48cMFvXciM1983KR2qcYmF+wCNby+SNNRfpyWCtEWY8Mwnt+u0AHb
         lGo2Zn+ZwbmJbWmwgZS8b0h2W5xyLc/GPyn4dttDJyktEvY51j1X5Xon35ueFg/yQiqM
         T2qFdsBK5vFJNNWAtaXj63Qv+1i7RSVOXb2zRpVmpOe6RCiWYogpW12cUEhFwF4wWoG+
         oY1LQGYNHjLTzuZ57WLno3d9PlHIz526omfZV3qfHd+rqvi2IwKySpChNCx0YZU7VsP0
         3ThA==
X-Gm-Message-State: AB4q+uHOcZskbFKYqw2Qub8O90vMTysCWnP+SMXZXS22AIYCfnFEVWYC
	GSBPdAG6HgqNBNF6EN9dH7sQi5nXlwsM3bBjTXhg0om9NifboegRT1ZsOyY1Sw7Ab74=
X-Gm-Gg: AZFdTZcYCdxxi9obwts3rQXy7Z8GgPZ/1/pgUAqIxZ/X7AYus2nypv7/z/9qDtamKWU
	MzRtK7Or9S4KRWqs3fK0iBJOyLVB5Ub3D9XP5cqa6vWKJ7ahFA0ltPFsqh3zhJRoGP0X2VegduD
	BMtPKX8Ynrzgs/1hoQ077fTt+4D2cAT4ofTPRwNjMkPD5fmVErSEE/tQZYGHUkl0ScyTxMsEnEU
	aUcDXeNzZimoeWJS/ndgjc/TlHvIFcgBZiEWMF9EGEqEx4hLZfne/RzWVbZMGbaxMP4l7XBkexT
	raT0qfpVyh/z4syqfDgqY1D4fGdazrSwqvDLo+iJioXXmauZ2ihdHVpP0lvlZjqLoz01ORtG36Y
	G04LFZr77JViEncV7j3aKeU8sKf/oRBvf/LsSeKEiK7bvoEH3eFIRkY9hawck4tsUDPTow4a9gx
	MrcwEPKIVdEtauRJ6vXx9xdhaa7Sm0lTmGoHN2n8fGZiBg5u9YZVMYkcDhiInAcA0AXa1obfhmq
	FQvyruFSvY3N/ivEWRDosQMAFAOz5k3a6COpc7i7OQOQFg+QBKmFepA2W5KsoIFLCNy0QgErq45
	gOThCjpFR/wyYvEHTOTSwFfc8eQm0ADCqiNHMSBAsJt1Zj7E9zFTpdp7cewUxkQx01W7GpgZ5vg
	gAYS+sTlcdXCcSszM+kJhuLMC4IvxDO1KGodFZTbFA0Rmhvs=
X-Received: by 2002:a17:902:d2d2:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f548cb1ebfmr10945595ad.35.1797493870972;
        Wed, 16 Dec 2026 23:51:10 -0800 (PST)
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
Subject: [XEN][PATCH v8 2/3] xen/arm: flush stage-1 once per batch without TLBIRANGE
Date: Thu, 17 Dec 2026 12:50:35 +0500
Message-ID: <20261217075036.173978-3-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217075036.173978-1-haseebashraf091@gmail.com>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
 <20261217075036.173978-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1797493873-BD2EC5FD-FC14CBF2/0/0
X-purgate-type: clean
X-purgate-size: 7101
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Without FEAT_TLBIRANGE, the batched removal invalidates each removed
page with p2m_force_tlb_flush_range_sync(). That invalidates the
stage-2 entries of the page and then all the stage-1 entries of the
VMID, so a batch of N pages issues 2N TLBIs and, when the p2m is not
the one of the caller, switches VTTBR N times.

Invalidate the stage-2 entries of the removed pages one by one and the
stage-1 entries once, still with the p2m lock held. A batch of N pages
issues N + 1 TLBIs and switches VTTBR once. Arm32 does not take this
path, as its range helper flushes the whole VMID, and falls back to a
full flush.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
New in v8.

 xen/arch/arm/include/asm/mmu/p2m.h |  5 ++++
 xen/arch/arm/mmu/p2m.c             | 48 ++++++++++++++++++++++++++++++
 xen/arch/arm/p2m.c                 | 45 ++++++++++++++--------------
 3 files changed, 75 insertions(+), 23 deletions(-)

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
index 8cbd504fdc..f4150bb965 100644
--- a/xen/arch/arm/mmu/p2m.c
+++ b/xen/arch/arm/mmu/p2m.c
@@ -353,6 +353,54 @@ void p2m_force_tlb_flush_range_sync(struct p2m_domain *p2m, uint64_t start_ipa,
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
+    /* No stage-1 invalidation can follow an IPA invalidation on Arm32. */
+    p2m_force_tlb_flush_sync(p2m);
+#endif
+}
+
 void p2m_tlb_flush_sync(struct p2m_domain *p2m)
 {
     if ( p2m->need_flush )
diff --git a/xen/arch/arm/p2m.c b/xen/arch/arm/p2m.c
index 72f550577b..9afa29dbb3 100644
--- a/xen/arch/arm/p2m.c
+++ b/xen/arch/arm/p2m.c
@@ -200,8 +200,8 @@ void guest_physmap_remove_page_batch(struct domain *d,
     /*
      * Range operations, and the whole-VMID flush of Arm32, cost the same for
      * any range, so one call covers the batch. Otherwise the cost is a TLBI
-     * per page of the range, also for pages that were not removed, so each
-     * page is invalidated right after its removal, as for a single removal.
+     * per page of the range, also for pages that were not removed, so only
+     * the removed pages are invalidated, one by one.
      */
     const bool flush_span = IS_ENABLED(CONFIG_ARM_32) ||
                             cpus_have_const_cap(ARM64_HAS_TLBI_RANGE);
@@ -233,33 +233,32 @@ void guest_physmap_remove_page_batch(struct domain *d,
         errs[i] = p2m_set_entry(p2m, _gfn(gpfns[i]), 1, INVALID_MFN,
                                 p2m_invalid, p2m_access_rwx);
 
-        if ( flush_span )
-        {
-            /* The entry may have changed, even if its removal failed. */
-            lowest = gfn_min(lowest, _gfn(gpfns[i]));
-            highest = gfn_max(highest, _gfn(gpfns[i]));
-        }
-        else if ( p2m->need_flush )
-        {
-            p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(_gfn(gpfns[i])),
-                                           1);
-            p2m->need_flush = false;
-        }
+        /* The entry may have changed, even if its removal failed. */
+        lowest = gfn_min(lowest, _gfn(gpfns[i]));
+        highest = gfn_max(highest, _gfn(gpfns[i]));
     }
 
     /*
-     * With range operations, invalidate with one call the range from the
-     * lowest to the highest GFN that may have changed, which are those that
-     * had a page. The GFNs in between are invalidated too, which is
-     * harmless. The range helper selects the method: range TLBI, or a
-     * full-VMID flush beyond its limit and on Arm32.
+     * Invalidate the TLBs for the entries that may have changed, which are
+     * those that had a page. With range operations, one call covers the range
+     * from the lowest to the highest GFN; the GFNs in between are invalidated
+     * too, which is harmless. The range helper selects the method: range
+     * TLBI, or a full-VMID flush beyond its limit and on Arm32. Otherwise
+     * invalidate the stage-2 entries of the pages one by one, and the stage-1
+     * entries once.
      */
-    if ( flush_span && p2m->need_flush )
+    if ( p2m->need_flush )
     {
-        ASSERT(gfn_x(lowest) <= gfn_x(highest));
+        if ( flush_span )
+        {
+            ASSERT(gfn_x(lowest) <= gfn_x(highest));
+
+            p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(lowest),
+                                           gfn_x(highest) - gfn_x(lowest) + 1);
+        }
+        else
+            p2m_force_tlb_flush_pages_sync(p2m, gpfns, pages, count);
 
-        p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(lowest),
-                                       gfn_x(highest) - gfn_x(lowest) + 1);
         p2m->need_flush = false;
     }
 
-- 
2.43.0


