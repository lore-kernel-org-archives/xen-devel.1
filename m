Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0EE606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGHt+F8p
Received: from list by lists.xenproject.org with outflank-mailman.1545943.1721080 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBxC-0001Oy-4u; Wed, 23 Dec 2026 02:19:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545943.1721080; Wed, 23 Dec 2026 02:19:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBxC-0001Or-21; Wed, 23 Dec 2026 02:19:46 +0000
Received: by outflank-mailman (input) for mailman id 1545943;
 Wed, 23 Dec 2026 02:19:45 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBxB-0001Ol-1E
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:19:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBx9-00Ei1k-0p
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:19:43 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2fb7-e002-0a2a0a5209dd-0a2a4505b8ec-2
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:19:42 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2fbd-4cb1-0a2a45050019-aceafc1fc99e-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:19:42 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B3C1941E4A;
 Wed, 23 Dec 2026 02:19:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885BB1F000D9;
 Wed, 23 Dec 2026 02:19:39 +0000 (UTC)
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
	s=k20260515; t=1797992380;
	bh=0HjtcBO8crqlwvEvLInPpmIjj1EydYqUIygV9oGDUFY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=XGHt+F8p9gESVLjsFTLicoStLwq30fDix7SCUMb6Eu8FyqG2ZoAFfTcWv6AogSOGw
	 AVv0RlPpYz9g5lRm2CC/BII3pmwZOsGYS7r7fo05GCq7Jb22y0A47EuhZ01ei1bRCo
	 DKIB3u6t4dhbyI0Ou9lL+oOwmSakmuzBppRV5McSLqvpXZC0u4/FT7T4L3IbQACPXq
	 4T2eHwc5WM+QlhwIBZTAhWbsJb+AklyvLiWPDCeioAYXiFB5/sA9OzRGI4sUR8oVUK
	 /GYYOFYy4wfE0pCAxgFVhUri4gFyh7432ZimCykM5Refx8FdLmaZy0q06NIE5aszrL
	 uK0dIKacTTk1Q==
Date: Tue, 22 Dec 2026 18:19:38 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] xen/gntdev: split dma-buf segments at bus frame breaks
In-Reply-To: <PN3PPFE3DC477796FCFBED78B4DB3D2A00EEC532@PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM>
Message-ID: <93dcbc37-49e4-fdba-7b68-5d7ba0f327d7@kernel.org>
References: <PN3PPFE3DC477796FCFBED78B4DB3D2A00EEC532@PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797992382-F68B62A1-D47D5D23/0/0
X-purgate-type: clean
X-purgate-size: 3074
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Edwin Thankachan wrote:
> dmabuf_pages_to_sgt() merges pages with consecutive pfns into one
> segment. For grant-mapped pages, pfn_to_bfn() returns the granted
> machine frame, so consecutive pfns can have non-consecutive bus frames.
> xen-swiotlb then has to bounce the segment, which fails above the
> 256 KiB swiotlb limit, so dma_map_sgtable() fails and the importer gets
> -ENOMEM. Seen when importing a 4.6 MB guest framebuffer.
> 
> Start a new segment wherever the pfn or the bus frame of the next page
> does not follow on, as range_straddles_page_boundary() checks. Where
> pfn_to_bfn() returns the pfn, the table is unchanged.
> 
> Fixes: a240d6e42e28 ("xen/gntdev: Implement dma-buf export functionality")
> Cc: stable@vger.kernel.org
> Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> Tested on i.MX95 with Xen 4.21, dom0 and an Android domU.
> 
>  drivers/xen/gntdev-dmabuf.c | 34 +++++++++++++++++++++++++++++++---
>  1 file changed, 31 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/xen/gntdev-dmabuf.c b/drivers/xen/gntdev-dmabuf.c
> index 80fc91dc88e8..8596321c1a24 100644
> --- a/drivers/xen/gntdev-dmabuf.c
> +++ b/drivers/xen/gntdev-dmabuf.c
> @@ -19,6 +19,7 @@
>  
>  #include <xen/xen.h>
>  #include <xen/grant_table.h>
> +#include <xen/page.h>
>  
>  #include "gntdev-common.h"
>  #include "gntdev-dmabuf.h"
> @@ -194,24 +195,51 @@
>  
>  /* DMA buffer export support. */
>  
> +/*
> + * Grant-mapped pages with consecutive pfns can still have discontiguous
> + * bus frames. Use the same test as xen-swiotlb, so that no segment
> + * crosses a bus frame break and has to be bounced.
> + */
> +static bool dmabuf_pages_contiguous(struct page *a, struct page *b)
> +{
> +	unsigned long pa = page_to_xen_pfn(a), pb = page_to_xen_pfn(b);
> +
> +	return pb == pa + XEN_PFN_PER_PAGE &&
> +	       pfn_to_bfn(pb) == pfn_to_bfn(pa) + XEN_PFN_PER_PAGE;
> +}
> +
>  static struct sg_table *
>  dmabuf_pages_to_sgt(struct page **pages, unsigned int nr_pages)
>  {
> +	unsigned int i, start, nents = 0;
> +	struct scatterlist *sg;
>  	struct sg_table *sgt;
>  	int ret;
>  
> +	for (i = 0; i < nr_pages; i++)
> +		if (!i || !dmabuf_pages_contiguous(pages[i - 1], pages[i]))
> +			nents++;
> +
>  	sgt = kmalloc_obj(*sgt);
>  	if (!sgt) {
>  		ret = -ENOMEM;
>  		goto out;
>  	}
>  
> -	ret = sg_alloc_table_from_pages(sgt, pages, nr_pages, 0,
> -					nr_pages << PAGE_SHIFT,
> -					GFP_KERNEL);
> +	ret = sg_alloc_table(sgt, nents, GFP_KERNEL);
>  	if (ret)
>  		goto out;
>  
> +	sg = sgt->sgl;
> +	for (start = 0, i = 1; i <= nr_pages; i++) {
> +		if (i < nr_pages &&
> +		    dmabuf_pages_contiguous(pages[i - 1], pages[i]))
> +			continue;
> +		sg_set_page(sg, pages[start], (i - start) << PAGE_SHIFT, 0);
> +		sg = sg_next(sg);
> +		start = i;
> +	}
> +
>  	return sgt;
>  
>  out:
> 
> base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
> 

