Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DD2606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VF0Gz/KS
Received: from list by lists.xenproject.org with outflank-mailman.1538628.1717656 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeKIR-0000k4-Sr; Thu, 17 Dec 2026 22:49:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538628.1717656; Thu, 17 Dec 2026 22:49:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeKIR-0000jk-Ov; Thu, 17 Dec 2026 22:49:59 +0000
Received: by outflank-mailman (input) for mailman id 1538628;
 Thu, 17 Dec 2026 22:49:58 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeKIQ-0000jR-LX
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 22:49:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeKIQ-00AmXU-2R
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 23:49:58 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2466f9-bab6-0a2a0a5309dd-0a2a4505d278-6
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 23:49:57 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b246714-4cb1-0a2a45050019-ac6904fec934-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 23:49:57 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 37D0860DEC;
 Thu, 17 Dec 2026 22:49:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6111F000D9;
 Thu, 17 Dec 2026 22:49:53 +0000 (UTC)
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
	s=k20260515; t=1797547795;
	bh=GSsa7PmjPULt7IHOKt5bxeX6h4eTI8Ku5eRmpFPBOuU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VF0Gz/KSFcI+u1uzdera/yQ0i1mCIDZl336o3nhJ1uQ6PWwyW+XeAuhsO8kZarhcO
	 P/o8c0hoM8aHQvQvBc/k6WJSESsayj46K6Rw17V28iwKxHhIwcj189WiE2JA+9Q58c
	 JtF+7rS9eHjrKO5roSitA2Dwy4tNGsz5vSoh9JLblQHxnLnhY7zoUKGx3ONuvNPqPV
	 QQZSFGk6Uo3em9DUIdetjAZXjGPOrOwQJoLNBV+TvENL2KN3p4HFXtxTs25KfrY0Hv
	 jYER0v+oiKr1jr+O9RGEEpfEswX1uW9WONgSPz4WPUq5+RClYBE5wphaQuPT0pV7ub
	 +wFwVSeaSiMiA==
Date: Thu, 17 Dec 2026 14:49:52 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, haseeb.ashraf@siemens.com, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com, 
    roger@xenproject.org, oleksii.kurochko@gmail.com, 
    community.manager@xenproject.org, dpsmith@apertussolutions.com
Subject: Re: [XEN][PATCH v8 2/3] xen/arm: flush stage-1 once per batch without
 TLBIRANGE
In-Reply-To: <20261217075036.173978-3-haseebashraf091@gmail.com>
Message-ID: <623e67c3-e6ee-cc8c-8cfa-170ec8062be9@kernel.org>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com> <20261217075036.173978-1-haseebashraf091@gmail.com> <20261217075036.173978-3-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797547797-247132A1-00751BB2/0/0
X-purgate-type: clean
X-purgate-size: 7819
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> Without FEAT_TLBIRANGE, the batched removal invalidates each removed
> page with p2m_force_tlb_flush_range_sync(). That invalidates the
> stage-2 entries of the page and then all the stage-1 entries of the
> VMID, so a batch of N pages issues 2N TLBIs and, when the p2m is not
> the one of the caller, switches VTTBR N times.
> 
> Invalidate the stage-2 entries of the removed pages one by one and the
> stage-1 entries once, still with the p2m lock held. A batch of N pages
> issues N + 1 TLBIs and switches VTTBR once. Arm32 does not take this
> path, as its range helper flushes the whole VMID, and falls back to a
> full flush.

This reads as if Arm32 took a fallback inside this path. Arm32 never
calls p2m_force_tlb_flush_pages_sync(): flush_span is always true there.
Please say that, and maybe add an ASSERT_UNREACHABLE() before the full
flush in the Arm32 version of the helper.

with that:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> ---
> New in v8.
> 
>  xen/arch/arm/include/asm/mmu/p2m.h |  5 ++++
>  xen/arch/arm/mmu/p2m.c             | 48 ++++++++++++++++++++++++++++++
>  xen/arch/arm/p2m.c                 | 45 ++++++++++++++--------------
>  3 files changed, 75 insertions(+), 23 deletions(-)
> 
> diff --git a/xen/arch/arm/include/asm/mmu/p2m.h b/xen/arch/arm/include/asm/mmu/p2m.h
> index 8a16722b82..81ed3ad675 100644
> --- a/xen/arch/arm/include/asm/mmu/p2m.h
> +++ b/xen/arch/arm/include/asm/mmu/p2m.h
> @@ -12,6 +12,11 @@ struct p2m_domain;
>  void p2m_force_tlb_flush_sync(struct p2m_domain *p2m);
>  void p2m_force_tlb_flush_range_sync(struct p2m_domain *p2m, uint64_t start_ipa,
>                                      uint64_t page_count);
> +struct page_info;
> +void p2m_force_tlb_flush_pages_sync(struct p2m_domain *p2m,
> +                                    const xen_pfn_t *gpfns,
> +                                    struct page_info *const *pages,
> +                                    unsigned int count);
>  void p2m_tlb_flush_sync(struct p2m_domain *p2m);
>  
>  void p2m_clear_root_pages(struct p2m_domain *p2m);
> diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
> index 8cbd504fdc..f4150bb965 100644
> --- a/xen/arch/arm/mmu/p2m.c
> +++ b/xen/arch/arm/mmu/p2m.c
> @@ -353,6 +353,54 @@ void p2m_force_tlb_flush_range_sync(struct p2m_domain *p2m, uint64_t start_ipa,
>      p2m_restore_vttbr(ovttbr, flags);
>  }
>  
> +/*
> + * Force a synchronous P2M TLB flush of the pages at gpfns[i] for which
> + * pages[i] is set: the stage-2 entries of each page, then the stage-1 entries
> + * once for all of them.
> + *
> + * Must be called with the p2m lock held.
> + */
> +void p2m_force_tlb_flush_pages_sync(struct p2m_domain *p2m,
> +                                    const xen_pfn_t *gpfns,
> +                                    struct page_info *const *pages,
> +                                    unsigned int count)
> +{
> +#ifdef CONFIG_ARM_64
> +    unsigned long flags = 0;
> +    uint64_t ovttbr;
> +    unsigned int i;
> +
> +    ASSERT(p2m_is_write_locked(p2m));
> +
> +    /*
> +     * ARM only provides an instruction to flush TLBs for the current
> +     * VMID. So switch to the VTTBR of a given P2M if different.
> +     */
> +    ovttbr = p2m_load_vttbr(p2m, &flags);
> +
> +    /*
> +     * Same sequence as flush_guest_tlb_range_ipa(), with the stage-1
> +     * invalidation once after the stage-2 ones. See Arm ARM (DDI 0487 M.d),
> +     * D8.17.6.1 (Invalidating TLB entries from stage 2 translations).
> +     */
> +    dsb(ishst); /* Ensure prior page-table updates have completed */
> +    for ( i = 0; i < count; i++ )
> +        if ( pages[i] )
> +            tlbi_ipas2e1is(gfn_to_gaddr(_gfn(gpfns[i])));
> +
> +    /* The stage-2 invalidations have to be complete before the stage-1 one. */
> +    dsb(ish);
> +    tlbi_vmalle1is();
> +
> +    tlbi_complete_broadcast();
> +
> +    p2m_restore_vttbr(ovttbr, flags);
> +#else
> +    /* No stage-1 invalidation can follow an IPA invalidation on Arm32. */
> +    p2m_force_tlb_flush_sync(p2m);
> +#endif
> +}
> +
>  void p2m_tlb_flush_sync(struct p2m_domain *p2m)
>  {
>      if ( p2m->need_flush )
> diff --git a/xen/arch/arm/p2m.c b/xen/arch/arm/p2m.c
> index 72f550577b..9afa29dbb3 100644
> --- a/xen/arch/arm/p2m.c
> +++ b/xen/arch/arm/p2m.c
> @@ -200,8 +200,8 @@ void guest_physmap_remove_page_batch(struct domain *d,
>      /*
>       * Range operations, and the whole-VMID flush of Arm32, cost the same for
>       * any range, so one call covers the batch. Otherwise the cost is a TLBI
> -     * per page of the range, also for pages that were not removed, so each
> -     * page is invalidated right after its removal, as for a single removal.
> +     * per page of the range, also for pages that were not removed, so only
> +     * the removed pages are invalidated, one by one.
>       */
>      const bool flush_span = IS_ENABLED(CONFIG_ARM_32) ||
>                              cpus_have_const_cap(ARM64_HAS_TLBI_RANGE);
> @@ -233,33 +233,32 @@ void guest_physmap_remove_page_batch(struct domain *d,
>          errs[i] = p2m_set_entry(p2m, _gfn(gpfns[i]), 1, INVALID_MFN,
>                                  p2m_invalid, p2m_access_rwx);
>  
> -        if ( flush_span )
> -        {
> -            /* The entry may have changed, even if its removal failed. */
> -            lowest = gfn_min(lowest, _gfn(gpfns[i]));
> -            highest = gfn_max(highest, _gfn(gpfns[i]));
> -        }
> -        else if ( p2m->need_flush )
> -        {
> -            p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(_gfn(gpfns[i])),
> -                                           1);
> -            p2m->need_flush = false;
> -        }
> +        /* The entry may have changed, even if its removal failed. */
> +        lowest = gfn_min(lowest, _gfn(gpfns[i]));
> +        highest = gfn_max(highest, _gfn(gpfns[i]));
>      }
>  
>      /*
> -     * With range operations, invalidate with one call the range from the
> -     * lowest to the highest GFN that may have changed, which are those that
> -     * had a page. The GFNs in between are invalidated too, which is
> -     * harmless. The range helper selects the method: range TLBI, or a
> -     * full-VMID flush beyond its limit and on Arm32.
> +     * Invalidate the TLBs for the entries that may have changed, which are
> +     * those that had a page. With range operations, one call covers the range
> +     * from the lowest to the highest GFN; the GFNs in between are invalidated
> +     * too, which is harmless. The range helper selects the method: range
> +     * TLBI, or a full-VMID flush beyond its limit and on Arm32. Otherwise
> +     * invalidate the stage-2 entries of the pages one by one, and the stage-1
> +     * entries once.
>       */
> -    if ( flush_span && p2m->need_flush )
> +    if ( p2m->need_flush )
>      {
> -        ASSERT(gfn_x(lowest) <= gfn_x(highest));
> +        if ( flush_span )
> +        {
> +            ASSERT(gfn_x(lowest) <= gfn_x(highest));
> +
> +            p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(lowest),
> +                                           gfn_x(highest) - gfn_x(lowest) + 1);
> +        }
> +        else
> +            p2m_force_tlb_flush_pages_sync(p2m, gpfns, pages, count);
>  
> -        p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(lowest),
> -                                       gfn_x(highest) - gfn_x(lowest) + 1);
>          p2m->need_flush = false;
>      }
>  
> -- 
> 2.43.0
> 

