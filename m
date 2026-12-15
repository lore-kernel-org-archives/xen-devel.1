Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C78A606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jI10RJ5U
Received: from list by lists.xenproject.org with outflank-mailman.1533373.1715261 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbVo-00088U-5J; Tue, 15 Dec 2026 23:00:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533373.1715261; Tue, 15 Dec 2026 23:00:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbVo-00088M-29; Tue, 15 Dec 2026 23:00:48 +0000
Received: by outflank-mailman (input) for mailman id 1533373;
 Tue, 15 Dec 2026 23:00:47 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdbVn-00088E-71
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:00:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdbVm-00GhIt-8s
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:00:46 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21c68a-e002-0a2a0a5209dd-0a2a450b8f2e-34
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:00:46 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21c69c-b7e8-0a2a450b0019-aceafc1faeec-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:00:45 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A0E5943474;
 Tue, 15 Dec 2026 23:00:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF941F01565;
 Tue, 15 Dec 2026 23:00:41 +0000 (UTC)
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
	s=k20260515; t=1797375643;
	bh=ME6qNfpD6taK0P1w88jfPqFmPIGlTIIsGOVzdGCyrf0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=jI10RJ5U5GLaS7EG7Uo7DsxqvqVUlQg9dQTbFxQ0JqV0HGLizcR99LXqOdAFZFVJn
	 aRSngmqAWs+vX+dIu6jNIz/Nt2JGCJw1ihhOyipPkApHCKrhbcEkr5ESgaeEyEBtpI
	 M87JMs+0rMjLBPSwqEB2jAcd3TyNDxXQ8l3gfWhBHq78iwRy0LfU1HemYzQp14YNlH
	 lcuMx5J1sFcd7E4cIw8WLOsdHxV2FErA3MXlx4DPeDT6bZVjd7xV1v9avENLkLl6qP
	 jEhRLbMPr+T6OF237s8y2C5t4eo3vSpAW6N5Jwuw6FfXb575LTdgygup+vxWC6Wfhi
	 UW/iG4ykmo/cw==
Date: Tue, 15 Dec 2026 15:00:40 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
cc: xen-devel@lists.xenproject.org, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v2] xen/riscv: check IMSIC DT properties against the
 binding limits
In-Reply-To: <1797355774.8631fc262581453bbf619ec5b2062170.1a27ac0a064000ea6e@vates.tech>
Message-ID: <52cbcd58-2038-36c9-ca52-07c87b6db961@kernel.org>
References: <1797355774.8631fc262581453bbf619ec5b2062170.1a27ac0a064000ea6e@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797375646-19CC79EA-07B3EE84/0/0
X-purgate-type: clean
X-purgate-size: 9499
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Baptiste Le Duc wrote:
> imsic_parse_node() checks the index-bit and shift properties against a
> budget of BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT bits rather than against
> the limits of the riscv,imsics binding. This lets invalid values through
> and leads to undefined or wrapping shifts:
> 
> 1. riscv,guest-index-bits up to 52 is accepted, so IMSIC_HART_SIZE()
>    computes 1U << guest_index_bits, which is UB for 32 or more.
> 2. guest + hart index bits of 52 are accepted, so with the addition of
>    IMSIC_MMIO_PAGE_SHIFT, the group size becomes BIT(64, UL), which is UB.
> 3. group-index-bits + group-index-shift - 1 is computed in 32 bits, so a
>    group-index-shift close to UINT32_MAX wraps and passes the check.
> 4. group-index-shift is only checked against the minimum of 24. The AIA
>    spec also recommends that the group shift E be >= k + D, i.e. hart index
>    bits + guest index bits + 12, so that the group field does not overlap
>    the hart field. OpenSBI's imsic_data_check() already enforces this, even
>    without groups, but its IMSIC driver only probes M-level nodes and its
>    APLIC parsing ignores the failure on the S-level node, so that node
>    reaches Xen unchanged.
> 
> Issues 1-3 rely on device tree nodes that do not conform to the
> riscv,imsics binding, while issue 4 can also occur in a conforming one, if
> the firmware does not reject it, which is the case with OpenSBI.
> 
> Therefore, check each property against the binding limits, which are also
> the largest values encodable in the LHXS, LHXW, HHXW and HHXS fields of the
> APLIC {m,s}msiaddrcfgh registers. With these limits, the group size is at
> most BIT(34, UL) and group-index-bits + group-index-shift at most 62, so
> issues 1-3 can no longer happen. Also reject a group shift that overlaps
> the hart field when groups are in use (4), with its own error message.
> 
> While at it, compute the group size once before the MMIO regset loop
> instead of on every iteration.
> 
> Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
> Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>


Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

I added on commit the BUILD_BUG_ON suggested on v1


> ---
> Changes in v2:
> - Check each property against the riscv,imsics binding limits instead of
>   a BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT budget.
> - Keep the 32-bit constant in IMSIC_HART_SIZE(), as guest-index-bits is
>   now at most 7.
> - Split the group-index-shift check into a range check and an overlap
>   check, each with its own error message.
> - Print the allowed limits in the error messages.
> - Drop the ASSERT() on the group size in imsic_init(), now implied by the
>   limits.
> - Reword the commit message accordingly.
> - Retitle, was "xen/riscv: reject IMSIC DT nodes with out-of-range index
>   bits and shift".
> ---
>  xen/arch/riscv/imsic.c | 73 +++++++++++++++++++++++++++++++++-----------------
>  1 file changed, 48 insertions(+), 25 deletions(-)
> 
> diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
> index 13fd438bac..1f5c268c27 100644
> --- a/xen/arch/riscv/imsic.c
> +++ b/xen/arch/riscv/imsic.c
> @@ -27,6 +27,16 @@
>  
>  #include <asm/imsic.h>
>  
> +/*
> + * Limits of the riscv,imsics DT properties, bounded by the width of the
> + * matching field of the APLIC {s,m}msiaddrcfgh register as defined in AIA spec.
> + */
> +#define IMSIC_MAX_GUEST_INDEX_BITS  7
> +#define IMSIC_MAX_GROUP_INDEX_BITS  7
> +#define IMSIC_MAX_GROUP_INDEX_SHIFT 55
> +#define IMSIC_MIN_GROUP_INDEX_SHIFT (IMSIC_MMIO_PAGE_SHIFT * 2)
> +#define IMSIC_MAX_HART_INDEX_BITS   15
> +
>  #define IMSIC_HART_SIZE(guest_bits) (BIT(guest_bits, U) * IMSIC_MMIO_PAGE_SZ)
>  
>  struct imsic_mmios {
> @@ -241,14 +251,15 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>  
>      xvfree(irq_range);
>  
> +    /* Find number of guest index bits */
>      if ( !dt_property_read_u32(node, "riscv,guest-index-bits",
>                                 &imsic_cfg.guest_index_bits) )
>          imsic_cfg.guest_index_bits = 0;
> -    tmp = BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT;
> -    if ( tmp < imsic_cfg.guest_index_bits )
> +
> +    if ( imsic_cfg.guest_index_bits > IMSIC_MAX_GUEST_INDEX_BITS )
>      {
> -        printk(XENLOG_ERR "%s: guest index bits too big\n",
> -               dt_node_name(node));
> +        printk(XENLOG_ERR "%s: guest index bits too big; max %d\n",
> +               dt_node_name(node), IMSIC_MAX_GUEST_INDEX_BITS);
>          return -ENOENT;
>      }
>  
> @@ -257,11 +268,11 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>                                 &imsic_cfg.hart_index_bits) )
>          /* Assume default value */
>          imsic_cfg.hart_index_bits = fls(*nr_parent_irqs - 1);
> -    tmp -= imsic_cfg.guest_index_bits;
> -    if ( tmp < imsic_cfg.hart_index_bits )
> +
> +    if ( imsic_cfg.hart_index_bits > IMSIC_MAX_HART_INDEX_BITS )
>      {
> -        printk(XENLOG_ERR "%s: HART index bits too big\n",
> -               dt_node_name(node));
> +        printk(XENLOG_ERR "%s: HART index bits too big; max %d\n",
> +               dt_node_name(node), IMSIC_MAX_HART_INDEX_BITS);
>          return -ENOENT;
>      }
>  
> @@ -269,29 +280,40 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>      if ( !dt_property_read_u32(node, "riscv,group-index-bits",
>                                 &imsic_cfg.group_index_bits) )
>          imsic_cfg.group_index_bits = 0;
> -    tmp -= imsic_cfg.hart_index_bits;
> -    if ( tmp < imsic_cfg.group_index_bits )
> +
> +    if ( imsic_cfg.group_index_bits > IMSIC_MAX_GROUP_INDEX_BITS )
>      {
> -        printk(XENLOG_ERR "%s: group index bits too big\n",
> -               dt_node_name(node));
> +        printk(XENLOG_ERR "%s: group index bits too big; max %d\n",
> +               dt_node_name(node), IMSIC_MAX_GROUP_INDEX_BITS);
>          return -ENOENT;
>      }
>  
>      /* Find first bit position of group index */
> -    tmp = IMSIC_MMIO_PAGE_SHIFT * 2;
>      if ( !dt_property_read_u32(node, "riscv,group-index-shift",
>                                 &imsic_cfg.group_index_shift) )
> -        imsic_cfg.group_index_shift = tmp;
> -    if ( imsic_cfg.group_index_shift < tmp )
> +        imsic_cfg.group_index_shift = IMSIC_MIN_GROUP_INDEX_SHIFT;
> +
> +    /* APLIC encodes the group shift as HHXS = E - 24, hence the minimum. */
> +    if ( imsic_cfg.group_index_shift < IMSIC_MIN_GROUP_INDEX_SHIFT ||
> +         imsic_cfg.group_index_shift > IMSIC_MAX_GROUP_INDEX_SHIFT )
>      {
> -        printk(XENLOG_ERR "%s: group index shift too small\n",
> -               dt_node_name(node));
> +        printk(XENLOG_ERR
> +               "%s: group index shift out of range; should be in [%d, %d]\n",
> +               dt_node_name(node), IMSIC_MIN_GROUP_INDEX_SHIFT,
> +               IMSIC_MAX_GROUP_INDEX_SHIFT);
>          return -ENOENT;
>      }
> -    tmp = imsic_cfg.group_index_bits + imsic_cfg.group_index_shift - 1;
> -    if ( tmp >= BITS_PER_LONG )
> +
> +    /*
> +     * With groups, the group index has to sit above the HART index: E >= k + D
> +     * in the terms of the AIA spec.
> +     */
> +    if ( imsic_cfg.group_index_bits &&
> +         imsic_cfg.group_index_shift < imsic_cfg.guest_index_bits +
> +                                       imsic_cfg.hart_index_bits +
> +                                       IMSIC_MMIO_PAGE_SHIFT )
>      {
> -        printk(XENLOG_ERR "%s: group index shift too big\n",
> +        printk(XENLOG_ERR "%s: group index shift overlaps HART index\n",
>                 dt_node_name(node));
>          return -ENOENT;
>      }
> @@ -381,7 +403,7 @@ void cf_check vcpu_imsic_deinit(struct vcpu *v)
>  int __init imsic_init(const struct dt_device_node *node)
>  {
>      int rc;
> -    unsigned long reloff, hartid, nr_slots = 0;
> +    unsigned long reloff, hartid, group_size, nr_slots = 0;
>      unsigned int nr_parent_irqs, index, nr_handlers = 0;
>      paddr_t base_addr;
>      unsigned int nr_mmios;
> @@ -412,13 +434,14 @@ int __init imsic_init(const struct dt_device_node *node)
>          goto imsic_init_err;
>      }
>  
> +    /* Address space of one group: BIT(hart_index_bits) hart slots. */
> +    group_size = BIT(imsic_cfg.guest_index_bits +
> +                     imsic_cfg.hart_index_bits +
> +                     IMSIC_MMIO_PAGE_SHIFT, UL);
> +
>      /* Check MMIO register sets */
>      for ( unsigned int i = 0; i < nr_mmios; i++ )
>      {
> -        /* Address space of one group: BIT(hart_index_bits) hart slots. */
> -        unsigned long group_size = BIT(imsic_cfg.guest_index_bits +
> -                                       imsic_cfg.hart_index_bits +
> -                                       IMSIC_MMIO_PAGE_SHIFT, UL);
>          unsigned long offset;
>  
>          rc = dt_device_get_address(node, i, &mmios[i].base_addr,
> 
> ---
> base-commit: d1c9dda4eb59f41c5a3fed4c26a6bcd9a43ecd0c
> change-id: 20261204-fix-out-of-bound-imsic-dt-prop-3560a20556b1
> 
> Best regards,
> --  
> Baptiste Le Duc <baptiste.le-duc@vates.tech>
> 

