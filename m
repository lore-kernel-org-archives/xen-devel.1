Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD3B606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=J/pMa6Fz
Received: from list by lists.xenproject.org with outflank-mailman.1523134.1710046 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqB7-0004vB-SJ; Fri, 11 Dec 2026 02:16:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523134.1710046; Fri, 11 Dec 2026 02:16:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqB7-0004v4-PD; Fri, 11 Dec 2026 02:16:09 +0000
Received: by outflank-mailman (input) for mailman id 1523134;
 Fri, 11 Dec 2026 02:16:08 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xbqB6-0004uy-31
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:16:08 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqB5-00000007WWe-3OEs;
 Fri, 11 Dec 2026 02:16:07 +0000
Received: from [158.140.56.121] (helo=[10.30.129.112])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqB5-0000000B3IN-2j99;
 Fri, 11 Dec 2026 02:16:07 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xen.org;
	s=20200302mail; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=3EfaRckWGfVBUoUe0ReMSkb2nAd7D8/w3VmTUzinDbY=; b=J/pMa6FzsR99lzT4OfcbuodZYu
	aaRdwMGMFfFIZM7plDfMItmnFm0pBIKLm9C7ybuZQieLhvSIg6AQeXZAW10iJOAMcd+OKeMV2S7WL
	Shpq1ImBH4eIM0KcoahmSSmR0FlbEMaiIoPdsPoU25RZPJIXmbmDrjQVyDMbOkv1hwdg=;
Message-ID: <b33cd04b-07cb-48a4-89b7-5f1efb1c77a1@xen.org>
Date: Thu, 10 Dec 2026 18:16:06 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xen/arm: gic-v3: bound redistributor discovery by the
 mapped region
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261210211712.552861-1-mykola_kvach@epam.com>
 <20261210211712.552861-2-mykola_kvach@epam.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261210211712.552861-2-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 10/12/2026 13:17, Mykola Kvach wrote:
> Redistributor discovery stops at GICR_TYPER.Last. If firmware describes
> a shorter region, the next TYPER read can fall outside the mapping. A
> matching redistributor also needs its adjacent SGI frame for local IRQ
> setup.

Did you see an issue on real HW? I have checked Linux and they don't 
seem to have such logic (see gic_iteratate_rdists()). So it makes me 
wonder whether it is actually sane to continue to boot on such hardware.

> Furthermore, an explicit DT stride smaller than the current
> redistributor's architectural frame size (128 KiB, or 256 KiB when
> GICR_TYPER.VLPIS is set) would step into the SGI or VLPI frame of the
> current redistributor rather than the next one.

Similar question here. Overall, the logic is self-contained so I am not 
against hardening the code. But it would be good to clarify in the 
commit message the aim of this work.
> 
> Require an RD and SGI frame before the first access. Track the bytes
> remaining in each region, reject an explicit stride smaller than the
> current redistributor frame size, and advance only when the next frame
> pair fits inside the mapping. This covers both DT and ACPI redistributor
> regions.
> 
> Fixes: bc183a0235e0 ("xen/arm: Add support for GIC v3")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
>   xen/arch/arm/gic-v3.c | 28 ++++++++++++++++++++++------
>   1 file changed, 22 insertions(+), 6 deletions(-)
> 
> diff --git a/xen/arch/arm/gic-v3.c b/xen/arch/arm/gic-v3.c
> index 184209826d..322b9298dc 100644
> --- a/xen/arch/arm/gic-v3.c
> +++ b/xen/arch/arm/gic-v3.c
> @@ -917,6 +917,11 @@ static int gicv3_populate_rdist(void)
>       for ( i = 0; i < gicv3.rdist_count; i++ )
>       {
>           void __iomem *ptr = gicv3.rdist_regions[i].map_base;
> +        paddr_t remaining = gicv3.rdist_regions[i].size;
> +
> +        /* The RD and SGI frames must both fit in the mapping. */
> +        if ( remaining < SZ_128K )

I think it would be worth printing an error message.

> +            continue;
>   
>           reg = readl_relaxed(ptr + GICR_PIDR2) & GIC_PIDR2_ARCH_MASK;
>           if ( reg != GIC_PIDR2_ARCH_GICv3 && reg != GIC_PIDR2_ARCH_GICv4 )
> @@ -928,6 +933,9 @@ static int gicv3_populate_rdist(void)
>           }
>   
>           do {
> +            paddr_t min_stride;
> +            paddr_t stride = gicv3.rdist_stride;
> +
>               typer = readq_relaxed_non_atomic(ptr + GICR_TYPER);
>   
>               if ( (typer >> 32) == aff )
> @@ -972,15 +980,23 @@ static int gicv3_populate_rdist(void)
>               if ( gicv3.rdist_regions[i].single_rdist )
>                   break;
>   
> -            if ( gicv3.rdist_stride )
> -                ptr += gicv3.rdist_stride;
> -            else
> +            min_stride = (typer & GICR_TYPER_VLPIS) ? SZ_256K : SZ_128K;

I would prefer if we keep the existing logic to compute the default 
stride. It makes easier to match the size with the specification. The 
code would look like:

min_stride = SZ_64K * 2 /* RD_base + SGI_base */
if ( type & GICR_TYPER_VLPIS )
   min_stride += ... /* VLPI_base + reserved page */

 > +            if ( !stride )> +                stride = min_stride;
> +            else if ( stride < min_stride )
>               {
> -                ptr += SZ_64K * 2; /* Skip RD_base + SGI_base */
> -                if ( typer & GICR_TYPER_VLPIS )
> -                    ptr += SZ_64K * 2; /* Skip VLPI_base + reserved page */
> +                dprintk(XENLOG_ERR,
> +                        "GICv3: Redistributor stride %#"PRIpaddr" smaller than frame size %#"PRIpaddr"\n",
> +                        stride, min_stride);
> +                break;
>               }
>   
> +            if ( stride > remaining - SZ_128K )

A correctly defined redistributor range should finish with 
GICR_TYPER.LAST. At minimum we should print an error if this is not the 
case.

> +                break;
 > +> +            remaining -= stride;
> +            ptr += stride;
> +
>           } while ( !(typer & GICR_TYPER_LAST) );
>       }
>   

Cheers,

-- 
Julien Grall


