Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEAF606A32D
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 00:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeXC0Ha+
Received: from list by lists.xenproject.org with outflank-mailman.1541254.1718566 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeiin-0000w2-FQ; Sat, 19 Dec 2026 00:54:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541254.1718566; Sat, 19 Dec 2026 00:54:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeiin-0000vv-CO; Sat, 19 Dec 2026 00:54:49 +0000
Received: by outflank-mailman (input) for mailman id 1541254;
 Sat, 19 Dec 2026 00:54:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeiim-0000vp-NH
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:54:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeiil-00BZTa-HT
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 01:54:47 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25d584-2eae-0a2a0a5409dd-0a2a4503c670-12
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 01:54:47 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25d5d6-fae8-0a2a45030019-ac6904fe9abe-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 01:54:47 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9BE95600F2;
 Sat, 19 Dec 2026 00:54:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B44A1F000D9;
 Sat, 19 Dec 2026 00:54:44 +0000 (UTC)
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
	s=k20260515; t=1797641685;
	bh=86wxSzXszY5uVBE2pI2De892JIRk3neR5piUbiCpdbA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=SeXC0Ha+WiKf0Ue3nJ+ayDsDWynwALX/y1TT/Ka7xQvJwxQWFC/ifsMFfwMp2njfV
	 bvevYQ8D8T/VsnfuPwlPOVo7B5a1eIvKz0etMlompx/JcCv8yhMoBrcSrIY7B/yxv9
	 RlIMUsOa6qQfxcR5hxqMlOd8m77L31g9s5ludejzS/5NNYogKXNJnUM7OGA2ykDqf/
	 QQjfahfPq2KWarWBZWBuZ0u6JWiMwiuEoNZaiU2EIYWCtwB3I08iQOFCo4zoYo7VLp
	 4B2ropFKKvF+srble5Dzh+bkxUjz1tYZwTpKGNUPVKFJXWqcNWiRy4tA3fzKfCDRWV
	 SWdCR68/HGY1w==
Date: Fri, 18 Dec 2026 16:54:43 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
cc: xen-devel@lists.xenproject.org, Luca Fancellu <luca.fancellu@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2 2/2] xen/arm: p2m: split level 1 foreign superpages
 for preemption
In-Reply-To: <20261218191519.40322-3-gabi.qs.mail@gmail.com>
Message-ID: <a0d1e3a2-071a-ca6f-6a07-1c19843c78ef@kernel.org>
References: <20261218191519.40322-1-gabi.qs.mail@gmail.com> <20261218191519.40322-3-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; BOUNDARY="8323329-1576609074-1797640774=:4015846"
Content-ID: <761b10a4-2ad2-b902-3537-27684f3dacaf@amd.com>
X-purgate-ID: tlsNG-33051d/1797641687-6D8D54E9-EAA71877/0/0
X-purgate-type: clean
X-purgate-size: 8434
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1576609074-1797640774=:4015846
Content-Type: text/plain; CHARSET=UTF-8
Content-Transfer-Encoding: 8BIT
Content-ID: <7c205f6b-1891-9ca3-3cfb-bbe40f5aef86@amd.com>

On Fri, 18 Dec 2026, Gabriel Quintáns Souto wrote:
> Static shared memory can create 1GB foreign mappings, as
> p2m_set_entry() picks the mapping size based only on alignment.
> p2m_put_page() doesn't have a put for level 1, so the references of
> such a mapping are never dropped, the pages are never freed and
> destroying the owner never completes.
> 
> Putting the references of a 1GB block at once would take too long
> without being able to preempt, since relinquish_p2m_mapping() can only
> be preempted between entries. By changing the order to 2MB,
> __p2m_set_entry() can split the superpage and therefore put 2MB
> blocks, allowing the preemption check in relinquish_p2m_mapping() to
> work properly. For that, the check also needs ">=" instead of ">".
> 
> The split needs a page from the P2M pool, which may be exhausted when
> the domain is destroyed. Reserve that page when the 1GB foreign mapping
> is created, and give it back to the pool right before the split.
> 
> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
> ---
>  xen/arch/arm/include/asm/domain.h |  2 ++
>  xen/arch/arm/mmu/p2m.c            | 60 ++++++++++++++++++++++++++-----
>  2 files changed, 54 insertions(+), 8 deletions(-)
> 
> diff --git a/xen/arch/arm/include/asm/domain.h b/xen/arch/arm/include/asm/domain.h
> index c3d2c49..77573cc 100644
> --- a/xen/arch/arm/include/asm/domain.h
> +++ b/xen/arch/arm/include/asm/domain.h
> @@ -28,6 +28,8 @@ struct vtimer {
>  
>  struct paging_domain {
>      spinlock_t lock;
> +    /* One page per 1GB foreign mapping, to split it at teardown */
> +    struct page_list_head p2m_split_reserve;
>      /* Free P2M pages from the pre-allocated P2M pool */
>      struct page_list_head p2m_freelist;
>      /* Number of pages from the pre-allocated P2M pool */
> diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
> index bc6d196..d85e088 100644
> --- a/xen/arch/arm/mmu/p2m.c
> +++ b/xen/arch/arm/mmu/p2m.c
> @@ -142,6 +142,7 @@ int arch_set_paging_mempool_size(struct domain *d, uint64_t size)
>  
>  int p2m_teardown_allocation(struct domain *d)
>  {
> +    struct page_info *pg;
>      int ret = 0;
>  
>      /* No dedicated pool - nothing to tear down */
> @@ -149,6 +150,9 @@ int p2m_teardown_allocation(struct domain *d)
>          return 0;
>  
>      spin_lock(&d->arch.paging.lock);
> +    while ( (pg = page_list_remove_head(&d->arch.paging.p2m_split_reserve)) )
> +        page_list_add_tail(pg, &d->arch.paging.p2m_freelist);
> +
>      if ( d->arch.paging.p2m_total_pages != 0 )
>      {
>          ret = p2m_set_allocation(d, 0, /* can_preempt */ true);
> @@ -797,13 +801,6 @@ static void p2m_put_page(const lpae_t pte, unsigned int level)
>  
>      ASSERT(p2m_is_valid(pte));
>  
> -    /*
> -     * TODO: Currently we don't handle level 1 super-page, Xen is not
> -     * preemptible and therefore some work is needed to handle such
> -     * superpages, for which at some point Xen might end up freeing memory
> -     * and therefore for such a big mapping it could end up in a very long
> -     * operation.
> -     */

p2m_put_page() still doesn't handle level 1: only relinquish avoids it
now. Please keep a TODO that says so.



>      if ( level == 2 )
>          return p2m_put_l2_superpage(mfn, pte.p2m.type);
>      else if ( level == 3 )
> @@ -1094,6 +1091,27 @@ static int __p2m_set_entry(struct p2m_domain *p2m,
>      if ( rc )
>          goto out;
>  
> +    /*
> +     * Teardown splits a 1GB foreign mapping to put its references with
> +     * preemption. Reserve the page for that split now, as the P2M pool
> +     * may be empty by then.
> +     */
> +    if ( !removing_mapping && p2m_is_foreign(t) &&
> +         level == 1 && !p2m_is_foreign(orig_pte.p2m.type) )
> +    {
> +        struct page_info *page = p2m_alloc_page(p2m->domain);

The reservation is done in the borrower's P2M, and the hardware domain
can be a borrower too (construct_hwdom() calls process_shm()). But the
hwdom has no P2M pool: p2m_alloc_page() and p2m_free_page() use the heap
directly, p2m_freelist is never used, and p2m_teardown_allocation()
returns early. So for a hwdom borrower the reserved page is moved to
p2m_freelist and never freed.  This only matters if the
hwdom is destroyed, but it is easy to avoid: the hwdom has no pool that
can run out, so add && !is_hardware_domain(p2m->domain) here, and the
same check to the "if ( split )" in relinquish_p2m_mapping().



> +        if ( page == NULL )
> +        {
> +            rc = -ENOMEM;
> +            goto out;
> +        }
> +
> +        spin_lock(&p2m->domain->arch.paging.lock);
> +        page_list_add(page, &p2m->domain->arch.paging.p2m_split_reserve);
> +        spin_unlock(&p2m->domain->arch.paging.lock);
> +    }
> +
>      /*
>       * Always remove the entry in order to follow the break-before-make
>       * sequence when updating the translation table (D4.7.1 in ARM DDI
> @@ -1523,6 +1541,7 @@ int p2m_init(struct domain *d)
>      rwlock_init(&p2m->lock);
>      spin_lock_init(&d->arch.paging.lock);
>      INIT_PAGE_LIST_HEAD(&p2m->pages);
> +    INIT_PAGE_LIST_HEAD(&d->arch.paging.p2m_split_reserve);
>      INIT_PAGE_LIST_HEAD(&d->arch.paging.p2m_freelist);
>  
>      p2m->vmid = INVALID_VMID;
> @@ -1583,6 +1602,7 @@ int relinquish_p2m_mapping(struct domain *d)
>      int rc = 0;
>      unsigned int order;
>      gfn_t start, end;
> +    struct page_info *pg;
>  
>      BUG_ON(!d->is_dying);
>      /* No mappings can be added in the P2M after the P2M lock is released. */
> @@ -1595,6 +1615,13 @@ int relinquish_p2m_mapping(struct domain *d)
>            start = gfn_next_boundary(start, order) )
>      {
>          mfn_t mfn = p2m_get_entry(p2m, start, &t, NULL, &order, NULL);
> +        bool split = false;
> +
> +        if ( p2m_is_foreign(t) && order == XEN_PT_LEVEL_ORDER(1) )
> +        {
> +            order = XEN_PT_LEVEL_ORDER(2);
> +            split = true;
> +        }
>  
>          count++;
>          /*
> @@ -1602,7 +1629,7 @@ int relinquish_p2m_mapping(struct domain *d)
>           * foreign mapping.
>           */
>          if ( (!(count % 512) ||
> -              (p2m_is_foreign(t) && (order > XEN_PT_LEVEL_ORDER(2)))) &&
> +              (p2m_is_foreign(t) && (order >= XEN_PT_LEVEL_ORDER(2)))) &&
>               hypercall_preempt_check() )
>          {
>              rc = -ERESTART;
> @@ -1615,12 +1642,29 @@ int relinquish_p2m_mapping(struct domain *d)
>           */
>          if ( !mfn_eq(mfn, INVALID_MFN) )
>          {
> +            if ( split )
> +            {
> +                spin_lock(&d->arch.paging.lock);
> +                pg = page_list_remove_head(&d->arch.paging.p2m_split_reserve);
> +                if ( pg == NULL )
> +                {
> +                    ASSERT_UNREACHABLE();
> +                    spin_unlock(&d->arch.paging.lock);
> +                    rc = -ENOMEM;
> +                    break;
> +                }

If we return -ENOMEM from relinquish_p2m_mapping(), domain_kill() then
fails and every retry fails the same way, so the domain can never be
destroyed. It is better to fall back to the pool and keep the ASSERT for
debug builds.


> +                page_list_add(pg, &d->arch.paging.p2m_freelist);
> +                spin_unlock(&d->arch.paging.lock);
> +            }
> +
>              /*
>               * For valid mapping, the start will always be aligned as
>               * entry will be removed whilst relinquishing.
>               */
>              rc = __p2m_set_entry(p2m, start, order, INVALID_MFN,
>                                   p2m_invalid, p2m_access_rwx);
> +
>              if ( unlikely(rc) )
>              {
>                  printk(XENLOG_G_ERR "Unable to remove mapping gfn=%#"PRI_gfn" order=%u from the p2m of domain %d\n", gfn_x(start), order, d->domain_id);
> -- 
> 2.56.1
> 
--8323329-1576609074-1797640774=:4015846--

