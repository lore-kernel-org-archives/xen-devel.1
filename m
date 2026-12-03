Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E85606A69F
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0YiyoN1
Received: from list by lists.xenproject.org with outflank-mailman.1511225.1703658 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuIT-0004EA-WE; Thu, 03 Dec 2026 00:03:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511225.1703658; Thu, 03 Dec 2026 00:03:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuIT-0004E3-Sg; Thu, 03 Dec 2026 00:03:37 +0000
Received: by outflank-mailman (input) for mailman id 1511225;
 Thu, 03 Dec 2026 00:03:36 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYuIS-0004Dx-SY
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:03:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYuIR-00CslP-5N
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:03:35 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b1cb-e002-0a2a0a5209dd-0a2a45068fe4-14
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:03:35 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b1d5-195a-0a2a45060019-ac6904fec82e-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:03:34 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0D4FD60DEC;
 Thu,  3 Dec 2026 00:03:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858471F00923;
 Thu,  3 Dec 2026 00:03:30 +0000 (UTC)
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
	s=k20260515; t=1796256212;
	bh=X2TDPnQoRtP/RZZB1xk9LqbaIKMPIw+tMWUHJ1EjRSg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=M0YiyoN1DC5Jf144gChS3Q/n5pMHcNgqoYRfgDwNKHBWwLUsDjDuvPSdOfY9J+Tok
	 JEyRKsjJyC89cbzFjkJdzBRnRGHFELHCIdHO6D1aDrJZHBwhGtToE/qUd3wYD4llZe
	 0TzlM2nQL1TcIs3IIW46IDZ6Rc5Qrjv+qa2NONBkS9EsyjmSvZTlSNku9bCoy8GHXm
	 hjT19SjdBqNhil5A1zUvyolOnn2fm60Vhve0ItYLfu5UsnOlGPBj+v1tYc4fONcPMC
	 M/XfSIBNdkXVcPN7MuSAsm1hPwlxhroS5v9HvwQtYt0xHXVpTPE1Cia13XvcZBiYyC
	 Qa2tvxEi7H3oA==
Date: Wed, 2 Dec 2026 16:03:29 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v12 2/6] arm/irq: Migrate IRQs during CPU up/down
 operations
In-Reply-To: <35526b13ce74e6469befec5d78537cd5aa7b3483.1795775931.git.mykyta_poturai@epam.com>
Message-ID: <f6c87877-34aa-7e3c-3f0a-286772414db6@kernel.org>
References: <cover.1795775931.git.mykyta_poturai@epam.com> <35526b13ce74e6469befec5d78537cd5aa7b3483.1795775931.git.mykyta_poturai@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1796256215-F647377B-A879ED6A/0/0
X-purgate-type: clean
X-purgate-size: 5081
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026, Mykyta Poturai wrote:
> Move IRQs from dying CPU to the online ones when a CPU is getting
> offlined. When onlining, rebalance all IRQs in a round-robin fashion.
> Guest-bound IRQs are already handled by scheduler in the process of
> moving vCPUs to active pCPUs, so we only need to handle IRQs used by Xen
> itself.
> 
> The offline migration is done from the CPU_DYING notifier, on the dying
> CPU before it calls PSCI CPU_OFF, as PSCI (DEN0022F.b 5.5.2) requires
> all interrupts to be migrated away from a core before it is powered
> down. At that point the dying CPU is still in cpu_online_map, so skip
> it when picking the new target.
> 
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> v11->v12:
> * move the offline path to the CPU_DYING notifier, so IRQs are migrated
>   before PSCI CPU_OFF
> 
> v10->v11:
> * collect RB
> 
> v9->v10:
> * make cpu_next static to balance_irq
> * move the offline path to the CPU_DEAD notifier
> * make rebalance_irqs static
> 
> v8->v9:
> * replace CONFIG_CPU_HOTPLUG with CONFIG_CPU_ONLINE_OFFLINE
> 
> v7->v8:
> * check only existings ESPIs
> 
> v6->v7:
> * replace ifdef with IS_ENABLED
> 
> v5->v6:
> * don't do any balancing on boot
> * only do balancing when cpu hotplug is enabled
> 
> v4->v5:
> * handle CPU onlining as well
> * more comments
> * fix crash when ESPI is disabled
> * don't assume CPU 0 is a boot CPU
> * use insigned int for irq number
> * remove assumption that all irqs a bound to CPU 0 by default from the
>   commit message
> 
> v3->v4:
> * patch introduced
> ---
>  xen/arch/arm/irq.c | 70 ++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 70 insertions(+)
> 
> diff --git a/xen/arch/arm/irq.c b/xen/arch/arm/irq.c
> index 19bb6f2f63..bfd47f7dc0 100644
> --- a/xen/arch/arm/irq.c
> +++ b/xen/arch/arm/irq.c
> @@ -166,6 +166,66 @@ static int init_local_irq_data(unsigned int cpu)
>      return 0;
>  }
>  
> +static void balance_irq(int irq, unsigned int from, bool up)
> +{
> +    static int cpu_next;
> +    struct irq_desc *desc = irq_to_desc(irq);
> +    unsigned long flags;
> +
> +    ASSERT(!cpumask_empty(&cpu_online_map));
> +
> +    spin_lock_irqsave(&desc->lock, flags);
> +    if ( likely(!desc->action) )
> +        goto out;
> +
> +    if ( likely(test_bit(_IRQ_GUEST, &desc->status) ||
> +                test_bit(_IRQ_MOVE_PENDING, &desc->status)) )
> +        goto out;
> +
> +    /*
> +     * Setting affinity to a mask of multiple CPUs causes the GIC drivers to
> +     * select one CPU from that mask. If the dying CPU was included in the IRQ's
> +     * affinity mask, we cannot determine exactly which CPU the interrupt is
> +     * currently routed to, as GIC drivers lack a concrete get_affinity API. So
> +     * to be safe we must reroute it to a new, definitely online, CPU. In the
> +     * case of CPU going down, we move only the interrupt that could reside on
> +     * it. Otherwise, we rearrange all interrupts in a round-robin fashion.
> +     */
> +    if ( !up && !cpumask_test_cpu(from, desc->affinity) )
> +        goto out;
> +
> +    /*
> +     * On the way down this runs from CPU_DYING, before __cpu_disable() drops
> +     * the CPU from cpu_online_map. The boot CPU cannot be offlined, so there
> +     * is always another target.
> +     */
> +    do
> +        cpu_next = cpumask_cycle(cpu_next, &cpu_online_map);
> +    while ( !up && cpu_next == from );
> +
> +    irq_set_affinity(desc, cpumask_of(cpu_next));
> +
> +out:
> +    spin_unlock_irqrestore(&desc->lock, flags);
> +}
> +
> +static void rebalance_irqs(unsigned int from, bool up)
> +{
> +    int irq;
> +
> +    if ( cpumask_empty(&cpu_online_map) )
> +        return;
> +
> +    for ( irq = NR_LOCAL_IRQS; irq < NR_IRQS; irq++ )
> +        balance_irq(irq, from, up);
> +
> +#ifdef CONFIG_GICV3_ESPI
> +    for ( irq = ESPI_BASE_INTID; irq < ESPI_BASE_INTID + gic_number_espis();
> +          irq++ )
> +        balance_irq(irq, from, up);
> +#endif
> +}
> +
>  static int cpu_callback(struct notifier_block *nfb, unsigned long action,
>                          void *hcpu)
>  {
> @@ -180,6 +240,16 @@ static int cpu_callback(struct notifier_block *nfb, unsigned long action,
>              printk(XENLOG_ERR "Unable to allocate local IRQ for CPU%u\n",
>                     cpu);
>          break;
> +    case CPU_ONLINE:
> +        if ( IS_ENABLED(CONFIG_CPU_ONLINE_OFFLINE) &&
> +             system_state >= SYS_STATE_active )
> +            rebalance_irqs(cpu, true);
> +        break;
> +    case CPU_DYING:
> +        /* PSCI requires interrupts to be migrated before CPU_OFF. */
> +        if ( IS_ENABLED(CONFIG_CPU_ONLINE_OFFLINE) )
> +            rebalance_irqs(cpu, false);
> +        break;
>      }
>  
>      return notifier_from_errno(rc);
> -- 
> 2.56.1
> 

