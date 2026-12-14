Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CEA606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Q5P5HO+4
Received: from list by lists.xenproject.org with outflank-mailman.1529793.1712606 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3DA-0004XB-1k; Mon, 14 Dec 2026 10:23:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529793.1712606; Mon, 14 Dec 2026 10:23:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3D9-0004X4-VM; Mon, 14 Dec 2026 10:23:15 +0000
Received: by outflank-mailman (input) for mailman id 1529793;
 Mon, 14 Dec 2026 10:23:15 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27413dc6e000289e@swg.vates.tech>)
 id 1xd3D8-0004Wy-W1
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:23:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd3D8-00E0mg-8B
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:23:14 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27413dc6e000289e@swg.vates.tech>)
 id 6b1fc390-e002-0a2a0a5209dd-0a2a4509e488-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:23:14 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27413dc6e000289e@swg.vates.tech>)
 id 6b1fc390-be1a-0a2a45090019-b9ff1c23942f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:23:12 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27413dc6e000289e.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 10:23:08 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 8265180D9F;
 Mon, 14 Dec 2026 11:23:07 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=fkTCyu46ic7PfGW5mTyIkKcNiTRKb5+0sjzqCNRIxBo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Q5P5HO+4Qq66YBjOeLm/u6pQEjdyZA3oEtvhDjAuV0S+fRuTTb0XYhAqPhy6hNhszEnwTagEr
 nj7bBRynFSQ8B1+gdVxWIy7y2aN5jr9bPWzfLN9d/VuVHHa61z2H4eOK/UtuXSyB73k//r/2SHf
 6h+2YrXIgPY7s+OLPCtJ2RiRersJh4EJEkGLzDoCnOYZvAZYHQ/9wtbGxZnPcX5CNkCdB49TIHA
 oFKVU4cv2OtQTCThV9xbYyPesmzkARgCP4gpHocLkITe5Sz7Ht6/5w2KAUvwgIxdR/Bw998RDSH
 quIA+xVJXM0L/eO3H3LbUF1VXcbHyVEU8r8OAK3Fc6lQ==
X-Zone-Loop: c709ae52267c34844385c7bfd6311fd5ab388bc03acb
x-campaign-type: default
x-transaction-id: f0b84805-a07d-415a-9c15-dac26e6f0d52
x-swg-uid: 01-8b0f7817-6255-4e56-b6a2-833cac1c6de7
X-Mailer: Sweego
Message-ID:
 <1797243788.8631fc262581453bbf619ec5b2062170.1a27413dc6e000289e@vates.tech>
x-swg-bid: 1797243788.8631fc262581453bbf619ec5b2062170.1a27413dc6e000289e
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 09/42] xen/riscv: implement virtual APLIC MMIO
 emulation
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <bce82179-1b61-4d7e-abe1-1245f08e2ed5@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <9e6fbb0f0b4f5584ba7c71f4a84b726749267041.1794562488.git.oleksii.kurochko@gmail.com>
 <1796397425.8631fc262581453bbf619ec5b2062170.1a241a162f6000feca@vates.tech>
 <bce82179-1b61-4d7e-abe1-1245f08e2ed5@gmail.com>
Date: Mon, 14 Dec 2026 11:23:02 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797243782; l=13009;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=2RBRgC1AAdywKc4G/a4hoPiBmmCUbZvC8yDJx6XLVMU=;
 b=oAi8EtI2kUP+/pjcRSBEEkvLyPKRxwGYCE8Rsmu/hRQaeBaDnnuFFwfKImJJlxBW+gYnXmNf3
 5l61aQ214+pCLJQNZS83lvwWF6NLuiC5cqaznP9Lqye9ASkQWYzlIOg
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797243787739
X-purgate-ID: tlsNG-bad1c0/1797243794-BD0CD034-8886B732/0/0
X-purgate-type: clean
X-purgate-size: 13009
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 15:31:57+01:00, Oleksii Kurochko wrote:
> On 12/4/26 4:17 PM, Baptiste Le Duc wrote:
> 
> >> [ ... 242 lines skipped ... ]
> > I think this is a leftover from your reordering, as we don't have any
> > migration yet. ...
> 
> I will reword in the following way then:
> 
> /*
>   * The target has to name the hart whose IMSIC holds the vCPU's guest
>   * interrupt file, which is the pCPU recorded in vsfile_cpu. The caller has
>   * to hold vsfile_lock until the result is written to the h/w, so that the
>   * guest file id and that pCPU are read as a consistent pair.
>   */
> 
> Is it better now?
Yes perfect, thanks.
> 
> >> +uint32_t aplic_msi_target_gen(const struct vcpu *v, uint32_t base_val)
> > ... same here.
> 
> The ASSERT() is still needed without migration: imsic_vsfile_attach()
> sets vsfile_cpu when the vCPU first runs, which may race with a write
> to target[] from another vCPU, so the guest file id and vsfile_cpu have
> to be read under vsfile_lock as a pair.
> 
> >> +    ASSERT(vimsic_state->vsfile_cpu < NR_CPUS);
> > What about having an inline helper for that, e.g. in asm/imsic.h next to
> > vsfile_cpu:
> > 
> > static inline bool imsic_is_hw_vsfile(unsigned int vsfile_cpu)
> > {
> >      return vsfile_cpu < NR_CPUS;
> > }
> > 
> > By the end of the series, the same check is open-coded in several places.
> > It would best come with "xen/riscv: introduce per-vCPU IMSIC state",
> > which adds vsfile_cpu.
> 
> Agree, it would be better: I didn't notice that I was open-coding it in
> several places.
> 
> As "xen/riscv: introduce per-vCPU IMSIC state" is already in staging,
> I'll introduce the helper in this patch, together with its first users,
> and use it instead of the open-coded check in the later patches of the
> series too.
Ok noted, thanks.
> 
> [...]
> 
> >> +/*
> > Also, the argument is an offset, not a register value: s/reg_val/offset/?
> 
> Agreed, it is better to use offset here.
> 
> >> [ ... 6 lines skipped ... ]
> > I would add an ASSERT(irqn) here, because with irqn == 0 this would
> > silently read domaincfg instead. It would also document the
> > precondition.
> 
> Agree, I'll add it: nothing makes the function itself reject source 0.
> In this patch irqn is derived from a target[] offset and can't be 0,
> but later in the series it is also taken from a setie[] bitmap word,
> where only the fact that vIRQ 0 is never reserved keeps it out.
> 
> > To be consistent with vaplic_target_write() and to say why the read uses
> > only the shadow, I'd add a small docstring. What about:
> > 
> > /*
> >   * Emulate a read of the shadowed target[@irqn], as the h/w register holds
> >   * Xen's translated value and the guest shouldn't read it.
> >   */
> > 
> > ...
> > vaplic is only used to reach sources, so it can be const:
> 
> I'd rather keep it non-const in both: sources[] is owned by the vAPLIC,
> and vaplic_target_write() updates src->target and both functions take
> src->lock in there. The compiler accepts const only because sources is
> a pointer member, but logically the object is modified. Let me know if 
> you want to insist on it, I am okay at some with suggestion too.
No I'm okay to keep it non-const here, it makes more thanks.
> 
> >      const struct vaplic *vaplic = to_vaplic(d);
> > ...
> > /*
> >   * Emulate a write of @value to the shadowed target[@irqn] and, for a h/w
> >   * source, of its translated value to the h/w register.
> >   */
> 
> Thanks, I've taken both of your docstrings.
> 
> > Same here.
> > vaplic_is_hw_source() already rejects irqn >= nr_virqs (and irqn == 0,
> > as long as bit 0 of hw_irqs is never set), so this is fine as is. But
> > _read() does the bounds check explicitly while _write() relies on the
> > helper. Could both use the same pattern, so a reader doesn't have to
> > check the helper to know an invalid irqn is handled?
> 
> Sure. I've made vaplic_target_read() check irqn with
> vaplic_is_hw_source() too, which also makes the same check in its caller
> in vaplic_emulate_load() redundant, so I've dropped it there.
> 
> Later in the series, "xen/riscv: emulate target[] of virtual vAPLIC
> sources" switches both to vaplic_is_assigned(), so they keep following
> the same pattern.
> 
> > Moreover, I would add a comment here, e.g.:
> > 
> >      /* Only a h/w source is emulated so far; otherwise, ignore the write. */
> 
> Added, together with a matching one in vaplic_target_read().
> 
> >> [ ... 48 lines skipped ... ]
> > So as long as there is no h/w interrupt file, the h/w target[] is not
> > updated: it keeps whatever it held. In that case, the guest is free to
> > setie/setipnum the source and, per AIA, "If source i is changed from
> > inactive to an active mode, ... the defined subfields of target[i] obtain
> > UNSPECIFIED values". That's not a value Xen chose; in practice, it's what
> > the previous owner left: Xen's own hart/EIID before route_irq_to_guest(),
> > or another domain's hart + guest file.
> > Couldn't this lead to unattended IRQs? If so, we might want to write the
> > h/w target[] register to point to something harmless, like EIID 0.
> 
> Agree, it could. And not only here: as you quoted, target[i] becomes
> UNSPECIFIED whenever a source is changed from inactive to an active
> mode, so vaplic_sourcecfg_write() also has to write the h/w target[]
> register when it activates a h/w source, from the guest's view if the
> target vCPU has a h/w guest interrupt file and with something harmless
> otherwise.
> 
> As for EIID 0, my understanding is that it doesn't keep the APLIC from
> sending the MSI, it only guarantees that the IMSIC ignores it. So it
> would still be a write on the bus, to whichever interrupt file Hart
> Index and Guest Index name. Pointing it at Xen's own S-level file of a
> hart it runs on keeps that write harmless, so I'm fine with using EIID 0
> for such cases.
You're right, in such case a memory write would happen. I'm not a big
fan of that as it is unnecessary, so couldn't we, in that case where we
don't have h/w guest interrupt file AND s/w guest interrupt file (not
supported yet) clear the corresponding clrienum or clrie[k] bit to avoid
sending MSIs at all?
> 
> >> [ ... 6 lines skipped ... ]
> > Nit: nothing here needs the domain to be current, and the other helpers
> > (vaplic_is_hw_source(), vaplic_target_read/write()) take a plain d. In Xen,
> > currd is for a local variable caching current->domain, so s/currd/d/ here?
> 
> Agreed, nothing in generate_auth_mask() relies on the domain being
> current; currd is right in vaplic_emulate_{load,store}(), where it 
> caches curr->domain, but not as the name of the helper's parameter. I'll 
> rename it to d in the next version, which also matches 
> vaplic_is_hw_source() and the other helpers.
> 
> >> +{
> > Nit: sizeof(uint32_t) * BITS_PER_BYTE is open-coded twice in this function, and
> > a later patch of the series introduces IRQS_PER_WORD and vaplic_nr_words() for
> > exactly this. Could they be introduced here instead, so this patch already uses
> > them?
> 
> At the moment, of this patch it won't be clear why there is a need a 
> separate function but I am okay with suggestion so let's try to 
> introduce them in the current patch and just re-use later.
> 
> >> [ ... 9 lines skipped ... ]
> > When none of the 32 sources this register covers is a h/w source of the
> > domain, generate_auth_mask() returns 0, and the h/w is still accessed. I
> > know it's harmless, but couldn't the callers return early when the mask
> > is 0, and skip the h/w access? ...
> 
> 
> 
> >> +    }
> > ... like:
> >          *out = auth_mask ? (aplic_hw_read_reg(offset) & auth_mask) :
> 
> Agreed, and it's not only about the h/w access: aplic_hw_read_reg() and 
> aplic_hw_write_reg() also take the global aplic.lock. I'll skip the h/w 
> access in the next version when the mask is 0 on a load, and when 
> nothing is left of the value after masking it on a store, as the 
> {set,clr}i{p,e}num case already does.
> 
> >> [ ... 21 lines skipped ... ]
> > Nit: vaplic_emulate_store() has the same remarks, "look at
> > vaplic_emulate_load()". For readability, it would be better to keep all
> > of these explanations in one place.
> 
> Agreed. I'll move the explanation of why sourcecfg[] and target[] are
> indexed from APLIC_DOMAINCFG and APLIC_GENMSI to the comment above
> regoffset_to_word_idx(), which already says it gives the source number 
> for them, and drop the comments in both vaplic_emulate_load() and
> vaplic_emulate_store():
> 
> /*
>   * Convert a byte offset within a register group to a 32-bit index, either:
>   * - the index of a register in a SETIP/CLRIP/SETIE/CLRIE group, each one
>   *   covering 32 interrupt sources;
>   * - the source number for SOURCECFG/TARGET. As there is no source 0, these
>   *   are numbered from 1, the slot of source 0 being taken by domaincfg and
>   *   genmsi respectively, so the offset is taken from APLIC_DOMAINCFG or
>   *   APLIC_GENMSI rather than from APLIC_{SOURCECFG,TARGET}_BASE:
>   *     0x0000 domaincfg        0x3000 genmsi
>   *     0x0004 sourcecfg[1]     0x3004 target[1]
>   *      ...                     ...
>   *     0x0FFC sourcecfg[1023]  0x3FFC target[1023]
>   */
> #define regoffset_to_word_idx(offset) ((offset) / sizeof(uint32_t))
> 
> Does it look okay to you?
Yes it's perfect, thanks.
> 
> >> [ ... 71 lines skipped ... ]
> > 
> > The region is APLIC_SIZE(0), and it has holes (e.g. 0x1000-0x1bbf,
> > 0x2008-0x2fff). Those are reserved, i.e. read-only zero per AIA, as your own
> > comment above says, and on v3 you agreed to do "read-only zeros instead of
> > default". Here they abort, and with patch 15 that is domain_crash() ->
> > arch_domain_shutdown() -> BUG_ON("unimplemented"), i.e. a guest takes the host
> > down. It would be better to read zero / ignore writes in default:, and the same
> > for the store side.
> 
> Agreed. In the next version, the default case of both
> vaplic_emulate_load() and vaplic_emulate_store() reads zero and ignores
> the write, logging it at debug level, and genmsi is handled the same way
> until "xen/riscv: emulate the vAPLIC genmsi register" emulates it.
> 
> >> [ ... 3 lines skipped ... ]
> > Nit: vaplic_emulate_load() and vaplic_emulate_store() are static and only
> > called from vaplic_mmio_read() and vaplic_mmio_write(), which already
> > ASSERT(curr == current). Is the ASSERT() needed again here?
> 
> Agreed, it's redundant: I'll drop it from vaplic_emulate_{load,store}() 
> and keep it in vaplic_mmio_{read,write}() only.
> 
> >> [ ... 58 lines skipped ... ]
> > Nit: the comment is misleading, this checks whether the source is a h/w
> > source of the domain, not whether it is enabled. E.g.:
> > 
> >      /* Only a h/w source is emulated so far. */
> 
> Acked.
> 
> >> [ ... 9 lines skipped ... ]
> > Nit: offset & APLIC_SETCLR_OFFSET_MASK isn't a bounds check: it gets the
> > offset of the register within its group and relies on 128-byte aligned
> > bases, which isn't obvious at the call sites. As the same expression is
> > repeated five times in the aplic-imsic series, what about a helper,
> > something like:
> > 
> > /*
> >   * SET* and CLR* groups are 32 registers (128 bytes) each and start at 128-byte
> >   * aligned bases, so the low 7 bits of an offset are the byte offset within its
> >   * group. Masking them (offset % 128) drops the group base and gives the offset
> >   * of the register within its group, for any SET* or CLR* group.
> >   */
> 
> 
> > static inline unsigned int setclr_regoffset(unsigned int offset)
> > {
> >      return offset & APLIC_SETCLR_OFFSET_MASK;
> > }
> > 
> > Then the callers become:
> > 
> >          i = regoffset_to_word_idx(setclr_regoffset(offset));
> 
> Agreed. I'll add a helper in the next version, though one which returns 
> the word index directly, as every caller converts the masked offset into 
> one: setclr_word_idx(offset). Its comment also says that the bases are 
> aligned to at least 128 bytes. Note that the mask is 0x7c rather than 
> 0x7f, so it isn't exactly offset % 128: it drops bits 1:0 as well, which 
> doesn't matter as regoffset_to_word_idx() divides by 4 anyway.
> 
> So it will look like:
> 
> /*
>   * Index of the register an offset within any SET* or CLR* group names. 
> Each
>   * group is 32 registers (128 bytes) starting at a base aligned to at least
>   * 128 bytes, so masking with APLIC_SETCLR_OFFSET_MASK drops the base 
> of the
>   * group.
>   */
> static inline unsigned int setclr_word_idx(unsigned int offset)
> {
>      return regoffset_to_word_idx(offset & APLIC_SETCLR_OFFSET_MASK);
> }
> 
> Does it look okay to you?
Yes! Thanks!

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

