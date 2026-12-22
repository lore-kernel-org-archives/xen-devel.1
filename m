Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11726606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTIg+Jkq
Received: from list by lists.xenproject.org with outflank-mailman.1544728.1719912 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfptn-0002tm-CS; Tue, 22 Dec 2026 02:46:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544728.1719912; Tue, 22 Dec 2026 02:46:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfptn-0002tf-9R; Tue, 22 Dec 2026 02:46:47 +0000
Received: by outflank-mailman (input) for mailman id 1544728;
 Tue, 22 Dec 2026 02:46:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfptm-0002tX-Dt
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 02:46:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfptl-002EKI-R9
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 03:46:45 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e443-2eae-0a2a0a5409dd-0a2a4502c1d6-16
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:46:45 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e494-4900-0a2a45020019-aceafc1fd916-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:46:45 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 41CF04392F;
 Tue, 22 Dec 2026 02:46:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAB321F000DA;
 Tue, 22 Dec 2026 02:46:41 +0000 (UTC)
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
	s=k20260515; t=1797907603;
	bh=UeFvyU1PSV2kG+lXSCQoA2FEwUzlncLSntG62qChq5Q=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JTIg+JkqrSSi9rALKnbS/HGOhcRkbxlZz5ST3m03nkQaaUHheINNOXimUE4YOHx55
	 ZI0LCuC6Bxpr1QhzjY9WFQFlPu8kwCEvb2hmyDR8FvE7+PdJm3wxzteiipyRRPXWDy
	 kCvvITR0ggax+ckO7a5dEBdjlxLRNtmawwWz0Tv3FBYgy0LVbeSUS8vU6Rrz7QKU+w
	 bg6L5P4p4+/6qajN2EdWKjO1nvlqS4nRl5KG54MdL+0s7e24aO//hFSmK+lr80HN/4
	 jtjjtIIqW1aRaAihvaeVlwa+jh+RAs/BJeZqPjMRIpIt3iOhp0pNvQeaTIG+2gMKEx
	 y2BtToFMYfQ6g==
Date: Mon, 21 Dec 2026 18:46:41 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, Anthony PERARD <anthony.perard@vates.tech>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v5 2/4] xen/pdx: handle an empty region as the page at
 its base
In-Reply-To: <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
Message-ID: <f59a5855-d662-6211-1670-768b25aa6f72@kernel.org>
References: <cover.1797869501.git.roger.pau@amd.com> <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797907605-F85256C6-FBF8A23A/0/0
X-purgate-type: clean
X-purgate-size: 3967
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Roger Pau Monne wrote:
> pdx_is_region_compressible() is not consistent for an empty region.  With
> mask compression pdx_region_mask() takes the last page of the region as
> pfn + npages - 1, which for an empty region is the page before the base.
> The region can then be reported as not compressible, even when its base
> is.  With offset compression an empty region right past the end of a
> compressible window can be reported as compressible.  A page at that
> address is not, and the address does not translate to a PDX and back.
> 
> Handle an empty region as the single page at its base, in both
> implementations.  This changes the result in the two cases above: with
> mask compression an empty region at a compressible address is now
> compressible, and with offset compression an empty region right past the
> end of a window no longer is.  No caller is known to pass an empty region.
> 
> Add checks for an empty region at the start and at the end of each range
> to the test.
> 
> Fixes: 63d077ede470 ("xen/pdx: Standardize region validation wrt pdx compression")
> Fixes: c5c45bcbd6a1 ("pdx: introduce a new compression algorithm based on region offsets")
> Signed-off-by: Roger Pau Monne <roger.pau@amd.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> Changes since v4:
>  - New in this version.
> 
>  tools/tests/pdx/test-pdx.c | 17 +++++++++++++++++
>  xen/common/pdx.c           |  7 +++++--
>  2 files changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/tests/pdx/test-pdx.c b/tools/tests/pdx/test-pdx.c
> index 6728ffc7a5e8..abd7e043251d 100644
> --- a/tools/tests/pdx/test-pdx.c
> +++ b/tools/tests/pdx/test-pdx.c
> @@ -263,6 +263,23 @@ int main(int argc, char **argv)
>              if ( !start && !end )
>                  break;
>  
> +            if ( !pdx_is_region_compressible(pfn_to_paddr(start), 0) )
> +            {
> +                printf("Empty region at %#lx should be compressible\n", start);
> +                print_ranges(tests[i].ranges);
> +                ret_code = EXIT_FAILURE;
> +            }
> +
> +            /* An empty region is handled as the page at its base. */
> +            if ( pdx_is_region_compressible(pfn_to_paddr(end), 0) &&
> +                 end != pdx_to_pfn(pfn_to_pdx(end)) )
> +            {
> +                printf("Empty region at %#lx wrongly reported compressible\n",
> +                       end);
> +                print_ranges(tests[i].ranges);
> +                ret_code = EXIT_FAILURE;
> +            }
> +
>              if ( !pdx_is_region_compressible(pfn_to_paddr(start), 1) ||
>                   !pdx_is_region_compressible(pfn_to_paddr(end - 1), 1) )
>              {
> diff --git a/xen/common/pdx.c b/xen/common/pdx.c
> index 2990bed05110..a4924c760eed 100644
> --- a/xen/common/pdx.c
> +++ b/xen/common/pdx.c
> @@ -231,8 +231,9 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
>  {
>      unsigned long pfn = paddr_to_pfn(base);
>  
> +    /* Handle an empty region as the page at its base. */
>      return !(pfn & pfn_hole_mask) &&
> -           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
> +           !(pdx_region_mask(pfn, npages ?: 1) & ~pfn_pdx_bottom_mask);
>  }
>  
>  bool __init pfn_pdx_compression_setup(paddr_t base)
> @@ -324,9 +325,11 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
>  {
>      unsigned long pfn = PFN_DOWN(base);
>      unsigned long pfn_base = pfn_bases[PFN_TBL_IDX(pfn)];
> +    /* Handle an empty region as the page at its base. */
> +    unsigned long last = pfn + (npages ?: 1) - 1;
>  
>      return pfn >= pfn_base &&
> -           pfn + npages <= pfn_base + pdx_region_size;
> +           last < pfn_base + pdx_region_size;
>  }
>  
>  static int __init cf_check cmp_node(const void *a, const void *b)
> -- 
> 2.47.3
> 

