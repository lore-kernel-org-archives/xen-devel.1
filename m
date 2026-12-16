Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12638606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceJ0K566
Received: from list by lists.xenproject.org with outflank-mailman.1535532.1716278 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdymq-0000KU-L8; Wed, 16 Dec 2026 23:51:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535532.1716278; Wed, 16 Dec 2026 23:51:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdymq-0000KK-I4; Wed, 16 Dec 2026 23:51:56 +0000
Received: by outflank-mailman (input) for mailman id 1535532;
 Wed, 16 Dec 2026 23:51:55 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xdymo-00009y-Sv
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 23:51:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdymo-006ZG8-9t
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 00:51:54 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b23241a-8faa-0a2a0a5109dd-0a2a4508dd1c-0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:51:54 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b23241a-f659-0a2a45080019-d155802bedfe-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:51:54 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so1854755e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 15:51:54 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net (cm-93-156-217-168.telecable.es.
 [93.156.217.168]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcacd4sm138484785e9.9.2026.12.16.15.51.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:51:53 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797465114; x=1798069914; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tJ2oyIT2wlgiQaqHxjYZPwrgCz58c4w6mHk4+MQ2Oow=;
        b=ceJ0K56639EEHrFmTydLZsXLlq+NLfG7fJHQ2GWjGK1T1PMGPDekDuvAHqy6cIXHcw
         c10ZLtA5j9nPyvT7YW/+M1vfMoM4QIL1unAZ5aPNj/CSm+mu7WBFA389TekLHrGON/19
         r9+KMjOxO4qHxcPi275ZrCYzMAh3KD/UkCXmN191O1ZfnlrOQhL1l+sRiBKw0r9uoEbZ
         8ss8ljkwH6+v+1ktms8GeX4r9ov35CrpP6lPrGNG6woONGqsUWQG1xUs06JF7i6lmWOk
         wjbekR2veG25Ci9+tX1/SEAJiMod3p0wV0nQC41bOOINb7QBoXj2l70OdfviISvRVTxu
         5yxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465114; x=1798069914;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJ2oyIT2wlgiQaqHxjYZPwrgCz58c4w6mHk4+MQ2Oow=;
        b=JAWvFjWV/RolPv7wCiX2LB2zrJ1ukVoNeCkWjLimc9EgEUcP1I6Z5MqbWUISz98N3j
         rzMOU4mYMpxyOewHsOxjvFKolF3qRElxyKOtMrjWES9L5Wjf6xc09efqGXvaEzuHu4S5
         HIJRnTxKBUtvk0oVMzs5YyYXnAU0HEggpb7i4SMmoYdveyTzb4vo4dN797CS2sAzScnG
         VkXDxbc2+Yxywy7aJZ0gQnyPbss/WefolpvTBic4WihaduMBayaXnV2rEdhsvNAhG87B
         +BJME4w7GIrOUhX/qSADtezv/A3N9umL3ORBSBsVKGWMPiX6sIBXLcGA38PLeYe685sB
         79ww==
X-Gm-Message-State: AB4q+uGyFtRvNsadiIgaxX8xdABRXSngOSQTJKv3TjfDiYXt31JPjAeD
	HEy8LKsjhs6FpHaNTzof+Dr1TbzZUYj9oBZc8IQ8PNKZ8igTMZdY2FdTSLTRJLhr
X-Gm-Gg: AZFdTZeyrlDjFsrdeUdZwmHUn1P7MXULkPI58LoDe0OyBfzvl8/jGHcQmkOz6iy/CyC
	LCJQh+ECMXCFIdM2+qaFFGax7cpQIReMtH/3QqFFYatMVODoK0Q7/GgKUv1vBhSM4IcWNPL34ZS
	8WFsKDGvHbaKFFbM6fVl8ADBhBcjBPkTuI2WOTlCo67wPLzXd1OUTbiv+um3/qenMoqxb5+Gd3k
	CRmYD3apZNVgcwYLTEJoRq+6HP5/IrzqfeWvo65dIA+sBlZ6yBfr0cRxW7biVjun+cLuDwQrJ1S
	j2pcAsVtEBtAloJZ3p4srek6VcWuS3v28heZT9PQzKvr+p1lVhP1P4KfAjhzQxJiETgRVtEK6/C
	SY8frq44WWCe21YOmIAqlzrrUG4GGrxWwD9xvw9TwZqzbWazHC1qcfBeONa9bguomBnThOsdwCN
	TOo0wVOem38nIKvIkRIpg63d0FW0Bvpo4b8UUJYBTCvAZe2O1BsXxNzV5F2N1abMwQeWE+EPR1i
	WhyFVgTxiRN9Dwm9DJpBpTOpFb4qlTTXj1CaEkC33eFYJPfkcCXPeDYJdVI1thwnWpM4y0eEgYY
	VlPWFC2VXC+DOthDfnaCdjoEU/0LlVUBO1DUonP9SgT+aprwiPTL2dERP/FYCvgVkaGO4voQ8W8
	DIbDi4Dcy91tzxGENNT+zVFqRBr0CEzA=
X-Received: by 2002:a05:600c:4f0e:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bd9e0df5a9mr1176485e9.31.1797465113673;
        Wed, 16 Dec 2026 15:51:53 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 2/2] xen/arm: vtimer: avoid updating the phys_timer line on every trap
Date: Thu, 17 Dec 2026 00:50:54 +0100
Message-ID: <20261216235054.99881-3-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216235054.99881-1-gabi.qs.mail@gmail.com>
References: <20261216235054.99881-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797465114-CD74B87B-17293A02/0/0
X-purgate-type: clean
X-purgate-size: 5528
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vtimer_update_irqs() is called on every trap to update the line level
of the phys_timer IRQ. This forces the IRQ lookup, its irq_lock and the
injection check on every trap, even if the trap is unrelated to the
phys_timer, adding overhead.

The phys_timer is emulated, so its state only changes when the guest
writes a CNTP_* register, which always traps, or when
phys_timer_expired() fires, which already calls vgic_inject_irq().

Add phys_timer_update_irq() and call it from the CNTP_* write handlers.
Remove vtimer_update_irqs(), which is now empty. The old vGIC never
updated this line, so phys_timer_update_irq() is DCE'd without
CONFIG_NEW_VGIC.

Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/include/asm/vtimer.h |  1 -
 xen/arch/arm/traps.c              |  1 -
 xen/arch/arm/vtimer.c             | 63 ++++++++++++++-----------------
 3 files changed, 28 insertions(+), 37 deletions(-)

diff --git a/xen/arch/arm/include/asm/vtimer.h b/xen/arch/arm/include/asm/vtimer.h
index 6bbfcf4e69..7051c193a0 100644
--- a/xen/arch/arm/include/asm/vtimer.h
+++ b/xen/arch/arm/include/asm/vtimer.h
@@ -26,7 +26,6 @@ extern bool vtimer_emulate(struct cpu_user_regs *regs, union hsr hsr);
 extern void virt_timer_save(struct vcpu *v);
 extern void virt_timer_restore(struct vcpu *v);
 extern void vcpu_timer_destroy(struct vcpu *v);
-void vtimer_update_irqs(struct vcpu *v);
 
 #endif
 
diff --git a/xen/arch/arm/traps.c b/xen/arch/arm/traps.c
index 2c34c6f9db..6842720712 100644
--- a/xen/arch/arm/traps.c
+++ b/xen/arch/arm/traps.c
@@ -2026,7 +2026,6 @@ void asmlinkage enter_hypervisor_from_guest(void)
      * TODO: Investigate whether this is necessary to do on every
      * trap and how it can be optimised.
      */
-    vtimer_update_irqs(v);
     vcpu_update_evtchn_irq(v);
 #endif
 
diff --git a/xen/arch/arm/vtimer.c b/xen/arch/arm/vtimer.c
index e8ebe86a4f..aef5c5b5a9 100644
--- a/xen/arch/arm/vtimer.c
+++ b/xen/arch/arm/vtimer.c
@@ -167,6 +167,28 @@ void virt_timer_restore(struct vcpu *v)
     WRITE_SYSREG(v->arch.virt_timer.ctl, CNTV_CTL_EL0);
 }
 
+/**
+ * phys_timer_update_irq() - Refresh the physical timer virtual line level
+ * @v: The vCPU owning the physical timer.
+ *
+ * The level only exists in the emulated timer. If the guest writes a CNTP_*
+ * register, the virtual line has to be updated, and the IRQ queued if it
+ * goes high.
+ */
+static void phys_timer_update_irq(struct vcpu *v)
+{
+    register_t ptimer_ctl = v->arch.phys_timer.ctl;
+
+    if ( !IS_ENABLED(CONFIG_NEW_VGIC) )
+        return;
+
+    /* Filter for the three bits that determine the status of the timer */
+    ptimer_ctl &= (CNTx_CTL_ENABLE | CNTx_CTL_PENDING | CNTx_CTL_MASK);
+
+    vgic_inject_irq(v->domain, v, v->arch.phys_timer.irq,
+                    ptimer_ctl == (CNTx_CTL_ENABLE | CNTx_CTL_PENDING));
+}
+
 static bool vtimer_cntp_ctl(struct cpu_user_regs *regs, register_t *r,
                             bool read)
 {
@@ -199,6 +221,8 @@ static bool vtimer_cntp_ctl(struct cpu_user_regs *regs, register_t *r,
         }
         else
             stop_timer(&v->arch.phys_timer.timer);
+
+        phys_timer_update_irq(v);
     }
     return true;
 }
@@ -233,6 +257,8 @@ static bool vtimer_cntp_tval(struct cpu_user_regs *regs, register_t *r,
                       ? ticks_to_ns(v->arch.phys_timer.cval - boot_count) : 0;
             set_timer(&v->arch.phys_timer.timer, expires);
         }
+
+        phys_timer_update_irq(v);
     }
     return true;
 }
@@ -264,6 +290,8 @@ static bool vtimer_cntp_cval(struct cpu_user_regs *regs, uint64_t *r,
                       ? ticks_to_ns(v->arch.phys_timer.cval - boot_count) : 0;
             set_timer(&v->arch.phys_timer.timer, expires);
         }
+
+        phys_timer_update_irq(v);
     }
     return true;
 }
@@ -352,41 +380,6 @@ bool vtimer_emulate(struct cpu_user_regs *regs, union hsr hsr)
     }
 }
 
-static void vtimer_update_irq(struct vcpu *v, struct vtimer *vtimer,
-                              register_t vtimer_ctl)
-{
-    bool level;
-
-    /* Filter for the three bits that determine the status of the timer */
-    vtimer_ctl &= (CNTx_CTL_ENABLE | CNTx_CTL_PENDING | CNTx_CTL_MASK);
-
-    /* The level is high if the timer is pending and enabled, but not masked. */
-    level = (vtimer_ctl == (CNTx_CTL_ENABLE | CNTx_CTL_PENDING));
-
-    /*
-     * This is mostly here to *lower* the virtual interrupt line if the timer
-     * is no longer pending.
-     * We would have injected an IRQ already via SOFTIRQ when the timer expired.
-     * Doing it here again is basically a NOP if the line was already high.
-     */
-    vgic_inject_irq(v->domain, v, vtimer->irq, level);
-}
-
-/**
- * vtimer_update_irqs() - update the virtual timers' IRQ lines after a guest run
- * @vcpu: The VCPU to sync the timer state
- *
- * After returning from a guest, update the state of the timers' virtual
- * interrupt lines, to model the level triggered interrupts correctly.
- * If the guest has handled a timer interrupt, the virtual interrupt line
- * needs to be lowered explicitly. vgic_inject_irq() takes care of that.
- */
-void vtimer_update_irqs(struct vcpu *v)
-{
-    /* For the physical timer we rely on our emulated state. */
-    vtimer_update_irq(v, &v->arch.phys_timer, v->arch.phys_timer.ctl);
-}
-
 /*
  * Local variables:
  * mode: C
-- 
2.56.1


