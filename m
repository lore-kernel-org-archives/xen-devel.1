Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE92606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF9P2lMD
Received: from list by lists.xenproject.org with outflank-mailman.1551510.1723251 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uR-0007Eg-O9; Mon, 28 Dec 2026 02:56:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551510.1723251; Mon, 28 Dec 2026 02:56:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uR-0007EN-KO; Mon, 28 Dec 2026 02:56:27 +0000
Received: by outflank-mailman (input) for mailman id 1551510;
 Mon, 28 Dec 2026 02:56:26 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xi0uQ-00079N-AF
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 02:56:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi0uP-005o89-4P
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 03:56:25 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfd9-02d0-0a2a0a5309dd-0a2a450b8918-0
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:25 +0100
Received: from [209.85.215.171] (helo=mail-pg1-f171.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfd7-c87a-0a2a450b0019-d155d7abe92c-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:24 +0100
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce1bc747a59so4136474a12.3
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 18:56:23 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9afd23eb2sm43826642a91.1.2026.12.27.18.56.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:56:22 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798426582; x=1799031382; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YlVb1noPYrR3g4ae6wUyeFOhR/paUWvApEkGk2nhI0o=;
        b=tF9P2lMDZUKOIL0N/ijBtz34I68gUSxG6K4U4W/B8sjvxPh+cl4+gbgAD9T0huv/GL
         6g1l8io98VJAScpG/MdQ6trixNND+6Q5XaGHA3fLO65eKxkJO22ZUSY4+ctfYN+e9dOM
         LYJmnitup4E9XIIDktmaMhXW/YQaXb7ebcj2LypE3nIi4n766EVDllKZSmNi39GZ/9mk
         Yg69cjZf8PXRSx7I9JRsigCP0ytSW8FV1RPnm+Bdz+UcsgQinnjslV3TleQ8JyDL+0Yz
         BLYcbnZw/FpVvPr89KqMgk/LpLvrAoYgkM93+VwR+EFzE56ascCfltHFYy92yER40Ips
         I/jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426582; x=1799031382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YlVb1noPYrR3g4ae6wUyeFOhR/paUWvApEkGk2nhI0o=;
        b=mDwemS8QvY1inaZII/0g9bCRvPEmRanwtqJwCLP0g7GHASO758wevqTs6K0w/3IsY1
         4QXDm1J7/mRJ5j6VPkWadgW0zsVUC6aiTEyHh0W0KAC+7l/1kZjvyux99nk7qm7g/9B4
         2aEXJ1ebf52R7v3EWFK+1uv6Ymxr7qPjPrY1BquhdnjQ0qxdJ2ySo0BT15dC2urP19Sj
         xhoyz4K/E+PMQlW0Jy7QS0bpos188TkM5ptcY0sQB/AJNTMuP9rGNkV/jla1hjGMcZh4
         vPA9FxSeaNI9kH0q66333ulGLITdhhZWnzohGQQnFw09/qfZTpxqPG+paQiwg2a2dEuj
         dqHA==
X-Gm-Message-State: AB4q+uGc72vM+29FzcbHrGLYhZ1+9226qSXUpzwJAH5SD8pf2eIvKrXc
	oXkmoHbRvtn5L3kcE24nlpJEu7CbekYI3ZNiVPvk7X5GQCS/FLc5HOtaYt9GHqzz
X-Gm-Gg: AZFdTZeGPxyXv35Me/7oShJImqO9/7rLucDk7mUkusl4BhXez04cRnW2MDjMipkT+Vd
	Y8eElw4TcXoVMb7Wf1f40Q9gWD1TkUUjvi0VveLz0nmz/NFUoe2lAlrXaRWGtciKnJRsY7yrDVU
	LGo1Ajsm6ZKmruqzt3oeMmSFAapPEYL+z2yTCOuv0OZF/IHD+TKM6/kQE0qrhWC0bBh8lV6z25G
	GsBYcbHVRNRtIZ7YV17m0n7n4U+1Uql9/NsYZYJ9/Uz8BVdeUfLXQAk90/dy3de8r61xSv1l2VX
	iUKjiDhG/te54FRx6hlGjZwH1d52mCav5qEb/UdH2C+ZGVm9eswVNDxNk4+VMV5PMQEDa6yJU6j
	fNLxjB64ym6ufs2DSf75YTlhzTmiOMgiHn1xC7vwZcNEiKswztGIyH7nUw2n6aeL3TmKNa2mF/L
	4bVNtN1u+QcWhrUNbkuS8qiFYSRsDo+nrwSN5seFXkVKUso60SP9UEzGpK5uVaDsP4CjmERswkC
	gtxlw1mWjo71Sle5EQ1woBewPn9c0TK6vYOdlGCWEN8KlFPEC/dqMIAM8iaQlaASmvztG7GgLKw
	nBhxg+TD98WwQ+ph6SVcJzsiCrEv15ZsjFlcy80OGBtTNp+HhQn39Rr1vuFD7Gbl4KQ9HS/zozT
	0/eSTCBVJOt/rYefP5NIW+NxWny4qt0vK4A==
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr13813359a91.35.1798426582382;
        Sun, 27 Dec 2026 18:56:22 -0800 (PST)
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
Subject: [PATCH v2 6/6] xen/arm: Allow vPMU for the hardware domain
Date: Mon, 28 Dec 2026 02:55:41 +0000
Message-ID: <20261228025541.348597-7-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025541.348597-1-deepakdas.linux@gmail.com>
References: <20261228025541.348597-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798426584-F4F7964D-91D2E76C/0/0
X-purgate-type: clean
X-purgate-size: 7300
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
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
Changes in v2:
- Follow the changes to patch 3.

 docs/misc/xen-command-line.pandoc |  7 +++++
 xen/arch/arm/domain.c             |  3 ++-
 xen/arch/arm/domain_build.c       | 44 +++++++++++++++++++++++++++++++
 xen/arch/arm/include/asm/vpmu.h   |  2 ++
 xen/arch/arm/vpmu.c               | 14 +++++++---
 5 files changed, 65 insertions(+), 5 deletions(-)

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
index 1b380f335b..3b7d83daeb 100644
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
 
-    vgic_inject_hw_ppi(v, GUEST_PMU_PPI);
+    vgic_inject_hw_ppi(v, vpmu_get_irq(v->domain));
 }
 
 /* Called on exit from a guest, after the LRs have been synced. */
@@ -94,7 +99,8 @@ void vpmu_update_irq(struct vcpu *v)
      */
     if ( unlikely(this_cpu(pmu_stray_active)) )
     {
-        if ( !v->arch.vpmu || !vgic_hw_ppi_is_active(v, GUEST_PMU_PPI) )
+        if ( !v->arch.vpmu ||
+             !vgic_hw_ppi_is_active(v, vpmu_get_irq(v->domain)) )
             pmu_irq_set_active(false);
         this_cpu(pmu_stray_active) = false;
     }
@@ -197,7 +203,7 @@ int vcpu_vpmu_init(struct vcpu *v)
         return -ENOMEM;
 
     if ( pmu_irq )
-        vgic_map_hw_ppi(v, GUEST_PMU_PPI, pmu_irq);
+        vgic_map_hw_ppi(v, vpmu_get_irq(v->domain), pmu_irq);
 
     return 0;
 }
@@ -222,7 +228,7 @@ void vpmu_enter_hypervisor(struct vcpu *v)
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


