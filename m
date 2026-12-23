Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B503606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cApy8vyN
Received: from list by lists.xenproject.org with outflank-mailman.1545955.1721089 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCEm-0004XE-HL; Wed, 23 Dec 2026 02:37:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545955.1721089; Wed, 23 Dec 2026 02:37:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCEm-0004X7-EY; Wed, 23 Dec 2026 02:37:56 +0000
Received: by outflank-mailman (input) for mailman id 1545955;
 Wed, 23 Dec 2026 02:37:55 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgCEl-0004X1-NY
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:37:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgCEl-0097me-4N
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:37:55 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b33e7-e002-0a2a0a5209dd-0a2a45069de6-4
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:37:55 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b3401-195a-0a2a45060019-ac6904feb9fc-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:37:54 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 712A5609E0;
 Wed, 23 Dec 2026 02:37:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A82E1F000D9;
 Wed, 23 Dec 2026 02:37:51 +0000 (UTC)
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
	s=k20260515; t=1797993473;
	bh=1OVQaCi39M5exv3Z6eJwXNWgnC+I14nrn7/fqNzMtVo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=cApy8vyN7TyRg3fQXWn4yqoDTkM3Edw8yV6ck7Nf38FM7ZLDroMrm08XsbZy9ZoMD
	 Z3TwMyhd7/KdlIJMjCnBbt+wiw+zpyA9BShu+aS07tVoHrMND8FTKA12RFI8o6IPrI
	 5KR6w9T23t+2EJwlpx0HjGfte33EnPoYJQzhgVLdlV+xBtOOR7K5ixeYy0QodTNeWs
	 qKnxDsc5nTW6kPfm7IfTzHnG3tNIt09crZgwNVo/Qcm1eDilM3xLOeTPBQCTyu1TaR
	 g4EOPlvQFF96DwYc87YIkwoRambtXwfzs+X4rZlsdHfZ44Ecyk2TrJqhE3LTM9TzQo
	 nzPwBoBMV8tIw==
Date: Tue, 22 Dec 2026 18:37:50 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: julien@xen.org, jbeulich@aol.com, xen-devel@lists.xenproject.org, 
    haseeb.ashraf@siemens.com, sstabellini@kernel.org, 
    bertrand.marquis@arm.com, michal.orzel@amd.com, Volodymyr_Babchuk@epam.com, 
    andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com, 
    roger@xenproject.org, oleksii.kurochko@gmail.com, 
    community.manager@xenproject.org, dpsmith@apertussolutions.com
Subject: Re: [RFC PATCH] xen/xlate_mmu: unmap foreign pages with batched
 hypercalls
In-Reply-To: <20261220144323.478851-1-haseebashraf091@gmail.com>
Message-ID: <ec87b0a1-fe93-421a-5e3a-3b52018a3ff8@kernel.org>
References: <6432783d-0142-44cc-beca-e73b7dcb6e55@xen.org> <20261220144323.478851-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797993475-F607177B-645522AF/0/0
X-purgate-type: clean
X-purgate-size: 6922
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 19 Dec 2026, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> Unmapping a foreign mapping, for example a device model dropping an
> entry of its mapcache, removes the frames of the range one
> XENMEM_remove_from_physmap at a time. A 64 KiB mapping costs sixteen
> hypercalls and sixteen TLB invalidations in the hypervisor, which adds
> up when Xen itself runs on top of another hypervisor.
> 
> Add the XENMEM_remove_from_physmap_batch interface, which removes
> several pages from the physical address space of a domain at once and
> reports a result per entry in errs[], and use it to remove the frames
> of the range, up to 128 per hypercall, 64 on 32-bit builds. As before,
> the result of the individual removals is ignored. The buffers are on the
> stack, and 64 entries keep them below the frame size limit of 32-bit
> builds.
> 
> If the hypervisor does not implement the hypercall, which is remembered
> after the first -ENOSYS or -EOPNOTSUPP, or the batch fails, fall back to
> XENMEM_remove_from_physmap.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> ---
> Depends on the Xen patch "xen/memory: add XENMEM_remove_from_physmap_batch"
> (hypercall number 29), which is not merged yet. Based on v6.12.111.

This patch should be committed after the corresponding Xen patch. I
think the Xen patch is correct although it worries me the increased
stack utilization on the hypervisor side. I know that was a request from
Jan.


>  drivers/xen/xlate_mmu.c        | 71 +++++++++++++++++++++++++++++++---
>  include/xen/interface/memory.h | 43 ++++++++++++++++++++
>  2 files changed, 109 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/xen/xlate_mmu.c b/drivers/xen/xlate_mmu.c
> index f17c4c0..ddf45a7 100644
> --- a/drivers/xen/xlate_mmu.c
> +++ b/drivers/xen/xlate_mmu.c
> @@ -171,19 +171,80 @@ int xen_xlate_remap_gfn_array(struct vm_area_struct *vma,
>  }
>  EXPORT_SYMBOL_GPL(xen_xlate_remap_gfn_array);
>  
> +/*
> + * Number of frames removed with one XENMEM_remove_from_physmap_batch. Xen
> + * processes 128 as one chunk. The buffers are on the stack: 32-bit builds use
> + * half of that, to stay below their frame size limit (1 KiB).
> + */
> +#ifdef CONFIG_64BIT
> +#define XEN_XLATE_UNMAP_BATCH	128
> +#else
> +#define XEN_XLATE_UNMAP_BATCH	64
> +#endif
> +
> +/* Set once the hypervisor has told us it has no batch hypercall. */
> +static bool xen_xlate_rm_batch_missing __read_mostly;
> +
> +struct unmap_batch {
> +	unsigned int nr;
> +	xen_pfn_t gpfns[XEN_XLATE_UNMAP_BATCH];
> +	int errs[XEN_XLATE_UNMAP_BATCH];
> +};
> +
> +static void unmap_batch_flush(struct unmap_batch *b)
> +{
> +	unsigned int i;
> +
> +	if (!b->nr)
> +		return;
> +
> +	if (!READ_ONCE(xen_xlate_rm_batch_missing)) {
> +		struct xen_remove_from_physmap_batch rb = {
> +			.domid = DOMID_SELF,
> +			.nr_gpfns = b->nr,
> +		};
> +		int rc;
> +
> +		set_xen_guest_handle(rb.gpfns, b->gpfns);
> +		set_xen_guest_handle(rb.errs, b->errs);
> +
> +		/* As with single removals, the per entry results are ignored. */
> +		rc = HYPERVISOR_memory_op(XENMEM_remove_from_physmap_batch, &rb);
> +		if (!rc) {
> +			b->nr = 0;
> +			return;
> +		}
> +		if (rc == -ENOSYS || rc == -EOPNOTSUPP)
> +			WRITE_ONCE(xen_xlate_rm_batch_missing, true);
> +	}
> +
> +	/* No batching, or it failed: remove the frames one by one. */
> +	for (i = 0; i < b->nr; i++) {
> +		struct xen_remove_from_physmap xrp;
> +
> +		xrp.domid = DOMID_SELF;
> +		xrp.gpfn = b->gpfns[i];
> +		(void)HYPERVISOR_memory_op(XENMEM_remove_from_physmap, &xrp);
> +	}
> +	b->nr = 0;
> +}
> +
>  static void unmap_gfn(unsigned long gfn, void *data)
>  {
> -	struct xen_remove_from_physmap xrp;
> +	struct unmap_batch *b = data;
>  
> -	xrp.domid = DOMID_SELF;
> -	xrp.gpfn = gfn;
> -	(void)HYPERVISOR_memory_op(XENMEM_remove_from_physmap, &xrp);
> +	b->gpfns[b->nr++] = gfn;
> +	if (b->nr == XEN_XLATE_UNMAP_BATCH)
> +		unmap_batch_flush(b);
>  }
>  
>  int xen_xlate_unmap_gfn_range(struct vm_area_struct *vma,
>  			      int nr, struct page **pages)
>  {
> -	xen_for_each_gfn(pages, nr, unmap_gfn, NULL);
> +	struct unmap_batch b = { .nr = 0 };

This puts ~1.5 KiB on the stack, in a path reached from munmap() and
exit via privcmd_close(). I think a kmalloc'd buffer, falling back to
single removals if the allocation fails, would be preferable.


> +	xen_for_each_gfn(pages, nr, unmap_gfn, &b);
> +	unmap_batch_flush(&b);
>  
>  	return 0;
>  }
> diff --git a/include/xen/interface/memory.h b/include/xen/interface/memory.h
> index 1a371a8..99f3b0a 100644
> --- a/include/xen/interface/memory.h
> +++ b/include/xen/interface/memory.h
> @@ -259,6 +259,49 @@ struct xen_remove_from_physmap {
>  };
>  DEFINE_GUEST_HANDLE_STRUCT(xen_remove_from_physmap);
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
> +    GUEST_HANDLE(xen_pfn_t) gpfns;
> +
> +    /* OUT */
> +    /* Per entry error code, 0 on success. */
> +    GUEST_HANDLE(int) errs;
> +};
> +DEFINE_GUEST_HANDLE_STRUCT(xen_remove_from_physmap_batch);
> +
>  /*
>   * Get the pages for a particular guest resource, so that they can be
>   * mapped directly by a tools domain.
> -- 
> 2.43.0
> 

