Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA3A606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMzNIabs
Received: from list by lists.xenproject.org with outflank-mailman.1548786.1722781 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq1u-00041r-I3; Thu, 24 Dec 2026 21:07:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548786.1722781; Thu, 24 Dec 2026 21:07:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq1u-00041g-Dz; Thu, 24 Dec 2026 21:07:18 +0000
Received: by outflank-mailman (input) for mailman id 1548786;
 Thu, 24 Dec 2026 21:07:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xgq1s-0003yw-Ml
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 21:07:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgq1r-00E8Bf-Qy
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 22:07:15 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8907-2eae-0a2a0a5409dd-0a2a4509d4a6-20
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:15 +0100
Received: from [74.125.82.176] (helo=mail-dy1-f176.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8982-be1a-0a2a45090019-4a7d52b0ac6c-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:15 +0100
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38d03109f4cso1606730eec.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:07:15 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm58042198c88.8.2026.12.24.13.07.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:07:13 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798146433; x=1798751233; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/Jw46s4UoipoB8ZRcY4CSD5Y0Qsc6Cjekg/0B3f/lU=;
        b=wMzNIabsVODCgqyG2bfqWQAirIXAJobg59xrgE2+zDgcr7X6Rk1QnlaonPj/t8+vJ7
         JKjpNbar0NVhWi5Zfa8Fy3T47mYlykcDZyd8WOX/t48JxyeQHEFcTDbRNR9eswOLvc0k
         +oTiZ7GMLiloI2QdHphqDZtDRkBrZxP3C828GPUaC8KZKHcGEnAtC1+o/5NSa91UzdQ9
         ivToVuQt7+W+Zjza4O055yY3kqTU4KDBPPkS1spG9d5ToS+tglKijWm3Q0HStSZGNG0c
         8213V5Kc9a8rhkdjK0PX+l17dT0bQX/Zu4gcUsBf4ChpK5D1rkPMGYbwX4+t4EP2j6zX
         HmOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146433; x=1798751233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v/Jw46s4UoipoB8ZRcY4CSD5Y0Qsc6Cjekg/0B3f/lU=;
        b=OjOlQe7N4CZUISqyjfD2Y6tlvQ9q0Pm0M4bWO1kyEjkVDcqYSPlzMmzifBm4k9cwAk
         1jFk8oir6hkEvDDhctmUg2Wu1jOPfnLTBk9ERK3FCzmop60js9dSjhEsXlGvy0JEhInb
         X/ZCyv47REkMN9Lf37EDy1s+JTyt70ngIqjJql+/EiEfuKbaZoQlfVNxoxxvLg95buJH
         a0ZCqMYZz7a63Nh3JjmMDo/NWlQeoSMf6s+fmwDgiz4fFTx3DXmeo1P2FSwGSzz3oboR
         NjwEUvU5W5hvhnYt/n4Rk0r1s8Zs5c9IPSkWGdECTIh2S3oPUe+x4tGbI6imR9HE/YFi
         BXDA==
X-Gm-Message-State: AB4q+uHjzJzBC3DkAnyp5gCQ/gOIfYbDR9yGKs1Ekmvi+m49bq/n0+JS
	BKidkLm9Xz/LK9ZfikcI/K7a6BGqDFYSFuhGjIsHxPelY9rUTCktyFmdODFJ/g==
X-Gm-Gg: AZFdTZcm1N5MXg0RTdx254Wvd+NeKKIccdo4RoDrBP43xxEPFzsTYPEQMwUybQiKLxf
	Pfi9VfFTkRqq+R421hxvjNU4DhfAFzIPALOYGR7XmR6W7MNsCldX/Dp4dDfp4eZi+uX40LFumCM
	ZWAtFJhfHcjz8pdi+nmq0PZuaWuOY5eCXCbG16vDT8C2IbC9gsTfTsg2rq3eXiMh2JAK7kPLI17
	F5uMF+yN1Rax1jVdPiG2+sr5oLhbzutiVfImpLr2i9Fw/NnfDrEq7xjA0UM9WsOV4Cg8FC/wLuX
	3kKl7rdslW0T8LSfixxOWor9WmL5qHI85lCIZoSLE6bdTR0ELnvJjORyKir03zmcFzxJGbZXNi1
	tpy2jjVTjdmCj2nKDK2rcWHhZ5Xm0MDcruuxLu323FZMzhxq5efyxR6rtKU8hdA4UE19lJMbF0U
	gczGJEKUy3dxSszdritDK8QciZdpY8g3ciup808F/ehYCruXAF6m8HM6/cqxVUVjWKUIrfEdOG+
	RJCT9Wu14www1npnkcbPxKje9EBd0QCAwrxV0rIBPx+AJML2Kvv/6rp8WV5M3oPJpHlTEjfp36T
	uINyw30EdDlnLZ81HOx1/NSskJWkwjaVD25ZMQ/xq9a4mL0uDB/wh19g+xxlaj3gO1bFkXC6NwB
	jcQ==
X-Received: by 2002:a05:701a:cc50:10b0:1b7:8467:f7ee with SMTP id a92af1059eb24-1c9b893e84amr9179761c88.31.1798146433403;
        Thu, 24 Dec 2026 13:07:13 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Leonid Komarianskyi <leonid_komarianskyi@epam.com>,
	Daisuke Nishimura <nishimura@valinux.co.jp>,
	Deepak Das <deepakdas.linux@gmail.com>
Subject: [PATCH 3/6] xen/arm: Forward the PMU overflow interrupt to vPMU domains
Date: Thu, 24 Dec 2026 21:06:07 +0000
Message-ID: <20261224210611.146084-4-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224210611.146084-1-deepakdas.linux@gmail.com>
References: <20261224210611.146084-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798146435-3AAD8034-FA3F5679/0/0
X-purgate-type: clean
X-purgate-size: 9025
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMU overflow interrupt is a PPI, which the vGIC cannot route to a
guest, so a vPMU guest cannot use sampling.

Handle the PPI in Xen and inject GUEST_PMU_PPI into the running vCPU as
a hardware-mapped virtual PPI. Xen only drops the priority of the PPI,
which stays active until the guest's EOI deactivates it through the HW
bit of the LR. Nothing needs to be masked, and Xen is not entered when
the guest completes the interrupt.

The vGIC moves the active state of the PPI with the vCPU. vpmu_save()
runs before gic_save_state(), so the PMU has lowered the interrupt by
the time the PPI is deactivated on the old pCPU. A PPI taken while no
vPMU vCPU runs is deactivated on the next exit from a guest.

The PPI is taken from the first PMU node found in the host device tree.
The new vGIC has no hardware-mapped PPIs, so there the vPMU gets no
interrupt.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
 xen/arch/arm/domain.c           |   3 +
 xen/arch/arm/include/asm/vpmu.h |   3 +
 xen/arch/arm/setup.c            |   2 +
 xen/arch/arm/smpboot.c          |   2 +
 xen/arch/arm/traps.c            |   3 +
 xen/arch/arm/vpmu.c             | 139 ++++++++++++++++++++++++++++++++
 xen/include/public/arch-arm.h   |   1 +
 7 files changed, 153 insertions(+)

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
index 455fe92aa7..e666099e19 100644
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
@@ -25,6 +33,137 @@ struct vpmu {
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
+    vgic_inject_hw_ppi(v, GUEST_PMU_PPI, irq_to_desc(irq));
+}
+
+/* Called on exit from a guest, after the LRs have been synced. */
+void vpmu_update_irq(struct vcpu *v)
+{
+    /* A stray PPI has had its priority dropped by now. */
+    if ( unlikely(this_cpu(pmu_stray_active)) )
+    {
+        pmu_irq_set_active(false);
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


