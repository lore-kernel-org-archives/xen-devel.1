Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB18606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugkvfP9o
Received: from list by lists.xenproject.org with outflank-mailman.1551505.1723233 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uH-0006Uv-4r; Mon, 28 Dec 2026 02:56:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551505.1723233; Mon, 28 Dec 2026 02:56:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uH-0006Uk-1G; Mon, 28 Dec 2026 02:56:17 +0000
Received: by outflank-mailman (input) for mailman id 1551505;
 Mon, 28 Dec 2026 02:56:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xi0uG-0006Te-C4
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 02:56:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi0uF-000x73-PF
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 03:56:15 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfb3-2eae-0a2a0a5409dd-0a2a4506a7f4-10
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:15 +0100
Received: from [209.85.210.180] (helo=mail-pf1-f180.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfce-3eaf-0a2a45060019-d155d2b4ede3-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:15 +0100
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so1966494b3a.1
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 18:56:15 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9afd23eb2sm43826642a91.1.2026.12.27.18.56.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:56:12 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798426573; x=1799031373; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ja1QySzr7e0eQo8Dxk5SzrqK7mFQGtaI6ixbaYhC2g=;
        b=ugkvfP9oEVvVoHcYJvZmH6xLKpx3QvgF/nJkmHwUldhgm8lWGT/8RFAGjguGIsz67o
         LMnVEtWqaskjIZhyhr3iID6qo4oCuNrztELCvItlUzBZLkDO/+nG8Jcfl1e5U0R0gDxP
         l5hHVJZGChWNT1tr1UbD227YVbXOgke1OghANdn+EzrSE8Vo91NUpHaKK8C2fG/iuav9
         wh898B6x2FIBP1CZBLDqWQ+XBJL/vhqQKwfm2BLZf4lcjepyGPnxhj49rHP5MTf95doC
         Q1I1wNQe1yJtD6PbT6ankw9gpFjI4ZLgIl6i5BJ8QmyNpfD01ZFkYxEDRk65o6psbbF2
         WV3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426573; x=1799031373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ja1QySzr7e0eQo8Dxk5SzrqK7mFQGtaI6ixbaYhC2g=;
        b=0Gw1VlN/74CVMchZJ4gmfzvpYHfBOT+XZi61hx5h96D3T3FcPwOUcj+0M+4xqWZVtb
         1CDMULrfVHy45bt2PBqkyfrzXbHu7zJWKBIXM2VEfWah/t5riw5wONIaC1AkZeN8ZfvT
         bwAjiJ7fy+9oI21LEhMjyCtvAMRPq+GVgh0mIZFYHOXr2fnMQ1ngzLFGSiP7JRa+EGht
         GCc+APeRzPgUK+Nka+AvBsy6i/PxVooIHKA2Gd1MmO60bLNBQHDbfycaf8vlkaVRcNPl
         KvkQW7KZsqc63TcbGVdO7+uNYOGud3QNnX0VPwTpDdoxWr6iEfcljTli4YU88Gg4YRap
         PSHg==
X-Gm-Message-State: AB4q+uGiWAGqO9wm3ml6lO9vb5bwxoGSPIWve/b5p2D4qBZ5EMR/sFsW
	TWphT8h1fK8m/HMFZUgB9typCkYIu+hMR++7vYUWeHWuZswDDM/iAKTExgVDjg==
X-Gm-Gg: AZFdTZd9DNtVpRDw/mz9CpMj8M9MIGKG1/c7J50yDaFayFFR93rlkJhZkgsyKAmwZBR
	hzI06q5IMTVwBtmS4w15apa0ozFOgrcikFoDA+RAncwJ9rj3X6A43I9Ty+zHYex4rMpoiqsjhdP
	kEcNEubPSf2Dql+xaUa6SkqozpbxNG5MJ52pNEJVC0Dwb58sHzuI+/5KOTS5b8Zu4q9ajOwBN0G
	Suu+FiaWdyuDEAfR0iF2a0yRGUbZTGCnQO4m9yTmsu/ihtJoebddb0tse9gtBYVLb2bfQ/Mr/fr
	z4ndiA1YEARJqIz9f9id8phYLrVoFAIE9mzR11bPSkAvW5IYOUdcdHfEB/Kdo7B2NkugWC/LAjX
	WkcE/25EAibUPYKYGQcEAn6rkrMj29aGsHNxJcadzl1bzX3tw8umi7t+P/v+rijb69VT82xuH5q
	DF9uMeacw2JMryQpAiBOFfCg4AxNyH/4MScpfIqF66IhF4K/nHToF0STVKCGAXq+yOoqssyJdZ6
	oxPMpCpmG7/VRK6u5BSJzsGS13y9b1vf9uHEjr/LxGG0RbaKqO8t3pQmt50pORF02L706TkKttP
	PrnofX+pLm+HlEOpWHwA17l1XeMMBkrANq5qkKGSrKr1UhgyTIxa7u/mvx7pmaTouB0VAgYde/I
	BjBFG62/KU+W6QAx7Toz0Cls7r/1TaWKduw==
X-Received: by 2002:a17:90b:2703:b0:3bb:a05c:1195 with SMTP id 98e67ed59e1d1-3bbbb7ca402mr13591991a91.35.1798426573465;
        Sun, 27 Dec 2026 18:56:13 -0800 (PST)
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
Subject: [PATCH v2 4/6] xen/arm: Do not let vPMU domains count events in Xen
Date: Mon, 28 Dec 2026 02:55:39 +0000
Message-ID: <20261228025541.348597-5-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025541.348597-1-deepakdas.linux@gmail.com>
References: <20261228025541.348597-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1798426575-FFF5E099-3D6DBBD4/0/0
X-purgate-type: clean
X-purgate-size: 5323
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
overflow is pending and the PPI is not active, leave PMCR_EL0.E set on
entry until the PPI has been taken, so that the overflow is not lost.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
Changes in v2:
- Context only.

 xen/arch/arm/include/asm/vpmu.h |  2 ++
 xen/arch/arm/traps.c            |  4 +++
 xen/arch/arm/vpmu.c             | 61 +++++++++++++++++++++++++++++++--
 3 files changed, 64 insertions(+), 3 deletions(-)

diff --git a/xen/arch/arm/include/asm/vpmu.h b/xen/arch/arm/include/asm/vpmu.h
index b133875c31..aa7ca4b831 100644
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
 void vpmu_update_irq(struct vcpu *v);
diff --git a/xen/arch/arm/traps.c b/xen/arch/arm/traps.c
index 2c5d44c021..bab1339aae 100644
--- a/xen/arch/arm/traps.c
+++ b/xen/arch/arm/traps.c
@@ -1996,6 +1996,8 @@ void asmlinkage enter_hypervisor_from_guest_preirq(void)
 {
     struct vcpu *v = current;
 
+    vpmu_enter_hypervisor(v);
+
     /* If the guest has disabled the workaround, bring it back on. */
     if ( needs_ssbd_flip(v) )
         arm_smccc_1_1_smc(ARM_SMCCC_ARCH_WORKAROUND_2_FID, 1);
@@ -2344,6 +2346,8 @@ void asmlinkage leave_hypervisor_to_guest(void)
      */
     if ( needs_ssbd_flip(current) )
         arm_smccc_1_1_smc(ARM_SMCCC_ARCH_WORKAROUND_2_FID, 0);
+
+    vpmu_leave_hypervisor(current);
 }
 
 /*
diff --git a/xen/arch/arm/vpmu.c b/xen/arch/arm/vpmu.c
index b3098107d2..1b380f335b 100644
--- a/xen/arch/arm/vpmu.c
+++ b/xen/arch/arm/vpmu.c
@@ -37,6 +37,13 @@ static unsigned int __ro_after_init pmu_irq;
 static DEFINE_PER_CPU(struct irqaction, pmu_irqaction);
 /* The PMU PPI was taken while no vPMU vCPU ran. */
 static DEFINE_PER_CPU(bool, pmu_stray_active);
+/* PMCR.E was left set on entry, so that the pending PPI can be taken. */
+static DEFINE_PER_CPU(bool, pmu_e_deferred);
+
+static bool pmu_overflow(void)
+{
+    return READ_SYSREG(PMOVSSET_EL0) & READ_SYSREG(PMINTENSET_EL1);
+}
 
 static void pmu_irq_set_active(bool active)
 {
@@ -48,6 +55,16 @@ static void pmu_irq_set_active(bool active)
     spin_unlock_irqrestore(&desc->lock, flags);
 }
 
+static void vpmu_stop_counting(const struct vpmu *pmu)
+{
+    if ( !this_cpu(pmu_e_deferred) )
+        return;
+
+    WRITE_SYSREG(pmu->pmcr & ~PMCR_E, PMCR_EL0);
+    isb();
+    this_cpu(pmu_e_deferred) = false;
+}
+
 /*
  * The PPI uses the guest irq type, so Xen only drops its priority and it
  * stays active. The vIRQ is injected with the HW bit set: the guest's EOI
@@ -63,6 +80,8 @@ static void vpmu_interrupt(int irq, void *dev_id)
         return;
     }
 
+    vpmu_stop_counting(v->arch.vpmu);
+
     vgic_inject_hw_ppi(v, GUEST_PMU_PPI);
 }
 
@@ -188,17 +207,51 @@ void vcpu_vpmu_free(struct vcpu *v)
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
+    if ( pmu_irq && !vgic_hw_ppi_is_active(v, GUEST_PMU_PPI) &&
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
@@ -253,6 +306,8 @@ void vpmu_restore(struct vcpu *v)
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


