Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CB8606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgscXotg
Received: from list by lists.xenproject.org with outflank-mailman.1533463.1715361 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdclv-000276-1R; Wed, 16 Dec 2026 00:21:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533463.1715361; Wed, 16 Dec 2026 00:21:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdclu-00026z-Ul; Wed, 16 Dec 2026 00:21:30 +0000
Received: by outflank-mailman (input) for mailman id 1533463;
 Wed, 16 Dec 2026 00:21:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdclu-00026s-AT
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:21:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdclt-002qPR-Ga
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:21:29 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d964-2eae-0a2a0a5409dd-0a2a45048e8e-34
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 01:21:29 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21d988-b57f-0a2a45040019-ac6904febb7a-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 01:21:29 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8090160F73;
 Wed, 16 Dec 2026 00:21:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56831F00936;
 Wed, 16 Dec 2026 00:21:24 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380487;
	bh=mKukl4iZCPv/OFw4hs032pBfDQjMq+aP8j8QrGNoh60=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=fgscXotgFw7eNHhMofTsJs/3vxyWmxZsqPjSr1FU3kt7XqArlyOuWE4P+ZPrE1t2U
	 n9oL7/mlBEEcFUhpIr79yHwLDvr8ELTdDLKmNjrPhEBm/u1mSQBFM98Z/c/nTNpueg
	 eVswoQzSBcu4zAl9H1FNIjxU1IC2REtIFFQJFF21hXJcQrc8/a7DiiIPG/D01eFREj
	 h4CR5gg8hzgIlcdVjseYtfcutWYmzz+y558LuuuqotdCaLRFU4+kZ553BeEFtiezgj
	 JsZHdhJ/m7IQrEJaBD9/Dd6zOfHoHedJ5MfHz228ge23cIACqGmzZCXHtQNzuCsNWf
	 Pty/6rKutWRWQ==
Date: Tue, 15 Dec 2026 16:21:23 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, haseeb.ashraf@siemens.com, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com, 
    roger@xenproject.org, oleksii.kurochko@gmail.com, 
    community.manager@xenproject.org, dpsmith@apertussolutions.com
Subject: Re: [XEN][PATCH v7 1/2] xen/memory: add
 XENMEM_remove_from_physmap_batch
In-Reply-To: <97423e5278c6418e7759ddf7f111808c12db5f8c.1797310505.git.haseeb.ashraf@siemens.com>
Message-ID: <ba32a6df-c87e-895c-48ef-6a3733396455@kernel.org>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com> <97423e5278c6418e7759ddf7f111808c12db5f8c.1797310505.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797380489-C20D5B50-02BE7DA1/0/0
X-purgate-type: clean
X-purgate-size: 4667
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> Removing guest pages one per hypercall costs a p2m lock round trip and a
> TLB invalidation per page. This is expensive when Xen runs under another
> hypervisor, where invalidations trap, and it prevents use of range TLBI.
> 
> Add XENMEM_remove_from_physmap_batch to remove several pages from a
> domain with one hypercall. Each entry receives the result of
> XENMEM_remove_from_physmap. As with XENMEM_add_to_physmap_batch, errors
> are reported per entry in errs[] and the operation is not transactional,
> so -EFAULT can follow removals that completed. Entries are staged in
> chunks of up to 256, and the hypercall can be preempted between chunks.
> 
> On Arm, each chunk is looked up, referenced and unmapped under one p2m
> write lock; a missing or duplicate GFN gives -ENOENT. The range from the
> lowest to the highest removed GFN is then invalidated with one call of
> the range helper. A chunk thus costs one stage-1 invalidation and, with
> FEAT_TLBIRANGE, at most four range operations. Without that feature the
> helper uses one IPA TLBI per page below 512 pages, and a full-VMID
> flush beyond that and on Arm32. The page references are dropped after
> the invalidation. p2m_get_page_from_gfn() gets a variant for callers
> holding the p2m lock.
> 
> The interface includes a zero-required padding field. Architectures that
> do not select HAS_PHYSMAP_REMOVE_BATCH return -EOPNOTSUPP; older
> hypervisors return -ENOSYS. The XSM check matches single-page removal.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>

I realize that this patch is what I previously suggested but running
tests on QEMU (which is not ideal but better than nothing) I noticed
that without FEAT_TLBIRANGE we now have one TLBI per page, even for
pages that were not removed. Removing 2 pages that are 510 apart costs
511 TLBIs: in QEMU it goes from 25 us to 550 us.

I suggest that without FEAT_TLBIRANGE, we invalidate each page right
after it is removed, with the same p2m_force_tlb_flush_range_sync(p2m,
gfn, 1) call that XENMEM_remove_from_physmap makes. The TLB maintenance
is then exactly that of removing the pages one at a time, so there is
no regression against staging, and the batch still saves the hypercalls
and lock round trips. With FEAT_TLBIRANGE, and on Arm32, we keep this as
in this patch.

What do you think?

---


diff --git a/xen/arch/arm/p2m.c b/xen/arch/arm/p2m.c
index 568102cf65dd..bdcb5751fb69 100644
--- a/xen/arch/arm/p2m.c
+++ b/xen/arch/arm/p2m.c
@@ -198,6 +198,13 @@ void guest_physmap_remove_page_batch(struct domain *d,
 {
     struct p2m_domain *p2m = p2m_get_hostp2m(d);
     gfn_t lowest = INVALID_GFN, highest = _gfn(0);
+    /*
+     * Without range TLBI, the span of a chunk can cost one TLBI per page of
+     * the span, more than the pages removed. Flush each page as it is
+     * removed instead, as XENMEM_remove_from_physmap does.
+     */
+    bool flush_each = IS_ENABLED(CONFIG_ARM_64) &&
+                      !cpus_have_const_cap(ARM64_HAS_TLBI_RANGE);
     unsigned int i;
 
     p2m_write_lock(p2m);
@@ -223,6 +230,18 @@ void guest_physmap_remove_page_batch(struct domain *d,
         errs[i] = p2m_set_entry(p2m, _gfn(gpfns[i]), 1, INVALID_MFN,
                                 p2m_invalid, p2m_access_rwx);
 
+        if ( flush_each )
+        {
+            if ( p2m->need_flush )
+            {
+                p2m_force_tlb_flush_range_sync(p2m,
+                                               gfn_to_gaddr(_gfn(gpfns[i])),
+                                               1);
+                p2m->need_flush = false;
+            }
+            continue;
+        }
+
         /* The entry may have changed, even if its removal failed. */
         lowest = gfn_min(lowest, _gfn(gpfns[i]));
         highest = gfn_max(highest, _gfn(gpfns[i]));
@@ -232,9 +251,8 @@ void guest_physmap_remove_page_batch(struct domain *d,
      * Invalidate with one call the range from the lowest to the highest GFN
      * that may have changed, which are those that had a page. The GFNs in
      * between are invalidated too, which is harmless. The range helper
-     * selects the method: range TLBI with FEAT_TLBIRANGE, one IPA TLBI per
-     * page below TLBI_MAX_PAGE_OPS pages without it, and a full-VMID flush
-     * beyond these limits and on Arm32.
+     * selects the method: range TLBI with FEAT_TLBIRANGE, and a full-VMID
+     * flush beyond its limit and on Arm32.
      */
     if ( p2m->need_flush )
     {

