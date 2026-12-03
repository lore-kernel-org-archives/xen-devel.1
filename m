Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE92606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQMxCkV0
Received: from list by lists.xenproject.org with outflank-mailman.1511393.1703826 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYvPu-0007nk-KK; Thu, 03 Dec 2026 01:15:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511393.1703826; Thu, 03 Dec 2026 01:15:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYvPu-0007nZ-Ga; Thu, 03 Dec 2026 01:15:22 +0000
Received: by outflank-mailman (input) for mailman id 1511393;
 Thu, 03 Dec 2026 01:15:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYvPt-0007nT-8Z
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:15:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYvPs-00APKa-LK
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:15:20 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10c23a-bab6-0a2a0a5309dd-0a2a45079a5a-42
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:15:20 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10c2a7-b4ea-0a2a45070019-ac6904feded6-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:15:20 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF8FC60CD9;
 Thu,  3 Dec 2026 01:15:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE911F000C1;
 Thu,  3 Dec 2026 01:15:17 +0000 (UTC)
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
	s=k20260515; t=1796260518;
	bh=W8h+3OpG0qMbbn4jQCxBQ2FUcCxd9MD8ptUtWwY0w5c=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=mQMxCkV09kxIBlXa9+giSWtUfLqjWvJmJO/0849mJmOcXuy7tUHEDmQPCXlJMwgfy
	 4wkxJcNNMavhe002vTfXnmhdniATTVMCWtavO6SqlRT78PAiyNNFhJrYJA43r4xU61
	 A6XjQzHKPR8BQEFbprlcsHtN7kqun/Sm+wXOOT+oYpdBvk6Ak6zEcZgqWov9whC7ye
	 20gV0hvr6LgPZB433U+YkLnEOAPHsYjqmDV5SOcRLVAA4jnrF+HuYJ7e1wKQK6O0AT
	 PPfoJMvNOrYiE6Xiyh1iSclTFh4EdcuuDji7VyGWWJlWozhy+BAgqANfccA5Saj/Ia
	 FB/elNZ+g07PQ==
Date: Wed, 2 Dec 2026 17:15:16 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Luca Di Maio <luca@edera.dev>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2 5/5] xen/arm64: use LSE for arch_fetch_and_add()
In-Reply-To: <20261201160817.466800-6-luca@edera.dev>
Message-ID: <d868d9ba-3b1e-5c43-0c64-0db9d89e90aa@kernel.org>
References: <20261201160817.466800-1-luca@edera.dev> <20261201160817.466800-6-luca@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1796260520-A5AC0AE4-DF594F65/0/0
X-purgate-type: clean
X-purgate-size: 2417
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026, Luca Di Maio wrote:
> The spinlock tickets come from __sync_fetch_and_add(), which the
> compiler builds from an exclusive loop for Armv8.0. On arm64, use
> LDADDAL when the CPU has LSE and the builtin otherwise; the builtin
> macro is now arm32 only, as it would replace the arm64 function.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Luca Di Maio <luca@edera.dev>
> ---
>  xen/arch/arm/include/asm/arm64/system.h | 20 ++++++++++++++++++++
>  xen/arch/arm/include/asm/system.h       |  2 ++
>  2 files changed, 22 insertions(+)
> 
> diff --git a/xen/arch/arm/include/asm/arm64/system.h b/xen/arch/arm/include/asm/arm64/system.h
> index 2e2ee212a1..4cf3295b16 100644
> --- a/xen/arch/arm/include/asm/arm64/system.h
> +++ b/xen/arch/arm/include/asm/arm64/system.h
> @@ -3,6 +3,7 @@
>  #define __ASM_ARM64_SYSTEM_H
>  
>  #include <asm/arm64/cmpxchg.h>
> +#include <asm/arm64/lse.h>
>  
>  /* Uses uimm4 as a bitmask to select the clearing of one or more of
>   * the DAIF exception mask bits:
> @@ -58,6 +59,25 @@ static inline int local_fiq_is_enabled(void)
>      return !(flags & PSR_FIQ_MASK);
>  }
>  
> +/* For Armv8.0 the compiler builds the builtin from an LL/SC loop. */
> +static always_inline uint32_t arch_fetch_and_add(volatile uint32_t *ptr,
> +                                                 uint32_t v)
> +{
> +    if ( system_uses_lse_atomics() )
> +    {
> +        uint32_t old;
> +
> +        asm volatile ( __LSE_PREAMBLE
> +                       "ldaddal %w2, %w0, %1"
> +                       : "=&r" (old), "+Q" (*ptr)
> +                       : "r" (v)
> +                       : "memory" );
> +        return old;
> +    }
> +
> +    return __sync_fetch_and_add(ptr, v);
> +}
> +
>  #endif
>  /*
>   * Local variables:
> diff --git a/xen/arch/arm/include/asm/system.h b/xen/arch/arm/include/asm/system.h
> index 65d5c8e423..b988f79102 100644
> --- a/xen/arch/arm/include/asm/system.h
> +++ b/xen/arch/arm/include/asm/system.h
> @@ -58,7 +58,9 @@ static inline int local_abort_is_enabled(void)
>      return !(flags & PSR_ABT_MASK);
>  }
>  
> +#ifdef CONFIG_ARM_32
>  #define arch_fetch_and_add(x, v) __sync_fetch_and_add(x, v)
> +#endif

Please move it under asm/arm32/system.h


>  extern struct vcpu *__context_switch(struct vcpu *prev, struct vcpu *next);
>  
> -- 
> 2.47.3
> 

