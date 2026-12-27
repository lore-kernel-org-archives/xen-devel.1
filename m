Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530AC606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 27 Dec 2026 15:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UjlqfbWU
Received: from list by lists.xenproject.org with outflank-mailman.1551361.1723153 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhq6e-0004mh-9T; Sun, 27 Dec 2026 15:24:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551361.1723153; Sun, 27 Dec 2026 15:24:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhq6e-0004ma-4w; Sun, 27 Dec 2026 15:24:20 +0000
Received: by outflank-mailman (input) for mailman id 1551361;
 Sun, 27 Dec 2026 15:24:18 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xhq6c-0004mB-7C
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 15:24:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhq6Z-009gIq-RR
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 16:24:15 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b312d3c-02d0-0a2a0a5309dd-0a2a450c8178-16
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 16:24:15 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b312d9f-f479-0a2a450c0019-d155dd35cc3c-3
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 16:24:15 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4f154008758so1658804f8f.0
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 07:24:15 -0800 (PST)
Received: from laptop-fedora.tail006fee.ts.net ([91.117.19.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm47640583f8f.25.2026.12.27.07.24.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 07:24:14 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385055; x=1798989855; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FTAc2e7Z97QvP1Rpzty7YIF7N9/bmG2aXus2amOWd3s=;
        b=UjlqfbWUZmTgyAdt2vBvwClrMS6+viOaN+4N6ISfp4C3a2ED3+4w/8VMyz/Xl+ohID
         0eX2XBtfJe0qdFsaaIGR9aLxfXYdvSG9jALoDv8uTOhuSvaRzY1ZCfdg3PwkQJNLSZRD
         3Irvd6b9rIE8ufCq64nXtd/lSB65dGSvhMe5fJyVUdwDfansvmobAL/lX6wblPZYhN16
         b9gvRP063QTgFqa+9rx1Fw1s3D0pps6Iv4vStta7Vx7GAHRBbLF74hhT+4LFWzqNhYM2
         DfpHVBjVVwRqnggz0x6VrV8bVmmjPrt2T470MxXKqvoLx8nAkF30Q8P1/uUdle1CiAJO
         GHrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385055; x=1798989855;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FTAc2e7Z97QvP1Rpzty7YIF7N9/bmG2aXus2amOWd3s=;
        b=IODerDUGTOjFm+jidcIfyuVDreYTcBNfF8K8AharQz7YksgrskEZyPbd/TTS4bBDc4
         fadFy1/biEtwl7MGzLEqQfEX9gpgpeqEuocg1WVY5U4r1VeL/9dKi7eBzlqi8qpn76fu
         qo8v+fgVBxaRDkELK8E5cgiGM/EwWVUIpu7LsatkTNQ0VrWiXJY/+o5LSKbgQ8jkFa0i
         5huEeMz4oDu1NIHrgdL6IKANmsTUpYFaJeHlhRTEg0ZX95+GnB6AOKt9MXRXyArtfMqL
         R0qroNl8CkK+2pUVWQSYKoMmDARl76eHtiraF8CZDPa/zX8Nso+EfiNftqNx5wlkAAHg
         v3OA==
X-Gm-Message-State: AB4q+uHYrDx652m8394GbWsEVHU9MydT7q02ZVTy75N+7xfabjV17k2g
	gqs01gqgVK1LH7vVjpOm58bHczLNHJBvqiTwGkkxMAxbOVf/31g0Sfm4qUE4B6q5
X-Gm-Gg: AZFdTZdi3i6KxLfwDZ7V4SqM8gvDWYx/Wf6OMAYkPCBZeB4jHbEdODYXr3PWD4EtonL
	kP+90py43l6RjN9QzxeyGJN8Z1Zc/YTBKNRu++m6op8SvWJD+TvipT8uqGm1vntxIr/4HEexcZ7
	43L/+9uXIYhxvM/KxiNW3wMn1hW7jGYjxwQDTg+jZbSNPvrf6aQZjCAv+wfphY2jyaIek959gCJ
	Dm/qllIvIACz4CXg8dlXL4Lt+NCEpfe4CQeIfY0J+VjoDsa4ima5qybbMyv5nEgmkjDfDvHCxk3
	2db5cyKVlJB89pUa/l1EA2mn+orDsJD/GcM7CIO8OuOu2G4m5+Kc0wWWcBD16nbfDwlaEAnM8vw
	2pqF8TqKif/qIHuEIaer2NpdZ1ltQ3WhIepYLDwMEMzTo7+riimddDKuOf2EaZpBSx4KHGbkoXa
	FOnqmr5a4yrPmCWHfJVWKi2v7GZL4E/H/nMPbPXjzfNQ9dpPRdJNFaKoyCuUMvTWmWvBZw/EP/U
	UPZfodUJl9EK0Fyh4Vk6wMLLt174kfYN0rea3G0lLIypMuCt+b11MeazwwDouupsx/XSfeqInDq
	unNiWpH1WKdmRDH4Rzphe6LLZfB2DIvOTFhJFLGkM9IGEexc8s5f3JwdEN1a4uZgDZTCz23ikXG
	Tr1o=
X-Received: by 2002:a05:6000:144e:b0:4ef:f042:381b with SMTP id ffacd0b85a97d-4f00e1d8527mr23861017f8f.51.1798385055005;
        Sun, 27 Dec 2026 07:24:15 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Mykola Kvach <mykola_kvach@epam.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: vgic: write virtual affinity with vgic lock taken
Date: Sun, 27 Dec 2026 16:23:44 +0100
Message-ID: <20261227152344.68990-1-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798385055-016C6A5B-503C87E7/0/0
X-purgate-type: clean
X-purgate-size: 6653
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If an interrupt is still in an LR while vgic_migrate_irq() is being
executed, vgic_migrate_irq() will set GIC_IRQ_GUEST_MIGRATING and
release old->arch.vgic.lock before the caller updates
rank->vcpu[offset].

If gic_update_one_lr() ran in between, it would observe the old
target vCPU, program the physical affinity accordingly and clear
GIC_IRQ_GUEST_MIGRATING before the new target is published, which
would lead to a stale state of the physical affinity.

Move the rank->vcpu[offset] update inside vgic_migrate_irq() before
releasing the vgic lock to avoid this race. Change its signature
to take the domain, the old and new vCPU IDs and a pointer to
rank->vcpu[offset] instead of the vCPUs, and drop the bool return value
as the callers no longer need it.

This is not a security issue. The race needs a guest with a physical
IRQ assigned, and its only effect is that the interrupt stays on the
pCPU where the guest's own old vCPU was running, and only until the
scheduler next migrates the new vCPU to another pCPU. Even if it were,
Arm non-PCI device passthrough is not security supported.

Fixes: 378384399ed6 ("arm: read/write rank->vcpu atomically")
Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/include/asm/vgic.h |  4 +++-
 xen/arch/arm/vgic-v2.c          |  8 ++------
 xen/arch/arm/vgic-v3.c          |  6 ++----
 xen/arch/arm/vgic.c             | 20 ++++++++++++++------
 4 files changed, 21 insertions(+), 17 deletions(-)

diff --git a/xen/arch/arm/include/asm/vgic.h b/xen/arch/arm/include/asm/vgic.h
index 85e10ae..4eca237 100644
--- a/xen/arch/arm/include/asm/vgic.h
+++ b/xen/arch/arm/include/asm/vgic.h
@@ -340,7 +340,9 @@ int vgic_v3_init(struct domain *d, unsigned int *mmio_count);
 extern bool vgic_to_sgi(struct vcpu *v, register_t sgir,
                         enum gic_sgi_mode irqmode, int virq,
                         const struct sgi_target *target);
-extern bool vgic_migrate_irq(struct vcpu *old, struct vcpu *new, unsigned int irq);
+extern void vgic_migrate_irq(struct domain *d, unsigned int old_target,
+                             unsigned int new_target, unsigned int irq,
+                             uint8_t *virt_affinity);
 extern void vgic_check_inflight_irqs_pending(struct vcpu *v,
                                              unsigned int rank, uint32_t r);
 
diff --git a/xen/arch/arm/vgic-v2.c b/xen/arch/arm/vgic-v2.c
index 6b5d290..845a3fd 100644
--- a/xen/arch/arm/vgic-v2.c
+++ b/xen/arch/arm/vgic-v2.c
@@ -152,12 +152,8 @@ static void vgic_store_itargetsr(struct domain *d, struct vgic_irq_rank *rank,
 
         /* Only migrate the vIRQ if the target vCPU has changed */
         if ( new_target != old_target )
-        {
-            if ( vgic_migrate_irq(d->vcpu[old_target],
-                             d->vcpu[new_target],
-                             virq) )
-                write_atomic(&rank->vcpu[offset], new_target);
-        }
+            vgic_migrate_irq(d, old_target, new_target, virq,
+                             &rank->vcpu[offset]);
     }
 }
 
diff --git a/xen/arch/arm/vgic-v3.c b/xen/arch/arm/vgic-v3.c
index 96b81c3..8cebdf0 100644
--- a/xen/arch/arm/vgic-v3.c
+++ b/xen/arch/arm/vgic-v3.c
@@ -142,10 +142,8 @@ static void vgic_store_irouter(struct domain *d, struct vgic_irq_rank *rank,
 
     /* Only migrate the IRQ if the target vCPU has changed */
     if ( new_vcpu != old_vcpu )
-    {
-        if ( vgic_migrate_irq(old_vcpu, new_vcpu, virq) )
-            write_atomic(&rank->vcpu[offset], new_vcpu->vcpu_id);
-    }
+        vgic_migrate_irq(d, old_vcpu->vcpu_id, new_vcpu->vcpu_id, virq,
+                         &rank->vcpu[offset]);
 }
 
 static int __vgic_v3_rdistr_rd_mmio_read(struct vcpu *v, mmio_info_t *info,
diff --git a/xen/arch/arm/vgic.c b/xen/arch/arm/vgic.c
index d3ea82a..5eeddd7 100644
--- a/xen/arch/arm/vgic.c
+++ b/xen/arch/arm/vgic.c
@@ -463,10 +463,14 @@ static int vgic_get_virq_priority(struct vcpu *v, unsigned int virq)
     return ACCESS_ONCE(rank->priority[virq & INTERRUPT_RANK_MASK]);
 }
 
-bool vgic_migrate_irq(struct vcpu *old, struct vcpu *new, unsigned int irq)
+void vgic_migrate_irq(struct domain *d, unsigned int old_target,
+                      unsigned int new_target, unsigned int irq,
+                      uint8_t *virt_affinity)
 {
     unsigned long flags;
     struct pending_irq *p;
+    struct vcpu *new = d->vcpu[new_target];
+    struct vcpu *old = d->vcpu[old_target];
 
     /* This will never be called for an LPI, as we don't migrate them. */
     ASSERT(!is_lpi(irq));
@@ -478,8 +482,9 @@ bool vgic_migrate_irq(struct vcpu *old, struct vcpu *new, unsigned int irq)
     /* nothing to do for virtual interrupts */
     if ( p->desc == NULL )
     {
+        write_atomic(virt_affinity, new_target);
         spin_unlock_irqrestore(&old->arch.vgic.lock, flags);
-        return true;
+        return;
     }
 
     /* migration already in progress, no need to do anything */
@@ -487,7 +492,7 @@ bool vgic_migrate_irq(struct vcpu *old, struct vcpu *new, unsigned int irq)
     {
         gprintk(XENLOG_WARNING, "irq %u migration failed: requested while in progress\n", irq);
         spin_unlock_irqrestore(&old->arch.vgic.lock, flags);
-        return false;
+        return;
     }
 
     perfc_incr(vgic_irq_migrates);
@@ -495,25 +500,28 @@ bool vgic_migrate_irq(struct vcpu *old, struct vcpu *new, unsigned int irq)
     if ( list_empty(&p->inflight) )
     {
         irq_set_affinity(p->desc, cpumask_of(new->processor));
+        write_atomic(virt_affinity, new_target);
         spin_unlock_irqrestore(&old->arch.vgic.lock, flags);
-        return true;
+        return;
     }
     /* If the IRQ is still lr_pending, re-inject it to the new vcpu */
     if ( !list_empty(&p->lr_queue) )
     {
         vgic_remove_irq_from_queues(old, p);
         irq_set_affinity(p->desc, cpumask_of(new->processor));
+        write_atomic(virt_affinity, new_target);
         spin_unlock_irqrestore(&old->arch.vgic.lock, flags);
         vgic_inject_irq(new->domain, new, irq, true);
-        return true;
+        return;
     }
     /* if the IRQ is in a GICH_LR register, set GIC_IRQ_GUEST_MIGRATING
      * and wait for the EOI */
     if ( !list_empty(&p->inflight) )
         set_bit(GIC_IRQ_GUEST_MIGRATING, &p->status);
 
+    write_atomic(virt_affinity, new_target);
+
     spin_unlock_irqrestore(&old->arch.vgic.lock, flags);
-    return true;
 }
 
 void arch_move_irqs(struct vcpu *v)
-- 
2.56.1


