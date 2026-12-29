Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82191606A335
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=bayrjY18
Received: from list by lists.xenproject.org with outflank-mailman.1552189.1723872 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiZCp-0000HP-AP; Tue, 29 Dec 2026 15:33:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552189.1723872; Tue, 29 Dec 2026 15:33:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiZCp-0000HI-75; Tue, 29 Dec 2026 15:33:43 +0000
Received: by outflank-mailman (input) for mailman id 1552189;
 Tue, 29 Dec 2026 15:33:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a@swg.vates.tech>)
 id 1xiZCn-0000HC-49
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 15:33:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiZCk-000xri-Ub
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 16:33:38 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a@swg.vates.tech>)
 id 6b33d2ca-e002-0a2a0a5209dd-0a2a4502aa8e-16
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 16:33:38 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a@swg.vates.tech>)
 id 6b33d2d2-4900-0a2a45020019-b9ff1c23ab11-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 16:33:38 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c26f7851000ce5a.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 15:33:34 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C0EF792003E;
 Tue, 29 Dec 2026 15:33:33 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=S/tCNCf/IB4BgAh6S9X5bPT2Te0DBjIOkPvGoikbvsI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=bayrjY186VjkIEGkiSqjvYs47Gu8NyHhkQgxYlDcf4pbmkGW5zQ8CchyLQXwuaKg2VzuRhomb
 7Rqcrond6/DZ667cKHJ0kc/oUZGoXQiMNUxiUsJ7rc6Q7rt2sdAiy0wyr9T25IwiZ+5BcZl9vnm
 2cC1zb98hRvzFu8orcL9kstCLN/8LMQp+2qqVmwoT9W2w7rOTA9/M/vHFgSmOWqZNx/qgRku7kc
 GIREtXmhfxA3TP2GWihgyOXSLDlKZJt9F2HMQYmySinHEPkS/xOImFWj675DllSt0hjlYyJE7eE
 bpQnRi9cSAJpX9GAXjsHMyuMQR7om4cRSFwZ0J+wAHqQ==
X-Zone-Loop: e5261903429066f5ba35b016f0b1ac6f03db4f8563f6
x-campaign-type: default
x-transaction-id: 6570e0af-191e-48ff-8545-f8f492dbb558
x-swg-uid: 01-b46130ca-eee4-4def-9492-a131ce30eea2
X-Mailer: Sweego
Message-ID:
 <1798558415.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a@vates.tech>
x-swg-bid: 1798558415.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 04/39] xen/riscv: implement virtual APLIC MMIO
 emulation
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Romain Caritey <Romain.Caritey@microchip.com>
In-Reply-To: <bac944d6ad9a6d545b6f01f64c8238e5381691e5.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <bac944d6ad9a6d545b6f01f64c8238e5381691e5.1798106449.git.oleksii.kurochko@gmail.com>
Date: Tue, 29 Dec 2026 16:33:25 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558408; l=5197;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=mW9ozan9VDQ+ush9qqpSve8BKJNJqAeXytuEXcBhOig=;
 b=d8j0JJzz3iTKfKvN+XWWF/MasVOuzWWfOaJ5zhDB3fNHbWuODxR3s/Z0Q5QKBKKmuOJHneq/o
 4XKNwQch7vvCmJtPezJpUPWOsHIHOL4rBSkZIfCr/6uNIQAwQrFRD7/
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798558414009
X-purgate-ID: tlsNG-720697/1798558418-F91236C6-D0E6F4E7/0/0
X-purgate-type: clean
X-purgate-size: 5197
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 5 lines skipped ... ]
> Only the h/w (passed-through) sources of a domain, the ones a h/w IRQ is
> routed to (see vintc->hw_irqs), are emulated, by passing the accesses to

Just for my understanding, when you said "the ones a h/w IRQ is routed
to", you are talking about the domain, right? The sentence confuses me,
as it could also be interpreted as the h/w IRQ being routed to the h/w
sources of a domain, which is nonsense.

> [ ... 7 lines skipped ... ]
>  - target registers are shadowed per source, so that a guest reads back
>    what it wrote, or zero while the source is inactive, as target[i] is
>    then read-only zero. Of a value written, only Hart Index and EIID are
>    kept: Guest Index is read-only zero, as a guest's harts don't
>    implement the H extension, and bit 11 is reserved. The h/w register
>    instead gets the hart index and guest interrupt file of the pCPU the
>    target vCPU's interrupt file lives on, as the APLIC uses these fields
>    directly to compute the MSI address. As long as the target vCPU has
>    no h/w guest interrupt file, only the shadow copy is updated;
This is stale now we use EEID 0: with no h/w guest interrupt file, the h/w
target[] is written too, with the dummy target. The rewrite of target[]
when a write to sourcecfg[] activates a source would be worth mentioning
as well.
> [ ... 56 lines skipped ... ]
> - Don't leave the h/w target[] register of a h/w source as it is when
>   there is no guest interrupt file to point it at, or when the source is
>   activated, which leaves it UNSPECIFIED: it may name an interrupt file
>   the guest doesn't own. Point it at a dummy target with EIID 0 instead,
>   through the new aplic_msi_target_none(), unless it can be written from
>   the guest's view.

Very clear, thanks.

> [ ... 254 lines skipped ... ]
> +uint32_t aplic_hw_read_reg(unsigned int offset)
> +{
> +    unsigned long flags;
> +    uint32_t val;
> +
> +    ASSERT((offset < aplic.size) && IS_ALIGNED(offset, sizeof(uint32_t)));

Nit(style): as I assume we will go to v6 on this one (based on the
review findings), I would drop the parentheses around
offset < aplic.size, as suggested in previous revisions, here and in
aplic_hw_write_reg(). Not a blocker though.

> [ ... 282 lines skipped ... ]
> +static void vaplic_hw_target_write(const struct domain *d, unsigned int irqn,
> +                                   uint32_t target)
> +{
> +    const struct vcpu *v = domain_vcpu(d, MASK_EXTR(target,
> +                                                    APLIC_TARGET_HART_IDX));
> +    unsigned int offset = offsetof(struct aplic_regs, target[irqn - 1]);
> +    struct vimsic_state *vimsic_state;
> +
> +    ASSERT(spin_is_locked(&to_vaplic(d)->regs.sources[irqn].lock));
> +
> +    if ( !v )
> +    {
> +        aplic_hw_write_reg(offset, aplic_msi_target_none());
> +
> +        return;
> +    }
> +
> +    vimsic_state = v->arch.vimsic_state;
> +
> +    /* IRQs are already off under the caller's lock of the source. */
> +    ASSERT(!local_irq_is_enabled());

I'm not sure I understand what this ASSERT() is trying to do: as you
said, IRQs are already off under the lock of the source, and you already
tested that above.

> [ ... 18 lines skipped ... ]
> +static void vaplic_target_write(const struct domain *d, unsigned int irqn,

Nit: same remark as on intc_route_irq_to_guest() in patch 3: d isn't
logically const here, as src->target is changed. AGENTS.md now spells
this rule out: "State reached through the object's pointer members is
part of the object: a function that takes a `struct foo *f` and changes
only what `f->bar` points to still modifies `f`, so the parameter must
not be `const`". It is also the reason you gave on v4 for keeping vaplic
non-const.

Same for vaplic_hw_sourcecfg_write(), and for the write helpers added by
later patches.

> [ ... 72 lines skipped ... ]
> +/* Number of setie[] words covering the sources of @d. */

Nit: number of {set,clr}i{p,e} words.

> [ ... 116 lines skipped ... ]
> +static bool vaplic_emulate_store(const struct vcpu *curr, paddr_t addr,
> +                                 uint32_t value)

Both vaplic_emulate_store() and vaplic_emulate_load() now return true on
every path as every access they handle is either emulated or
ignored as the AIA spec requires. Therefore, the "if ( !... ) return IO_ABORT;"
in their callers is dead code. Should they become void (and
vaplic_emulate_load() return the value read instead of taking "out")?

> [ ... 113 lines skipped ... ]
> +    /*
> +     * What is left is passed through to the h/w, which can affect only the
> +     * h/w sources of currd:
> +     *  - setip, clrip, setie and clrie are write-1-to-set/clear, and the
> +     *    value was masked with currd's h/w sources above, so the bits of
> +     *    the other sources are written as 0, which leaves them untouched;
> +     *  - {set,clr}i{p,e}num, setipnum_le and sourcecfg[] name one source,

sourcecfg[] doesn't get here: that case returns after
vaplic_hw_sourcecfg_write().

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

