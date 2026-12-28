Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1F6606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdSJM4iz
Received: from list by lists.xenproject.org with outflank-mailman.1551503.1723224 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uC-0006CY-UF; Mon, 28 Dec 2026 02:56:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551503.1723224; Mon, 28 Dec 2026 02:56:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uC-0006CQ-RK; Mon, 28 Dec 2026 02:56:12 +0000
Received: by outflank-mailman (input) for mailman id 1551503;
 Mon, 28 Dec 2026 02:56:12 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xi0uC-0006Bh-5G
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 02:56:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi0uB-006zG3-IU
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 03:56:11 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cf87-e002-0a2a0a5209dd-0a2a4507ec78-30
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:11 +0100
Received: from [209.85.215.169] (helo=mail-pg1-f169.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfca-b4ea-0a2a45070019-d155d7a9d194-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:11 +0100
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce15b24ec2fso1873454a12.3
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 18:56:10 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9afd23eb2sm43826642a91.1.2026.12.27.18.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:56:09 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798426569; x=1799031369; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYIFOR06+r1Fd+6zSdFwejCMHxJGjnz8JcOKFYqnQDg=;
        b=cdSJM4iz2BssqKpNK984UCR4ZTwF1vfyz/ndJwBoX4167DFgsR6PBBsG9ONHRuodfw
         k8ItRrtkdC+C9Wd6LxiWOE+kk3e+xVyAc+hXRHw35265FE/oxLZIXFVI6gi3/troG7YY
         MtOtTYCDozleGXnXxilPwuuE7aREfQbkiFY0Oa9okNQ9gE+2X0laP/hQp25ccHf2q4/I
         4I+nTFLB5Y3LrOhAaM7Tab5GAgLRsjWtRsggjNR3+JeS5H73v7EYq5/jWc5tJaWk+w5W
         Qm1SKPKJ7bJkGM2KN/6MLKPZ/Ca8f1Fmv+TVm/uLIZd+oa+XYtJUhlQqCiiCI7h8bRng
         7uVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426569; x=1799031369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYIFOR06+r1Fd+6zSdFwejCMHxJGjnz8JcOKFYqnQDg=;
        b=M0a2Pz7WTwzWqCEsqACAuXumX3CveJUr0SxBYFQWCgRvAtDVIUAhhq9GIYnvjcxPrO
         xmZeo5KWUXG9iw7NhWHM0zAw7z7fszVEt/QO9SzQtOV4q5j4m/xpm/M/gG2PdWquWM/p
         UIemgcz6ah3OrrNDpp+I5pB8GOWsmGA3rutAk49gb3UufBB8DIsTC8DZmGu0SdjnqGvl
         /L9KxTQYsZJjq6b/s2jq7+fNCp9LUGA+qsKUtQFMjI2wGwRjTkrTS+Q6tRfwpRoYAqdM
         eYk0awIlWC6kO9KQVTgAJkx2vtp/p47ZQ0PmIbGDBgp6832m1J3td3GZTSD4raZkhRUr
         FCBQ==
X-Gm-Message-State: AB4q+uGf0TsPS1Ta6ipSYXxQSD3N3h2fSAN0hVAlUV+em4hoMDeCgXpK
	oaSrJasAFaZxtI3rfbQrfOd1ApxFONjlVcVtjQIFKwaVxkmhYZNuXgtZGWwBm9YN
X-Gm-Gg: AZFdTZdgpglMVyhwsK9auFmM7vmgOcZvX1CLhXQIgCTaV5pKmySTd7EOnGbbelS5gpt
	jSz2GQRTnrfNkOfDpzv5XHrvvpmy9iqGnL/KIFm4U9xuqTRhe7/9ZdBLOnFdVwnjI3G0blZOkBc
	v7gmAP2ohIrLA0R0fOFIFEIUvnZAeVwypWKG9ZeTl6NuHupXZUpn9Hi8YHRXu1JMSKvBrXak9xG
	fjxKzzmIqkoV7mE8b7rTdXctM7lBdjERC+3+M9/pVCkyyRTOZIQRMuCrIxHln6EeQOc0mX3dnQJ
	SpFAKfkUiv4baGJVwHrM2LVeU1PgBAqVuwhyOB+WHi3YthPqnuanXmHK8ZP7Yv/AbMeXhjkDHrv
	QPb7Mu7HD4LupYsKUtuqkXKA0np6bIakD0QM/RINUuL4tuWZ76dYdIpB33tF5KxoDU3WwTqhb9p
	f3djMHE9e8Peq8P2NSr4Z0UKp6ty6r69dwbbaaEcd8YLU6bCuwBxSdz1KKPbQhvXdz4mdQ1b+my
	PYI+YbgF+Mbv9PRXIwOUng6e7stLcy0ntAZAphph/Qq+dNHMXlQ6W4GmjQ2WEe0Prj/gRIcSv8w
	eViWKRg7JmEn/b23eFWuMN7Bg6PbCWPTPwxSgMJup2bjL8e/7IWStn1RnwhxX8Z9ZG4RyMinWUq
	8+MldZqNinRDSOStLAszLTyRXu7EVD4QiDg==
X-Received: by 2002:a17:90b:6c8:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3bbbbbc88a4mr14550473a91.61.1798426569357;
        Sun, 27 Dec 2026 18:56:09 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Leonid Komarianskyi <leonid_komarianskyi@epam.com>,
	Daisuke Nishimura <nishimura@valinux.co.jp>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Deepak Das <deepakdas.linux@gmail.com>
Subject: [PATCH v2 3/6] xen/arm: Forward the PMU overflow interrupt to vPMU domains
Date: Mon, 28 Dec 2026 02:55:38 +0000
Message-ID: <20261228025541.348597-4-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025541.348597-1-deepakdas.linux@gmail.com>
References: <20261228025541.348597-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798426571-362C4AE4-F6A36CDD/0/0
X-purgate-type: clean
X-purgate-size: 9772
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMU overflow interrupt is a PPI, which the vGIC cannot route to a
guest, so a vPMU guest cannot use sampling.

Handle the PPI in Xen and inject GUEST_PMU_PPI into the running vCPU as
a hardware-mapped virtual PPI, linked to the PPI when the vCPU is
created. Xen only drops the priority of the PPI, which stays active
until the guest's EOI deactivates it through the HW bit of the LR.
Nothing needs to be masked, and Xen is not entered when the guest
completes the interrupt.

The vGIC moves the active state of the PPI with the vCPU. vpmu_save()
runs before gic_save_state(), so the PMU has lowered the interrupt by
the time the PPI is deactivated on the old pCPU. A PPI taken while no
vPMU vCPU runs is deactivated on the next exit from a guest, unless the
running vCPU's virtual PPI is waiting for its EOI by then.

The PPI is taken from the first PMU node found in the host device tree.
The new vGIC has no hardware-mapped PPIs, so there the vPMU gets no
interrupt.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
Changes in v2:
- Link the virtual PPI when the vCPU is created.
- Do not deactivate a stray PPI while the running vCPU's virtual PPI
  waits for its EOI.

 xen/arch/arm/domain.c           |   3 +
 xen/arch/arm/include/asm/vpmu.h |   3 +
 xen/arch/arm/setup.c            |   2 +
 xen/arch/arm/smpboot.c          |   2 +
 xen/arch/arm/traps.c            |   3 +
 xen/arch/arm/vpmu.c             | 150 +++++++++++++++++++++++++++++++-
 xen/include/public/arch-arm.h   |   1 +
 7 files changed, 163 insertions(+), 1 deletion(-)

diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index cceb5e1e45..b5666dac9e 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -744,6 +744,9 @@ int arch_domain_create(struct domain *d,
             BUG();
     }
 
+    if ( is_vpmu_domain(d) && !vgic_reserve_virq(d, GUEST_PMU_PPI) )
+        BUG();
+
     /*
      * Virtual UART is only used by linux early printk and decompress code.
      * Only use it for the hardware domain because the linux kernel may not
diff --git a/xen/arch/arm/include/asm/vpmu.h b/xen/arch/arm/include/asm/vpmu.h
index 63c2d93342..b133875c31 100644
--- a/xen/arch/arm/include/asm/vpmu.h
+++ b/xen/arch/arm/include/asm/vpmu.h
@@ -4,9 +4,12 @@
 
 struct vcpu;
 
+void vpmu_init(void);
+void vpmu_init_percpu(void);
 int vcpu_vpmu_init(struct vcpu *v);
 void vcpu_vpmu_free(struct vcpu *v);
 void vpmu_save(struct vcpu *v);
 void vpmu_restore(struct vcpu *v);
+void vpmu_update_irq(struct vcpu *v);
 
 #endif /* ASM__ARM__VPMU_H */
diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
index 328f51b774..21a96bca19 100644
--- a/xen/arch/arm/setup.c
+++ b/xen/arch/arm/setup.c
@@ -52,6 +52,7 @@
 #include <asm/setup.h>
 #include <xsm/xsm.h>
 #include <asm/acpi.h>
+#include <asm/vpmu.h>
 
 /*
  * Sanitized version of cpuinfo containing only features available on all
@@ -403,6 +404,7 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
 
     init_maintenance_interrupt();
     init_timer_interrupt();
+    vpmu_init();
 
     timer_init();
 
diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 93e3245ae4..6011c8c77f 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -33,6 +33,7 @@
 #include <asm/acpi.h>
 #include <asm/tee/tee.h>
 #include <asm/setup.h>
+#include <asm/vpmu.h>
 
 /* Override macros from asm/page.h to make them work with mfn_t */
 #undef virt_to_mfn
@@ -468,6 +469,7 @@ void asmlinkage noreturn start_secondary(void)
      */
     init_maintenance_interrupt();
     init_timer_interrupt();
+    vpmu_init_percpu();
     init_tee_secondary();
 
     local_abort_enable();
diff --git a/xen/arch/arm/traps.c b/xen/arch/arm/traps.c
index 2c34c6f9db..2c5d44c021 100644
--- a/xen/arch/arm/traps.c
+++ b/xen/arch/arm/traps.c
@@ -42,6 +42,7 @@
 #include <asm/smccc.h>
 #include <asm/traps.h>
 #include <asm/vgic.h>
+#include <asm/vpmu.h>
 #include <asm/vtimer.h>
 
 /*
@@ -2031,6 +2032,8 @@ void asmlinkage enter_hypervisor_from_guest(void)
 #endif
 
     vgic_sync_from_lrs(v);
+
+    vpmu_update_irq(v);
 }
 
 void asmlinkage do_trap_guest_sync(struct cpu_user_regs *regs)
diff --git a/xen/arch/arm/vpmu.c b/xen/arch/arm/vpmu.c
index 455fe92aa7..b3098107d2 100644
--- a/xen/arch/arm/vpmu.c
+++ b/xen/arch/arm/vpmu.c
@@ -1,13 +1,21 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 
+#include <xen/acpi.h>
+#include <xen/cpu.h>
+#include <xen/device_tree.h>
 #include <xen/errno.h>
+#include <xen/irq.h>
 #include <xen/macros.h>
+#include <xen/notifier.h>
+#include <xen/percpu.h>
 #include <xen/sched.h>
 #include <xen/xmalloc.h>
 
 #include <asm/cpregs.h>
 #include <asm/cpufeature.h>
+#include <asm/gic.h>
 #include <asm/sysregs.h>
+#include <asm/vgic.h>
 #include <asm/vpmu.h>
 
 #define PMU_ALL_COUNTERS    0xffffffffU
@@ -25,14 +33,154 @@ struct vpmu {
     register_t evcntr[31];
 };
 
+static unsigned int __ro_after_init pmu_irq;
+static DEFINE_PER_CPU(struct irqaction, pmu_irqaction);
+/* The PMU PPI was taken while no vPMU vCPU ran. */
+static DEFINE_PER_CPU(bool, pmu_stray_active);
+
+static void pmu_irq_set_active(bool active)
+{
+    struct irq_desc *desc = irq_to_desc(pmu_irq);
+    unsigned long flags;
+
+    spin_lock_irqsave(&desc->lock, flags);
+    gic_hw_ops->set_active_state(desc, active);
+    spin_unlock_irqrestore(&desc->lock, flags);
+}
+
+/*
+ * The PPI uses the guest irq type, so Xen only drops its priority and it
+ * stays active. The vIRQ is injected with the HW bit set: the guest's EOI
+ * deactivates the PPI, which can then fire again.
+ */
+static void vpmu_interrupt(int irq, void *dev_id)
+{
+    struct vcpu *v = current;
+
+    if ( !v->arch.vpmu )
+    {
+        this_cpu(pmu_stray_active) = true;
+        return;
+    }
+
+    vgic_inject_hw_ppi(v, GUEST_PMU_PPI);
+}
+
+/* Called on exit from a guest, after the LRs have been synced. */
+void vpmu_update_irq(struct vcpu *v)
+{
+    /*
+     * A stray PPI has had its priority dropped by now. Leave it active if
+     * this vCPU's virtual PPI is waiting for its EOI.
+     */
+    if ( unlikely(this_cpu(pmu_stray_active)) )
+    {
+        if ( !v->arch.vpmu || !vgic_hw_ppi_is_active(v, GUEST_PMU_PPI) )
+            pmu_irq_set_active(false);
+        this_cpu(pmu_stray_active) = false;
+    }
+}
+
+void vpmu_init_percpu(void)
+{
+    struct irqaction *action = &this_cpu(pmu_irqaction);
+
+    if ( !pmu_irq )
+        return;
+
+    action->name = "vpmu";
+    action->handler = vpmu_interrupt;
+    action->dev_id = NULL;
+    action->free_on_release = 0;
+    if ( setup_irq(pmu_irq, 0, action) )
+    {
+        printk(XENLOG_WARNING "CPU%u: Unable to set up PMU IRQ%u\n",
+               smp_processor_id(), pmu_irq);
+        return;
+    }
+
+    vgic_init_hw_ppi(irq_to_desc(pmu_irq));
+}
+
+void __init vpmu_init(void)
+{
+    static const struct dt_device_match pmu_matches[] __initconst =
+    {
+        DT_MATCH_COMPATIBLE("arm,armv8-pmuv3"),
+        DT_MATCH_COMPATIBLE("arm,cortex-a35-pmu"),
+        DT_MATCH_COMPATIBLE("arm,cortex-a53-pmu"),
+        DT_MATCH_COMPATIBLE("arm,cortex-a55-pmu"),
+        DT_MATCH_COMPATIBLE("arm,cortex-a57-pmu"),
+        DT_MATCH_COMPATIBLE("arm,cortex-a72-pmu"),
+        DT_MATCH_COMPATIBLE("arm,cortex-a73-pmu"),
+        DT_MATCH_COMPATIBLE("arm,cortex-a76-pmu"),
+        DT_MATCH_COMPATIBLE("arm,cortex-a78-pmu"),
+        DT_MATCH_COMPATIBLE("arm,neoverse-n1-pmu"),
+        { /* sentinel */ },
+    };
+    const struct dt_device_node *node;
+    int irq;
+
+    if ( !cpu_has_pmu || !acpi_disabled )
+        return;
+
+    /* The new vGIC has no hardware-mapped PPIs. */
+    if ( IS_ENABLED(CONFIG_NEW_VGIC) )
+    {
+        printk(XENLOG_WARNING "vPMU: no PMU interrupt with the new vGIC\n");
+        return;
+    }
+
+    node = dt_find_matching_node(NULL, pmu_matches);
+    if ( !node )
+        return;
+
+    irq = platform_get_irq(node, 0);
+    if ( irq < NR_GIC_SGI || irq >= NR_GIC_LOCAL_IRQS )
+    {
+        printk(XENLOG_WARNING "vPMU: %s does not use a PPI\n",
+               dt_node_full_name(node));
+        return;
+    }
+
+    pmu_irq = irq;
+    vpmu_init_percpu();
+}
+
+static int cpu_vpmu_callback(struct notifier_block *nfb, unsigned long action,
+                             void *hcpu)
+{
+    if ( action == CPU_DYING && pmu_irq )
+        release_irq(pmu_irq, NULL);
+
+    return NOTIFY_DONE;
+}
+
+static struct notifier_block cpu_vpmu_nfb = {
+    .notifier_call = cpu_vpmu_callback,
+};
+
+static int __init cpu_vpmu_notifier_init(void)
+{
+    register_cpu_notifier(&cpu_vpmu_nfb);
+
+    return 0;
+}
+__initcall(cpu_vpmu_notifier_init);
+
 int vcpu_vpmu_init(struct vcpu *v)
 {
     if ( !is_vpmu_domain(v->domain) )
         return 0;
 
     v->arch.vpmu = xzalloc(struct vpmu);
+    if ( !v->arch.vpmu )
+        return -ENOMEM;
+
+    if ( pmu_irq )
+        vgic_map_hw_ppi(v, GUEST_PMU_PPI, pmu_irq);
 
-    return v->arch.vpmu ? 0 : -ENOMEM;
+    return 0;
 }
 
 void vcpu_vpmu_free(struct vcpu *v)
diff --git a/xen/include/public/arch-arm.h b/xen/include/public/arch-arm.h
index 61f96d80cb..ffa550db8f 100644
--- a/xen/include/public/arch-arm.h
+++ b/xen/include/public/arch-arm.h
@@ -508,6 +508,7 @@ typedef uint64_t xen_callback_t;
 
 /* Interrupts */
 
+#define GUEST_PMU_PPI           23
 #define GUEST_TIMER_VIRT_PPI    27
 #define GUEST_TIMER_PHYS_S_PPI  29
 #define GUEST_TIMER_PHYS_NS_PPI 30
-- 
2.43.0


