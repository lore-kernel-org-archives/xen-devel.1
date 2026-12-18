Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B8C606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 02:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaD0BPO5
Received: from list by lists.xenproject.org with outflank-mailman.1539012.1717707 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeNWq-0006rn-Vg; Fri, 18 Dec 2026 02:17:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539012.1717707; Fri, 18 Dec 2026 02:17:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeNWq-0006rg-Sc; Fri, 18 Dec 2026 02:17:04 +0000
Received: by outflank-mailman (input) for mailman id 1539012;
 Fri, 18 Dec 2026 02:17:04 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeNWq-0006ra-1O
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 02:17:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeNWo-006xjf-RV
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 03:17:02 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b249764-e002-0a2a0a5209dd-0a2a4504b118-38
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 03:17:02 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b24979d-b57f-0a2a45040019-aceafc1fe802-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 03:17:02 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5502A4559C;
 Fri, 18 Dec 2026 02:17:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4AD1F000DD;
 Fri, 18 Dec 2026 02:16:59 +0000 (UTC)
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
	s=k20260515; t=1797560220;
	bh=qlO2gJO+yYgO6vYvCmaNrA3NlEmQRICITzJTYOB+eVQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=gaD0BPO5CJ4psjpezC4oHPCjyoyc1VOtd6QYVh46Vc23H7ijxI/jT36dqHCDBJJdJ
	 DPzNVwB6ufN5ucJPY6mI35GRSTjBqaVL383LYp+F1zNFp1jhl+CD/Fg319kVm1iKeJ
	 xPPVgWRUUMC2uts1TGSUOhrZ46LpN1UmwWxgTzFwKLRRu8fA/X4rwufim00rg+T5uY
	 CW+Lzxjng27InGEXj7tzHdqUTZIMFIncjH1OAOpOGRO/NQ/T/PxI5fDkA7EooN31w4
	 SlAUN40+vofqejg1xxA63JxXyY8yLlEm/m2NlAqf0SHc3x1/f9inVJc6scgyKN3o4a
	 dmAGsEvC1KmSQ==
Date: Thu, 17 Dec 2026 18:16:58 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 1/2] xen/arm: new vgic: avoid updating the vtimer line
 on every trap
In-Reply-To: <20261216235054.99881-2-gabi.qs.mail@gmail.com>
Message-ID: <a5084cf9-c879-fc0f-7f07-059b4047c115@kernel.org>
References: <20261216235054.99881-1-gabi.qs.mail@gmail.com> <20261216235054.99881-2-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-517200656-1797560220=:4015846"
X-purgate-ID: tlsNG-ebf023/1797560222-536C2B50-F367EFEA/0/0
X-purgate-type: clean
X-purgate-size: 7234
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-517200656-1797560220=:4015846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Thu, 17 Dec 2026, Gabriel Quintáns Souto wrote:
> vtimer_update_irqs() is called on every trap to update the line level
> of the vtimer IRQ. This forces the IRQ lookup, its irq_lock and the
> injection check on every trap, even if the trap is unrelated to the
> vtimer, adding overhead.
> 
> The line level is only needed when deciding if the IRQ is queued.
> vgic_prune_ap_list() already does that on every trap (unless the
> ap_list is empty, in which case there is nothing to update). A disabled
> IRQ is never on the ap_list, so vgic_mmio_write_senable() also needs to
> refresh it before queueing.

Removing the per-trap update leaves the vtimer line_level stale while
the IRQ is not on the ap_list, and Xen's own IMASK is no longer
worked around. At least these are possible:

- vtimer IRQ queued, guest disables GICD_CTLR and traps: prune
  drops the IRQ with line_level still high
- vtimer fires while GICD_CTLR is disabled: the IRQ is never queued, 
  so line_level stays high.
- guest re-arms the timer by writing CNTV_CVAL only: Xen's IMASK stays
  set, so no physi interrupt fires and nothing samples the timer anymore

Also, GICD_ISPENDR/ICPENDR reads can report a stale pending bit for
the vtimer.

It could be fixed with some changes but it would be pretty complex, I
don't think it is worth it


> Add vgic_update_vtimer_line(), call it from both places and drop the
> vtimer update from vtimer_update_irqs().
> 
> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
> ---
>  xen/arch/arm/vgic/vgic-mmio.c |  9 ++++++++
>  xen/arch/arm/vgic/vgic.c      | 40 +++++++++++++++++++++++++++++++++++
>  xen/arch/arm/vgic/vgic.h      |  1 +
>  xen/arch/arm/vtimer.c         | 14 ------------
>  4 files changed, 50 insertions(+), 14 deletions(-)
> 
> diff --git a/xen/arch/arm/vgic/vgic-mmio.c b/xen/arch/arm/vgic/vgic-mmio.c
> index 145f95da91..5efb6f21c9 100644
> --- a/xen/arch/arm/vgic/vgic-mmio.c
> +++ b/xen/arch/arm/vgic/vgic-mmio.c
> @@ -88,6 +88,15 @@ void vgic_mmio_write_senable(struct vcpu *vcpu,
>          }
>  
>          irq->enabled = true;
> +
> +       /*
> +        * A disabled IRQ is not on the ap_list, so its virtual line_level
> +        * is not refreshed while it is disabled. Refresh it before
> +        * queueing so it does not carry on with an inconsistent state.
> +        */
> +        if ( vcpu->arch.virt_timer.irq == irq->intid )
> +            vgic_update_vtimer_line(irq);
> +
>          if ( irq->hw )
>          {
>              /*
> diff --git a/xen/arch/arm/vgic/vgic.c b/xen/arch/arm/vgic/vgic.c
> index 663fa16995..ccc2bce72b 100644
> --- a/xen/arch/arm/vgic/vgic.c
> +++ b/xen/arch/arm/vgic/vgic.c
> @@ -409,6 +409,38 @@ void vgic_inject_irq(struct domain *d, struct vcpu *vcpu, unsigned int intid,
>      return;
>  }
>  
> +/**
> + * vgic_update_vtimer_line() - Refresh the vtimer virtual line level
> + * @irq:     The virtual IRQ, with irq->irq_lock held.
> + *
> + * This is for callers that already hold irq->irq_lock and decide
> + * themselves whether the IRQ is queued or removed afterwards.
> + * vgic_inject_irq() would take irq_lock again and queue the IRQ, so
> + * this only refreshes the virtual line_level from the timer state.
> + */
> +void vgic_update_vtimer_line(struct vgic_irq *irq)
> +{
> +    /*
> +     * For the virtual timer we read the current state from the hardware.
> +     * Technically we should keep the CNTx_CTL_MASK bit here, to catch if
> +     * the timer interrupt is masked. However Xen *always* masks the timer
> +     * upon entering the hypervisor, leaving it up to the guest to un-mask it.
> +     * So we would always read a "low" level, despite the condition being
> +     * actually "high". Ignoring the mask bit solves this (for now).
> +     *
> +     * TODO: The proper fix for this is to make vtimer vIRQ hardware mapped,
> +     * but this requires reworking the arch timer to implement this.
> +     */
> +    bool level = (READ_SYSREG(CNTV_CTL_EL0) &
> +             (CNTx_CTL_ENABLE | CNTx_CTL_PENDING)) ==
> +            (CNTx_CTL_ENABLE | CNTx_CTL_PENDING);
> +
> +    ASSERT(spin_is_locked(&irq->irq_lock));

vgic_update_vtimer_line() reads the hardware, so please add
ASSERT(irq->target_vcpu == current).



> +    if ( vgic_validate_injection(irq, level) )
> +        irq->line_level = level;
> +}
> +
>  /**
>   * vgic_prune_ap_list() - Remove non-relevant interrupts from the ap_list
>   *
> @@ -437,6 +469,14 @@ retry:
>  
>          BUG_ON(vcpu != irq->vcpu);
>  
> +        /*
> +         * line_level does not follow the timer condition by itself.
> +         * Refresh it from the timer state before the oracle decides
> +         * whether the IRQ stays queued.
> +         */
> +        if ( vcpu->arch.virt_timer.irq == irq->intid )
> +            vgic_update_vtimer_line(irq);
> +
>          target_vcpu = vgic_target_oracle(irq);
>  
>          if ( !target_vcpu )
> diff --git a/xen/arch/arm/vgic/vgic.h b/xen/arch/arm/vgic/vgic.h
> index 534b24bcd3..9a27f62f8b 100644
> --- a/xen/arch/arm/vgic/vgic.h
> +++ b/xen/arch/arm/vgic/vgic.h
> @@ -50,6 +50,7 @@ struct vgic_irq *vgic_get_irq(struct domain *d, struct vcpu *vcpu,
>  void vgic_put_irq(struct domain *d, struct vgic_irq *irq);
>  void vgic_queue_irq_unlock(struct domain *d, struct vgic_irq *irq,
>                             unsigned long flags);
> +void vgic_update_vtimer_line(struct vgic_irq *irq);
>  void vgic_kick_vcpus(struct domain *d);
>  
>  static inline void vgic_get_irq_kref(struct vgic_irq *irq)
> diff --git a/xen/arch/arm/vtimer.c b/xen/arch/arm/vtimer.c
> index 18f5676158..e8ebe86a4f 100644
> --- a/xen/arch/arm/vtimer.c
> +++ b/xen/arch/arm/vtimer.c
> @@ -383,20 +383,6 @@ static void vtimer_update_irq(struct vcpu *v, struct vtimer *vtimer,
>   */
>  void vtimer_update_irqs(struct vcpu *v)
>  {
> -    /*
> -     * For the virtual timer we read the current state from the hardware.
> -     * Technically we should keep the CNTx_CTL_MASK bit here, to catch if
> -     * the timer interrupt is masked. However Xen *always* masks the timer
> -     * upon entering the hypervisor, leaving it up to the guest to un-mask it.
> -     * So we would always read a "low" level, despite the condition being
> -     * actually "high".  Ignoring the mask bit solves this (for now).
> -     *
> -     * TODO: The proper fix for this is to make vtimer vIRQ hardware mapped,
> -     * but this requires reworking the arch timer to implement this.
> -     */
> -    vtimer_update_irq(v, &v->arch.virt_timer,
> -                      READ_SYSREG(CNTV_CTL_EL0) & ~CNTx_CTL_MASK);
> -
>      /* For the physical timer we rely on our emulated state. */
>      vtimer_update_irq(v, &v->arch.phys_timer, v->arch.phys_timer.ctl);
>  }
> -- 
> 2.56.1
> 
--8323329-517200656-1797560220=:4015846--

