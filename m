Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39911606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upU2AF1O
Received: from list by lists.xenproject.org with outflank-mailman.1548790.1722789 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq1w-0004HZ-PC; Thu, 24 Dec 2026 21:07:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548790.1722789; Thu, 24 Dec 2026 21:07:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq1w-0004HM-LK; Thu, 24 Dec 2026 21:07:20 +0000
Received: by outflank-mailman (input) for mailman id 1548790;
 Thu, 24 Dec 2026 21:07:20 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xgq1w-0004Fx-4U
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 21:07:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgq1v-00E8Bf-Ha
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 22:07:19 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8902-2eae-0a2a0a5409dd-0a2a4501a77e-46
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:19 +0100
Received: from [74.125.82.41] (helo=mail-dl1-f41.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8985-5bcc-0a2a45010019-4a7d5229a81b-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:19 +0100
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1c00498b978so1871646c88.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:07:18 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm58042198c88.8.2026.12.24.13.07.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:07:16 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798146437; x=1798751237; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EmxizpiMKVEMniOTlRfM6ZLpCfbqBevTJyfTaPVhb8U=;
        b=upU2AF1Ob4Ify19+rHN4XW4x/zjYLHFt/BgefZRubwodcJcwhAlWZgxsr9onjxtMoD
         GF1aXSuunvv3XklQACpddUwQ1J/zcWcd3JG3A6xhXKCeyMnclTBR1XPkbTX0eAHmqQpo
         hP4YGruGGYAaca8lm5zbUJgVYzEgdK/y2+/jHk4jEKKDkUNOonAfe4OEEXdEJQmRXDNG
         dVr+xV2Y/ezpBstD04C3rrlXVlNtFlDAd/RQiNHTZYsVCXt1KY6HZ/0WqQ3OK6Ib+rj4
         O4jUzJSn+IWGSCYzZUKKGxKduRKcVJGlG1tM7v5nQALUh1doqOKI/BuOSODyuFR3xk0k
         U1Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146437; x=1798751237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EmxizpiMKVEMniOTlRfM6ZLpCfbqBevTJyfTaPVhb8U=;
        b=YW5Un3uKQQlLDucx8Xg+eufBIhw10agwulho6KPXLyhvydtGIhNcqoZ1uZPEyG8lpu
         PFY9TIWgsWBEvsUKQKHzbtboygHbMBZVtGqF113p3QUmL/skWdHAiX79TygqlRHL2sUA
         JajVdrlHSH/a/ni/YTkgOSgPnhi6g5S1XvoakDm1wyaWpUK2nWjPzIrJeejDxoIuuMo4
         ezQJnx1H0aEl7TgQuzwi+h2D2e2CrPznI7aLSe8Kvp4eQvAG2hK25wc1pdheg8Tudw54
         O+8zGNLp5asUkidUukKMuJrNKkYBRP1cN+k8aI0/s3R6/KAZr9ue6sX5tOaC9Kg4mlFG
         ow8A==
X-Gm-Message-State: AB4q+uGS0xEUddXaaGX+PyXtYWsIQRnTd8On8lWWBAKUI+hfxuxLSHDk
	fne966J7xNOS+gWhqWzW1W9U1t5zG2FCRSH99wrvnZgPmUK2wcl2eVrWOa3saw==
X-Gm-Gg: AZFdTZc+CbPVf0Q9zMsv8l/Vf0o8Xeei8ro7Pk3vQ6fU3zetXQPK6dZuRmZhrxpF4sS
	231LEih1DlB4fZPsyqK/3P3tmD25NeWfESSVMO7CZclpP42AGZeatftl7cv4ZPT4iwdKYTFY0f4
	4xIWE+EIJ5yyEjwLEqA+wxpaSYlpcHoCe1Yc/rt6NMPhTIbuJpcd9h3/ljUQfpd/ldAR9YYVk96
	lJ8y02nEdi+pJgk8NPUqo/trowZuwEST4ERZzJaQGZjrLpe2/BQd6bQL/FtJoXa6QldtALKue0s
	/JXy3gpBfyeGIN3apB3VYctX7/Ipf29inCs+T38vwr5cq/wn/sqvZvzOtug5ldfRxj3U2wCMvrF
	yt12IeiHW0fTt5UqaYedAn1lK9M5qG8kJp8MgUpz3n/bsJjCn/sjcoVlM0sGDwSxQUBAxGTmXOy
	UMZtz6LL5wMRmHG6yTfuWg0XaKv0kFUBp4FmolceOYM5AboUcU/vUXxxEf2fZrN5/HUPZhL4Zh6
	iyEpwL4Yvs8TEbL4i+M7Dd0/BgiRAIiq0hWRWuKBNQnCEJepxwiYWgnfeHoVi9Zi0hJOJNLQyIZ
	+XQVqzjjeGj798mDx9G2/nhI2NHyolFrVnzbe/ITCLXR3lEiSgmbn8aDnp8jnjHkHQVCCz9wW0V
	ZuUmb9mjl+gSj0uNpwpf/P9M=
X-Received: by 2002:a05:7022:28b:10b0:1b2:6b17:28e6 with SMTP id a92af1059eb24-1c9bb0c06d6mr9869402c88.9.1798146437152;
        Thu, 24 Dec 2026 13:07:17 -0800 (PST)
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
Subject: [PATCH 4/6] xen/arm: Do not let vPMU domains count events in Xen
Date: Thu, 24 Dec 2026 21:06:08 +0000
Message-ID: <20261224210611.146084-5-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224210611.146084-1-deepakdas.linux@gmail.com>
References: <20261224210611.146084-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1798146439-4C7545FD-A4A35575/0/0
X-purgate-type: clean
X-purgate-size: 5306
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index e666099e19..4dc0b14c96 100644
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
     vgic_inject_hw_ppi(v, GUEST_PMU_PPI, irq_to_desc(irq));
 }
 
@@ -179,17 +198,51 @@ void vcpu_vpmu_free(struct vcpu *v)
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
@@ -244,6 +297,8 @@ void vpmu_restore(struct vcpu *v)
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


