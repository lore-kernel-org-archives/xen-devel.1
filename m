Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92938606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMZC+ppX
Received: from list by lists.xenproject.org with outflank-mailman.1544723.1719905 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfpsk-0002Q7-3w; Tue, 22 Dec 2026 02:45:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544723.1719905; Tue, 22 Dec 2026 02:45:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfpsk-0002Q0-0E; Tue, 22 Dec 2026 02:45:42 +0000
Received: by outflank-mailman (input) for mailman id 1544723;
 Tue, 22 Dec 2026 02:45:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfpsj-0002Pu-A0
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 02:45:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfpsi-002E70-NB
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 03:45:40 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e3b0-2eae-0a2a0a5409dd-0a2a450983d0-42
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:45:40 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29e453-be1a-0a2a45090019-ac6904feb3c8-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:45:40 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 042B46053C;
 Tue, 22 Dec 2026 02:45:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B7E1F000D9;
 Tue, 22 Dec 2026 02:45:37 +0000 (UTC)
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
	s=k20260515; t=1797907538;
	bh=c6D+ZLQ2zBkKoSOGq7ZFv4EvREc1r8c+rZ56khK76T4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=CMZC+ppX/5+au1faKYdAJjhUcyXH0hP4IUq1TV5X38MOW5LaT3hHBvA9WTJQG1dIw
	 UHptXC6xrmzTdfNWOS5OzDchngoB0DCZK/fnVtFu/aFYeOmFUmZ0eWvqoYJ5tNVOWS
	 HSpymGg5m0ZqiG9gv5oA0TrNrhO88AHvmJZf0YU+JD2Ca4UTPgBI6MscTsK6m0/ddw
	 avwZWwqgEDNydPNFCVHa0psbqK4ykwsmM2+ns810Bp+DiQnQFe5njVRpXvHQrbcnDq
	 ZpQwblxagoL/T5NWUvWO28tOeghLiMKCvQS/Ybw5TA8QBNStlNbHNsVNMUMIWvSG3X
	 JZUgpnk6OQe1Q==
Date: Mon, 21 Dec 2026 18:45:36 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v5 1/4] xen/pdx: check the region in PFN units with mask
 compression
In-Reply-To: <a870bd960debcf9401c15af16a7530380c49bb52.1797869501.git.roger.pau@amd.com>
Message-ID: <6475b534-e34c-b38b-a102-b09c9320c60a@kernel.org>
References: <cover.1797869501.git.roger.pau@amd.com> <a870bd960debcf9401c15af16a7530380c49bb52.1797869501.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797907540-BCECE034-D8711A51/0/0
X-purgate-type: clean
X-purgate-size: 1645
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Roger Pau Monne wrote:
> With mask compression pdx_is_region_compressible() calculates the size of
> the region in bytes as an unsigned long, and tests the mask of the region
> against the inverse of ma_va_bottom_mask, which is an unsigned long as
> well.  When unsigned long is 32 bits wide the size of a region of 4GiB or
> more overflows, and the bits of the mask above bit 31 are never tested.
> Such a region can then be reported as compressible when it is not.
> 
> Calculate the mask of the region from its PFNs, and test it against
> pfn_pdx_bottom_mask.
> 
> Fixes: 63d077ede470 ("xen/pdx: Standardize region validation wrt pdx compression")
> Signed-off-by: Roger Pau Monne <roger.pau@amd.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
> Changes since v4:
>  - New in this version.
> 
>  xen/common/pdx.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/common/pdx.c b/xen/common/pdx.c
> index 23655ef3bd85..2990bed05110 100644
> --- a/xen/common/pdx.c
> +++ b/xen/common/pdx.c
> @@ -229,8 +229,10 @@ unsigned int __ro_after_init pfn_pdx_hole_shift = 0;
>  
>  bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
>  {
> -    return !(paddr_to_pfn(base) & pfn_hole_mask) &&
> -           !(pdx_region_mask(base, npages * PAGE_SIZE) & ~ma_va_bottom_mask);
> +    unsigned long pfn = paddr_to_pfn(base);
> +
> +    return !(pfn & pfn_hole_mask) &&
> +           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
>  }
>  
>  bool __init pfn_pdx_compression_setup(paddr_t base)
> -- 
> 2.47.3
> 

