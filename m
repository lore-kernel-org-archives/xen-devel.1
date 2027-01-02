Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051AA606A683
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fx+GPvKn
Received: from list by lists.xenproject.org with outflank-mailman.1555012.1725185 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhg-00075a-Pb; Sat, 02 Jan 2027 11:55:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555012.1725185; Sat, 02 Jan 2027 11:55:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhg-00075T-MT; Sat, 02 Jan 2027 11:55:20 +0000
Received: by outflank-mailman (input) for mailman id 1555012;
 Sat, 02 Jan 2027 11:55:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xjxhf-00074k-Cw
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 11:55:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjxhe-006OAx-Pw
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 12:55:18 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e531-02d0-0a2a0a5309dd-0a2a4504859a-46
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:18 +0100
Received: from [209.85.215.170] (helo=mail-pg1-f170.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e5a5-b57f-0a2a45040019-d155d7aac86e-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:18 +0100
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce46f965939so2208519a12.2
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 03:55:18 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb79f00fd9sm68688109a91.14.2027.01.02.03.55.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 03:55:16 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798890917; x=1799495717; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ex8+5ik91japPYsvwMc2hcjZnVZelnV+2Ia+3u1Vcw=;
        b=Fx+GPvKnvFTQqBslWHJc8nVZHZo5iG57ml8ca6641z9G8mUY0YxmJ/1K928U+jMZVy
         kRk9mDYH4X0zHPdOO+96Np4jzi1O5Aj6Hilvq5wDPYtvd3mzC/GuURq5+bJPoYAVsxk/
         huqmZ2RtzrKEa6L3lcua6KCCnLFKRZWpjtA1TCYfGW9oaxfGb2YsTsE0bD7YoUH8nCd1
         ZXjIEhAmJTCCJJNnEVb4GeqscwtqfbhOzHeBMDaVM0AlpCmSq9diXUPnujql2hLkk33A
         gwTacFitOyRKiDEGSXfshTSpCRzjetWgvh3PB8hS8BZweHJscXkBy1qmAIedlDqJzwqp
         nA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890917; x=1799495717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ex8+5ik91japPYsvwMc2hcjZnVZelnV+2Ia+3u1Vcw=;
        b=jLfcmy5BVEa8p+8kWS+VCvanWngR0jdhc03xJlzlzLTiT9PBfMT9OJcDdJvXplrmTp
         ysI0RuTZjwmSApjzuuCrWtI3b2IUQMHNmUWb2B/lhHdia6CsA13sAJKYYdWjkbywPdBw
         Wv6yAERX6tg6OWBHIPY2AeS7cx+840nVUOITkE7YPcP8gbzLINcz4MXbh9zsRqP0C/BV
         UGlw77ge7kOkhM+egQsEd6+GLm3e5eeTAK8/AY5WNKgG3+K5XBBCMKOVKhUv86DjnibT
         mba06ZU9QH2jdyFVabqprYdYqmXEqKeYhPEoxCWtq4JX72fbWk//VQSfpZXgKIXejs+F
         Wmkw==
X-Gm-Message-State: AB4q+uH1wluOLdPbcoR9Q8AGKgYjmgHMstXyWfLDb9NqlS/1425rUMt3
	adijybQJRjKJBi54HBn5H+GmoWEAJv0BOq1JL3bK0Uw3m0QcHu2KLTIVMo+0xWDX
X-Gm-Gg: AZFdTZdYJQT4O73eM8mO8D7Dr+/j6xdtp+vSJEBffhp5ceJ8YKNvnblWyCIiwM2Ntyk
	jlf4w856AYjo9LaosTDkeWuz0VltuCMokJ3OlpF/rfBzicihoh8cVe4KZMcxrA8gCzSEJZ31k6b
	YBpX6/nVsTlUt8BdNv+YwP/Uzz/VIkzBoDg8YVKyCc9Ca/3fuYHmfIULab+Lp0TwdGPollbL6/X
	pFRD4BUYYlS8T2aBdMw7WZ5CPgGQ8cOtGPglBz8tRKVkE96G8fVcGzc0QlySd25wihw9z4zvyZb
	8dHbs4hGKc/0etpAxWYAA95qyuEUloi6+m+CiwrKa6pgvz2NyUl3MIjaO+J4f7Yd6JGNKCgeq7v
	m19vKjzq2zhW26yZHfjUhYPv4XpWnGaq/Fz8ztRL+at6Aq3hsDE6KOLjCUHkZ2yM4e2GLmRNiBh
	VaMYSPH9qoH0m5d21xhy5jicnOxNrwWbFkww/lz6Jpb95BlumBPN8iwaBODq3++lgoYKLYTOEtb
	5ct9GC46g+9RWEhooG9G/8F7ihJzBigJhB6zzoKw+oKbBNdA6DabhczsjPNwMLkjSqWVJckVU+c
	GslbK/8EhQXM6tDE7bQDyrTlEY+KjYZhx+62L7CoULhDgzoy9CsMp007fYSUU0CWDvEja7QMlPT
	uvl0SRE7CP0HbJdNl4bnCnwBAMYxUKFEEUA==
X-Received: by 2002:a17:90b:3c0c:b0:3bc:e3ff:46b with SMTP id 98e67ed59e1d1-3bce3ff05c9mr9009230a91.29.1798890916512;
        Sat, 02 Jan 2027 03:55:16 -0800 (PST)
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
Subject: [PATCH v3 2/6] xen/arm: vgic: Add hardware-mapped virtual PPIs
Date: Sat,  2 Jan 2027 11:54:28 +0000
Message-ID: <20270102115433.1018827-3-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
References: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798890918-587C6B50-CCF8E474/0/0
X-purgate-type: clean
X-purgate-size: 11371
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
- vgic_hw_ppi_in_flight() tells whether the guest has yet to EOI it.
- vgic_hw_ppi_stray() marks a PPI taken with no vIRQ to inject.

A PPI has one descriptor per pCPU, so the vCPU keeps the PPI's number,
and the descriptor of the current pCPU is used. The vIRQ's irq_desc
stays NULL, so the code for SPIs routed to a guest is not used for it.

The active state of a PPI is per pCPU, so the vGIC moves it with the
vCPU. While the vIRQ is in flight, the guest's EOI will deactivate the
PPI, whether Xen injected the vIRQ after taking the PPI or the guest
set it pending itself. So before each entry to a guest, the PPI of each
in-flight vIRQ is set active; setting an active PPI active again
changes nothing. When the vCPU is switched out, its PPIs are
deactivated, even if their vIRQs are no longer in flight, as a vIRQ may
have been dropped meanwhile. By then the device must no longer raise
the PPI. A stray PPI is deactivated on the next entry to a guest.

The new vGIC gets stubs. The PMU overflow interrupt is the first user,
and the virtual timer could use this later.

Assisted-by: Claude:claude-opus-5-5
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
Changes in v3:
- Use the vIRQ's in-flight state instead of tracking the PPI's active
  state in two bitmaps. Before each entry to a guest, the vGIC sets the
  PPI of each in-flight vIRQ active, and gic_save_state() deactivates
  the vCPU's PPIs on switch-out. A guest that sets the virtual PPI
  pending itself now takes the generic path.
- Add vgic_hw_ppi_stray(): the vGIC deactivates a stray PPI on the next
  entry to a guest.
- Drop vgic_inject_hw_ppi().

Changes in v2:
- Keep the PPI's number per vCPU, set when the vCPU is created
  (vgic_map_hw_ppi()), so every LR for it has the HW bit, and use the
  PPI's descriptor of the current pCPU. The vIRQ's irq_desc
  stays NULL, so vgic_enable_irqs() and vgic_disable_irqs() need no
  change.
  This fixes a PPI that could stay active forever, and _IRQ_INPROGRESS
  left set on the pCPU a vCPU moved to (Gabriel).
- Make the PPI active when the guest sets the virtual PPI pending itself.

 xen/arch/arm/gic-vgic.c         | 125 ++++++++++++++++++++++++++++++--
 xen/arch/arm/gic.c              |   1 +
 xen/arch/arm/include/asm/vgic.h |  23 ++++++
 3 files changed, 143 insertions(+), 6 deletions(-)

diff --git a/xen/arch/arm/gic-vgic.c b/xen/arch/arm/gic-vgic.c
index e6af287a63..7e86a8cb63 100644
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
@@ -239,6 +249,107 @@ static void gic_update_one_lr(struct vcpu *v, int i)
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
+/* PPIs taken on this pCPU that no vIRQ was injected for */
+static DEFINE_PER_CPU(uint32_t, hw_ppi_stray);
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
+    v->arch.vgic.hw_ppi_mask |= 1U << virq;
+}
+
+/*
+ * Called by the PPI's handler when it injects no vIRQ. The PPI stays active
+ * until the next entry to a guest, once its priority has been dropped.
+ */
+void vgic_hw_ppi_stray(unsigned int ppi)
+{
+    ASSERT(ppi >= NR_GIC_SGI && ppi < NR_LOCAL_IRQS);
+
+    this_cpu(hw_ppi_stray) |= 1U << ppi;
+}
+
+/* Is the vIRQ still waiting for the guest's EOI? */
+bool vgic_hw_ppi_in_flight(struct vcpu *v, unsigned int virq)
+{
+    ASSERT(virq >= NR_GIC_SGI && virq < NR_LOCAL_IRQS);
+    ASSERT(v->arch.vgic.hw_ppi[virq]);
+
+    return !list_empty(&irq_to_pending(v, virq)->inflight);
+}
+
+static void gic_set_hw_ppi_active(unsigned int ppi, bool active)
+{
+    struct irq_desc *desc = irq_to_desc(ppi);
+
+    ASSERT(!local_irq_is_enabled());
+
+    spin_lock(&desc->lock);
+    gic_hw_ops->set_active_state(desc, active);
+    spin_unlock(&desc->lock);
+}
+
+/*
+ * Called before each entry to the guest. While a vIRQ is in flight, its PPI
+ * must be active on this pCPU, so that the guest's EOI deactivates it.
+ * Setting an active PPI active again changes nothing.
+ */
+static void vgic_load_hw_ppis(struct vcpu *v)
+{
+    uint32_t stray = this_cpu(hw_ppi_stray);
+
+    if ( unlikely(stray) )
+    {
+        for_each_set_bit ( ppi, stray )
+            gic_set_hw_ppi_active(ppi, false);
+        this_cpu(hw_ppi_stray) = 0;
+    }
+
+    for_each_set_bit ( virq, v->arch.vgic.hw_ppi_mask )
+        if ( vgic_hw_ppi_in_flight(v, virq) )
+            gic_set_hw_ppi_active(v->arch.vgic.hw_ppi[virq], true);
+}
+
+/*
+ * Called when the vCPU stops running on this pCPU, once its devices can no
+ * longer raise the PPIs. The PPIs are deactivated even if their vIRQs are
+ * no longer in flight, as a vIRQ may have been dropped meanwhile.
+ */
+void vgic_put_hw_ppis(struct vcpu *v)
+{
+    for_each_set_bit ( virq, v->arch.vgic.hw_ppi_mask )
+        gic_set_hw_ppi_active(v->arch.vgic.hw_ppi[virq], false);
+}
+
 void vgic_sync_from_lrs(struct vcpu *v)
 {
     unsigned long flags;
@@ -302,7 +413,7 @@ found:
             inflight_r = &p_r->inflight;
         }
 
-        gic_set_lr(lr, p, GICH_LR_PENDING);
+        gic_set_lr(v, lr, p, GICH_LR_PENDING);
         list_del_init(&p->lr_queue);
         set_bit(lr, &this_cpu(lr_mask));
 
@@ -383,6 +494,8 @@ void vgic_sync_to_lrs(void)
 
     gic_restore_pending_irqs(current);
 
+    vgic_load_hw_ppis(current);
+
     if ( !list_empty(&current->arch.vgic.lr_pending) && lr_all_full() )
         gic_hw_ops->update_hcr_status(GICH_HCR_UIE, true);
 }
diff --git a/xen/arch/arm/gic.c b/xen/arch/arm/gic.c
index 3b167d0b58..93647b8d3f 100644
--- a/xen/arch/arm/gic.c
+++ b/xen/arch/arm/gic.c
@@ -93,6 +93,7 @@ void gic_save_state(struct vcpu *v)
      */
     v->arch.lr_mask = this_cpu(lr_mask);
     gic_hw_ops->save_state(v);
+    vgic_put_hw_ppis(v);
     isb();
 }
 
diff --git a/xen/arch/arm/include/asm/vgic.h b/xen/arch/arm/include/asm/vgic.h
index 85e10aeece..fdbdfc0394 100644
--- a/xen/arch/arm/include/asm/vgic.h
+++ b/xen/arch/arm/include/asm/vgic.h
@@ -227,6 +227,11 @@ struct vgic_cpu {
 #define VGIC_V3_RDIST_LAST      (1 << 0)        /* last vCPU of the rdist */
 #define VGIC_V3_LPIS_ENABLED    (1 << 1)
     uint8_t flags;
+
+    /* The PPI each hardware-mapped virtual PPI is linked to, or 0 */
+    uint8_t hw_ppi[NR_LOCAL_IRQS];
+    /* The virtual PPIs that are hardware-mapped */
+    uint32_t hw_ppi_mask;
 };
 
 struct sgi_target {
@@ -423,6 +428,24 @@ void vcpu_vgic_free(struct vcpu *v);
 void vgic_inject_irq(struct domain *d, struct vcpu *v, unsigned int virq,
                      bool level);
 
+#ifdef CONFIG_NEW_VGIC
+static inline void vgic_init_hw_ppi(struct irq_desc *desc) {}
+static inline void vgic_map_hw_ppi(struct vcpu *v, unsigned int virq,
+                                   unsigned int ppi) {}
+static inline bool vgic_hw_ppi_in_flight(struct vcpu *v, unsigned int virq)
+{
+    return false;
+}
+static inline void vgic_hw_ppi_stray(unsigned int ppi) {}
+static inline void vgic_put_hw_ppis(struct vcpu *v) {}
+#else
+void vgic_init_hw_ppi(struct irq_desc *desc);
+void vgic_map_hw_ppi(struct vcpu *v, unsigned int virq, unsigned int ppi);
+bool vgic_hw_ppi_in_flight(struct vcpu *v, unsigned int virq);
+void vgic_hw_ppi_stray(unsigned int ppi);
+void vgic_put_hw_ppis(struct vcpu *v);
+#endif
+
 extern void vgic_clear_pending_irqs(struct vcpu *v);
 
 extern bool vgic_emulate(struct cpu_user_regs *regs, union hsr hsr);
-- 
2.43.0


