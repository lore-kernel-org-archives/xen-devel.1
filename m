Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FD1606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ob/5Sr1
Received: from list by lists.xenproject.org with outflank-mailman.1555011.1725177 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhc-0006re-Fp; Sat, 02 Jan 2027 11:55:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555011.1725177; Sat, 02 Jan 2027 11:55:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhc-0006rX-Bu; Sat, 02 Jan 2027 11:55:16 +0000
Received: by outflank-mailman (input) for mailman id 1555011;
 Sat, 02 Jan 2027 11:55:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xjxhb-0006pO-IK
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 11:55:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjxha-00GLMa-OC
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 12:55:14 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e532-2eae-0a2a0a5409dd-0a2a4501e2b8-36
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:14 +0100
Received: from [209.85.210.173] (helo=mail-pf1-f173.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e5a1-5bcc-0a2a45010019-d155d2adddc5-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:14 +0100
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8f2a3f8942aso2606119b3a.1
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 03:55:14 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb79f00fd9sm68688109a91.14.2027.01.02.03.55.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 03:55:12 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798890913; x=1799495713; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jTQUSS4QtF0X6XINfqzYUQvkqeTH5UgUJn2ctkCmPWY=;
        b=0Ob/5Sr11fHX/GSjzwc2ffIiKuChHDDrxFZnJwRj9+5I7vqQj9dsarZT8srF2n5A7m
         jYqT/os7INNXa1E9h1N9swoW5Q0ZvbM7DSXMGbZ1EN1B2qasa0ILVRHc5fImo52FxhM5
         rWKoZfv+ddz+XURC0DvfaO8EkcHzLq/tEe6uh2FtDEFuvCXwfS2RnescEiEHBgsergMg
         T50azQFlXHFHrQRrShiX6z8NPWHW+TvyTm0XalHWZxvxnZ7tN4qNLgBscCilUBofnXOa
         yh6Ew4vnv6eUpDz/q0Osc/CwoPo+iJZubhRdBC4p0vyOL/8jfvLdkWIBk7vesvOjuayr
         tdvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890913; x=1799495713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTQUSS4QtF0X6XINfqzYUQvkqeTH5UgUJn2ctkCmPWY=;
        b=UehIcpOkrv8HmuJoYFq+BzWFWa9Tn06mhTaTGvirPMC/RJHNLqbZM3djAyGgnHLu6l
         L/xTW0Jt9kc0W6LOzD5xQjEvLuLpUZvXvUYqGOqSKm5Ik8x8BHtF9cRK6LEZ5Qq08Hc/
         wny8pS8S2PX3S2YANBpyuwjmpEmWfMWT4L4/rkxshsGYMadDKDEIUQYQc0RNUiIgTGk5
         VKa9WFddMAwhKdQs5oMjuU4GkMZZjnpx1VdUsA0o8K/FJexlDVm2L6rEMzkR4w6LWPzY
         IXHSIpnIpgWZ1Yqf1wyuXIVCrFyhSy2+9wUWDyNZ34aWvobhpGaEU844yM6eduU/Cndq
         SyVQ==
X-Gm-Message-State: AB4q+uEj8mNLHX/hbZLumcrlDTv9/OPa845TK6msT/qMrF5rMFE45bxB
	sgPgcc5nOrIuMXSzEyCXqHkiHgRsN4mVjpFQsbFwMN9kMi4Frp0wnGo2C3cwjbA0
X-Gm-Gg: AZFdTZfHglmIBbU8cZnSkh0IFaSjEaF7bZCUozBAPIEtHf4Vl5pI/0yuti9xW6V/GMS
	NhpENc/ONYZ9Ri1UQr5u8BIpz3d0A6cqdjrtbOgjlTKzP8F5XgxxwNe/PjHXJj8LxDzzRkbbDQ9
	yhZt0wSuEGmMM7T9w8I+KvyAGa5OleKEBUWs4wWC4Ojy+eo+LhKR8BeCM6JfmnXp0jkuEYl+Seh
	d0nEnMZI9JZb6EKKIEUD2xS5N4muih21fzy9wxhHm9YO9Pu+QNwDFNy66HYRCMPIFOHdC0O7OKw
	/pafuqLdKLfMJIa7tou2H6sfItx1xMkVKfwrjn8u7PaNCKuvSsQaLUdglmqsm98a4N8sNJIXBLC
	XDSJxYaV5tdjErDphSf77UE84dFiO6qeQGo9TSkp5hSHuHK+k6Flb93cKysaEO3rLbDC+KURKVu
	r2bnXFwn0U85hODQgD1H+22TKlRbXP0BSHGi15o0sOSI8mMrJ/FhoxdnTXJYVa+c0mPA4eKB9t0
	3jAwXwO/vBiWusz08bjPThWR1dZ1Jp3uf+19toyDwX0YdvbjZe94mHVVxKC1CN8wCtwXPjoOxiX
	LSEim/S/76+I8e3BDYxr0HmZ9bKekJObH0Cgc/4FcocpIl4Fj08O78pm9gkIQQTGWBk/qAQk+3T
	63WfH7jfPTROzFieQFP5H8ZpsusS1HfQEjw==
X-Received: by 2002:a17:90b:54cb:b0:3bc:5add:4db4 with SMTP id 98e67ed59e1d1-3bc5add5698mr16267885a91.29.1798890912535;
        Sat, 02 Jan 2027 03:55:12 -0800 (PST)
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
Subject: [PATCH v3 1/6] xen/arm: Save and restore PMU registers for vPMU domains
Date: Sat,  2 Jan 2027 11:54:27 +0000
Message-ID: <20270102115433.1018827-2-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
References: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1798890914-4DD595FD-1D470C01/0/0
X-purgate-type: clean
X-purgate-size: 8631
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With vPMU enabled the guest accesses the PMU registers directly, but
they are not part of the vCPU context. A vCPU therefore sees, and can
modify, the counters of any other vCPU scheduled on the same pCPU.

Save the PMU state of vPMU vCPUs when switching out and restore it when
switching in. On save, stop the PMU and clear the enable, interrupt
enable and overflow bits, so nothing counts or raises an interrupt
while another vCPU or the idle vCPU runs.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
 xen/arch/arm/Makefile                |   1 +
 xen/arch/arm/domain.c                |   7 ++
 xen/arch/arm/include/asm/cpregs.h    |  11 +++
 xen/arch/arm/include/asm/domain.h    |   1 +
 xen/arch/arm/include/asm/processor.h |   2 +
 xen/arch/arm/include/asm/vpmu.h      |  12 +++
 xen/arch/arm/vpmu.c                  | 110 +++++++++++++++++++++++++++
 7 files changed, 144 insertions(+)
 create mode 100644 xen/arch/arm/include/asm/vpmu.h
 create mode 100644 xen/arch/arm/vpmu.c

diff --git a/xen/arch/arm/Makefile b/xen/arch/arm/Makefile
index 2e4fcd4350..b5fb7420ff 100644
--- a/xen/arch/arm/Makefile
+++ b/xen/arch/arm/Makefile
@@ -69,6 +69,7 @@ endif
 obj-$(CONFIG_VM_EVENT) += vm_event.o
 obj-y += vtimer.o
 obj-$(CONFIG_SBSA_VUART_CONSOLE) += vpl011.o
+obj-y += vpmu.o
 obj-y += vsmc.o
 obj-y += vpsci.o
 obj-$(CONFIG_HWDOM_VUART) += vuart.o
diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index 589dd48002..cceb5e1e45 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -32,6 +32,7 @@
 #include <asm/vfp.h>
 #include <asm/vgic.h>
 #include <asm/vpci.h>
+#include <asm/vpmu.h>
 #include <asm/vpsci.h>
 #include <asm/vtimer.h>
 
@@ -114,6 +115,7 @@ static void ctxt_switch_from(struct vcpu *p)
     /* Arch timer */
     p->arch.cntkctl = READ_SYSREG(CNTKCTL_EL1);
     virt_timer_save(p);
+    vpmu_save(p);
 
 #ifdef CONFIG_ARM_32
     p->arch.joscr = READ_CP32(JOSCR);
@@ -266,6 +268,7 @@ static void ctxt_switch_to(struct vcpu *n)
      * timer. The interrupt needs to be injected into the guest. */
     WRITE_SYSREG(n->arch.cntkctl, CNTKCTL_EL1);
     virt_timer_restore(n);
+    vpmu_restore(n);
 
     WRITE_SYSREG(n->arch.mdcr_el2, MDCR_EL2);
 }
@@ -512,6 +515,9 @@ int arch_vcpu_create(struct vcpu *v)
     if ( (rc = vcpu_vtimer_init(v)) != 0 )
         goto fail;
 
+    if ( (rc = vcpu_vpmu_init(v)) != 0 )
+        goto fail;
+
     /*
      * The workaround 2 (i.e SSBD mitigation) is enabled by default if
      * supported.
@@ -531,6 +537,7 @@ void arch_vcpu_destroy(struct vcpu *v)
     if ( is_sve_domain(v->domain) )
         sve_context_free(v);
     vcpu_timer_destroy(v);
+    vcpu_vpmu_free(v);
     vcpu_vgic_free(v);
     free_xenheap_pages(v->arch.stack, STACK_ORDER);
 }
diff --git a/xen/arch/arm/include/asm/cpregs.h b/xen/arch/arm/include/asm/cpregs.h
index 0c534be5bc..c39c7fa5a4 100644
--- a/xen/arch/arm/include/asm/cpregs.h
+++ b/xen/arch/arm/include/asm/cpregs.h
@@ -480,7 +480,18 @@
 #define MIDR_EL1                MIDR
 #define MPIDR_EL1               MPIDR
 #define PAR_EL1                 PAR
+#define PMCCNTR_EL0             PMCCNTR
+#define PMCNTENCLR_EL0          PMCNTENCLR
+#define PMCNTENSET_EL0          PMCNTENSET
 #define PMCR_EL0                PMCR
+#define PMINTENCLR_EL1          PMINTENCLR
+#define PMINTENSET_EL1          PMINTENSET
+#define PMOVSCLR_EL0            PMOVSR
+#define PMOVSSET_EL0            PMOVSSET
+#define PMSELR_EL0              PMSELR
+#define PMUSERENR_EL0           PMUSERENR
+#define PMXEVCNTR_EL0           PMXEVCNTR
+#define PMXEVTYPER_EL0          PMXEVTYPER
 #define SCTLR_EL1               SCTLR
 #define SCTLR_EL2               HSCTLR
 #define TCR_EL1                 TTBCR
diff --git a/xen/arch/arm/include/asm/domain.h b/xen/arch/arm/include/asm/domain.h
index c3d2c4981f..cd99a55117 100644
--- a/xen/arch/arm/include/asm/domain.h
+++ b/xen/arch/arm/include/asm/domain.h
@@ -214,6 +214,7 @@ struct arch_vcpu
     struct vtimer phys_timer;
     struct vtimer virt_timer;
     bool   vtimer_initialized;
+    struct vpmu *vpmu;
 
     /*
      * The full P2M may require some cleaning (e.g when emulation
diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/asm/processor.h
index 0acc73f3ce..e72b96b3ee 100644
--- a/xen/arch/arm/include/asm/processor.h
+++ b/xen/arch/arm/include/asm/processor.h
@@ -446,6 +446,8 @@
 #define HDCR_TPM        (_AC(1,U)<<6)           /* Trap Performance Monitors accesses */
 #define HDCR_TPMCR      (_AC(1,U)<<5)           /* Trap PMCR accesses */
 
+/* PMCR_EL0/PMCR Enable, bit [0] */
+#define PMCR_E          (_AC(1,U) << 0)
 /* PMCR_EL0/PMCR Number of event counters field, bits [15:11] */
 #define PMCR_N_MASK     (_AC(0x1f,U) << 11)
 
diff --git a/xen/arch/arm/include/asm/vpmu.h b/xen/arch/arm/include/asm/vpmu.h
new file mode 100644
index 0000000000..63c2d93342
--- /dev/null
+++ b/xen/arch/arm/include/asm/vpmu.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef ASM__ARM__VPMU_H
+#define ASM__ARM__VPMU_H
+
+struct vcpu;
+
+int vcpu_vpmu_init(struct vcpu *v);
+void vcpu_vpmu_free(struct vcpu *v);
+void vpmu_save(struct vcpu *v);
+void vpmu_restore(struct vcpu *v);
+
+#endif /* ASM__ARM__VPMU_H */
diff --git a/xen/arch/arm/vpmu.c b/xen/arch/arm/vpmu.c
new file mode 100644
index 0000000000..455fe92aa7
--- /dev/null
+++ b/xen/arch/arm/vpmu.c
@@ -0,0 +1,110 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <xen/errno.h>
+#include <xen/macros.h>
+#include <xen/sched.h>
+#include <xen/xmalloc.h>
+
+#include <asm/cpregs.h>
+#include <asm/cpufeature.h>
+#include <asm/sysregs.h>
+#include <asm/vpmu.h>
+
+#define PMU_ALL_COUNTERS    0xffffffffU
+#define PMU_CYCLE_IDX       31
+
+struct vpmu {
+    register_t pmcr;
+    register_t pmselr;
+    register_t pmcnten;
+    register_t pminten;
+    register_t pmovs;
+    register_t pmuserenr;
+    register_t pmccntr;
+    register_t evtyper[32];
+    register_t evcntr[31];
+};
+
+int vcpu_vpmu_init(struct vcpu *v)
+{
+    if ( !is_vpmu_domain(v->domain) )
+        return 0;
+
+    v->arch.vpmu = xzalloc(struct vpmu);
+
+    return v->arch.vpmu ? 0 : -ENOMEM;
+}
+
+void vcpu_vpmu_free(struct vcpu *v)
+{
+    XFREE(v->arch.vpmu);
+}
+
+void vpmu_save(struct vcpu *v)
+{
+    struct vpmu *pmu = v->arch.vpmu;
+    unsigned int i, n;
+
+    if ( !pmu )
+        return;
+
+    pmu->pmcr = READ_SYSREG(PMCR_EL0);
+    WRITE_SYSREG(pmu->pmcr & ~PMCR_E, PMCR_EL0);
+    isb();
+    pmu->pmselr = READ_SYSREG(PMSELR_EL0);
+    pmu->pmcnten = READ_SYSREG(PMCNTENSET_EL0);
+    pmu->pminten = READ_SYSREG(PMINTENSET_EL1);
+    pmu->pmovs = READ_SYSREG(PMOVSSET_EL0);
+    pmu->pmuserenr = READ_SYSREG(PMUSERENR_EL0);
+    pmu->pmccntr = READ_SYSREG(PMCCNTR_EL0);
+    n = pmu_num_cntrs;
+    for ( i = 0; i < n; i++ )
+    {
+        WRITE_SYSREG(i, PMSELR_EL0);
+        isb();
+        pmu->evtyper[i] = READ_SYSREG(PMXEVTYPER_EL0);
+        pmu->evcntr[i] = READ_SYSREG(PMXEVCNTR_EL0);
+    }
+    WRITE_SYSREG(PMU_CYCLE_IDX, PMSELR_EL0);
+    isb();
+    pmu->evtyper[PMU_CYCLE_IDX] = READ_SYSREG(PMXEVTYPER_EL0);
+    WRITE_SYSREG(PMU_ALL_COUNTERS, PMCNTENCLR_EL0);
+    WRITE_SYSREG(PMU_ALL_COUNTERS, PMINTENCLR_EL1);
+    WRITE_SYSREG(PMU_ALL_COUNTERS, PMOVSCLR_EL0);
+    WRITE_SYSREG(0, PMUSERENR_EL0);
+    isb();
+}
+
+void vpmu_restore(struct vcpu *v)
+{
+    const struct vpmu *pmu = v->arch.vpmu;
+    unsigned int i, n;
+
+    if ( !pmu )
+        return;
+
+    n = pmu_num_cntrs;
+    for ( i = 0; i < n; i++ )
+    {
+        WRITE_SYSREG(i, PMSELR_EL0);
+        isb();
+        WRITE_SYSREG(pmu->evtyper[i], PMXEVTYPER_EL0);
+        WRITE_SYSREG(pmu->evcntr[i], PMXEVCNTR_EL0);
+    }
+    WRITE_SYSREG(PMU_CYCLE_IDX, PMSELR_EL0);
+    isb();
+    WRITE_SYSREG(pmu->evtyper[PMU_CYCLE_IDX], PMXEVTYPER_EL0);
+    WRITE_SYSREG(pmu->pmselr, PMSELR_EL0);
+    WRITE_SYSREG(pmu->pmccntr, PMCCNTR_EL0);
+    WRITE_SYSREG(pmu->pmuserenr, PMUSERENR_EL0);
+    WRITE_SYSREG(PMU_ALL_COUNTERS, PMOVSCLR_EL0);
+    WRITE_SYSREG(PMU_ALL_COUNTERS, PMINTENCLR_EL1);
+    WRITE_SYSREG(PMU_ALL_COUNTERS, PMCNTENCLR_EL0);
+    isb();
+    WRITE_SYSREG(pmu->pmovs, PMOVSSET_EL0);
+    WRITE_SYSREG(pmu->pminten, PMINTENSET_EL1);
+    WRITE_SYSREG(pmu->pmcnten, PMCNTENSET_EL0);
+    isb();
+    WRITE_SYSREG(pmu->pmcr, PMCR_EL0);
+    isb();
+}
-- 
2.43.0


