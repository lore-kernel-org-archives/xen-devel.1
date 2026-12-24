Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24268606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnLjo4pL
Received: from list by lists.xenproject.org with outflank-mailman.1548261.1722531 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSA-0005ZX-8o; Thu, 24 Dec 2026 16:14:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548261.1722531; Thu, 24 Dec 2026 16:14:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS8-0005WN-Ry; Thu, 24 Dec 2026 16:14:04 +0000
Received: by outflank-mailman (input) for mailman id 1548261;
 Thu, 24 Dec 2026 16:14:01 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglS4-0004j2-NV
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS4-00EYON-3V
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:00 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-bab6-0a2a0a5309dd-0a2a4507ca64-10
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:00 +0100
Received: from [209.85.218.54] (helo=mail-ej1-f54.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c7-b4ea-0a2a45070019-d155da36a52f-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:00 +0100
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c56b64846dbso551141566b.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:00 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:59 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128839; x=1798733639; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWlCIcYpo5+55ylwRyehgkcx2yXYc994J0BRxhueO6w=;
        b=pnLjo4pLe0muEq1bQ/UdFEvhA0X/8JQLw7jxJTcsSzLE6p2CeYH/7bIFVK2apoWFeb
         Rp7D5S9GmCVCjMYW5j6vDr193eG4ZmC+m0TnMcxGarWkaUPBZq/lmAgzIlHeg4vRXhb8
         I1kmUPrNhug47stghbXsu/bk7qEQcWB2nzgocPSW3PbcmCYsAEz9sOXpDQdxI277rqio
         qVFRxLGiBU5F1NaECGTCwABts0BttfhAzY++yuXTrLS4tQ38Amg3lCbioSAKSEt0N6Sk
         /57MXEBNnsQl2fiO6t+YpUgV0MZiUJdQpcE8I8gOCd5+BRcunMTTBEtR9zrtDg1qhe4u
         Uqjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128839; x=1798733639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWlCIcYpo5+55ylwRyehgkcx2yXYc994J0BRxhueO6w=;
        b=vNK5XTDypsW7h1x02O97YrEpXT9SAmRHCeb+M2DdLWAcCazEbyLbdoEg8GmEeRAhmZ
         E9SItplDrd+PM+syi7aXM1f1hqN8BZAENCJvi7NUQA/25TsyGM6VJg+gWFkntAMoxW9w
         /0VupzYGj7s8dOKqC+jR7lFY2NK5rEvwbI11TU3CufaAEKPQuqr+lIbjN5yqdPHD4HEA
         o8EF9xVwEJqTRb0MGa9hBbINnxDC4QUQ5Ipg1DkFTqC4MVwJzU2U5fDS2ipWnhyJqz2C
         wnvnuIMZFrI697qN+DCimxOakqXI6CBg9ApZdEJD/YMkS6QXuEdUllwklk3IAfhEPtoy
         fGcA==
X-Gm-Message-State: AB4q+uH01moHcEqAzI/RB4ymhUsHpA16MTstd3ZRTpOgrVDKs3hYiQJD
	PY6XKS+WSJYJMGRv7mq7TceJVUYv+UT8rUg70P7eaK2ObawAVNtWGvNb1RirDg==
X-Gm-Gg: AZFdTZdHrhCihhcaCVgOEfBcXvTLzaeJYQy/PeqMMHgimXy6nf1PG0IhQEOHLsR5cMK
	PCGxgDeE9FCy+OULHROpHCwmc79yy/cYojuwLy6HgDJNCz5NDpwiI8OXNGuZPNXxi9rxW4VY8Bp
	ndBWyqZYR6FkvN+9yTUKvEFgTQkUrLVCn1n4hhTxU1v+I3dvprlo3juejc6pI6bcjadAGU3hgXx
	MBtVODH/mtIj9Moo8Lxy5hkrmITcd9cXTy8oqmMaV/4lgYAnf/rUxTUJV9So1HVTU7o1PD/L76z
	RAvXehmCTnbPgTMfwjpbawFoNb5SiUVZhi14+lqxRqELqzJeIHE5nb1iViHE2fTNjffe2X3x6eo
	rts0a6WQFGna5OmPubmVdgGKRRHxxjXquE6nW36MALWqEHhTiBBEdLw9p0NiWzNI/kSD7nKwRce
	x5BcjbmX7oIYhtNwPWlIQdlsmeBP/lhyAesAIoLW9/1pgz5q3F7XxsGqxwIR0uK+AY9jZUNrNAt
	Sx/paDs0ZSqmoG20f75FCko74Pyr5bq58VUKQrEw9gaTfqgFkk4GaUgDltuFc9JgoBo3pbtLyro
	45H0jQLgdzz8W5Omj3J0bOwAsirPtxzAvKUi1jHX1JfUEp1wNcEUTPDgIkELKZSStY6MO4Qexb1
	sF3NMERSfQOG/Vw==
X-Received: by 2002:a17:907:7f88:b0:c59:b06c:ce5a with SMTP id a640c23a62f3a-c59e136fea4mr724071266b.24.1798128839436;
        Thu, 24 Dec 2026 08:13:59 -0800 (PST)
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
Subject: [PATCH v5 21/39] xen/riscv: implement continue_new_vcpu()
Date: Thu, 24 Dec 2026 17:12:55 +0100
Message-ID: <159dcf103f6aa1fb3cbe2b4e75deb3c0e4332a97.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798128840-360C5AE4-8F682B96/0/0
X-purgate-type: clean
X-purgate-size: 7563
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

continue_new_vcpu() is the arch hook invoked the first time a freshly
created vCPU is scheduled. Implement both cases it has to cover:
 - for the idle vCPU, switch to its own stack and jump to idle_loop();
 - for a guest vCPU, enter the guest through the new
   return_to_new_vcpu() path in entry.S. It restores hstatus and
   sepc and passes the hart id in a0. a1 holds the DTB address for
   the boot vCPU (as expected by the RISC-V boot protocol), or the
   opaque value passed to SBI HSM hart_start() for secondary vCPUs.
   It then clears the remaining GPRs, sets sstatus.SPP and
   sstatus.SPIE, and executes sret.

The remaining GPRs have to be cleared as sret neither switches stacks
nor touches the GPRs: the guest would otherwise start with Xen's values
in them, sp pointing to this vCPU's Xen stack among them.

Interrupts have to stay disabled across the restore. A trap taken in
HS-mode overwrites hstatus.SPV, sstatus.SPP and sepc (trap entry clears
hstatus.SPV in particular), so an interrupt taken between the write of
hstatus and sret would make sret return to HS-mode instead of VS-mode,
and restoring them afterwards is non-trivial. Instead interrupts are
simply kept off and sstatus.SPIE is set, so that sret re-enables them
by restoring sstatus.SIE from SPIE.

Introduce get_cpu_info() and reset_stack_and_jump() in asm/current.h,
needed by the above. get_cpu_info() is a macro rather than a static
inline because asm/current.h is pulled in by <xen/percpu.h> before
this_cpu() is defined and before <xen/sched.h> completes struct vcpu.

idle_loop() is only introduced as a stub.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v5:
 - Nothing changed. Only rebase.
---
Changes in v4:
 - Split the description of the guest vCPU case in the commit message
   into several sentences.
 - Call vcpu_set_vsxl() before entering the guest, as "xen/riscv: set
   the guest's XLEN explicitly in hstatus.VSXL" now comes first.
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>.
---
Changes in v3:
 - Drop unneeded inclusion of asm/aia.h, asm/aplic.h and asm/imsic.h.
 - Mark return_to_new_vcpu() declaration with asmlinkage.
 - Drop the "else" after reset_stack_and_jump(idle_loop), which cannot
   return.
 - Move the restore of hstatus and the setting of sstatus.SPIE from
   continue_new_vcpu() to return_to_new_vcpu(), so that everything sret
   depends on is set up in one place, and shorten the comment in
   continue_new_vcpu() accordingly.
 - Move the tp/SSCRATCH swap out to a separate patch, as nothing reads
   SSCRATCH yet.
 - Reword the comments in return_to_new_vcpu(), which suggested that
   the values of .a0 and .a1 are established there.
 - Clear the GPRs which are not meaningful to the vCPU being started
   before sret, so that Xen register values are not exposed to a guest.
 - Update the commit message: a1 carries the opaque value passed to
   hart_start() for secondary vCPUs, describe the clearing of the GPRs,
   drop the comparison with a real CPU and the reference to a later
   implementation of idle_loop().
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/domain.c              | 28 +++++++++++++++++---
 xen/arch/riscv/entry.S               | 39 ++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/current.h |  4 +++
 3 files changed, 68 insertions(+), 3 deletions(-)

diff --git a/xen/arch/riscv/domain.c b/xen/arch/riscv/domain.c
index c06fcef10cb0..54223e328a72 100644
--- a/xen/arch/riscv/domain.c
+++ b/xen/arch/riscv/domain.c
@@ -253,12 +253,29 @@ static void vcpu_csr_init(struct vcpu *v)
     }
 }
 
+static void schedule_tail(struct vcpu *prev);
+static void noreturn idle_loop(void);
+void asmlinkage noreturn return_to_new_vcpu(void);
+
 static void continue_new_vcpu(struct vcpu *prev)
 {
-    /* Avoid an unused-function error until this function is implemented. */
-    (void)vcpu_set_vsxl;
+    schedule_tail(prev);
+
+    if ( is_idle_vcpu(current) )
+        reset_stack_and_jump(idle_loop);
 
-    BUG_ON("unimplemented\n");
+    vcpu_set_vsxl(current);
+
+    /*
+     * return_to_new_vcpu() sets up hstatus.SPV, sstatus.SPP and sepc so
+     * that sret enters the guest in VS-mode. A trap taken in HS-mode
+     * overwrites all of them (trap entry clears hstatus.SPV in particular),
+     * so interrupts have to stay disabled until sret. They are re-enabled by
+     * sret itself, as return_to_new_vcpu() also sets sstatus.SPIE.
+     */
+    local_irq_disable();
+
+    reset_stack_and_jump(return_to_new_vcpu);
 }
 
 int arch_vcpu_create(struct vcpu *v)
@@ -617,3 +634,8 @@ static void __init __maybe_unused build_assertions(void)
      */
     BUILD_BUG_ON(offsetof(struct cpu_info, guest_cpu_user_regs));
 }
+
+static void noreturn idle_loop(void)
+{
+    BUG_ON("unimplemented");
+}
diff --git a/xen/arch/riscv/entry.S b/xen/arch/riscv/entry.S
index 017fbb06262c..99bc0f4974c2 100644
--- a/xen/arch/riscv/entry.S
+++ b/xen/arch/riscv/entry.S
@@ -147,3 +147,42 @@ FUNC(__context_switch)
 
         ret
 END(__context_switch)
+
+/*
+ * Enter a vCPU for the first time. Must be called with interrupts disabled,
+ * see continue_new_vcpu().
+ */
+FUNC(return_to_new_vcpu)
+        REG_L   t0, CPU_USER_REGS_HSTATUS(sp)
+        csrw    CSR_HSTATUS, t0
+
+        REG_L   t0, CPU_USER_REGS_SEPC(sp)
+        csrw    CSR_SEPC, t0
+
+        /* .a0 holds the hart id */
+        REG_L   a0, CPU_USER_REGS_A0(sp)
+
+        /*
+         * .a1 holds the DTB address for the boot vCPU, or the opaque value
+         * passed to SBI HSM hart_start() for secondary vCPUs
+         */
+        REG_L   a1, CPU_USER_REGS_A1(sp)
+
+        /* Return to (V)S-mode, with interrupts re-enabled by sret */
+        li      t0, SSTATUS_SPP | SSTATUS_SPIE
+        csrs    CSR_SSTATUS, t0
+
+        /*
+         * sret doesn't switch stacks and leaves the GPRs alone, so every
+         * register which isn't meaningful to the vCPU being started has to be
+         * cleared here: otherwise the guest would see Xen's values, sp (this
+         * vCPU's Xen stack) and ra among them.
+         */
+        .irp reg, ra, sp, gp, tp, t0, t1, t2, s0, s1, a2, a3, a4, a5, a6, a7, \
+                  s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, t3, t4, t5, t6
+        mv      \reg, zero
+        .endr
+
+        /* Enter guest */
+        sret
+END(return_to_new_vcpu)
diff --git a/xen/arch/riscv/include/asm/current.h b/xen/arch/riscv/include/asm/current.h
index 1f1010e5864f..9cc5e050ced8 100644
--- a/xen/arch/riscv/include/asm/current.h
+++ b/xen/arch/riscv/include/asm/current.h
@@ -49,6 +49,8 @@ DECLARE_PER_CPU(struct vcpu *, curr_vcpu);
 #define set_current(vcpu)  do { current = (vcpu); } while (0)
 #define get_cpu_current(cpu)  per_cpu(curr_vcpu, cpu)
 
+#define get_cpu_info() (current->arch.cpu_info)
+
 #define guest_cpu_user_regs() ({ BUG_ON("unimplemented"); NULL; })
 #define vcpu_guest_cpu_user_regs(vcpu) \
     (&(vcpu)->arch.cpu_info->guest_cpu_user_regs)
@@ -60,6 +62,8 @@ DECLARE_PER_CPU(struct vcpu *, curr_vcpu);
     unreachable();                                          \
 } while ( false )
 
+#define reset_stack_and_jump(fn) switch_stack_and_jump(get_cpu_info(), fn)
+
 #define get_per_cpu_offset() __per_cpu_offset[smp_processor_id()]
 
 #endif /* __ASSEMBLER__ */
-- 
2.56.1


