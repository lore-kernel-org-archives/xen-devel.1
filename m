Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D161A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwNH4CrE
Received: from list by lists.xenproject.org with outflank-mailman.1548228.1722367 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRn-0001AS-9U; Thu, 24 Dec 2026 16:13:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548228.1722367; Thu, 24 Dec 2026 16:13:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRn-0001AH-4S; Thu, 24 Dec 2026 16:13:43 +0000
Received: by outflank-mailman (input) for mailman id 1548228;
 Thu, 24 Dec 2026 16:13:41 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRl-00019z-BW
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRk-00EDpe-1R
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:40 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d446d-8faa-0a2a0a5109dd-0a2a4508dd08-38
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:40 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b3-f659-0a2a45080019-d155da30bde0-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:39 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c59a1620ef2so477592466b.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:39 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:38 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128819; x=1798733619; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mq7arBk4jv9Q3UVP8XZFGErb+jG2IQws1HlQDksw1oA=;
        b=nwNH4CrE2cnd0Nwsvb1BMRT3riifivrhLE+uXs+JpWNHkBDCuyuM8oSaLuP9mxnyNX
         FVMdtP3g820TE/0G1NKFlb6VzblfA2qgaxOW8S3gDpZ24KBt7DuoL/ymsuxUEIgWsnfF
         esCuiMl3qsXVDzZ8GygAIStyILe4Q+4Yfqw6wPTRTctj1Q/ghSVwm15ob7ePQ8L9yGNi
         UTeGOxsOq5FXnCYHd4NVFmiFfNKuxrz82uhEkmvPOj8QL4hBjl1hqIsk+Qus973nXM2+
         bPUfqO36EFuxS+xVJMM0d1z20mn7nSRa4fqeXRVIdoYjlJbtw0MmmmqMW03pM10bgPdl
         fFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128819; x=1798733619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mq7arBk4jv9Q3UVP8XZFGErb+jG2IQws1HlQDksw1oA=;
        b=2pdDGT/Hloi8etDVabYQ2d2KrOulhCAypynqdz6kbodcmKxFrtaVGm4oSQfgoEEW//
         EhTSVTl1nGaSJCu5HUcAqIrTN3X9hAobRybw8SAuzMzpLPnGOV789yHr1C1Xvb7E4q7T
         C/CVgtDdF4FrL2uLfhMq5IEq44KHF5lkm0cKQv2NXc/IJFRRVuj4ByFhZefnlk0LwoOQ
         iKGr16Fz1uncLBZVUIKsanG9bdaPauS+5adLUl6XwysdoKjJPZDej4Cs7pGEpbp0tv+y
         4qwPc2mMq8sW0aSnzYf/mm+YZdRH6G0r2Cu/o0ilnciRHH+zOHHHIyoI5oVg6x8J66eA
         efzw==
X-Gm-Message-State: AB4q+uHDwcaqmxQtIKt3PYG0oYzhn5GYLxCH4OxGfh9tb6gqHSYQW4hl
	BLeava24QqFS5YYj0mQL/gDYwCXN+IsCklzSyQcTH+sYxwl1kH+TzARzXtaCZQ==
X-Gm-Gg: AZFdTZd4tuULcSxONAuKJfI9Gp9wZ4kU+8z425atTAuC/jD5WEA8WfrFxxbkH/dIf8p
	DOrheZD6WzFa/PgD2+HUfvBuVJ4p71uWQ/VmLyma7cZsjO2EezK5XASZQI04kVFt6f7tPBmUXV+
	P8IADR8TLjpyBvkyI9NcmQNrRztJLgQEffJLxPSIgxJJviXYghSvchKxpsvB0QtMhQWvifTemZH
	p/OetCYnKM69f6f1vsXIvMWWjY9gTJDAH51bmtPJzxB12zTmSCb6YwticoD0oyYZs5Zkb0xRfa8
	Uw+f+DNfQZtYBcSe9qS2yD5JzSqEKnwRlaGdDt02ZNyFU4G9us5BWU3qLSC0jEpZ3MCeesc1GHv
	nlPxP3wJr3RSHhUHAZIM1Lv4VXkDtWFXpzVM0XbrPYhplrx646fRTj2gPj7MRiMrEITgC6xnfnh
	n3IYTQMY6DyfoK3ZoVm2IQEDRnJ71wjAjppqwn9GaW6a5jEECHngo2QybM06gVu+j0SND4daW7T
	iTEifqGVEclLUX3ARAxicZ43ArP7kqnWon4WCOfI+VW2k/yNYD9Lfb5wF1bvJ18CvwABJfkZUrG
	8SE2s+Lm7exldcJ1ap5IVXey6DH7eq2et2BjNBkQp2+c4jnRtpIb5Pi8W9r0OTdWTgegey/GKOX
	E2EZO3CVt/bGLEQ==
X-Received: by 2002:a17:907:2da9:b0:c55:a4e6:a6 with SMTP id a640c23a62f3a-c59ea92f739mr588740466b.48.1798128819206;
        Thu, 24 Dec 2026 08:13:39 -0800 (PST)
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
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 00/39] [RISC-V] virtual interrupt controller (vAPLIC/vIMSIC) support
Date: Thu, 24 Dec 2026 17:12:34 +0100
Message-ID: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798128820-D694287B-0573CAC2/0/0
X-purgate-type: clean
X-purgate-size: 10593
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series adds the initial virtual interrupt controller (vINTC) support
for RISC-V guests in Xen, based on the Advanced Interrupt Architecture
(AIA): a virtual APLIC (vAPLIC) in MSI mode backed by a virtual IMSIC
(vIMSIC) using hardware guest interrupt files.

Rather than emulating APLIC in direct-delivery mode (which requires
trap-and-emulate for every interrupt and is costly), the series targets
IMSIC from the start. AIA lets a hart implement several "guest interrupt
files" (up to GEILEN), so external interrupts can be delivered to a vCPU
directly by hardware via the VGEIN field of hstatus, without a hypervisor
round-trip. Xen only has to emulate the APLIC MMIO programming interface
and route the guest's intent onto the physical MSI topology; interrupt
delivery itself stays in hardware. Interrupts of devices emulated by Xen
itself (virtual sources) are supported as well: vAPLIC keeps their state
and Xen injects their MSIs into the vCPU's guest interrupt file.

The series depends on "xen/riscv: default riscv,num-guest-ids to
riscv,num-ids" [1], sent separately.

CI tests: https://gitlab.com/xen-project/people/olkur/xen/-/pipelines/3240003531

[1] https://lore.kernel.org/xen-devel/20261223114315.65308-1-oleksii.kurochko@gmail.com/T/#u

v4: https://lore.kernel.org/xen-devel/cover.1794562488.git.oleksii.kurochko@gmail.com/
---
Changes in v5:
 - Rebase on top of current staging and [1].
 - Drop the patches which are already in staging. Drop "xen/riscv: define
   the IPRIO field of the APLIC target register" as well: nothing needs
   it after commit 3d0ea1a01f9c ("xen/riscv: simplify
   aplic_init_hw_interrupts()").
 - Drop "xen/riscv: sync with IMSIC VS-file injections on vCPU
   migration". The identity it reserved in every guest interrupt file
   could take 64 identities from a guest, made Xen panic on a platform
   whose guest interrupt files implement only 63 identities, and still
   couldn't keep a guest from ending the wait early. Xen now assumes that
   a write to an interrupt file takes effect immediately, until
   https://github.com/riscv/riscv-aia/issues/172 is clarified, and says
   so in docs/misc/riscv/booting.txt.
 - New patches:
   - "xen/riscv: don't advertise IDC structures in the vAPLIC DT node",
     split out of "xen/riscv: implement virtual APLIC MMIO emulation";
   - "xen/riscv: leave the h/w source of an IRQ released by a guest
     inactive";
   - "xen/riscv: claim the VMID before writing HGATP", split out of
     "xen/riscv: implement vCPU context switching";
   - "xen/riscv: introduce imsic_eix_isel()".
 - Rename:
   - "add guest memory read helper" to "add guest instruction read
     helper";
   - "remap interrupts to new IMSIC VS-file" to "retarget interrupt
     producers to new IMSIC VS-file";
   - "move a vCPU's guest interrupt file on its way to the guest" to
     "hook IMSIC VS-file migration into guest entry".
 - Notable fixes from the review:
   - vAPLIC: an access to a reserved offset reads as zero and ignores
     writes instead of crashing the domain, and the h/w target[] of a
     h/w source no longer keeps naming an interrupt file the guest
     doesn't own;
   - switch senvcfg and scounteren on a vCPU context switch;
   - inject an access fault into the guest when the emulated device
     rejects the access.
 - Address the comments from ML. The remaining changes are described in
   the per-patch changelogs.
---
Changes in v4:
 - Add support for virtual interrupts, i.e. interrupts of devices
   emulated by Xen (patches 36-42). Could go separately as we don't really use
   now virtual interrupts. It was tested based on Denis M's vuart framework +
   some extra patch to make it work for RISC-V.
 - Fix a race between the vCPU migration and the vCPU entering the guest
   with a stale hstatus.VGEIN: the vCPU's guest interrupt file is now
   moved by the vCPU itself right before entering the guest, rather than
   from arch_move_irqs(). See "xen/riscv: move a vCPU's guest interrupt
   file on its way to the guest" for details.
 - Reorder the series: self-contained patches are moved to the beginning
   (patches 1-6) to make them easier to merge, and vCPU bring-up now
   comes before vCPU migration.
 - Drop the patches which are already in staging.
 - Address the comments from ML.
 - The remaining changes are described in the per-patch changelogs.
---
Changes in v3:
 - Address the comments from ML.
 - New patches: "drop INSN_{16,32}BIT_MASK and report unknown instruction
   lengths", "set the domain type for 64-bit kernel images" and
   "introduce CPU_NONE" (used instead of NR_CPUS as "no CPU" marker).
 - Drop patch series dependecny as it was merged to upstream/staging.
---
Changes in v2:
 - The series has grown from 17 to 39 patches. vCPU context switching, vCPU
   migration between pCPUs and the vCPU bring-up path (continue_new_vcpu(),
   attaching an IMSIC h/w interrupt file) are now part of it to have better
   context of how things are using, together with the trap-side pieces the
   MMIO emulation depends on (faulting GPA resolution, Shtvala detection,
   instruction decoding).
 - vintc_state_{save,restore}() became vintc_ctxt_switch_{from,to}() and
   vcpu_aia_init() became imsic_vsfile_attach(); "xen/riscv: manage
   IRQ_DISABLED flag in APLIC irq enable/disable callbacks" is no longer part
   of this series. The remaining changes are described in the per-patch
   changelogs.
---

Oleksii Kurochko (39):
  xen/riscv: don't advertise IDC structures in the vAPLIC DT node
  xen/riscv: introduce device-agnostic MMIO emulation dispatch
  xen/riscv: distinguish h/w and virtual vINTC sources
  xen/riscv: implement virtual APLIC MMIO emulation
  xen/riscv: leave the h/w source of an IRQ routed to a guest inactive
  xen/riscv: leave the h/w source of an IRQ released by a guest inactive
  xen/riscv: claim the VMID before writing HGATP
  xen/riscv: implement vCPU context switching
  xen/riscv: save and restore vsiselect on vCPU context switch
  xen/riscv: introduce vintc_ctxt_switch_{from,to}()
  xen/riscv: extend exception tables with type and data fields
  xen/riscv: add guest page fault handling stub
  xen/riscv: implement trap redirection to a guest
  xen/riscv: detect Shtvala
  xen/riscv: resolve the faulting guest physical address
  xen/riscv: add guest instruction read helper
  xen/riscv: add helpers for decoding a trapped load or store
  xen/riscv: add guest load emulation for trapped MMIO accesses
  xen/riscv: add guest store emulation for trapped MMIO accesses
  xen/riscv: set the guest's XLEN explicitly in hstatus.VSXL
  xen/riscv: implement continue_new_vcpu()
  xen/riscv: add basic VGEIN management for AIA guests
  xen/riscv: map IMSIC interrupt file for vCPUs
  xen/riscv: introduce vaplic_reconfigure_target()
  xen/riscv: introduce IMSIC h/w interrupt file attaching to vcpu
  xen/riscv: wake up a descheduled vCPU on a guest external interrupt
  xen/riscv: introduce imsic_eix_isel()
  xen/riscv: implement APLIC-IMSIC-hart sync barrier for vCPU migration
  xen/riscv: introduce imsic_migrate_vcpu()
  xen/riscv: retarget interrupt producers to new IMSIC VS-file
  xen/riscv: save and clear the old IMSIC VS-file on vCPU migration
  xen/riscv: restore register state in the new IMSIC VS-file
  xen/riscv: hook IMSIC VS-file migration into guest entry
  xen/riscv: send MSIs to a vCPU's guest interrupt file
  xen/riscv: emulate the vAPLIC genmsi register
  xen/riscv: emulate vAPLIC sourcecfg[], setie[] and domaincfg.IE
  xen/riscv: emulate target[] of virtual vAPLIC sources
  xen/riscv: emulate the pending bits and MSIs of virtual vAPLIC sources
  xen/riscv: drive the line of a virtual vAPLIC source

 docs/misc/riscv/booting.txt                 |   42 +
 xen/arch/riscv/Makefile                     |    2 +
 xen/arch/riscv/aia.c                        |  191 +++
 xen/arch/riscv/aplic-priv.h                 |    3 +
 xen/arch/riscv/aplic.c                      |  139 ++-
 xen/arch/riscv/cpufeature.c                 |    1 +
 xen/arch/riscv/device.c                     |   19 +-
 xen/arch/riscv/domain-build.c               |    8 +
 xen/arch/riscv/domain.c                     |  316 ++++-
 xen/arch/riscv/emulate.c                    |  608 +++++++++
 xen/arch/riscv/entry.S                      |   87 ++
 xen/arch/riscv/extable.c                    |   48 +-
 xen/arch/riscv/guestcopy.c                  |   61 +
 xen/arch/riscv/imsic.c                      |  806 +++++++++++-
 xen/arch/riscv/include/asm/aia.h            |    7 +
 xen/arch/riscv/include/asm/aplic.h          |   33 +-
 xen/arch/riscv/include/asm/cpufeature.h     |    1 +
 xen/arch/riscv/include/asm/csr.h            |    7 +
 xen/arch/riscv/include/asm/current.h        |    4 +
 xen/arch/riscv/include/asm/domain.h         |   24 +-
 xen/arch/riscv/include/asm/emulate.h        |   10 +
 xen/arch/riscv/include/asm/extable.h        |   61 +-
 xen/arch/riscv/include/asm/gpr-num.h        |   50 +
 xen/arch/riscv/include/asm/guest_access.h   |   29 +
 xen/arch/riscv/include/asm/imsic.h          |   61 +
 xen/arch/riscv/include/asm/intc.h           |   31 +-
 xen/arch/riscv/include/asm/irq.h            |    5 +-
 xen/arch/riscv/include/asm/mmio.h           |   57 +
 xen/arch/riscv/include/asm/p2m.h            |    1 -
 xen/arch/riscv/include/asm/processor.h      |   14 +-
 xen/arch/riscv/include/asm/regs.h           |   30 +
 xen/arch/riscv/include/asm/riscv_encoding.h |   21 +-
 xen/arch/riscv/include/asm/system.h         |    3 +
 xen/arch/riscv/include/asm/traps.h          |    9 +
 xen/arch/riscv/include/asm/vaplic.h         |   66 +
 xen/arch/riscv/intc.c                       |   67 +-
 xen/arch/riscv/irq.c                        |    2 +-
 xen/arch/riscv/mmio.c                       |  194 +++
 xen/arch/riscv/p2m.c                        |  161 ++-
 xen/arch/riscv/riscv64/asm-offsets.c        |   21 +-
 xen/arch/riscv/stubs.c                      |    5 -
 xen/arch/riscv/traps.c                      |   92 +-
 xen/arch/riscv/vaplic.c                     | 1233 ++++++++++++++++++-
 43 files changed, 4506 insertions(+), 124 deletions(-)
 create mode 100644 xen/arch/riscv/emulate.c
 create mode 100644 xen/arch/riscv/include/asm/emulate.h
 create mode 100644 xen/arch/riscv/include/asm/gpr-num.h
 create mode 100644 xen/arch/riscv/include/asm/mmio.h
 create mode 100644 xen/arch/riscv/mmio.c

-- 
2.56.1


