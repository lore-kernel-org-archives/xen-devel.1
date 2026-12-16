Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B3F606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgnOyCNF
Received: from list by lists.xenproject.org with outflank-mailman.1535531.1716270 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdymo-000056-FI; Wed, 16 Dec 2026 23:51:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535531.1716270; Wed, 16 Dec 2026 23:51:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdymo-00004w-AU; Wed, 16 Dec 2026 23:51:54 +0000
Received: by outflank-mailman (input) for mailman id 1535531;
 Wed, 16 Dec 2026 23:51:53 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xdymn-0008Jw-1l
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 23:51:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdymm-006ZG8-F5
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 00:51:52 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2323bf-8faa-0a2a0a5109dd-0a2a4505c1bc-48
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:51:52 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b232418-4cb1-0a2a45050019-d155802fec39-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:51:52 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso1633155e9.0
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:51:52 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net (cm-93-156-217-168.telecable.es.
 [93.156.217.168]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcacd4sm138484785e9.9.2026.12.16.15.51.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:51:51 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797465112; x=1798069912; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TkyZSEYbP0ZtURpTTFsIOU/pC6ahPS7rVcZpR5X2eJE=;
        b=qgnOyCNFbzZyCVN/fi3l6ROOVUBbrlxdcQwS+IopDw/CQUvKJ0WEZwCSPFc/vGXCPj
         8l249OQtZgf9GdXtx6nUT4SWUlfXsHGb7KUvJujV9QuM8yu+hY/eDf1nI4j416+taKqO
         Xd/yhMmvuM/cr7uOpQHGrZDmpzGaWU3DRqzJ7YwAxYD2wdTFfSeBmWHvQFMWrR6/RP6x
         nNrKHR8NcnhotS6IgBxl3Wexx9aO1SKaARRBA4cSzMrUY2Q82lRlMS7pSkHUzniBCOHO
         vd+0yw2qMyopeai4Vsdz43Wor/bL0sOitjAf2bDxFVx8QPLlqWRWAyLskL5SCpIgfNpC
         QkRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465112; x=1798069912;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkyZSEYbP0ZtURpTTFsIOU/pC6ahPS7rVcZpR5X2eJE=;
        b=c+O48tS1jLB1/Jrdv2ArJbiflMY8rOzRLcpCMVAWlHDetjcmfv3DZrzjo4W5kZ3YVZ
         y5WzIYopn8eSzJAp4UiIX3/8VRrrG58IWPG5jio6u3avZ8Kvy6L+naUzv+yc9bhRVhHo
         nbP7JW43Wb1efVBCwSERmrlfl6m6hO982kkCXOZfmG9jUnwNhB2VwqZyd2RuorudQzpB
         SdJX6OkMT55pTPacNwMWWDZMsqHD5R6dZvWxosIBC2jUimk+pvsA2BpKTfGxfAZXBuDf
         nTigpOnHPf3uQa5Efz0rR+ofSuOU/garmVDrtJAyMOUZO/fCIxmUjf9GhDvbkAjp2aRk
         DH1Q==
X-Gm-Message-State: AB4q+uFnW2pVSTtehmtcmGi2mBpfvh/w3rbtcIDCnsqs8a26fh2ztO4Y
	5dGofHEST3OL9vETWorZQx/7fBTSlfj/Kn/83ovSNyBhW3We0CnboRzDlCktq1T5
X-Gm-Gg: AZFdTZcRrNbfRLa/j+7ZytECXer1B2m5GKTbJ5vK/kI/y/8aPQeHwMaS6qEyjfQB4UK
	BaZ/yl+hjSUnJwOSvFCK4KkfY4ogvgVH3QXY8Uyj1C6jRS7S5vr3nyJGuBKeHeZaxS0ns0kFtGV
	68OM3pSW4LpM3MDItX8lYRG8DG9D+9TUjuoWdlLUrOUD6um2oV9TkfCMT6INv/F3LttW0FfnvtK
	vkBuA5XvhLQ8gznrWMuPo5Cy5QglqJZz8gqJuLavTaLqxzIVvjLK2GQhUAddyK1A18pvUnR3Kso
	nUBw0LiN9BYSt3tAnZd0q+jgWboElSEvh1+w+ZqkQ6DD26JDICiSU05UECcVTsCd9j0UKpGEkno
	Dzzm4oMcztwxcIdGpkfyJ83/ONweSMWRb1t4v+6Fshr16h+iXSDzodRFTm7mZlVaoB0OCOGk46j
	0d8slT3woR9jJk8ubC9snv6w1zPUqDau4AJ1oToV/PMpQoWop4IWNCscHZnZlAncd+zXMNHZF+K
	e/NiVdPnGGf3Lwcq9uMXpaLtpq4/qBl/VCHfkXDm1fjmdCPw/6Q9tOVo0hGWJf4eEkegi+fp2F+
	TCEp7ak1REIN8HFNlaa72NTe1FaN1aZ1OiWyG3F2t+klvPmi9wR8MrmwZ/PFeVSfqBtXIPqbhm+
	RcL1nPTg9FrbdPNjiNGI7KdFMQTghzlY=
X-Received: by 2002:a05:600c:4e90:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bd9e0b405fmr1237355e9.6.1797465111861;
        Wed, 16 Dec 2026 15:51:51 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/2] xen/arm: new vgic: avoid updating the vtimer line on every trap
Date: Thu, 17 Dec 2026 00:50:53 +0100
Message-ID: <20261216235054.99881-2-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216235054.99881-1-gabi.qs.mail@gmail.com>
References: <20261216235054.99881-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1797465112-72EB12A1-51B44557/0/0
X-purgate-type: clean
X-purgate-size: 5760
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vtimer_update_irqs() is called on every trap to update the line level
of the vtimer IRQ. This forces the IRQ lookup, its irq_lock and the
injection check on every trap, even if the trap is unrelated to the
vtimer, adding overhead.

The line level is only needed when deciding if the IRQ is queued.
vgic_prune_ap_list() already does that on every trap (unless the
ap_list is empty, in which case there is nothing to update). A disabled
IRQ is never on the ap_list, so vgic_mmio_write_senable() also needs to
refresh it before queueing.

Add vgic_update_vtimer_line(), call it from both places and drop the
vtimer update from vtimer_update_irqs().

Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/vgic/vgic-mmio.c |  9 ++++++++
 xen/arch/arm/vgic/vgic.c      | 40 +++++++++++++++++++++++++++++++++++
 xen/arch/arm/vgic/vgic.h      |  1 +
 xen/arch/arm/vtimer.c         | 14 ------------
 4 files changed, 50 insertions(+), 14 deletions(-)

diff --git a/xen/arch/arm/vgic/vgic-mmio.c b/xen/arch/arm/vgic/vgic-mmio.c
index 145f95da91..5efb6f21c9 100644
--- a/xen/arch/arm/vgic/vgic-mmio.c
+++ b/xen/arch/arm/vgic/vgic-mmio.c
@@ -88,6 +88,15 @@ void vgic_mmio_write_senable(struct vcpu *vcpu,
         }
 
         irq->enabled = true;
+
+       /*
+        * A disabled IRQ is not on the ap_list, so its virtual line_level
+        * is not refreshed while it is disabled. Refresh it before
+        * queueing so it does not carry on with an inconsistent state.
+        */
+        if ( vcpu->arch.virt_timer.irq == irq->intid )
+            vgic_update_vtimer_line(irq);
+
         if ( irq->hw )
         {
             /*
diff --git a/xen/arch/arm/vgic/vgic.c b/xen/arch/arm/vgic/vgic.c
index 663fa16995..ccc2bce72b 100644
--- a/xen/arch/arm/vgic/vgic.c
+++ b/xen/arch/arm/vgic/vgic.c
@@ -409,6 +409,38 @@ void vgic_inject_irq(struct domain *d, struct vcpu *vcpu, unsigned int intid,
     return;
 }
 
+/**
+ * vgic_update_vtimer_line() - Refresh the vtimer virtual line level
+ * @irq:     The virtual IRQ, with irq->irq_lock held.
+ *
+ * This is for callers that already hold irq->irq_lock and decide
+ * themselves whether the IRQ is queued or removed afterwards.
+ * vgic_inject_irq() would take irq_lock again and queue the IRQ, so
+ * this only refreshes the virtual line_level from the timer state.
+ */
+void vgic_update_vtimer_line(struct vgic_irq *irq)
+{
+    /*
+     * For the virtual timer we read the current state from the hardware.
+     * Technically we should keep the CNTx_CTL_MASK bit here, to catch if
+     * the timer interrupt is masked. However Xen *always* masks the timer
+     * upon entering the hypervisor, leaving it up to the guest to un-mask it.
+     * So we would always read a "low" level, despite the condition being
+     * actually "high". Ignoring the mask bit solves this (for now).
+     *
+     * TODO: The proper fix for this is to make vtimer vIRQ hardware mapped,
+     * but this requires reworking the arch timer to implement this.
+     */
+    bool level = (READ_SYSREG(CNTV_CTL_EL0) &
+             (CNTx_CTL_ENABLE | CNTx_CTL_PENDING)) ==
+            (CNTx_CTL_ENABLE | CNTx_CTL_PENDING);
+
+    ASSERT(spin_is_locked(&irq->irq_lock));
+
+    if ( vgic_validate_injection(irq, level) )
+        irq->line_level = level;
+}
+
 /**
  * vgic_prune_ap_list() - Remove non-relevant interrupts from the ap_list
  *
@@ -437,6 +469,14 @@ retry:
 
         BUG_ON(vcpu != irq->vcpu);
 
+        /*
+         * line_level does not follow the timer condition by itself.
+         * Refresh it from the timer state before the oracle decides
+         * whether the IRQ stays queued.
+         */
+        if ( vcpu->arch.virt_timer.irq == irq->intid )
+            vgic_update_vtimer_line(irq);
+
         target_vcpu = vgic_target_oracle(irq);
 
         if ( !target_vcpu )
diff --git a/xen/arch/arm/vgic/vgic.h b/xen/arch/arm/vgic/vgic.h
index 534b24bcd3..9a27f62f8b 100644
--- a/xen/arch/arm/vgic/vgic.h
+++ b/xen/arch/arm/vgic/vgic.h
@@ -50,6 +50,7 @@ struct vgic_irq *vgic_get_irq(struct domain *d, struct vcpu *vcpu,
 void vgic_put_irq(struct domain *d, struct vgic_irq *irq);
 void vgic_queue_irq_unlock(struct domain *d, struct vgic_irq *irq,
                            unsigned long flags);
+void vgic_update_vtimer_line(struct vgic_irq *irq);
 void vgic_kick_vcpus(struct domain *d);
 
 static inline void vgic_get_irq_kref(struct vgic_irq *irq)
diff --git a/xen/arch/arm/vtimer.c b/xen/arch/arm/vtimer.c
index 18f5676158..e8ebe86a4f 100644
--- a/xen/arch/arm/vtimer.c
+++ b/xen/arch/arm/vtimer.c
@@ -383,20 +383,6 @@ static void vtimer_update_irq(struct vcpu *v, struct vtimer *vtimer,
  */
 void vtimer_update_irqs(struct vcpu *v)
 {
-    /*
-     * For the virtual timer we read the current state from the hardware.
-     * Technically we should keep the CNTx_CTL_MASK bit here, to catch if
-     * the timer interrupt is masked. However Xen *always* masks the timer
-     * upon entering the hypervisor, leaving it up to the guest to un-mask it.
-     * So we would always read a "low" level, despite the condition being
-     * actually "high".  Ignoring the mask bit solves this (for now).
-     *
-     * TODO: The proper fix for this is to make vtimer vIRQ hardware mapped,
-     * but this requires reworking the arch timer to implement this.
-     */
-    vtimer_update_irq(v, &v->arch.virt_timer,
-                      READ_SYSREG(CNTV_CTL_EL0) & ~CNTx_CTL_MASK);
-
     /* For the physical timer we rely on our emulated state. */
     vtimer_update_irq(v, &v->arch.phys_timer, v->arch.phys_timer.ctl);
 }
-- 
2.56.1


