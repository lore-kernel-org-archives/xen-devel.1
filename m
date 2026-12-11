Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17824606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDwjDY+6
Received: from list by lists.xenproject.org with outflank-mailman.1524060.1710658 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc1fF-0007uu-W6; Fri, 11 Dec 2026 14:32:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524060.1710658; Fri, 11 Dec 2026 14:32:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc1fF-0007un-TI; Fri, 11 Dec 2026 14:32:01 +0000
Received: by outflank-mailman (input) for mailman id 1524060;
 Fri, 11 Dec 2026 14:32:00 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xc1fE-0007ue-20
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:32:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc1fD-006jA4-Ag
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:31:59 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c0955-e002-0a2a0a5209dd-0a2a4507ced2-34
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 15:31:59 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c095f-b4ea-0a2a45070019-d155dd33b55b-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 15:31:59 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so526522f8f.1
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 06:31:59 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3423487d0sm5588117f8f.34.2026.12.11.06.31.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:31:58 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Content-Language:References:Cc:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999519; x=1797604319; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dbb/kFjk4qTUBFnV5YTE3MoWyLhTPkPNaFWj4tTVxg0=;
        b=oDwjDY+6sYWzHvSKhz5GC7P9PZ0TaQqggq5gw1fv5wJVo0V1cvTLaTwnwF60TmRvzs
         pUaP7Y6FcXZb7WNPKIop2VKNOXQ4MWUJDP/wRxLw93SeC7qj/0RuGDKUhZvNlsDQqU1/
         1bliSR1nKrvEkXuZoPRG3osJOZ2BsZUWOIK8q8HS25GoFjqQOrxeqQANlAyTlaO/w1Ke
         PvOuKrpiVaPU3kgXkD4V9pQHZ85qYLPuY/S5llNkrULgFMk73wg1fOlH5nWNIlkUh1+N
         ijCuMXJ8cfa763Kl1ENNlUI0tuydvRtbP32/7PwbxhkcRMMesH2qcSzdCYUchSiuQfru
         +Alw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999519; x=1797604319;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dbb/kFjk4qTUBFnV5YTE3MoWyLhTPkPNaFWj4tTVxg0=;
        b=KkvAt+zX7Ngcw362eM0CuenTTojX6xkWUH3KOJ4D+4Xinj4dfNbaM16hPQuMBkC3pW
         3UZZVs3V73tCqEWwOJ6Mprz4gQ1a8vF5AlFRWOg5U6L0tVB899owacIx1tTrenFxo7/q
         Eptlxs50j7uUF3YukcOo4xO4dZlOPYd5dWpPEuq7gnIheT2qiQ0e5rjBrsbyEi8HgFy2
         IN2xXnluyHzyfDEKKUphl1yNDxmnMWJQUnJCPU5zyAd5dJSZ8Yf380x7JaHRSu0b4aOQ
         PWEgAXU98p/opmSpKx/SN3o7nljBWpbPv0lj/jerwyPAPc/ysChf0ss9dAM+Z1SXs5yC
         hgKw==
X-Gm-Message-State: AB4q+uHt+0Gc6J1OOlGC41NcrI71uTwezpE3qA2eJnqAtSb3sKGxKYgP
	uHBKUxtPp3sl/BBygo52X+cMXEWAY9ZpL1cqpdOoJl6ZRqUSkUPv6gy5
X-Gm-Gg: AZFdTZedTk8Yo5dfQWeuruiX6HY/+Z7xex6MICufRscaXkJyKR8Fh4DMNp/wL8XFDMx
	3r6n2A8zfl6lK8tWoSGDHzhxBvE9Rt0GmexFj+JZwj25RpdxbisNT7xdYbSiQXVZiL2T+VtMupN
	vtedgF1Qw+y27hIvruG5GLHGttAEzDKANT3VKrQL5V4ZMIik2cBo5iScPzmOPGWHnumkFxflNEr
	8zyvMNRdPLaLFAMFobaxsPaIjvpaXu+HPSAJDssHFRqPlS5HrZg+Nl9mENFdTS2/tPi9ax+GBJS
	X1b+L+Z5C9A7t+2jcny0y1fGwYH8MujZGnyE2WObUC1iBxzzVfDLqcnkhMuwyw8Ek3mmEknZ31J
	wpa3ZnrvujRoJkRHpPtXVvY9XhzbegUu0QyEH3bPG2swhEdtGC9ddBKc0JetmZm3y1nkAUkWeYa
	zHOGT+WBUw1y7mG32t1DVY8XogRe5C6V5N03ENspvS017oc6f4oLzQkmDp8wvCmHOjSDvWEne6B
	64pi4/R8rm+LoZL3c+EnUldLvyDgzp82A+2N6XjhZw15eAOCiKNufAaxJXR2OH9M4XYt41TosJF
	kpFpEKW4tKI7Dv5ErBfq5HKf8Ni1mzyWQMjEWUo5tOhQ9qFvJIxIyWF7065cwvTqILBd/Gw6Z5K
	6OA==
X-Received: by 2002:a05:6000:298d:10b0:4a7:9630:7b32 with SMTP id ffacd0b85a97d-4e33e2bef81mr3622228f8f.46.1796999518365;
        Fri, 11 Dec 2026 06:31:58 -0800 (PST)
Message-ID: <bce82179-1b61-4d7e-abe1-1245f08e2ed5@gmail.com>
Date: Fri, 11 Dec 2026 15:31:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Subject: Re: [PATCH v4 09/42] xen/riscv: implement virtual APLIC MMIO
 emulation
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <9e6fbb0f0b4f5584ba7c71f4a84b726749267041.1794562488.git.oleksii.kurochko@gmail.com>
 <1796397425.8631fc262581453bbf619ec5b2062170.1a241a162f6000feca@vates.tech>
Content-Language: en-US
In-Reply-To: <1796397425.8631fc262581453bbf619ec5b2062170.1a241a162f6000feca@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796999519-A58C1AE4-3EC7FFA1/0/0
X-purgate-type: clean
X-purgate-size: 17144
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 4:17 PM, Baptiste Le Duc wrote:
>> [ ... 242 lines skipped ... ]
>> +/*
>> + * v->processor can't be used here: during a migration it names the new pCPU
>> + * before the interrupt file is moved there. The caller has to hold
>> + * vsfile_lock until the result is written to the h/w.
>> + */
> I think this is a leftover from your reordering, as we don't have any
> migration yet. ...

I will reword in the following way then:

/*
  * The target has to name the hart whose IMSIC holds the vCPU's guest
  * interrupt file, which is the pCPU recorded in vsfile_cpu. The caller has
  * to hold vsfile_lock until the result is written to the h/w, so that the
  * guest file id and that pCPU are read as a consistent pair.
  */

Is it better now?

>> +uint32_t aplic_msi_target_gen(const struct vcpu *v, uint32_t base_val)
>> +{
>> +    const struct vimsic_state *vimsic_state = v->arch.vimsic_state;
>> +    unsigned int guest_id = vcpu_guest_file_id(v);
>> +    unsigned long hart_index;
>> +
>> +    ASSERT(rw_is_locked(&vimsic_state->vsfile_lock));
> ... same here.

The ASSERT() is still needed without migration: imsic_vsfile_attach()
sets vsfile_cpu when the vCPU first runs, which may race with a write
to target[] from another vCPU, so the guest file id and vsfile_cpu have
to be read under vsfile_lock as a pair.

>> +    ASSERT(vimsic_state->vsfile_cpu < NR_CPUS);
> What about having an inline helper for that, e.g. in asm/imsic.h next to
> vsfile_cpu:
> 
> static inline bool imsic_is_hw_vsfile(unsigned int vsfile_cpu)
> {
>      return vsfile_cpu < NR_CPUS;
> }
> 
> By the end of the series, the same check is open-coded in several places.
> It would best come with "xen/riscv: introduce per-vCPU IMSIC state",
> which adds vsfile_cpu.

Agree, it would be better: I didn't notice that I was open-coding it in
several places.

As "xen/riscv: introduce per-vCPU IMSIC state" is already in staging,
I'll introduce the helper in this patch, together with its first users,
and use it instead of the open-coded check in the later patches of the
series too.

[...]

>> +/*
>> + * Convert a byte offset (within a SETIP/CLRIP/SETIE/CLRIE register group) to
>> + * a 32-bit word index into the hw_irqs bitmap. Each word covers 32
>> + * interrupt sources. For SOURCECFG and TARGET groups the same division also
>> + * yields the interrupt number directly, because those arrays store one 32-bit
>> + * register per source.
>> + */
>> +#define regoffset_to_word_idx(reg_val) ((reg_val) / sizeof(uint32_t))
> Also, the argument is an offset, not a register value: s/reg_val/offset/?

Agreed, it is better to use offset here.


>> [ ... 6 lines skipped ... ]
>> +static bool vaplic_source_is_active(unsigned int irqn)
>> +{
> I would add an ASSERT(irqn) here, because with irqn == 0 this would
> silently read domaincfg instead. It would also document the
> precondition.

Agree, I'll add it: nothing makes the function itself reject source 0.
In this patch irqn is derived from a target[] offset and can't be 0,
but later in the series it is also taken from a setie[] bitmap word,
where only the fact that vIRQ 0 is never reserved keeps it out.

> 
>> [ ... 13 lines skipped ... ]
> To be consistent with vaplic_target_write() and to say why the read uses
> only the shadow, I'd add a small docstring. What about:
> 
> /*
>   * Emulate a read of the shadowed target[@irqn], as the h/w register holds
>   * Xen's translated value and the guest shouldn't read it.
>   */
> 
> ...
>> +static uint32_t vaplic_target_read(const struct domain *d, unsigned int irqn)
>> +{
>> +    struct vaplic *vaplic = to_vaplic(d);
> vaplic is only used to reach sources, so it can be const:

I'd rather keep it non-const in both: sources[] is owned by the vAPLIC,
and vaplic_target_write() updates src->target and both functions take
src->lock in there. The compiler accepts const only because sources is
a pointer member, but logically the object is modified. Let me know if 
you want to insist on it, I am okay at some with suggestion too.

> 
>      const struct vaplic *vaplic = to_vaplic(d);
>> [ ... 26 lines skipped ... ]
> ...
> /*
>   * Emulate a write of @value to the shadowed target[@irqn] and, for a h/w
>   * source, of its translated value to the h/w register.
>   */

Thanks, I've taken both of your docstrings.


> 
>> +/* Emulate a write of @value to target[@irqn]. */
>> +static void vaplic_target_write(const struct domain *d, unsigned int irqn,
>> +                                uint32_t value)
>> +{
>> +    struct vaplic *vaplic = to_vaplic(d);
> Same here.
>> +    struct vimsic_state *vimsic_state;
>> +    const struct vcpu *target_vcpu;
>> +    struct vaplic_source *src;
>> +    unsigned long flags;
>> +
> vaplic_is_hw_source() already rejects irqn >= nr_virqs (and irqn == 0,
> as long as bit 0 of hw_irqs is never set), so this is fine as is. But
> _read() does the bounds check explicitly while _write() relies on the
> helper. Could both use the same pattern, so a reader doesn't have to
> check the helper to know an invalid irqn is handled?
> 

Sure. I've made vaplic_target_read() check irqn with
vaplic_is_hw_source() too, which also makes the same check in its caller
in vaplic_emulate_load() redundant, so I've dropped it there.

Later in the series, "xen/riscv: emulate target[] of virtual vAPLIC
sources" switches both to vaplic_is_assigned(), so they keep following
the same pattern.

> Moreover, I would add a comment here, e.g.:
> 
>      /* Only a h/w source is emulated so far; otherwise, ignore the write. */

Added, together with a matching one in vaplic_target_read().


>> [ ... 48 lines skipped ... ]
>> +    if ( vimsic_state->vsfile_cpu != CPU_NONE )
>> +        aplic_hw_write_reg(offsetof(struct aplic_regs, target[irqn - 1]),
>> +                           aplic_msi_target_gen(target_vcpu, value));
> So as long as there is no h/w interrupt file, the h/w target[] is not
> updated: it keeps whatever it held. In that case, the guest is free to
> setie/setipnum the source and, per AIA, "If source i is changed from
> inactive to an active mode, ... the defined subfields of target[i] obtain
> UNSPECIFIED values". That's not a value Xen chose; in practice, it's what
> the previous owner left: Xen's own hart/EIID before route_irq_to_guest(),
> or another domain's hart + guest file.
> Couldn't this lead to unattended IRQs? If so, we might want to write the
> h/w target[] register to point to something harmless, like EIID 0.
> 

Agree, it could. And not only here: as you quoted, target[i] becomes
UNSPECIFIED whenever a source is changed from inactive to an active
mode, so vaplic_sourcecfg_write() also has to write the h/w target[]
register when it activates a h/w source, from the guest's view if the
target vCPU has a h/w guest interrupt file and with something harmless
otherwise.

As for EIID 0, my understanding is that it doesn't keep the APLIC from
sending the MSI, it only guarantees that the IMSIC ignores it. So it
would still be a write on the bus, to whichever interrupt file Hart
Index and Guest Index name. Pointing it at Xen's own S-level file of a
hart it runs on keeps that write harmless, so I'm fine with using EIID 0
for such cases.

>> [ ... 6 lines skipped ... ]
>> +static uint32_t generate_auth_mask(const struct domain *currd,
>> +                                   unsigned int word_idx)
> Nit: nothing here needs the domain to be current, and the other helpers
> (vaplic_is_hw_source(), vaplic_target_read/write()) take a plain d. In Xen,
> currd is for a local variable caching current->domain, so s/currd/d/ here?

Agreed, nothing in generate_auth_mask() relies on the domain being
current; currd is right in vaplic_emulate_{load,store}(), where it 
caches curr->domain, but not as the name of the helper's parameter. I'll 
rename it to d in the next version, which also matches 
vaplic_is_hw_source() and the other helpers.


>> +{
>> +    unsigned int nr_words = DIV_ROUND_UP(currd->arch.vintc->nr_virqs,
>> +                                         sizeof(uint32_t) * BITS_PER_BYTE);
> Nit: sizeof(uint32_t) * BITS_PER_BYTE is open-coded twice in this function, and
> a later patch of the series introduces IRQS_PER_WORD and vaplic_nr_words() for
> exactly this. Could they be introduced here instead, so this patch already uses
> them?

At the moment, of this patch it won't be clear why there is a need a 
separate function but I am okay with suggestion so let's try to 
introduce them in the current patch and just re-use later.

>> [ ... 9 lines skipped ... ]
>> +    first_bit = array_index_nospec(word_idx, nr_words) *
>> +                sizeof(uint32_t) * BITS_PER_BYTE;
>> +
>> +    return currd->arch.vintc->hw_irqs[first_bit / BITS_PER_LONG] >>
>> +           (first_bit % BITS_PER_LONG);
> When none of the 32 sources this register covers is a h/w source of the
> domain, generate_auth_mask() returns 0, and the h/w is still accessed. I
> know it's harmless, but couldn't the callers return early when the mask
> is 0, and skip the h/w access? ...

>> +    }
>> +
>> +    *out = aplic_hw_read_reg(offset) & auth_mask;
> ... like:
>          *out = auth_mask ? (aplic_hw_read_reg(offset) & auth_mask) :

Agreed, and it's not only about the h/w access: aplic_hw_read_reg() and 
aplic_hw_write_reg() also take the global aplic.lock. I'll skip the h/w 
access in the next version when the mask is 0 on a load, and when 
nothing is left of the value after masking it on a store, as the 
{set,clr}i{p,e}num case already does.

>> [ ... 21 lines skipped ... ]
>> +    case APLIC_SOURCECFG_BASE ... APLIC_SOURCECFG_LAST:
>> +        /*
>> +         * Look at vaplic_emulate_store() for explanation why APLIC_DOMAINCFG
>> +         * is subtracted.
>> +         */
> Nit: vaplic_emulate_store() has the same remarks, "look at
> vaplic_emulate_load()". For readability, it would be better to keep all
> of these explanations in one place.

Agreed. I'll move the explanation of why sourcecfg[] and target[] are
indexed from APLIC_DOMAINCFG and APLIC_GENMSI to the comment above
regoffset_to_word_idx(), which already says it gives the source number 
for them, and drop the comments in both vaplic_emulate_load() and
vaplic_emulate_store():

/*
  * Convert a byte offset within a register group to a 32-bit index, either:
  * - the index of a register in a SETIP/CLRIP/SETIE/CLRIE group, each one
  *   covering 32 interrupt sources;
  * - the source number for SOURCECFG/TARGET. As there is no source 0, these
  *   are numbered from 1, the slot of source 0 being taken by domaincfg and
  *   genmsi respectively, so the offset is taken from APLIC_DOMAINCFG or
  *   APLIC_GENMSI rather than from APLIC_{SOURCECFG,TARGET}_BASE:
  *     0x0000 domaincfg        0x3000 genmsi
  *     0x0004 sourcecfg[1]     0x3004 target[1]
  *      ...                     ...
  *     0x0FFC sourcecfg[1023]  0x3FFC target[1023]
  */
#define regoffset_to_word_idx(offset) ((offset) / sizeof(uint32_t))

Does it look okay to you?

>> [ ... 71 lines skipped ... ]
>> +    case APLIC_GENMSI:
>> +    default:
>> +        gdprintk(XENLOG_WARNING, "Unhandled APLIC read at offset %#x\n",
>> +                 offset);
>> +
>> +        return false;
> 
> The region is APLIC_SIZE(0), and it has holes (e.g. 0x1000-0x1bbf,
> 0x2008-0x2fff). Those are reserved, i.e. read-only zero per AIA, as your own
> comment above says, and on v3 you agreed to do "read-only zeros instead of
> default". Here they abort, and with patch 15 that is domain_crash() ->
> arch_domain_shutdown() -> BUG_ON("unimplemented"), i.e. a guest takes the host
> down. It would be better to read zero / ignore writes in default:, and the same
> for the store side.

Agreed. In the next version, the default case of both
vaplic_emulate_load() and vaplic_emulate_store() reads zero and ignores
the write, logging it at debug level, and genmsi is handled the same way
until "xen/riscv: emulate the vAPLIC genmsi register" emulates it.


>> [ ... 3 lines skipped ... ]
>> +static bool vaplic_emulate_store(const struct vcpu *curr, paddr_t addr,
>> +                                 uint32_t value)
>> +{
>> +    const struct domain *currd = curr->domain;
>> +    struct vaplic *vaplic = to_vaplic(currd);
>> +    unsigned int offset = addr - vaplic->regs_start;
>> +
>> +    ASSERT(curr == current);
> Nit: vaplic_emulate_load() and vaplic_emulate_store() are static and only
> called from vaplic_mmio_read() and vaplic_mmio_write(), which already
> ASSERT(curr == current). Is the ASSERT() needed again here?
> 

Agreed, it's redundant: I'll drop it from vaplic_emulate_{load,store}() 
and keep it in vaplic_mmio_{read,write}() only.

>> [ ... 58 lines skipped ... ]
>> +        if ( !vaplic_is_hw_source(currd,
>> +                                  regoffset_to_word_idx(offset -
>> +                                                        APLIC_DOMAINCFG)) )
>> +            /* Interrupt not enabled, ignore it */
> Nit: the comment is misleading, this checks whether the source is a h/w
> source of the domain, not whether it is enabled. E.g.:
> 
>      /* Only a h/w source is emulated so far. */
> 
Acked.
>> [ ... 9 lines skipped ... ]
>> +        unsigned int word_idx =
>> +            regoffset_to_word_idx(offset & APLIC_SETCLR_OFFSET_MASK);
>>
> Nit: offset & APLIC_SETCLR_OFFSET_MASK isn't a bounds check: it gets the
> offset of the register within its group and relies on 128-byte aligned
> bases, which isn't obvious at the call sites. As the same expression is
> repeated five times in the aplic-imsic series, what about a helper,
> something like:
> 
> /*
>   * SET* and CLR* groups are 32 registers (128 bytes) each and start at 128-byte
>   * aligned bases, so the low 7 bits of an offset are the byte offset within its
>   * group. Masking them (offset % 128) drops the group base and gives the offset
>   * of the register within its group, for any SET* or CLR* group.
>   */


> static inline unsigned int setclr_regoffset(unsigned int offset)
> {
>      return offset & APLIC_SETCLR_OFFSET_MASK;
> }
> 
> Then the callers become:
> 
>          i = regoffset_to_word_idx(setclr_regoffset(offset));
>> [ ... 57 lines skipped ... ]
>> +    aplic_hw_write_reg(offset, value);
>> +
>> +    return true;
>> +}

Agreed. I'll add a helper in the next version, though one which returns 
the word index directly, as every caller converts the masked offset into 
one: setclr_word_idx(offset). Its comment also says that the bases are 
aligned to at least 128 bytes. Note that the mask is 0x7c rather than 
0x7f, so it isn't exactly offset % 128: it drops bits 1:0 as well, which 
doesn't matter as regoffset_to_word_idx() divides by 4 anyway.

So it will look like:

/*
  * Index of the register an offset within any SET* or CLR* group names. 
Each
  * group is 32 registers (128 bytes) starting at a base aligned to at least
  * 128 bytes, so masking with APLIC_SETCLR_OFFSET_MASK drops the base 
of the
  * group.
  */
static inline unsigned int setclr_word_idx(unsigned int offset)
{
     return regoffset_to_word_idx(offset & APLIC_SETCLR_OFFSET_MASK);
}

Does it look okay to you?

> 
> For sourcecfg[], this activates the h/w source without touching target[],
> whose content is then UNSPECIFIED (see above), while src->target still
> holds the guest's old value and is what the guest reads back. Rewrite the
> h/w target[] (from src->target, or EIID 0 if there's no file) under
> src->lock when a h/w source becomes active. Patch 39 keeps the same hole.

Pointed the same in the my reply above. So agreed on that.

> 
>> +
>>   static int __init cf_check vaplic_make_domu_dt_node(struct kernel_info *kinfo)
>>   {
>> -    struct domain *d = kinfo->bd.d;
>>       int res;
>>       void *fdt = kinfo->fdt;
>>       unsigned int msi_parent_phandle;
>>       char vaplic_name[32];
>> -    unsigned int aplic_size = APLIC_SIZE(d->max_vcpus);
>>       const __be32 reg[] = {
>>           cpu_to_be32(GUEST_APLIC_S_BASE >> 32),
>>           cpu_to_be32(GUEST_APLIC_S_BASE),
>>           cpu_to_be32(0),
>> -        cpu_to_be32(aplic_size),
>> +        cpu_to_be32(APLIC_SIZE(0)),
>>       };
>>   
>> -    BUILD_BUG_ON(APLIC_SIZE(MAX_VIRT_CPUS) > UINT_MAX);
>> -
> This hunk isn't tied to the MMIO emulation: direct delivery mode was
> never supported, so the DT has always advertised IDC structures which
> don't exist. I would move it to a separate patch, fixing the size of
> the region advertised to the guest.
> 

Agreed, I'll move it to a separate patch ahead of this one, fixing the
size of the region advertised to the guest, with a Fixes: tag. Probably 
I will send it out of this patch series as it is independent and to not 
blow up this patch series.

Thanks.

~ Oleksii

