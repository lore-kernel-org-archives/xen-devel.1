Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBABD606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+/BeOp1
Received: from list by lists.xenproject.org with outflank-mailman.1555021.1725226 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhw-0008G4-T7; Sat, 02 Jan 2027 11:55:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555021.1725226; Sat, 02 Jan 2027 11:55:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhw-0008Fs-OH; Sat, 02 Jan 2027 11:55:36 +0000
Received: by outflank-mailman (input) for mailman id 1555021;
 Sat, 02 Jan 2027 11:55:36 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xjxhv-0008CH-RL
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 11:55:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjxhv-006OAx-8J
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 12:55:35 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e5b7-02d0-0a2a0a5309dd-0a2a4503dd9a-0
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:35 +0100
Received: from [209.85.216.44] (helo=mail-pj1-f44.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e5b5-b64b-0a2a45030019-d155d82cbc7c-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:35 +0100
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3bb73499772so6063853a91.0
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 03:55:34 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb79f00fd9sm68688109a91.14.2027.01.02.03.55.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 03:55:32 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798890933; x=1799495733; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90VPbd2NcJaFPuUaX6wyc7cBB5jBPZLewGMLFHsOHpQ=;
        b=p+/BeOp1bytJhB88CmFNl1067AQze2/MKYJ6dFVPUiGrhgfjHwfJkUD7nAUoizpODa
         I8mMcW+K8w+IwuMieqKv1nciBg3R2ylRTbOVmMpASBOTJKbbqIoi8PEOoamZvJqJlIfI
         XPB1uyDcBR9HTgZ0k0ndIcuwNi2vLyl21vhosT9ay1YpIf6x6GGB4SGCpbBObqh23XNO
         8cGK2kG705R8Y/LeeVrzjqglwDtfMMeZZ4DmfZlHBJcdhYUMN4OGYKCoERccG+o6AVhH
         UkwTl1kdK+uoVNDEP+9fPM0+0luEA7w+x3QqsTuB9EXscBj982ak/XbY9oIcc5Bi+3Gi
         3qZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890933; x=1799495733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=90VPbd2NcJaFPuUaX6wyc7cBB5jBPZLewGMLFHsOHpQ=;
        b=KYRVE7WcFYxYDYomqY4PYJgwdk/u1NJua0VeU/YB7lB39OfRGSp+igouNrbxnD3J33
         Ly5P/JhqZqrNEhmxOtRRn1JuursahvSMM7IIrj550zq+vny3CtQeSQBs+95lUzJJvJOp
         931v9o0NuOLFCy/EZBhxVuiDUZtNExOjvxYo5x/j6okTiMC9UF95aq5gA7k0ZrKAJ6RF
         ENgPOXtWs+RYALQYpdFZ0mwUgzHmYBB2s/LaiBV4sRN51wa7pQZPgzdrXEt8VCjwe9WK
         NgJWMjVdoHT3DDph06qSa/xJMIJzp7GYMl80l0odjb/0mfKmIK0NRwwL5jk+XfOkeHVF
         jRag==
X-Gm-Message-State: AB4q+uFSrL/ghv6Q3Fap1lkUOovPcsZ3HkPirVhSdIuY9wkWC5OBen8C
	U41/OKbA65eoQiZE4YVxlIATZP9Jwakk9uOYtPiY1I10sLsccl/eWBuuFq1K8UKZ
X-Gm-Gg: AZFdTZd+zxdYmzH239clAa2cS7TrzIpVonotToubdRowZeCYhCIloqV9qJT7M8sIR1e
	Dt3dLYKeaERLqo4WsGZnfS0NBgi7KggZC6LnVzhZwLdkD2lsxwn/E7QoeitAtqbftVSXQ0zgptG
	6UO7Pn1Us2v+lLg3Z8VyWaYfx8rJWhN22+ZvdXyiGRhCkS1LDMBhhebgfJbQuEpwOV39E2H0MP8
	BhuXjPjvVYD2qDm0GsH8VzbyxXGavjkLjYL+NkZHf59F+8RRt8D/7bZ6NAhzP6JMyouca+ddQtL
	bl03OqNIKz+BCrUpgrmUnc0l9qe+phFni9XEzVXMNRIrqeqsAiXFbTTG3HydnxGNLirRU0DHSg1
	Xi323RJUdO3U2sTqP/It2EAE7waop+Ls60s5t7S/0ki3K9u46h5BuLHmOgoK7hwEKVOR4V+sxj4
	cYFM8SoZj2msqHfwR9+zzFvgQiZU2TQf77oNluXOw/YKAONiWhqjfj/YJEpQoa3EbOIqwKb+oTp
	asAXb6JYLkBwpid1p5ei69vhesNYST7Oi5L+cQ20Nz2SZnSMU42HZA3BXknluW84ISVFAKUL90z
	63du+YQkxx68mfCF7T8FhsNvTze2MmV6esfzAVIsq82F6oc3cX7jS1GcqQviIePPaZal6d4hNh+
	D3yKMAa0NlYBnH2MVSyOafg80qQN+/okHWA==
X-Received: by 2002:a17:90b:4aca:b0:3bc:d1a1:480a with SMTP id 98e67ed59e1d1-3bcd1a148e4mr10064036a91.29.1798890933059;
        Sat, 02 Jan 2027 03:55:33 -0800 (PST)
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
	Deepak Das <deepakdas.linux@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v3 6/6] xen/arm: Allow vPMU for the hardware domain
Date: Sat,  2 Jan 2027 11:54:32 +0000
Message-ID: <20270102115433.1018827-7-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
References: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1798890935-3255B87D-337A8390/0/0
X-purgate-type: clean
X-purgate-size: 6963
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vpmu flag can only be set by the toolstack, so the hardware domain
never gets access to the PMU.

Add a "vpmu" sub-option to the "dom0" parameter. As for the timer, the
hardware domain uses the host PMU PPI, and Xen creates a PMU node in its
device tree, since the host PMU node is skipped by handle_node().

Assisted-by: Claude:claude-opus-5-5
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
Changes in v3:
- Context only.

Changes in v2:
- Follow the changes to patch 3.

 docs/misc/xen-command-line.pandoc |  7 +++++
 xen/arch/arm/domain.c             |  3 ++-
 xen/arch/arm/domain_build.c       | 44 +++++++++++++++++++++++++++++++
 xen/arch/arm/include/asm/vpmu.h   |  2 ++
 xen/arch/arm/vpmu.c               | 11 +++++---
 5 files changed, 63 insertions(+), 4 deletions(-)

diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-line.pandoc
index f14a989fe8..b3ac0df921 100644
--- a/docs/misc/xen-command-line.pandoc
+++ b/docs/misc/xen-command-line.pandoc
@@ -805,6 +805,8 @@ Specify the bit width of the DMA heap.
 
     = List of [ sve=<integer> ] (Arm64)
 
+    = List of [ vpmu=<bool> ] (Arm)
+
 Controls for how dom0 is constructed on x86 systems.
 
 *   The `pv` and `pvh` options select the virtualisation mode of dom0.
@@ -895,6 +897,11 @@ Enables features on dom0 on Arm systems.
     option is provided with a positive non zero value, but the platform doesn't
     support SVE.
 
+*   The `vpmu` boolean gives Dom0 access to the PMU, see the `vpmu` option
+    in xl.cfg(5). It defaults to false. On systems with different types of
+    CPUs, the vCPUs of Dom0 must be restricted (e.g. using a cpupool) to
+    CPUs with the same PMU.
+
 ### dom0-cpuid
     = List of comma separated booleans
 
diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index b5666dac9e..2066421c53 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -744,7 +744,8 @@ int arch_domain_create(struct domain *d,
             BUG();
     }
 
-    if ( is_vpmu_domain(d) && !vgic_reserve_virq(d, GUEST_PMU_PPI) )
+    if ( is_vpmu_domain(d) && vpmu_get_irq(d) &&
+         !vgic_reserve_virq(d, vpmu_get_irq(d)) )
         BUG();
 
     /*
diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index 0c46a1b4d8..2ab042ebe5 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -37,6 +37,7 @@
 #include <asm/arm64/sve.h>
 #include <asm/cpufeature.h>
 #include <asm/domain_build.h>
+#include <asm/vpmu.h>
 #include <xen/event.h>
 
 #include <xen/irq.h>
@@ -54,6 +55,8 @@ integer_param("dom0_max_vcpus", opt_dom0_max_vcpus);
 static bool __initdata opt_ext_regions = true;
 boolean_param("ext_regions", opt_ext_regions);
 
+static bool __initdata opt_dom0_vpmu;
+
 static u64 __initdata dom0_mem;
 static bool __initdata dom0_mem_set;
 
@@ -70,6 +73,13 @@ custom_param("dom0_mem", parse_dom0_mem);
 int __init parse_arch_dom0_param(const char *s, const char *e)
 {
     long long val;
+    int rc;
+
+    if ( (rc = parse_boolean("vpmu", s, e)) >= 0 )
+    {
+        opt_dom0_vpmu = rc;
+        return 0;
+    }
 
     if ( !parse_signed_integer("sve", s, e, &val) )
     {
@@ -1531,6 +1541,33 @@ int __init make_timer_node(const struct kernel_info *kinfo)
     return res;
 }
 
+static int __init make_pmu_node(const struct kernel_info *kinfo)
+{
+    struct domain *d = kinfo->bd.d;
+    void *fdt = kinfo->fdt;
+    unsigned int irq = vpmu_get_irq(d);
+    gic_interrupt_t intr;
+    int res;
+
+    if ( !is_vpmu_domain(d) || !irq )
+        return 0;
+
+    res = fdt_begin_node(fdt, "pmu");
+    if ( res )
+        return res;
+
+    res = fdt_property_string(fdt, "compatible", "arm,armv8-pmuv3");
+    if ( res )
+        return res;
+
+    set_interrupt(intr, irq, 0xf, DT_IRQ_TYPE_LEVEL_HIGH);
+    res = fdt_property_interrupts(kinfo, &intr, 1);
+    if ( res )
+        return res;
+
+    return fdt_end_node(fdt);
+}
+
 static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
                               struct dt_device_node *node,
                               p2m_type_t p2mt)
@@ -1715,6 +1752,10 @@ static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
         if ( res )
             return res;
 
+        res = make_pmu_node(kinfo);
+        if ( res )
+            return res;
+
         res = make_memory_node(kinfo, addrcells, sizecells,
                                kernel_info_get_mem(kinfo));
         if ( res )
@@ -2066,6 +2107,9 @@ void __init create_dom0(void)
     if ( iommu_enabled )
         dom0_cfg.flags |= XEN_DOMCTL_CDF_iommu;
 
+    if ( opt_dom0_vpmu && vpmu_is_available )
+        dom0_cfg.flags |= XEN_DOMCTL_CDF_vpmu;
+
     if ( opt_dom0_sve )
     {
         unsigned int vl;
diff --git a/xen/arch/arm/include/asm/vpmu.h b/xen/arch/arm/include/asm/vpmu.h
index dc968727d2..fd6e2c7ae3 100644
--- a/xen/arch/arm/include/asm/vpmu.h
+++ b/xen/arch/arm/include/asm/vpmu.h
@@ -2,10 +2,12 @@
 #ifndef ASM__ARM__VPMU_H
 #define ASM__ARM__VPMU_H
 
+struct domain;
 struct vcpu;
 
 void vpmu_init(void);
 void vpmu_init_percpu(void);
+unsigned int vpmu_get_irq(const struct domain *d);
 int vcpu_vpmu_init(struct vcpu *v);
 void vcpu_vpmu_free(struct vcpu *v);
 void vpmu_enter_hypervisor(struct vcpu *v);
diff --git a/xen/arch/arm/vpmu.c b/xen/arch/arm/vpmu.c
index 83c9757762..8b31d3b43d 100644
--- a/xen/arch/arm/vpmu.c
+++ b/xen/arch/arm/vpmu.c
@@ -43,6 +43,11 @@ static bool pmu_overflow(void)
     return READ_SYSREG(PMOVSSET_EL0) & READ_SYSREG(PMINTENSET_EL1);
 }
 
+unsigned int vpmu_get_irq(const struct domain *d)
+{
+    return is_hardware_domain(d) ? pmu_irq : GUEST_PMU_PPI;
+}
+
 static void vpmu_stop_counting(const struct vpmu *pmu)
 {
     if ( !this_cpu(pmu_e_deferred) )
@@ -70,7 +75,7 @@ static void vpmu_interrupt(int irq, void *dev_id)
 
     vpmu_stop_counting(v->arch.vpmu);
 
-    vgic_inject_irq(v->domain, v, GUEST_PMU_PPI, true);
+    vgic_inject_irq(v->domain, v, vpmu_get_irq(v->domain), true);
 }
 
 void vpmu_init_percpu(void)
@@ -170,7 +175,7 @@ int vcpu_vpmu_init(struct vcpu *v)
         return -ENOMEM;
 
     if ( pmu_irq )
-        vgic_map_hw_ppi(v, GUEST_PMU_PPI, pmu_irq);
+        vgic_map_hw_ppi(v, vpmu_get_irq(v->domain), pmu_irq);
 
     return 0;
 }
@@ -195,7 +200,7 @@ void vpmu_enter_hypervisor(struct vcpu *v)
      * Clearing PMCR.E would lower the PPI before Xen takes it. While an
      * overflow is pending, leave it set until vpmu_interrupt() has run.
      */
-    if ( pmu_irq && !vgic_hw_ppi_in_flight(v, GUEST_PMU_PPI) &&
+    if ( pmu_irq && !vgic_hw_ppi_in_flight(v, vpmu_get_irq(v->domain)) &&
          pmu_overflow() )
     {
         this_cpu(pmu_e_deferred) = true;
-- 
2.43.0


