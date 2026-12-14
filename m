Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904FC606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+gjRdBn
Received: from list by lists.xenproject.org with outflank-mailman.1530992.1713563 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFYF-0004Sh-Kd; Mon, 14 Dec 2026 23:33:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530992.1713563; Mon, 14 Dec 2026 23:33:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFYF-0004Sa-HV; Mon, 14 Dec 2026 23:33:51 +0000
Received: by outflank-mailman (input) for mailman id 1530992;
 Mon, 14 Dec 2026 23:33:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdFYD-0004SP-PZ
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:33:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdFYC-00G5Of-Pz
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:33:48 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b207cd8-2eae-0a2a0a5409dd-0a2a45018338-2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:33:48 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b207cdb-5bcc-0a2a45010019-aceafc1fbd84-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:33:48 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 52FB4441BA;
 Mon, 14 Dec 2026 23:33:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92291F01564;
 Mon, 14 Dec 2026 23:33:43 +0000 (UTC)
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
	s=k20260515; t=1797291226;
	bh=Yx0+q3DGM6aTO7Cvw63JkaqNjn1EoFKzfrmj7vJGgd0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=L+gjRdBn+NWSRz3+FLfEEbs7JhgwQql5oMySSDJthxndWMc3W2uI/PSQhIjxRuuM3
	 3jXLgWtyohLZYzw7/JeMOrNWgNLGv/Kkq+1LiHE2Wz+Sq2exQokteFjfAm6peXjzJk
	 krS5X8FKHLIRnSe7Lfl3YEj+sWHn+8JBAsZX0qLyVwINusgSHNg3wbgk/VupEd3AhX
	 4+GMPdG6EC2swEkwNeL9rdJKwiXQH2/Sjjb920tzF16UWFMvf9pF3LHSFJ1krCahIj
	 bVB9RppYMwx4OQpg/ZUAb5XTqySSKqoqB7JmcKZK388/RCT+VeCqMt0Hyj/xZlLKGm
	 WbbXF+cgHIJXg==
Date: Mon, 14 Dec 2026 15:33:42 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, Haseeb Ashraf <haseeb.ashraf@siemens.com>, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com, 
    roger@xenproject.org, oleksii.kurochko@gmail.com, 
    community.manager@xenproject.org, dpsmith@apertussolutions.com
Subject: Re: [XEN][PATCH v6 1/2] xen/memory: add
 XENMEM_remove_from_physmap_batch
In-Reply-To: <20261213141537.510757-2-haseebashraf091@gmail.com>
Message-ID: <3c1ffb4c-3d23-9f8c-ec35-76a5dc1e3dca@kernel.org>
References: <cover.1795336377.git.haseebashraf091@gmail.com> <20261213141537.510757-1-haseebashraf091@gmail.com> <20261213141537.510757-2-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797291228-BF0DD5FD-35E1E478/0/0
X-purgate-type: clean
X-purgate-size: 33748
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> Removing guest pages one per hypercall costs a p2m lock round trip and
> a TLB invalidation per page. That is expensive when Xen runs under
> another hypervisor, where each invalidation traps. It also gets no
> benefit from the range TLBI support of the stage-2 flush helper, as
> each call covers a single page.
> 
> Add XENMEM_remove_from_physmap_batch to remove several pages from the
> physical address space of a domain. Each entry receives the result
> that XENMEM_remove_from_physmap would return. The semantics match
> XENMEM_add_to_physmap_batch: per-entry errors are reported in errs[],
> and the operation is not transactional, so -EFAULT can follow removals
> that completed. The entries are processed in chunks of up to 256,
> staged in per-hypercall buffers, and the hypercall can be preempted
> between chunks.
> 
> On Arm, the pages of a chunk are looked up, referenced and unmapped
> under one p2m write lock, and each contiguous run of removed GFNs is
> invalidated with one range TLBI (at best for stage-2), which is what
> the range helper is for. The references are dropped after the
> invalidation. A missing or duplicate GFN is reported as -ENOENT.
> p2m_get_page_from_gfn() gets a variant for callers holding the lock.
> 
> Architectures that do not select HAS_PHYSMAP_REMOVE_BATCH return
> -EOPNOTSUPP, older hypervisors -ENOSYS. The XSM check is the one of the
> single-page removal.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> ---
> Changes in v6:
> - Combine the Arm helper and the hypercall in one patch (Stefano
>   Stabellini).
> - Hold the p2m write lock across lookup, reference and removal (Jan
>   Beulich). Use the same gfn_t conversion for removal and invalidation
>   and avoid runs across gfn_t wraparound (Stefano Stabellini).
> - Return -EOPNOTSUPP where the hypercall is not implemented, including
>   compat guests (Jan Beulich). Use a pointer to const, xvfree() and a
>   single unlock path.
> - Document that entries remove the mappings present when processed and
>   chunks are not atomic; move the next free subop number to 30.
> 
> New in v5.
> 
>  CHANGELOG.md                 |   3 +
>  xen/arch/arm/Kconfig         |   1 +
>  xen/arch/arm/p2m.c           | 100 ++++++++++++++++++++++++---
>  xen/common/Kconfig           |   3 +
>  xen/common/compat/memory.c   |   4 ++
>  xen/common/memory.c          | 127 +++++++++++++++++++++++++++++++++++
>  xen/include/public/memory.h  |  43 +++++++++++-
>  xen/include/xen/p2m-common.h |  20 ++++++
>  8 files changed, 290 insertions(+), 11 deletions(-)
> 
> diff --git a/CHANGELOG.md b/CHANGELOG.md
> index 110925bc74..d94346be0d 100644
> --- a/CHANGELOG.md
> +++ b/CHANGELOG.md
> @@ -25,6 +25,9 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
>  ### Added
>   - On Arm:
>     - R-Car Gen5 PCI host controller support.
> +   - XENMEM_remove_from_physmap_batch, which removes several pages from the
> +     physical address space of a domain with one hypercall, instead of one
> +     hypercall per page. Other architectures return -EOPNOTSUPP for it.
>  
>  ### Removed
>   - On Arm:
> diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
> index 9b744e5012..11da9d6a56 100644
> --- a/xen/arch/arm/Kconfig
> +++ b/xen/arch/arm/Kconfig
> @@ -89,6 +89,7 @@ config MMU
>  	bool "MMU"
>  	select ARCH_PAGING_MEMPOOL
>  	select HAS_LLC_COLORING if !NUMA && ARM_64
> +	select HAS_PHYSMAP_REMOVE_BATCH
>  	select HAS_PMAP
>  	select HAS_VMAP
>  	select HAS_PASSTHROUGH
> diff --git a/xen/arch/arm/p2m.c b/xen/arch/arm/p2m.c
> index a39351ede9..41ea80314c 100644
> --- a/xen/arch/arm/p2m.c
> +++ b/xen/arch/arm/p2m.c
> @@ -50,25 +50,24 @@ mfn_t p2m_lookup(struct domain *d, gfn_t gfn, p2m_type_t *t)
>      return mfn;
>  }
>  
> -struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
> -                                        p2m_type_t *t)
> +/*
> + * Get a reference on the page mapped at @gfn, if it is RAM. The caller must
> + * hold the p2m lock, for reading or for writing.
> + */
> +static struct page_info *p2m_get_page_from_gfn_locked(
> +    struct domain *d, struct p2m_domain *p2m, gfn_t gfn, p2m_type_t *t)
>  {
> -    struct p2m_domain *p2m = p2m_get_hostp2m(d);
>      struct page_info *page;
>      p2m_type_t p2mt;
>      mfn_t mfn;
>  
> -    p2m_read_lock(p2m);
>      mfn = p2m_get_entry(p2m, gfn, &p2mt, NULL, NULL, NULL);
>  
>      if ( t )
>          *t = p2mt;
>  
>      if ( !p2m_is_any_ram(p2mt) || !mfn_valid(mfn) )
> -    {
> -        p2m_read_unlock(p2m);
>          return NULL;
> -    }
>  
>      page = mfn_to_page(mfn);
>  
> @@ -80,8 +79,6 @@ struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
>      {
>          const struct domain *fdom = page_get_owner_and_reference(page);
>  
> -        p2m_read_unlock(p2m);
> -
>          if ( fdom )
>          {
>              if ( fdom != d )
> @@ -92,9 +89,20 @@ struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
>          return NULL;
>      }
>  
> +    return get_page(page, d) ? page : NULL;
> +}
> +
> +struct page_info *p2m_get_page_from_gfn(struct domain *d, gfn_t gfn,
> +                                        p2m_type_t *t)
> +{
> +    struct p2m_domain *p2m = p2m_get_hostp2m(d);
> +    struct page_info *page;
> +
> +    p2m_read_lock(p2m);
> +    page = p2m_get_page_from_gfn_locked(d, p2m, gfn, t);
>      p2m_read_unlock(p2m);
>  
> -    return get_page(page, d) ? page : NULL;
> +    return page;
>  }
>  
>  int guest_physmap_mark_populate_on_demand(struct domain *d,
> @@ -181,6 +189,78 @@ static inline int p2m_remove_mapping(struct domain *d,
>      return rc;
>  }
>  
> +#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
> +void guest_physmap_remove_page_batch(struct domain *d,
> +                                     const xen_pfn_t *gpfns,
> +                                     struct page_info **pages,
> +                                     int *errs,
> +                                     unsigned int count)
> +{
> +    struct p2m_domain *p2m = p2m_get_hostp2m(d);
> +    unsigned int i;
> +
> +    p2m_write_lock(p2m);
> +
> +    /* A flush that is still pending covers more than this batch. */
> +    p2m_tlb_flush_sync(p2m);
> +
> +    /*
> +     * Look the page up and remove its mapping without dropping the p2m lock,
> +     * so that the mapping cannot change in between. The reference keeps the
> +     * page from being freed until the TLBs have been invalidated.
> +     * __p2m_set_entry() only sets p2m->need_flush for a removed entry.
> +     */
> +    for ( i = 0; i < count; i++ )
> +    {
> +        pages[i] = p2m_get_page_from_gfn_locked(d, p2m, _gfn(gpfns[i]), NULL);
> +        if ( !pages[i] )
> +        {
> +            errs[i] = -ENOENT;
> +            continue;
> +        }
> +
> +        errs[i] = p2m_set_entry(p2m, _gfn(gpfns[i]), 1, INVALID_MFN,
> +                                p2m_invalid, p2m_access_rwx);
> +    }
> +
> +    /*
> +     * Invalidate each run of consecutive entries that may have changed, which
> +     * are those that had a page. The range helper selects the TLBI method and
> +     * falls back to a full-VMID flush for ranges beyond its limit. An entry
> +     * whose removal failed after changing the p2m is included.
> +     */
> +    if ( p2m->need_flush )
> +    {
> +        for ( i = 0; i < count; i++ )
> +        {
> +            unsigned int first = i;
> +
> +            if ( !pages[i] )
> +                continue;
> +
> +            while ( i + 1 < count && pages[i + 1] &&
> +                    gfn_x(_gfn(gpfns[i])) != ULONG_MAX &&
> +                    gfn_eq(_gfn(gpfns[i + 1]),
> +                           gfn_add(_gfn(gpfns[i]), 1)) )
> +                i++;
> +
> +            p2m_force_tlb_flush_range_sync(p2m,
> +                                           gfn_to_gaddr(_gfn(gpfns[first])),
> +                                           i - first + 1);
> +        }
> +
> +        p2m->need_flush = false;

On Arm32 flush_guest_tlb_range_ipa() is a full VMID flush, so a chunk
of scattered GFNs does up to 256 full flushes. On Arm64 each range
flush also does a vmalle1is. I think it would be better to count the
runs first: with 16 runs or fewer they are flushed by range as before;
with more, and always on Arm32, need_flush stays set and
p2m_write_unlock() does a single full flush, still under the lock. The
run detection could be moved to a small helper.


> +    }
> +
> +    p2m_write_unlock(p2m);
> +
> +    /* The TLBs are invalidated and the lock is dropped, the pages may go. */
> +    for ( i = 0; i < count; i++ )
> +        if ( pages[i] )
> +            put_page(pages[i]);
> +}
> +#endif /* CONFIG_HAS_PHYSMAP_REMOVE_BATCH */
> +
>  int map_regions_p2mt(struct domain *d,
>                       gfn_t gfn,
>                       unsigned long nr,
> diff --git a/xen/common/Kconfig b/xen/common/Kconfig
> index 7707048032..4abc11edf5 100644
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -161,6 +161,9 @@ config HAS_KEXEC
>  config HAS_LLC_COLORING
>  	bool
>  
> +config HAS_PHYSMAP_REMOVE_BATCH
> +	bool
> +
>  config HAS_PIRQ
>  	bool
>  
> diff --git a/xen/common/compat/memory.c b/xen/common/compat/memory.c
> index aff7934549..1461c42df8 100644
> --- a/xen/common/compat/memory.c
> +++ b/xen/common/compat/memory.c
> @@ -344,6 +344,10 @@ int compat_memory_op(unsigned int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>              break;
>          }
>  
> +        case XENMEM_remove_from_physmap_batch:
> +            /* Not available to 32-bit guests. */
> +            return -EOPNOTSUPP;
> +
>          case XENMEM_access_op:
>              if ( copy_from_guest(&cmp.mao, arg, 1) )
>                  return -EFAULT;
> diff --git a/xen/common/memory.c b/xen/common/memory.c
> index 8f4561cd2d..f586648eb9 100644
> --- a/xen/common/memory.c
> +++ b/xen/common/memory.c
> @@ -1160,6 +1160,92 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
>      return 0;
>  }
>  
> +#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
> +/*
> + * Number of entries processed under one p2m write lock.
> + * Entries are staged in per hypercall buffers because the guest handles
> + * cannot be accessed with the p2m lock held: the target may be the caller.
> + * The buffers stay within PAGE_SIZE so that they come from the xmalloc pool:
> + * a vmalloc area is unmapped, and flushed from the TLBs, when it is freed.
> + */
> +#define XENMEM_RFPB_CHUNK 256U
> +
> +static int xenmem_remove_from_physmap_batch(
> +    struct domain *d, const struct xen_remove_from_physmap_batch *xrfpb,
> +    unsigned int extent)
> +{
> +    struct page_info **pages = NULL;
> +    xen_pfn_t *gpfns = NULL;
> +    int *errs = NULL;
> +    unsigned int chunk;
> +    int rc = 0;
> +
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*pages) > PAGE_SIZE);
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*gpfns) > PAGE_SIZE);
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*errs) > PAGE_SIZE);
> +
> +    if ( unlikely(xrfpb->size < extent) )
> +        return -EILSEQ;
> +
> +    if ( unlikely(xrfpb->size == extent) )
> +        return extent ? -EILSEQ : 0;
> +
> +    if ( !guest_handle_subrange_okay(xrfpb->gpfns, extent, xrfpb->size - 1) ||
> +         !guest_handle_subrange_okay(xrfpb->errs, extent, xrfpb->size - 1) )
> +        return -EFAULT;
> +
> +    chunk = min_t(unsigned int, xrfpb->size - extent, XENMEM_RFPB_CHUNK);
> +
> +    pages = xvmalloc_array(struct page_info *, chunk);
> +    gpfns = xvmalloc_array(xen_pfn_t, chunk);
> +    errs = xvmalloc_array(int, chunk);
> +    if ( !pages || !gpfns || !errs )
> +    {
> +        rc = -ENOMEM;
> +        goto out;
> +    }
> +
> +    while ( xrfpb->size > extent )
> +    {
> +        unsigned int n = min_t(unsigned int, xrfpb->size - extent, chunk);
> +
> +        if ( __copy_from_guest_offset(gpfns, xrfpb->gpfns, extent, n) )
> +        {
> +            rc = -EFAULT;
> +            goto out;
> +        }
> +
> +        /*
> +         * The pages are looked up, their mappings removed and the TLBs
> +         * invalidated with the p2m locked, see the helper.
> +         */
> +        guest_physmap_remove_page_batch(d, gpfns, pages, errs, n);
> +
> +        if ( __copy_to_guest_offset(xrfpb->errs, extent, errs, n) )
> +        {
> +            rc = -EFAULT;
> +            goto out;
> +        }
> +
> +        extent += n;
> +
> +        /* Ask for a continuation if there is more work to do. */
> +        if ( xrfpb->size > extent && hypercall_preempt_check() )
> +        {
> +            rc = extent;
> +            goto out;
> +        }
> +    }
> +
> + out:
> +    xvfree(errs);
> +    xvfree(gpfns);
> +    xvfree(pages);
> +
> +    return rc;
> +}
> +#endif /* CONFIG_HAS_PHYSMAP_REMOVE_BATCH */
> +
>  static int construct_memop_from_reservation(
>                 const struct xen_memory_reservation *r,
>                 struct memop_args *a)
> @@ -1800,6 +1886,47 @@ long do_memory_op(unsigned long cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          break;
>      }
>  
> +#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
> +    case XENMEM_remove_from_physmap_batch:
> +    {
> +        struct xen_remove_from_physmap_batch xrfpb;
> +
> +        BUILD_BUG_ON((typeof(xrfpb.size))-1 >
> +                     (UINT_MAX >> MEMOP_EXTENT_SHIFT));
> +
> +        /* Check for malicious or buggy input. */
> +        if ( start_extent != (typeof(xrfpb.size))start_extent )
> +            return -EDOM;
> +
> +        if ( copy_from_guest(&xrfpb, arg, 1) )
> +            return -EFAULT;
> +
> +        d = rcu_lock_domain_by_any_id(xrfpb.domid);
> +        if ( !d )
> +            return -ESRCH;
> +
> +        rc = paging_mode_translate(d)
> +             ? xsm_remove_from_physmap(XSM_TARGET, curr_d, d)
> +             : -EACCES;
> +        if ( !rc )
> +            rc = xenmem_remove_from_physmap_batch(d, &xrfpb, start_extent);
> +        else
> +            ASSERT(rc < 0);
> +
> +        rcu_unlock_domain(d);
> +
> +        if ( rc > 0 )
> +            rc = hypercall_create_continuation(
> +                    __HYPERVISOR_memory_op, "lh",
> +                    op | (rc << MEMOP_EXTENT_SHIFT), arg);
> +
> +        return rc;
> +    }
> +#else
> +    case XENMEM_remove_from_physmap_batch:
> +        return -EOPNOTSUPP;
> +#endif /* CONFIG_HAS_PHYSMAP_REMOVE_BATCH */
> +
>      case XENMEM_access_op:
>          rc = mem_access_memop(cmd, guest_handle_cast(arg, xen_mem_access_op_t));
>          break;
> diff --git a/xen/include/public/memory.h b/xen/include/public/memory.h
> index bd9fc37b52..e545695b6c 100644
> --- a/xen/include/public/memory.h
> +++ b/xen/include/public/memory.h
> @@ -302,6 +302,47 @@ struct xen_remove_from_physmap {
>  typedef struct xen_remove_from_physmap xen_remove_from_physmap_t;
>  DEFINE_XEN_GUEST_HANDLE(xen_remove_from_physmap_t);
>  
> +/*
> + * A batched version of XENMEM_remove_from_physmap: remove several pages from
> + * the guest physical address space of a domain with a single hypercall.
> + * Each entry gets the result XENMEM_remove_from_physmap would have returned.
> + *
> + * The entries are processed in order, a chunk at a time. A chunk is processed
> + * with the p2m of the domain locked, so each entry removes the mapping that
> + * is present at its GPFN when the entry is processed. The interface carries
> + * GPFNs only, it does not check that a mapping is the one the caller saw
> + * earlier, and the chunks are not processed atomically with respect to other
> + * changes of the p2m.
> + *
> + * The return value is 0 if the list was processed, and then errs[] holds the
> + * per entry results, or a negative error. -EOPNOTSUPP is returned where the
> + * operation is not implemented, and callers can fall back to
> + * XENMEM_remove_from_physmap. A hypervisor that predates the operation
> + * returns -ENOSYS, so callers should handle both.
> + * Processing is not transactional: a negative return may follow completed
> + * removals, including a chunk whose result copy failed.
> + *
> + * arg == addr of xen_remove_from_physmap_batch_t.
> + */
> +#define XENMEM_remove_from_physmap_batch 29
> +struct xen_remove_from_physmap_batch {
> +    /* IN */
> +    /* Which domain to change the mapping for. */
> +    domid_t domid;
> +
> +    /* Number of pages to unmap. */
> +    uint16_t size;
> +
> +    /* GPFNs of the current mappings of the pages. */
> +    XEN_GUEST_HANDLE(xen_pfn_t) gpfns;

There is an implicit 4-byte hole here. It is better to make it explicit
by adding "uint32_t pad", which must be zero.

This is what I had in mind:



diff --git a/CHANGELOG.md b/CHANGELOG.md
index 110925bc748f..e161b9c54918 100644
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
index 9b744e50127c..11da9d6a56a6 100644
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
index a39351ede9f8..f926b951d9eb 100644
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
@@ -181,6 +189,114 @@ static inline int p2m_remove_mapping(struct domain *d,
     return rc;
 }
 
+#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
+/*
+ * Most runs of GFNs a batch flushes by range. Each range flush also
+ * invalidates the stage-1 entries of the whole VMID, so with more runs a
+ * single flush of the whole VMID costs less. This bounds the instruction
+ * count; it is not a tuned crossover.
+ */
+#define P2M_BATCH_MAX_RANGE_FLUSHES 16U
+
+/* Index of the last entry of the run of consecutive GFNs starting at @i. */
+static unsigned int p2m_batch_run_end(const xen_pfn_t *gpfns,
+                                      struct page_info *const *pages,
+                                      unsigned int count, unsigned int i)
+{
+    while ( i + 1 < count && pages[i + 1] &&
+            gfn_x(_gfn(gpfns[i])) != ULONG_MAX &&
+            gfn_eq(_gfn(gpfns[i + 1]), gfn_add(_gfn(gpfns[i]), 1)) )
+        i++;
+
+    return i;
+}
+
+void guest_physmap_remove_page_batch(struct domain *d,
+                                     const xen_pfn_t *gpfns,
+                                     struct page_info **pages,
+                                     int *errs,
+                                     unsigned int count)
+{
+    struct p2m_domain *p2m = p2m_get_hostp2m(d);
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
+    }
+
+    /*
+     * Invalidate each run of consecutive entries that may have changed, which
+     * are those that had a page. The range helper selects the TLBI method and
+     * falls back to a full-VMID flush for ranges beyond its limit. An entry
+     * whose removal failed after changing the p2m is included.
+     *
+     * With more runs than P2M_BATCH_MAX_RANGE_FLUSHES, and always on Arm32,
+     * where the range helper flushes the whole VMID whatever the range,
+     * p2m->need_flush stays set and p2m_write_unlock() flushes the whole
+     * VMID once, still before the lock is dropped.
+     */
+    if ( !IS_ENABLED(CONFIG_ARM_32) && p2m->need_flush )
+    {
+        unsigned int runs = 0;
+
+        for ( i = 0; i < count; i++ )
+        {
+            if ( !pages[i] )
+                continue;
+
+            i = p2m_batch_run_end(gpfns, pages, count, i);
+            runs++;
+        }
+
+        if ( runs && runs <= P2M_BATCH_MAX_RANGE_FLUSHES )
+        {
+            for ( i = 0; i < count; i++ )
+            {
+                unsigned int first = i;
+
+                if ( !pages[i] )
+                    continue;
+
+                i = p2m_batch_run_end(gpfns, pages, count, i);
+
+                p2m_force_tlb_flush_range_sync(p2m,
+                                               gfn_to_gaddr(_gfn(gpfns[first])),
+                                               i - first + 1);
+            }
+
+            p2m->need_flush = false;
+        }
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
index 7707048032bd..4abc11edf543 100644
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
index aff7934549e7..1461c42df864 100644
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
index 8f4561cd2dc6..671c791a3d59 100644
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
index bd9fc37b5297..37ccf088763f 100644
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
index 0eb061991283..6fab762554a6 100644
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
2.47.3


