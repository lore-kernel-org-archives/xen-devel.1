Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59612606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aw3nR/0S
Received: from list by lists.xenproject.org with outflank-mailman.1538620.1717645 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeKFG-0008B3-B3; Thu, 17 Dec 2026 22:46:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538620.1717645; Thu, 17 Dec 2026 22:46:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeKFG-0008Aw-8B; Thu, 17 Dec 2026 22:46:42 +0000
Received: by outflank-mailman (input) for mailman id 1538620;
 Thu, 17 Dec 2026 22:46:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeKFE-0008Aq-Ms
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 22:46:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeKFE-00Ciiu-3o
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 23:46:40 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b246640-8faa-0a2a0a5109dd-0a2a4506ec4a-16
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 23:46:39 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b24664e-195a-0a2a45060019-aceafc1f8970-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 23:46:39 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7664B412E9;
 Thu, 17 Dec 2026 22:46:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31AB01F000D9;
 Thu, 17 Dec 2026 22:46:35 +0000 (UTC)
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
	s=k20260515; t=1797547597;
	bh=tVePmvDmWLfcwsHkD/iupiFJS6vK/kP7z+Pk4hyteqA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Aw3nR/0StXyejrgDcQh67cq/VQdM0zTm+PibxNcpQseoPw6DcCLY8Y28CyacYcrHm
	 Ene5H2B0bbdBFtR+kdtCuJMZ8roUf9tc2KQEQyuDXxzn6IrLw1CTX5J72quFa3dpWW
	 6GTRBQ1n+Msk8ewHs9s37rCn4ekpWSbZgZ85/UBKcdeIrM2eMjCXpCR/s1phFVlFvZ
	 cjKflZJhW/Qi2Q9+eqgLZcdajvMnLqRa1l5MjZT14v1OpQKdrt9BgiiJkqKaFTIDpH
	 BWfHKFsUqkhaRjyqmaYK8+5BYSKxFPeDSIald6jqLohEKjxjDiLrykBK7jsYWj2Olj
	 y637fNnCfdMFw==
Date: Thu, 17 Dec 2026 14:46:28 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, haseeb.ashraf@siemens.com, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com, 
    roger@xenproject.org, oleksii.kurochko@gmail.com, 
    community.manager@xenproject.org, dpsmith@apertussolutions.com
Subject: Re: [XEN][PATCH v8 1/3] xen/memory: add
 XENMEM_remove_from_physmap_batch
In-Reply-To: <20261217075036.173978-2-haseebashraf091@gmail.com>
Message-ID: <9e2e8b82-ceee-1d20-3095-643133ca6b59@kernel.org>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com> <20261217075036.173978-1-haseebashraf091@gmail.com> <20261217075036.173978-2-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797547599-FC60277B-24F562C1/0/0
X-purgate-type: clean
X-purgate-size: 20635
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
> Removing guest pages one per hypercall costs a p2m lock round trip and
> a TLB invalidation per page. This is expensive when Xen runs under
> another hypervisor, where invalidations trap, and it prevents use of
> range TLBI.
> 
> Add XENMEM_remove_from_physmap_batch to remove several pages from a
> domain with one hypercall. Each entry receives the result of
> XENMEM_remove_from_physmap. As with XENMEM_add_to_physmap_batch,
> errors are reported per entry in errs[] and the operation is not
> transactional, so -EFAULT can follow removals that completed. Entries
> are staged on the stack in chunks of up to 128, and the hypercall can
> be preempted between chunks.
> 
> On Arm, each chunk is looked up, referenced and unmapped under one p2m
> write lock; a missing or duplicate GFN gives -ENOENT. With
> FEAT_TLBIRANGE, and on Arm32 where the range helper flushes the whole
> VMID, the range from the lowest to the highest removed GFN is then
> invalidated with one call of the range helper. A chunk thus costs one
> stage-1 invalidation and at most four range operations, however the
> GFNs are spread. Without FEAT_TLBIRANGE a range costs one TLBI per
> page, also for the pages that were not removed, so each page is
> invalidated right after its removal, as XENMEM_remove_from_physmap
> does. The page references are dropped after the invalidation.
> p2m_get_page_from_gfn() gets a variant for callers holding the p2m
> lock.

I think the commit message needs an update.


> The interface includes a zero-required padding field. Architectures
> that do not select HAS_PHYSMAP_REMOVE_BATCH return -EOPNOTSUPP; older
> hypervisors return -ENOSYS. The XSM check matches single-page removal.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> ---
> Changes in v8:
> - Without FEAT_TLBIRANGE, invalidate each page right after its removal,
>   as XENMEM_remove_from_physmap does, instead of one range over the
>   span, which costs one TLBI per page of the span. Keep the single range
>   call with FEAT_TLBIRANGE and on Arm32 (Stefano Stabellini).
> - Stage the entries on the stack, in chunks of 128, instead of three
>   runtime allocations, and keep the page references inside
>   guest_physmap_remove_page_batch(), so that its interface no longer
>   has a pages[] argument (Jan Beulich).
> - Let compat guests reach do_memory_op() with a case label next to
>   the other pass-through operations, instead of a case of their own
>   (Jan Beulich).
> - Use one case label and IS_ENABLED() in do_memory_op(), so that the
>   code is parsed on all architectures (Jan Beulich).
> - Rename the field size to nr_gpfns (Jan Beulich).
> 
> Changes in v7:
> - Invalidate the range from the lowest to the highest removed GFN with
>   one call of the range helper, instead of one call per run of GFNs
>   (Stefano Stabellini).
> - Add a zero-required padding field to the interface (Stefano
>   Stabellini).
> - State in CHANGELOG.md that Arm with an MPU returns -EOPNOTSUPP
>   (Stefano Stabellini).
> 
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
>  CHANGELOG.md                 |    4 ++
>  xen/arch/arm/Kconfig         |    1 
>  xen/arch/arm/p2m.c           |  111 ++++++++++++++++++++++++++++++++++++++----
>  xen/common/Kconfig           |    3 +
>  xen/common/compat/memory.c   |    2 +
>  xen/common/memory.c          |   92 +++++++++++++++++++++++++++++++++++
>  xen/include/public/memory.h  |   46 +++++++++++++++++
>  xen/include/xen/p2m-common.h |   18 +++++++
>  8 files changed, 266 insertions(+), 11 deletions(-)
> 
> diff --git a/CHANGELOG.md b/CHANGELOG.md
> index 110925bc74..e161b9c549 100644
> --- a/CHANGELOG.md
> +++ b/CHANGELOG.md
> @@ -25,6 +25,10 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
>  ### Added
>   - On Arm:
>     - R-Car Gen5 PCI host controller support.
> +   - XENMEM_remove_from_physmap_batch, which removes several pages from the
> +     physical address space of a domain with one hypercall, instead of one
> +     hypercall per page. Arm with an MPU and other architectures return
> +     -EOPNOTSUPP for it.
>  
>  ### Removed
>   - On Arm:
> diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
> index b9c5c40678..7ad676940b 100644
> --- a/xen/arch/arm/Kconfig
> +++ b/xen/arch/arm/Kconfig
> @@ -85,6 +85,7 @@ config MMU
>  	bool "MMU"
>  	select ARCH_PAGING_MEMPOOL
>  	select HAS_LLC_COLORING if !NUMA && ARM_64
> +	select HAS_PHYSMAP_REMOVE_BATCH
>  	select HAS_PMAP
>  	select HAS_VMAP
>  	select HAS_PASSTHROUGH
> diff --git a/xen/arch/arm/p2m.c b/xen/arch/arm/p2m.c
> index a39351ede9..72f550577b 100644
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
> @@ -181,6 +189,89 @@ static inline int p2m_remove_mapping(struct domain *d,
>      return rc;
>  }
>  
> +#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
> +void guest_physmap_remove_page_batch(struct domain *d,
> +                                     const xen_pfn_t *gpfns,
> +                                     int *errs,
> +                                     unsigned int count)
> +{
> +    struct p2m_domain *p2m = p2m_get_hostp2m(d);
> +    struct page_info *pages[XENMEM_RFPB_CHUNK];
> +    /*
> +     * Range operations, and the whole-VMID flush of Arm32, cost the same for
> +     * any range, so one call covers the batch. Otherwise the cost is a TLBI
> +     * per page of the range, also for pages that were not removed, so each
> +     * page is invalidated right after its removal, as for a single removal.
> +     */
> +    const bool flush_span = IS_ENABLED(CONFIG_ARM_32) ||
> +                            cpus_have_const_cap(ARM64_HAS_TLBI_RANGE);
> +    gfn_t lowest = INVALID_GFN, highest = _gfn(0);
> +    unsigned int i;
> +
> +    ASSERT(count <= XENMEM_RFPB_CHUNK);
> +
> +    p2m_write_lock(p2m);
> +
> +    /* A flush that is still pending covers more than this batch. */

I think this would be better:

* p2m_write_unlock() flushes, so nothing should be pending. Flush
* anyway, as the flush below only covers the entries of this batch.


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
> +
> +        if ( flush_span )
> +        {
> +            /* The entry may have changed, even if its removal failed. */
> +            lowest = gfn_min(lowest, _gfn(gpfns[i]));
> +            highest = gfn_max(highest, _gfn(gpfns[i]));
> +        }
> +        else if ( p2m->need_flush )
> +        {
> +            p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(_gfn(gpfns[i])),
> +                                           1);
> +            p2m->need_flush = false;
> +        }
> +    }
> +
> +    /*
> +     * With range operations, invalidate with one call the range from the
> +     * lowest to the highest GFN that may have changed, which are those that
> +     * had a page. The GFNs in between are invalidated too, which is
> +     * harmless. The range helper selects the method: range TLBI, or a
> +     * full-VMID flush beyond its limit and on Arm32.

Needs an update:

The range helper selects the method: range TLBI, or a flush of the whole
VMID on Arm32 and for a range larger than TLBI_RANGE_MAX_PAGES (8 GiB).

With these few updates:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>



> +     */
> +    if ( flush_span && p2m->need_flush )
> +    {
> +        ASSERT(gfn_x(lowest) <= gfn_x(highest));
> +
> +        p2m_force_tlb_flush_range_sync(p2m, gfn_to_gaddr(lowest),
> +                                       gfn_x(highest) - gfn_x(lowest) + 1);
> +        p2m->need_flush = false;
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
> index a619f2cef1..e687b59e8f 100644
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -152,6 +152,9 @@ config HAS_KEXEC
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
> index 2ec3a3a1db..54adae70b7 100644
> --- a/xen/common/compat/memory.c
> +++ b/xen/common/compat/memory.c
> @@ -246,6 +246,7 @@ int compat_memory_op(unsigned int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          case XENMEM_maximum_reservation:
>          case XENMEM_maximum_gpfn:
>          case XENMEM_maximum_ram_page:
> +        case XENMEM_remove_from_physmap_batch:
>              nat.hnd = arg;
>              break;
>  
> @@ -603,6 +604,7 @@ int compat_memory_op(unsigned int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          case XENMEM_maximum_gpfn:
>          case XENMEM_add_to_physmap:
>          case XENMEM_remove_from_physmap:
> +        case XENMEM_remove_from_physmap_batch:
>          case XENMEM_access_op:
>              break;
>  
> diff --git a/xen/common/memory.c b/xen/common/memory.c
> index 4afa2271b7..5d55567c86 100644
> --- a/xen/common/memory.c
> +++ b/xen/common/memory.c
> @@ -1147,6 +1147,56 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
>      return 0;
>  }
>  
> +static int xenmem_remove_from_physmap_batch(
> +    struct domain *d, const struct xen_remove_from_physmap_batch *xrfpb,
> +    unsigned int extent)
> +{
> +    /*
> +     * Entries are staged in per hypercall buffers because the guest handles
> +     * cannot be accessed with the p2m lock held: the target may be the caller.
> +     */
> +    xen_pfn_t gpfns[XENMEM_RFPB_CHUNK];
> +    int errs[XENMEM_RFPB_CHUNK];
> +
> +    if ( unlikely(xrfpb->nr_gpfns < extent) )
> +        return -EILSEQ;
> +
> +    if ( unlikely(xrfpb->nr_gpfns == extent) )
> +        return extent ? -EILSEQ : 0;
> +
> +    if ( !guest_handle_subrange_okay(xrfpb->gpfns, extent,
> +                                     xrfpb->nr_gpfns - 1) ||
> +         !guest_handle_subrange_okay(xrfpb->errs, extent,
> +                                     xrfpb->nr_gpfns - 1) )
> +        return -EFAULT;
> +
> +    while ( xrfpb->nr_gpfns > extent )
> +    {
> +        unsigned int n = min_t(unsigned int, xrfpb->nr_gpfns - extent,
> +                               XENMEM_RFPB_CHUNK);
> +
> +        if ( __copy_from_guest_offset(gpfns, xrfpb->gpfns, extent, n) )
> +            return -EFAULT;
> +
> +        /*
> +         * The pages are looked up, their mappings removed and the TLBs
> +         * invalidated with the p2m locked, see the helper.
> +         */
> +        guest_physmap_remove_page_batch(d, gpfns, errs, n);
> +
> +        if ( __copy_to_guest_offset(xrfpb->errs, extent, errs, n) )
> +            return -EFAULT;
> +
> +        extent += n;
> +
> +        /* Ask for a continuation if there is more work to do. */
> +        if ( xrfpb->nr_gpfns > extent && hypercall_preempt_check() )
> +            return extent;
> +    }
> +
> +    return 0;
> +}
> +
>  static int construct_memop_from_reservation(
>                 const struct xen_memory_reservation *r,
>                 struct memop_args *a)
> @@ -1787,6 +1837,48 @@ long do_memory_op(unsigned long cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          break;
>      }
>  
> +    case XENMEM_remove_from_physmap_batch:
> +    {
> +        struct xen_remove_from_physmap_batch xrfpb;
> +
> +        if ( !IS_ENABLED(CONFIG_HAS_PHYSMAP_REMOVE_BATCH) )
> +            return -EOPNOTSUPP;
> +
> +        BUILD_BUG_ON((typeof(xrfpb.nr_gpfns))-1 >
> +                     (UINT_MAX >> MEMOP_EXTENT_SHIFT));
> +
> +        /* Check for malicious or buggy input. */
> +        if ( start_extent != (typeof(xrfpb.nr_gpfns))start_extent )
> +            return -EDOM;
> +
> +        if ( copy_from_guest(&xrfpb, arg, 1) )
> +            return -EFAULT;
> +
> +        if ( xrfpb.pad )
> +            return -EINVAL;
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
> +
>      case XENMEM_access_op:
>          rc = mem_access_memop(cmd, guest_handle_cast(arg, xen_mem_access_op_t));
>          break;
> diff --git a/xen/include/public/memory.h b/xen/include/public/memory.h
> index bd9fc37b52..fc1993bb0d 100644
> --- a/xen/include/public/memory.h
> +++ b/xen/include/public/memory.h
> @@ -302,6 +302,50 @@ struct xen_remove_from_physmap {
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
> +    /* Number of entries in gpfns[] and errs[]. */
> +    uint16_t nr_gpfns;
> +
> +    /* Must be zero. */
> +    uint32_t pad;
> +
> +    /* GPFNs of the current mappings of the pages. */
> +    XEN_GUEST_HANDLE(xen_pfn_t) gpfns;
> +
> +    /* OUT */
> +    /* Per entry error code, 0 on success. */
> +    XEN_GUEST_HANDLE(int) errs;
> +};
> +typedef struct xen_remove_from_physmap_batch xen_remove_from_physmap_batch_t;
> +DEFINE_XEN_GUEST_HANDLE(xen_remove_from_physmap_batch_t);
> +
>  /*** REMOVED ***/
>  /*#define XENMEM_translate_gpfn_list  8*/
>  
> @@ -740,7 +784,7 @@ struct xen_vnuma_topology_info {
>  typedef struct xen_vnuma_topology_info xen_vnuma_topology_info_t;
>  DEFINE_XEN_GUEST_HANDLE(xen_vnuma_topology_info_t);
>  
> -/* Next available subop number is 29 */
> +/* Next available subop number is 30 */
>  
>  #endif /* __XEN_PUBLIC_MEMORY_H__ */
>  
> diff --git a/xen/include/xen/p2m-common.h b/xen/include/xen/p2m-common.h
> index 0eb0619912..6a389e8201 100644
> --- a/xen/include/xen/p2m-common.h
> +++ b/xen/include/xen/p2m-common.h
> @@ -12,6 +12,24 @@ int __must_check
>  guest_physmap_remove_page(struct domain *d, gfn_t gfn, mfn_t mfn,
>                            unsigned int page_order);
>  
> +/* Maximum number of entries of one guest_physmap_remove_page_batch() call. */
> +#define XENMEM_RFPB_CHUNK 128U
> +
> +/*
> + * Remove a batch of pages from a domain's p2m table.
> + *
> + * gpfns[] lists the frames, at most XENMEM_RFPB_CHUNK. For each of them,
> + * in order, the page that is mapped there is looked up and its mapping
> + * removed, with the p2m write lock held all along. errs[] receives a result
> + * per entry, -ENOENT if there is no page. The TLBs are invalidated before the
> + * lock is dropped, and the references taken on the pages are dropped after
> + * that, before this returns.
> + */
> +void guest_physmap_remove_page_batch(struct domain *d,
> +                                     const xen_pfn_t *gpfns,
> +                                     int *errs,
> +                                     unsigned int count);
> +
>  /* Map MMIO regions in the p2m: start_gfn and nr describe the range in
>   *  * the guest physical address space to map, starting from the machine
>   *   * frame number mfn. */
> 

