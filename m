Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5F2606A32D
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 00:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9kK/gyP
Received: from list by lists.xenproject.org with outflank-mailman.1541240.1718550 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeiOY-0004Q1-U7; Sat, 19 Dec 2026 00:33:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541240.1718550; Sat, 19 Dec 2026 00:33:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeiOY-0004Pq-OS; Sat, 19 Dec 2026 00:33:54 +0000
Received: by outflank-mailman (input) for mailman id 1541240;
 Sat, 19 Dec 2026 00:33:53 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeiOX-0004Pk-LW
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:33:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeiOW-00BXS4-KX
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 01:33:52 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25d0dd-8faa-0a2a0a5109dd-0a2a4504b8c6-32
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 01:33:52 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25d0ee-b57f-0a2a45040019-aceafc1f97f0-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 01:33:52 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3C16140654;
 Sat, 19 Dec 2026 00:33:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857B91F000D9;
 Sat, 19 Dec 2026 00:33:48 +0000 (UTC)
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
	s=k20260515; t=1797640430;
	bh=Or0LbDEUG5eNVnaPpIMBHA9JEswOglSRni51JfrSkgg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=O9kK/gyPzSbL1NtQO3kixrTJWkE2qK33H8PZqBt+h3ntvf2p2w8AEMtG5qWDj1TGC
	 KyQAka86Grc6+kid9jSEhPr/92N3qxw1/lSn6dTvlHScu76o48/KGw21g7fRY5yBqS
	 D2/VjjwcBxQFky0jlB6ugf9cm93uiw8qkAB3O3qhMPDxDsxDwM+oF6GZkOESVX594g
	 /Dpnh/Yoy5hla8AsxUP1pNh7io0mVyINwqWjBwtUsiPXbh1oNRjuUucCxtIXk+JLHt
	 B3Kfk9AZ/SDHPvyz/waGyV17QRKN8iqar/qZUb5HCR3oxMZlO4iVbpomuipjtTIbG1
	 lxwOvqx2Y7Sgg==
Date: Fri, 18 Dec 2026 16:33:46 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
cc: xen-devel@lists.xenproject.org, Luca Fancellu <luca.fancellu@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2 1/2] xen/arm: p2m: add __p2m_free_entry() with a put
 argument
In-Reply-To: <20261218191519.40322-2-gabi.qs.mail@gmail.com>
Message-ID: <694ccf9a-f111-4729-304f-af8483439378@kernel.org>
References: <20261218191519.40322-1-gabi.qs.mail@gmail.com> <20261218191519.40322-2-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-443630774-1797640430=:4015846"
X-purgate-ID: tlsNG-ebf023/1797640432-518D1B50-B6A44EB6/0/0
X-purgate-type: clean
X-purgate-size: 3566
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-443630774-1797640430=:4015846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Fri, 18 Dec 2026, Gabriel Quintáns Souto wrote:
> If an error occurs while shattering a superpage, we only need
> to free the sub-tree allocated for the split. The superpage is still
> in place, so p2m_put_page() will be called when it is removed, and
> calling it before would drop the references twice, which can free
> pages that are still mapped.
> 
> Fixes: 3e2121ce479b ("xen/p2m: put reference for level 2 superpage")
> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
> ---
>  xen/arch/arm/mmu/p2m.c | 23 +++++++++++++++++------
>  1 file changed, 17 insertions(+), 6 deletions(-)
> 
> diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
> index 53d2893..bc6d196 100644
> --- a/xen/arch/arm/mmu/p2m.c
> +++ b/xen/arch/arm/mmu/p2m.c
> @@ -810,9 +810,13 @@ static void p2m_put_page(const lpae_t pte, unsigned int level)
>          return p2m_put_l3_page(mfn, pte.p2m.type);
>  }
>  
> -/* Free lpae sub-tree behind an entry */
> -static void p2m_free_entry(struct p2m_domain *p2m,
> -                           lpae_t entry, unsigned int level)
> +/*
> + * Free lpae sub-tree behind an entry. If put is false, the references
> + * on the leaf entries are kept, e.g. because they are copies of a
> + * superpage that is still in place.
> + */
> +static void __p2m_free_entry(struct p2m_domain *p2m, lpae_t entry,
> +                             unsigned int level, bool put)

We try not to add new identifiers starting with "__" (MISRA rule 21.1,
see docs/misra/rules.rst), and the wrapper isn't needed: there is only
one other caller. Just add the "put" parameter to p2m_free_entry()
itself, drop the wrapper, and pass true in the orig_pte path of
__p2m_set_entry()


>  {
>      unsigned int i;
>      lpae_t *table;
> @@ -839,14 +843,15 @@ static void p2m_free_entry(struct p2m_domain *p2m,
>  
>          p2m->stats.mappings[level]--;
>  
> -        p2m_put_page(entry, level);
> +        if ( put )
> +            p2m_put_page(entry, level);
>  
>          return;
>      }
>  
>      table = map_domain_page(lpae_get_mfn(entry));
>      for ( i = 0; i < XEN_PT_LPAE_ENTRIES; i++ )
> -        p2m_free_entry(p2m, *(table + i), level + 1);
> +        __p2m_free_entry(p2m, *(table + i), level + 1, put);
>  
>      unmap_domain_page(table);
>  
> @@ -867,6 +872,12 @@ static void p2m_free_entry(struct p2m_domain *p2m,
>      p2m_free_page(p2m->domain, pg);
>  }
>  
> +static void p2m_free_entry(struct p2m_domain *p2m,
> +                           lpae_t entry, unsigned int level)
> +{
> +    __p2m_free_entry(p2m, entry, level, true);
> +}
> +
>  static bool p2m_split_superpage(struct p2m_domain *p2m, lpae_t *entry,
>                                  unsigned int level, unsigned int target,
>                                  const unsigned int *offsets)
> @@ -1025,7 +1036,7 @@ static int __p2m_set_entry(struct p2m_domain *p2m,
>              p2m->stats.mappings[level]++;
>  
>              /* Free the allocated sub-tree */
> -            p2m_free_entry(p2m, split_pte, level);
> +            __p2m_free_entry(p2m, split_pte, level, false);
>  
>              rc = -ENOMEM;
>              goto out;
> -- 
> 2.56.1
> 
--8323329-443630774-1797640430=:4015846--

