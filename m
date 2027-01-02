Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833A0606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7iqGh1g
Received: from list by lists.xenproject.org with outflank-mailman.1555014.1725196 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhl-0007LC-1q; Sat, 02 Jan 2027 11:55:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555014.1725196; Sat, 02 Jan 2027 11:55:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhk-0007L4-Uz; Sat, 02 Jan 2027 11:55:24 +0000
Received: by outflank-mailman (input) for mailman id 1555014;
 Sat, 02 Jan 2027 11:55:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xjxhj-0007JE-1I
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 11:55:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjxhi-00A4vP-EX
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 12:55:22 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e547-8faa-0a2a0a5109dd-0a2a450c99d8-34
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:22 +0100
Received: from [209.85.210.180] (helo=mail-pf1-f180.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e5a8-f479-0a2a450c0019-d155d2b4bc87-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:22 +0100
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8f27d31fc4cso5946168b3a.0
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 03:55:21 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb79f00fd9sm68688109a91.14.2027.01.02.03.55.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 03:55:19 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798890920; x=1799495720; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJg0eWcoqCtnnLLnP3UZAsReHQebS4gD3IbDFZRV+3U=;
        b=i7iqGh1gzRwn8pzIw5Dy1T3pp378v7hu6yO5EXkALRaNstQxqTFJ4RxP0W/jl66C//
         aEKC1qUAfR0G+Nidh+nnyIxjN1JqFSjekmJefZn8lVqEc+kLD0/sl9GkHU7sKyreY+jV
         oculNdacLc3/OanUhrUjhkT+UzomFHgoH6mDrTHtelZ20S8dp6k0VyyTfHr9CY2e+MSH
         6sDe0e94IJpPYlM+NP/FWZx14S/JtNhrWkNUs5Wm7pKhsYTh9mOc4CsTF/m9ey3Jl1eL
         uyax5jXHnYPuqXXEzq0bH/AX5ihGCU36r1MG7OX2bBcKznE8EXDaSPEYk+vTA6DV+Xme
         I9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890920; x=1799495720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJg0eWcoqCtnnLLnP3UZAsReHQebS4gD3IbDFZRV+3U=;
        b=bEUE7sq8x9oMt88q/Y40oTFEHEi75xelpLWD+6qOxbH7GO/HJFSCifVCTlXqpygWA7
         NOerBopWWmrtPu7SP5I7mFvzCFgVGahdR9ojkS+D5APCjm5xjCwA6gqv2AJ0pikHUFmT
         Nc2L8RmLEyhJwpcbte3lfVWpzNoMvP4GyIK0xbRH9nzIKHbwnysyLDIiuheDDceM50Ac
         84x/q5s2AEwANJl2cU/92/rGBRTVhK5ZSanMnO5F+n2gzuA9MwmxmrHNJ2L8v8BLpN54
         IF28CIlVAqV/a2+LNYnZwaiV/9VEE1L2Kw7Iao97ew8kniFZ+N0nNEI7IjkMDr/cpd0P
         Apdw==
X-Gm-Message-State: AB4q+uFNneJJJZIBiXqvVKEdO0JMz0LMfHrkhIdRaIiy0+0RwMINjLJf
	VdljinC34NyDirBZMAGlJ2x30MTZVedNlP14TOdm5RAZkkkLF56xZC4XTnOxISs8
X-Gm-Gg: AZFdTZc2/1iBmQLEgvP3TfHb5D6g9qtgM/8+hVT5KrwIrdIj/F1bIzE2lwGtF1v2/LS
	DR1+0+E6D0/uV5GBq36bZYQ+h8aO2bxB1V+h7X3P2tfBYrGbEWTrb6Ii7kd2RV78DSNi4LhQylp
	B8uhAlkzSG9GbwSPVR1l5CYCeh6J3izF1nRiTosL1RL8shNRe/h25YMeJJzXIvdpvAqKAZkIlzK
	LOT8TacGT82GRQ8t5BWg1hYnxkJI4zcDWGbKQwC5EVZpieX6VGXw8241rMkg2eFnHKoFTJ+by4I
	STRRj1+OA+LPUTa8EwuPlmDV4ccuv5Qkm2E/2gPZcSozgF/f5iwSdguz9Ab/a6VOuoVMgDBIYE1
	0IohSUz2NsfH+6s9Ze4SMBsoybIEvKX9ZZmMYODrSLOfNBGUyNaZ+3Ummyl+U+kJzwXW6cWQU8i
	SwJGzkr9y8yVNzqcIvYXzm/YVP5hFXUohz8VC/dIfUqxLGsQ7MdaMz8JTEjhJZdZtxBM3Wt+ttA
	mMo6KlIuOBwreHyQ4Ozn4fgbYTZuUHcWB5Oy2Rm5c9RS7TUqq+BQHiBd8McCSdgb7rCgJyRGWSQ
	hbX+xBetJYU7gVuIfRUfJO1PjoYTxC21viRpIxvE96WTveZe/JoZAGB957NbffxR7gUXDJKQ+BS
	Jd5M5Mzcg6xL/E4clls1M/3scXTFEjSXcPGhOFjrzG4pLBuXNpc8LYig=
X-Received: by 2002:a17:90b:380c:b0:3bb:c759:200b with SMTP id 98e67ed59e1d1-3bbc7592293mr31060873a91.13.1798890920203;
        Sat, 02 Jan 2027 03:55:20 -0800 (PST)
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
Subject: [PATCH v3 3/6] xen/arm: Forward the PMU overflow interrupt to vPMU domains
Date: Sat,  2 Jan 2027 11:54:29 +0000
Message-ID: <20270102115433.1018827-4-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
References: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798890922-51737A5B-7B2C33F4/0/0
X-purgate-type: clean
X-purgate-size: 8370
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
vPMU vCPU runs is marked stray, and the vGIC deactivates it on the next
entry to a guest.

The PPI is taken from the first PMU node found in the host device tree.
The new vGIC has no hardware-mapped PPIs, so there the vPMU gets no
interrupt.

Assisted-by: Claude:claude-opus-5-5
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
Changes in v3:
- Mark a stray PPI with vgic_hw_ppi_stray(), and drop
  vpmu_update_irq() and pmu_irq_set_active().
- Inject with vgic_inject_irq().

Changes in v2:
- Link the virtual PPI when the vCPU is created.
- Do not deactivate a stray PPI while the running vCPU's virtual PPI
  waits for its EOI.

 xen/arch/arm/domain.c           |   3 +
 xen/arch/arm/include/asm/vpmu.h |   2 +
 xen/arch/arm/setup.c            |   2 +
 xen/arch/arm/smpboot.c          |   2 +
 xen/arch/arm/vpmu.c             | 123 +++++++++++++++++++++++++++++++-
 xen/include/public/arch-arm.h   |   1 +
 6 files changed, 132 insertions(+), 1 deletion(-)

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
index 63c2d93342..29ce66232f 100644
--- a/xen/arch/arm/include/asm/vpmu.h
+++ b/xen/arch/arm/include/asm/vpmu.h
@@ -4,6 +4,8 @@
 
 struct vcpu;
 
+void vpmu_init(void);
+void vpmu_init_percpu(void);
 int vcpu_vpmu_init(struct vcpu *v);
 void vcpu_vpmu_free(struct vcpu *v);
 void vpmu_save(struct vcpu *v);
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
diff --git a/xen/arch/arm/vpmu.c b/xen/arch/arm/vpmu.c
index 455fe92aa7..2f97f768c5 100644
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
@@ -25,14 +33,127 @@ struct vpmu {
     register_t evcntr[31];
 };
 
+static unsigned int __ro_after_init pmu_irq;
+static DEFINE_PER_CPU(struct irqaction, pmu_irqaction);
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
+        vgic_hw_ppi_stray(pmu_irq);
+        return;
+    }
+
+    vgic_inject_irq(v->domain, v, GUEST_PMU_PPI, true);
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


