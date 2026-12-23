Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC29606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fov76BIL
Received: from list by lists.xenproject.org with outflank-mailman.1545816.1720882 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAkb-00055w-7T; Wed, 23 Dec 2026 01:02:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545816.1720882; Wed, 23 Dec 2026 01:02:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAkb-00055p-4Y; Wed, 23 Dec 2026 01:02:41 +0000
Received: by outflank-mailman (input) for mailman id 1545816;
 Wed, 23 Dec 2026 01:02:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAkZ-00055j-VH
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:02:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAkY-006vFs-KO
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:02:38 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1d8f-8faa-0a2a0a5109dd-0a2a4501a01e-18
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:02:38 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1dad-5bcc-0a2a45010019-ac6904fee102-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:02:38 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B8C11601DF;
 Wed, 23 Dec 2026 01:02:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4C91F000D9;
 Wed, 23 Dec 2026 01:02:35 +0000 (UTC)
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
	s=k20260515; t=1797987756;
	bh=YYoSyoVnVS3o2ZX4KWEXXc26j6zMGJs1qpwEd73dGQ8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Fov76BILFSjMuI/JxoUUK54WvHx1X3B6cmuPXlxSun0LYcyK4T065NmsqtSj27W+B
	 THZC+wvYX5oBFmAGHHfnlVH5qPzqFjY4KIe46D3Qh0hYm20bQdAMztnEG8PGLwndBm
	 565ACcYeO/a9mNnq5XpeNF5UZUrLtbFs0U5SIKRWY0xk5KfTem1rWYmK76YLZ1TlTx
	 PGM072jKiSmLVg425UHbVaIYGv20sbmz8gs6HxVS2pvXmgO2S0huh0+pgI5Rbt9zIf
	 x0L7z/BhjfBG6z3dSRvGSN/DGDeDTgwyHFk5oE0RJ6UrnmMsueHIE/HV9bW+v70e2F
	 X+f8Wu4XAJXlg==
Date: Tue, 22 Dec 2026 17:02:34 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v4 27/30] tools/libs/guest: Allocate vNUMA memory from
 associated pNUMA nodes
In-Reply-To: <20261221112107.338468-28-taka@valinux.co.jp>
Message-ID: <fdc2079f-a427-c758-cecb-5ec1cc441e95@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-28-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797987758-BD2EC5FD-4051A3A5/0/0
X-purgate-type: clean
X-purgate-size: 6166
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Allocate memory for domU vNUMA nodes from the physical NUMA
> nodes specified in the domU configuration file.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
>  tools/libs/guest/xg_dom_arm.c | 58 +++++++++++++++++++++++++++--------
>  1 file changed, 45 insertions(+), 13 deletions(-)
> 
> diff --git a/tools/libs/guest/xg_dom_arm.c b/tools/libs/guest/xg_dom_arm.c
> index cb0af9f35a..fd75b133f5 100644
> --- a/tools/libs/guest/xg_dom_arm.c
> +++ b/tools/libs/guest/xg_dom_arm.c
> @@ -236,7 +236,7 @@ static int set_mode(xc_interface *xch, uint32_t domid, const char *guest_type)
>   */
>  static int populate_one_size(struct xc_dom_image *dom, int pfn_shift,
>                               xen_pfn_t base_pfn, xen_pfn_t *nr_pfns,
> -                             xen_pfn_t *extents)
> +                             xen_pfn_t *extents, unsigned int memflags)
>  {
>      /* The mask for this level */
>      const uint64_t mask = ((uint64_t)1<<(pfn_shift))-1;
> @@ -274,7 +274,7 @@ static int populate_one_size(struct xc_dom_image *dom, int pfn_shift,
>          extents[i] = base_pfn + (i<<pfn_shift);
>  
>      nr = xc_domain_populate_physmap(dom->xch, dom->guest_domid, count,
> -                                    pfn_shift, 0, extents);
> +                                    pfn_shift, memflags, extents);
>      if ( nr <= 0 ) return nr;
>      DOMPRINTF("%s: populated %#x/%#x entries with shift %d",
>                __FUNCTION__, nr, count, pfn_shift);
> @@ -285,10 +285,12 @@ static int populate_one_size(struct xc_dom_image *dom, int pfn_shift,
>  }
>  
>  static int populate_guest_memory(struct xc_dom_image *dom,
> -                                 xen_pfn_t base_pfn, xen_pfn_t nr_pfns)
> +                                 xen_pfn_t base_pfn, xen_pfn_t nr_pfns,
> +                                 unsigned int nid)
>  {
>      int rc = 0;
>      xen_pfn_t allocsz, pfn, *extents;
> +    unsigned int memflags = 0;
>  
>      extents = calloc(1024*1024,sizeof(xen_pfn_t));
>      if ( extents == NULL )
> @@ -303,6 +305,14 @@ static int populate_guest_memory(struct xc_dom_image *dom,
>                (uint64_t)(base_pfn + nr_pfns) << XC_PAGE_SHIFT,
>                (uint64_t)nr_pfns >> (20-XC_PAGE_SHIFT));
>  
> +    if ( dom->nr_vmemranges > 0 )
> +    {
> +        memflags = XENMEMF_exact_node(dom->vnode_to_pnode[nid]);
> +
> +        DOMPRINTF("%s:     on pNODE%u for vNODE%u",
> +                  __FUNCTION__, dom->vnode_to_pnode[nid], nid);
> +    }
> +
>      for ( pfn = 0; pfn < nr_pfns; pfn += allocsz )
>      {
>          allocsz = min_t(int, 1024*1024, nr_pfns - pfn);
> @@ -312,7 +322,7 @@ static int populate_guest_memory(struct xc_dom_image *dom,
>          {
>              allocsz = 1;
>              rc = populate_one_size(dom, PFN_4K_SHIFT,
> -                                   base_pfn + pfn, &allocsz, extents);
> +                                   base_pfn + pfn, &allocsz, extents, memflags);
>              if (rc < 0) break;
>              if (rc > 0) continue;
>              /* Failed to allocate a single page? */
> @@ -321,22 +331,22 @@ static int populate_guest_memory(struct xc_dom_image *dom,
>  #endif
>  
>          rc = populate_one_size(dom, PFN_512G_SHIFT,
> -                               base_pfn + pfn, &allocsz, extents);
> +                               base_pfn + pfn, &allocsz, extents, memflags);
>          if ( rc < 0 ) break;
>          if ( rc > 0 ) continue;
>  
>          rc = populate_one_size(dom, PFN_1G_SHIFT,
> -                               base_pfn + pfn, &allocsz, extents);
> +                               base_pfn + pfn, &allocsz, extents, memflags);
>          if ( rc < 0 ) break;
>          if ( rc > 0 ) continue;
>  
>          rc = populate_one_size(dom, PFN_2M_SHIFT,
> -                               base_pfn + pfn, &allocsz, extents);
> +                               base_pfn + pfn, &allocsz, extents, memflags);
>          if ( rc < 0 ) break;
>          if ( rc > 0 ) continue;
>  
>          rc = populate_one_size(dom, PFN_4K_SHIFT,
> -                               base_pfn + pfn, &allocsz, extents);
> +                               base_pfn + pfn, &allocsz, extents, memflags);
>          if ( rc < 0 ) break;
>          if ( rc == 0 )
>          {
> @@ -415,12 +425,34 @@ static int meminit(struct xc_dom_image *dom)
>      assert(ramsize == 0); /* Too much RAM is rejected above */
>  
>      /* setup initial p2m and allocate guest memory */
> -    for ( i = 0; i < GUEST_RAM_BANKS && dom->rambank_size[i]; i++ )
> +    if ( dom->nr_vmemranges > 0 )
> +    {
> +        ramsize = (uint64_t)dom->total_pages << XC_PAGE_SHIFT;
> +
> +        for ( i = 0; i < dom->nr_vmemranges; i++ )
> +            ramsize -= dom->vmemranges[i].end - dom->vmemranges[i].start;
> +
> +        assert(ramsize == 0);

I think this one would be better as an error return.

Either way:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> +        for ( i = 0; i < dom->nr_vmemranges; i++ )
> +        {
> +            if ( (rc = populate_guest_memory(dom,
> +                dom->vmemranges[i].start >> XC_PAGE_SHIFT,
> +                (dom->vmemranges[i].end - dom->vmemranges[i].start)
> +                    >> XC_PAGE_SHIFT,
> +                dom->vmemranges[i].nid)) )
> +                return rc;
> +        }
> +    }
> +    else
>      {
> -        if ((rc = populate_guest_memory(dom,
> -                                        bankbase[i] >> XC_PAGE_SHIFT,
> -                                        dom->rambank_size[i])))
> -            return rc;
> +        for ( i = 0; i < GUEST_RAM_BANKS && dom->rambank_size[i]; i++ )
> +        {
> +            if ( (rc = populate_guest_memory(dom,
> +                                             bankbase[i] >> XC_PAGE_SHIFT,
> +                                             dom->rambank_size[i], 0)) )
> +                return rc;
> +        }
>      }
>  
>      /*
> -- 
> 2.43.0
> 
> 

