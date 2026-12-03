Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E4D606A6B9
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SscxjBMV
Received: from list by lists.xenproject.org with outflank-mailman.1511341.1703779 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuqk-000728-1p; Thu, 03 Dec 2026 00:39:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511341.1703779; Thu, 03 Dec 2026 00:39:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuqj-000721-VO; Thu, 03 Dec 2026 00:39:01 +0000
Received: by outflank-mailman (input) for mailman id 1511341;
 Thu, 03 Dec 2026 00:39:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYuqi-00071v-K3
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:39:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYuqh-000498-Sr
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:38:59 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b9c1-bab6-0a2a0a5309dd-0a2a4503983e-48
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:38:59 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10ba22-fae8-0a2a45030019-ac6904fec3c4-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:38:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BDD3860D3E;
 Thu,  3 Dec 2026 00:38:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48D191F000C1;
 Thu,  3 Dec 2026 00:38:56 +0000 (UTC)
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
	s=k20260515; t=1796258337;
	bh=EQcIIJqA5dURylHBC8APsEusW5KTD3+Wljv7DWUyAgc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=SscxjBMVaKgLCpEk6JNV+Vhy0Syy5DeSR+gVDRMbh5v9W9lBwI5xwswTA9QQWvFXT
	 YKgoY/SZTmuQ4heQNOBbelXRMs7EFm/MNqUf5axWgBhYtHXD429ViHXLjJNmV70iYl
	 IcvVy9P3/GCi61dSZeaMGW0mWLcVJyKTPT+oQamWr+KhpIddOI+79M6NJN/aPWJT7e
	 WB5Bqx/IHZG8m3nK6EWd8aKFXyo6bw62sX9v2bFx22zufCPooOPN5PefV327/L/2F0
	 e0gfYk2txhIPNfadSvbYWkc9oJ1toROThWjh2uPtYlwWME7CLmrYtXBlkKLBjNQc0E
	 jfGQT1h3/eN8A==
Date: Wed, 2 Dec 2026 16:38:55 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Luca Di Maio <luca@edera.dev>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2 1/5] xen/arm64: detect the LSE atomic instructions
In-Reply-To: <20261201160817.466800-2-luca@edera.dev>
Message-ID: <6d0f1b11-7fe8-58c7-241b-1f891fd66544@kernel.org>
References: <20261201160817.466800-1-luca@edera.dev> <20261201160817.466800-2-luca@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1796258339-6D0D94E9-9B51DED6/0/0
X-purgate-type: clean
X-purgate-size: 4554
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026, Luca Di Maio wrote:
> Load/store exclusive loops give no forward-progress guarantee, so many
> CPUs contending on one cache line can livelock. Add the
> ARM64_HAS_LSE_ATOMICS capability and system_uses_lse_atomics(), patched
> at boot like Linux's alternative_has_cap_likely(), for the next patches.
> Assemblers older than binutils 2.26 lack .arch_extension, so Xen built
> with one keeps the exclusive loops.
> 
> Assisted-by: Claude:claude-opus-5-5

No need for this tag


> Signed-off-by: Luca Di Maio <luca@edera.dev>
> ---
> v2: move the assembler check to Kconfig (Jan)
> ---
>  xen/arch/arm/Kconfig                  |  4 ++++
>  xen/arch/arm/cpufeature.c             | 10 +++++++++
>  xen/arch/arm/include/asm/arm64/lse.h  | 31 +++++++++++++++++++++++++++
>  xen/arch/arm/include/asm/cpufeature.h |  3 ++-
>  4 files changed, 47 insertions(+), 1 deletion(-)
>  create mode 100644 xen/arch/arm/include/asm/arm64/lse.h
> 
> diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
> index b9c5c40678..b07c15e1cf 100644
> --- a/xen/arch/arm/Kconfig
> +++ b/xen/arch/arm/Kconfig
> @@ -11,6 +11,10 @@ config ARM_64
>  	select HAS_FAST_MULTIPLY
>  	select HAS_VPCI_GUEST_SUPPORT if PCI_PASSTHROUGH
>  
> +config HAS_AS_LSE
> +	def_bool $(as-instr,.arch_extension lse)
> +	depends on ARM_64
> +
>  config ARM
>  	def_bool y
>  	select DOMAIN_BUILD_HELPERS
> diff --git a/xen/arch/arm/cpufeature.c b/xen/arch/arm/cpufeature.c
> index 8d8cd19a96..144c3789a3 100644
> --- a/xen/arch/arm/cpufeature.c
> +++ b/xen/arch/arm/cpufeature.c
> @@ -22,6 +22,11 @@ static bool has_sb_instruction(const struct arm_cpu_capabilities *entry)
>  {
>      return system_cpuinfo.isa64.sb;
>  }
> +
> +static bool has_lse_atomics(const struct arm_cpu_capabilities *entry)
> +{
> +    return system_cpuinfo.isa64.atomic >= 2;

Please use a named constant instead of 2


> +}
>  #endif
>  
>  static const struct arm_cpu_capabilities arm_features[] = {
> @@ -31,6 +36,11 @@ static const struct arm_cpu_capabilities arm_features[] = {
>          .capability = ARM_HAS_SB,
>          .matches = has_sb_instruction,
>      },
> +    {
> +        .desc = "LSE atomic instructions",
> +        .capability = ARM64_HAS_LSE_ATOMICS,
> +        .matches = has_lse_atomics,
> +    },
>  #endif
>      {},
>  };
> diff --git a/xen/arch/arm/include/asm/arm64/lse.h b/xen/arch/arm/include/asm/arm64/lse.h
> new file mode 100644
> index 0000000000..3db2df3dfc
> --- /dev/null
> +++ b/xen/arch/arm/include/asm/arm64/lse.h
> @@ -0,0 +1,31 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * As Linux's asm/lse.h: LSE atomics always complete, where load/store
> + * exclusive loops can livelock under contention. Each atomic keeps the
> + * barriers of its load/store exclusive version.
> + */
> +#ifndef __ASM_ARM64_LSE_H
> +#define __ASM_ARM64_LSE_H

New headers should use ASM_ARM64_LSE_H


> +#include <asm/alternative.h>
> +
> +#define __LSE_PREAMBLE ".arch_extension lse\n"
> +
> +/* Patched at boot, like Linux's alternative_has_cap_likely(). */
> +static always_inline bool system_uses_lse_atomics(void)
> +{
> +#ifdef CONFIG_HAS_AS_LSE
> +    register_t ret;
> +
> +    asm_inline volatile ( ALTERNATIVE("mov %0, #0", "mov %0, #1",
> +                                      ARM64_HAS_LSE_ATOMICS)
> +                          : "=r" (ret) );

This costs a mov plus a cbz, and ties up a register, at every atomic
op. alternative_has_cap_likely() in Linux uses asm goto with
ALTERNATIVE("b %l[l_no]", "nop", cap), which is a single instruction.
Not a blocker, but it is cheap to do and these paths are hot.

Separately, ALTERNATIVE() already takes a CONFIG_ argument. That could
replace the #ifdef CONFIG_HAS_AS_LSE.



> +    return likely(ret);
> +#else
> +    /* The compiler drops the LSE blocks, which this assembler can't take. */
> +    return false;
> +#endif
> +}
> +
> +#endif /* __ASM_ARM64_LSE_H */
> diff --git a/xen/arch/arm/include/asm/cpufeature.h b/xen/arch/arm/include/asm/cpufeature.h
> index c554686415..4d097a77ce 100644
> --- a/xen/arch/arm/include/asm/cpufeature.h
> +++ b/xen/arch/arm/include/asm/cpufeature.h
> @@ -76,8 +76,9 @@
>  #define ARM_WORKAROUND_BHB_SMCC_3 15
>  #define ARM_HAS_SB 16
>  #define ARM64_WORKAROUND_1508412 17
> +#define ARM64_HAS_LSE_ATOMICS 18
>  
> -#define ARM_NCAPS           18
> +#define ARM_NCAPS           19
>  
>  #ifndef __ASSEMBLER__
>  
> -- 
> 2.47.3
> 

