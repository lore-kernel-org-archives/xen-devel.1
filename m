Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFE8606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDxNerfG
Received: from list by lists.xenproject.org with outflank-mailman.1522996.1709944 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbo4L-0006oE-Eb; Fri, 11 Dec 2026 00:01:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522996.1709944; Fri, 11 Dec 2026 00:01:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbo4L-0006o7-BH; Fri, 11 Dec 2026 00:01:01 +0000
Received: by outflank-mailman (input) for mailman id 1522996;
 Fri, 11 Dec 2026 00:00:59 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbo4J-0006o1-KN
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 00:00:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbo4I-001il0-Tj
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 01:00:58 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b3d2c-bab6-0a2a0a5309dd-0a2a45058386-34
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:00:58 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b3d39-4cb1-0a2a45050019-ac6904fecc3e-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:00:58 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1251460DB9;
 Fri, 11 Dec 2026 00:00:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859B41F0092B;
 Fri, 11 Dec 2026 00:00:55 +0000 (UTC)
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
	s=k20260515; t=1796947256;
	bh=7r/rWV09u3W/s6Ntr0aqrX6XuivwSRefsxbU0c2r2Oo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=fDxNerfGsN8B3mu0bhzt9ezmZ0aeZ7wcD5zK+RFZGSqmghoHh++PXeshY3R+8kdsO
	 wJPifJq4PR/Mr9oZ8oeXG+Ng1C7mhZTUuN0u4QKRFEjLEpUyxhD0H38k+QxGmwagqh
	 1NN8og4iheCePiMBfTMo+3Y1paLBgelKbwr+kKWCk7sQouFphhaZdiRPCbbd5spcIE
	 vwm5kh6rB4rHz57bnqeWj3JVsb/dAjhlU3xAlxNw8qNrg+Nl4uJt+6KDHQkkoeMI1f
	 BtUAqj5HeeaTxU4PjrfEF+NGxiOOIBPIoMtfeE70RmWMXFccdBieZe2llzu5n8Zb6Q
	 L0y7LOu0OE0+A==
Date: Thu, 10 Dec 2026 16:00:54 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Haseeb Ashraf <haseebashraf091@gmail.com>
cc: xen-devel@lists.xenproject.org, Haseeb Ashraf <haseeb.ashraf@siemens.com>, 
    sstabellini@kernel.org, julien@xen.org, bertrand.marquis@arm.com, 
    michal.orzel@amd.com, Volodymyr_Babchuk@epam.com
Subject: Re: [XEN][PATCH v5 4/8] xen/arm64: use range TLBI for IPA flush with
 FEAT_TLBIRANGE
In-Reply-To: <b79baebc670c76175341fde6d9e9582529c874c4.1795336377.git.haseebashraf091@gmail.com>
Message-ID: <76185e92-b5ac-106a-e59b-070e3556725e@kernel.org>
References: <cover.1795336377.git.haseebashraf091@gmail.com> <b79baebc670c76175341fde6d9e9582529c874c4.1795336377.git.haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1796947258-F72B32A1-93D26EBA/0/0
X-purgate-type: clean
X-purgate-size: 9865
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> Invalidating a range of IPAs with TLBI IPAS2E1IS takes one broadcast
> instruction per page. With FEAT_TLBIRANGE, TLBI RIPAS2E1IS invalidates
> a range with at most four range operations when it fits the range limit
> of the instruction. Larger ranges fall back to a full VMID invalidation.
> When Xen runs on top of another hypervisor, each instruction also traps
> to it.
> 
> A range of one page costs one instruction either way. The gain is for
> multi-page ranges: the whole old block of a split superpage, a removal
> of several pages, and the batched removal added by patches 6 and 7.
> Without the feature, a block of 512 pages or more is flushed with the
> whole VMID, as before.
> 
> Detect the feature as a CPU capability, from ID_AA64ISAR0_EL1.TLB.
> When it is present, flush_guest_tlb_range_ipa() covers the range with
> one operation per scale, the largest first. Only a range that does not
> fit the largest operation is flushed with VMALLS12E1IS, which is the
> limit Linux uses (MAX_TLBI_RANGE_PAGES). Without the feature the
> per-page loop and its TLBI_MAX_PAGE_OPS bound are unchanged.
> 
> A range operation covers an even number of pages. Extend an odd range
> by one page to the next even boundary instead of ending with a single
> page TLBI IPAS2E1IS, which saves one instruction per range. A page
> more is always safe to invalidate, and extending to the neighbor
> that makes the range 2 page aligned never leaves the IPA space.
> 
> The operation is encoded with SYS so that no assembler support for
> FEAT_TLBIRANGE is required. Stage-2 of Xen does not use FEAT_LPA2, so
> BADDR holds IPA[48:12].
> 
> Linux references:
> - arm64: tlb: Use the TLBI RANGE feature in arm64, for the range
>   encoding and the scale decomposition:
>   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=d1d3aa98b1d4826a19adfefb69b96142a0cac633
> - KVM: arm64: Implement __kvm_tlb_flush_vmid_range(), for the stage-2
>   IPA range invalidation:
>   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=6354d15052ec88273c24beae4c99e31c3d3889b6
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>


Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

with a couple of minor changes:
- say in the TLBI_MAX_PAGE_OPS comment it is the limit without
  FEAT_TLBIRANGE. With it, the range is no longer invalidated with the
  whole VMID
- do not mention the batched removal, which is not part of this series


> ---
>  xen/arch/arm/cpufeature.c                 |  14 +++
>  xen/arch/arm/include/asm/arm64/flushtlb.h | 113 ++++++++++++++++++++--
>  xen/arch/arm/include/asm/cpufeature.h     |   3 +-
>  3 files changed, 121 insertions(+), 9 deletions(-)
> 
> diff --git a/xen/arch/arm/cpufeature.c b/xen/arch/arm/cpufeature.c
> index e4e0dd0922..05c4393324 100644
> --- a/xen/arch/arm/cpufeature.c
> +++ b/xen/arch/arm/cpufeature.c
> @@ -39,6 +39,15 @@ static bool has_sb_instruction(const struct arm_cpu_capabilities *entry)
>  {
>      return system_cpuinfo.isa64.sb;
>  }
> +
> +static bool has_tlbi_range(const struct arm_cpu_capabilities *entry)
> +{
> +    /*
> +     * ID_AA64ISAR0_EL1.TLB: 0b0001 is FEAT_TLBIOS, 0b0010 adds
> +     * FEAT_TLBIRANGE.
> +     */
> +    return system_cpuinfo.isa64.tlb >= 2;
> +}
>  #endif
>  
>  static const struct arm_cpu_capabilities arm_features[] = {
> @@ -62,6 +71,11 @@ static const struct arm_cpu_capabilities arm_features[] = {
>          .capability = ARM_HAS_SB,
>          .matches = has_sb_instruction,
>      },
> +    {
> +        .desc = "Range-based TLB invalidation (FEAT_TLBIRANGE)",
> +        .capability = ARM64_HAS_TLBI_RANGE,
> +        .matches = has_tlbi_range,
> +    },
>  #endif
>      {},
>  };
> diff --git a/xen/arch/arm/include/asm/arm64/flushtlb.h b/xen/arch/arm/include/asm/arm64/flushtlb.h
> index ff2ce2bae2..7dc8ae608a 100644
> --- a/xen/arch/arm/include/asm/arm64/flushtlb.h
> +++ b/xen/arch/arm/include/asm/arm64/flushtlb.h
> @@ -133,6 +133,70 @@ static inline void tlbi_complete_broadcast(void)
>      isb();
>  }
>  
> +/*
> + * Range-based TLB invalidation (FEAT_TLBIRANGE), see Arm ARM
> + * (DDI 0487 M.d), C5.5.22 (TLBI RIPAS2E1IS).
> + *
> + * The operand of TLBI RIPAS2E1IS is:
> + *   [47:46] TG     translation granule, 0b01 for 4KB
> + *   [45:44] SCALE
> + *   [43:39] NUM
> + *   [38:37] TTL    0b00, no level hint
> + *   [36:0]  BADDR  IPA[48:12], Xen does not use FEAT_LPA2 for stage-2
> + * and the instruction invalidates (NUM + 1) * 2^(5 * SCALE + 1) pages.
> + *
> + * These are the same definitions as in Linux, see
> + * arch/arm64/include/asm/tlbflush.h.
> + */
> +#define TLBI_RANGE_MAX_SCALE    3
> +#define TLBI_RANGE_PAGES(num, scale) \
> +    ((((unsigned long)(num)) + 1) << (5 * (scale) + 1))
> +#define TLBI_RANGE_MAX_PAGES    TLBI_RANGE_PAGES(31, TLBI_RANGE_MAX_SCALE)
> +/* Gives -1 to 31 for a range of up to TLBI_RANGE_MAX_PAGES pages. */
> +#define TLBI_RANGE_NUM(pages, scale) \
> +    ((long)((pages) >> (5 * (scale) + 1)) - 1)
> +
> +/*
> + * TLBI RIPAS2E1IS: invalidate a range of IPAs of the current VMID, in the
> + * inner-shareable domain. It is encoded as SYS #4, C8, C0, #2 so that no
> + * assembler support for FEAT_TLBIRANGE is required.
> + */
> +static inline void tlbi_ripas2e1is(uint64_t op)
> +{
> +    asm_inline volatile(
> +        "sys #4, c8, c0, #2, %0"
> +        : : "r" (op) : "memory");
> +}
> +
> +/*
> + * Invalidate an even number @pages, of at most TLBI_RANGE_MAX_PAGES, of
> + * stage-2 pages starting at @ipa, using at most one range operation per
> + * scale. The caller issues the barriers.
> + */
> +static inline void tlbi_range_ipas2e1is(paddr_t ipa, unsigned long pages)
> +{
> +    int scale = TLBI_RANGE_MAX_SCALE;
> +
> +    while ( pages > 1 && scale >= 0 )
> +    {
> +        long num = TLBI_RANGE_NUM(pages, scale);
> +
> +        if ( num >= 0 )
> +        {
> +            uint64_t op = ((ipa >> PAGE_SHIFT) & 0x1fffffffffULL) |
> +                          ((uint64_t)num << 39) |
> +                          ((uint64_t)scale << 44) |
> +                          (1ULL << 46);
> +
> +            tlbi_ripas2e1is(op);
> +
> +            ipa += (paddr_t)TLBI_RANGE_PAGES(num, scale) << PAGE_SHIFT;
> +            pages -= TLBI_RANGE_PAGES(num, scale);
> +        }
> +        scale--;
> +    }
> +}
> +
>  /*
>   * TLBI IPAS2E1IS: invalidate the stage-2 and combined entries of one IPA of
>   * the current VMID, in the inner-shareable domain. The caller issues the
> @@ -155,16 +219,42 @@ static inline void tlbi_vmalle1is(void)
>   * Flush a range of IPA's mappings from the TLB of all processors in the
>   * inner-shareable domain.
>   *
> - * A range of TLBI_MAX_PAGE_OPS pages or more is flushed with the whole
> - * VMID. Each page of the range costs a broadcast TLBI, and the limit bounds
> - * their number like MAX_DVM_OPS does in Linux. It is not a tuned value.
> + * With FEAT_TLBIRANGE, ranges larger than TLBI_RANGE_MAX_PAGES are flushed
> + * with the whole VMID. Without it, a range of TLBI_MAX_PAGE_OPS pages or
> + * more uses the whole VMID; each smaller range costs one broadcast TLBI per
> + * page. These limits bound instruction count; neither is a tuned crossover.
>   */
>  static inline void flush_guest_tlb_range_ipa(paddr_t ipa, unsigned long size)
>  {
>      unsigned long pages = size >> PAGE_SHIFT;
> -    paddr_t end = ipa + size;
> +    bool range = cpus_have_const_cap(ARM64_HAS_TLBI_RANGE);
> +
> +    if ( !pages )
> +        return;
>  
> -    if ( pages >= TLBI_MAX_PAGE_OPS )
> +    if ( range )
> +    {
> +        /*
> +         * A range operation covers an even number of pages. Extend an odd
> +         * range by one page, on the side that makes it 2 pages aligned: the
> +         * neighbor is always inside the IPA space, and a page more is safe
> +         * to invalidate.
> +         */
> +        if ( (pages & 1UL) != 0UL )
> +        {
> +            if ( (ipa & PAGE_SIZE) != 0UL )
> +                ipa -= PAGE_SIZE;
> +            pages++;
> +        }
> +
> +        /* Same limit as Linux, one range operation per scale at most. */
> +        if ( pages > TLBI_RANGE_MAX_PAGES )
> +        {
> +            flush_guest_tlb();
> +            return;
> +        }
> +    }
> +    else if ( pages >= TLBI_MAX_PAGE_OPS )
>      {
>          flush_guest_tlb();
>          return;
> @@ -175,10 +265,17 @@ static inline void flush_guest_tlb_range_ipa(paddr_t ipa, unsigned long size)
>       * stage 2 translations).
>       */
>      dsb(ishst); /* Ensure prior page-table updates have completed */
> -    for ( ; ipa < end; ipa += PAGE_SIZE )
> +    if ( range )
> +        tlbi_range_ipas2e1is(ipa, pages);
> +    else
>      {
> -        /* Flush stage-2 TLBs for IPA address */
> -        tlbi_ipas2e1is(ipa);
> +        paddr_t end = ipa + size;
> +
> +        for ( ; ipa < end; ipa += PAGE_SIZE )
> +        {
> +            /* Flush stage-2 TLBs for IPA address */
> +            tlbi_ipas2e1is(ipa);
> +        }
>      }
>  
>      /*
> diff --git a/xen/arch/arm/include/asm/cpufeature.h b/xen/arch/arm/include/asm/cpufeature.h
> index 38e01aa94d..a4f7bcbe3e 100644
> --- a/xen/arch/arm/include/asm/cpufeature.h
> +++ b/xen/arch/arm/include/asm/cpufeature.h
> @@ -78,8 +78,9 @@
>  #define ARM64_WORKAROUND_1508412 17
>  #define ARM_HAS_NTLBPA 18
>  #define ARM32_HAS_TLB_IPA 19
> +#define ARM64_HAS_TLBI_RANGE 20
>  
> -#define ARM_NCAPS           20
> +#define ARM_NCAPS           21
>  
>  #ifndef __ASSEMBLER__
>  
> 

