Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D9D606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeAWm5fP
Received: from list by lists.xenproject.org with outflank-mailman.1548294.1722663 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSj-0004Ep-FF; Thu, 24 Dec 2026 16:14:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548294.1722663; Thu, 24 Dec 2026 16:14:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSh-0004A7-Vs; Thu, 24 Dec 2026 16:14:39 +0000
Received: by outflank-mailman (input) for mailman id 1548294;
 Thu, 24 Dec 2026 16:14:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSI-0007Ev-Jg
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSH-00AOIO-VJ
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:13 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44ca-2eae-0a2a0a5409dd-0a2a4504aafe-14
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:13 +0100
Received: from [209.85.218.46] (helo=mail-ej1-f46.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d5-b57f-0a2a45040019-d155da2ec865-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:13 +0100
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c599178442fso450253966b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:13 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:12 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128853; x=1798733653; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvQgb5TOTeumOitqr+VN48WOl5D+EVwzIYjpO1WQ1W8=;
        b=zeAWm5fPtT3cYkn2312fmmR3aIHlfvlzvuKmJNE0jvYHSm+WnE+y0ZrKpuyrY9ub0T
         ZOcLe/WLGVIPDNa7JdOc6f1P/8XSVOSLILMG1lP3oRLZERmphm7qZUUdOFutk6pAmnR3
         hQXp4ZRQa9rgYH3Kb6E6Xc80dneyCMAa4xpeXA2BTQccQPPFStRYpHNiNiodnR6c44v0
         8+5AcqPQL6LGTc7Ya/doUX849Kt/848Xf987XiZ06bGy6P/kOEVQ7vuJoE/k3+ywi4NZ
         1iqzd/ywznre4/LWX/i/IW4HCRO6u5IBek5k6MWpnqjAaeT3UoeJqpUDRP8H7L1SjeCd
         XQFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128853; x=1798733653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvQgb5TOTeumOitqr+VN48WOl5D+EVwzIYjpO1WQ1W8=;
        b=DVN4x6ahMtT9DMdqZHJtpCAcu6pfsUy3o+GordRxaQNJdK7Hb+fdWrDFfcDBoG2te3
         HqglUzWxBFEwBpIxH8NVvAzwTZtoKz4rrfIMLBsUJT3OdMofAiG/FJEpgNrpokhRVK4j
         +HUUFrJU6CViruw2bWNmwQrHw0VCJwPibayioTfwapkNEmN5vWK/ZR/uopl4QumBCziL
         uzgXvgccOts7y3VCnZZp3UxZFsOnqngOShVloBXOQY7BLW5U9md+k1oN3ORU4+Ceo1IC
         MW3TWCBvDkGT3KoJV3gcBVmUYNyN7MS1eqQUm9XcFNEbLAge77XkRkzgBjfWEd4s1HIc
         CDOw==
X-Gm-Message-State: AB4q+uH3P78umfJaXbBIxbLzltb8a1QAWl+4fcKvm4DbS5GzbpEbQXyB
	qvuKoQc4lrRh5heckcdlDAnGwNAyjAWOK4lOuJ091qBoXrMWsgY8tL9U+7u/qA==
X-Gm-Gg: AZFdTZch3Tbj7Q0HboZHaVCFRxY16wmKRLX+r5U3E0RBfT6P4Sqmg6EyLtrG9dqbcwg
	GgBlFdzD5COSxdt910vn9kx+9pbSF+MhURs25ySlN9ZS8u66vkQwUo9EIaC+Sx9ePRnEGteOU+u
	V++H8CswwcXAYwcM8JFdHVHvprR0/6+o7hqDRw91lERedwOTpZZL0kUQgJq69giic9FRFmv6y/Y
	bu1bNB9uMM3QPYGtBuVrS5CL2XtnxccQY7j+qDNFScBP/QthxhVyH691eibweA5KgBzD6XsI51S
	xcDTrXwTpz2I/WbMQ9ly+YzFjfT+vDSNrPMdCqtj7QQBTPPzQYEI7b6Nb3ImTUMsN5D6larApUC
	pmNGYQLSQfC+Ryw4YT4MzoN+gNAwdaFIZ84yWOc6EysYde1Duwy0MT3fOeMz64xj3MenpiLt64F
	84Rl1mmCZpTSS2jwouEr0Lvke2CKySC18Z4miyXqxshIBQjEnOeJnEE/c/hdHETyeepf+imMzT+
	dP8T03AvJlZYqxRz01FIt95REXr7Gb/1/63vLJE7bZJaQ4dVHXF2TkvCaXbkEHRLW2pugFsIu1Q
	vjDHZSNzEvgJmh8AeSBHc64Gqb/XlFjMIanbTPkaYKz/bmN6r6yKugo9kmnittZtQSAbq8wzbGj
	9CdcojstYqF3BeA==
X-Received: by 2002:a17:907:1c95:b0:c55:4376:f908 with SMTP id a640c23a62f3a-c59ea81998bmr621067866b.27.1798128852809;
        Thu, 24 Dec 2026 08:14:12 -0800 (PST)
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
Subject: [PATCH v5 35/39] xen/riscv: emulate the vAPLIC genmsi register
Date: Thu, 24 Dec 2026 17:13:09 +0100
Message-ID: <f66f176ba79dc660bb9d8a286a5200cc0f3bc8a1.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798128853-516D2B50-4C96DBD8/0/0
X-purgate-type: clean
X-purgate-size: 10916
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So far, genmsi has been handled like a reserved register by the vAPLIC
emulation: it has read as zero and ignored writes.

In MSI delivery mode, a write to genmsi makes an APLIC send an extempore
MSI, with EIID as its data, to the hart named by the Hart Index field.
A guest may want to use it when it reconfigures where a target register
points to, though Linux at least doesn't do so at the moment, so an
access to genmsi should be emulated.

The physical genmsi can't be used on the guest's behalf, as it has no
Guest Index field: its MSI always goes to a hart's supervisor-level
interrupt file. So emulate genmsi in software: wait for the MSIs the
h/w APLIC has already sent to the target vCPU's h/w guest interrupt
file, using Xen's own APLIC-hart barrier, and then make the identity
pending in the file through vcpu_imsic_inject().

The barrier has to be executed by the pCPU owning the file, and reaching
another pCPU through an IPI takes IRQs enabled, while a trap taken from
a guest is handled with them disabled. Enable them for the time of the
barrier: no lock is held at that point, and the CSRs describing the trap
have been read already.

An MSI to a vCPU without a h/w guest interrupt file, e.g. one which
hasn't run yet, is lost.

Busy always reads as zero, as the MSI is sent before the write to genmsi
completes. genmsi takes the value written just before the MSI is sent,
both under a new domain-wide vaplic->lock, so that concurrent writes
take effect in the order their MSIs are sent.

The MSIs vAPLIC has already sent to the file need no such wait. They
were written to it under vaplic->lock too, and vcpu_imsic_inject()
fences its write on both sides, as the barriers of a lock order only
memory accesses. So they precede the extempore MSI in the global
memory order, which is the order in which the writes to an interrupt
file take effect.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Use imsic_is_hw_vsfile() instead of open-coding the check of
   vsfile_cpu.
 - Say that genmsi has so far read as zero and ignored writes, as
   "xen/riscv: implement virtual APLIC MMIO emulation" now handles it like
   a reserved register instead of getting the domain crashed.
 - With "xen/riscv: sync with IMSIC VS-file injections on vCPU migration"
   dropped, wait only for the MSIs of the h/w APLIC, and explain why those
   of vAPLIC need no wait.
---
Changes in v4:
 - New patch.
---
---
 xen/arch/riscv/imsic.c              | 35 ++++++++++++
 xen/arch/riscv/include/asm/aplic.h  |  4 +-
 xen/arch/riscv/include/asm/imsic.h  |  2 +
 xen/arch/riscv/include/asm/vaplic.h |  6 ++
 xen/arch/riscv/vaplic.c             | 85 ++++++++++++++++++++++++++---
 5 files changed, 124 insertions(+), 8 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index afa1aed7f299..caf6421f5fa4 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -772,6 +772,41 @@ static void cf_check imsic_aplic_sync(void *unused)
         cpu_relax();
 }
 
+/*
+ * Make sure that all the MSIs the h/w APLIC has already sent to @v's IMSIC
+ * interrupt file have arrived there.
+ *
+ * The barrier has to be executed by the pCPU owning the file, so for a file
+ * owned by another pCPU an IPI is sent, which has to be done with IRQs
+ * enabled.
+ *
+ * vsfile_lock can't be held across the barrier: the IPI takes IRQs enabled,
+ * while the write side is taken with IRQs disabled, by imsic_update_state()
+ * when @v acquires a file on the very pCPU the IPI goes to, so the two would
+ * wait for each other. Nor is it needed, should @v be migrated meanwhile:
+ *  - the migration does the barrier for the old file itself before moving its
+ *    state into the new one, and it is done by @v itself before it enters the
+ *    guest again;
+ *  - MSIs are redirected to the new file only after it has been published,
+ *    so whatever reaches the new file was sent after the lookup done here.
+ */
+void vcpu_imsic_aplic_barrier(const struct vcpu *v)
+{
+    struct vimsic_state *imsic = v->arch.vimsic_state;
+    unsigned long flags;
+    unsigned int cpu;
+
+    read_lock_irqsave(&imsic->vsfile_lock, flags);
+    cpu = imsic->vsfile_cpu;
+    read_unlock_irqrestore(&imsic->vsfile_lock, flags);
+
+    /* With no interrupt file, there is nothing an MSI can be on its way to. */
+    if ( !imsic_is_hw_vsfile(cpu) )
+        return;
+
+    imsic_call_on_cpu(cpu, imsic_aplic_sync, NULL);
+}
+
 /*
  * Make interrupt identity @iid pending in @v's IMSIC interrupt file, as an MSI
  * addressed to that file would.
diff --git a/xen/arch/riscv/include/asm/aplic.h b/xen/arch/riscv/include/asm/aplic.h
index bf24a3486cf9..c590f6358ce3 100644
--- a/xen/arch/riscv/include/asm/aplic.h
+++ b/xen/arch/riscv/include/asm/aplic.h
@@ -89,7 +89,9 @@
 #define APLIC_SETIPNUM_BE               0x2004
 
 #define APLIC_GENMSI                    0x3000
-#define APLIC_GENMSI_BUSY               BIT(12, U)
+#define  APLIC_GENMSI_HART_IDX          GENMASK(31, 18)
+#define  APLIC_GENMSI_BUSY              BIT(12, U)
+#define  APLIC_GENMSI_EIID              GENMASK(10, 0)
 
 #define APLIC_TARGET_BASE               0x3004
 #define APLIC_TARGET_LAST               0x3ffc
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index 160474d9d19b..ab594e67b356 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -155,4 +155,6 @@ void cf_check imsic_migrate_vcpu(struct vcpu *curr);
 
 int vcpu_imsic_inject(const struct vcpu *v, unsigned int iid);
 
+void vcpu_imsic_aplic_barrier(const struct vcpu *v);
+
 #endif /* RISCV_IMSIC_H */
diff --git a/xen/arch/riscv/include/asm/vaplic.h b/xen/arch/riscv/include/asm/vaplic.h
index 843b78e80ad8..360ad3021751 100644
--- a/xen/arch/riscv/include/asm/vaplic.h
+++ b/xen/arch/riscv/include/asm/vaplic.h
@@ -33,6 +33,9 @@ struct vaplic_source {
 struct vaplic_regs {
     uint32_t domaincfg;
 
+    /* Register to generate an extempore MSI. */
+    uint32_t genmsi;
+
     /*
      * Indexed by source number. The array holds d->arch.vintc->nr_virqs
      * elements; sources[0] is unused as APLIC interrupt sources start from 1.
@@ -44,6 +47,9 @@ struct vaplic {
     struct vintc vintc;
     struct vaplic_regs regs;
 
+    /* Protects access to the vAPLIC registers. */
+    spinlock_t lock;
+
     paddr_t regs_start;
     unsigned int regs_size;
 };
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index 146cb639ef19..9bff3a942bc9 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -336,6 +336,74 @@ static uint32_t generate_auth_mask(const struct domain *d,
            (first_bit % BITS_PER_LONG);
 }
 
+static uint32_t vaplic_genmsi_read(const struct domain *d)
+{
+    /*
+     * Busy always reads as zero, as the MSI is sent before the write to genmsi
+     * completes.
+     *
+     * No lock is needed: a read racing with a write may return the new value
+     * before the MSI has been sent, which looks the same to the guest as an
+     * MSI of an APLIC which hasn't taken effect at the IMSIC yet.
+     */
+    return read_atomic(&to_vaplic(d)->regs.genmsi);
+}
+
+static void vaplic_genmsi_write(const struct domain *d, uint32_t value)
+{
+    struct vaplic *vaplic = to_vaplic(d);
+    const struct vcpu *v;
+    unsigned long flags;
+
+    /*
+     * Hart Index and EIID behave as in a target register, Busy is read-only
+     * and all the other bits are reserved.
+     */
+    value &= APLIC_GENMSI_HART_IDX | APLIC_GENMSI_EIID;
+
+    v = domain_vcpu(d, MASK_EXTR(value, APLIC_GENMSI_HART_IDX));
+    if ( !v )
+    {
+        gdprintk(XENLOG_ERR, "Invalid vCPU id in genmsi\n");
+
+        /* Ignore such writes */
+        return;
+    }
+
+    /*
+     * According to the AIA spec:
+     *   All MSIs previously sent from this APLIC to the same hart must be
+     *   visible at the hart's IMSIC before the extempore MSI becomes visible
+     *   at the hart's IMSIC.
+     *
+     * The physical genmsi can't send an MSI to a guest interrupt file, so
+     * wait for the MSIs the h/w APLIC has already sent to @v's file to arrive
+     * there. Those vAPLIC has sent to it need no wait: like the extempore one
+     * below, they were written to the file under vaplic->lock, with fences on
+     * both sides of the write in vcpu_imsic_inject(), so they precede it in
+     * the global memory order, in which the writes to an interrupt file take
+     * effect.
+     *
+     * The barrier may need an IPI, which takes IRQs enabled, while a trap
+     * taken from a guest is handled with them disabled. Enable them for the
+     * time of the barrier: no lock is held here, and the CSRs describing the
+     * trap have been read already.
+     */
+    ASSERT(!local_irq_is_enabled());
+    local_irq_enable();
+    vcpu_imsic_aplic_barrier(v);
+    local_irq_disable();
+
+    spin_lock_irqsave(&vaplic->lock, flags);
+
+    write_atomic(&vaplic->regs.genmsi, value);
+
+    if ( vcpu_imsic_inject(v, MASK_EXTR(value, APLIC_GENMSI_EIID)) )
+        gdprintk(XENLOG_DEBUG, "genmsi: %pv has no h/w interrupt file\n", v);
+
+    spin_unlock_irqrestore(&vaplic->lock, flags);
+}
+
 static bool vaplic_emulate_load(const struct vcpu *curr, paddr_t addr,
                                 uint32_t *out)
 {
@@ -404,13 +472,11 @@ static bool vaplic_emulate_load(const struct vcpu *curr, paddr_t addr,
 
         return true;
 
-    /*
-     * TODO: emulate genmsi. A write to it has to send an extempore MSI to
-     * the target vCPU, which a guest typically waits for. Until then, genmsi
-     * is handled like the reserved rest of the region, which leaves such a
-     * guest, and only it, waiting forever.
-     */
     case APLIC_GENMSI:
+        *out = vaplic_genmsi_read(currd);
+
+        return true;
+
     /*
      * The rest of the region is reserved, and reserved bytes are read-only
      * zero.
@@ -532,8 +598,11 @@ static bool vaplic_emulate_store(const struct vcpu *curr, paddr_t addr,
 
         return true;
 
-    /* TODO: emulate genmsi, see vaplic_emulate_load(). */
     case APLIC_GENMSI:
+        vaplic_genmsi_write(currd, value);
+
+        return true;
+
     /* Reserved: writes are ignored. */
     default:
         gdprintk(XENLOG_DEBUG,
@@ -732,6 +801,8 @@ int domain_vaplic_init(struct domain *d)
     for ( i = 0; i < d->arch.vintc->nr_virqs; i++ )
         spin_lock_init(&vaplic->regs.sources[i].lock);
 
+    spin_lock_init(&vaplic->lock);
+
     vaplic->regs_start = GUEST_APLIC_S_BASE;
     /*
      * IDC structures are used only in direct delivery mode, so the control
-- 
2.56.1


