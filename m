Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D914606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXnWyDZ9
Received: from list by lists.xenproject.org with outflank-mailman.1545482.1720461 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7B4-0003oa-Ld; Tue, 22 Dec 2026 21:13:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545482.1720461; Tue, 22 Dec 2026 21:13:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7B4-0003oT-J0; Tue, 22 Dec 2026 21:13:46 +0000
Received: by outflank-mailman (input) for mailman id 1545482;
 Tue, 22 Dec 2026 21:13:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg7B2-0003oN-Uf
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 21:13:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg7B1-008T1Y-I3
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:13:43 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2ae798-2eae-0a2a0a5409dd-0a2a4506e886-42
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:13:43 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2ae806-195a-0a2a45060019-ac6904fed056-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:13:43 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ADD5A6020D;
 Tue, 22 Dec 2026 21:13:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0D01F000D9;
 Tue, 22 Dec 2026 21:13:40 +0000 (UTC)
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
	s=k20260515; t=1797974021;
	bh=hsdSyi2GWF4OYSa5J+fg7tx1dHSK3hGpWuURowaV1ls=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NXnWyDZ96d2iei011uaO58AxM018WOU5L9569eVX+WFt1UFaS5B0YeR8quA3+O1j/
	 QZ+fzgheNQETlASegqL5nM220U5NwKv73mfVDpgfQ2EDLMOvJY/jQ4Sc0fOas9ggyz
	 CSmoG2nqsspaeJEGkdpGFPPygzPL0ZdmFKaapOTT4L7CmykZKI2VBypRBIixSojM3t
	 WXxyJxDHLcLpkNtZGlrceVDYmdxa2dB4BxICtuDzv/tfJ3IArokRsqjLjmIIpYurIp
	 M33msX0x8Ct+1JOwEOzTlPJhDv1lU5odxBAJDWuavrVyq1afS+r+3jY0nRU1qHLLNP
	 NkYNtvTPtsWlg==
Date: Tue, 22 Dec 2026 13:13:39 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 1/3] xen/arm: gic: set desc->handler before connecting
 hw IRQ to vGIC
In-Reply-To: <20261221124603.131497-2-mykola_kvach@epam.com>
Message-ID: <3a519b6d-3557-79e9-a80c-54d4fe193b52@kernel.org>
References: <20261221124603.131497-1-mykola_kvach@epam.com> <20261221124603.131497-2-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797974023-FDA0C77B-2B818E2D/0/0
X-purgate-type: clean
X-purgate-size: 2561
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Mykola Kvach wrote:
> The scheduler can migrate a vCPU while a physical IRQ is being assigned
> to a running domain. In the classic vGIC, SPIs target vCPU 0 by default.
> Moving that vCPU can therefore make arch_move_irqs() update the affinity
> of a newly mapped SPI even before the guest enables it.
> 
> gic_route_irq_to_guest() installs the guest IRQ handler after
> vgic_connect_hw_irq() releases rank->lock in the classic vGIC or
> irq->irq_lock in new-vgic. Taking desc->lock around irq_set_affinity()
> currently serializes the call with the bind. Dropping desc->lock to
> avoid a lock inversion would let a caller see the new mapping while
> desc->handler still points to no_irq_type, whose set_affinity is NULL.
> 
> Install the guest IRQ handler before calling vgic_connect_hw_irq() and
> restore the previous handler if the bind fails.
> 
> Keep setting _IRQ_GUEST only after a successful bind. The GIC affinity
> callbacks do not inspect this bit, and do_IRQ() takes desc->lock before
> testing it.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  xen/arch/arm/gic.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/gic.c b/xen/arch/arm/gic.c
> index 3fb0a56d94..3b167d0b58 100644
> --- a/xen/arch/arm/gic.c
> +++ b/xen/arch/arm/gic.c
> @@ -151,6 +151,7 @@ void gic_route_irq_to_xen(struct irq_desc *desc, unsigned int priority)
>  int gic_route_irq_to_guest(struct domain *d, unsigned int virq,
>                             struct irq_desc *desc, unsigned int priority)
>  {
> +    hw_irq_controller *old_handler = desc->handler;
>      int ret;
>  
>      ASSERT(spin_is_locked(&desc->lock));
> @@ -158,11 +159,20 @@ int gic_route_irq_to_guest(struct domain *d, unsigned int virq,
>      ASSERT(vgic_is_spi(d, virq));
>      ASSERT(!is_lpi(virq));
>  
> +    /*
> +     * Set desc->handler before connecting the IRQ to vGIC so concurrent
> +     * vGIC paths (e.g. irq_set_affinity() under vGIC locks) never see
> +     * no_irq_type.
> +     */
> +    desc->handler = gic_hw_ops->gic_guest_irq_type;
> +
>      ret = vgic_connect_hw_irq(d, NULL, virq, desc, true);
>      if ( ret )
> +    {
> +        desc->handler = old_handler;
>          return ret;
> +    }
>  
> -    desc->handler = gic_hw_ops->gic_guest_irq_type;
>      set_bit(_IRQ_GUEST, &desc->status);
>  
>      if ( !irq_type_set_by_domain(d) )
> -- 
> 2.53.0
> 

