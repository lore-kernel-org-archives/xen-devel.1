Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F4A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kn5OTB9z
Received: from list by lists.xenproject.org with outflank-mailman.1548232.1722402 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRr-0001zj-GV; Thu, 24 Dec 2026 16:13:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548232.1722402; Thu, 24 Dec 2026 16:13:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRr-0001za-Ca; Thu, 24 Dec 2026 16:13:47 +0000
Received: by outflank-mailman (input) for mailman id 1548232;
 Thu, 24 Dec 2026 16:13:45 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRp-0001nX-Fq
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRo-00EDpe-Sb
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:44 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b8-8faa-0a2a0a5109dd-0a2a4502872e-2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:44 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b8-4900-0a2a45020019-d155da33c9e3-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:44 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so439647866b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:44 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:43 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128824; x=1798733624; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLFXh8UDGe+8fntqfZuA3jpfzT9TSGD8Dj88skV5Gw4=;
        b=kn5OTB9zCx0j4B5/1HFB0yoWeQJxb7duiKtJY3xfMrapMaSKdd1a94fI/uw/Vm6pEz
         5Tpj2CDZzGcGMJdsbnkFJ1c9gkBWjziOuSTqpyHcstxqzV2U0JyRKGl1Ix3J3B0j0zIT
         xubj+/hpzIq2k5H++TgMhCIkDB0OB7QYdlmnFPy5K+qs9jy41QZU5TYmHdx4B70kVlfT
         CFSpAFGBYIHj1qkUKOzR9r/+/A+aB8uhlSkbEoM8133Eng8vVIKocVQUHHbaxjBgc0pM
         hL44Saf07biF0bHWLxVJG/PcA/EZiyp0Gh8NH0MOydA5si3z+Www0L0H1iy8YDAqaQzP
         Pb/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128824; x=1798733624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLFXh8UDGe+8fntqfZuA3jpfzT9TSGD8Dj88skV5Gw4=;
        b=NSpXAZX84As31tIJhFns9oo9bV35z21IdEw4nE0BsCIWjmVTuHFnNMe0slDMKTWbzM
         5A8H93TJlE1Ww4snr0uZfhy7iZn4mdtrhCygxNp+79kIvYWeHwD2kQab8xdntqzkqXB/
         mJg62bsLYYRgTmh+l7Ll1YmhEt/EghFxIlSighsFISrHqX+SB7u4/tbR/QsBaHf/cCnS
         5TyviDjqK4V/wOoh5yQHlnccjUSq4Xl6i6CqeisxqzYlQ+Q4Ixh8MejOj62pBxqGMV/y
         ECNjELyuWU3IGIuA47L0oGEkpSYdBipZJdavRktYaKr9GZvf8adk5bPwyMx7jkyVn7xa
         2OZg==
X-Gm-Message-State: AB4q+uFqRaBwDMt6T7BEYPvjAmZYvwLF7I14gNJQtqXjc9Ae8dWEHtBA
	KaJGL1SHs6VcV+FJMEZr7Lt2I32hFahnOInJLsnxfF72RL/Ormnzsk5FOb8nZw==
X-Gm-Gg: AZFdTZeqCTPCgCAGa0QEj7qnGKBn2mV3px4ryQpTVHpCPbjG/NAnkllCOCqNjZ5u7lh
	OadjzyY0b4Rk25RFCJa1nH0r6jnucnZetQ473Nt5QsPMA4jH7oqqyMYae1nT/3wosoolfZCx3e7
	wjftcGaw9uLSDN22onWjySwmObWo/pA3215G6MT9OWbH6f0Obf1v1pQIHBBq7ML8eDnMZyYmYaW
	EPuoS29H+wF69xdcph8C4Umg2RGRRph9sFyIw0xWQ2GWnlAmm3Etfzrg85+7syhhnd1s4W6i36G
	POnOC/sgG2u45hUoiUtoRh8pTLKO1DfEu9TQ/SMUukfoxFn8TdI85Sf8le+x6WcPMnqerSSoop4
	mPY1cNpfQAhgJq5KtBS904DtR8HdyCHmm8vNaGwdG7aIcxxUO24S0Vh4TR7XDLZOvuVgF2Uo39/
	wMW6X3XM4v3NsAmICV0R8TkjQJTs3p70YMu5ITvQZun+DdMeWsm/fyY/GYJIQVggS+0Mg3Hazsy
	x2sKbPueXqzf+v5H42i08+qNnaSCmopwOe4H67VPtyZsjwvmV2ZBfzjWdCw7rJR5gb0jtOQ1fSX
	I2+xquhdwZ7pd1leGdBHtHGpKLcwmbasFITafY0SiPbcuqcRlD0KikZH0B2n12+BFhF2ptOy0Ap
	hHoG176fp7f3PGQ==
X-Received: by 2002:a17:907:7b85:b0:c59:df19:a9ce with SMTP id a640c23a62f3a-c59ea803c49mr634130166b.17.1798128823625;
        Thu, 24 Dec 2026 08:13:43 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Romain Caritey <Romain.Caritey@microchip.com>
Subject: [PATCH v5 04/39] xen/riscv: implement virtual APLIC MMIO emulation
Date: Thu, 24 Dec 2026 17:12:38 +0100
Message-ID: <bac944d6ad9a6d545b6f01f64c8238e5381691e5.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798128824-3238B6C6-5D889077/0/0
X-purgate-type: clean
X-purgate-size: 44433
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Guests running under Xen program interrupt routing by writing to APLIC
MMIO registers. Xen must intercept these accesses to enforce interrupt
isolation between domains and to translate guest routing intent into the
underlying physical MSI topology.

Only the h/w (passed-through) sources of a domain, the ones a h/w IRQ is
routed to (see vintc->hw_irqs), are emulated, by passing the accesses to
their registers through to the physical APLIC. A virtual source has
nothing in the h/w, so it reads as zero and ignores writes, like a
source which isn't assigned to the domain.

Register the vAPLIC range with the MMIO dispatch and emulate the accesses:
 - reads and writes are masked with the domain's h/w sources, so that a
   guest can neither observe nor affect interrupts it does not own;
 - target registers are shadowed per source, so that a guest reads back
   what it wrote, or zero while the source is inactive, as target[i] is
   then read-only zero. Of a value written, only Hart Index and EIID are
   kept: Guest Index is read-only zero, as a guest's harts don't
   implement the H extension, and bit 11 is reserved. The h/w register
   instead gets the hart index and guest interrupt file of the pCPU the
   target vCPU's interrupt file lives on, as the APLIC uses these fields
   directly to compute the MSI address. As long as the target vCPU has
   no h/w guest interrupt file, only the shadow copy is updated;
 - vAPLIC is a leaf interrupt domain, so a source can't be delegated: a
   write to sourcecfg[] with D (bit 10) set zeroes the whole register,
   as the AIA spec requires for a leaf domain;
 - the registers a supervisor-level domain with domaincfg.BE hardwired
   to 0 doesn't implement, i.e. the MSI address configuration ones and
   setipnum_be, read as zero and ignore writes, as the AIA spec makes
   the bytes of a register which isn't implemented read-only zero;
 - only MSI delivery mode is emulated, so domaincfg.DM is hardwired to 1
   and the region holds no IDC structures;
 - domaincfg.IE isn't honoured: the h/w forwards the MSIs of the h/w
   sources whatever its value is. Linux as a guest sets IE before it
   enables any source and never clears it, so a write may set IE, but
   not clear it. This is temporary: honouring IE needs the guest's view
   of the enable bits of the h/w sources to be kept, which is left to a
   separate patch.

Co-developed-by: Romain Caritey <Romain.Caritey@microchip.com>
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
The state of virtual sources, which devices emulated by Xen need, isn't
emulated here. It is introduced at the end of this series, by
"xen/riscv: emulate vAPLIC sourcecfg[], setie[] and domaincfg.IE",
"xen/riscv: emulate target[] of virtual vAPLIC sources",
"xen/riscv: emulate the pending bits and MSIs of virtual vAPLIC
sources" and "xen/riscv: drive the line of a virtual vAPLIC source".

All the patches connected to virtual interrupts support for vAPLIC/vIMSIC
were tested on [1]. This branch is based on Denis M's framework which should
be soon sent to ML. Note that in [1] RISC-V is only draft version and
it has been ported in a quick way just to verify virtual interrupts are
working.

[1] https://gitlab.com/xen-project/people/olkur/xen/-/tree/riscv-vuart-support-wip?ref_type=heads
---
Changes in v5:
- Word the comment above aplic_msi_target_gen() without referring to a
  vCPU migration, which doesn't exist at this point of the series: say
  instead that the target has to name the pCPU recorded in vsfile_cpu.
  Why v->processor can't be used is explained by "xen/riscv: introduce
  vaplic_reconfigure_target()".
- Introduce imsic_is_hw_vsfile() in asm/imsic.h, next to vsfile_cpu, and
  use it instead of open-coding the check of vsfile_cpu.
- Shorten the comment above vaplic_is_hw_source().
- Reword the comment above regoffset_to_word_idx() and rename its
  parameter to offset, as it is an offset rather than a register value.
- Assert in vaplic_source_is_active() that irqn isn't 0, which would
  read domaincfg instead of a sourcecfg[] register.
- Describe in the comments above vaplic_target_read() and
  vaplic_target_write() that target[] is read from the shadow copy, and
  that a write goes to it and, for a h/w source, translated to the h/w
  register.
- Check irqn in vaplic_target_read() with vaplic_is_hw_source(), as
  vaplic_target_write() does, instead of open-coding a bounds check and
  having the caller check it too.
- Add a comment on why vaplic_target_{read,write}() ignore a source
  which isn't a h/w one.
- Don't leave the h/w target[] register of a h/w source as it is when
  there is no guest interrupt file to point it at, or when the source is
  activated, which leaves it UNSPECIFIED: it may name an interrupt file
  the guest doesn't own. Point it at a dummy target with EIID 0 instead,
  through the new aplic_msi_target_none(), unless it can be written from
  the guest's view.
- Name the domain parameter of generate_auth_mask() d rather than currd,
  as nothing in it needs the domain to be the current one.
- Introduce IRQS_PER_WORD and vaplic_nr_words() here, instead of in
  "xen/riscv: emulate vAPLIC sourcecfg[], setie[] and domaincfg.IE", and
  use them in generate_auth_mask() instead of open-coding
  sizeof(uint32_t) * BITS_PER_BYTE.
- Don't access the h/w setip[], clrip[], setie[] or clrie[] register on a
  read when none of the sources it covers is a h/w source of the domain,
  nor on a write when nothing is left of the value once masked, as the
  {set,clr}i{p,e}num case already does: aplic_hw_{read,write}_reg() take
  the global APLIC lock.
- Explain why sourcecfg[] and target[] are indexed from APLIC_DOMAINCFG
  and APLIC_GENMSI once, above regoffset_to_word_idx(), instead of in
  both vaplic_emulate_load() and vaplic_emulate_store() with each one
  referring to the other.
- Make an access to a reserved offset of the region read as zero and
  ignore the write, as the AIA spec requires, instead of failing it,
  which gets the domain crashed and currently, as arch_domain_shutdown()
  isn't implemented, the host. Handle genmsi the same way until it is
  emulated.
- Drop ASSERT(curr == current) from vaplic_emulate_{load,store}(): their
  only callers, vaplic_mmio_{read,write}(), already assert it.
- Replace the comment saying that a write to sourcecfg[] of a source
  which isn't a h/w one is ignored as its interrupt isn't enabled, which
  isn't what is checked, by one saying that only a h/w source is emulated.
- Add setclr_word_idx() for the index of the register an offset within
  a SET* or CLR* group names, instead of open-coding
  regoffset_to_word_idx(offset & APLIC_SETCLR_OFFSET_MASK).
- Move the change of the size of the region advertised in the DT, and
  the rename of the parameter of APLIC_SIZE(), to "xen/riscv: don't
  advertise IDC structures in the vAPLIC DT node".
- Assert in vaplic_hw_target_write() that the caller holds the lock of
  the source and that IRQs are disabled.
---
Changes in v4:
- Turn AUTH_IRQ_BIT() into a function, vaplic_is_hw_source(), as it
  now tells whether a source is a h/w one.
- Emulate only the h/w sources of the domain, the ones in
  vintc->hw_irqs: a virtual source reads as zero and ignores writes.
- Zero sourcecfg[] on a write with D set, as the AIA spec requires for a
  leaf domain, instead of crashing the domain, and log it at debug level.
  Drop APLIC_SOURCECFG_WMASK, as SM is then the only field a write may
  change.
- Emulate a read of sourcecfg[] instead of crashing the domain on it: a
  h/w source reads the h/w register, which a write goes to, and any other
  source reads as zero.
- Make mmsiaddrcfg, mmsiaddrcfgh, smsiaddrcfg, smsiaddrcfgh and
  setipnum_be read-only zero instead of crashing the domain on an access
  to them, and add APLIC_MMSICFGADDR{,H} and APLIC_SETIPNUM_BE.
- Make Guest Index of a target register read-only zero and drop the
  reserved bit 11, keeping Hart Index and EIID of the value written,
  instead of ignoring a write with a non-zero Guest Index as a whole.
- Sort <xen/sched.h> before <xen/sections.h>.
- Drop inline from generate_auth_mask().
- Compute the register offset as addr - regs_start: masking addr with
  APLIC_CTRL_REGION_OFFSET_MASK aliased the accesses beyond the first
  16 KiB onto its registers and relied on GUEST_APLIC_S_BASE being
  16 KiB aligned. Drop APLIC_CTRL_REGION_OFFSET_MASK.
- Hardwire domaincfg.DM to 1, as only MSI delivery mode is emulated, and
  drop the handling of a target register write in direct delivery mode.
- Let a write to domaincfg set IE, but not clear it, as IE isn't
  honoured.
- Size the vAPLIC region with no IDC structures, as an interrupt domain
  which supports only MSI delivery mode needs none, and rename the
  parameter of APLIC_SIZE() to nr_idcs to make that clear.
- Make target[i] read-only zero while source i is inactive.
- Use array_index_nospec() for the guest-controlled indexes into
  hw_irqs[] and sources[] after they are bounds-checked.
- Add a comment on why the writes passed through to the h/w can affect
  only the h/w sources of the domain.
- Drop the comment claiming that the value read is zero-extended to the
  guest register width: it is the load emulation which extends it, as the
  instruction requires.
- Constify target_vcpu in the target register emulation.
- Put the arguments of the "Unhandled APLIC write" message on one line.
- Rename the vCPU parameter of vaplic_mmio_{read,write}() to curr, as it
  is always current.
- Drop the "VAPLIC:" prefix of the gdprintk() messages in
  vaplic_mmio_{read,write}() and add a blank line before the return
  following them.
- Add a TODO comment about genmsi, which isn't emulated yet.
- Don't claim in the comment on writing the h/w target register that the
  stored copy reaches the h/w later, as nothing in this patch does that.
- Update the commit message for the changes above.
- Move the definitions of APLIC_TARGET_IPRIO{,_DEFAULT}, and the
  switch of aplic_init_hw_interrupts() to them, to a separate patch.
- Emulate a write to target[] in vaplic_target_write() instead of in
  vaplic_emulate_store(), and drop the comments repeating the code or
  struct vaplic_source.
- Read target[] under the lock of the source, so that a write is seen
  only once the h/w register follows it.
- Move aplic_hart_index() and the APLIC_xMSICFGADDR_PPN_* macros to
  "xen/riscv: build the target hart index via aplic_hart_index()", which
  now comes first.
---
Changes in v3:
- sourcecfg store emulation: mask the guest value with the new
  APLIC_SOURCECFG_WMASK (D and SM are the only implemented fields, all the
  other bits are reserved and read as zero) instead of rejecting the write
  when the value is above APLIC_SOURCECFG_SM_LEVEL_LOW. The dropped check
  compared the whole value against 7 rather than the SM field, so a legal
  SM with anything set in the reserved bits 9:3 was rejected. SM is WARL
  and vAPLIC keeps no shadow copy of sourcecfg[], so a reserved SM value
  is left to the h/w to normalize; add a TODO covering what will have to be
  emulated here once sourcecfg[] is shadowed.
- Introduce APLIC_SOURCECFG_WMASK in asm/aplic.h.
- target store emulation: reword the comment about a non-zero guest index
  to say that such a write is illegal and is therefore ignored as a whole,
  that the shadow copy keeps the zero it was allocated with, and that
  aplic_msi_target_gen() overwrites the field with vcpu_guest_file_id()
  anyway. Drop the now-redundant "Ignore such writes ..." comment.
- s/aplic_hart_field/aplic_hart_index/ (and the local variable with it):
  the value is the APLIC "Hart Index", not a field of it.
- Clarify the MSI target address documentation above aplic_hart_index():
  name the Guest Index in the address formula, say that the APLIC computes
  the MSI target address itself in MSI delivery mode, and label the two
  parts of the 14-bit Hart Index field as g and h to match the surrounding
  text.
- Don't add the MSI target address scheme diagram to asm/imsic.h: it
  would duplicate the one documented above aplic_hart_index().
- Fix the comment on APLIC_TARGET_IPRIO: the field exists when the target
  is in direct delivery mode (domaincfg.DM = 0), not "in DM mode".
- Rearrange the case blocks of vaplic_emulate_load() and
  vaplic_emulate_store() primarily by register offset: APLIC_DOMAINCFG
  comes first and APLIC_SOURCECFG handling directly follows it; the
  set/clr-num registers are also listed in offset order. No functional
  change.
- Rename the first parameter of aplic_msi_target_gen() from target_vcpu
  to v.
- Use a const-qualified pointer in aplic_hw_read_reg()'s cast to match
  readl()'s prototype.
- Put APLIC_xMSICFGADDR_PPN_HHX_MASK(), APLIC_xMSICFGADDR_PPN_LHX_MASK()
  and APLIC_xMSICFGADDR_PPN_LHX_SHIFT() on a single line each.
- Use gdprintk() instead of dprintk() for guest-triggered messages in
  vaplic.c and drop the redundant "is passed" from the word_idx message.
- Call domain_vaplic_deinit() in both failure paths of
  domain_vaplic_init() instead of open-coding the clean-up.
- aplic_msi_target_gen() takes the hart index from the pCPU the vCPU's
  interrupt file lives on (vsfile_cpu) instead of v->processor, which may
  already name the new pCPU while the vCPU is being migrated. Callers
  have to hold vsfile_lock until the value is written to the h/w, which
  the vAPLIC target write path now does.
- A target register write for a vCPU which has no h/w guest interrupt file
  yet (its vsfile_cpu is CPU_NONE) only updates the stored copy; the h/w
  register isn't programmed, as there is neither a hart nor a guest
  interrupt file to point it at. Add a TODO about s/w guest interrupt
  files, for which the h/w register will have to be written too.
- Turn vaplic_regs.target[] into vaplic_regs.sources[], an array of
  struct vaplic_source holding the guest's view of the target register
  together with a per-source lock which keeps the stored copy and the h/w
  target register updated as a pair. Document how many elements it holds
  and why index 0 is unused.
- Drop the emulation of target register writes in direct delivery mode:
  such writes are ignored with a one-time warning. Resolve the target
  vCPU only in the MSI delivery mode path, where it is used.
---
Changes in v2:
 - Shadow the guest-written target registers in a per-domain array and
   serve reads of APLIC_TARGET_* from it: the hardware register holds the
   value produced by aplic_msi_target_gen() (physical hart field, VS-file
   id), so reading it back would expose the host layout and return
   something the guest never wrote. A non-zero guest index is dropped with
   a one-time warning instead of being echoed back.
 - aplic_hart_field(): take a CPU id instead of a hartid and derive both
   the group and the hart index from msi->base_addr + msi->offset - the
   hart index bits are a part of that offset, so the hartid can't be used
   as the hart index. Add APLIC_xMSICFGADDR_PPN_LHX_{MASK,SHIFT} for that.
 - Document the IMSIC MSI target address layout and the APLIC hart index
   packing above aplic_hart_field(), and correct the corresponding diagram
   in asm/imsic.h.
 - Drop the mask parameter of aplic_hw_read_reg() and apply the
   authorization mask in vaplic_emulate_load() instead.
 - vaplic_emulate_{load,store}(): return bool instead of int, rename v/d to
   curr/currd and add ASSERT(curr == current).
 - Use domain_vcpu() instead of open-coded d->vcpu[] indexing when
   resolving the target hart index.
 - s/APLIC_REG_OFFSET_MASK/APLIC_CTRL_REGION_OFFSET_MASK/.
 - Update store emulation handling for target register to be able to deal
   with target format in both cases (MSI and Direct).
 - Update store emulation handling of domaincfg. There is no need to force
   DM/IE mode here (it will be forced/checked on Xen irq handler side).
 - Rename APLIC_DEFAULT_PRIORITY and move to aplic.h as default prioity
   value is used in vaplic code too now.
---
---
 xen/arch/riscv/aplic-priv.h         |   3 +
 xen/arch/riscv/aplic.c              |  59 +++
 xen/arch/riscv/include/asm/aplic.h  |  24 +-
 xen/arch/riscv/include/asm/imsic.h  |   5 +
 xen/arch/riscv/include/asm/vaplic.h |  19 +
 xen/arch/riscv/vaplic.c             | 559 +++++++++++++++++++++++++++-
 6 files changed, 665 insertions(+), 4 deletions(-)

diff --git a/xen/arch/riscv/aplic-priv.h b/xen/arch/riscv/aplic-priv.h
index 009020c83fb9..4b852fb78172 100644
--- a/xen/arch/riscv/aplic-priv.h
+++ b/xen/arch/riscv/aplic-priv.h
@@ -47,4 +47,7 @@ struct aplic_priv {
  */
 extern unsigned int guest_aplic_num_sources;
 
+uint32_t aplic_msi_target_gen(const struct vcpu *v, uint32_t base_val);
+uint32_t aplic_msi_target_none(void);
+
 #endif /* RISCV_APLIC_PRIV_H */
diff --git a/xen/arch/riscv/aplic.c b/xen/arch/riscv/aplic.c
index 8d54ebe31647..3b90f0a4fba7 100644
--- a/xen/arch/riscv/aplic.c
+++ b/xen/arch/riscv/aplic.c
@@ -15,6 +15,7 @@
 #include <xen/init.h>
 #include <xen/irq.h>
 #include <xen/mm.h>
+#include <xen/sched.h>
 #include <xen/sections.h>
 #include <xen/spinlock.h>
 #include <xen/types.h>
@@ -125,6 +126,64 @@ static unsigned long aplic_hart_index(unsigned int cpu)
     return (g << lhxw) | h;
 }
 
+/*
+ * The target has to name the hart whose IMSIC holds the vCPU's guest
+ * interrupt file, which is the pCPU recorded in vsfile_cpu. The caller has
+ * to hold vsfile_lock until the result is written to the h/w, so that the
+ * guest file id and that pCPU are read as a consistent pair.
+ */
+uint32_t aplic_msi_target_gen(const struct vcpu *v, uint32_t base_val)
+{
+    const struct vimsic_state *vimsic_state = v->arch.vimsic_state;
+    unsigned int guest_id = vcpu_guest_file_id(v);
+    unsigned long hart_index;
+
+    ASSERT(rw_is_locked(&vimsic_state->vsfile_lock));
+    ASSERT(imsic_is_hw_vsfile(vimsic_state->vsfile_cpu));
+
+    hart_index = aplic_hart_index(vimsic_state->vsfile_cpu);
+
+    base_val &= APLIC_TARGET_EIID;
+    base_val |= MASK_INSR(guest_id, APLIC_TARGET_GUEST_IDX);
+    base_val |= MASK_INSR(hart_index, APLIC_TARGET_HART_IDX);
+
+    return base_val;
+}
+
+/* Dummy target: valid write to Xen's S-file, but IMSIC drops EIID 0. */
+uint32_t aplic_msi_target_none(void)
+{
+    ASSERT(aplic_msi_mode());
+
+    return MASK_INSR(aplic_hart_index(smp_processor_id()),
+                     APLIC_TARGET_HART_IDX);
+}
+
+uint32_t aplic_hw_read_reg(unsigned int offset)
+{
+    unsigned long flags;
+    uint32_t val;
+
+    ASSERT((offset < aplic.size) && IS_ALIGNED(offset, sizeof(uint32_t)));
+
+    spin_lock_irqsave(&aplic.lock, flags);
+    val = readl((const volatile void __iomem *)aplic.regs + offset);
+    spin_unlock_irqrestore(&aplic.lock, flags);
+
+    return val;
+}
+
+void aplic_hw_write_reg(unsigned int offset, uint32_t value)
+{
+    unsigned long flags;
+
+    ASSERT((offset < aplic.size) && IS_ALIGNED(offset, sizeof(uint32_t)));
+
+    spin_lock_irqsave(&aplic.lock, flags);
+    writel(value, (volatile void __iomem *)aplic.regs + offset);
+    spin_unlock_irqrestore(&aplic.lock, flags);
+}
+
 static void __init aplic_init_hw_interrupts(void)
 {
     unsigned int i;
diff --git a/xen/arch/riscv/include/asm/aplic.h b/xen/arch/riscv/include/asm/aplic.h
index d7aa2bf89277..6a1f19944365 100644
--- a/xen/arch/riscv/include/asm/aplic.h
+++ b/xen/arch/riscv/include/asm/aplic.h
@@ -27,8 +27,6 @@
  * Blocks of related constants are sorted by register offset.
  */
 
-#define APLIC_CTRL_REGION_OFFSET_MASK       0x3fff
-
 #define APLIC_DOMAINCFG                     0x0000
 /*
  * domaincfg read-only fields (AIA spec):
@@ -39,6 +37,13 @@
 #define  APLIC_DOMAINCFG_IE             BIT(8, U)
 #define  APLIC_DOMAINCFG_DM             BIT(2, U)
 #define  APLIC_DOMAINCFG_BE             BIT(0, U)
+/*
+ * The bits a write may change. DM is WARL and hardwired to 1 as only MSI
+ * delivery mode is emulated. Everything else, including the read-only zero
+ * bit 7 and the reserved bits, has to read back as zero, and BE is WARL and
+ * hardwired to 0 as Xen is little-endian only.
+ */
+#define  APLIC_DOMAINCFG_WMASK          APLIC_DOMAINCFG_IE
 
 #define APLIC_SOURCECFG_BASE            0x0004
 #define APLIC_SOURCECFG_LAST            0x0ffc
@@ -59,6 +64,8 @@
 #define   APLIC_SOURCECFG_SM_LEVEL_HIGH 0x6
 #define   APLIC_SOURCECFG_SM_LEVEL_LOW  0x7
 
+#define APLIC_MMSICFGADDR               0x1bc0
+#define APLIC_MMSICFGADDRH              0x1bc4
 #define APLIC_SMSICFGADDR               0x1bc8
 #define APLIC_SMSICFGADDRH              0x1bcc
 
@@ -79,6 +86,7 @@
 #define APLIC_CLRIENUM                  0x1fdc
 
 #define APLIC_SETIPNUM_LE               0x2000
+#define APLIC_SETIPNUM_BE               0x2004
 
 #define APLIC_GENMSI                    0x3000
 
@@ -97,6 +105,15 @@
 #define APLIC_SIZE(nr_idcs) \
     (APLIC_MIN_SIZE + APLIC_SIZE_ALIGN(APLIC_IDC_SIZE * (nr_idcs)))
 
+/*
+ * Using setip is fine here, as all SET* and CLR* register groups consist of 32
+ * registers and therefore have identical sizes.
+ *
+ * Lowest 2 bits are always zero for SET* and CLR* registers.
+ */
+#define APLIC_SETCLR_OFFSET_MASK \
+    (sizeof_field(struct aplic_regs, setip) - sizeof(uint32_t))
+
 #define APLIC_xMSICFGADDR_PPN_SHIFT IMSIC_MMIO_PAGE_SHIFT
 
 #define APLIC_xMSICFGADDR_PPN_HHX_MASK(hhxw) (BIT(hhxw, UL) - 1)
@@ -149,4 +166,7 @@ struct aplic_regs {
     uint32_t target[1023];      /* 0x3004 */
 };
 
+uint32_t aplic_hw_read_reg(unsigned int offset);
+void aplic_hw_write_reg(unsigned int offset, uint32_t value);
+
 #endif /* RISCV_APLIC_H */
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index 96249556c40c..b01756614d51 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -77,6 +77,11 @@ struct vimsic_state {
     unsigned int vsfile_cpu;
 };
 
+static inline bool imsic_is_hw_vsfile(unsigned int vsfile_cpu)
+{
+    return vsfile_cpu < NR_CPUS;
+}
+
 struct dt_device_node;
 struct kernel_info;
 struct vcpu;
diff --git a/xen/arch/riscv/include/asm/vaplic.h b/xen/arch/riscv/include/asm/vaplic.h
index dcbe0d59a886..9a121904a346 100644
--- a/xen/arch/riscv/include/asm/vaplic.h
+++ b/xen/arch/riscv/include/asm/vaplic.h
@@ -11,6 +11,7 @@
 #define RISCV_VAPLIC_H
 
 #include <xen/kernel.h>
+#include <xen/spinlock.h>
 #include <xen/types.h>
 
 #include <asm/intc.h>
@@ -19,13 +20,31 @@ struct domain;
 
 #define to_vaplic(d) container_of((d)->arch.vintc, struct vaplic, vintc)
 
+/* State of one vAPLIC interrupt source. */
+struct vaplic_source {
+    /* Protects target together with the h/w target register of the source. */
+    spinlock_t lock;
+
+    /* Guest's view of the APLIC target register. */
+    uint32_t target;
+};
+
 struct vaplic_regs {
     uint32_t domaincfg;
+
+    /*
+     * Indexed by source number. The array holds d->arch.vintc->nr_virqs
+     * elements; sources[0] is unused as APLIC interrupt sources start from 1.
+     */
+    struct vaplic_source *sources;
 };
 
 struct vaplic {
     struct vintc vintc;
     struct vaplic_regs regs;
+
+    paddr_t regs_start;
+    unsigned int regs_size;
 };
 
 int domain_vaplic_init(struct domain *d);
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index 317093a1f7f8..57e3853518b5 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -11,12 +11,14 @@
 #include <xen/errno.h>
 #include <xen/fdt-kernel.h>
 #include <xen/libfdt/libfdt.h>
+#include <xen/nospec.h>
 #include <xen/sched.h>
 #include <xen/xvmalloc.h>
 
 #include <asm/aia.h>
 #include <asm/imsic.h>
 #include <asm/intc.h>
+#include <asm/mmio.h>
 #include <asm/vaplic.h>
 
 #include "aplic-priv.h"
@@ -27,6 +29,476 @@ unsigned int __ro_after_init guest_aplic_num_sources;
 
 #define FDT_VAPLIC_INT_CELLS 2
 
+/*
+ * Only sources with a h/w IRQ routed to the domain (see vintc.hw_irqs) are
+ * backed by the h/w. Virtual sources aren't emulated yet: they read as zero
+ * and ignore writes, like sources not assigned to the domain.
+ */
+static bool vaplic_is_hw_source(const struct domain *d, unsigned int irqn)
+{
+    const struct vintc *vintc = d->arch.vintc;
+
+    return (irqn < vintc->nr_virqs) &&
+           test_bit(array_index_nospec(irqn, vintc->nr_virqs),
+                    vintc->hw_irqs);
+}
+
+/*
+ * Convert a byte offset within a register group to a 32-bit index, either:
+ * - the index of a register in a SETIP/CLRIP/SETIE/CLRIE group, each one
+ *   covering 32 interrupt sources;
+ * - the source number for SOURCECFG/TARGET. As there is no source 0, these
+ *   are numbered from 1, the slot of source 0 being taken by domaincfg and
+ *   genmsi respectively, so the offset is taken from APLIC_DOMAINCFG or
+ *   APLIC_GENMSI rather than from APLIC_{SOURCECFG,TARGET}_BASE:
+ *     0x0000 domaincfg        0x3000 genmsi
+ *     0x0004 sourcecfg[1]     0x3004 target[1]
+ *      ...                     ...
+ *     0x0FFC sourcecfg[1023]  0x3FFC target[1023]
+ */
+#define regoffset_to_word_idx(offset) ((offset) / sizeof(uint32_t))
+
+/* Number of interrupt sources covered by a SETIP/CLRIP/SETIE/CLRIE word. */
+#define IRQS_PER_WORD 32U
+
+/*
+ * Index of the register an offset within any SET* or CLR* group names. Each
+ * group is 32 registers (128 bytes) starting at a base aligned to at least
+ * 128 bytes, so masking with APLIC_SETCLR_OFFSET_MASK drops the base of the
+ * group.
+ */
+static inline unsigned int setclr_word_idx(unsigned int offset)
+{
+    return regoffset_to_word_idx(offset & APLIC_SETCLR_OFFSET_MASK);
+}
+
+/*
+ * vAPLIC keeps no shadow copy of sourcecfg[], and a guest's writes to it go
+ * straight to the h/w register, so it is the h/w register which tells whether
+ * a source is active.
+ */
+static bool vaplic_source_is_active(unsigned int irqn)
+{
+    uint32_t sourcecfg;
+
+    ASSERT(irqn);
+
+    sourcecfg = aplic_hw_read_reg(APLIC_SOURCECFG_BASE +
+                                  (irqn - 1) * sizeof(uint32_t));
+
+    /*
+     * A source is inactive if it is delegated to a child domain (D = 1), in
+     * which case the low bits hold the Child Index rather than SM, or if it
+     * isn't delegated and SM is Inactive.
+     */
+    return !(sourcecfg & APLIC_SOURCECFG_D) &&
+           (MASK_EXTR(sourcecfg, APLIC_SOURCECFG_SM) !=
+            APLIC_SOURCECFG_SM_INACTIVE);
+}
+
+/*
+ * Emulate a read of the shadowed target[@irqn], as the h/w register holds
+ * Xen's translated value and the guest shouldn't read it.
+ */
+static uint32_t vaplic_target_read(const struct domain *d, unsigned int irqn)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    struct vaplic_source *src;
+    unsigned long flags;
+    uint32_t val = 0;
+
+    /* Only a h/w source is emulated so far; any other reads as zero. */
+    if ( !vaplic_is_hw_source(d, irqn) )
+        return 0;
+
+    irqn = array_index_nospec(irqn, vaplic->vintc.nr_virqs);
+    src = &vaplic->regs.sources[irqn];
+
+    /*
+     * src->lock makes the read atomic as a whole, against a write to
+     * target[] which changes both this copy and the h/w register.
+     */
+    spin_lock_irqsave(&src->lock, flags);
+
+    /* target[i] is read-only zero while source i is inactive. */
+    if ( vaplic_source_is_active(irqn) )
+        val = src->target;
+
+    spin_unlock_irqrestore(&src->lock, flags);
+
+    return val;
+}
+
+/*
+ * Write the h/w target[@irqn] of h/w source @irqn of @d from @target, the
+ * guest's view of it. The caller holds the lock of the source.
+ *
+ * With no vCPU named by @target, or no h/w guest interrupt file of it to point
+ * the register at, the register gets the dummy target rather than keeping
+ * whatever it held, which could name an interrupt file of Xen or of another
+ * domain.
+ */
+static void vaplic_hw_target_write(const struct domain *d, unsigned int irqn,
+                                   uint32_t target)
+{
+    const struct vcpu *v = domain_vcpu(d, MASK_EXTR(target,
+                                                    APLIC_TARGET_HART_IDX));
+    unsigned int offset = offsetof(struct aplic_regs, target[irqn - 1]);
+    struct vimsic_state *vimsic_state;
+
+    ASSERT(spin_is_locked(&to_vaplic(d)->regs.sources[irqn].lock));
+
+    if ( !v )
+    {
+        aplic_hw_write_reg(offset, aplic_msi_target_none());
+
+        return;
+    }
+
+    vimsic_state = v->arch.vimsic_state;
+
+    /* IRQs are already off under the caller's lock of the source. */
+    ASSERT(!local_irq_is_enabled());
+    read_lock(&vimsic_state->vsfile_lock);
+
+    /*
+     * TODO: a vCPU using a s/w guest interrupt file still needs its MSIs, so
+     * the register will have to point at a file Xen receives them in.
+     */
+    aplic_hw_write_reg(offset,
+                       imsic_is_hw_vsfile(vimsic_state->vsfile_cpu)
+                       ? aplic_msi_target_gen(v, target)
+                       : aplic_msi_target_none());
+
+    read_unlock(&vimsic_state->vsfile_lock);
+}
+
+/*
+ * Emulate a write of @value to the shadowed target[@irqn] and, for a h/w
+ * source, of its translated value to the h/w register.
+ */
+static void vaplic_target_write(const struct domain *d, unsigned int irqn,
+                                uint32_t value)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    const struct vcpu *target_vcpu;
+    struct vaplic_source *src;
+    unsigned long flags;
+
+    /* Only a h/w source is emulated so far; otherwise, ignore the write. */
+    if ( !vaplic_is_hw_source(d, irqn) )
+        return;
+
+    irqn = array_index_nospec(irqn, d->arch.vintc->nr_virqs);
+
+    /* target[i] is read-only zero while source i is inactive. */
+    if ( !vaplic_source_is_active(irqn) )
+        return;
+
+    target_vcpu = domain_vcpu(d, MASK_EXTR(value, APLIC_TARGET_HART_IDX));
+    if ( !target_vcpu )
+    {
+        gdprintk(XENLOG_ERR, "Invalid vCPU id in target register\n");
+
+        return;
+    }
+
+    /*
+     * Guest Index names an interrupt file of a nested guest, and the AIA
+     * spec makes it read-only zero unless the domain's harts implement the
+     * H extension, which a guest's harts don't. Bit 11 is reserved and reads
+     * as zero, so only Hart Index and EIID are kept.
+     * What ends up in the h/w register is Xen's own value anyway:
+     * aplic_msi_target_gen() takes only EIID from it.
+     */
+    value &= APLIC_TARGET_HART_IDX | APLIC_TARGET_EIID;
+
+    src = &vaplic->regs.sources[irqn];
+
+    spin_lock_irqsave(&src->lock, flags);
+
+    write_atomic(&src->target, value);
+    vaplic_hw_target_write(d, irqn, value);
+
+    spin_unlock_irqrestore(&src->lock, flags);
+}
+
+/* Write @value to the h/w sourcecfg[@irqn] of h/w source @irqn of @d. */
+static void vaplic_hw_sourcecfg_write(const struct domain *d,
+                                      unsigned int irqn, uint32_t value)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    struct vaplic_source *src;
+    unsigned long flags;
+
+    irqn = array_index_nospec(irqn, d->arch.vintc->nr_virqs);
+    src = &vaplic->regs.sources[irqn];
+
+    /* Keeps a write to target[] from racing with the rewrite below. */
+    spin_lock_irqsave(&src->lock, flags);
+
+    aplic_hw_write_reg(offsetof(struct aplic_regs, sourcecfg[irqn - 1]),
+                       value);
+
+    /*
+     * Activating a source leaves target[i] stale/UNSPECIFIED: it may still
+     * name an interrupt file the guest doesn't own, so rewrite it.
+     */
+    if ( vaplic_source_is_active(irqn) )
+        vaplic_hw_target_write(d, irqn, src->target);
+
+    spin_unlock_irqrestore(&src->lock, flags);
+}
+
+/* Number of setie[] words covering the sources of @d. */
+static unsigned int vaplic_nr_words(const struct domain *d)
+{
+    return DIV_ROUND_UP(d->arch.vintc->nr_virqs, IRQS_PER_WORD);
+}
+
+static uint32_t generate_auth_mask(const struct domain *d,
+                                   unsigned int word_idx)
+{
+    unsigned int nr_words = vaplic_nr_words(d);
+    unsigned int first_bit;
+
+    if ( word_idx >= nr_words )
+    {
+        gdprintk(XENLOG_DEBUG, "incorrect word_idx(%u)\n", word_idx);
+
+        return 0;
+    }
+
+    first_bit = array_index_nospec(word_idx, nr_words) * IRQS_PER_WORD;
+
+    return d->arch.vintc->hw_irqs[first_bit / BITS_PER_LONG] >>
+           (first_bit % BITS_PER_LONG);
+}
+
+static bool vaplic_emulate_load(const struct vcpu *curr, paddr_t addr,
+                                uint32_t *out)
+{
+    const struct domain *currd = curr->domain;
+    const struct vaplic *vaplic = to_vaplic(currd);
+    const unsigned int offset = addr - vaplic->regs_start;
+    uint32_t auth_mask;
+    unsigned int i;
+
+    switch ( offset )
+    {
+    case APLIC_DOMAINCFG:
+        *out = vaplic->regs.domaincfg;
+
+        return true;
+
+    case APLIC_SOURCECFG_BASE ... APLIC_SOURCECFG_LAST:
+        i = regoffset_to_word_idx(offset - APLIC_DOMAINCFG);
+        *out = vaplic_is_hw_source(currd, i) ? aplic_hw_read_reg(offset) : 0;
+
+        return true;
+
+    case APLIC_SETIP_BASE ... APLIC_SETIP_LAST:
+    case APLIC_CLRIP_BASE ... APLIC_CLRIP_LAST:
+    case APLIC_SETIE_BASE ... APLIC_SETIE_LAST:
+        i = setclr_word_idx(offset);
+        auth_mask = generate_auth_mask(currd, i);
+
+        break;
+
+    case APLIC_SETIPNUM:
+    case APLIC_CLRIPNUM:
+    case APLIC_SETIENUM:
+    case APLIC_CLRIE_BASE ... APLIC_CLRIE_LAST:
+    case APLIC_CLRIENUM:
+    case APLIC_SETIPNUM_LE:
+        /*
+         * Based on the RISC-V AIA spec a read of these registers
+         * always returns zero
+         */
+        *out = 0;
+
+        return true;
+
+    /*
+     * vAPLIC is a supervisor-level domain with BE hardwired to 0, and such
+     * a domain doesn't implement these registers: the MSI address
+     * configuration ones exist in machine-level domains only, and
+     * setipnum_be isn't needed by a little-endian only domain. Bytes of a
+     * register which isn't implemented are read-only zero, like other
+     * reserved bytes.
+     */
+    case APLIC_MMSICFGADDR:
+    case APLIC_MMSICFGADDRH:
+    case APLIC_SMSICFGADDR:
+    case APLIC_SMSICFGADDRH:
+    case APLIC_SETIPNUM_BE:
+        *out = 0;
+
+        return true;
+
+    case APLIC_TARGET_BASE ... APLIC_TARGET_LAST:
+        i = regoffset_to_word_idx(offset - APLIC_GENMSI);
+
+        *out = vaplic_target_read(currd, i);
+
+        return true;
+
+    /*
+     * TODO: emulate genmsi. A write to it has to send an extempore MSI to
+     * the target vCPU, which a guest typically waits for. Until then, genmsi
+     * is handled like the reserved rest of the region, which leaves such a
+     * guest, and only it, waiting forever.
+     */
+    case APLIC_GENMSI:
+    /*
+     * The rest of the region is reserved, and reserved bytes are read-only
+     * zero.
+     */
+    default:
+        gdprintk(XENLOG_DEBUG, "Read of reserved APLIC offset %#x\n",
+                 offset);
+        *out = 0;
+
+        return true;
+    }
+
+    *out = auth_mask ? aplic_hw_read_reg(offset) & auth_mask : 0;
+
+    return true;
+}
+
+static bool vaplic_emulate_store(const struct vcpu *curr, paddr_t addr,
+                                 uint32_t value)
+{
+    const struct domain *currd = curr->domain;
+    struct vaplic *vaplic = to_vaplic(currd);
+    unsigned int offset = addr - vaplic->regs_start;
+    unsigned int i;
+
+    switch ( offset )
+    {
+    case APLIC_DOMAINCFG:
+        /*
+         * TODO: domaincfg.IE isn't honoured: the h/w forwards the MSIs of the
+         * h/w sources whatever its value is. Linux as a guest sets IE before
+         * it enables any source and never clears it, so a write may set IE,
+         * but not clear it.
+         */
+        vaplic->regs.domaincfg |= value & APLIC_DOMAINCFG_WMASK;
+
+        return true;
+
+    case APLIC_SOURCECFG_BASE ... APLIC_SOURCECFG_LAST:
+        /*
+         * vAPLIC is a leaf domain: it has no child domain a source could be
+         * delegated to. With D = 1, the low bits of the value would hold a
+         * Child Index rather than SM, and for a leaf domain the AIA spec
+         * makes such a write set the entire register to zero instead.
+         */
+        if ( value & APLIC_SOURCECFG_D )
+        {
+            gdprintk(XENLOG_DEBUG,
+                     "sourcecfg write with D set at offset %#x, zeroing it\n",
+                     offset);
+
+            value = 0;
+        }
+
+        /*
+         * SM is the only field left, the other bits are reserved and read as
+         * zero, so ignore what a guest writes to them.
+         */
+        value &= APLIC_SOURCECFG_SM;
+
+        /*
+         * SM is WARL, so the reserved values 0x2 and 0x3 need no handling
+         * here: vAPLIC keeps no shadow copy of sourcecfg[], the value is
+         * written straight to the h/w register and is read back from it, so
+         * it is the h/w which substitutes a legal value for an illegal one.
+         *
+         * TODO: when vAPLIC starts to shadow sourcecfg[], the WARL behaviour
+         * will have to be emulated here instead, e.g.:
+         *   if ( value == 0x2 || value == 0x3 )
+         *       value = APLIC_SOURCECFG_SM_INACTIVE;
+         */
+
+        i = regoffset_to_word_idx(offset - APLIC_DOMAINCFG);
+        /* Only a h/w source is emulated so far; otherwise, ignore the write. */
+        if ( !vaplic_is_hw_source(currd, i) )
+            return true;
+
+        vaplic_hw_sourcecfg_write(currd, i, value);
+
+        return true;
+
+    case APLIC_SETIP_BASE ... APLIC_SETIP_LAST:
+    case APLIC_CLRIP_BASE ... APLIC_CLRIP_LAST:
+    case APLIC_SETIE_BASE ... APLIC_SETIE_LAST:
+    case APLIC_CLRIE_BASE ... APLIC_CLRIE_LAST:
+    {
+        unsigned int word_idx = setclr_word_idx(offset);
+
+        value &= generate_auth_mask(currd, word_idx);
+
+        if ( !value )
+            return true;
+
+        break;
+    }
+
+    case APLIC_SETIPNUM:
+    case APLIC_CLRIPNUM:
+    case APLIC_SETIENUM:
+    case APLIC_CLRIENUM:
+    case APLIC_SETIPNUM_LE:
+        if ( !value || !vaplic_is_hw_source(currd, value) )
+            return true;
+
+        break;
+
+    /* Not implemented by vAPLIC, see vaplic_emulate_load(). */
+    case APLIC_MMSICFGADDR:
+    case APLIC_MMSICFGADDRH:
+    case APLIC_SMSICFGADDR:
+    case APLIC_SMSICFGADDRH:
+    case APLIC_SETIPNUM_BE:
+        return true;
+
+    case APLIC_TARGET_BASE ... APLIC_TARGET_LAST:
+        vaplic_target_write(currd,
+                            regoffset_to_word_idx(offset - APLIC_GENMSI),
+                            value);
+
+        return true;
+
+    /* TODO: emulate genmsi, see vaplic_emulate_load(). */
+    case APLIC_GENMSI:
+    /* Reserved: writes are ignored. */
+    default:
+        gdprintk(XENLOG_DEBUG,
+                 "Write to reserved APLIC offset %#x ignored (value %#x)\n",
+                 offset, value);
+
+        return true;
+    }
+
+    /*
+     * What is left is passed through to the h/w, which can affect only the
+     * h/w sources of currd:
+     *  - setip, clrip, setie and clrie are write-1-to-set/clear, and the
+     *    value was masked with currd's h/w sources above, so the bits of
+     *    the other sources are written as 0, which leaves them untouched;
+     *  - {set,clr}i{p,e}num, setipnum_le and sourcecfg[] name one source,
+     *    which was checked above to be a h/w source of currd.
+     * route_irq_to_guest() never assigns a source to more than one domain,
+     * or to both a domain and Xen, and as virq == pirq, no translation is
+     * needed either.
+     */
+    aplic_hw_write_reg(offset, value);
+
+    return true;
+}
+
 static int __init cf_check vaplic_make_domu_dt_node(struct kernel_info *kinfo)
 {
     int res;
@@ -91,6 +563,57 @@ static const struct vintc_init_ops __initconstrel init_ops = {
     .make_domu_dt_node = vaplic_make_domu_dt_node,
 };
 
+static enum io_state cf_check vaplic_mmio_read(struct vcpu *curr,
+                                               mmio_info_t *info)
+{
+    uint32_t val;
+
+    ASSERT(curr == current);
+
+    if ( info->len != sizeof(uint32_t) ||
+         !IS_ALIGNED(info->gpa, sizeof(uint32_t)) )
+    {
+        gdprintk(XENLOG_DEBUG,
+                 "unaligned/wrong-width read gpa=%"PRIpaddr" len=%u\n",
+                 info->gpa, info->len);
+
+        return IO_ABORT;
+    }
+
+    if ( !vaplic_emulate_load(curr, info->gpa, &val) )
+        return IO_ABORT;
+
+    info->data = val;
+
+    return IO_HANDLED;
+}
+
+static enum io_state cf_check vaplic_mmio_write(struct vcpu *curr,
+                                                const mmio_info_t *info)
+{
+    ASSERT(curr == current);
+
+    if ( info->len != sizeof(uint32_t) ||
+         !IS_ALIGNED(info->gpa, sizeof(uint32_t)) )
+    {
+        gdprintk(XENLOG_DEBUG,
+                 "unaligned/wrong-width write gpa=%"PRIpaddr" len=%u\n",
+                 info->gpa, info->len);
+
+        return IO_ABORT;
+    }
+
+    if ( !vaplic_emulate_store(curr, info->gpa, info->data) )
+        return IO_ABORT;
+
+    return IO_HANDLED;
+}
+
+static const struct mmio_handler_ops vaplic_mmio_ops = {
+    .read  = vaplic_mmio_read,
+    .write = vaplic_mmio_write,
+};
+
 static const struct vintc_ops vintc_ops = {
     .vcpu_init = vcpu_imsic_init,
     .vcpu_deinit = vcpu_imsic_deinit,
@@ -99,6 +622,8 @@ static const struct vintc_ops vintc_ops = {
 int domain_vaplic_init(struct domain *d)
 {
     struct vaplic *vaplic = xvzalloc(struct vaplic);
+    unsigned int i;
+    int rc;
 
     if ( !vaplic )
         return -ENOMEM;
@@ -107,7 +632,7 @@ int domain_vaplic_init(struct domain *d)
     d->arch.vintc->ops = &vintc_ops;
     d->arch.vintc->init_ops = &init_ops;
 
-    vaplic->regs.domaincfg = APLIC_DOMAINCFG_RO;
+    vaplic->regs.domaincfg = APLIC_DOMAINCFG_RO | APLIC_DOMAINCFG_DM;
 
     /*
      * APLIC source 0 is reserved; sources are numbered
@@ -119,7 +644,36 @@ int domain_vaplic_init(struct domain *d)
      */
     d->arch.vintc->nr_virqs = guest_aplic_num_sources + 1;
 
-    return 0;
+    /* Slot 0 is unused: APLIC source numbering starts at 1 (see used_irqs). */
+    vaplic->regs.sources = xvzalloc_array(struct vaplic_source,
+                                          d->arch.vintc->nr_virqs);
+    if ( !vaplic->regs.sources )
+    {
+        domain_vaplic_deinit(d);
+
+        return -ENOMEM;
+    }
+
+    for ( i = 0; i < d->arch.vintc->nr_virqs; i++ )
+        spin_lock_init(&vaplic->regs.sources[i].lock);
+
+    vaplic->regs_start = GUEST_APLIC_S_BASE;
+    /*
+     * IDC structures are used only in direct delivery mode, so the control
+     * region of vAPLIC, which supports MSI delivery mode only, holds none.
+     *
+     * TODO: should direct delivery mode ever be supported, the region will
+     * have to hold an IDC structure per vCPU, i.e. be APLIC_SIZE(d->max_vcpus)
+     * here and in vaplic_make_domu_dt_node().
+     */
+    vaplic->regs_size = APLIC_SIZE(0);
+
+    rc = register_mmio_handler(d, &vaplic_mmio_ops,
+                               vaplic->regs_start, vaplic->regs_size);
+    if ( rc )
+        domain_vaplic_deinit(d);
+
+    return rc;
 }
 
 void domain_vaplic_deinit(struct domain *d)
@@ -131,5 +685,6 @@ void domain_vaplic_deinit(struct domain *d)
 
     vaplic = to_vaplic(d);
     d->arch.vintc = NULL;
+    xvfree(vaplic->regs.sources);
     xvfree(vaplic);
 }
-- 
2.56.1


