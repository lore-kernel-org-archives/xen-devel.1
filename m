Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9636606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb8OXA4H
Received: from list by lists.xenproject.org with outflank-mailman.1545788.1720839 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAaa-0001YU-CX; Wed, 23 Dec 2026 00:52:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545788.1720839; Wed, 23 Dec 2026 00:52:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAaa-0001YN-8E; Wed, 23 Dec 2026 00:52:20 +0000
Received: by outflank-mailman (input) for mailman id 1545788;
 Wed, 23 Dec 2026 00:52:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAaZ-0001YG-2p
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:52:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAaY-008vSy-G2
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:52:18 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1b05-bab6-0a2a0a5309dd-0a2a450add7c-22
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:52:18 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1b41-f2d2-0a2a450a0019-ac6904fec682-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:52:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 688CD60D7E;
 Wed, 23 Dec 2026 00:52:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080F31F000D9;
 Wed, 23 Dec 2026 00:52:14 +0000 (UTC)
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
	s=k20260515; t=1797987136;
	bh=ePAq+NbXgwK+naUz2vIti6GZRnphZ3tBZddIDZDoUNQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Tb8OXA4HgU0iDCknYVxfoetGm7LU9A0PGkHYCqcczHV+8oLkV9hroYDBLYxONzgEy
	 mEpHuTlPCsIQr51jBEMIQTCCmw23x+EA44quPyWNBES4Mi13ly9z8ywp6nvM9IJ8EO
	 xRNU6QMLiP9xh+d3Pj2HxRrgvdcczN+K/gTUlMpmXsSEZBOmuMC1brD7+sRoYm8lhY
	 RwVdTuQ2/OXjTf9WdnPUNh1zk2QxMuakjrC7BNVGlyXG36bLZPfW3GJmozBuB57/pc
	 82puMmLk7Up4qCkJ+CFVwRR2nfB20hm85hfgEh0tBJqBU0dXwx6dH28Q+sPTc56WN9
	 UwODfVxq9eAPA==
Date: Tue, 22 Dec 2026 16:52:14 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 22/30] xen/arm: Balance Dom0 memory allocation across
 allowed NUMA nodes
In-Reply-To: <20261221112107.338468-23-taka@valinux.co.jp>
Message-ID: <a660e934-1760-057e-dca4-66b0cc0d57a9@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-23-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-4011c0/1797987138-593C4CFC-2446BEFE/0/0
X-purgate-type: clean
X-purgate-size: 17828
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Allocate memory for Domain-0 exclusively from the permitted NUMA nodes.
> When multiple NUMA nodes are available, distribute the allocation in a
> balanced manner across each of these nodes.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - With `dom0_nodes=strict`, if memory cannot be allocated solely from
>   the nodes specified for Dom0, log a warning and fall back to nodes
>   with available memory.
> 
>  xen/arch/arm/domain_build.c | 302 ++++++++++++++++++++++++------------
>  1 file changed, 204 insertions(+), 98 deletions(-)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index a6f9b3c532..c3f766cd4c 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -321,7 +321,13 @@ fail:
>  }
>  
>  /*
> - * This is all pretty horrible.
> + * Allocate NUMA-aware memory for hwdom with 1:1 mapping.
> + *
> + * This function distributes the requested hwdom memory across the allowed
> + * physical NUMA nodes in a balanced manner. It implements a multi-pass
> + * scavenging loop to allow nodes to dynamically back up each other if a
> + * particular node runs out of memory, maintaining a balanced distribution
> + * while ensuring the maximum amount of requested memory is satisfied.
>   *
>   * Requirements:
>   *
> @@ -341,54 +347,42 @@ fail:
>   * 6. We want to have a few largers banks rather than many smaller ones.
>   *
>   * For the first two requirements we need to make sure that the lowest
> - * bank is sufficiently large.
> - *
> - * For convenience we also sort the banks by physical address.
> - *
> - * The memory allocator does not really give us the flexibility to
> - * meet these requirements directly. So instead of proceed as follows:
> + * bank (Bank 0) is sufficiently large to hold all boot modules.
>   *
> - * We first allocate the largest allocation we can as low as we
> - * can. This then becomes the first bank. This bank must be at least
> - * 128MB (or memory size requested for domain if that is smaller).
> + * The memory allocator does not really give us the flexibility to meet
> + * these requirements directly under NUMA topologies. So instead we proceed
> + * as follows:
>   *
> - * Then we start allocating more memory, trying to allocate the
> - * largest possible size and trying smaller sizes until we
> - * successfully allocate something.
> + * We first calculate the total size required for the kernel, ramdisk, and
> + * DTB to establish a safe minimum size constraint for the first bank (Bank 0).
>   *
> - * We then try and insert this memory in to the list of banks. If it
> - * can be merged into an existing bank then this is trivial.
> + * We then enter a multi-pass outer loop that runs until the full memory
> + * request is met. In each pass, we dynamically calculate the target allocation
> + * amount for each remaining active node to ensure a balanced distribution.
>   *
> - * If the new memory is before the first bank (and cannot be merged into it)
> - * and is at least 128M then we allow it, otherwise we give up. Since the
> - * allocator prefers to allocate high addresses first and the first bank has
> - * already been allocated to be as low as possible this likely means we
> - * wouldn't have been able to allocate much more memory anyway.
> - *
> - * Otherwise we insert a new bank. If we've reached MAX_NR_BANKS then
> - * we give up.
> - *
> - * For 32-bit domain we require that the initial allocation for the
> - * first bank is part of the low mem. For 64-bit, the first bank is preferred
> - * to be allocated in the low mem. Then for subsequent allocation, we
> - * initially allocate memory only from low mem. Once that runs out out
> - * (as described above) we allow higher allocations and continue until
> - * that runs out (or we have allocated sufficient hwdom memory).
> + * For the initial chunk (Bank 0), we try to allocate the largest possible size
> + * as low as possible, honoring the 32-bit lowmem/DMA constraints. If it fails
> + * to find lowmem space and the domain is 64-bit, it falls back to highmem
> + * without violating the minimum size needed for the boot modules.
>   */
>  static void __init allocate_memory_11(struct domain *d,
>                                        struct kernel_info *kinfo)
>  {
> -    const unsigned int min_low_order =
> -        get_order_from_bytes(min_t(paddr_t, kinfo->unassigned_mem, MB(128)));
> +    const unsigned int max_chunk_order = get_order_from_bytes(MB(128));
>      const unsigned int min_order = get_order_from_bytes(MB(4));
> +    unsigned int min_bank0_order;
> +    bool is_bank0 = true;
> +    bool exact_node = true;
> +    const struct boot_module *kernel_mod =
> +        boot_module_find_by_kind(BOOTMOD_KERNEL);

This returns the first kernel loaded, which with dom0less may be a
domU's rather than the hwdom's, so Bank 0 gets sized for the wrong
files. Please use kinfo->bd.kernel, and similarly kinfo->bd.initrd
below.

Also, BOOTMOD_FDT is the host DTB, but what goes into Bank 0 is the
DTB Xen generates for the hwdom, which is larger: please use
hwdom_get_fdt_alloc_size().


> +    const struct boot_module *ramdisk_mod =
> +        boot_module_find_by_kind(BOOTMOD_RAMDISK);
> +    const struct boot_module *dtb_mod =
> +        boot_module_find_by_kind(BOOTMOD_FDT);
> +    paddr_t required_size = 0;
> +    nodemask_t exhausted_nodes;
> +    nodemask_t valid_nodes;
>      struct membanks *mem = kernel_info_get_mem(kinfo);
> -    struct page_info *pg;
> -    unsigned int order = get_allocation_size(kinfo->unassigned_mem);
> -    unsigned int i;
> -
> -    bool lowmem = true;
> -    unsigned int lowmem_bitsize = min(32U, arch_get_dma_bitsize());
> -    unsigned int bits;
>  
>      /*
>       * TODO: Implement memory bank allocation when hwdom is not direct
> @@ -403,88 +397,199 @@ static void __init allocate_memory_11(struct domain *d,
>      mem->nr_banks = 0;
>  
>      /*
> -     * First try and allocate the largest thing we can as low as
> -     * possible to be bank 0.
> +     * Calculate the absolute minimum size required to fit the kernel,
> +     * initrd and DTB inside Bank 0
>       */
> -    while ( order >= min_low_order )
> +    if ( kernel_mod )
>      {
> -        for ( bits = order ; bits <= lowmem_bitsize; bits++ )
> -        {
> -            pg = alloc_domheap_pages(d, order, MEMF_bits(bits));
> -            if ( pg != NULL )
> -            {
> -                if ( !insert_11_bank(d, kinfo, pg, order) )
> -                    BUG(); /* Cannot fail for first bank */
> +        paddr_t ksize = kernel_mod->size;
>  
> -                goto got_bank0;
> -            }
> -        }
> -        order--;
> +        /*
> +         * ARM32 hwdom kernels (e.g. self-decompressing zImage) require
> +         * headroom for decompression expansion, whereas ARM64 kernels
> +         * only need headroom for execution space (BSS, page tables, etc.).
> +         * Calculate the estimated memory size required for hwdom.
> +         */
> +        if ( is_32bit_domain(d) )
> +            ksize = max(ksize * 4, ksize + (paddr_t)MB(64));
> +        else
> +            ksize = ksize + MB(64);
> +
> +        required_size += ROUNDUP(ksize, MB(2));
>      }
>  
> -    /* Failed to allocate bank0 in the lowmem region. */
> -    if ( is_32bit_domain(d) )
> -        panic("Unable to allocate first memory bank\n");
> +    if ( ramdisk_mod )
> +        required_size += ROUNDUP(ramdisk_mod->size, PAGE_SIZE);
> +    if ( dtb_mod )
> +        required_size += ROUNDUP(dtb_mod->size, PAGE_SIZE);
>  
> -    /* Try to allocate memory from above the lowmem region */
> -    printk(XENLOG_INFO "No bank has been allocated below %u-bit.\n",
> -           lowmem_bitsize);
> -    lowmem = false;
> +    min_bank0_order = get_order_from_bytes(required_size);
>  
> - got_bank0:
> +    nodes_clear(exhausted_nodes);
> +    nodes_and(valid_nodes, d->node_affinity, node_online_map);
>  
> -    /*
> -     * If we failed to allocate bank0 in the lowmem region,
> -     * continue allocating from above the lowmem and fill in banks.
> -     */
> -    order = get_allocation_size(kinfo->unassigned_mem);
> -    while ( kinfo->unassigned_mem && mem->nr_banks < mem->max_banks )
> +    BUG_ON(nodes_empty(valid_nodes));
> +
> +    while ( kinfo->unassigned_mem > 0 )

The old loop also stopped at mem->nr_banks == mem->max_banks. Without
it, insert_11_bank() maps a chunk into dom0, finds no free bank, and
frees the pages while they are still mapped. Please keep that check.



>      {
> -        pg = alloc_domheap_pages(d, order,
> -                                 lowmem ? MEMF_bits(lowmem_bitsize) : 0);
> -        if ( !pg )
> -        {
> -            order --;
> +        paddr_t last_todo = kinfo->unassigned_mem;
> +        nodemask_t active_nodes;
> +        unsigned int active_nodes_count;
> +        unsigned int nodes_left;
> +        nodeid_t node;
>  
> -            if ( lowmem && order < min_low_order)
> +        /* Filter out exhausted nodes to find active candidates */
> +        nodes_andnot(active_nodes, valid_nodes, exhausted_nodes);
> +        active_nodes_count = nodes_weight(active_nodes);
> +
> +        if ( active_nodes_count == 0 )
> +        {
> +            /*
> +             * If strict node allocation failed to satisfy total memory,
> +             * fallback to non-exact allocation across all available nodes.
> +             */
> +            if ( exact_node )
>              {
> -                D11PRINT("Failed at min_low_order, allow high allocations\n");
> -                order = get_allocation_size(kinfo->unassigned_mem);
> -                lowmem = false;
> +                printk(XENLOG_INFO
> +                       "Hwdom NUMA: Strict node allocation exhausted, falling back to non-exact allocation\n");
> +                exact_node = false;
> +                nodes_clear(exhausted_nodes);
>                  continue;
>              }
> -            if ( order >= min_order )
> -                continue;
>  
> -            /* No more we can do */
> +            printk(XENLOG_WARNING
> +                   "Hwdom NUMA: All specified nodes are completely exhausted\n");
>              break;
>          }
>  
> -        if ( !insert_11_bank(d, kinfo, pg, order) )
> +        nodes_left = active_nodes_count;
> +
> +        /*
> +         * NUMA Node Allocation Balancing Loop.
> +         * To prevent memory allocation from skewing heavily towards a single
> +         * node, we divide the remaining required memory
> +         * (`kinfo->unassigned_mem`) by the remaining number of nodes
> +         * (`nodes_left`) to calculate a target chunk size (`target_per_node`)
> +         * for each node in this pass.
> +         */
> +        for_each_node_mask(node, active_nodes)
>          {
> -            if ( mem->nr_banks == mem->max_banks )
> -                /* Nothing more we can do. */
> -                break;
> +            paddr_t target_per_node;
> +            paddr_t node_todo;
>  
> -            if ( lowmem )
> +            /* Target chunk size per node */
> +            target_per_node = DIV_ROUND_UP(kinfo->unassigned_mem, nodes_left);
> +            target_per_node = DIV_ROUND_UP(target_per_node, MB(128)) * MB(128);
> +
> +            node_todo = min(kinfo->unassigned_mem, target_per_node);
> +
> +            while ( node_todo > 0 )
>              {
> -                D11PRINT("Allocation below bank 0, allow high allocations\n");
> -                order = get_allocation_size(kinfo->unassigned_mem);
> -                lowmem = false;
> -                continue;
> +                struct page_info *pg = NULL;
> +                unsigned int max_order = get_allocation_size(node_todo);
> +                unsigned int order;
> +                paddr_t bank_size;
> +
> +                /*
> +                 * Enforce a maximum chunk cap of 128MB for all allocations
> +                 * except Bank 0
> +                 */
> +                if ( !is_bank0 && max_order > max_chunk_order )
> +                    max_order = max_chunk_order;
> +
> +                for ( order = max_order; order >= min_order; order-- )

When node_todo is below 4MB, max_order < min_order and nothing is
allocated, so e.g. dom0_mem=1026M panics even on a single node.  Please
let a small remainder go below 4MB.

Bank 0 is only tried on the first node. Please try low memory on every
node first, and let Bank 0 reach required_size


> +                {
> +                    unsigned int memflags = MEMF_node(node);
> +
> +                    if ( exact_node )
> +                        memflags |= MEMF_exact_node;
> +
> +                    if ( is_bank0 )
> +                    {
> +                        /*
> +                         * Low-Memory (DMA Zone) Restrictions for Bank 0.
> +                         * 32-bit domains and certain hardware require the
> +                         * first boot memory bank (Bank 0) to reside in
> +                         * low physical memory.
> +                         */
> +                        unsigned int bits;
> +                        const unsigned int lowmem_bitsize =
> +                            arch_get_dma_bitsize();
> +
> +                        for ( bits = order; bits <= lowmem_bitsize; bits++ )
> +                        {
> +                            unsigned int flags = memflags | MEMF_bits(bits);
> +
> +                            pg = alloc_domheap_pages(d, order, flags);
> +                            if ( pg )
> +                                break;
> +                        }
> +
> +                        if ( !pg && order <= min_bank0_order )
> +                        {
> +                            if ( is_32bit_domain(d) )
> +                                panic("Unable to allocate first memory bank below %u-bit\n",
> +                                      lowmem_bitsize);
> +
> +                            /*
> +                             * If low memory cannot satisfy the request, and
> +                             * we ignore the DMA zone constraint as a last
> +                             * resort and attempt allocation from anywhere in
> +                             * physical memory.
> +                             */
> +                            pg = alloc_domheap_pages(d, order, memflags);
> +                        }
> +                    }
> +                    else
> +                    {
> +                        pg = alloc_domheap_pages(d, order, memflags);
> +                    }
> +
> +                    if ( pg )
> +                        break;
> +                }
> +
> +                if ( !pg )
> +                {
> +                    /*
> +                     * No memory can be allocated from this node. Mark this
> +                     * node as exhausted.
> +                     */
> +                    node_set(node, exhausted_nodes);
> +                    break;
> +                }
> +
> +                is_bank0 = false;
> +
> +                if ( !insert_11_bank(d, kinfo, pg, order) )
> +                    break;
> +
> +                bank_size = 1ULL << (PAGE_SHIFT + order);
> +                node_todo -= bank_size;

Bank 0 can be larger than node_todo, which then wraps and the loop
allocates more than requested:

  node_todo -= min(node_todo, bank_size)

>              }
> -            else
> -            {
> -                D11PRINT("Allocation below bank 0\n");
> +
> +            nodes_left--;
> +            if ( kinfo->unassigned_mem == 0 )
>                  break;
> -            }
>          }
>  
>          /*
> -         * Success, next time around try again to get the largest order
> -         * allocation possible.
> +         * Prevent infinite loop if a full pass across all active nodes
> +         * yields zero progress
>           */
> -        order = get_allocation_size(kinfo->unassigned_mem);
> +        if ( kinfo->unassigned_mem == last_todo )
> +        {
> +            if ( exact_node )
> +            {
> +                printk(XENLOG_INFO
> +                       "Dom0 NUMA: Allocation stuck in strict mode, falling back to non-exact allocation\n");
> +                exact_node = false;
> +                nodes_clear(exhausted_nodes);
> +                continue;
> +            }
> +
> +            break;
> +        }
>      }
>  
>      if ( kinfo->unassigned_mem )
> @@ -492,14 +597,15 @@ static void __init allocate_memory_11(struct domain *d,
>          panic("Failed to allocate requested %pd memory. %ldMB unallocated\n",
>                d, (unsigned long)kinfo->unassigned_mem >> 20);
>  
> -    for( i = 0; i < mem->nr_banks; i++ )
> +    for ( unsigned int i = 0; i < mem->nr_banks; i++ )
>      {
> -        printk("BANK[%d] %#"PRIpaddr"-%#"PRIpaddr" (%ldMB)\n",
> +        printk("BANK[%d] %#"PRIpaddr"-%#"PRIpaddr" (%ldMB) NODE:%u\n",
>                 i,
>                 mem->bank[i].start,
>                 mem->bank[i].start + mem->bank[i].size,
>                 /* Don't want format this as PRIpaddr (16 digit hex) */
> -               (unsigned long)(mem->bank[i].size >> 20));
> +               (unsigned long)(mem->bank[i].size >> 20),
> +               get_numa_nodeid(&mem->bank[i]));
>      }
>  }
>  
> -- 
> 2.43.0
> 

