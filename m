Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5D3606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTEafeBN
Received: from list by lists.xenproject.org with outflank-mailman.1533348.1715243 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbEh-000400-NT; Tue, 15 Dec 2026 22:43:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533348.1715243; Tue, 15 Dec 2026 22:43:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbEh-0003zo-K4; Tue, 15 Dec 2026 22:43:07 +0000
Received: by outflank-mailman (input) for mailman id 1533348;
 Tue, 15 Dec 2026 22:43:06 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdbEg-0003zi-9c
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 22:43:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdbEf-00GfR7-Mt
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:43:05 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21c21e-8faa-0a2a0a5109dd-0a2a4506e1b8-42
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 23:43:05 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21c277-195a-0a2a45060019-aceafc1faadc-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 23:43:05 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3A47E40ADE;
 Tue, 15 Dec 2026 22:43:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962881F01565;
 Tue, 15 Dec 2026 22:43:01 +0000 (UTC)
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
	s=k20260515; t=1797374583;
	bh=0Cwkl7phkupIr+P1HBmLvOB3pSzb8dtGolsDGhhuS0I=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=XTEafeBN7WFEhF2FwgOanl4DWCG/vkbsWhvvzDuHWmw43VR5IIwQZLDHq+bUFGVqF
	 rtkPP0GUQ3pvqN6s5hLYdE6ruEh89jDKm5u6LtVQifRGxI0BB4ME9diTiiXekiz3dY
	 OlR7wBi6L3+o0h202VpTSgigaxeOqc5uxIILlYCvUsy2ePpA1gjc1Q0CxUaPAFvXcx
	 vhiCYl2AorrIfg6hM9bMeDQlxiQYXNMEMZ0XKSpcJ+6rrTB75EHVO8wTSrXdPXVt5l
	 kwOQSr6j/ARH1VhGSweW+9RJ3Uq2DJ0kIeMwi58rB+w99ye7KMQwkI/Z5w1fxbfJV9
	 OcjzN/VZSoorg==
Date: Tue, 15 Dec 2026 14:42:51 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
cc: xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v1.5] gnttab: Ensure page references are kept while
 holding pins in map_grant_ref()
In-Reply-To: <20261214185445.244910-1-alejandro.garciavallejo@amd.com>
Message-ID: <53850276-8205-e893-34a0-ec24463546bc@kernel.org>
References: <20261214184057.237871-1-alejandro.garciavallejo@amd.com> <20261214185445.244910-1-alejandro.garciavallejo@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797374585-1EEC477B-124A1634/0/0
X-purgate-type: clean
X-purgate-size: 3869
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Alejandro Vallejo wrote:
> This is the map_grant_ref() side of XSA-236. Commit e008f7619dcd ("gnttab:
> fix pin count / page reference race") fixed gnttab_copy_release_buf(),
> but left map_grant_ref() alone while noting it can cause the same race.
> 
> Take the page reference of an already pinned entry before releasing the
> active entry. The error path has the same gap the other way round: it
> puts its references and only then drops the pin. Drop the pin first.
> 
> Signed-off-by: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
> ---
> I can't claim this patch leaves it 100% perfect because
> "straightforward" ain't the word that comes to mind when reading this
> function. I'm fairly sure it's better with this patch than without it.
> 
> I think it's all benign, but a mind bend. The difference is observable.
> Consider the following interleaving: domain G has granted one of its
> frames to domain M, and domain X is unrelated to both:
> 
>   1. M/v0 maps the grant. The entry becomes active.
>   2. M/v0 maps the grant again. act->pin is raised and the locks are
>      dropped. No reference has been taken for this pin yet.
>   3. M/v1 unmaps the mapping from (1), dropping that pin and page
>      reference. The entry stays active on behalf of (2).
>   4. G frees the frame (XENMEM_decrease_reservation).
>   5. X allocates the frame (XENMEM_populate_physmap).
>   6. M/v0 resumes and takes a reference on what is now X's page. The
>      owner check fails and the operation goes to undo_out.
>   7. X frees the frame (XENMEM_decrease_reservation) before M/v0
>      reaches its put_page().
> 
> The hypercall in (7) succeeds, but its postcondition doesn't hold: the
> page stays allocated and accounted to X until M/v0 gets to its
> put_page(). X has no dealings with G or M, yet their hypercalls on other
> pCPUs decide when X's page is freed (which can be observed by querying
> the current reservation). It isn't inherently insecure because M/v0 WILL
> terminate, it's just very hard to reason about if you want to make
> guarantees about M and X not interfering with each other.
> ---
>  xen/common/grant_table.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)
> 
> diff --git a/xen/common/grant_table.c b/xen/common/grant_table.c
> index e50057d92a..e1bbbf7686 100644
> --- a/xen/common/grant_table.c
> +++ b/xen/common/grant_table.c
> @@ -1145,9 +1145,6 @@ map_grant_ref(
>  
>      cache_flags = (shah->flags & (GTF_PAT | GTF_PWT | GTF_PCD) );
>  
> -    active_entry_release(act);
> -    grant_read_unlock(rgt);
> -
>      /* pg may be set, with a refcount included, from get_paged_frame(). */
>      if ( !pg )
>      {
> @@ -1161,6 +1158,9 @@ map_grant_ref(
>      if ( owner )
>          refcnt++;
>  
> +    active_entry_release(act);
> +    grant_read_unlock(rgt);
> +
>      if ( !pg || (owner == dom_io) )
>      {
>          /* Only needed the reference to confirm dom_io ownership. */
> @@ -1349,12 +1349,6 @@ map_grant_ref(
>          gnttab_flush_tlb(ld);
>      }
>  
> -    while ( typecnt-- )
> -        put_page_type(pg);
> -
> -    while ( refcnt-- )
> -        put_page(pg);
> -
>      grant_read_lock(rgt);
>  
>      /*
> @@ -1390,6 +1384,13 @@ map_grant_ref(
>  
>   unlock_out:
>      grant_read_unlock(rgt);
> +
> +    while ( typecnt-- )
> +        put_page_type(pg);
> +
> +    while ( refcnt-- )
> +        put_page(pg);

This patch makes the comment in acquire_grant_for_copy() stale. With an
update of that in-code comment:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


>      op->status = rc;
>      put_maptrack_handle(lgt, handle);
>      rcu_unlock_domain(rd);
> 
> base-commit: 8deb1ca947a01c1c2117a6a5736efb4e29046ac7
> -- 
> 2.43.0
> 

