Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24A1606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgGSVjh4
Received: from list by lists.xenproject.org with outflank-mailman.1548795.1722807 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq27-0004zW-B8; Thu, 24 Dec 2026 21:07:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548795.1722807; Thu, 24 Dec 2026 21:07:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq27-0004zM-7t; Thu, 24 Dec 2026 21:07:31 +0000
Received: by outflank-mailman (input) for mailman id 1548795;
 Thu, 24 Dec 2026 21:07:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xgq25-0004w0-Fu
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 21:07:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgq24-00CXA8-St
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 22:07:28 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8985-bab6-0a2a0a5309dd-0a2a4505c5d0-14
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:28 +0100
Received: from [74.125.82.175] (helo=mail-dy1-f175.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d898f-6ecc-0a2a45050019-4a7d52afac62-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:28 +0100
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38d03109f4cso1607067eec.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:07:28 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm58042198c88.8.2026.12.24.13.07.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:07:25 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798146447; x=1798751247; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDD+trYgRiKwde6uxi+zhlWbYi/zWnjvDIEbE1JAbEw=;
        b=UgGSVjh4/su9nTvLDmpCMeiQ/jaM10zffX2alVIBMbNJmEAyP4Vt2Dnvk9Zonwk7zA
         HDDygnBo0NVlpJnbhzXpuU4zu2JeiVoOTl0jwH1jSpMOdIhDBiTuH/5tIhC9jjUsTcuN
         8swj5AoK02QKWtQ6d+UpeKux08uALptlZkCTQlzngp8HObudBqJgYHEgKLs7Tb/w3702
         qzag5Qr4LpjFgSpsE46XbKLeOxAD/ChKZgOHovq+ORfm6I5hmBkkcYHCw8QIR5/h5Wra
         WvUtxlYLtZ0CAyyuJgbZX4UXVyjROs52ZrzVWBeheTQ4vbARCVivy7N6GOMDFNUpD7rq
         byGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146447; x=1798751247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EDD+trYgRiKwde6uxi+zhlWbYi/zWnjvDIEbE1JAbEw=;
        b=aBlFu+CvL8LK3NJofysll8SmQEbxyXeaSta455k5xWZE3fdRNcsVEV+Hk+t5H4OLri
         rP/PJOJiLKxOmysynCyp60lke08iVdMT7xQB+3c+iJsfZSWo5vpZJKnz0WhSxF2iNXxU
         pqCQqxSMqVgU80rAVKQaNUFqYk27Ht/MZ1RlyfcfIFOV/JbCG/wtjj/EG/bVHcOQeWzm
         LN637x+y9hNV7necH6khPFMdTuwE46V2+n91pAWuUBTWuqGCtwI/5EnX0xZJmO6gOmxh
         JI+z9LPnxVBDi/DkoataB2d9mI4CI+9sKV/6n4bAhOp49bXklR4MKf4xlPTYLUqB9cQn
         MMcg==
X-Gm-Message-State: AB4q+uHyZljzuBDFd63pLD+iMqvjnMNIU3xA+I1IFBzLZORiPowsh57I
	Ob6MelykCk9KlNfWKxiSfihiX1u0mymMym6Wx7TQMB/TewDBl28ZMp3APJhuXT8I
X-Gm-Gg: AZFdTZfRRxUpHojQcWR33WRRQFMlyCUQxFJ88+BLmx0QdMXSXpLyU7yGTA8SStLNUDM
	1qAVkNpDd4bOVV9iNz4dfmZbdFOy+PSJ56Wm14fWEuxZlzvy9OvneEOMq2TKHHumGoj8fqYWnin
	06oh1oGvtLrxi0J+NPeL+Gdf+t/+lfGLF72rMlbDFNgKLyD0bGHi4XhnewDe62Ojg7pOWkX7DW8
	dOsQWgELkzO4pdBYSLkWPGApxs4H+3OLmnSUaSsYATsCvU3wdGqeHTqGEzuo7IPtWDjC1+5lZMh
	HuFl+PP56IQDaMSU3riA6+8ymxmtd7kBFMHns4S89uEZ4SU0qQtstpitswL8RZ6dx0DRoQwU/fm
	lhKggqfTEzRILSI1I6pR5K2DepmxhPA1qYs5GbyT3EEwWlKWAcxl+fUggmMP2ATotaB2M4639rT
	MNqvp8cEjNO7JZtHiKnAQn7xKkLyJsZYMdING/NNS35X0HZAgwPSWhHTfkmP+0sWLhiJ/KMZFlO
	dO+dETpOjsVPoEcE4HzvMCJugxYGglsyVZO/WechkYmnuh8rUbeUQpahG8Z+8mXY9BJaPGJ6Q0/
	66zhq/7qVb1b7jafeSXZHAHTJFU+SeEMaWJbVdcsZvQ8VDHFs3+mS7JLb56QqOVvLz3nBLcjCAS
	1mw==
X-Received: by 2002:a05:7300:7241:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38b182a100dmr13856010eec.15.1798146446332;
        Thu, 24 Dec 2026 13:07:26 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Leonid Komarianskyi <leonid_komarianskyi@epam.com>,
	Daisuke Nishimura <nishimura@valinux.co.jp>,
	Deepak Das <deepakdas.linux@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH 6/6] xen/arm: Allow vPMU for the hardware domain
Date: Thu, 24 Dec 2026 21:06:10 +0000
Message-ID: <20261224210611.146084-7-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224210611.146084-1-deepakdas.linux@gmail.com>
References: <20261224210611.146084-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1798146448-395160FD-7EB52039/0/0
X-purgate-type: clean
X-purgate-size: 6640
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
 docs/misc/xen-command-line.pandoc |  7 +++++
 xen/arch/arm/domain.c             |  3 ++-
 xen/arch/arm/domain_build.c       | 44 +++++++++++++++++++++++++++++++
 xen/arch/arm/include/asm/vpmu.h   |  2 ++
 xen/arch/arm/vpmu.c               |  9 +++++--
 5 files changed, 62 insertions(+), 3 deletions(-)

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
index aa7ca4b831..c92a56dda3 100644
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
index 4dc0b14c96..56ffca6a05 100644
--- a/xen/arch/arm/vpmu.c
+++ b/xen/arch/arm/vpmu.c
@@ -45,6 +45,11 @@ static bool pmu_overflow(void)
     return READ_SYSREG(PMOVSSET_EL0) & READ_SYSREG(PMINTENSET_EL1);
 }
 
+unsigned int vpmu_get_irq(const struct domain *d)
+{
+    return is_hardware_domain(d) ? pmu_irq : GUEST_PMU_PPI;
+}
+
 static void pmu_irq_set_active(bool active)
 {
     struct irq_desc *desc = irq_to_desc(pmu_irq);
@@ -82,7 +87,7 @@ static void vpmu_interrupt(int irq, void *dev_id)
 
     vpmu_stop_counting(v->arch.vpmu);
 
-    vgic_inject_hw_ppi(v, GUEST_PMU_PPI, irq_to_desc(irq));
+    vgic_inject_hw_ppi(v, vpmu_get_irq(v->domain), irq_to_desc(irq));
 }
 
 /* Called on exit from a guest, after the LRs have been synced. */
@@ -213,7 +218,7 @@ void vpmu_enter_hypervisor(struct vcpu *v)
      * Clearing PMCR.E would lower the PPI before Xen takes it. While an
      * overflow is pending, leave it set until vpmu_interrupt() has run.
      */
-    if ( pmu_irq && !vgic_hw_ppi_is_active(v, GUEST_PMU_PPI) &&
+    if ( pmu_irq && !vgic_hw_ppi_is_active(v, vpmu_get_irq(v->domain)) &&
          pmu_overflow() )
     {
         this_cpu(pmu_e_deferred) = true;
-- 
2.43.0


