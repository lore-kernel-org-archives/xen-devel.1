Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5613A606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=VaASKpsQ
Received: from list by lists.xenproject.org with outflank-mailman.1546768.1721847 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgOgV-0007LJ-Ou; Wed, 23 Dec 2026 15:55:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546768.1721847; Wed, 23 Dec 2026 15:55:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgOgV-0007LC-M4; Wed, 23 Dec 2026 15:55:23 +0000
Received: by outflank-mailman (input) for mailman id 1546768;
 Wed, 23 Dec 2026 15:55:22 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xgOgU-0007L6-M5
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 15:55:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgOgT-002hi6-F0
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:55:21 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2beee4-e002-0a2a0a5209dd-0a2a4501e642-12
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 16:55:21 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2beee9-5bcc-0a2a45010019-d155dd30ed46-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 16:55:21 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso1260389f8f.1
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 07:55:21 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm32640734f8f.59.2026.12.23.07.55.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:55:19 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1798041321; x=1798646121; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoElEq+VMdvlUQ1E+ewNs13VunS3aLcMLncFwYx+ml0=;
        b=VaASKpsQFV8u6eekDnjFLcoCIV8VlLZjeQA3FnCUjvY3q66+Dul9c/vt+7VS3oe1OU
         FLZ7Uk0pR9LJ3jzx/TYvFkt6pLiETfDUc1cbsCcNObDD10hB2DSDEvOT/14HtNueF2JQ
         KadlFKpAIHNDNtdIjd1rvLnF8QSuUgPOGeTsE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041321; x=1798646121;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SoElEq+VMdvlUQ1E+ewNs13VunS3aLcMLncFwYx+ml0=;
        b=Pdj3xWyNEBHMUIpznl93ThlfICPUI1cCQLFk3Dr9PSptDck7y4pZgC+GfhvpNBh+hr
         Z2UlYWhZV9vI6FvBLWx4BIk22y+cJhu6SeoK5B3yQbbSLfEdh0lQrM8g8pPdgp1202KR
         ycOHWNq65h5pNdWy6R+ex2iF3UK9xQCylGWtO/eU9lBovo8O5EXHeEqQXOfKobmNJCTM
         +E1hb2O+bgU6wMDFX3x30MW2NlB0kMpd/M7OmTzoCc+nWkj2ORBKYGHwsVAnr6xhb5pd
         7QwMtKBSI5YhM0BecNyJSoL70LQ1is4zW556sAWnErr+sXY7k+AFLWxNEnli2WkPPEFl
         S1PA==
X-Gm-Message-State: AB4q+uHSy427zJJ5ENtSSdR6/F1lENhRRmXat9JCrBkS/kPOiu55QqVn
	ZJrkWoY3uEf0uBU8iTUUI6eRin4DZook+QexqVkh9h0poO1OgLF0P4vZZmcT6jzC1jgfTNQ811M
	itiYA
X-Gm-Gg: AZFdTZdOb55XdUxFUGiz5Bv/3c37NSRGWkvw9gEbreivcV3vNomlEQTr6hvYETXqAxc
	3JirfH50fRC+//gqa7aalu4AG/8TbX+Y467h1+Ex346YlZMp+AFwMocHCzz/Qv6kQBGcDAN8GHe
	ZdT1r4swLf2zTQMPoFxaOSSzwo4UASXrgipXh+J5XuBBZtAgoZ68nSt5o/42TzxjdUXAhI30oCd
	VFGXLiT5+5SFh70jPz85nJ9/IZ7n7rNEZziIgdKV061SLhB/MRJEN43ru4se32mlLXet/Vdfjml
	uDqBrwfQ7NDAE5jQWk1fmEJDMsQlDONHrOpyBfxpV3CklU6mAwAp84SWhcM2TYcgcCuNXuPDK45
	Ro8penFQO5lT2qUjeTR1UCfqjlu6GX3JZEos/rv8s215WqJlqaG6RJfuIlQOPOw5DYaIkQ3WcTb
	DtwFWsnNBTOeVY8UjS1MQUzPjL1eSeq3UK923ojalE1O6NqSgCTAowpWv+UJYZKdLz7yQl6Lb0F
	1iSGNh2OmML0lImQLglYqm4UU+fgcaNijDHoKeKOmrkMSYvKbXUFfKtYxfKRRUCA1HoQaWou3Xf
	ZQBpdgmuaJPHD4wPdK5LvG4W/ENoTDIx9ehTFBo8mt2I56FSe6bzRd5CVUI2xGUGuvXv
X-Received: by 2002:a05:6000:1868:b0:4e9:23ed:940a with SMTP id ffacd0b85a97d-4effb7a5b74mr12236317f8f.7.1798041320263;
        Wed, 23 Dec 2026 07:55:20 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH] xen/treewide: Drop test_and_{set,clear}_bool()
Date: Wed, 23 Dec 2026 15:55:18 +0000
Message-Id: <20261223155518.155840-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1798041321-4E7445FD-A1037F1F/0/0
X-purgate-type: clean
X-purgate-size: 12584
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These have no business living in xen/types.h.

They are thin wrappers around xchg(), but their names suggest bitop semantics,
and they hide an indirection causing them to have non-function-like semantics.
Because of xchg()'s size-dependent nature, they actually work on objects wider
than bool, and because of internally taking the address of the field, don't
work on bitfields.

Expand them at all call sites.  No functional change.

Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jan@xenproject.org>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
CC: Stefano Stabellini <sstabellini@kernel.org>
CC: Julien Grall <julien@xen.org>
CC: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
CC: Bertrand Marquis <bertrand.marquis@arm.com>
CC: Michal Orzel <michal.orzel@amd.com>
CC: Anthony PERARD <anthony.perard@vates.tech>

x86's NMI and #MC at the very least I'll be changing to a bitfield in due
course, but others look like they may want to stop being a plain bool too.
---
 xen/arch/arm/tee/ffa_notif.c      |  8 ++++----
 xen/arch/arm/traps.c              |  2 +-
 xen/arch/x86/cpu/mcheck/vmce.c    |  2 +-
 xen/arch/x86/domain.c             |  2 +-
 xen/arch/x86/domctl.c             |  2 +-
 xen/arch/x86/hvm/hvm.c            |  4 ++--
 xen/arch/x86/hvm/irq.c            |  4 ++--
 xen/arch/x86/hvm/vioapic.c        |  2 +-
 xen/arch/x86/hvm/vlapic.c         |  2 +-
 xen/arch/x86/hvm/vpt.c            |  2 +-
 xen/arch/x86/irq.c                | 10 +++++-----
 xen/arch/x86/pv/traps.c           |  2 +-
 xen/common/sched/core.c           |  2 +-
 xen/drivers/passthrough/x86/hvm.c |  2 +-
 xen/include/xen/types.h           |  3 ---
 15 files changed, 23 insertions(+), 26 deletions(-)

diff --git a/xen/arch/arm/tee/ffa_notif.c b/xen/arch/arm/tee/ffa_notif.c
index 1ec455d2adc6..ae30aa480710 100644
--- a/xen/arch/arm/tee/ffa_notif.c
+++ b/xen/arch/arm/tee/ffa_notif.c
@@ -69,9 +69,9 @@ void ffa_handle_notification_info_get(struct cpu_user_regs *regs)
         return;
     }
 
-    notif_pending = test_and_clear_bool(ctx->notif.secure_pending);
+    notif_pending = xchg(&ctx->notif.secure_pending, false);
     if ( IS_ENABLED(CONFIG_FFA_VM_TO_VM) )
-        notif_pending |= test_and_clear_bool(ctx->notif.vm_pending);
+        notif_pending |= xchg(&ctx->notif.vm_pending, false);
 
     if ( notif_pending )
     {
@@ -153,7 +153,7 @@ void ffa_handle_notification_get(struct cpu_user_regs *regs)
 
     if ( IS_ENABLED(CONFIG_FFA_VM_TO_VM) &&
           flags & FFA_NOTIF_FLAG_BITMAP_HYP &&
-          test_and_clear_bool(ctx->notif.buff_full_pending) )
+          xchg(&ctx->notif.buff_full_pending, false) )
     {
         ACCESS_ONCE(ctx->notif.vm_pending) = false;
         w7 = FFA_NOTIF_RX_BUFFER_FULL;
@@ -189,7 +189,7 @@ void ffa_raise_rx_buffer_full(struct domain *d)
         return;
 
     ACCESS_ONCE(ctx->notif.buff_full_pending) = true;
-    if ( !test_and_set_bool(ctx->notif.vm_pending) )
+    if ( !xchg(&ctx->notif.vm_pending, true) )
         vgic_inject_irq(d, d->vcpu[0], GUEST_FFA_NOTIF_PEND_INTR_ID, true);
 }
 #endif
diff --git a/xen/arch/arm/traps.c b/xen/arch/arm/traps.c
index 2c34c6f9db5b..52cc640122d9 100644
--- a/xen/arch/arm/traps.c
+++ b/xen/arch/arm/traps.c
@@ -1476,7 +1476,7 @@ static void do_trap_hypercall(struct cpu_user_regs *regs, register_t *nr,
      * until all the IOREQ servers have acknowledged the invalidation.
      */
     if ( unlikely(curr->mapcache_invalidate) &&
-         test_and_clear_bool(curr->mapcache_invalidate) )
+         xchg(&curr->mapcache_invalidate, false) )
         ioreq_signal_mapcache_invalidate();
 #endif
 }
diff --git a/xen/arch/x86/cpu/mcheck/vmce.c b/xen/arch/x86/cpu/mcheck/vmce.c
index 4b4393dec98c..c18827d98b13 100644
--- a/xen/arch/x86/cpu/mcheck/vmce.c
+++ b/xen/arch/x86/cpu/mcheck/vmce.c
@@ -409,7 +409,7 @@ int inject_vmce(struct domain *d, int vcpu)
 
         if ( (is_hvm_domain(d) ||
               pv_trap_callback_registered(v, X86_EXC_MC)) &&
-             !test_and_set_bool(v->arch.mce_state.pending) )
+             !xchg(&v->arch.mce_state.pending, true) )
         {
             mce_printk(MCE_VERBOSE, "MCE: inject vMCE to %pv\n", v);
             vcpu_kick(v);
diff --git a/xen/arch/x86/domain.c b/xen/arch/x86/domain.c
index 1601604313dd..216924b284ed 100644
--- a/xen/arch/x86/domain.c
+++ b/xen/arch/x86/domain.c
@@ -1738,7 +1738,7 @@ long do_vcpu_op(int cmd, unsigned int vcpuid, XEN_GUEST_HANDLE_PARAM(void) arg)
         if ( !guest_handle_is_null(arg) )
             return -EINVAL;
 
-        if ( !test_and_set_bool(v->arch.nmi_state.pending) )
+        if ( !xchg(&v->arch.nmi_state.pending, true) )
             vcpu_kick(v);
         break;
 
diff --git a/xen/arch/x86/domctl.c b/xen/arch/x86/domctl.c
index 3383d32db6f5..41867618ee44 100644
--- a/xen/arch/x86/domctl.c
+++ b/xen/arch/x86/domctl.c
@@ -583,7 +583,7 @@ long arch_do_domctl(
         {
         case XEN_DOMCTL_SENDTRIGGER_NMI:
             ret = 0;
-            if ( !test_and_set_bool(v->arch.nmi_state.pending) )
+            if ( !xchg(&v->arch.nmi_state.pending, true) )
                 vcpu_kick(v);
             break;
 
diff --git a/xen/arch/x86/hvm/hvm.c b/xen/arch/x86/hvm/hvm.c
index fb4b906ea761..ea36bfa01852 100644
--- a/xen/arch/x86/hvm/hvm.c
+++ b/xen/arch/x86/hvm/hvm.c
@@ -4041,7 +4041,7 @@ static void hvm_s3_suspend(struct domain *d)
     domain_lock(d);
 
     if ( d->is_dying || (d->vcpu == NULL) || (d->vcpu[0] == NULL) ||
-         test_and_set_bool(d->arch.hvm.is_s3_suspended) )
+         xchg(&d->arch.hvm.is_s3_suspended, true) )
     {
         domain_unlock(d);
         domain_unpause(d);
@@ -4071,7 +4071,7 @@ static void hvm_s3_suspend(struct domain *d)
 
 static void hvm_s3_resume(struct domain *d)
 {
-    if ( test_and_clear_bool(d->arch.hvm.is_s3_suspended) )
+    if ( xchg(&d->arch.hvm.is_s3_suspended, false) )
     {
         struct vcpu *v;
 
diff --git a/xen/arch/x86/hvm/irq.c b/xen/arch/x86/hvm/irq.c
index 19a8a79f2958..0e9d9cba63ab 100644
--- a/xen/arch/x86/hvm/irq.c
+++ b/xen/arch/x86/hvm/irq.c
@@ -551,11 +551,11 @@ struct hvm_intack hvm_vcpu_ack_pending_irq(
     switch ( intack.source )
     {
     case hvm_intsrc_nmi:
-        if ( !test_and_clear_bool(v->arch.nmi_state.pending) )
+        if ( !xchg(&v->arch.nmi_state.pending, false) )
             intack = hvm_intack_none;
         break;
     case hvm_intsrc_mce:
-        if ( !test_and_clear_bool(v->arch.mce_state.pending) )
+        if ( !xchg(&v->arch.mce_state.pending, false) )
             intack = hvm_intack_none;
         break;
     case hvm_intsrc_pic:
diff --git a/xen/arch/x86/hvm/vioapic.c b/xen/arch/x86/hvm/vioapic.c
index 995fae7b3c0f..daefa41cbdc1 100644
--- a/xen/arch/x86/hvm/vioapic.c
+++ b/xen/arch/x86/hvm/vioapic.c
@@ -475,7 +475,7 @@ static void vioapic_deliver(struct hvm_vioapic *vioapic, unsigned int pin)
         for_each_vcpu ( d, v )
             if ( vlapic_match_dest(vcpu_vlapic(v), NULL,
                                    0, dest, dest_mode) &&
-                 !test_and_set_bool(v->arch.nmi_state.pending) )
+                 !xchg(&v->arch.nmi_state.pending, true) )
                 vcpu_kick(v);
         break;
     }
diff --git a/xen/arch/x86/hvm/vlapic.c b/xen/arch/x86/hvm/vlapic.c
index 712bfbc44e6e..fb834b43a81d 100644
--- a/xen/arch/x86/hvm/vlapic.c
+++ b/xen/arch/x86/hvm/vlapic.c
@@ -358,7 +358,7 @@ static void vlapic_accept_irq(struct vcpu *v, uint32_t icr_low)
         break;
 
     case APIC_DM_NMI:
-        if ( !test_and_set_bool(v->arch.nmi_state.pending) )
+        if ( !xchg(&v->arch.nmi_state.pending, true) )
         {
             bool wake = false;
 
diff --git a/xen/arch/x86/hvm/vpt.c b/xen/arch/x86/hvm/vpt.c
index c38bf5329e12..aea86e282041 100644
--- a/xen/arch/x86/hvm/vpt.c
+++ b/xen/arch/x86/hvm/vpt.c
@@ -515,7 +515,7 @@ void create_periodic_time(
     /* Periodic timer must be at least 0.1ms. */
     if ( (period < 100000) && period )
     {
-        if ( !test_and_set_bool(pt->warned_timeout_too_short) )
+        if ( !xchg(&pt->warned_timeout_too_short, true) )
             gdprintk(XENLOG_WARNING, "HVM_PlatformTime: program too "
                      "small period %"PRIu64"\n", period);
         period = 100000;
diff --git a/xen/arch/x86/irq.c b/xen/arch/x86/irq.c
index 4969393bb0f8..8ddc119e973d 100644
--- a/xen/arch/x86/irq.c
+++ b/xen/arch/x86/irq.c
@@ -1236,7 +1236,7 @@ static void cf_check irq_guest_eoi_timer_fn(void *data)
         struct domain *d = action->guest[i];
         struct pirq *pirq = pirq_info(d, domain_irq_to_pirq(d, irq));
 
-        if ( test_and_clear_bool(pirq->masked) )
+        if ( xchg(&pirq->masked, false) )
             action->in_flight--;
     }
 
@@ -1511,7 +1511,7 @@ void desc_guest_eoi(struct irq_desc *desc, struct pirq *pirq)
     cpumask_t           cpu_eoi_map;
 
     if ( unlikely(!action) ||
-         unlikely(!test_and_clear_bool(pirq->masked)) ||
+         unlikely(!xchg(&pirq->masked, false)) ||
          unlikely(--action->in_flight != 0) )
     {
         spin_unlock_irq(&desc->lock);
@@ -1783,14 +1783,14 @@ static irq_guest_action_t *__pirq_guest_unbind(
     switch ( action->ack_type )
     {
     case ACKTYPE_UNMASK:
-        if ( test_and_clear_bool(pirq->masked) &&
+        if ( xchg(&pirq->masked, false) &&
              (--action->in_flight == 0) &&
              desc->handler->end )
                 desc->handler->end(desc, 0);
         break;
     case ACKTYPE_EOI:
         /* NB. If #guests == 0 then we clear the eoi_map later on. */
-        if ( test_and_clear_bool(pirq->masked) &&
+        if ( xchg(&pirq->masked, false) &&
              (--action->in_flight == 0) &&
              (action->nr_guests != 0) )
         {
@@ -1964,7 +1964,7 @@ static void do_IRQ_guest(struct irq_desc *desc, unsigned int vector)
         struct pirq *pirq = pirq_info(d, domain_irq_to_pirq(d, desc->irq));;
 
         if ( (action->ack_type != ACKTYPE_NONE) &&
-             !test_and_set_bool(pirq->masked) )
+             !xchg(&pirq->masked, true) )
             action->in_flight++;
         if ( !is_hvm_domain(d) || !hvm_do_IRQ_dpci(d, pirq) )
             send_guest_pirq(d, pirq);
diff --git a/xen/arch/x86/pv/traps.c b/xen/arch/x86/pv/traps.c
index b817b5b29604..ff786aea8170 100644
--- a/xen/arch/x86/pv/traps.c
+++ b/xen/arch/x86/pv/traps.c
@@ -199,7 +199,7 @@ int pv_raise_nmi(struct vcpu *v)
 
     if ( cmpxchgptr(v_ptr, NULL, v) )
         return -EBUSY;
-    if ( !test_and_set_bool(v->arch.nmi_state.pending) )
+    if ( !xchg(&v->arch.nmi_state.pending, true) )
     {
         /* Not safe to wake up a vcpu here */
         raise_softirq(NMI_SOFTIRQ);
diff --git a/xen/common/sched/core.c b/xen/common/sched/core.c
index 64a27f27d9a2..40a323bddf70 100644
--- a/xen/common/sched/core.c
+++ b/xen/common/sched/core.c
@@ -890,7 +890,7 @@ void sched_destroy_vcpu(struct vcpu *v)
     kill_timer(&v->periodic_timer);
     kill_timer(&v->singleshot_timer);
     kill_timer(&v->poll_timer);
-    if ( test_and_clear_bool(v->is_urgent) )
+    if ( xchg(&v->is_urgent, false) )
         atomic_dec(&per_cpu(sched_urgent_count, v->processor));
     /*
      * Vcpus are being destroyed top-down. So being the first vcpu of an unit
diff --git a/xen/drivers/passthrough/x86/hvm.c b/xen/drivers/passthrough/x86/hvm.c
index 21a04f4d4bbe..7838a16d34db 100644
--- a/xen/drivers/passthrough/x86/hvm.c
+++ b/xen/drivers/passthrough/x86/hvm.c
@@ -851,7 +851,7 @@ static void hvm_dirq_assist(struct domain *d, struct hvm_pirq_dpci *pirq_dpci)
     }
 
     write_lock(&d->event_lock);
-    if ( test_and_clear_bool(pirq_dpci->masked) )
+    if ( xchg(&pirq_dpci->masked, false) )
     {
         struct pirq *pirq = dpci_pirq(pirq_dpci);
         const struct dev_intx_gsi_link *digl;
diff --git a/xen/include/xen/types.h b/xen/include/xen/types.h
index 73ddccbbd5dc..18d96a37788e 100644
--- a/xen/include/xen/types.h
+++ b/xen/include/xen/types.h
@@ -60,7 +60,4 @@ typedef uint32_t __be32;
 typedef uint64_t __le64;
 typedef uint64_t __be64;
 
-#define test_and_set_bool(b)   xchg(&(b), true)
-#define test_and_clear_bool(b) xchg(&(b), false)
-
 #endif /* __TYPES_H__ */

base-commit: 6dbe0f67f1cb1df41c233e52881898d27c87eb39
-- 
2.39.5


