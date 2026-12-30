Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AC3606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAKp4FTs
Received: from list by lists.xenproject.org with outflank-mailman.1552539.1724043 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xir0C-0001oV-DS; Wed, 30 Dec 2026 10:33:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552539.1724043; Wed, 30 Dec 2026 10:33:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xir0C-0001oO-AQ; Wed, 30 Dec 2026 10:33:52 +0000
Received: by outflank-mailman (input) for mailman id 1552539;
 Wed, 30 Dec 2026 10:33:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xir0A-0001oI-K5
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 10:33:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xir09-006tBq-Sg
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 11:33:49 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b34de01-02d0-0a2a0a5309dd-0a2a4508c794-22
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:33:49 +0100
Received: from [209.85.218.50] (helo=mail-ej1-f50.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b34de0d-f659-0a2a45080019-d155da32c190-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:33:49 +0100
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so1199044166b.3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 02:33:49 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5cb4bcsm970879966b.25.2026.12.30.02.33.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 02:33:48 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798626829; x=1799231629; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUwcPyJuMUkaMjkQMnlkQV78bT2nQhbbp7QZTGra9A8=;
        b=NAKp4FTsy50I8A7dU6ltKpXLfGF2GlInhaMZwuq1Oa/gIYZGqSj5K5MEyFiOGUeTDC
         h3WL4d2kdDltgzSpsJeG7j2nX7/Z8GhgiFwHC3JODjRkJOWaJaWAhF3fh1eVO6yyJAOq
         BI1HetOW3SC6kwBDmWeVOhS4O6KrgzykWTjlBB4LJedoed+iPR72L+8jX+sfBVm7T6Da
         bpsVhiVh0+66fKTtOIsDvc6nbCeZHWQ4vyOyDcOrEaP0+GBygbKRkLqi1IEhWVfhPTrN
         dMw26WQob85euWSHwO7Mft3YizIUuBAA4jIfC+NBnitODjVUImI1lJBuXXvPHuE2Qxlm
         2zzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626829; x=1799231629;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUwcPyJuMUkaMjkQMnlkQV78bT2nQhbbp7QZTGra9A8=;
        b=cnlQMhu4n+5aJk55qgHhtraop/bmQexR2K0ZNjqmEpWAV8wGnqbwim/fSHD+njPlIu
         nI2s3YtIkHqnM7SY6SClZpBkvbSAW4N2xyJsDnwHNMbqV2IcM6bHWyoWIp7hI51P7aTz
         KuJJ2aR71QRLw8RyF63euH7fg3Wq4E8rA4/s6Lo/3CQrs6tbJrhrglM8WlBuaA+Zw7EJ
         yrvVpRQDOydkOqmCyTJBZRsuZ4aASW5WidOY+Y4B2TVjOD2w0m/fWhZmI0lEJg4Y5thF
         Xt2EpgNwqOC2nQgT1msrD6DLhTMtq9T5F+jYDPudqsfbK4IM7BCRSY4poX4xIe6v9N0x
         uYgg==
X-Gm-Message-State: AB4q+uHprAivphQ6UItR4tEJB6AVFMz6NNUekDWkylWa/G7mXWbe5upn
	+hPhCw2VtKCkAVKDip2CH2H98cjb6caS4JcOx76pfPnXdPvicY4pukIV
X-Gm-Gg: AZFdTZdpG36N4uR4Y9Qk8Z4HT/6/4JKZOc9X80BacdYg+acs9KtZJ1qehZ4gRoHMhiP
	ZVgX38CctDb+WMN3afON3x9FyphN9W+VEBAFXrWehLfvOrJ3y2YEPH6uSD64p/L3xGKnxuZ+cXQ
	icss2aE65ieFACVtRU8iAnSvZbnlN7KzbRMHQiWfbidbEXE9/DSI6ke+xMY03qz9cy/kcyS4ikH
	fW5z0Ycu2H3jZv0CGK7Yl+L39SjqflH8JaSZTOUZrbAudB0KkwV/hVUoU6qH6sK5MUQ98oQeDjx
	xWOm/dPVDFScv2GTLtjOIEvLfjsYmer4rm2DIA3EM4HmWpT3+GI9+PVT41m3WypZZNiCUXcMZnl
	LxnfxlWlu2kLFSIloKr8QK5rGef+p5Yl6cUAYlTGsmenTvAphQ/ooHBatIVkbrEzYVK5Bp1AA/a
	xEh7r5S5P/abwfTOyz3vEOrHyxbnyjtbvSgnKdJrrbsZ9kRsHEd7VaJI5g0Ohv49jWshewvUpAw
	EStJ9YUlvvnrHiMjmzMHrRknSYu+fInu0VJuUGbN6hv10F1+FAAwD3BVO4BCzfzjqCk650G0H1c
	yEN3jjlmfWE2brbl7yftoIWRQJaAj3h+sOSXamds+gJnxqQdFq41oECdAgSsCKoqxYXkmN77MQM
	ABq5hcyoZc701i2w+o7/KFJHXL4E//TJolPKjSccYpfeoTw==
X-Received: by 2002:a17:907:a30c:b0:c55:47e4:6869 with SMTP id a640c23a62f3a-c59ea7c0489mr1475015766b.16.1798626829115;
        Wed, 30 Dec 2026 02:33:49 -0800 (PST)
Message-ID: <7b5e25e1-02f9-41a2-886d-74e6b67a2170@gmail.com>
Date: Wed, 30 Dec 2026 11:33:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 04/39] xen/riscv: implement virtual APLIC MMIO
 emulation
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Romain Caritey <Romain.Caritey@microchip.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <bac944d6ad9a6d545b6f01f64c8238e5381691e5.1798106449.git.oleksii.kurochko@gmail.com>
 <1798558415.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798558415.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1798626829-CC77387B-301C5708/0/0
X-purgate-type: clean
X-purgate-size: 7571
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 4:33 PM, Baptiste Le Duc wrote:
>> [ ... 5 lines skipped ... ]
>> Only the h/w (passed-through) sources of a domain, the ones a h/w IRQ is
>> routed to (see vintc->hw_irqs), are emulated, by passing the accesses to
> 
> Just for my understanding, when you said "the ones a h/w IRQ is routed
> to", you are talking about the domain, right? The sentence confuses me,
> as it could also be interpreted as the h/w IRQ being routed to the h/w
> sources of a domain, which is nonsense.

Both, in a way: route_irq_to_guest(d, virq, irq) passes the physical IRQ
through to the domain and connects it to source virq of the domain's
vAPLIC, with virq == irq. A source of the domain (a vIRQ) and the
physical IRQ are thus different things which happen to share a number,
and a source may also have no physical IRQ at all (a virtual source,
whose line an emulator in Xen drives).

I'll reword it to make that explicit:

   Only the h/w (passed-through) sources of a domain are emulated: those a
   physical IRQ passed through to the domain is connected to (see
   vintc->hw_irqs). As a vIRQ has the number of its physical IRQ, the
   accesses to their registers are passed through to the registers of the
   same sources in the physical APLIC.

Is it clear now?

> 
>> [ ... 7 lines skipped ... ]
>>   - target registers are shadowed per source, so that a guest reads back
>>     what it wrote, or zero while the source is inactive, as target[i] is
>>     then read-only zero. Of a value written, only Hart Index and EIID are
>>     kept: Guest Index is read-only zero, as a guest's harts don't
>>     implement the H extension, and bit 11 is reserved. The h/w register
>>     instead gets the hart index and guest interrupt file of the pCPU the
>>     target vCPU's interrupt file lives on, as the APLIC uses these fields
>>     directly to compute the MSI address. As long as the target vCPU has
>>     no h/w guest interrupt file, only the shadow copy is updated;
> This is stale now we use EEID 0: with no h/w guest interrupt file, the h/w
> target[] is written too, with the dummy target. The rewrite of target[]
> when a write to sourcecfg[] activates a source would be worth mentioning
> as well.

You're right it is stale now. I will reword in the following way:

    directly to compute the MSI address. As long as the target vCPU has
    no h/w guest interrupt file, the h/w register gets a dummy target
    with EIID 0, which the IMSIC ignores, rather than keeping a value
    which may name an interrupt file the guest doesn't own. For the same
    reason, a write to sourcecfg[] which activates a source rewrites the
    h/w target[], as activating a source leaves it UNSPECIFIED;



>> [ ... 254 lines skipped ... ]
>> +uint32_t aplic_hw_read_reg(unsigned int offset)
>> +{
>> +    unsigned long flags;
>> +    uint32_t val;
>> +
>> +    ASSERT((offset < aplic.size) && IS_ALIGNED(offset, sizeof(uint32_t)));
> 
> Nit(style): as I assume we will go to v6 on this one (based on the
> review findings), I would drop the parentheses around
> offset < aplic.size, as suggested in previous revisions, here and in
> aplic_hw_write_reg(). Not a blocker though.
> 

Ack.

>> [ ... 282 lines skipped ... ]
>> +static void vaplic_hw_target_write(const struct domain *d, unsigned int irqn,
>> +                                   uint32_t target)
>> +{
>> +    const struct vcpu *v = domain_vcpu(d, MASK_EXTR(target,
>> +                                                    APLIC_TARGET_HART_IDX));
>> +    unsigned int offset = offsetof(struct aplic_regs, target[irqn - 1]);
>> +    struct vimsic_state *vimsic_state;
>> +
>> +    ASSERT(spin_is_locked(&to_vaplic(d)->regs.sources[irqn].lock));
>> +
>> +    if ( !v )
>> +    {
>> +        aplic_hw_write_reg(offset, aplic_msi_target_none());
>> +
>> +        return;
>> +    }
>> +
>> +    vimsic_state = v->arch.vimsic_state;
>> +
>> +    /* IRQs are already off under the caller's lock of the source. */
>> +    ASSERT(!local_irq_is_enabled());
> 
> I'm not sure I understand what this ASSERT() is trying to do: as you
> said, IRQs are already off under the lock of the source, and you already
> tested that above.
> 

The ASSERT() above checks only that the lock of the source is held, not
that IRQs are off: spin_lock() would leave them on, and spin_is_locked()
doesn't even tell that this CPU is the holder.

     /* IRQs are already off under the caller's lock of the source. */
     ASSERT(!local_irq_is_enabled());
     read_lock(&vimsic_state->vsfile_lock);

read_lock() rather than read_lock_irqsave() is fine here only because
IRQs are off: vsfile_lock is taken with IRQs off elsewhere (e.g.
imsic_ctxt_switch_{from,to}()), and a lock has to be taken either always
with IRQs off or always with them on. The comment says why they are off
here, and the ASSERT() checks it, so that a caller taking the lock of 
the source without disabling IRQs gets caught.

So this ASSERT() is only needed to catch the case if this statement will 
be changed. I am okay to drop it generally as this function is static 
and is called from the place which guarantees IRQs are off.

I will drop ASSERT() and keep only the comment.

Are you okay with that?

>> [ ... 18 lines skipped ... ]
>> +static void vaplic_target_write(const struct domain *d, unsigned int irqn,
> 
> Nit: same remark as on intc_route_irq_to_guest() in patch 3: d isn't
> logically const here, as src->target is changed. AGENTS.md now spells
> this rule out: "State reached through the object's pointer members is
> part of the object: a function that takes a `struct foo *f` and changes
> only what `f->bar` points to still modifies `f`, so the parameter must
> not be `const`". It is also the reason you gave on v4 for keeping vaplic
> non-const.
> 
> Same for vaplic_hw_sourcecfg_write(), and for the write helpers added by
> later patches.

Lets drop const then.

> 
>> [ ... 72 lines skipped ... ]
>> +/* Number of setie[] words covering the sources of @d. */
> 
> Nit: number of {set,clr}i{p,e} words.

Acked.

> 
>> [ ... 116 lines skipped ... ]
>> +static bool vaplic_emulate_store(const struct vcpu *curr, paddr_t addr,
>> +                                 uint32_t value)
> 
> Both vaplic_emulate_store() and vaplic_emulate_load() now return true on
> every path as every access they handle is either emulated or
> ignored as the AIA spec requires. Therefore, the "if ( !... ) return IO_ABORT;"
> in their callers is dead code. Should they become void (and
> vaplic_emulate_load() return the value read instead of taking "out")?

Based on the code now I agree with you. Lets make it void until the code 
will require something else.

> 
>> [ ... 113 lines skipped ... ]
>> +    /*
>> +     * What is left is passed through to the h/w, which can affect only the
>> +     * h/w sources of currd:
>> +     *  - setip, clrip, setie and clrie are write-1-to-set/clear, and the
>> +     *    value was masked with currd's h/w sources above, so the bits of
>> +     *    the other sources are written as 0, which leaves them untouched;
>> +     *  - {set,clr}i{p,e}num, setipnum_le and sourcecfg[] name one source,
> 
> sourcecfg[] doesn't get here: that case returns after
> vaplic_hw_sourcecfg_write().
> 

Right, it's a leftover from v4, where the sourcecfg[] case fell through
to this write. I'll drop sourcecfg[] from the list.

Thanks for the review!

~ Oleksii


