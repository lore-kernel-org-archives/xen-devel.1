Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E280C606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xnhezl3n
Received: from list by lists.xenproject.org with outflank-mailman.1531005.1713572 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFeG-0006CY-B2; Mon, 14 Dec 2026 23:40:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531005.1713572; Mon, 14 Dec 2026 23:40:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFeG-0006C5-8M; Mon, 14 Dec 2026 23:40:04 +0000
Received: by outflank-mailman (input) for mailman id 1531005;
 Mon, 14 Dec 2026 23:40:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdFeF-00063F-L8
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:40:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdFeF-00D5nJ-24
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:40:03 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b207e4b-bab6-0a2a0a5309dd-0a2a450b9626-8
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:40:03 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b207e51-b7e8-0a2a450b0019-aceafc1fda98-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:40:02 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A398545629;
 Mon, 14 Dec 2026 23:40:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC2F1F01D64;
 Mon, 14 Dec 2026 23:39:58 +0000 (UTC)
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
	s=k20260515; t=1797291600;
	bh=G5NYXb/b0RjIO/ZnVQAY/Gx3Stm1L/DXS6VDfwsSYuc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Xnhezl3nYc2aCvfUVJbavPSHlDTTBHCk+tfewKt5YWutpu6K0eNKgKCSLIDVbxV5f
	 OA99MJW0KOJj8gCg4VwYYQshFdTBmLTkWgnAm9qKNqOEdM/8xTZ6XM2e+ROAxlmMsh
	 Bsd5fUPoodwGMnSRWidVyFL220XcAkJneJJm/C3x46lSX3Dwmz91RE8+9JFeqrM4O7
	 iF+objnk7DIuUoEmAuDpi7KZmgMCvlqRVlwpyc+hah5l/OcJi/cpLDa/njTLd3gDGy
	 Y4BsbAZPOWP+L+sZW7uthmlatJKkrip2b9KH5P3kMUEdcDFFK0ebmegb5iFdXt4Nko
	 VLqqOwhWI6jIw==
Date: Mon, 14 Dec 2026 15:39:57 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, Haseeb Ashraf <haseeb.ashraf@siemens.com>, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, michal.orzel@amd.com, 
    jbeulich@suse.com, julien@xen.org, roger@xenproject.org, 
    sstabellini@kernel.org, bertrand.marquis@arm.com, 
    Volodymyr_Babchuk@epam.com
Subject: Re: [XEN][PATCH v6 2/2] xen/memory: copy add_to_physmap batch entries
 in bulk
In-Reply-To: <20261213141537.510757-3-haseebashraf091@gmail.com>
Message-ID: <0268ef7c-eac4-7877-65b4-966001d384a0@kernel.org>
References: <cover.1795336377.git.haseebashraf091@gmail.com> <20261213141537.510757-1-haseebashraf091@gmail.com> <20261213141537.510757-3-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797291603-18ECE9EA-1FA9E387/0/0
X-purgate-type: clean
X-purgate-size: 5498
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
> xenmem_add_to_physmap_batch() copies two inputs and one result for
> every entry. Copy a chunk of entries at a time instead: stage the inputs
> of the chunk, handle its entries in order, then copy their results back
> in bulk.
> 
> The chunk size is the new XENMEM_ATPB_CHUNK option, from 1 to 128,
> configurable with EXPERT. It defaults to 128 on Arm and to one
> elsewhere; with one entry the guest copies, processing and preemption
> checks keep their original order. At 128 entries the buffers use 2.5 KiB
> of stack on Arm64.

NIT: xen_ulong_t and xen_pfn_t are 64-bit on Arm32 too, so we can say it
is 2.5 KiB on borh Arm32 and Arm64.


> Guest copies are costly when Xen runs nested: on Arm each one translates
> the guest address with an AT instruction, which traps to the outer
> hypervisor. In a nested test (Xen under KVM on AmpereOne), a 128-entry
> call that maps 128 pages took 2067 us with a chunk of one entry and 128
> us with 128. See the cover letter.
> 
> With more than one entry per chunk, the results are copied after the
> entries are handled. EFAULT is not transactional, and the order of
> partial copies and of overlapping buffers differs from the
> element-at-a-time implementation.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> This patch is optional: it is independent of patch 1 and can be dropped
> without affecting it.
> 
> Changes in v6:
> - Make the chunk size a Kconfig option, 128 on Arm and one elsewhere
>   (Jan Beulich).
> 
>  xen/common/Kconfig  | 12 ++++++++++
>  xen/common/memory.c | 55 ++++++++++++++++++++++++++++++++-------------
>  2 files changed, 52 insertions(+), 15 deletions(-)
> 
> diff --git a/xen/common/Kconfig b/xen/common/Kconfig
> index 4abc11edf5..e4273877f0 100644
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -29,6 +29,18 @@ config DOM0LESS_BOOT
>  config DOMAIN_BUILD_HELPERS
>  	bool
>  
> +config XENMEM_ATPB_CHUNK
> +	int "Add-to-physmap batch copy chunk size" if EXPERT
> +	range 1 128
> +	default 128 if ARM
> +	default 1
> +	help
> +	  Number of entries copied at a time by XENMEM_add_to_physmap_batch.
> +	  A value of 1 retains the original per-entry copy and preemption
> +	  order. On Arm, larger values can reduce guest-copy overhead by
> +	  copying more entries at once, at the expense of increased stack
> +	  usage. At 128 entries the buffers use 2.5 KiB on 64-bit Xen.
> +
>  config GRANT_TABLE
>  	bool "Grant table support" if EXPERT
>  	default y
> diff --git a/xen/common/memory.c b/xen/common/memory.c
> index f586648eb9..f2081c6858 100644
> --- a/xen/common/memory.c
> +++ b/xen/common/memory.c
> @@ -1133,27 +1133,52 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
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
> +        xen_ulong_t idxs[CONFIG_XENMEM_ATPB_CHUNK];
> +        xen_pfn_t gpfns[CONFIG_XENMEM_ATPB_CHUNK];
> +        int errs[CONFIG_XENMEM_ATPB_CHUNK];
> +        unsigned int n = min_t(unsigned int, xatpb->size - extent,
> +                               CONFIG_XENMEM_ATPB_CHUNK);
> +        unsigned int i;
> +        bool preempt = false;
> +        int rc = 0;
> +
> +        if ( unlikely(__copy_from_guest_offset(idxs, xatpb->idxs,
> +                                               extent, n)) ||
> +             unlikely(__copy_from_guest_offset(gpfns, xatpb->gpfns,
> +                                               extent, n)) )
>              return -EFAULT;
>  
> -        if ( gfn_eq(_gfn(gpfn), INVALID_GFN) )
> -            return -EINVAL;
> +        for ( i = 0; i < n; i++ )
> +        {
> +            if ( gfn_eq(_gfn(gpfns[i]), INVALID_GFN) )
> +            {
> +                rc = -EINVAL;
> +                break;
> +            }
> +
> +            errs[i] = xenmem_add_to_physmap_one(d, xatpb->space, extra,
> +                                                idxs[i], _gfn(gpfns[i]));
>  
> -        rc = xenmem_add_to_physmap_one(d, xatpb->space, extra,
> -                                       idx, _gfn(gpfn));
> +            if ( i + 1 < n && hypercall_preempt_check() )
> +            {
> +                preempt = true;
> +                i++;
> +                break;
> +            }
> +        }
>  
> -        if ( unlikely(__copy_to_guest_offset(xatpb->errs, extent, &rc, 1)) )
> +        /* i entries have a result. */
> +        if ( (i != 0U) &&
> +             unlikely(__copy_to_guest_offset(xatpb->errs, extent, errs, i)) )
>              return -EFAULT;
>  
> -        /* Check for continuation if it's not the last iteration. */
> -        if ( xatpb->size > ++extent && hypercall_preempt_check() )
> +        extent += i;
> +
> +        if ( rc != 0 )
> +            return rc;
> +
> +        if ( preempt ||
> +             (xatpb->size > extent && hypercall_preempt_check()) )
>              return extent;
>      }
>  
> -- 
> 2.43.0
> 

