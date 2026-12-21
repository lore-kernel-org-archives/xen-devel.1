Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3200606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4IuwLp6
Received: from list by lists.xenproject.org with outflank-mailman.1544325.1719604 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgcR-0005JW-OF; Mon, 21 Dec 2026 16:52:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544325.1719604; Mon, 21 Dec 2026 16:52:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgcR-0005JP-LY; Mon, 21 Dec 2026 16:52:15 +0000
Received: by outflank-mailman (input) for mailman id 1544325;
 Mon, 21 Dec 2026 16:52:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfgcQ-00057D-PL
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:52:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgcP-004Nnn-Jv
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:52:13 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b295932-e002-0a2a0a5209dd-0a2a4504e796-12
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:52:13 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b29593d-b57f-0a2a45040019-d155802bcdca-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:52:13 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so43922425e9.1
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 08:52:13 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm198103255e9.2.2026.12.21.08.52.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:52:12 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871933; x=1798476733; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3RGC6mfcLykini3nGQNAhweVb2b9n4ERkIUTE4PAGek=;
        b=V4IuwLp66V3DH65ueNr2Zow1cJ1G13eIMaSvliWTnpdSq2sa0DODcpZas45CqqCQZY
         N+xPF8uEgrvLPKKzi2GxaBulgAqGn5gVkjwmxy5LHxn89b8CWfowLymVMmYigZ2hT+qU
         xRZEmw1tXePQNP21TlZgpXDAzDJL2e/UKDIJbnqk66oeJ5Tkmgnff/b6IaX1pvnSQ7Sm
         jgiiliTHVR1+aw5roPh/dYykpoNyd2+VU7H/dUyjbSFVl+aXCFTBj9dSbXohzMfMqqnO
         Xxmy1Kr+ZiyxA44w2VaDbgSjYQdparg5r3xy/ypSSWqaqhc1p7rHEkshynib8VDAlV+f
         ETxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871933; x=1798476733;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3RGC6mfcLykini3nGQNAhweVb2b9n4ERkIUTE4PAGek=;
        b=ptatQYSUGr7uhofwJfrzNzlDz1aEU11i7OArow+Kc9UQyO5W1Rff6REzkYmX7flpqG
         rnM9cAcmpu1Rjqf/aDRv4LLHCCZD+PTBIUHvm9KTH2Ag93UEIMzqmHszOjF70PaD4qpf
         hk7w/5Wq12FTmxxE6QudSVWPgUUrdxGXvngqYSG+Oh69P48ExALgRdt3+UxKF6Z2vWU9
         +AyPt/0ipZwpJt+DzQbqBXnxW2WoN8m5iZP4Oeldb7x8UogEGvQsPcT45EECiKWsOGct
         VeV8B30q8S+XfdfDpDgzcKh6f4MIUXqNvn0N9EXO6gNzPElIL4XPnBtL5CLagDpMV5mW
         MfHw==
X-Gm-Message-State: AB4q+uE22nr2rmqYijlpFtUlf/utdYRWSGLMt8Hang8s1f//CCX7W0Wd
	I9w/y++wqRanNRo0jUEFQoQ/eVA1d0Cv9vTeTJkb3F4TQGeel1CNlmQLBjRWxtJU
X-Gm-Gg: AZFdTZfxrGwB8nQT7gpC9Q/vZonOm0OpoqXBmNeqh/dwpCMeul9LOwZKfVt21il14cn
	iyVel1o/rv9Bun/8zpRHAR2YgeWhDtvRl7luxL9w5skLU+PEe85d1yKf6UW/VXnt6L9SJQ9eznw
	fvm9zLLZmI/tKh+hBivXe+RURfeGVSPP75nHcbbgVku4BSwHiajCZdAJ2AYcQlS9KMeT+Zx5o4g
	kiKxJd5qU4S6eCFwRvuxLyuBooqTMwTCMBr+2RPSXv5gCNSb5Ysi1oOfiGWMj1yIfSg/NuZ/lSJ
	1rbFixZFQsNgVbCY/M81wwfhmo3kGPMdHx2JBy+qKqzcj97oxU4S80YuZjgbC3gU24lFqRX5Ysk
	cdh3xm3wHltK9FtLl25PvTZvKnTy/4g9MYuwahPWlBXavQ6cYRl23OTYTgMMqEpxpUXK/kp9pDh
	nPX1u6XVkfYwpcdPs2LGWQ+4hVjHxEkdxVTSq4UOPntS0TIkZ6Sl2CoAVYy/L7i0H6STsQWYi/q
	FzQ67Jxigzq+W77sbDSfjV5OztvQNHlwHyDxSfcaK6xbuYHPYK6y9PMBLWzb0pRtf2+rF0EwaoD
	JzwKLSMQaMnMfgCE7JfoPYzjG/qKyzR1a9uMGDb3hT8YsbIhBwjmaAnKEcnMd8j2vUAr9anciw=
	=
X-Received: by 2002:a05:600c:1f86:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdb28ca44dmr136782515e9.23.1797871932853;
        Mon, 21 Dec 2026 08:52:12 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/2] xen/arm: new VGIC: use ELRSR to skip empty LRs when folding
Date: Mon, 21 Dec 2026 17:51:54 +0100
Message-ID: <20261221165155.57204-2-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221165155.57204-1-gabi.qs.mail@gmail.com>
References: <20261221165155.57204-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797871933-508D9B50-DD8CD4CD/0/0
X-purgate-type: clean
X-purgate-size: 5689
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vgic_v2_fold_lr_state() reads and clears every LR in use on each guest
exit, even when the guest has already handled the interrupt and the LR
is empty. On GICv2 each of those is an MMIO access to GICH.

GICH_ELRSR reports which LRs are empty, so a single read is enough to
know which ones need to be looked at. Save the INTID when populating an
LR, so that the LRs reported as empty can be handled without reading or
clearing them, as an LR in the invalid state is ignored by the GIC and
is fully rewritten when populated again. LRs with EOI set are not
reported as empty, so they still go through read_lr() and clear_lr().

KVM clears the empty LRs anyway, but Xen saves and restores all LRs on
context switch, so an LR left in the invalid state never reaches
another vCPU.

On a Raspberry Pi 4 (GIC-400, 4 LRs), with the guest handling four SGIs
before each exit, the average cost of a hypercall goes from 13.66 us to
13.25 us.

Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/gic-v2.c               | 11 +++++++++++
 xen/arch/arm/include/asm/gic.h      |  2 ++
 xen/arch/arm/include/asm/new_vgic.h |  2 ++
 xen/arch/arm/vgic/vgic-v2.c         | 30 +++++++++++++++--------------
 4 files changed, 31 insertions(+), 14 deletions(-)

diff --git a/xen/arch/arm/gic-v2.c b/xen/arch/arm/gic-v2.c
index 67caf1c..5b2bd00 100644
--- a/xen/arch/arm/gic-v2.c
+++ b/xen/arch/arm/gic-v2.c
@@ -576,6 +576,16 @@ static void gicv2_write_lr(int lr, const struct gic_lr *lr_reg)
     writel_gich(lrv, GICH_LR + lr * 4);
 }
 
+static uint64_t gicv2_read_elrsr(void)
+{
+    uint64_t elrsr = readl_gich(GICH_ELSR0);
+
+    if ( gicv2_info.nr_lrs > 32 )
+        elrsr |= (uint64_t)readl_gich(GICH_ELSR1) << 32;
+
+    return elrsr;
+}
+
 static void gicv2_hcr_status(uint32_t flag, bool status)
 {
     uint32_t hcr = readl_gich(GICH_HCR);
@@ -1571,6 +1581,7 @@ static const struct gic_hw_operations gicv2_ops = {
     .clear_lr            = gicv2_clear_lr,
     .read_lr             = gicv2_read_lr,
     .write_lr            = gicv2_write_lr,
+    .read_elrsr          = gicv2_read_elrsr,
     .read_vmcr_priority  = gicv2_read_vmcr_priority,
     .read_apr            = gicv2_read_apr,
     .read_pending_state  = gicv2_read_pending_state,
diff --git a/xen/arch/arm/include/asm/gic.h b/xen/arch/arm/include/asm/gic.h
index 4051fad..258155d 100644
--- a/xen/arch/arm/include/asm/gic.h
+++ b/xen/arch/arm/include/asm/gic.h
@@ -445,6 +445,8 @@ struct gic_hw_operations {
     void (*read_lr)(int lr, struct gic_lr *lr_reg);
     /* Write LR register from gic_lr structure */
     void (*write_lr)(int lr, const struct gic_lr *lr_reg);
+    /* Read ELRSR registers */
+    uint64_t (*read_elrsr)(void);
     /* Read VMCR priority */
     unsigned int (*read_vmcr_priority)(void);
     /* Read APRn register */
diff --git a/xen/arch/arm/include/asm/new_vgic.h b/xen/arch/arm/include/asm/new_vgic.h
index 6f7af0e..ef72707 100644
--- a/xen/arch/arm/include/asm/new_vgic.h
+++ b/xen/arch/arm/include/asm/new_vgic.h
@@ -162,6 +162,8 @@ struct vgic_cpu {
 
     unsigned int used_lrs;
 
+    uint16_t lr_intid[VGIC_V2_MAX_LRS];
+
     /*
      * List of IRQs that this VCPU should consider because they are either
      * Active or Pending (hence the name; AP list), or because they recently
diff --git a/xen/arch/arm/vgic/vgic-v2.c b/xen/arch/arm/vgic/vgic-v2.c
index f6a58ed..7582293 100644
--- a/xen/arch/arm/vgic/vgic-v2.c
+++ b/xen/arch/arm/vgic/vgic-v2.c
@@ -63,6 +63,7 @@ void vgic_v2_fold_lr_state(struct vcpu *vcpu)
 {
     struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic;
     unsigned int used_lrs = vcpu->arch.vgic.used_lrs;
+    uint64_t elsr = 0;
     unsigned long flags;
     unsigned int lr;
 
@@ -71,6 +72,9 @@ void vgic_v2_fold_lr_state(struct vcpu *vcpu)
 
     gic_hw_ops->update_hcr_status(GICH_HCR_UIE, false);
 
+    if ( used_lrs >= 2 )
+        elsr = gic_hw_ops->read_elrsr();
+
     for ( lr = 0; lr < used_lrs; lr++ )
     {
         struct gic_lr lr_val;
@@ -78,20 +82,17 @@ void vgic_v2_fold_lr_state(struct vcpu *vcpu)
         struct vgic_irq *irq;
         struct irq_desc *desc = NULL;
 
-        gic_hw_ops->read_lr(lr, &lr_val);
-
-        /*
-         * TODO: Possible optimization to avoid reading LRs:
-         * Read the ELRSR to find out which of our LRs have been cleared
-         * by the guest. We just need to know the IRQ number for those, which
-         * we could save in an array when populating the LRs.
-         * This trades one MMIO access (ELRSR) for possibly more than one (LRs),
-         * but requires some more code to save the IRQ number and to handle
-         * those finished IRQs according to the algorithm below.
-         * We need some numbers to justify this: chances are that we don't
-         * have many LRs in use most of the time, so we might not save much.
-         */
-        gic_hw_ops->clear_lr(lr);
+        if ( (elsr >> lr) & 1 )
+        {
+            lr_val.virq = vgic_cpu->lr_intid[lr];
+            lr_val.active = false;
+            lr_val.pending = false;
+        }
+        else
+        {
+            gic_hw_ops->read_lr(lr, &lr_val);
+            gic_hw_ops->clear_lr(lr);
+        }
 
         intid = lr_val.virq;
         irq = vgic_get_irq(vcpu->domain, vcpu, intid);
@@ -199,6 +200,7 @@ void vgic_v2_populate_lr(struct vcpu *vcpu, struct vgic_irq *irq, int lr)
     struct gic_lr lr_val = {0};
 
     lr_val.virq = irq->intid;
+    vcpu->arch.vgic.lr_intid[lr] = irq->intid;
 
     if ( irq_is_pending(irq) )
     {
-- 
2.56.1


