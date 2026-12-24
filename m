Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EED606A320
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hil3VSe6
Received: from list by lists.xenproject.org with outflank-mailman.1548296.1722672 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSl-0004hy-Tu; Thu, 24 Dec 2026 16:14:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548296.1722672; Thu, 24 Dec 2026 16:14:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSj-0004ZP-TQ; Thu, 24 Dec 2026 16:14:41 +0000
Received: by outflank-mailman (input) for mailman id 1548296;
 Thu, 24 Dec 2026 16:14:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSJ-0007O3-FP
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSI-00AOIO-M9
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:14 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44ca-2eae-0a2a0a5409dd-0a2a4504aafe-18
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:14 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d6-b57f-0a2a45040019-d155da2ad893-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:14 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c59b602888cso457673966b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:14 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:13 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128854; x=1798733654; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sW/RbKUMz3Nd6qxB5wsUtCvk2XQXbO2PWU22wHeL5sc=;
        b=hil3VSe63hOyLcuWeI7DDtC/rT+caiwYPy/OermzWNm6JaKRnjkk1/MOXvLaerFVR2
         XU1JHM+XomPsmHMS1MfOHBByPTMWwELIQsjTsfe1tZizCtsaRmEWSae3swdfBxLEwrpO
         Tn2J6RG4wF7DgLn0hq/pgE0QlIjOJ7RSZ3Ypx5dBK2ypTd8jKBuPOkmlpnHlxX0QYdRM
         tcDwPvSoQON388nAXGadVCpQHW5wwcNtnafu+rl883q9qY+XbedohxpXtctxsKL+oOPQ
         KnrZh9yMZeHXTe1RzzdqxZtYcAbSR8vbC72W02oL36HP4XEcj5c+YPpEivBrPcGhYwWM
         KXSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128854; x=1798733654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sW/RbKUMz3Nd6qxB5wsUtCvk2XQXbO2PWU22wHeL5sc=;
        b=2RnMhADagy3kP816cnlvwTMtprlj+0roywBjky6qA7uEz3rY8L/nSK2HtdhTGqZKcz
         SxjvXhhVcHFb+XcZ3gNPCAXRx/9TQQbm5GIkvlqe6xLRmHyAP+ohVUBYAJrcpA5II+OA
         4gGSUklX1Xz4OsjleqYnjS+mlz81iBEZGhZsKTYzXdGrkX2Z4y+BBA1rPB86vFLUVISY
         ZgO2ZdnRmndJhP1mVFhYTo7QKSEzSmW39EPzcBcc9gT9ZQLqrDFpQpR7ansMxjka0A/I
         TKctJ+wZBzI0sWZjsEjuo8AMVgbmUJ7eVOyayM5+E58Wr+as8ZbJNJVojWScF6rQbdKd
         9uaw==
X-Gm-Message-State: AB4q+uEFSNtuXbTsxA1jGJ2awmLRIjjaLlpd702wkq01ISaLLHxaXqKR
	Ug/3pmeIrVD3krLKWG4YFiWK9Qzrk7WXe7gCGK1yDeMAR6E+yB63lEet1N5ndw==
X-Gm-Gg: AZFdTZce4C8CN97HAhwHLGhE3DgbAJ9XUwdwcPqvQg5miKZwHV77l6lEupIINYNhuu+
	iYw322RkSXqnp7UNCYzFV34CWXP3jGTFHJ10f20M7AB4eDahUwcqRRizA34TR7kQcaB1YHDSlY9
	deXNnHiEUcUz9m+XI0EUM7skjOqcdGjkj3AmMc3ZgqQLwqugIDIKN2k0E67cZupHZ+g1A1pbHca
	MLR0etyF1WgarPaC6Gu7qq+8vDbHPvLNKMRvplPRvaOxMmIU0y0/cpnP777mENFkSWETrzkqmrG
	hp3NbVTOIyyr/YpD4tNEpP3af7BLDLLTX/ZxS0yeOFG2mbxpuKH5TMDCP0R5okkarT37eJ1DYxq
	fZspmE12CQIn0RPNnYSJ7xy/oXnyS0plgwoqtiBgicVf0SXcBOUN6Sbg46ZdHVn76+47p5jsmnz
	47sxtGKWzLwEFYv2gNBorSkgvmva3ZeheopCFLSQ4awowuHsd6GQ36IMrvfCYSnv+rDZMtC+/Li
	Aw+k145Clg6JshApOvR2UNcZ2QZAavTT9sDUv9x2LaYJOicf08tabz4OTxGKeoHi8c5LG5tbGwu
	SZBM5H28hN/YV+Ph+nLSZZrArOx9DA8nsTPVOJtC7Ef3dX/bk1YfdLEHhpxqTyIJiToxEx7SOiO
	YXElzCjs0H87Xmg==
X-Received: by 2002:a17:907:3f17:b0:c56:beaf:13d7 with SMTP id a640c23a62f3a-c59ea8254c2mr606201066b.29.1798128853784;
        Thu, 24 Dec 2026 08:14:13 -0800 (PST)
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
Subject: [PATCH v5 36/39] xen/riscv: emulate vAPLIC sourcecfg[], setie[] and domaincfg.IE
Date: Thu, 24 Dec 2026 17:13:10 +0100
Message-ID: <3e1e3ec3982558a1cd4cd4dfa396f2f94dd8c0ef.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798128854-C3CC7B50-5162F8B4/0/0
X-purgate-type: clean
X-purgate-size: 29591
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So far, vAPLIC has kept no state of an interrupt source but its
target[]. The guest's domaincfg.IE could be set, but not cleared, as
nothing could honour IE = 0: the h/w forwards the MSIs of a h/w source
straight to the guest's interrupt file, whatever the guest's IE is.

So keep the guest's view of sourcecfg[] and of the enable bits of both
kinds of source, following the AIA spec for MSI delivery mode. Reads of
them no longer access the h/w: the guest's view of sourcecfg[] starts
inactive, as does the h/w register of a h/w source, which
intc_route_irq_to_guest() leaves inactive, and every write which may
change a h/w register keeps the guest's view in step with it.

With the enable bits kept in regs.ie[], the guest's domaincfg.IE can be
honoured for the h/w sources. The h/w domaincfg.IE can't be used for
that, as it is shared with the sources of Xen and of other domains, so
while the guest's IE is 0, the h/w enable bits of its h/w sources are
kept clear, and they are restored from regs.ie[] once IE is set again.
What becomes pending meanwhile stays pending in the h/w, which forwards
it once the enable bit is restored. At its reset value of 0, IE needs
those bits to be clear, and they are, as a h/w source starts inactive.
So let a write clear IE.

The pending bits and target[] of a virtual source aren't emulated here,
and neither is sending its MSIs: what they need from the registers
emulated here is left as TODOs.

Factor vaplic_bitmap_word() out of generate_auth_mask(), renamed to
vaplic_hw_sources(), to get the word of the virtual sources as well.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Follow the shorter wording of the comment above vaplic_is_hw_source()
   in "xen/riscv: implement virtual APLIC MMIO emulation".
 - Don't reword the comment above regoffset_to_word_idx() any more:
   "xen/riscv: implement virtual APLIC MMIO emulation" no longer refers
   to the hw_irqs bitmap there.
 - Rewrite the h/w target[] register of a h/w source in
   vaplic_sourcecfg_write() when the source is activated, in place of
   vaplic_hw_sourcecfg_write(), which "xen/riscv: implement virtual APLIC
   MMIO emulation" now adds for the write of sourcecfg[] it passes
   through to the h/w.
 - IRQS_PER_WORD and vaplic_nr_words() are now introduced by "xen/riscv:
   implement virtual APLIC MMIO emulation".
 - Use setclr_word_idx(), now introduced by "xen/riscv: implement
   virtual APLIC MMIO emulation".
---
Changes in v4:
 - New patch.
---
---
 xen/arch/riscv/include/asm/vaplic.h |  28 +-
 xen/arch/riscv/vaplic.c             | 490 +++++++++++++++++++++-------
 2 files changed, 406 insertions(+), 112 deletions(-)

diff --git a/xen/arch/riscv/include/asm/vaplic.h b/xen/arch/riscv/include/asm/vaplic.h
index 360ad3021751..e2e4611f69c2 100644
--- a/xen/arch/riscv/include/asm/vaplic.h
+++ b/xen/arch/riscv/include/asm/vaplic.h
@@ -23,11 +23,22 @@ struct vcpu;
 
 /* State of one vAPLIC interrupt source. */
 struct vaplic_source {
-    /* Protects target together with the h/w target register of the source. */
+    /*
+     * Protects target and sourcecfg, together with the corresponding h/w
+     * registers of a h/w source.
+     */
     spinlock_t lock;
 
     /* Guest's view of the APLIC target register. */
     uint32_t target;
+
+    /*
+     * sourcecfg register as the guest sees it:
+     *  - for a virtual source, this is the only place it is kept;
+     *  - for a h/w source, it is a copy of the h/w register, which only the
+     *    guest changes.
+     */
+    uint32_t sourcecfg;
 };
 
 struct vaplic_regs {
@@ -36,6 +47,15 @@ struct vaplic_regs {
     /* Register to generate an extempore MSI. */
     uint32_t genmsi;
 
+    /*
+     * Interrupt-enable bits as the guest sees them, a word per 32 sources:
+     *  - for a virtual source, this is the only place its bit is kept;
+     *  - for a h/w source, it is a copy of the h/w bit, which only the guest
+     *    changes. While domaincfg.IE is 0, the h/w bit is kept clear and the
+     *    guest's view is kept here only.
+     */
+    uint32_t *ie;
+
     /*
      * Indexed by source number. The array holds d->arch.vintc->nr_virqs
      * elements; sources[0] is unused as APLIC interrupt sources start from 1.
@@ -47,7 +67,11 @@ struct vaplic {
     struct vintc vintc;
     struct vaplic_regs regs;
 
-    /* Protects access to the vAPLIC registers. */
+    /*
+     * Protects access to the vAPLIC registers. A vaplic_source.lock, where
+     * needed too, is taken first, to avoid an ABBA deadlock (see
+     * vaplic_sourcecfg_write()).
+     */
     spinlock_t lock;
 
     paddr_t regs_start;
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index 9bff3a942bc9..e48bc910ffb8 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -31,8 +31,17 @@ unsigned int __ro_after_init guest_aplic_num_sources;
 
 /*
  * Only sources with a h/w IRQ routed to the domain (see vintc.hw_irqs) are
- * backed by the h/w. Virtual sources aren't emulated yet: they read as zero
- * and ignore writes, like sources not assigned to the domain.
+ * backed by the h/w. Of the registers of virtual sources, only sourcecfg[]
+ * and the enable bits are emulated yet: the others read as zero and ignore
+ * writes, like those of sources not assigned to the domain.
+ *
+ * A write passed through to the h/w can thus affect only the h/w sources of
+ * the domain: a write to setip[], clrip[], setie[] or clrie[] is masked
+ * with them, which leaves the bits of the other sources at 0, i.e. untouched,
+ * and {set,clr}ipnum, setipnum_le and sourcecfg[] name a source checked to
+ * be one of them. route_irq_to_guest() never assigns a source to more than
+ * one domain, or to both a domain and Xen, and as virq == pirq, no
+ * translation is needed either.
  */
 static bool vaplic_is_hw_source(const struct domain *d, unsigned int irqn)
 {
@@ -43,6 +52,16 @@ static bool vaplic_is_hw_source(const struct domain *d, unsigned int irqn)
                     vintc->hw_irqs);
 }
 
+/* Whether source @irqn is assigned to @d, be it a h/w or a virtual one. */
+static bool vaplic_is_assigned(const struct domain *d, unsigned int irqn)
+{
+    const struct vintc *vintc = d->arch.vintc;
+
+    return (irqn < vintc->nr_virqs) &&
+           test_bit(array_index_nospec(irqn, vintc->nr_virqs),
+                    vintc->used_irqs);
+}
+
 /*
  * Convert a byte offset within a register group to a 32-bit index, either:
  * - the index of a register in a SETIP/CLRIP/SETIE/CLRIE group, each one
@@ -73,27 +92,26 @@ static inline unsigned int setclr_word_idx(unsigned int offset)
 }
 
 /*
- * vAPLIC keeps no shadow copy of sourcecfg[], and a guest's writes to it go
- * straight to the h/w register, so it is the h/w register which tells whether
- * a source is active.
+ * Whether source @irqn of @d is active, as the guest's view of its
+ * sourcecfg[] says. For a h/w source, that is what the h/w register reads.
  */
-static bool vaplic_source_is_active(unsigned int irqn)
+static bool vaplic_source_is_active(const struct domain *d, unsigned int irqn)
 {
+    const struct vaplic *vaplic = to_vaplic(d);
     uint32_t sourcecfg;
 
     ASSERT(irqn);
 
-    sourcecfg = aplic_hw_read_reg(APLIC_SOURCECFG_BASE +
-                                  (irqn - 1) * sizeof(uint32_t));
+    sourcecfg = read_atomic(&vaplic->regs.sources[irqn].sourcecfg);
 
     /*
-     * A source is inactive if it is delegated to a child domain (D = 1), in
-     * which case the low bits hold the Child Index rather than SM, or if it
-     * isn't delegated and SM is Inactive.
+     * vAPLIC is a leaf domain: a write with D set zeroes the register (see
+     * vaplic_sourcecfg_write()).
      */
-    return !(sourcecfg & APLIC_SOURCECFG_D) &&
-           (MASK_EXTR(sourcecfg, APLIC_SOURCECFG_SM) !=
-            APLIC_SOURCECFG_SM_INACTIVE);
+    ASSERT(!(sourcecfg & APLIC_SOURCECFG_D));
+
+    return MASK_EXTR(sourcecfg, APLIC_SOURCECFG_SM) !=
+           APLIC_SOURCECFG_SM_INACTIVE;
 }
 
 /*
@@ -121,7 +139,7 @@ static uint32_t vaplic_target_read(const struct domain *d, unsigned int irqn)
     spin_lock_irqsave(&src->lock, flags);
 
     /* target[i] is read-only zero while source i is inactive. */
-    if ( vaplic_source_is_active(irqn) )
+    if ( vaplic_source_is_active(d, irqn) )
         val = src->target;
 
     spin_unlock_irqrestore(&src->lock, flags);
@@ -193,7 +211,7 @@ static void vaplic_target_write(const struct domain *d, unsigned int irqn,
     irqn = array_index_nospec(irqn, d->arch.vintc->nr_virqs);
 
     /* target[i] is read-only zero while source i is inactive. */
-    if ( !vaplic_source_is_active(irqn) )
+    if ( !vaplic_source_is_active(d, irqn) )
         return;
 
     target_vcpu = domain_vcpu(d, MASK_EXTR(value, APLIC_TARGET_HART_IDX));
@@ -224,33 +242,6 @@ static void vaplic_target_write(const struct domain *d, unsigned int irqn,
     spin_unlock_irqrestore(&src->lock, flags);
 }
 
-/* Write @value to the h/w sourcecfg[@irqn] of h/w source @irqn of @d. */
-static void vaplic_hw_sourcecfg_write(const struct domain *d,
-                                      unsigned int irqn, uint32_t value)
-{
-    struct vaplic *vaplic = to_vaplic(d);
-    struct vaplic_source *src;
-    unsigned long flags;
-
-    irqn = array_index_nospec(irqn, d->arch.vintc->nr_virqs);
-    src = &vaplic->regs.sources[irqn];
-
-    /* Keeps a write to target[] from racing with the rewrite below. */
-    spin_lock_irqsave(&src->lock, flags);
-
-    aplic_hw_write_reg(offsetof(struct aplic_regs, sourcecfg[irqn - 1]),
-                       value);
-
-    /*
-     * Activating a source leaves target[i] stale/UNSPECIFIED: it may still
-     * name an interrupt file the guest doesn't own, so rewrite it.
-     */
-    if ( vaplic_source_is_active(irqn) )
-        vaplic_hw_target_write(d, irqn, src->target);
-
-    spin_unlock_irqrestore(&src->lock, flags);
-}
-
 /* Decode the target vCPU from a TARGET snapshot (NULL if none). */
 static struct vcpu *vaplic_target_decode_vcpu(const struct domain *d,
                                               uint32_t target)
@@ -317,7 +308,9 @@ static unsigned int vaplic_nr_words(const struct domain *d)
     return DIV_ROUND_UP(d->arch.vintc->nr_virqs, IRQS_PER_WORD);
 }
 
-static uint32_t generate_auth_mask(const struct domain *d,
+/* Word @word_idx, in the setie[] layout, of @bitmap of @d's sources. */
+static uint32_t vaplic_bitmap_word(const struct domain *d,
+                                   const unsigned long *bitmap,
                                    unsigned int word_idx)
 {
     unsigned int nr_words = vaplic_nr_words(d);
@@ -332,8 +325,305 @@ static uint32_t generate_auth_mask(const struct domain *d,
 
     first_bit = array_index_nospec(word_idx, nr_words) * IRQS_PER_WORD;
 
-    return d->arch.vintc->hw_irqs[first_bit / BITS_PER_LONG] >>
-           (first_bit % BITS_PER_LONG);
+    return bitmap[first_bit / BITS_PER_LONG] >> (first_bit % BITS_PER_LONG);
+}
+
+/* The h/w sources of @d in word @word_idx, in the setie[] layout. */
+static uint32_t vaplic_hw_sources(const struct domain *d,
+                                  unsigned int word_idx)
+{
+    return vaplic_bitmap_word(d, d->arch.vintc->hw_irqs, word_idx);
+}
+
+/* The virtual sources of @d in word @word_idx, in the setie[] layout. */
+static uint32_t vaplic_virtual_sources(const struct domain *d,
+                                       unsigned int word_idx)
+{
+    return vaplic_bitmap_word(d, d->arch.vintc->used_irqs, word_idx) &
+           ~vaplic_bitmap_word(d, d->arch.vintc->hw_irqs, word_idx);
+}
+
+/* The bits of @mask, a subset of setie[@word_idx], of the active sources. */
+static uint32_t vaplic_active_sources(const struct domain *d,
+                                      unsigned int word_idx, uint32_t mask)
+{
+    uint32_t active = 0;
+
+    for_each_set_bit ( bit, mask )
+        if ( vaplic_source_is_active(d, word_idx * IRQS_PER_WORD + bit) )
+            active |= BIT(bit, U);
+
+    return active;
+}
+
+/* Emulate a read of sourcecfg[@irqn]. */
+static uint32_t vaplic_sourcecfg_read(const struct domain *d,
+                                      unsigned int irqn)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    struct vaplic_source *src;
+    unsigned long flags;
+    uint32_t val;
+
+    /*
+     * A source not assigned to @d appears not to be implemented, and
+     * sourcecfg[] of such a source is read-only zero.
+     */
+    if ( !vaplic_is_assigned(d, irqn) )
+        return 0;
+
+    irqn = array_index_nospec(irqn, d->arch.vintc->nr_virqs);
+    src = &vaplic->regs.sources[irqn];
+
+    /*
+     * src->lock makes the read atomic as a whole, against a write to
+     * sourcecfg[] which changes the h/w register, this copy and the enable
+     * and pending bits.
+     */
+    spin_lock_irqsave(&src->lock, flags);
+    val = src->sourcecfg;
+    spin_unlock_irqrestore(&src->lock, flags);
+
+    return val;
+}
+
+/* Emulate a write of @value to sourcecfg[@irqn]. */
+static void vaplic_sourcecfg_write(const struct domain *d, unsigned int irqn,
+                                   uint32_t value)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    unsigned int offset = offsetof(struct aplic_regs, sourcecfg[irqn - 1]);
+    struct vaplic_source *src;
+    unsigned long flags;
+
+    if ( !vaplic_is_assigned(d, irqn) )
+        return;
+
+    /*
+     * vAPLIC is a leaf domain: it has no child domain a source could be
+     * delegated to. With D = 1, the low bits of the value would hold a
+     * Child Index rather than SM, and for a leaf domain the AIA spec makes
+     * such a write set the entire register to zero instead.
+     */
+    if ( value & APLIC_SOURCECFG_D )
+    {
+        gdprintk(XENLOG_DEBUG, "sourcecfg[%u] write with D set, zeroing it\n",
+                 irqn);
+
+        value = 0;
+    }
+
+    /*
+     * SM is the only field left, the other bits are reserved and read as
+     * zero, so ignore what a guest writes to them.
+     */
+    value &= APLIC_SOURCECFG_SM;
+
+    irqn = array_index_nospec(irqn, d->arch.vintc->nr_virqs);
+    src = &vaplic->regs.sources[irqn];
+
+    spin_lock_irqsave(&src->lock, flags);
+
+    /*
+     * SM is WARL. For a h/w source, it is the h/w which substitutes a legal
+     * value for an illegal one, so the guest's view is read back from the
+     * h/w register. For a virtual source, it is vAPLIC which has to: the
+     * reserved values 0x2 and 0x3 are taken as Inactive, and any other value
+     * is a legal one and is kept as written.
+     */
+    if ( vaplic_is_hw_source(d, irqn) )
+    {
+        aplic_hw_write_reg(offset, value);
+        value = aplic_hw_read_reg(offset);
+
+        /*
+         * Activating a source leaves target[i] stale/UNSPECIFIED: it may still
+         * name an interrupt file the guest doesn't own, so rewrite it.
+         */
+        if ( MASK_EXTR(value, APLIC_SOURCECFG_SM) !=
+             APLIC_SOURCECFG_SM_INACTIVE )
+            vaplic_hw_target_write(d, irqn, src->target);
+    }
+    else if ( value == 0x2 || value == 0x3 )
+        value = APLIC_SOURCECFG_SM_INACTIVE;
+
+    /*
+     * The enable bit of an inactive source is read-only zero, and stays zero
+     * when the source becomes active again, so making the source inactive
+     * clears it: the h/w does so for a h/w source, and the guest's view has
+     * to follow. vaplic->lock keeps a concurrent write to an enable register
+     * from setting the bit meanwhile: such a write sees either the source
+     * still active, and then its bit is cleared here afterwards, or the
+     * source inactive, and then it doesn't set the bit. IRQs are already off
+     * under src->lock.
+     */
+    spin_lock(&vaplic->lock);
+
+    write_atomic(&src->sourcecfg, value);
+
+    if ( !vaplic_source_is_active(d, irqn) )
+        write_atomic(&vaplic->regs.ie[irqn / IRQS_PER_WORD],
+                     vaplic->regs.ie[irqn / IRQS_PER_WORD] &
+                     ~BIT(irqn % IRQS_PER_WORD, U));
+
+    spin_unlock(&vaplic->lock);
+
+    /*
+     * TODO: when the pending bit and target[] of a virtual source are
+     * emulated:
+     *  - making the source inactive has to clear the pending bit too, and
+     *    target[] has to read as zero while the source is inactive;
+     *  - a write which leaves the source active may change its rectified
+     *    input value, which may set its pending bit (or, for a
+     *    level-sensitive source, clear it). If domaincfg.IE is 1, a source
+     *    which is then pending and enabled has to get its MSI sent.
+     */
+
+    spin_unlock_irqrestore(&src->lock, flags);
+}
+
+/* Emulate a read of setie[@word_idx]. */
+static uint32_t vaplic_setie_read(const struct domain *d,
+                                  unsigned int word_idx)
+{
+    const struct vaplic *vaplic = to_vaplic(d);
+    uint32_t srcs = vaplic_hw_sources(d, word_idx) |
+                    vaplic_virtual_sources(d, word_idx);
+
+    if ( !srcs )
+        return 0;
+
+    word_idx = array_index_nospec(word_idx, vaplic_nr_words(d));
+
+    /*
+     * A word of regs.ie[] is updated in one go, so a read sees either all of
+     * a write to setie[] or none of it, as with a single register in the h/w.
+     */
+    return read_atomic(&vaplic->regs.ie[word_idx]) & srcs;
+}
+
+/* Emulate a write of @value to setie[@word_idx]. */
+static void vaplic_setie_write(const struct domain *d, unsigned int word_idx,
+                               uint32_t value)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    uint32_t hw_srcs = vaplic_hw_sources(d, word_idx);
+    unsigned long flags;
+
+    value &= hw_srcs | vaplic_virtual_sources(d, word_idx);
+    if ( !value )
+        return;
+
+    word_idx = array_index_nospec(word_idx, vaplic_nr_words(d));
+
+    spin_lock_irqsave(&vaplic->lock, flags);
+
+    /* The enable bit of an inactive source is read-only zero. */
+    value = vaplic_active_sources(d, word_idx, value);
+
+    /* Ahead of the h/w, so a guest which gets the MSI reads the bit set. */
+    write_atomic(&vaplic->regs.ie[word_idx],
+                 vaplic->regs.ie[word_idx] | value);
+
+    /* While domaincfg.IE is 0, the h/w bits are kept clear. */
+    if ( (value & hw_srcs) && (vaplic->regs.domaincfg & APLIC_DOMAINCFG_IE) )
+        aplic_hw_write_reg(offsetof(struct aplic_regs, setie[word_idx]),
+                           value & hw_srcs);
+
+    /*
+     * TODO: when the pending bits of a virtual source are emulated, if
+     * domaincfg.IE is 1, a source this write has enabled which is pending
+     * has to get its MSI sent.
+     */
+
+    spin_unlock_irqrestore(&vaplic->lock, flags);
+}
+
+/* Emulate a write of @value to clrie[@word_idx]. */
+static void vaplic_clrie_write(const struct domain *d, unsigned int word_idx,
+                               uint32_t value)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    uint32_t hw_srcs = vaplic_hw_sources(d, word_idx);
+    uint32_t virt_srcs = vaplic_virtual_sources(d, word_idx);
+    unsigned long flags;
+
+    value &= hw_srcs | virt_srcs;
+    if ( !value )
+        return;
+
+    word_idx = array_index_nospec(word_idx, vaplic_nr_words(d));
+
+    spin_lock_irqsave(&vaplic->lock, flags);
+
+    /* While domaincfg.IE is 0, the h/w bits are clear already. */
+    if ( (value & hw_srcs) && (vaplic->regs.domaincfg & APLIC_DOMAINCFG_IE) )
+        aplic_hw_write_reg(offsetof(struct aplic_regs, clrie[word_idx]),
+                           value & hw_srcs);
+
+    write_atomic(&vaplic->regs.ie[word_idx],
+                 vaplic->regs.ie[word_idx] & ~value);
+
+    spin_unlock_irqrestore(&vaplic->lock, flags);
+}
+
+static uint32_t vaplic_domaincfg_read(const struct domain *d)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    unsigned long flags;
+    uint32_t val;
+
+    /*
+     * vaplic->lock makes the read atomic as a whole, against a write to
+     * domaincfg which changes IE and the h/w enable bits of the h/w sources.
+     */
+    spin_lock_irqsave(&vaplic->lock, flags);
+    val = vaplic->regs.domaincfg;
+    spin_unlock_irqrestore(&vaplic->lock, flags);
+
+    return val;
+}
+
+static void vaplic_domaincfg_write(const struct domain *d, uint32_t value)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    uint32_t domaincfg = APLIC_DOMAINCFG_RO | APLIC_DOMAINCFG_DM |
+                         (value & APLIC_DOMAINCFG_WMASK);
+    unsigned long flags;
+    unsigned int i;
+    uint32_t old;
+
+    spin_lock_irqsave(&vaplic->lock, flags);
+
+    old = vaplic->regs.domaincfg;
+    vaplic->regs.domaincfg = domaincfg;
+
+    /* Only a change of IE has anything to do with the h/w. */
+    if ( (old ^ domaincfg) & APLIC_DOMAINCFG_IE )
+    {
+        for ( i = 0; i < vaplic_nr_words(d); i++ )
+        {
+            uint32_t hw_srcs = vaplic_hw_sources(d, i);
+
+            if ( !hw_srcs )
+                continue;
+
+            if ( domaincfg & APLIC_DOMAINCFG_IE )
+                aplic_hw_write_reg(offsetof(struct aplic_regs, setie[i]),
+                                   vaplic->regs.ie[i] & hw_srcs);
+            else
+                aplic_hw_write_reg(offsetof(struct aplic_regs, clrie[i]),
+                                   hw_srcs);
+        }
+    }
+
+    /*
+     * TODO: when the pending bits of a virtual source are forwarded by MSI,
+     * setting IE has to get the MSI of each pending and enabled virtual
+     * source sent.
+     */
+
+    spin_unlock_irqrestore(&vaplic->lock, flags);
 }
 
 static uint32_t vaplic_genmsi_read(const struct domain *d)
@@ -410,30 +700,35 @@ static bool vaplic_emulate_load(const struct vcpu *curr, paddr_t addr,
     const struct domain *currd = curr->domain;
     const struct vaplic *vaplic = to_vaplic(currd);
     const unsigned int offset = addr - vaplic->regs_start;
-    uint32_t auth_mask;
+    uint32_t hw_srcs;
     unsigned int i;
 
     switch ( offset )
     {
     case APLIC_DOMAINCFG:
-        *out = vaplic->regs.domaincfg;
+        *out = vaplic_domaincfg_read(currd);
 
         return true;
 
     case APLIC_SOURCECFG_BASE ... APLIC_SOURCECFG_LAST:
         i = regoffset_to_word_idx(offset - APLIC_DOMAINCFG);
-        *out = vaplic_is_hw_source(currd, i) ? aplic_hw_read_reg(offset) : 0;
+        *out = vaplic_sourcecfg_read(currd, i);
 
         return true;
 
     case APLIC_SETIP_BASE ... APLIC_SETIP_LAST:
     case APLIC_CLRIP_BASE ... APLIC_CLRIP_LAST:
-    case APLIC_SETIE_BASE ... APLIC_SETIE_LAST:
         i = setclr_word_idx(offset);
-        auth_mask = generate_auth_mask(currd, i);
+        hw_srcs = vaplic_hw_sources(currd, i);
 
         break;
 
+    case APLIC_SETIE_BASE ... APLIC_SETIE_LAST:
+        i = setclr_word_idx(offset);
+        *out = vaplic_setie_read(currd, i);
+
+        return true;
+
     case APLIC_SETIPNUM:
     case APLIC_CLRIPNUM:
     case APLIC_SETIENUM:
@@ -489,7 +784,7 @@ static bool vaplic_emulate_load(const struct vcpu *curr, paddr_t addr,
         return true;
     }
 
-    *out = auth_mask ? aplic_hw_read_reg(offset) & auth_mask : 0;
+    *out = hw_srcs ? aplic_hw_read_reg(offset) & hw_srcs : 0;
 
     return true;
 }
@@ -500,72 +795,51 @@ static bool vaplic_emulate_store(const struct vcpu *curr, paddr_t addr,
     const struct domain *currd = curr->domain;
     struct vaplic *vaplic = to_vaplic(currd);
     unsigned int offset = addr - vaplic->regs_start;
-    unsigned int i;
 
     switch ( offset )
     {
     case APLIC_DOMAINCFG:
-        /*
-         * TODO: domaincfg.IE isn't honoured: the h/w forwards the MSIs of the
-         * h/w sources whatever its value is. Linux as a guest sets IE before
-         * it enables any source and never clears it, so a write may set IE,
-         * but not clear it.
-         */
-        vaplic->regs.domaincfg |= value & APLIC_DOMAINCFG_WMASK;
+        vaplic_domaincfg_write(currd, value);
 
         return true;
 
     case APLIC_SOURCECFG_BASE ... APLIC_SOURCECFG_LAST:
-        /*
-         * vAPLIC is a leaf domain: it has no child domain a source could be
-         * delegated to. With D = 1, the low bits of the value would hold a
-         * Child Index rather than SM, and for a leaf domain the AIA spec
-         * makes such a write set the entire register to zero instead.
-         */
-        if ( value & APLIC_SOURCECFG_D )
-        {
-            gdprintk(XENLOG_DEBUG,
-                     "sourcecfg write with D set at offset %#x, zeroing it\n",
-                     offset);
+        vaplic_sourcecfg_write(currd,
+                               regoffset_to_word_idx(offset - APLIC_DOMAINCFG),
+                               value);
 
-            value = 0;
-        }
+        return true;
 
-        /*
-         * SM is the only field left, the other bits are reserved and read as
-         * zero, so ignore what a guest writes to them.
-         */
-        value &= APLIC_SOURCECFG_SM;
+    case APLIC_SETIE_BASE ... APLIC_SETIE_LAST:
+        vaplic_setie_write(currd, setclr_word_idx(offset), value);
 
-        /*
-         * SM is WARL, so the reserved values 0x2 and 0x3 need no handling
-         * here: vAPLIC keeps no shadow copy of sourcecfg[], the value is
-         * written straight to the h/w register and is read back from it, so
-         * it is the h/w which substitutes a legal value for an illegal one.
-         *
-         * TODO: when vAPLIC starts to shadow sourcecfg[], the WARL behaviour
-         * will have to be emulated here instead, e.g.:
-         *   if ( value == 0x2 || value == 0x3 )
-         *       value = APLIC_SOURCECFG_SM_INACTIVE;
-         */
+        return true;
 
-        i = regoffset_to_word_idx(offset - APLIC_DOMAINCFG);
-        /* Only a h/w source is emulated so far; otherwise, ignore the write. */
-        if ( !vaplic_is_hw_source(currd, i) )
+    case APLIC_CLRIE_BASE ... APLIC_CLRIE_LAST:
+        vaplic_clrie_write(currd, setclr_word_idx(offset), value);
+
+        return true;
+
+    case APLIC_SETIENUM:
+    case APLIC_CLRIENUM:
+        if ( !vaplic_is_assigned(currd, value) )
             return true;
 
-        vaplic_hw_sourcecfg_write(currd, i, value);
+        if ( offset == APLIC_SETIENUM )
+            vaplic_setie_write(currd, value / IRQS_PER_WORD,
+                               BIT(value % IRQS_PER_WORD, U));
+        else
+            vaplic_clrie_write(currd, value / IRQS_PER_WORD,
+                               BIT(value % IRQS_PER_WORD, U));
 
         return true;
 
     case APLIC_SETIP_BASE ... APLIC_SETIP_LAST:
     case APLIC_CLRIP_BASE ... APLIC_CLRIP_LAST:
-    case APLIC_SETIE_BASE ... APLIC_SETIE_LAST:
-    case APLIC_CLRIE_BASE ... APLIC_CLRIE_LAST:
     {
         unsigned int word_idx = setclr_word_idx(offset);
 
-        value &= generate_auth_mask(currd, word_idx);
+        value &= vaplic_hw_sources(currd, word_idx);
 
         if ( !value )
             return true;
@@ -575,8 +849,6 @@ static bool vaplic_emulate_store(const struct vcpu *curr, paddr_t addr,
 
     case APLIC_SETIPNUM:
     case APLIC_CLRIPNUM:
-    case APLIC_SETIENUM:
-    case APLIC_CLRIENUM:
     case APLIC_SETIPNUM_LE:
         if ( !value || !vaplic_is_hw_source(currd, value) )
             return true;
@@ -612,18 +884,7 @@ static bool vaplic_emulate_store(const struct vcpu *curr, paddr_t addr,
         return true;
     }
 
-    /*
-     * What is left is passed through to the h/w, which can affect only the
-     * h/w sources of currd:
-     *  - setip, clrip, setie and clrie are write-1-to-set/clear, and the
-     *    value was masked with currd's h/w sources above, so the bits of
-     *    the other sources are written as 0, which leaves them untouched;
-     *  - {set,clr}i{p,e}num, setipnum_le and sourcecfg[] name one source,
-     *    which was checked above to be a h/w source of currd.
-     * route_irq_to_guest() never assigns a source to more than one domain,
-     * or to both a domain and Xen, and as virq == pirq, no translation is
-     * needed either.
-     */
+    /* Passed through to the h/w, see vaplic_is_hw_source(). */
     aplic_hw_write_reg(offset, value);
 
     return true;
@@ -801,6 +1062,14 @@ int domain_vaplic_init(struct domain *d)
     for ( i = 0; i < d->arch.vintc->nr_virqs; i++ )
         spin_lock_init(&vaplic->regs.sources[i].lock);
 
+    vaplic->regs.ie = xvzalloc_array(uint32_t, vaplic_nr_words(d));
+    if ( !vaplic->regs.ie )
+    {
+        domain_vaplic_deinit(d);
+
+        return -ENOMEM;
+    }
+
     spin_lock_init(&vaplic->lock);
 
     vaplic->regs_start = GUEST_APLIC_S_BASE;
@@ -831,6 +1100,7 @@ void domain_vaplic_deinit(struct domain *d)
 
     vaplic = to_vaplic(d);
     d->arch.vintc = NULL;
+    xvfree(vaplic->regs.ie);
     xvfree(vaplic->regs.sources);
     xvfree(vaplic);
 }
-- 
2.56.1


