Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0124B606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDO1k2dN
Received: from list by lists.xenproject.org with outflank-mailman.1538644.1717680 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeKPX-0003Dv-Mb; Thu, 17 Dec 2026 22:57:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538644.1717680; Thu, 17 Dec 2026 22:57:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeKPX-0003Do-Jg; Thu, 17 Dec 2026 22:57:19 +0000
Received: by outflank-mailman (input) for mailman id 1538644;
 Thu, 17 Dec 2026 22:57:18 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeKPW-0003De-E9
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 22:57:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeKPV-007qTS-Qv
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 23:57:17 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2468b4-2eae-0a2a0a5409dd-0a2a450ab402-18
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 23:57:17 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2468cc-f2d2-0a2a450a0019-aceafc1f9118-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 23:57:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5B85845AAC;
 Thu, 17 Dec 2026 22:57:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DFDA1F000D9;
 Thu, 17 Dec 2026 22:57:13 +0000 (UTC)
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
	s=k20260515; t=1797548235;
	bh=tcs82/VuLn5RiubWfT3Cu7W8eMVxFjNgk9WVoOtzDWs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=GDO1k2dNCSSdsoYrTKvXa5m0CCHO6PUl0/H5UyIP8Z2c0tvnwk7tDAi/gljxRf1jw
	 yBeBjeuLyDKCT+3pxL/ZTcStR5mQTSlhe8K4Jk9tmcEwtFdCJMo36RHY7xsBD0voSl
	 d2BoPg9W3YJtKOc+fCig0KF4DMkFEYVWEkWxcHK8BtntHGiclqA/3N7NO8sp7KxHNt
	 9Hv9JkWbDpk/QVwQaiWLzeWhhOP+sEevx3f01bYcC/FiMEVJFKUQFvb/BTjSJleQgg
	 qefkPeiuse1xnXxuYF56+gYnjOUKryB0EsMznQkLPA0jrImufkoUufzTqzvMY82QZZ
	 9+6dd4pUUN2XA==
Date: Thu, 17 Dec 2026 14:57:12 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, haseeb.ashraf@siemens.com, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com, 
    roger@xenproject.org, oleksii.kurochko@gmail.com, 
    community.manager@xenproject.org, dpsmith@apertussolutions.com
Subject: Re: [XEN][PATCH v8 3/3] xen/memory: bulk-copy add_to_physmap batch
 entries
In-Reply-To: <20261217075036.173978-4-haseebashraf091@gmail.com>
Message-ID: <17d34df1-8907-c29f-ce56-010cbdc5f2ab@kernel.org>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com> <20261217075036.173978-1-haseebashraf091@gmail.com> <20261217075036.173978-4-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-4011c0/1797548237-595C3CFC-D98463BB/0/0
X-purgate-type: clean
X-purgate-size: 6189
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
> xenmem_add_to_physmap_batch() copies two inputs and one result for every
> entry. Copy a chunk at a time instead: stage the chunk inputs, process
> its entries in order, then copy the results back in bulk.
> 
> The XENMEM_ATPB_CHUNK option controls the chunk size from 1 to 128. It
> defaults to one, where the guest copies, processing and preemption
> checks retain their original order. At 128 entries, the buffers use
> 2 KiB of stack.
> 
> Guest copies are costly when Xen runs nested: on Arm each one translates
> the guest address with an AT instruction, which traps to the outer
> hypervisor. In a nested test (Xen under KVM on AmpereOne), a 128-entry
> call that maps 128 pages took 2067 us with a chunk of one entry and 128
> us with 128 (medians of five runs of 1,000 calls).
> 
> With more than one entry per chunk, results are copied after the entries
> are handled. EFAULT is not transactional, and partial-copy ordering and
> overlapping-buffer behavior differ from the element-at-a-time
> implementation.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> ---
> Changes in v8:
> - Default the chunk size to one on all architectures, as the batching
>   helps mostly the nested case and the corner cases differ (Jan Beulich).
> - Share the space of errs[] with idxs[], which reduces the stack use at
>   128 entries to 2 KiB (Jan Beulich).
> - Increment i once in the loop, and drop the test for zero entries with
>   its U suffix, which is not needed any more (Jan Beulich).
> - Drop the INVALID_GFN check instead of keeping it in the loop:
>   xenmem_add_to_physmap_one() fails such an entry on its own, with
>   -EINVAL as the result of that entry (Jan Beulich).
> - Drop Stefano Stabellini's Reviewed-by, as the patch changed.
> 
> Changes in v7:
> - Correct the stack-use note: 2.5 KiB applied to both Arm32 and Arm64
>   (Stefano Stabellini).
> - Add Stefano's Reviewed-by.
> 
> Changes in v6:
> - Make the chunk size a Kconfig option, 128 on Arm and one elsewhere
>   (Jan Beulich).
> 
>  xen/common/Kconfig  | 12 +++++++++++
>  xen/common/memory.c | 50 +++++++++++++++++++++++++++++++--------------
>  2 files changed, 47 insertions(+), 15 deletions(-)
> 
> diff --git a/xen/common/Kconfig b/xen/common/Kconfig
> index e687b59e8f..cecc65cb59 100644
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -29,6 +29,18 @@ config DOM0LESS_BOOT
>  config DOMAIN_BUILD_HELPERS
>  	bool
>  
> +config XENMEM_ATPB_CHUNK
> +	int "Add-to-physmap batch copy chunk size" if EXPERT
> +	range 1 128
> +	default 1
> +	help
> +	  Number of entries copied at a time by XENMEM_add_to_physmap_batch.
> +	  A value of 1 retains the original per-entry copy and preemption
> +	  order. Larger values can reduce guest-copy overhead, for example
> +	  when Xen runs nested, by copying more entries at once, at the
> +	  expense of increased stack usage. At 128 entries the buffers use
> +	  2 KiB.
> +
>  config GRANT_TABLE
>  	bool "Grant table support" if EXPERT
>  	default y
> diff --git a/xen/common/memory.c b/xen/common/memory.c
> index 141a39b11a..45996fd294 100644
> --- a/xen/common/memory.c
> +++ b/xen/common/memory.c
> @@ -1120,27 +1120,47 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
>  
>      while ( xatpb->size > extent )
>      {
> -        xen_ulong_t idx;
> -        xen_pfn_t gpfn;
> -        int rc;
> -
> -        if ( unlikely(__copy_from_guest_offset(&idx, xatpb->idxs,
> -                                               extent, 1)) ||
> -             unlikely(__copy_from_guest_offset(&gpfn, xatpb->gpfns,
> -                                               extent, 1)) )
> +        /*
> +         * errs[i] is stored once idxs[i] has been used, and shares its space.
> +         */
> +        union {
> +            xen_ulong_t idxs[CONFIG_XENMEM_ATPB_CHUNK];
> +            int errs[CONFIG_XENMEM_ATPB_CHUNK];
> +        } u;
> +        xen_pfn_t gpfns[CONFIG_XENMEM_ATPB_CHUNK];
> +        unsigned int n = min_t(unsigned int, xatpb->size - extent,
> +                               CONFIG_XENMEM_ATPB_CHUNK);
> +        unsigned int i;
> +        bool preempt = false;
> +
> +        if ( unlikely(__copy_from_guest_offset(u.idxs, xatpb->idxs,
> +                                               extent, n)) ||
> +             unlikely(__copy_from_guest_offset(gpfns, xatpb->gpfns,
> +                                               extent, n)) )
>              return -EFAULT;
>  
> -        if ( gfn_eq(_gfn(gpfn), INVALID_GFN) )
> -            return -EINVAL;

This check is important: gnttab_map_frame_begin() relies on it, with an
ASSERT_UNREACHABLE() for INVALID_GFN. Without it, any guest that calls
XENMEM_add_to_physmap_batch on itself with XENMAPSPACE_grant_table and
gpfns[0] = ~0 crashes a debug build.



> +        for ( i = 0; i < n; )
> +        {
> +            u.errs[i] = xenmem_add_to_physmap_one(d, xatpb->space, extra,
> +                                                  u.idxs[i], _gfn(gpfns[i]));
> +            i++;
>  
> -        rc = xenmem_add_to_physmap_one(d, xatpb->space, extra,
> -                                       idx, _gfn(gpfn));
> +            /* Check for continuation if it's not the last iteration. */
> +            if ( i < n && hypercall_preempt_check() )
> +            {
> +                preempt = true;
> +                break;
> +            }
> +        }
>  
> -        if ( unlikely(__copy_to_guest_offset(xatpb->errs, extent, &rc, 1)) )
> +        /* i entries have a result. */
> +        if ( unlikely(__copy_to_guest_offset(xatpb->errs, extent, u.errs, i)) )
>              return -EFAULT;
>  
> -        /* Check for continuation if it's not the last iteration. */
> -        if ( xatpb->size > ++extent && hypercall_preempt_check() )
> +        extent += i;
> +
> +        if ( preempt ||
> +             (xatpb->size > extent && hypercall_preempt_check()) )
>              return extent;
>      }
>  
> -- 
> 2.43.0
> 

