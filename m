Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0562606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPNz74hg
Received: from list by lists.xenproject.org with outflank-mailman.1548231.1722394 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRp-0001kw-2j; Thu, 24 Dec 2026 16:13:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548231.1722394; Thu, 24 Dec 2026 16:13:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRo-0001kp-Uv; Thu, 24 Dec 2026 16:13:44 +0000
Received: by outflank-mailman (input) for mailman id 1548231;
 Thu, 24 Dec 2026 16:13:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRn-0001I0-TW
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRn-00Fwv8-AZ
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:43 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d4461-e002-0a2a0a5209dd-0a2a4507d48c-38
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:43 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b7-b4ea-0a2a45070019-d155da30b985-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:43 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so403942666b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:43 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:41 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128823; x=1798733623; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5pZx9unOrOZZ+MYKUCO46WOWV9O3CnBmGhWi0QX2C4g=;
        b=GPNz74hgVolW6Q9Mj4u9JPagnLMoeMS4ktiFDx/F4k8KOI0JK8cxFt6jAxN3KG9zfF
         KhdlbrIbt64RxtybewgGT/zKsJyVSg7yk9r7KCMU/DbpK6tYpdjT6XdVhd/WNBgFV8G4
         OBIr+glGxN+5m1hzEctf50dyMvJuVx4PyJejcEI/DE0wVvwy/1EH9K2LGOkr9RAxU5Ij
         yhU8PDxDcLLyXu1TOJAsUppNfhco1MiesL3y4MYXjF2F0LZXbqfTdN+KGGXiLHGJctn3
         B9TR7GyaMsOVL+pOWWtTYcEqcPep306h6FuVK9FJZpfkYNvbeGlgHaWuc4UHnR1QJLCP
         SSAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128823; x=1798733623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5pZx9unOrOZZ+MYKUCO46WOWV9O3CnBmGhWi0QX2C4g=;
        b=hwCfa+PhwrwhM39uM+hsR0CD26izTq5GrkAIivLadT23Syd9ea8/vPbN/AGSudJKCw
         OGKqiXmIR8ZYRzkBO5epW6Bg2no+zdO47b9QsNphGouZSLXUzxBAmHB23tklOS1gqSWw
         DqcBDHptDiAfTF+jC9Vou4Sb7YOAIviU0TVw5bI/WgtlDFl6l6P0l/gkuC9dV9E9j3vz
         w+AXTqqxoGNLDokXNtQMPtWS7V0aNEtH/1JFBNst4kPgwPXDFw13ZpW4fZJAqPR2KCrq
         hbW8xoSJ2KTL96Uv1uczp+iAgAY+b8ZTmy672wnHWLi8Dn6uFAj01Wov4+R+9mIev/2+
         jKUw==
X-Gm-Message-State: AB4q+uEWdMCnjn8/P8e1sT+HBsRnqIGqJ1ArVsBuXL5L9yg1M6TuwyLs
	D/GoqnVIkQ+VnEPZWJwHqMcqeebOxQ837a8j9wwHTOjWTJ2hLmAPJzoJCYtVAw==
X-Gm-Gg: AZFdTZe4/1GdqjR46eP9EDQS0nqR7HnWjzZp1daUzVg9GZdbaEWipPWbQxXGAUKYYfS
	yj2uuS91tbJYHs8y4aViz8qNQVgWB+B9FMrbXUAGo/pLdfNOR1jJw/20RBu5coMkgOqmREhCbjk
	gGwNJNb63wmLQ7Mvh2yPKHqsy8C+/8icbPeWZVKHndFHJSn3wghlDy9g9mllo+//w8vOAG6AwMK
	LFAZnXzkPR8s2wpV/F5hbTEfgmq3DaizbXUlToxqmMmzptroPQ9a8WgPcvtu1QMV5lSTaSBPCXh
	CqJB7bP3m2mJxuwaGWeu5kA9Lk4omFjWoo0CkonRWra5bYfPB+d4jFNF33UYbPXwY3xpn1ZCqoY
	HHT0dguRY8CfcBjU0/lMmE5w0iZwKlJfnANNfUoPZa1ZTjggnAP/7DxlrFHoBNGjBTsltOXYoI1
	n4Q49JfnB1Zz/QfcWeXBDxyMmhAwTFvO7/xvqsTwifk+p5N3aoS9uEj8+AdQdF7VgAoSW3LzCxo
	2ZWO9tUHjOGRN5+PS+zV05CijxvMerncRqSO+e/Z/lSnlRE4dwsmuS7ajbkvJBO6nvx9lLPLNQo
	bQkuXawiUpPa6sNzmUFpXZbAVc7sSLCEznmPmpB6340jpg+30F9vL4+nJ1b1I/4zZqL2xJYmwjX
	+5i6AU2a10+DqSQ==
X-Received: by 2002:a17:907:b40c:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c59ea801c67mr676678366b.17.1798128822503;
        Thu, 24 Dec 2026 08:13:42 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 03/39] xen/riscv: distinguish h/w and virtual vINTC sources
Date: Thu, 24 Dec 2026 17:12:37 +0100
Message-ID: <7cb527e958f95108e9b46e84027bc104126cfb6d.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798128823-348C9AE4-721156E4/0/0
X-purgate-type: clean
X-purgate-size: 9002
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A vIRQ of a domain's vINTC is either a h/w source, to which a physical
IRQ is routed by route_irq_to_guest(), or a virtual source, whose line
is driven by a device emulator in Xen and whose state lives in the vINTC
only. used_irqs only tells that a vIRQ is taken, not which of the two it
is, whereas they have to be told apart:

  - map_irq_to_domain() accepts -EEXIST from vintc_reserve_virq() and
    goes on calling route_irq_to_guest(). That is expected for an IRQ
    shared between h/w sources, but would be wrong for a vIRQ reserved for
    a virtual source, as the h/w IRQ would then get routed to it.

  - domain_vintc_deinit() calls release_guest_irq() for every vIRQ in
    used_irqs, which would include virtual sources, while they have no
    physical IRQ routed to them.

No virtual source is reserved yet, so neither can happen currently;
both will once a device emulator in Xen reserves a vIRQ.

Track the h/w sources in a new hw_irqs bitmap, the subset of used_irqs a
physical IRQ is routed to. intc_route_irq_to_guest() sets the bit, which
requires passing it the domain and the vIRQ, as hw_irqs is per-domain
and indexed by vIRQ. On -EEXIST, map_irq_to_domain() now goes on only if
the vIRQ is already a h/w source and fails if it is a virtual one, and
domain_vintc_deinit() releases h/w sources only.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
More context on why the two kinds of sources have to be told apart is
given by the patches relying on hw_irqs:
 - "xen/riscv: implement virtual APLIC MMIO emulation", the next one,
   which accesses the registers of a source in the h/w APLIC only for a
   h/w source;
 - "xen/riscv: introduce vaplic_reconfigure_target()", which retargets
   the h/w sources only;
 - the patches introducing virtual sources to vAPLIC:
   "xen/riscv: emulate vAPLIC sourcecfg[], setie[] and domaincfg.IE",
   "xen/riscv: emulate target[] of virtual vAPLIC sources",
   "xen/riscv: emulate the pending bits and MSIs of virtual vAPLIC
   sources" and "xen/riscv: drive the line of a virtual vAPLIC source".
---
Changes in v5:
 - Reword the commit message: state the two problems hw_irqs addresses
   and that neither can happen before a device emulator in Xen reserves
   a vIRQ.
 - Reword the comment above the call of vintc_reserve_virq() in
   map_irq_to_domain(), so that it doesn't read as if -EEXIST meant that
   the vIRQ is a h/w source: it is harmless only for a vIRQ which is a
   h/w source already.
---
Changes in v4:
 - New patch.
---
---
 xen/arch/riscv/device.c           | 19 +++++++++++++------
 xen/arch/riscv/include/asm/intc.h |  5 ++++-
 xen/arch/riscv/intc.c             | 26 +++++++++++++++++++-------
 xen/arch/riscv/irq.c              |  2 +-
 4 files changed, 37 insertions(+), 15 deletions(-)

diff --git a/xen/arch/riscv/device.c b/xen/arch/riscv/device.c
index fc41c075c772..902ca11e4cad 100644
--- a/xen/arch/riscv/device.c
+++ b/xen/arch/riscv/device.c
@@ -24,15 +24,22 @@ int __overlay_init map_irq_to_domain(struct domain *d, unsigned int irq,
     if ( need_mapping )
     {
         /*
-         * -EEXIST merely means that the IRQ has already been reserved, which
-         * legitimately happens when the IRQ is shared between devices. Any
-         * other failure has to be fatal: the IRQ would otherwise be routed to
-         * the domain without domain_vintc_deinit() ever releasing it again.
+         * An IRQ shared between devices is mapped once per device: for the
+         * first of them, vintc_reserve_virq() reserved the vIRQ and
+         * route_irq_to_guest() connected it to the IRQ, so for the next ones
+         * -EEXIST on a h/w source is expected and harmless. A vIRQ reserved
+         * for a virtual source, whose line an emulator in Xen drives, mustn't
+         * be taken over by a h/w IRQ, though. Any other failure has to be
+         * fatal too: the IRQ would otherwise be routed to the domain without
+         * domain_vintc_deinit() ever releasing it again.
          */
         res = vintc_reserve_virq(d, irq);
-        if ( res && (res != -EEXIST) )
+        if ( res == -EEXIST && test_bit(irq, d->arch.vintc->hw_irqs) )
+            res = 0;
+        if ( res )
         {
-            printk(XENLOG_ERR "Unable to reserve vIRQ %u for %pd\n", irq, d);
+            printk(XENLOG_ERR "Unable to reserve vIRQ %u for %pd: %d\n",
+                   irq, d, res);
             return res;
         }
 
diff --git a/xen/arch/riscv/include/asm/intc.h b/xen/arch/riscv/include/asm/intc.h
index 909317335769..7a31c6a298a0 100644
--- a/xen/arch/riscv/include/asm/intc.h
+++ b/xen/arch/riscv/include/asm/intc.h
@@ -69,6 +69,8 @@ struct vintc_ops {
 struct vintc {
     unsigned int nr_virqs;
     unsigned long *used_irqs;
+    /* Sources of used_irqs a h/w IRQ is routed to; the rest are virtual. */
+    unsigned long *hw_irqs;
     /* Callbacks invoked during domain construction only. */
     const struct vintc_init_ops *init_ops;
     /* Runtime callbacks used for the lifetime of the guest. */
@@ -82,7 +84,8 @@ void register_intc_ops(const struct intc_hw_init_ops *init_ops);
 void intc_init(void);
 
 void intc_route_irq_to_xen(struct irq_desc *desc, unsigned int priority);
-int intc_route_irq_to_guest(struct irq_desc *desc, unsigned int priority);
+int intc_route_irq_to_guest(const struct domain *d, unsigned int virq,
+                            struct irq_desc *desc, unsigned int priority);
 
 void intc_handle_external_irqs(struct cpu_user_regs *regs);
 
diff --git a/xen/arch/riscv/intc.c b/xen/arch/riscv/intc.c
index 810d126e263d..ac9c798ec36b 100644
--- a/xen/arch/riscv/intc.c
+++ b/xen/arch/riscv/intc.c
@@ -82,19 +82,25 @@ void intc_route_irq_to_xen(struct irq_desc *desc, unsigned int priority)
     intc_set_irq_priority(desc, priority);
 }
 
-int intc_route_irq_to_guest(struct irq_desc *desc,
-                            unsigned int priority)
+int intc_route_irq_to_guest(const struct domain *d, unsigned int virq,
+                            struct irq_desc *desc, unsigned int priority)
 {
     ASSERT(spin_is_locked(&desc->lock));
 
     ASSERT(intc_hw_ops->guest_irq_type);
 
+    /* The caller has reserved @virq, see vintc_reserve_virq(). */
+    ASSERT(virq < d->arch.vintc->nr_virqs);
+
     desc->handler = intc_hw_ops->guest_irq_type;
     desc->status |= IRQ_GUEST;
 
     intc_set_irq_type(desc, desc->arch.type);
     intc_set_irq_priority(desc, priority);
 
+    /* Connect @virq to the h/w IRQ: it isn't a virtual source. */
+    set_bit(virq, d->arch.vintc->hw_irqs);
+
     return 0;
 }
 
@@ -126,7 +132,10 @@ int domain_vintc_init(struct domain *d)
         d->arch.vintc->used_irqs =
             xvzalloc_array(unsigned long,
                            BITS_TO_LONGS(d->arch.vintc->nr_virqs));
-        if ( !d->arch.vintc->used_irqs )
+        d->arch.vintc->hw_irqs =
+            xvzalloc_array(unsigned long,
+                           BITS_TO_LONGS(d->arch.vintc->nr_virqs));
+        if ( !d->arch.vintc->used_irqs || !d->arch.vintc->hw_irqs )
             ret = -ENOMEM;
     }
 
@@ -140,17 +149,19 @@ void domain_vintc_deinit(struct domain *d)
     if ( !d->arch.vintc )
         return;
 
-    if ( d->arch.vintc->used_irqs )
+    if ( d->arch.vintc->hw_irqs )
     {
         unsigned int virq;
 
+        /* A virtual source has no h/w IRQ routed to the domain to release. */
         for ( virq = 0; virq < d->arch.vintc->nr_virqs; virq++ )
-            if ( test_bit(virq, d->arch.vintc->used_irqs) )
+            if ( test_bit(virq, d->arch.vintc->hw_irqs) )
                 release_guest_irq(d, virq);
-
-        XVFREE(d->arch.vintc->used_irqs);
     }
 
+    XVFREE(d->arch.vintc->used_irqs);
+    XVFREE(d->arch.vintc->hw_irqs);
+
     switch ( variant )
     {
     case INTC_APLIC:
@@ -169,6 +180,7 @@ void domain_vintc_deinit(struct domain *d)
  * Returns 0 on success, -EEXIST if @virq has already been reserved, which
  * legitimately happens when an IRQ is shared between devices, and -ERANGE if
  * @virq is outside the range of the interrupt sources the vINTC provides.
+ * A virtual source can't be shared, so for one -EEXIST is a failure.
  */
 int __overlay_init vintc_reserve_virq(const struct domain *d,
                                       unsigned int virq)
diff --git a/xen/arch/riscv/irq.c b/xen/arch/riscv/irq.c
index 6f0f0e3643e1..5a7cccdf0beb 100644
--- a/xen/arch/riscv/irq.c
+++ b/xen/arch/riscv/irq.c
@@ -465,7 +465,7 @@ int route_irq_to_guest(struct domain *d, unsigned int virq,
     if ( retval )
         goto out;
 
-    retval = intc_route_irq_to_guest(desc, IRQ_NO_PRIORITY);
+    retval = intc_route_irq_to_guest(d, virq, desc, IRQ_NO_PRIORITY);
     if ( retval )
     {
         struct irqaction *action = irq_detach_action(desc, info);
-- 
2.56.1


