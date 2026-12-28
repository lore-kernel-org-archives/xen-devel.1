Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AF4606A682
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3Ek+225
Received: from list by lists.xenproject.org with outflank-mailman.1551501.1723216 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uA-0005yE-Kv; Mon, 28 Dec 2026 02:56:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551501.1723216; Mon, 28 Dec 2026 02:56:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uA-0005y1-GV; Mon, 28 Dec 2026 02:56:10 +0000
Received: by outflank-mailman (input) for mailman id 1551501;
 Mon, 28 Dec 2026 02:56:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xi0u8-0005wj-Sw
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 02:56:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi0u7-006z7o-Ur
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 03:56:07 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfa0-e002-0a2a0a5209dd-0a2a4509c94e-16
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:07 +0100
Received: from [209.85.216.42] (helo=mail-pj1-f42.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfc6-be1a-0a2a45090019-d155d82ab028-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:07 +0100
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3bb7f66702fso2200652a91.2
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 18:56:07 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9afd23eb2sm43826642a91.1.2026.12.27.18.56.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:56:05 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798426566; x=1799031366; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45fDSXLX8O2+XFP+k5E+OU6qVqPRwfV10CWYd7M4Pos=;
        b=e3Ek+225rkYLeAD8u9ePIxD5uXFRbYYg5ULuWG9zT9Di5LAhntA6vMKfuR5hhxHxXI
         h1gRbfeab1YwWLnMFUg8c/IGQJxEqwJshqEs7Relh0FyMOssaGS0ykekha9wDDmmN37q
         /o9T2uZ42Hh1g/71h9ZPhPN6+5BeGZ05BonXfyBbbC+BhsKH7n3DqTOEn9miTL8f4GxH
         IGM9XQTVyCyL1kWAZy8+sCABrEYUq4K6vldpYT8Qx6nMrURu6XJ3aHvH47HCEuVn1qqx
         P0tYAICMtjGF5kOcbXrovZdaId2apUdDT7xacevql0XzJGKgLkDUVTZMMQMa/J7RDPvl
         hEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426566; x=1799031366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=45fDSXLX8O2+XFP+k5E+OU6qVqPRwfV10CWYd7M4Pos=;
        b=EXXsjas3QEJCs7SaDuVF1FqWjoi86MmeMUUI+wbGo1oR0UKvgEHDRDl9md/3qYzKy6
         BmSct/PjEmQ9chF0aCLl6U4VPoG3E6wzMYXjShWqC6kS5zG4N9jt8FUhZv+WdHQEdtP3
         VgeYM+8OTLaIlPPEHRJrN3RTcvQOQkRWCbnFAB5iUVHCO5wvD4GsK3jUXFzwgQw/EF17
         QkImijBCzKHulFHcmctPHB6Uu+SiaR0u8fJbSww/lMRmrtmXV5+1NgqCLLAQLSSWtAhG
         YfyPXVzz1ZqOVAwLLvxV2hACkT+VlgOxFAxQq7xtFbDnq+OWZBgX5RAJzn+EK9bDWJWa
         NUkw==
X-Gm-Message-State: AB4q+uGGVs6IKYEtlnLiM2znA5oBH6e1QC1oA0sO/dDnflJRqFwvtQDB
	Cadk112B5K3mmEELgxJPMx3HnoxpGQ9aTUwfwmiikVkRvRg0tMWAlSa++gS7AJxJ
X-Gm-Gg: AZFdTZcpxbcaWF4dU2tBf1fX7BYI0qftVzeUSq03cc1dBkcVcKCdzeQxyl0UhBgoplp
	/DOaNRBb0JEJF8Jj3d+rA7kzWbwgrWhhuj/J2Sx7DaiG2H+/z8Njc/R4DthsFvVLantzlrv0ZCo
	o0S98A7uWdRl+jbu+j2yD8Rlb5DKPOlhUJzyfH7Q2OMQiw1SuXNQmLqZb2NDa67Pq7Yj98kkCdS
	es5T4WvqUMPLsCzuA/Stz0G6yVWR7p69qGBq1cjMDd6tvfQeQxYBH3HXfRPkpY/YyAR9Z0uEnYD
	2tL419+EwGqpPORR4RgTMV+jvMHj+qiSM7lYrLYTsMOc5nf60LnxCK5GgYlwJB1OlL0DR8xen5C
	mIGJRk2B1L9GcGL2KCUdjVSmziZbGgmY4msebpYTi30LgXNnxcD1nCBAcz7VjEAvfAJwS8XqR3V
	S28OVQmV39qwl/o8nDEsXasb1uh5662Wxrvk35tKTeFsU5B9LDaCDE8Upg0QQwl54CeNrcJOH8a
	uND7760UBvU70Dq+ygyvdJ2JezoamTuEBMOqvePIzNxds7zUVXs0EVGcAuj8NygsMj21F20mcGd
	vOOFZ4/vUegxgpi5rEAw+8/9RpFYvrjHxyUCD23ssAJgXzPiUg9NBmVXpEBtbYlHisE5VG4JXOo
	ioN88UJYmAwJHia1fG7l7SV78ZOecia1ZXg==
X-Received: by 2002:a17:90b:4c92:b0:3bb:a42b:15a7 with SMTP id 98e67ed59e1d1-3bbbb0e7ea6mr13820544a91.13.1798426565588;
        Sun, 27 Dec 2026 18:56:05 -0800 (PST)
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
Subject: [PATCH v2 2/6] xen/arm: vgic: Add hardware-mapped virtual PPIs
Date: Mon, 28 Dec 2026 02:55:37 +0000
Message-ID: <20261228025541.348597-3-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025541.348597-1-deepakdas.linux@gmail.com>
References: <20261228025541.348597-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798426567-39CC7034-551C7199/0/0
X-purgate-type: clean
X-purgate-size: 13545
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To let a guest's EOI deactivate a physical interrupt, its LR needs the
HW bit. The vGIC sets it today only for SPIs routed to a guest, which
have an irq_desc.

Add support for a PPI that Xen handles and forwards to the running vCPU
as a hardware-mapped virtual PPI:
- vgic_init_hw_ppi() gives the PPI the guest irq type, so Xen only
  drops its priority and the PPI stays active.
- vgic_map_hw_ppi() links a virtual PPI of a new vCPU to the PPI, so
  every LR for it has the HW bit.
- vgic_inject_hw_ppi() injects the virtual PPI when the PPI has just
  been taken on this pCPU.
- vgic_hw_ppi_is_active() tells whether the guest has yet to EOI it.

A PPI has one descriptor per pCPU, so the vCPU keeps the PPI's number,
and the descriptor of the current pCPU is used. The vIRQ's irq_desc
stays NULL, so the code for SPIs routed to a guest is not used for it.
The active state of a PPI is per pCPU too, so it follows the vCPU: it
is cleared on the old pCPU when the vCPU is switched out, and set on
the new one when it is switched in.

If the guest sets such a virtual PPI pending itself, its EOI will still
deactivate the PPI, so the PPI is made active on the vCPU's pCPU before
the vCPU runs again, as KVM does.

The new vGIC gets stubs. The PMU overflow interrupt is the first user,
and the virtual timer could use this later.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
Changes in v2:
- Keep the PPI's number per vCPU, set when the vCPU is created
  (vgic_map_hw_ppi()), so every LR for it has the HW bit, and use the
  PPI's descriptor of the current pCPU. The vIRQ's irq_desc
  stays NULL, so vgic_enable_irqs() and vgic_disable_irqs() need no
  change.
  This fixes a PPI that could stay active forever, and _IRQ_INPROGRESS
  left set on the pCPU a vCPU moved to (Gabriel).
- Make the PPI active when the guest sets the virtual PPI pending itself.

 xen/arch/arm/gic-vgic.c         | 166 ++++++++++++++++++++++++++++++--
 xen/arch/arm/gic.c              |   2 +
 xen/arch/arm/include/asm/vgic.h |  29 ++++++
 xen/arch/arm/vgic.c             |   5 +
 4 files changed, 196 insertions(+), 6 deletions(-)

diff --git a/xen/arch/arm/gic-vgic.c b/xen/arch/arm/gic-vgic.c
index e6af287a63..e37fb9a3dc 100644
--- a/xen/arch/arm/gic-vgic.c
+++ b/xen/arch/arm/gic-vgic.c
@@ -23,15 +23,23 @@
 
 static void gic_update_one_lr(struct vcpu *v, int i);
 
-static inline void gic_set_lr(int lr, struct pending_irq *p,
-                              unsigned int state)
+/* The PPI linked to a hardware-mapped virtual PPI, or 0. */
+static unsigned int hw_ppi(const struct vcpu *v, const struct pending_irq *p)
 {
+    return p->irq < NR_LOCAL_IRQS ? v->arch.vgic.hw_ppi[p->irq] : 0;
+}
+
+static inline void gic_set_lr(const struct vcpu *v, int lr,
+                              struct pending_irq *p, unsigned int state)
+{
+    unsigned int hw_irq = p->desc ? p->desc->irq : hw_ppi(v, p);
+
     ASSERT(!local_irq_is_enabled());
 
     clear_bit(GIC_IRQ_GUEST_PRISTINE_LPI, &p->status);
 
     gic_hw_ops->update_lr(lr, p->irq, p->priority,
-                          p->desc ? p->desc->irq : INVALID_IRQ, state);
+                          hw_irq ? hw_irq : INVALID_IRQ, state);
 
     set_bit(GIC_IRQ_GUEST_VISIBLE, &p->status);
     clear_bit(GIC_IRQ_GUEST_QUEUED, &p->status);
@@ -142,7 +150,7 @@ void gic_raise_guest_irq(struct vcpu *v, unsigned int virtual_irq,
 
         if (i < nr_lrs) {
             set_bit(i, &this_cpu(lr_mask));
-            gic_set_lr(i, p, GICH_LR_PENDING);
+            gic_set_lr(v, i, p, GICH_LR_PENDING);
             return;
         }
     }
@@ -185,7 +193,7 @@ static void gic_update_one_lr(struct vcpu *v, int i)
         if ( test_bit(GIC_IRQ_GUEST_ENABLED, &p->status) &&
              test_and_clear_bit(GIC_IRQ_GUEST_QUEUED, &p->status) )
         {
-            if ( p->desc == NULL )
+            if ( p->desc == NULL && !hw_ppi(v, p) )
             {
                 lr_val.pending = true;
                 gic_hw_ops->write_lr(i, &lr_val);
@@ -213,6 +221,8 @@ static void gic_update_one_lr(struct vcpu *v, int i)
 
         if ( p->desc != NULL )
             clear_bit(_IRQ_INPROGRESS, &p->desc->status);
+        else if ( hw_ppi(v, p) )
+            clear_bit(_IRQ_INPROGRESS, &irq_to_desc(hw_ppi(v, p))->status);
         clear_bit(GIC_IRQ_GUEST_VISIBLE, &p->status);
         clear_bit(GIC_IRQ_GUEST_ACTIVE, &p->status);
         p->lr = GIC_INVALID_LR;
@@ -239,6 +249,129 @@ static void gic_update_one_lr(struct vcpu *v, int i)
     }
 }
 
+/*
+ * A hardware-mapped virtual PPI is linked to a PPI that Xen handles. The
+ * PPI uses the guest irq type, so Xen only drops its priority and it stays
+ * active until the guest's EOI deactivates it through the HW bit of the LR.
+ * The active state is per pCPU, so it moves with the vCPU. A PPI has one
+ * descriptor per pCPU, so the vCPU keeps the PPI's number, and the
+ * descriptor of the current pCPU is used. p->desc stays NULL.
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
+/* Link a virtual PPI of a new vCPU to the PPI that Xen handles. */
+void vgic_map_hw_ppi(struct vcpu *v, unsigned int virq, unsigned int ppi)
+{
+    ASSERT(virq >= NR_GIC_SGI && virq < NR_LOCAL_IRQS);
+    ASSERT(ppi >= NR_GIC_SGI && ppi < NR_LOCAL_IRQS);
+
+    v->arch.vgic.hw_ppi[virq] = ppi;
+}
+
+/* Inject a hardware-mapped virtual PPI whose PPI was just taken here. */
+void vgic_inject_hw_ppi(struct vcpu *v, unsigned int virq)
+{
+    unsigned long flags;
+
+    ASSERT(v == current);
+    ASSERT(v->arch.vgic.hw_ppi[virq]);
+
+    spin_lock_irqsave(&v->arch.vgic.lock, flags);
+    v->arch.vgic.hw_ppi_active |= 1U << virq;
+    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
+
+    vgic_inject_irq(v->domain, v, virq, true);
+}
+
+/*
+ * The guest set a hardware-mapped virtual PPI pending itself. Its EOI will
+ * deactivate the PPI, so the PPI is made active on the vCPU's pCPU before
+ * the vCPU next runs.
+ */
+void vgic_set_hw_ppi_pending(struct vcpu *v, unsigned int virq)
+{
+    unsigned long flags;
+
+    spin_lock_irqsave(&v->arch.vgic.lock, flags);
+    v->arch.vgic.hw_ppi_guest_pending |= 1U << virq;
+    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
+
+    vgic_inject_irq(v->domain, v, virq, true);
+}
+
+/* Is the PPI linked to a virtual PPI still waiting for the guest's EOI? */
+bool vgic_hw_ppi_is_active(const struct vcpu *v, unsigned int virq)
+{
+    ASSERT(virq >= NR_GIC_SGI && virq < NR_LOCAL_IRQS);
+
+    return v->arch.vgic.hw_ppi_active & (1U << virq);
+}
+
+static void gic_set_hw_ppi_active(unsigned int ppi, bool active)
+{
+    struct irq_desc *desc = irq_to_desc(ppi);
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
+    for_each_set_bit ( virq, v->arch.vgic.hw_ppi_active )
+        gic_set_hw_ppi_active(v->arch.vgic.hw_ppi[virq], false);
+    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
+}
+
+void vgic_restore_hw_ppis(struct vcpu *v)
+{
+    unsigned long flags;
+
+    spin_lock_irqsave(&v->arch.vgic.lock, flags);
+    for_each_set_bit ( virq, v->arch.vgic.hw_ppi_active )
+    {
+        /* The vIRQ may have been dropped while the vCPU was not running. */
+        if ( list_empty(&irq_to_pending(v, virq)->inflight) )
+            v->arch.vgic.hw_ppi_active &= ~(1U << virq);
+        else
+            gic_set_hw_ppi_active(v->arch.vgic.hw_ppi[virq], true);
+    }
+    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
+}
+
 void vgic_sync_from_lrs(struct vcpu *v)
 {
     unsigned long flags;
@@ -256,6 +389,8 @@ void vgic_sync_from_lrs(struct vcpu *v)
     for_each_set_bit ( i, this_cpu(lr_mask) )
         gic_update_one_lr(v, i);
 
+    vgic_sync_hw_ppis(v);
+
     spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
 }
 
@@ -302,7 +437,7 @@ found:
             inflight_r = &p_r->inflight;
         }
 
-        gic_set_lr(lr, p, GICH_LR_PENDING);
+        gic_set_lr(v, lr, p, GICH_LR_PENDING);
         list_del_init(&p->lr_queue);
         set_bit(lr, &this_cpu(lr_mask));
 
@@ -377,12 +512,31 @@ out:
     return rc;
 }
 
+static void vgic_activate_guest_hw_ppis(struct vcpu *v)
+{
+    spin_lock(&v->arch.vgic.lock);
+    for_each_set_bit ( virq, v->arch.vgic.hw_ppi_guest_pending )
+    {
+        if ( !list_empty(&irq_to_pending(v, virq)->inflight) &&
+             !(v->arch.vgic.hw_ppi_active & (1U << virq)) )
+        {
+            gic_set_hw_ppi_active(v->arch.vgic.hw_ppi[virq], true);
+            v->arch.vgic.hw_ppi_active |= 1U << virq;
+        }
+    }
+    v->arch.vgic.hw_ppi_guest_pending = 0;
+    spin_unlock(&v->arch.vgic.lock);
+}
+
 void vgic_sync_to_lrs(void)
 {
     ASSERT(!local_irq_is_enabled());
 
     gic_restore_pending_irqs(current);
 
+    if ( unlikely(current->arch.vgic.hw_ppi_guest_pending) )
+        vgic_activate_guest_hw_ppis(current);
+
     if ( !list_empty(&current->arch.vgic.lr_pending) && lr_all_full() )
         gic_hw_ops->update_hcr_status(GICH_HCR_UIE, true);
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
index 85e10aeece..51fc448c31 100644
--- a/xen/arch/arm/include/asm/vgic.h
+++ b/xen/arch/arm/include/asm/vgic.h
@@ -227,6 +227,13 @@ struct vgic_cpu {
 #define VGIC_V3_RDIST_LAST      (1 << 0)        /* last vCPU of the rdist */
 #define VGIC_V3_LPIS_ENABLED    (1 << 1)
     uint8_t flags;
+
+    /* Hardware-mapped virtual PPIs whose physical PPI is active */
+    uint32_t hw_ppi_active;
+    /* Hardware-mapped virtual PPIs the guest set pending itself */
+    uint32_t hw_ppi_guest_pending;
+    /* The PPI each hardware-mapped virtual PPI is linked to, or 0 */
+    uint8_t hw_ppi[NR_LOCAL_IRQS];
 };
 
 struct sgi_target {
@@ -423,6 +430,28 @@ void vcpu_vgic_free(struct vcpu *v);
 void vgic_inject_irq(struct domain *d, struct vcpu *v, unsigned int virq,
                      bool level);
 
+#ifdef CONFIG_NEW_VGIC
+static inline void vgic_init_hw_ppi(struct irq_desc *desc) {}
+static inline void vgic_map_hw_ppi(struct vcpu *v, unsigned int virq,
+                                   unsigned int ppi) {}
+static inline void vgic_inject_hw_ppi(struct vcpu *v, unsigned int virq) {}
+static inline bool vgic_hw_ppi_is_active(const struct vcpu *v,
+                                         unsigned int virq)
+{
+    return false;
+}
+static inline void vgic_save_hw_ppis(struct vcpu *v) {}
+static inline void vgic_restore_hw_ppis(struct vcpu *v) {}
+#else
+void vgic_init_hw_ppi(struct irq_desc *desc);
+void vgic_map_hw_ppi(struct vcpu *v, unsigned int virq, unsigned int ppi);
+void vgic_inject_hw_ppi(struct vcpu *v, unsigned int virq);
+void vgic_set_hw_ppi_pending(struct vcpu *v, unsigned int virq);
+bool vgic_hw_ppi_is_active(const struct vcpu *v, unsigned int virq);
+void vgic_save_hw_ppis(struct vcpu *v);
+void vgic_restore_hw_ppis(struct vcpu *v);
+#endif
+
 extern void vgic_clear_pending_irqs(struct vcpu *v);
 
 extern bool vgic_emulate(struct cpu_user_regs *regs, union hsr hsr);
diff --git a/xen/arch/arm/vgic.c b/xen/arch/arm/vgic.c
index d3ea82a4ac..cd7213fffa 100644
--- a/xen/arch/arm/vgic.c
+++ b/xen/arch/arm/vgic.c
@@ -680,6 +680,11 @@ void vgic_set_irqs_pending(struct vcpu *v, uint32_t r, unsigned int rank)
                 continue;
             }
         }
+        else if ( v->arch.vgic.hw_ppi[irq] )
+        {
+            vgic_set_hw_ppi_pending(v, irq);
+            continue;
+        }
 
         /*
          * If the interrupt is per-vCPU, then we want to inject the vIRQ
-- 
2.43.0


