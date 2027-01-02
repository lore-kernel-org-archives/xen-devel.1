Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B507606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNqWEp/f
Received: from list by lists.xenproject.org with outflank-mailman.1555016.1725207 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhp-0007cV-DO; Sat, 02 Jan 2027 11:55:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555016.1725207; Sat, 02 Jan 2027 11:55:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhp-0007cK-8x; Sat, 02 Jan 2027 11:55:29 +0000
Received: by outflank-mailman (input) for mailman id 1555016;
 Sat, 02 Jan 2027 11:55:27 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xjxhn-0007Z6-4n
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 11:55:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjxhm-002P0q-Ad
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 12:55:26 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e564-e002-0a2a0a5209dd-0a2a4507e4d4-26
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:26 +0100
Received: from [209.85.216.42] (helo=mail-pj1-f42.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e5ac-b4ea-0a2a45070019-d155d82ac1f9-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:26 +0100
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3bc45398fbdso3994437a91.3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 03:55:25 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb79f00fd9sm68688109a91.14.2027.01.02.03.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 03:55:23 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798890924; x=1799495724; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pguvjo5NS7faLjD4wOxxzkSw6gBQqR7FaV02sxL88fg=;
        b=YNqWEp/fMNNtP+cB1P2KPCGO6Rxz29U3zhmhTBKEaGYiiMqs9auo97nc8JAAZYRu3q
         wVegvGwDDwN/mKtU6L7+Hm2t8MAFAWm4n2ferJNBA6bMILM1uvJjl/Buh2Z2OHWAlY6g
         hwan/ht7l0+GwlB3ZVJpi5v/1qTJ9ZS4laXWE4gXSDTXsMaux8gv2gxFFrkCAlGz13RQ
         h64v5LY/ESc6iW2gWE6Zk9SlKUnMciL9ixoEtED8osI0RES+xsmhzoTGg3jrFpK0aDUx
         Uw/WxTGPHhUQZvqMT36KJsEmPetMxqYr/EVmNiqssnhck9Ok257D2SCn2e+spN5Ga/49
         TtQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890924; x=1799495724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pguvjo5NS7faLjD4wOxxzkSw6gBQqR7FaV02sxL88fg=;
        b=zafDhQ9LJ0vdQFM5ACAWcON5ywc2w9jbvnK6AlE5Wi/arct388IaHLyfDzNrzozTb6
         ZYn9+fdQANdnQ2ViZkIjhzZwgJnbimeOU7DBcD5cduVMjO61ESF01nXyP7E94VMgWV8Q
         83Tk3S0Vt8PSIDEqj8ea8CALQIl43+Odc+T6kZ4RlMFZ06nJX6hKwn9KrgcIuRf4bLPK
         UrxjlvIF7xkXCSemRzuNNXXcQofn02psGpPmvONXpJ5fGaLGM1Fbty1IRP7IMztnAZ8F
         i1EPluTOOzLkYpML0QCSSOoOenZ/lBZwXgKHfTiVZyPLsI2BoiqkEkBQAxwM98UL6rrz
         Axig==
X-Gm-Message-State: AB4q+uG/LnZb1yR8Emz2eMeTRk032OBLShVYG8QGogsYK2QE/TDGM1uU
	vkFimyGhbChmKrVfKs76iZBPHqzB0M9O6RXRLw8YM0JApOfUdUI/C+sQhG1pkCHa
X-Gm-Gg: AZFdTZc78KYQf7FrHx/OWaHI3DfDB8F6jVOBqJoPk2JFMj/FxQOajtlcSXCP9OuokzM
	dZjHVrSeB0hhln68PTMDM9WXxJJLYUTVjicB6FmyA6jL8kw/iFK1PbovIBFrg++MNEubMV0GIol
	Rb0jiP+4lSRixCmxTUxWvfEohvxGT2UzFTkN6UxxgTCadudg3w5byPC7DyOkGUimYPt1y4Hk/dB
	UM7zCPT786L1akkwHeDT+ePjhegOi3ymj+hwiaz5tLAQKTYeVwgci7hGmnX8lcG0QtapffIY9lH
	4Z4D7oZ67BCKHFhyuNHf5vWv8ionUl6V3ETycor/8/kgymMpcuX5waKXn9jG3oy5ikBJfgdHysT
	93Zrsun6P9VaEf4Ly5KNAubxmkkRIhMrV+wHx5GpO+m4CyvAphNqyZ00NG/fd4g6igj9cn/YIVi
	DfPk8EdJ0kKmF5UMvKiQooAx8Ew3tKYZSbJOfcMJJlQYZXkmNszI7Lu6aF94l4l7zdFDtUjwJv3
	qNNspw6t+6eMe5QyzbV/f2Hsgvy1HIF4XntsfMHWtPnieo4fO1OZMcVcRD9ALUW5Laq2REv+Hs5
	grp7/10t+lZ/R0+4B4WZ1JB/Ru+8mnVmxv0n7oanL7XBkwWBoITw+HfA0D6kZ6xW7jZH4wt1TY3
	b8HC6HCAywMozqHmdXKYb3TqwJv9wAtGrMQ==
X-Received: by 2002:a17:90b:1347:b0:3bc:5623:db78 with SMTP id 98e67ed59e1d1-3bc5623dcb0mr16494219a91.54.1798890924243;
        Sat, 02 Jan 2027 03:55:24 -0800 (PST)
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
Subject: [PATCH v3 4/6] xen/arm: Do not let vPMU domains count events in Xen
Date: Sat,  2 Jan 2027 11:54:30 +0000
Message-ID: <20270102115433.1018827-5-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
References: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798890926-356C2AE4-AE54A540/0/0
X-purgate-type: clean
X-purgate-size: 5291
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The guest programs PMEVTYPER<n>_EL0 and PMCCFILTR_EL0 directly, so it
can set the NSH bit and count events while Xen runs, which leaks
information about Xen and, through it, about other domains. Before
FEAT_PMUv3p1 there is no MDCR_EL2.HPMD to prevent this.

Clear PMCR_EL0.E when entering Xen from a vPMU guest and set it back
when returning to the guest. The guest's PMCR value is kept in the vPMU
state, which is now also used for context switch.

Clearing PMCR_EL0.E also lowers the overflow interrupt. While an
overflow is pending and the virtual PPI is not in flight, leave
PMCR_EL0.E set on entry until the PPI has been taken, so that the
overflow is not lost.

Assisted-by: Claude:claude-opus-5-5
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
Changes in v3:
- Test the vIRQ's in-flight state.
- Include asm/vpmu.h in traps.c here, as patch 3 no longer uses it.

Changes in v2:
- Context only.

 xen/arch/arm/include/asm/vpmu.h |  2 ++
 xen/arch/arm/traps.c            |  5 +++
 xen/arch/arm/vpmu.c             | 61 +++++++++++++++++++++++++++++++--
 3 files changed, 65 insertions(+), 3 deletions(-)

diff --git a/xen/arch/arm/include/asm/vpmu.h b/xen/arch/arm/include/asm/vpmu.h
index 29ce66232f..dc968727d2 100644
--- a/xen/arch/arm/include/asm/vpmu.h
+++ b/xen/arch/arm/include/asm/vpmu.h
@@ -8,6 +8,8 @@ void vpmu_init(void);
 void vpmu_init_percpu(void);
 int vcpu_vpmu_init(struct vcpu *v);
 void vcpu_vpmu_free(struct vcpu *v);
+void vpmu_enter_hypervisor(struct vcpu *v);
+void vpmu_leave_hypervisor(struct vcpu *v);
 void vpmu_save(struct vcpu *v);
 void vpmu_restore(struct vcpu *v);
 
diff --git a/xen/arch/arm/traps.c b/xen/arch/arm/traps.c
index 2c34c6f9db..5b998b3def 100644
--- a/xen/arch/arm/traps.c
+++ b/xen/arch/arm/traps.c
@@ -42,6 +42,7 @@
 #include <asm/smccc.h>
 #include <asm/traps.h>
 #include <asm/vgic.h>
+#include <asm/vpmu.h>
 #include <asm/vtimer.h>
 
 /*
@@ -1995,6 +1996,8 @@ void asmlinkage enter_hypervisor_from_guest_preirq(void)
 {
     struct vcpu *v = current;
 
+    vpmu_enter_hypervisor(v);
+
     /* If the guest has disabled the workaround, bring it back on. */
     if ( needs_ssbd_flip(v) )
         arm_smccc_1_1_smc(ARM_SMCCC_ARCH_WORKAROUND_2_FID, 1);
@@ -2341,6 +2344,8 @@ void asmlinkage leave_hypervisor_to_guest(void)
      */
     if ( needs_ssbd_flip(current) )
         arm_smccc_1_1_smc(ARM_SMCCC_ARCH_WORKAROUND_2_FID, 0);
+
+    vpmu_leave_hypervisor(current);
 }
 
 /*
diff --git a/xen/arch/arm/vpmu.c b/xen/arch/arm/vpmu.c
index 2f97f768c5..83c9757762 100644
--- a/xen/arch/arm/vpmu.c
+++ b/xen/arch/arm/vpmu.c
@@ -35,6 +35,23 @@ struct vpmu {
 
 static unsigned int __ro_after_init pmu_irq;
 static DEFINE_PER_CPU(struct irqaction, pmu_irqaction);
+/* PMCR.E was left set on entry, so that the pending PPI can be taken. */
+static DEFINE_PER_CPU(bool, pmu_e_deferred);
+
+static bool pmu_overflow(void)
+{
+    return READ_SYSREG(PMOVSSET_EL0) & READ_SYSREG(PMINTENSET_EL1);
+}
+
+static void vpmu_stop_counting(const struct vpmu *pmu)
+{
+    if ( !this_cpu(pmu_e_deferred) )
+        return;
+
+    WRITE_SYSREG(pmu->pmcr & ~PMCR_E, PMCR_EL0);
+    isb();
+    this_cpu(pmu_e_deferred) = false;
+}
 
 /*
  * The PPI uses the guest irq type, so Xen only drops its priority and it
@@ -51,6 +68,8 @@ static void vpmu_interrupt(int irq, void *dev_id)
         return;
     }
 
+    vpmu_stop_counting(v->arch.vpmu);
+
     vgic_inject_irq(v->domain, v, GUEST_PMU_PPI, true);
 }
 
@@ -161,17 +180,51 @@ void vcpu_vpmu_free(struct vcpu *v)
     XFREE(v->arch.vpmu);
 }
 
-void vpmu_save(struct vcpu *v)
+void vpmu_enter_hypervisor(struct vcpu *v)
 {
     struct vpmu *pmu = v->arch.vpmu;
-    unsigned int i, n;
 
     if ( !pmu )
         return;
 
     pmu->pmcr = READ_SYSREG(PMCR_EL0);
+    if ( !(pmu->pmcr & PMCR_E) )
+        return;
+
+    /*
+     * Clearing PMCR.E would lower the PPI before Xen takes it. While an
+     * overflow is pending, leave it set until vpmu_interrupt() has run.
+     */
+    if ( pmu_irq && !vgic_hw_ppi_in_flight(v, GUEST_PMU_PPI) &&
+         pmu_overflow() )
+    {
+        this_cpu(pmu_e_deferred) = true;
+        return;
+    }
+
     WRITE_SYSREG(pmu->pmcr & ~PMCR_E, PMCR_EL0);
     isb();
+}
+
+void vpmu_leave_hypervisor(struct vcpu *v)
+{
+    const struct vpmu *pmu = v->arch.vpmu;
+
+    this_cpu(pmu_e_deferred) = false;
+
+    if ( pmu && (pmu->pmcr & PMCR_E) )
+        WRITE_SYSREG(pmu->pmcr, PMCR_EL0);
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
+    vpmu_stop_counting(pmu);
     pmu->pmselr = READ_SYSREG(PMSELR_EL0);
     pmu->pmcnten = READ_SYSREG(PMCNTENSET_EL0);
     pmu->pminten = READ_SYSREG(PMINTENSET_EL1);
@@ -226,6 +279,8 @@ void vpmu_restore(struct vcpu *v)
     WRITE_SYSREG(pmu->pminten, PMINTENSET_EL1);
     WRITE_SYSREG(pmu->pmcnten, PMCNTENSET_EL0);
     isb();
-    WRITE_SYSREG(pmu->pmcr, PMCR_EL0);
+
+    /* The exit to the guest sets PMCR.E. */
+    WRITE_SYSREG(pmu->pmcr & ~PMCR_E, PMCR_EL0);
     isb();
 }
-- 
2.43.0


