Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E95606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKWPKGhH
Received: from list by lists.xenproject.org with outflank-mailman.1552050.1723764 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiU5X-0000VS-Kd; Tue, 29 Dec 2026 10:05:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552050.1723764; Tue, 29 Dec 2026 10:05:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiU5X-0000VL-I1; Tue, 29 Dec 2026 10:05:51 +0000
Received: by outflank-mailman (input) for mailman id 1552050;
 Tue, 29 Dec 2026 10:05:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiU5W-0000VF-Dv
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 10:05:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiU5V-004Jg2-1w
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 11:05:49 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3385ee-e002-0a2a0a5209dd-0a2a4504a018-38
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 11:05:49 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3385fc-b57f-0a2a45040019-d155802cd0b0-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 11:05:48 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so51663485e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 02:05:48 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm567662665e9.2.2026.12.29.02.05.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 02:05:47 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538748; x=1799143548; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7D0bo6XyYaNBaXqNmc/4MODaux/NEum3hZUTvFglsr8=;
        b=SKWPKGhH93Z7GihgY+bHnYQqidCu0YE16BhZnKvoMyRwDp2ODAstA3i5Uwa+sSo+uD
         vnJrQ6lEGrdNkT6yow3j20uI5p+kFkdG9x487Tagd2U0CddoeqfsvpPU6RdAGPaGi5zn
         B6AgqIa8HYBRv8dAPM+jrsh9PYo3bEusHtJGQTkphVqnlntECq21zwqOxLaZsTyXjO+b
         IDTeRMrTHPlMa4m8x4Txofxh2KTlZSf4KUAXsvUXp8e3OGjxqM6m7OIRjhedY72Ws5Vs
         CLbuMGyEuIlENUnYYvDbwuy2nTWgj6jULJr9lpUxPr6CDNOAG/5xvkxZtTv5ABi6TWBV
         ULqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538748; x=1799143548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7D0bo6XyYaNBaXqNmc/4MODaux/NEum3hZUTvFglsr8=;
        b=Vhy60rxfUYsypdmugddq6NP+V6tgFSNIwom2XhDWQcVKpncHYw71vjtu/7oMV7gd6k
         bew2uU/u1PeowQYxPSGrzbjOeQsXLOjADA0+PyKnyDSetfpBGwMFePC1FRtovPy5coJu
         VRiFzEBn0VNqeSfhxoiI9/X4cC6dm64v7gpKu7YUVgnvIKN7ZgVsw7ReURn6rGaXiRXx
         uAfOOc2NYNBBr38G+fJegu+wD90zjxM//vuFDywfUxSPP3VMLaaUuWGiZNUXayJdraYZ
         kpwH2RE2cJkWNm+fYuiDYmlYOfUim6YmaguFIHDlRi5lm91rFl53go6P9pZfv9i68Ke6
         gaGQ==
X-Forwarded-Encrypted: i=1; AL+hErH6Yt8gquvRjG0+poqWIfDBU0zJFLxTLMxE1vKiFPJeOQXg5tetapvvvwcCxObB0BquXwdeTyl0HXE=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEHjk61oeXf9YzPEcxaLCiVRIKy1zEKVAtHwSMgpgql3ZXflVOS
	sNqUpvIzH5ezvhHpMBnFN5nHIpoFE7MQuyyTIqwcP/yKzMZ3/tsRnBxn
X-Gm-Gg: AZFdTZfMmEau8ViJdA5T6QlvjgDoHtp01UfjFo+ziY21mCyjfyKzszx2IAN2/0WYRnv
	zNTEkf+gr8AQMq1UNlwxvibyOVYnB9pzNoCX5jE7Z7zvwAtnbgohSbh8JaDEr13b9N5no2lGujF
	WMY3h3SLPgd8u6hMOQrMJkvkbTXspZbYy7fUySYFdYMLqxE++9s9aqpMSIXL1dKstgEIaQkm+LE
	SzJgZd6CUOvd32mllSFRWB5nbezoKFVFtGZA+Q0JiIR4CQsPLAJloaIU9kpmxhstIOMrWsHayVh
	11zy1QOeBxbmxRoisvCaipvL3Xqq3gzPhkE7FKE8XFEOQT/s8GX5mhQ4XmMsVdy1PRFar6+a2ro
	I36C2iI3ckQQHK0xXC1193b99GVT8x3LUP7udyIJ/+tBLVNrNnGk5eLbNYze1OWJGDs4po638Gn
	QPRffJKX1VgGrI5ogW/PPR+N/kHQtpvNOGahZHQTFkNvjNl6YCyKDITOhVL3qsG6xDfGcbe8SnT
	PET/pDDNmH7hro5QC7RIg5gEYwNTZkhVKXrwixvH2qj+e2uZ5YSnluJTPkuCAhBkUehhpZF2aZA
	H0y9fJevazhX5eqPvv9ty2Qaf9Lr5vbUqCWJnoluOP5Uh70/M5crDQ4CRyysoTi+AClYowQ3GvW
	W8G2MM/PAubPVuLvl/SC2gO4=
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr255832195e9.14.1798538748203;
        Tue, 29 Dec 2026 02:05:48 -0800 (PST)
Message-ID: <aad6838f-5a1e-43c9-b653-dd05e8e55465@gmail.com>
Date: Tue, 29 Dec 2026 11:05:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xen/riscv: implement d-cache maintenance with Zicbom
To: Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Doug Goldstein <cardoe@cardoe.com>
References: <20261229-riscv-dcache-zicbom-v1-0-cefa0632d2bf@baylibre.com>
 <20261229-riscv-dcache-zicbom-v1-1-cefa0632d2bf@baylibre.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261229-riscv-dcache-zicbom-v1-1-cefa0632d2bf@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1798538748-508D9B50-2595691E/0/0
X-purgate-type: clean
X-purgate-size: 11228
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 9:38 AM, Carlo Caione wrote:
> clean_dcache_va_range() and clean_and_invalidate_dcache_va_range() do
> nothing, so flush_page_to_ram() leaves the content of a scrubbed page in
> the d-cache. Guests are free to map their memory as non-cacheable, as
> henvcfg.PBMTE is set, and can hence read from RAM what the previous owner

As for henvcfg.PBMTE, it shouldn't be set for guests in the first place:
Svpbmt isn't exposed to them (its guest flags are NONE in 
riscv_isa_ext[]), but vcpu_csr_init() still checks the host ISA instead 
of the guest one. With PBMTE clear, the PBMT bits in VS-stage PTEs are 
reserved and setting them raises a page fault. The p2m doesn't set PBMT 
for RAM either, so guest accesses to RAM always go through the cache, 
and hence see the scrubbed data even if it hasn't been written back to 
RAM yet. That closes the leak even if Xen has no way to clean the 
d-cache. This is for a separate patch, and yours is still needed for 
non-coherent DMA and for when Svpbmt gets exposed to guests, but the 
description would then need adjusting.

> of the page had left there.
> 
> Devices whose DMA isn't coherent depend on the same functions.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   xen/arch/riscv/cpufeature.c             | 79 +++++++++++++++++++++++++++++++++
>   xen/arch/riscv/include/asm/cpufeature.h |  3 +-
>   xen/arch/riscv/include/asm/insn-defs.h  | 13 ++++++
>   xen/arch/riscv/include/asm/page.h       | 39 +++++++++++++---
>   4 files changed, 127 insertions(+), 7 deletions(-)
> 
> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
> index 32a464d572..14824e0293 100644
> --- a/xen/arch/riscv/cpufeature.c
> +++ b/xen/arch/riscv/cpufeature.c

[...]

> +
> +/* cbo.clean and cbo.flush trap if M-mode has left menvcfg.CBCFE clear. */
> +static bool __init probe_cbo(void)
> +{
> +    asm_inline goto (
> +        ASM_ZICBOM("1: cbo.clean (%[va])")
> +        ASM_EXTABLE(1b, %l[fault])
> +        :
> +        : [va] "r" (&cbom_block_size)
> +        : "memory"
> +        : fault );
> +
> +    return true;
> +
> + fault:
> +    return false;
> +}
> +

Don't we also want to check if compiler support ZICBOM instructions?

>   void __init riscv_fill_hwcap(void)
>   {
>       unsigned int i;
> @@ -723,6 +775,33 @@ void __init riscv_fill_hwcap(void)
>                 "Firmware (M-mode) left mstateen0.SE0 (bit 63) clear\n"
>                 "Please update OpenSBI / M-mode firmware\n");
>   
> +    if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_zicbom) )
> +    {
> +        unsigned int size = dt_get_cache_block_size("riscv,cbom-block-size");
> +
> +        if ( !size )
> +            printk(XENLOG_WARNING
> +                   "Zicbom: no usable \"riscv,cbom-block-size\"; ignored\n");
> +        else if ( !probe_cbo() )
> +            printk(XENLOG_WARNING
> +                   "Zicbom: not enabled by M-mode firmware; ignored\n");
> +        else
> +            cbom_block_size = size;
> +    }

This puts new requirements on the firmware, so please document them in
docs/misc/riscv/booting.txt: the same valid riscv,cbom-block-size in all
CPU nodes, and menvcfg.CBCFE set.

> +
> +    /*
> +     * Zicbom isn't mandatory: without it the d-cache is never cleaned, which
> +     * is fine as long as nothing bypasses it. Report it, as a platform may
> +     * have its own cache operations, to be wired up in cbo_va_range().
> +     */
> +    if ( !cbom_block_size )
> +    {
> +        __clear_bit(RISCV_ISA_EXT_zicbom, riscv_isa);
> +        printk(XENLOG_WARNING
> +               "Zicbom unavailable: the d-cache is never cleaned; wire up "
> +               "this platform's cache operations in cbo_va_range()\n");
> +    }
> +

This is my main concern. Not having Zicbom can mean three different
things:
1. The platform needs no cache maintenance, because it is fully coherent
    or, like QEMU, doesn't model caches. Doing nothing is correct, and 
the warning is misleading, as there is nothing to wire up.
2. The platform has its own cache operations. Linux has them for SiFive,
    Andes, StarFive and T-Head, for example. Doing nothing is wrong.
3. Xen doesn't know the platform. Doing nothing may well be wrong, and
    then the leak from your commit message is still there.

In cases 2 and 3 Xen now boots with only a warning, whereas before it
didn't even build. The #error was added by commit 81d80f44ef72
("xen/riscv: implement data and instruction cache operations") so that
nobody misses this when porting Xen to a new platform, and I'd like to
keep that. The #error itself can't stay, as the same binary can now run 
on any platform with Zicbom, but the check can move to boot time:

     if ( !cbom_block_size )
     {
         __clear_bit(RISCV_ISA_EXT_zicbom, riscv_isa);

         if ( !IS_ENABLED(CONFIG_QEMU_PLATFORM) () )
             panic("No way to maintain the d-cache: Zicbom can't be 
used, and "
                   "Xen knows no other cache operations for this 
platform\n");
     }

panic() may be too strict once henvcfg.PBMTE is fixed, as nothing would
bypass the cache then until we have passthrough. A warning would do in
that case, but it still shouldn't be printed on platforms which need
nothing.

Note that as long as guests can use Svpbmt, coherent DMA alone isn't
enough for a platform to be listed there: according to the Svpbmt 
chapter, accessing the same location with different cacheability 
attributes may cause loss of coherence. So a platform has to state 
explicitly that it needs nothing; the lack of Zicbom alone doesn't tell 
that.

Also, cbo_va_range() isn't the place for platform specific operations: 
it is Zicbom only, and returns early if cbom_block_size is 0. They 
should be called from clean_dcache_va_range() and 
clean_and_invalidate_dcache_va_range() instead.

>       /*
>        * Zihintpause isn't mandatory: the encoding used by cpu_relax() is a
>        * HINT which executes as a no-op on hardware without the extension.
> diff --git a/xen/arch/riscv/include/asm/cpufeature.h b/xen/arch/riscv/include/asm/cpufeature.h
> index d42189e8eb..245c1b6801 100644
> --- a/xen/arch/riscv/include/asm/cpufeature.h
> +++ b/xen/arch/riscv/include/asm/cpufeature.h
> @@ -28,7 +28,8 @@ enum riscv_isa_ext_id {
>       RISCV_ISA_EXT_m,
>       RISCV_ISA_EXT_q,
>       RISCV_ISA_EXT_v,
> -    RISCV_ISA_EXT_zicntr = RISCV_ISA_EXT_BASE,
> +    RISCV_ISA_EXT_zicbom = RISCV_ISA_EXT_BASE,
> +    RISCV_ISA_EXT_zicntr,
>       RISCV_ISA_EXT_zicsr,
>       RISCV_ISA_EXT_zifencei,
>       RISCV_ISA_EXT_zihintpause,
> diff --git a/xen/arch/riscv/include/asm/insn-defs.h b/xen/arch/riscv/include/asm/insn-defs.h
> index 1bcdbfde3f..94dfdb1902 100644
> --- a/xen/arch/riscv/include/asm/insn-defs.h
> +++ b/xen/arch/riscv/include/asm/insn-defs.h
> @@ -7,4 +7,17 @@
>       asm volatile ( "hfence.vvma %z0, %z1" \
>                     :: "rJ" (vaddr), "rJ" (asid) : "memory" )
>   
> +/* Zicbom is probed at boot, so it can't be part of -march. */

I think it still could be part of march if compiler support it. Then ...

> +#define ASM_ZICBOM(insn)      \
> +    ".option push\n"          \
> +    ".option arch, +zicbom\n" \
> +    insn "\n"                 \
> +    ".option pop\n"

... won't be needed.

And if zicbom at probe time isn't avaialble then we anyway can't use ...

> +
> +#define CBO_CLEAN(vaddr) \
> +    asm volatile ( ASM_ZICBOM("cbo.clean (%0)") :: "r" (vaddr) : "memory" )
> +
> +#define CBO_FLUSH(vaddr) \
> +    asm volatile ( ASM_ZICBOM("cbo.flush (%0)") :: "r" (vaddr) : "memory" )
> +

... this.

>   #endif /* RISCV_INSN_DEFS_H */
> diff --git a/xen/arch/riscv/include/asm/page.h b/xen/arch/riscv/include/asm/page.h
> index 7a2ac2be4d..fb6dd1c1ce 100644
> --- a/xen/arch/riscv/include/asm/page.h
> +++ b/xen/arch/riscv/include/asm/page.h
> @@ -8,10 +8,13 @@
>   #include <xen/bug.h>
>   #include <xen/const.h>
>   #include <xen/errno.h>
> +#include <xen/macros.h>
>   #include <xen/types.h>
>   
>   #include <asm/atomic.h>
> +#include <asm/insn-defs.h>
>   #include <asm/page-bits.h>
> +#include <asm/system.h>
>   
>   #define VPN_MASK                    (PAGETABLE_ENTRIES - 1UL)
>   
> @@ -196,21 +199,45 @@ static inline bool pte_is_superpage(pte_t p, unsigned int level)
>       return (level > 0) && pte_is_mapping(p);
>   }
>   
> +/* Size of the blocks Zicbom operates on, 0 if Zicbom can't be used. */
> +extern unsigned int cbom_block_size;
> +
> +static always_inline void cbo_va_range(const void *p, unsigned long size,
> +                                       bool invalidate)
> +{
> +    const unsigned long block_size = cbom_block_size;
> +    unsigned long va = (unsigned long)p;
> +    const unsigned long end = va + size;
> +
> +    if ( !block_size || !size )
> +        return;
> +
> +    for ( va = ROUNDDOWN(va, block_size); va < end; va += block_size )
> +    {
> +        if ( invalidate )
> +            CBO_FLUSH(va);
> +        else
> +            CBO_CLEAN(va);
> +    }
> +
> +    /*
> +     * Make sure the operations above, which fences treat as writes, are
> +     * complete before continuing. fence.i doesn't order them.
> +     */
> +    RISCV_FENCE(w, iorw);

The Svpbmt chapter asks for "fence iorw, iorw" both before and after
cbo.flush in this situation. I think it's fine not to have the first 
one, as CBO operations behave as stores in the PPO rules, so they are 
already ordered after this hart's earlier accesses to the same block. 
Could you please mention that in the comment?

> +}
> +
>   static inline int clean_and_invalidate_dcache_va_range(const void *p,
>                                                          unsigned long size)
>   {
> -#ifndef CONFIG_QEMU_PLATFORM
> -# error "should clean_and_invalidate_dcache_va_range() be updated?"
> -#endif
> +    cbo_va_range(p, size, true);
>   

With both #error-s gone, CONFIG_QEMU_PLATFORM has no users left, 
although it stays in Kconfig, the defconfig and the CI config. The check 
suggested above would use it again.

This approach treats Zicbom as the only way to maintain the d-cache: if 
it can't be used, Xen prints a warning and carries on, whatever the 
platform is. That feels wrong to me, as there are at least two other cases:
- The platform doesn't need any d-cache maintenance. We already have one
   like that, QEMU, as it doesn't model caches. A system where everything
   is fully coherent, including non-cacheable mappings made by guests,
   would behave the same. The warning is misleading there, as there is
   nothing to wire up.
- The platform has its own way to clean the d-cache. Linux already has
   several of them, see the users of riscv_nonstd_cache_ops. Doing 
nothing   is wrong there, and a warning isn't enough.

So I think CONFIG_QEMU_PLATFORM is still needed (or maybe could/should 
be renamed in future): the platform has to say
which of these cases it is, as the lack of Zicbom alone doesn't tell that.

~ Oleksii

