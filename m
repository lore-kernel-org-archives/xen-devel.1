Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5A5606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 02:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/Cvo0ug
Received: from list by lists.xenproject.org with outflank-mailman.1539022.1717717 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeNcn-0000tL-N7; Fri, 18 Dec 2026 02:23:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539022.1717717; Fri, 18 Dec 2026 02:23:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeNcn-0000tE-I2; Fri, 18 Dec 2026 02:23:13 +0000
Received: by outflank-mailman (input) for mailman id 1539022;
 Fri, 18 Dec 2026 02:23:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeNcm-0000t3-Ey
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 02:23:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeNcl-00G2LZ-SP
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 03:23:11 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b24989b-8faa-0a2a0a5109dd-0a2a45058158-44
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 03:23:11 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b24990e-4cb1-0a2a45050019-ac6904fe9fca-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 03:23:11 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E896F609D9;
 Fri, 18 Dec 2026 02:23:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326B81F000D9;
 Fri, 18 Dec 2026 02:23:08 +0000 (UTC)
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
	s=k20260515; t=1797560589;
	bh=BuModh8KbzlrWvSxjwEWI0KqAaoEvhjckeOg7cB1eXQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=l/Cvo0ugaLuNj0Ilddj8fi9wTIp6kUOkQjE3EUAko8Vpr2BGNA0pRUwQ8EpXoHOQ7
	 QmLjo4X6oqT/wUnqreixwMgCpFk1vn87jl149QYMu6QqrzjuAeOBoKBxqUM2em/KfE
	 lzA9lUMQYbwAlRYMiDMUyWe/LnOhe3uuEtLDWegj3VnrXnmSjEAPO+OBFQ6wCgDuof
	 KGQ0hcXVrbweuBkFoWePnX67w8QewotoRs9ooy0jTneNcwHNHeoceoDFd4FSA44QpR
	 s5bCPZyPWz2MVS5eSFPDhZNF0g1Q1JJh2BKsSJv6sUMHIK6eePcTVSM+CpjV7MDZvu
	 o/Wn6EEQo4f7w==
Date: Thu, 17 Dec 2026 18:23:07 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/2] xen/arm: vtimer: avoid updating the phys_timer line
 on every trap
In-Reply-To: <20261216235054.99881-3-gabi.qs.mail@gmail.com>
Message-ID: <99a9c6ed-5ae3-fbff-eb48-f8b3c1f4c241@kernel.org>
References: <20261216235054.99881-1-gabi.qs.mail@gmail.com> <20261216235054.99881-3-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-2043813533-1797560589=:4015846"
X-purgate-ID: tlsNG-c201ff/1797560591-73CB82A1-10D04E30/0/0
X-purgate-type: clean
X-purgate-size: 6929
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-2043813533-1797560589=:4015846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Thu, 17 Dec 2026, Gabriel Quintáns Souto wrote:
> vtimer_update_irqs() is called on every trap to update the line level
> of the phys_timer IRQ. This forces the IRQ lookup, its irq_lock and the
> injection check on every trap, even if the trap is unrelated to the
> phys_timer, adding overhead.

This patch fixes a real bug, I think we should go ahead with this patch,
possibly without patch 1.

Today the phys_timer line is only lowered at the start of the next
trap. A guest whose handler disables the timer with a CNTP_CTL write and
then EOIs gets the interrupt a second time: the line is still high when
the LRs are written back on that trap. Please describe that in the
commit message and add:

Fixes: b9db96f71a74 ("ARM: timer: Handle level triggered IRQs correctly")


> The phys_timer is emulated, so its state only changes when the guest
> writes a CNTP_* register, which always traps, or when
> phys_timer_expired() fires, which already calls vgic_inject_irq().
> 
> Add phys_timer_update_irq() and call it from the CNTP_* write handlers.
> Remove vtimer_update_irqs(), which is now empty.

With patch 1 dropped it is not empty. Please keep vtimer_update_irqs(),
its prototype and the call in enter_hypervisor_from_guest(), and only
remove the phys_timer update from it.

With these changes I'd give me Reviewed-by.



> The old vGIC never
> updated this line, so phys_timer_update_irq() is DCE'd without
> CONFIG_NEW_VGIC.
> 
> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
> ---
>  xen/arch/arm/include/asm/vtimer.h |  1 -
>  xen/arch/arm/traps.c              |  1 -
>  xen/arch/arm/vtimer.c             | 63 ++++++++++++++-----------------
>  3 files changed, 28 insertions(+), 37 deletions(-)
> 
> diff --git a/xen/arch/arm/include/asm/vtimer.h b/xen/arch/arm/include/asm/vtimer.h
> index 6bbfcf4e69..7051c193a0 100644
> --- a/xen/arch/arm/include/asm/vtimer.h
> +++ b/xen/arch/arm/include/asm/vtimer.h
> @@ -26,7 +26,6 @@ extern bool vtimer_emulate(struct cpu_user_regs *regs, union hsr hsr);
>  extern void virt_timer_save(struct vcpu *v);
>  extern void virt_timer_restore(struct vcpu *v);
>  extern void vcpu_timer_destroy(struct vcpu *v);
> -void vtimer_update_irqs(struct vcpu *v);
>  
>  #endif
>  
> diff --git a/xen/arch/arm/traps.c b/xen/arch/arm/traps.c
> index 2c34c6f9db..6842720712 100644
> --- a/xen/arch/arm/traps.c
> +++ b/xen/arch/arm/traps.c
> @@ -2026,7 +2026,6 @@ void asmlinkage enter_hypervisor_from_guest(void)
>       * TODO: Investigate whether this is necessary to do on every
>       * trap and how it can be optimised.
>       */
> -    vtimer_update_irqs(v);
>      vcpu_update_evtchn_irq(v);
>  #endif
>  
> diff --git a/xen/arch/arm/vtimer.c b/xen/arch/arm/vtimer.c
> index e8ebe86a4f..aef5c5b5a9 100644
> --- a/xen/arch/arm/vtimer.c
> +++ b/xen/arch/arm/vtimer.c
> @@ -167,6 +167,28 @@ void virt_timer_restore(struct vcpu *v)
>      WRITE_SYSREG(v->arch.virt_timer.ctl, CNTV_CTL_EL0);
>  }
>  
> +/**
> + * phys_timer_update_irq() - Refresh the physical timer virtual line level
> + * @v: The vCPU owning the physical timer.
> + *
> + * The level only exists in the emulated timer. If the guest writes a CNTP_*
> + * register, the virtual line has to be updated, and the IRQ queued if it
> + * goes high.
> + */
> +static void phys_timer_update_irq(struct vcpu *v)
> +{
> +    register_t ptimer_ctl = v->arch.phys_timer.ctl;
> +
> +    if ( !IS_ENABLED(CONFIG_NEW_VGIC) )
> +        return;
> +
> +    /* Filter for the three bits that determine the status of the timer */
> +    ptimer_ctl &= (CNTx_CTL_ENABLE | CNTx_CTL_PENDING | CNTx_CTL_MASK);
> +
> +    vgic_inject_irq(v->domain, v, v->arch.phys_timer.irq,
> +                    ptimer_ctl == (CNTx_CTL_ENABLE | CNTx_CTL_PENDING));
> +}
> +
>  static bool vtimer_cntp_ctl(struct cpu_user_regs *regs, register_t *r,
>                              bool read)
>  {
> @@ -199,6 +221,8 @@ static bool vtimer_cntp_ctl(struct cpu_user_regs *regs, register_t *r,
>          }
>          else
>              stop_timer(&v->arch.phys_timer.timer);
> +
> +        phys_timer_update_irq(v);
>      }
>      return true;
>  }
> @@ -233,6 +257,8 @@ static bool vtimer_cntp_tval(struct cpu_user_regs *regs, register_t *r,
>                        ? ticks_to_ns(v->arch.phys_timer.cval - boot_count) : 0;
>              set_timer(&v->arch.phys_timer.timer, expires);
>          }
> +
> +        phys_timer_update_irq(v);
>      }
>      return true;
>  }
> @@ -264,6 +290,8 @@ static bool vtimer_cntp_cval(struct cpu_user_regs *regs, uint64_t *r,
>                        ? ticks_to_ns(v->arch.phys_timer.cval - boot_count) : 0;
>              set_timer(&v->arch.phys_timer.timer, expires);
>          }
> +
> +        phys_timer_update_irq(v);
>      }
>      return true;
>  }
> @@ -352,41 +380,6 @@ bool vtimer_emulate(struct cpu_user_regs *regs, union hsr hsr)
>      }
>  }
>  
> -static void vtimer_update_irq(struct vcpu *v, struct vtimer *vtimer,
> -                              register_t vtimer_ctl)
> -{
> -    bool level;
> -
> -    /* Filter for the three bits that determine the status of the timer */
> -    vtimer_ctl &= (CNTx_CTL_ENABLE | CNTx_CTL_PENDING | CNTx_CTL_MASK);
> -
> -    /* The level is high if the timer is pending and enabled, but not masked. */
> -    level = (vtimer_ctl == (CNTx_CTL_ENABLE | CNTx_CTL_PENDING));
> -
> -    /*
> -     * This is mostly here to *lower* the virtual interrupt line if the timer
> -     * is no longer pending.
> -     * We would have injected an IRQ already via SOFTIRQ when the timer expired.
> -     * Doing it here again is basically a NOP if the line was already high.
> -     */
> -    vgic_inject_irq(v->domain, v, vtimer->irq, level);
> -}
> -
> -/**
> - * vtimer_update_irqs() - update the virtual timers' IRQ lines after a guest run
> - * @vcpu: The VCPU to sync the timer state
> - *
> - * After returning from a guest, update the state of the timers' virtual
> - * interrupt lines, to model the level triggered interrupts correctly.
> - * If the guest has handled a timer interrupt, the virtual interrupt line
> - * needs to be lowered explicitly. vgic_inject_irq() takes care of that.
> - */
> -void vtimer_update_irqs(struct vcpu *v)
> -{
> -    /* For the physical timer we rely on our emulated state. */
> -    vtimer_update_irq(v, &v->arch.phys_timer, v->arch.phys_timer.ctl);
> -}
> -
>  /*
>   * Local variables:
>   * mode: C
> -- 
> 2.56.1
> 
--8323329-2043813533-1797560589=:4015846--

