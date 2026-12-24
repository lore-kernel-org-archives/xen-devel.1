Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5114606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ys2a4Vsp
Received: from list by lists.xenproject.org with outflank-mailman.1548785.1722772 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq1q-0003lR-Cy; Thu, 24 Dec 2026 21:07:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548785.1722772; Thu, 24 Dec 2026 21:07:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq1q-0003lH-7e; Thu, 24 Dec 2026 21:07:14 +0000
Received: by outflank-mailman (input) for mailman id 1548785;
 Thu, 24 Dec 2026 21:07:13 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xgq1o-0003kT-UM
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 21:07:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgq1n-00GSqf-UF
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 22:07:11 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8906-8faa-0a2a0a5109dd-0a2a4505cd72-48
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:11 +0100
Received: from [74.125.82.177] (helo=mail-dy1-f177.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d897e-6ecc-0a2a45050019-4a7d52b1dd6e-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:11 +0100
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso5283963eec.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:07:11 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm58042198c88.8.2026.12.24.13.07.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:07:09 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798146430; x=1798751230; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCaRYz4w9/D4O+87IZ9F3+3WfGkkKKGmvx1gAmgmt7M=;
        b=ys2a4VspKE7kDEsVTrWdt4AeoHQvP7L14KiHHHv+WhUcpV1TSLRyxfqrmPCYbv4AgT
         CRYN07m4cLXaUfMKbwDX0CCsDdYuPgtD04rZes93pxPi0DjRlHw6LMY7FFJMeBXqSZi4
         5Ic6koE4x60Q0cu2qkgGrHW4dW3Xojz0rBTYAfMT/fk0jroCoCyQmbHP3AL8pKcWMDm/
         UneG7SwFhtL2/kHQ2UCtF5xopEK1xpE77i/JN+e76eRprDx8fxKjYytmdKyvlwuotk0q
         QgEkPQBrVwAKhoSY6wEo4F8YFtxr1H/0IWLgTReLfFZQQsRk+7G8O5SG4rkOV410DKZp
         j0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146430; x=1798751230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VCaRYz4w9/D4O+87IZ9F3+3WfGkkKKGmvx1gAmgmt7M=;
        b=O7SOB8Jnh/LRWNc8bjJVy7aIxTUiDTV1Tq5vJScLbJ+dpo2se7BVQlpLtADzz4KB3a
         Lwe4qKXFSZTntQhgHH3XPuGFBNwZBjehz/lrz6Q9pXDXj3rh4hjbdHz/Natu7c/Kh/BX
         WhORZ56rftCzju/iSIoSSvFWa81s1f8Wz/oN7R3mdFyvG9pjsTE+0Bd+nezJ9JaTnDgz
         qzeLNYOAJDeZm1MsGEZTFsdPIBEYVDAjkXl9HSdV67sp7+oo2LM3smh6zqcVJm9qepBx
         7nNQeLcoBu/C6R+/LpXSyAOCPlWuipcTY/HaxzBDm8XzGxFroLEl6NiPa+BnJ2I6zpYs
         3MiA==
X-Gm-Message-State: AB4q+uFYk/9z/Hi7QykwdEDAjrHFKpAESUuQ58xyipX76i2uHojohnVj
	rqpgtP3iX7nbNLXdWnrFgxCwwWyn8I4k2ntPKIsCPMzeAqq3jGlt2MyLrg5IQQ==
X-Gm-Gg: AZFdTZdjb3sZP/kkx0qRuJ70MYg7+hwcx1hLw/30Eo8Vf9MKqiSih5vO+L7ykaGUazX
	YI3GekzxcgiFObaK6QCw2w9DQ1CgHJgAk3xnYCWqlxnVKgDrquBvs9b/zbChx5q/YfCzoiZ/qzg
	9n1jcY1XgDnOzDj8AcAHvZkLwDzFYZLaWsdHniCq0uUaJb8PjII/qPzwgAh5VODDJgWVMAqidJ3
	829dNGz1v/wKmkTMwD2v7q3U51/j/dg44AxnAZc07e53LzioY0MJZHxwLm5gGeqj9T2HzYTwenJ
	qwDbuBPasJ35Us1uZbHJy5AzIzY3NHNFe0/FAgjH12jrecEWBzuxa5dIlTNajvS4Oaqq6+zn3SZ
	vEBeKfLUzhfLUxv8k1yy5+LfahF0v9yWqUB8TujbvRgkh7LOHfE0/3NCzaRjkcAEcH94+L9nSL6
	tb08OipPSiJd/fTW49/lIBEIinAhQWzWWHxzhF7eGbQ0h2skH4SEKf95LdD4cE47sppYFUedAbB
	MtJqJ0hU+FIleVCSxZEgg4x4HTXEBwrfcgytsVTAbANvqml+7GtFb4g87aEQmgFhJbgSAoJPzgJ
	TxKwfDdSbXwuUsq5Pp1ur1s4PTNZ9C1hfD018J/nZc9vogHa0dmLNPxNp7yhCuQtsGBm+kHQr6m
	9vQ==
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr7170906eec.23.1798146429541;
        Thu, 24 Dec 2026 13:07:09 -0800 (PST)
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
Subject: [PATCH 2/6] xen/arm: vgic: Add hardware-mapped virtual PPIs
Date: Thu, 24 Dec 2026 21:06:06 +0000
Message-ID: <20261224210611.146084-3-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224210611.146084-1-deepakdas.linux@gmail.com>
References: <20261224210611.146084-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1798146431-38D2A0FD-EF409021/0/0
X-purgate-type: clean
X-purgate-size: 8590
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To let a guest's EOI deactivate a physical interrupt, its LR needs the
HW bit, which the vGIC sets when the vIRQ's pending_irq has an irq_desc.
Only SPIs routed to a guest get one today.

Add support for a PPI that Xen handles and forwards to the running vCPU
as a hardware-mapped virtual PPI:
- vgic_init_hw_ppi() gives the PPI the guest irq type, so Xen only
  drops its priority and the PPI stays active.
- vgic_inject_hw_ppi() links the virtual PPI to the PPI just taken on
  this pCPU and injects it.
- vgic_hw_ppi_is_active() tells whether the guest has yet to EOI it.

The active state of a PPI is per pCPU, so it follows the vCPU: it is
cleared on the old pCPU when the vCPU is switched out, and set on the
new one when it is switched in.

The physical PPI stays owned by Xen, so the guest enabling or disabling
such a virtual PPI must not enable or disable the physical one.

The new vGIC gets stubs. The PMU overflow interrupt is the first user,
and the virtual timer could use this later.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
 xen/arch/arm/gic-vgic.c         | 102 ++++++++++++++++++++++++++++++++
 xen/arch/arm/gic.c              |   2 +
 xen/arch/arm/include/asm/vgic.h |  23 +++++++
 xen/arch/arm/vgic.c             |   4 +-
 4 files changed, 129 insertions(+), 2 deletions(-)

diff --git a/xen/arch/arm/gic-vgic.c b/xen/arch/arm/gic-vgic.c
index e6af287a63..5fa6c8d6b4 100644
--- a/xen/arch/arm/gic-vgic.c
+++ b/xen/arch/arm/gic-vgic.c
@@ -239,6 +239,106 @@ static void gic_update_one_lr(struct vcpu *v, int i)
     }
 }
 
+/*
+ * A hardware-mapped virtual PPI is linked to a PPI that Xen handles. The
+ * PPI uses the guest irq type, so Xen only drops its priority and it stays
+ * active until the guest's EOI deactivates it through the HW bit of the LR.
+ * The active state is per pCPU, so it moves with the vCPU.
+ */
+
+/*
+ * Must be called on each pCPU that takes the PPI. The caller owns the PPI:
+ * it registers it with setup_irq() before calling this, and releases it when
+ * the pCPU goes offline.
+ */
+void vgic_init_hw_ppi(struct irq_desc *desc)
+{
+    unsigned long flags;
+
+    ASSERT(desc->irq >= NR_GIC_SGI && desc->irq < NR_LOCAL_IRQS);
+
+    spin_lock_irqsave(&desc->lock, flags);
+    desc->handler = gic_hw_ops->gic_guest_irq_type;
+    spin_unlock_irqrestore(&desc->lock, flags);
+}
+
+/* Inject a virtual PPI linked to the PPI just taken on this pCPU. */
+void vgic_inject_hw_ppi(struct vcpu *v, unsigned int ppi,
+                        struct irq_desc *desc)
+{
+    unsigned long flags;
+
+    ASSERT(v == current);
+    ASSERT(ppi >= NR_GIC_SGI && ppi < NR_LOCAL_IRQS);
+
+    spin_lock_irqsave(&v->arch.vgic.lock, flags);
+    irq_to_pending(v, ppi)->desc = desc;
+    v->arch.vgic.hw_ppi_active |= 1U << ppi;
+    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
+
+    vgic_inject_irq(v->domain, v, ppi, true);
+}
+
+/* Is the PPI linked to a virtual PPI still waiting for the guest's EOI? */
+bool vgic_hw_ppi_is_active(const struct vcpu *v, unsigned int ppi)
+{
+    ASSERT(ppi >= NR_GIC_SGI && ppi < NR_LOCAL_IRQS);
+
+    return v->arch.vgic.hw_ppi_active & (1U << ppi);
+}
+
+static void gic_set_hw_ppi_active(const struct pending_irq *p, bool active)
+{
+    struct irq_desc *desc = irq_to_desc(p->desc->irq);
+
+    spin_lock(&desc->lock);
+    gic_hw_ops->set_active_state(desc, active);
+    spin_unlock(&desc->lock);
+}
+
+/* Once the guest has EOIed the vIRQ, the GIC has deactivated its PPI. */
+static void vgic_sync_hw_ppis(struct vcpu *v)
+{
+    ASSERT(spin_is_locked(&v->arch.vgic.lock));
+
+    for_each_set_bit ( ppi, v->arch.vgic.hw_ppi_active )
+        if ( list_empty(&irq_to_pending(v, ppi)->inflight) )
+            v->arch.vgic.hw_ppi_active &= ~(1U << ppi);
+}
+
+/*
+ * The vIRQs stay in the vCPU's LRs, so their PPIs are deactivated here and
+ * made active again on the pCPU the vCPU next runs on. The device must not
+ * raise the PPI again by now, or it fires on this pCPU.
+ */
+void vgic_save_hw_ppis(struct vcpu *v)
+{
+    unsigned long flags;
+
+    spin_lock_irqsave(&v->arch.vgic.lock, flags);
+    for_each_set_bit ( ppi, v->arch.vgic.hw_ppi_active )
+        gic_set_hw_ppi_active(irq_to_pending(v, ppi), false);
+    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
+}
+
+void vgic_restore_hw_ppis(struct vcpu *v)
+{
+    unsigned long flags;
+
+    spin_lock_irqsave(&v->arch.vgic.lock, flags);
+    for_each_set_bit ( ppi, v->arch.vgic.hw_ppi_active )
+    {
+        struct pending_irq *p = irq_to_pending(v, ppi);
+
+        /* The vIRQ may have been dropped while the vCPU was not running. */
+        if ( list_empty(&p->inflight) )
+            v->arch.vgic.hw_ppi_active &= ~(1U << ppi);
+        else
+            gic_set_hw_ppi_active(p, true);
+    }
+    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
+}
+
 void vgic_sync_from_lrs(struct vcpu *v)
 {
     unsigned long flags;
@@ -256,6 +356,8 @@ void vgic_sync_from_lrs(struct vcpu *v)
     for_each_set_bit ( i, this_cpu(lr_mask) )
         gic_update_one_lr(v, i);
 
+    vgic_sync_hw_ppis(v);
+
     spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
 }
 
diff --git a/xen/arch/arm/gic.c b/xen/arch/arm/gic.c
index 3b167d0b58..c716cbdb7a 100644
--- a/xen/arch/arm/gic.c
+++ b/xen/arch/arm/gic.c
@@ -93,6 +93,7 @@ void gic_save_state(struct vcpu *v)
      */
     v->arch.lr_mask = this_cpu(lr_mask);
     gic_hw_ops->save_state(v);
+    vgic_save_hw_ppis(v);
     isb();
 }
 
@@ -103,6 +104,7 @@ void gic_restore_state(struct vcpu *v)
 
     this_cpu(lr_mask) = v->arch.lr_mask;
     gic_hw_ops->restore_state(v);
+    vgic_restore_hw_ppis(v);
 
     isb();
 }
diff --git a/xen/arch/arm/include/asm/vgic.h b/xen/arch/arm/include/asm/vgic.h
index 85e10aeece..52acc2145b 100644
--- a/xen/arch/arm/include/asm/vgic.h
+++ b/xen/arch/arm/include/asm/vgic.h
@@ -227,6 +227,9 @@ struct vgic_cpu {
 #define VGIC_V3_RDIST_LAST      (1 << 0)        /* last vCPU of the rdist */
 #define VGIC_V3_LPIS_ENABLED    (1 << 1)
     uint8_t flags;
+
+    /* Hardware-mapped virtual PPIs whose physical PPI is active */
+    uint32_t hw_ppi_active;
 };
 
 struct sgi_target {
@@ -423,6 +426,26 @@ void vcpu_vgic_free(struct vcpu *v);
 void vgic_inject_irq(struct domain *d, struct vcpu *v, unsigned int virq,
                      bool level);
 
+#ifdef CONFIG_NEW_VGIC
+static inline void vgic_init_hw_ppi(struct irq_desc *desc) {}
+static inline void vgic_inject_hw_ppi(struct vcpu *v, unsigned int ppi,
+                                      struct irq_desc *desc) {}
+static inline bool vgic_hw_ppi_is_active(const struct vcpu *v,
+                                         unsigned int ppi)
+{
+    return false;
+}
+static inline void vgic_save_hw_ppis(struct vcpu *v) {}
+static inline void vgic_restore_hw_ppis(struct vcpu *v) {}
+#else
+void vgic_init_hw_ppi(struct irq_desc *desc);
+void vgic_inject_hw_ppi(struct vcpu *v, unsigned int ppi,
+                        struct irq_desc *desc);
+bool vgic_hw_ppi_is_active(const struct vcpu *v, unsigned int ppi);
+void vgic_save_hw_ppis(struct vcpu *v);
+void vgic_restore_hw_ppis(struct vcpu *v);
+#endif
+
 extern void vgic_clear_pending_irqs(struct vcpu *v);
 
 extern bool vgic_emulate(struct cpu_user_regs *regs, union hsr hsr);
diff --git a/xen/arch/arm/vgic.c b/xen/arch/arm/vgic.c
index d3ea82a4ac..ef3bcce048 100644
--- a/xen/arch/arm/vgic.c
+++ b/xen/arch/arm/vgic.c
@@ -577,7 +577,7 @@ void vgic_disable_irqs(struct vcpu *v, uint32_t r, unsigned int n)
         desc = p->desc;
         spin_unlock_irqrestore(&v_target->arch.vgic.lock, flags);
 
-        if ( desc != NULL )
+        if ( desc != NULL && irq >= NR_LOCAL_IRQS )
         {
             spin_lock_irqsave(&desc->lock, flags);
             desc->handler->disable(desc);
@@ -627,7 +627,7 @@ void vgic_enable_irqs(struct vcpu *v, uint32_t r, unsigned int n)
         if ( !list_empty(&p->inflight) && !test_bit(GIC_IRQ_GUEST_VISIBLE, &p->status) )
             gic_raise_guest_irq(v_target, irq, p->priority);
         spin_unlock_irqrestore(&v_target->arch.vgic.lock, flags);
-        if ( p->desc != NULL )
+        if ( p->desc != NULL && irq >= NR_LOCAL_IRQS )
         {
             spin_lock_irqsave(&p->desc->lock, flags);
             irq_set_affinity(p->desc, cpumask_of(v_target->processor));
-- 
2.43.0


