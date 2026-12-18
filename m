Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8111B606A33E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok7xfyyw
Received: from list by lists.xenproject.org with outflank-mailman.1540961.1718297 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xefLX-0003tn-6s; Fri, 18 Dec 2026 21:18:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540961.1718297; Fri, 18 Dec 2026 21:18:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xefLX-0003tg-45; Fri, 18 Dec 2026 21:18:35 +0000
Received: by outflank-mailman (input) for mailman id 1540961;
 Fri, 18 Dec 2026 21:18:34 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xefLW-0003ta-Qz
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 21:18:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xefLV-00E6YC-PG
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 22:18:33 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25a31d-e002-0a2a0a5209dd-0a2a4505d7d6-22
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 22:18:33 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25a328-4cb1-0a2a45050019-ac6904fecf84-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 22:18:33 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D1AB660F3A;
 Fri, 18 Dec 2026 21:18:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9150C1F000D9;
 Fri, 18 Dec 2026 21:18:30 +0000 (UTC)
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
	s=k20260515; t=1797628711;
	bh=UppANvAyJkhiCYSn4hJF+37WhbwCYUbYmxyrjVpkEIM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ok7xfyywtDVklJuVtg5jl6Qqs5xIJCM1vzdSJ8MKgKk1fz9xaT/2liJCeZk4b3GOH
	 cJYj5IEMJwf8xcuwSH1tGeFn5auytIc0v/diBk0IvmaI74aaiGljzJUcLZViFsyAdd
	 kl1RsIeYNynu+HQpLJC9SqfYHBzDTw+ESmwcxw3QkHXnZByEKN3MgxRS3A+mM7fF5r
	 1K3ppOopeopv80qQkVNunP7SN3tdurJuLUNog9GGU4Y46QsIVQqrIQ9xey425dz/LF
	 eznGfQFQqAmA2YhVBRwS5Px/sQa/0PBcxSVMh1ehDROwjFr01zEsB3d9AHlXL4f+bJ
	 BT9zBVTEPTFmQ==
Date: Fri, 18 Dec 2026 13:18:29 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2] xen/arm: vtimer: update the phys_timer line on CNTP_*
 writes
In-Reply-To: <20261218174725.25115-1-gabi.qs.mail@gmail.com>
Message-ID: <81df6cfb-ea6c-033e-45d9-01a53103b61c@kernel.org>
References: <20261218174725.25115-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1829568650-1797628711=:4015846"
X-purgate-ID: tlsNG-c201ff/1797628713-728B62A1-B1191B3A/0/0
X-purgate-type: clean
X-purgate-size: 4627
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1829568650-1797628711=:4015846
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Fri, 18 Dec 2026, Gabriel Quintáns Souto wrote:
> With the new vGIC, the phys_timer line is updated at the start of every
> trap, so a CNTP_* write is only reflected on the next trap. A guest whose
> handler disables the timer with a CNTP_CTL write and then EOIs gets the
> interrupt a second time.
> 
> The phys_timer state only changes on CNTP_* writes, which always trap,
> or in phys_timer_expired(), which already injects. Update the line in
> the CNTP_* write handlers instead of on every trap.
> 
> Fixes: b9db96f71a74 ("ARM: timer: Handle level triggered IRQs correctly")
> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
> Changes in v2:
> - Drop patch 1
> - Keep vtimer_update_irqs() for the virt_timer
> ---
>  xen/arch/arm/vtimer.c | 37 +++++++++++++++++++++++++++++++------
>  1 file changed, 31 insertions(+), 6 deletions(-)
> 
> diff --git a/xen/arch/arm/vtimer.c b/xen/arch/arm/vtimer.c
> index 18f5676158..34fa0e787a 100644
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
> @@ -373,11 +401,11 @@ static void vtimer_update_irq(struct vcpu *v, struct vtimer *vtimer,
>  }
>  
>  /**
> - * vtimer_update_irqs() - update the virtual timers' IRQ lines after a guest run
> + * vtimer_update_irqs() - update the virtual timer's IRQ line after a guest run
>   * @vcpu: The VCPU to sync the timer state
>   *
> - * After returning from a guest, update the state of the timers' virtual
> - * interrupt lines, to model the level triggered interrupts correctly.
> + * After returning from a guest, update the state of the virtual timer's
> + * interrupt line, to model the level triggered interrupt correctly.
>   * If the guest has handled a timer interrupt, the virtual interrupt line
>   * needs to be lowered explicitly. vgic_inject_irq() takes care of that.
>   */
> @@ -396,9 +424,6 @@ void vtimer_update_irqs(struct vcpu *v)
>       */
>      vtimer_update_irq(v, &v->arch.virt_timer,
>                        READ_SYSREG(CNTV_CTL_EL0) & ~CNTx_CTL_MASK);
> -
> -    /* For the physical timer we rely on our emulated state. */
> -    vtimer_update_irq(v, &v->arch.phys_timer, v->arch.phys_timer.ctl);
>  }
>  
>  /*
> -- 
> 2.56.1
> 
--8323329-1829568650-1797628711=:4015846--

