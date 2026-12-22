Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085A9606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8z2CkMP
Received: from list by lists.xenproject.org with outflank-mailman.1544759.1719944 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfqhv-0003OM-EA; Tue, 22 Dec 2026 03:38:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544759.1719944; Tue, 22 Dec 2026 03:38:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfqhv-0003OF-BD; Tue, 22 Dec 2026 03:38:35 +0000
Received: by outflank-mailman (input) for mailman id 1544759;
 Tue, 22 Dec 2026 03:38:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xfqht-0003O9-NC
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 03:38:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfqhs-0054E2-7v
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 04:38:32 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29f0a8-e002-0a2a0a5209dd-0a2a4508eada-12
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:38:32 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b29f0b7-f659-0a2a45080019-ac6904fe88aa-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:38:31 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7B0D061871;
 Tue, 22 Dec 2026 03:38:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC51F1F000D9;
 Tue, 22 Dec 2026 03:38:28 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910710;
	bh=m7jXtNEbFVkSV4EENHkW5uGY6EkAZKwFD/oCdZWAZRM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=B8z2CkMPQaqdy5/LehDPIA7keviegkwpKCd1fAtFHpERhGdpL06UBscSZnRzES2Ge
	 3yQ/cE928oRYeep2p77caFjn2TdWqYYvfV3q2YdP1h/HU6jbawl4KgsbchBbP6fIrq
	 3d1wsH1ImXra0to2G9eCj0Zx90NhPG3wH1kZsMmXN6zTUcuISExhsrnjoId/ef2oPZ
	 EugxMXbJPtyLOLSgubf6u8Oxb7f35z0yT7y/wO03bGML+8zHQrH7XtahBVb4fbFFeC
	 TOxg05xTnWJW1xdrtCoQr669MsD+6HcQCcLctbya/ZmbdZYRM1BIXeKU8TjrrMkkf3
	 RTbSpEcLADlwQ==
Date: Mon, 21 Dec 2026 19:38:26 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 2/4] xen/rcu: simplify RCU implementation
In-Reply-To: <2c0f4a036d1afed151074d81b44d372135775543.1797859711.git.roger.pau@amd.com>
Message-ID: <f28bfb36-32c4-a959-60d8-2777300e68ad@kernel.org>
References: <cover.1797859711.git.roger.pau@amd.com> <2c0f4a036d1afed151074d81b44d372135775543.1797859711.git.roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797910712-CCB7187B-603F66CE/0/0
X-purgate-type: clean
X-purgate-size: 9936
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Roger Pau Monne wrote:
> The current implementation has two shortcomings for certain Xen usages:
> 
>  * When using the null scheduler it's possible for a CPU to never enter Xen
>    context.  A CPU not entering Xen context can block other CPUs from
>    executing RCU callbacks, as there will be no quiescent state observed if
>    the CPU doesn't enter Xen context.
> 
>  * If a certain amount of callbacks are pending, RCU will try to force a
>    quiescent state, by sending an IPI to remote CPUs.  This causes unwanted
>    interference.
> 
> Keep track of the RCU epoch when a callback was added, and only execute it
> once all CPUs are either outside of RCU critical regions, or any CPUs
> inside of RCU critical regions have entered such past the epoch when the
> callback was queued.  Knowing whether a CPU is inside a RCU critical region
> is done based on the CPU rcu_lock_cnt value.


In a few places the code doesn't call rcu_read_lock() as it should
(e.g. do_IRQ_guest()). To make it safe, we could hold rcu_read_lock()
while running in Xen, dropping it when entering the guest or idle and
at softirq points, see below.

Separately, we also need to add the corresponding smp_rmb() to match
with the smp_wmb() that I mentioned on a comment to the previous patch.

diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index 589dd480028d..42d0fe1ba80d 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -50,8 +50,10 @@ static void do_idle(void)
     local_irq_disable();
     if ( cpu_is_haltable(cpu) )
     {
+        __rcu_read_unlock();
         dsb(sy);
         wfi();
+        __rcu_read_lock();
     }
     local_irq_enable();
 
diff --git a/xen/arch/arm/traps.c b/xen/arch/arm/traps.c
index 2c34c6f9db5b..a916a5a0b52e 100644
--- a/xen/arch/arm/traps.c
+++ b/xen/arch/arm/traps.c
@@ -1995,6 +1995,8 @@ void asmlinkage enter_hypervisor_from_guest_preirq(void)
 {
     struct vcpu *v = current;
 
+    __rcu_read_lock();
+
     /* If the guest has disabled the workaround, bring it back on. */
     if ( needs_ssbd_flip(v) )
         arm_smccc_1_1_smc(ARM_SMCCC_ARCH_WORKAROUND_2_FID, 1);
@@ -2341,6 +2343,8 @@ void asmlinkage leave_hypervisor_to_guest(void)
      */
     if ( needs_ssbd_flip(current) )
         arm_smccc_1_1_smc(ARM_SMCCC_ARCH_WORKAROUND_2_FID, 0);
+
+    __rcu_read_unlock();
 }
 
 /*
diff --git a/xen/arch/x86/acpi/cpu_idle.c b/xen/arch/x86/acpi/cpu_idle.c
index 874346199ed3..c51b6e5d8929 100644
--- a/xen/arch/x86/acpi/cpu_idle.c
+++ b/xen/arch/x86/acpi/cpu_idle.c
@@ -780,7 +780,9 @@ static void cf_check acpi_processor_idle(void)
             update_last_cx_stat(power, cx, t1);
 
             /* Invoke C2 */
+            __rcu_read_unlock();
             acpi_idle_do_entry(cx);
+            __rcu_read_lock();
             /* Get end time (ticks) */
             t2 = alternative_call(cpuidle_get_tick);
             trace_exit_reason(irq_traced);
@@ -842,7 +844,9 @@ static void cf_check acpi_processor_idle(void)
         }
 
         /* Invoke C3 */
+        __rcu_read_unlock();
         acpi_idle_do_entry(cx);
+        __rcu_read_lock();
 
         if ( (cx->type == ACPI_STATE_C3) &&
              power->flags.bm_check && power->flags.bm_control )
diff --git a/xen/arch/x86/cpu/mwait-idle.c b/xen/arch/x86/cpu/mwait-idle.c
index 735ba961a909..85ce06ccf3c7 100644
--- a/xen/arch/x86/cpu/mwait-idle.c
+++ b/xen/arch/x86/cpu/mwait-idle.c
@@ -1109,8 +1109,10 @@ static void cf_check mwait_idle(void)
 
 	update_last_cx_stat(power, cx, before);
 
+	__rcu_read_unlock();
 	mwait_idle_with_hints(cx->address,
 			      cx->irq_enable_early ? 0 : MWAIT_ECX_INTERRUPT_BREAK);
+	__rcu_read_lock();
 
 	after = alternative_call(cpuidle_get_tick);
 
diff --git a/xen/arch/x86/domain.c b/xen/arch/x86/domain.c
index 1601604313dd..2ed838e05685 100644
--- a/xen/arch/x86/domain.c
+++ b/xen/arch/x86/domain.c
@@ -90,9 +90,11 @@ static void cf_check default_idle(void)
     local_irq_disable();
     if ( cpu_is_haltable(smp_processor_id()) )
     {
+        __rcu_read_unlock();
         spec_ctrl_enter_idle(info);
         safe_halt();
         spec_ctrl_exit_idle(info);
+        __rcu_read_lock();
     }
     else
         local_irq_enable();
diff --git a/xen/arch/x86/hvm/svm/svm.c b/xen/arch/x86/hvm/svm/svm.c
index b15de1b2d7a8..f570a5a977a3 100644
--- a/xen/arch/x86/hvm/svm/svm.c
+++ b/xen/arch/x86/hvm/svm/svm.c
@@ -1035,6 +1035,8 @@ void asmlinkage svm_vmenter_helper(void)
     vmcb->rip = regs->rip;
     vmcb->rsp = regs->rsp;
     vmcb->rflags = regs->rflags | X86_EFLAGS_MBS;
+
+    __rcu_read_unlock();
 }
 
 static void svm_guest_osvw_init(struct domain *d)
@@ -2577,6 +2579,8 @@ void asmlinkage svm_vmexit_handler(void)
     bool vcpu_guestmode = false;
     struct vlapic *vlapic = vcpu_vlapic(v);
 
+    __rcu_read_lock();
+
     regs->rax = vmcb->rax;
     regs->rip = vmcb->rip;
     regs->rsp = vmcb->rsp;
diff --git a/xen/arch/x86/hvm/vmx/vmcs.c b/xen/arch/x86/hvm/vmx/vmcs.c
index e84f3be46adb..3626357fe4de 100644
--- a/xen/arch/x86/hvm/vmx/vmcs.c
+++ b/xen/arch/x86/hvm/vmx/vmcs.c
@@ -1832,6 +1832,8 @@ void vmx_vmentry_failure(void)
     struct vcpu *curr = current;
     unsigned long error;
 
+    __rcu_read_lock();
+
     __vmread(VM_INSTRUCTION_ERROR, &error);
     gprintk(XENLOG_ERR, "VM%s error: %#lx\n",
             curr->arch.hvm.vmx.launched ? "RESUME" : "LAUNCH", error);
diff --git a/xen/arch/x86/hvm/vmx/vmx.c b/xen/arch/x86/hvm/vmx/vmx.c
index 6d2bddc3f8b7..a35e9f86fe72 100644
--- a/xen/arch/x86/hvm/vmx/vmx.c
+++ b/xen/arch/x86/hvm/vmx/vmx.c
@@ -4173,6 +4173,8 @@ void asmlinkage vmx_vmexit_handler(struct cpu_user_regs *regs)
     struct vcpu *v = current;
     struct domain *currd = v->domain;
 
+    __rcu_read_lock();
+
     __vmread(GUEST_RIP,    &regs->rip);
     __vmread(GUEST_RSP,    &regs->rsp);
     __vmread(GUEST_RFLAGS, &regs->rflags);
@@ -5019,6 +5021,8 @@ bool asmlinkage vmx_vmenter_helper(const struct cpu_user_regs *regs)
     __vmwrite(GUEST_RSP,    regs->rsp);
     __vmwrite(GUEST_RFLAGS, regs->rflags | X86_EFLAGS_MBS);
 
+    __rcu_read_unlock();
+
     return true;
 }
 
diff --git a/xen/arch/x86/irq.c b/xen/arch/x86/irq.c
index 5493b548966d..3de7660ec85e 100644
--- a/xen/arch/x86/irq.c
+++ b/xen/arch/x86/irq.c
@@ -1985,6 +1985,7 @@ void do_IRQ(struct cpu_user_regs *regs)
     int               irq = this_cpu(vector_irq)[vector];
     const struct cpu_user_regs *old_regs = set_irq_regs(regs);
 
+    __rcu_read_lock();
     perfc_incr(irqs);
     this_cpu(irq_count)++;
     irq_enter();
@@ -2124,6 +2125,7 @@ void do_IRQ(struct cpu_user_regs *regs)
  out_no_unlock:
     irq_exit();
     set_irq_regs(old_regs);
+    __rcu_read_unlock();
 }
 
 static inline bool is_free_pirq(const struct domain *d,
diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
index 2935054038ca..995d8a3068f4 100644
--- a/xen/common/rcupdate.c
+++ b/xen/common/rcupdate.c
@@ -466,6 +466,9 @@ static void rcu_init_percpu_data(int cpu, struct rcu_data *rdp)
     memset(rdp, 0, sizeof(*rdp));
     INIT_LIST_HEAD(&rdp->pending);
     init_timer(&rdp->idle_timer, rcu_idle_timer_handler, rdp, cpu);
+    /* The CPU starts running in Xen: implicit read-side critical section. */
+    per_cpu(rcu_lock_epoch, cpu) = rcu_epoch;
+    per_cpu(rcu_lock_cnt, cpu) = 1;
 }
 
 static int cf_check cpu_callback(
diff --git a/xen/common/softirq.c b/xen/common/softirq.c
index dc3aabce3330..38e5b017336a 100644
--- a/xen/common/softirq.c
+++ b/xen/common/softirq.c
@@ -41,6 +41,12 @@ static void __do_softirq(unsigned long ignore_mask)
          */
         cpu = smp_processor_id();
 
+        if ( rcu_allowed )
+        {
+            /* Quiescent state: refresh the implicit read-side section. */
+            __rcu_read_unlock();
+            __rcu_read_lock();
+        }
         if ( rcu_allowed && rcu_pending(cpu) )
             rcu_check_callbacks(cpu);
 
diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
index 3916f80e8d0c..9ff0fdbb3ddd 100644
--- a/xen/include/xen/rcupdate.h
+++ b/xen/include/xen/rcupdate.h
@@ -45,32 +45,47 @@ DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
 
 extern unsigned int rcu_epoch;
 
-static inline void rcu_quiesce_disable(void)
+/*
+ * Code running in Xen is an implicit RCU read-side critical section: the
+ * count is 1 there, and is only dropped while the CPU is halted in idle or
+ * running guest code, and refreshed at every softirq processing point.
+ */
+static inline void __rcu_read_lock(void)
 {
     unsigned int cpu = smp_processor_id();
 
-    preempt_disable();
     /*
      * Store the epoch ahead of increasing the count: an interrupt taking the
      * RCU lock must not find the count raised and a stale epoch.
      */
     if ( !per_cpu(rcu_lock_cnt, cpu) )
         per_cpu(rcu_lock_epoch, cpu) = rcu_epoch;
-    barrier();
+    smp_wmb();
     per_cpu(rcu_lock_cnt, cpu)++;
     smp_mb();
 }
 
-static inline void rcu_quiesce_enable(void)
+static inline void __rcu_read_unlock(void)
 {
     smp_mb();
     this_cpu(rcu_lock_cnt)--;
+}
+
+static inline void rcu_quiesce_disable(void)
+{
+    preempt_disable();
+    __rcu_read_lock();
+}
+
+static inline void rcu_quiesce_enable(void)
+{
+    __rcu_read_unlock();
     preempt_enable();
 }
 
 static inline bool rcu_quiesce_allowed(void)
 {
-    return !this_cpu(rcu_lock_cnt);
+    return this_cpu(rcu_lock_cnt) == 1;
 }
 
 /**
@@ -144,7 +159,7 @@ static inline void rcu_read_lock(rcu_read_lock_t *lock)
  */
 static inline void rcu_read_unlock(rcu_read_lock_t *lock)
 {
-    ASSERT(!rcu_quiesce_allowed());
+    ASSERT(this_cpu(rcu_lock_cnt));
     rcu_quiesce_enable();
 }
 

