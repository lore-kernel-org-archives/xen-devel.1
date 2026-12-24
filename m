Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6483F606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWELrYQl
Received: from list by lists.xenproject.org with outflank-mailman.1548288.1722638 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSd-00033q-GW; Thu, 24 Dec 2026 16:14:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548288.1722638; Thu, 24 Dec 2026 16:14:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSc-0002wS-BS; Thu, 24 Dec 2026 16:14:34 +0000
Received: by outflank-mailman (input) for mailman id 1548288;
 Thu, 24 Dec 2026 16:14:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSG-0006n8-6k
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSF-00Fx0Z-H4
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:11 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-e002-0a2a0a5209dd-0a2a450c8836-16
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:11 +0100
Received: from [209.85.218.53] (helo=mail-ej1-f53.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d3-f479-0a2a450c0019-d155da35ecae-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:11 +0100
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so428281166b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:11 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:10 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128851; x=1798733651; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQNsYUNyXjyDeIXzj4RU55wFW3YZlz55TgiYr1l/ltc=;
        b=hWELrYQlr0PlBUP5PuGHeiGH8EKoao6X8O/IgH6+RZrs6Qn5D5pdG7T4rkDcMzQTE5
         zqvigJ2/SWxqg+cal9YAb7f3F50P7FrmZDOp9yct3Pg/cc6rmnxCBDCYQMbkhQGc/Gdr
         3GpO7t0RoImrcbQ7fPS+YX8vcazFmwno1h3FVe48ThEoXehYpEp0d/ubA/3fqmSFg6la
         3l4PW55wFAPKA4MQ44gGPSf9IbetF6yiyP1MPnZyjbHOnGyOsZjJY5zT2czTpwK+9Z/X
         lN4HntQhYdzddEzDL92LDELf+B8BKIoRRZgunde38C+U2DQJgOcU2x2PTYsYjBgBH91e
         6AfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128851; x=1798733651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQNsYUNyXjyDeIXzj4RU55wFW3YZlz55TgiYr1l/ltc=;
        b=h3JhWRiGDKa23vcgh3kvgBt1DpQs4t1Eh9ruDFCVIBePtgUCBeLRbs33eTYX/jF59q
         x446b1GXjPVhVlFU8jR8ylGrLaxNgNCtxKo+RrjQtFhgUgdFzpgWprHOFPohjOGth+Kk
         G+gHQNPLwcJRZXZNyque2yWfIS9UblOVkvhzewugeP+2LzUDlwS3BslbQD7RRk9T8tE+
         RptQ8MnS8oT/WobJJGr54jiz8Y5rIiqVlbuFLMcpUARA5Wvvwq79cVSPfgkuCi+xUNE9
         YkObmFY8hlBw3Vj4ZrDM3BQ75cHeZRo3rBixNJSdrMpUIYM+j+RfVd1T/PS1P0p1L86+
         +f6Q==
X-Gm-Message-State: AB4q+uF7dL/pfNu4MWYYFeJCXe964VGoV/AWIjjkGJh5c7Ifc+livtsF
	hBsYa+AhMXdyInRnD3HMJP2bMvobYMI/zRT0XwOrpEoKkCoUSRnDIL7J8ycdbQ==
X-Gm-Gg: AZFdTZd4vEWvsCUXCS6SPQ7TyT6fCvxyedqMyRdKWwMItzf7Cz8IkIQh5NQSpC+dBww
	FuufF7dCoEXYOiHQPB4bRaZH8WKIT25Zp+HMhMES+A5oOuxc6oM0bNeDR2XsT1/i0bq/gNi1obB
	F0YNvre/eOn1D+8nhFvlGXYGMC35+S4rNTirRD4Ec6ev1o6aKCQ8AIvanladnV7Fidfkhqbfi1w
	ODB4B0FuXFmZM3D47JD/PZNi1GAzN58pqpjOzRLqDZttYzKKzdZx71fydFsL8eISLhdpewPd9ai
	LBeiKlbW46GTbfc5DZubr8XlrdqkdT/xDEtGiCC9mUXKx7O87OeNJ/k+EIevIug1eU/jXNh2gx3
	5aW2l/mAKRgbG+hLaopEK6RAlszVH6lHB5jTWogHJjpBUB9e45x3F4FC7xAf9HOYnTJMuPodoxE
	V4Rb1SDnlBtsJkR4yd3+wowGDjw5IJgp/Tg3MwYb8jLYd3JknBLyBewnhJE5KVtWXvk2Z5HdYKN
	s2kq6/h6MdlDp9THDigKxqcPdxWXYkbu5Pshdv6JqoSmUxQpCLygaixDotCk1cDW1QBOlxa7QC8
	MfzqfnMCb/F/lPYZWMYIl6NmkuBooGGESQQs/mMxik6URwkrGW7JEAcguMNNalMWVmIJirwUGkB
	ARQnk9eKKx10bZw==
X-Received: by 2002:a17:907:7b8e:b0:c56:b7ff:1090 with SMTP id a640c23a62f3a-c59ea807657mr618605366b.20.1798128850890;
        Thu, 24 Dec 2026 08:14:10 -0800 (PST)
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
Subject: [PATCH v5 33/39] xen/riscv: hook IMSIC VS-file migration into guest entry
Date: Thu, 24 Dec 2026 17:13:07 +0100
Message-ID: <8faff0d5aa4f0ea564c20a9eab2e7179ea9aa071.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798128851-01CC3A5B-E4C6B8CA/0/0
X-purgate-type: clean
X-purgate-size: 14243
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When migrating a vCPU between pCPUs the hypervisor must also migrate
the associated virtual interrupt state. arch_move_irqs() is the
per-arch hook called by generic code to trigger that.

For vAPLIC, the vCPU's guest interrupt file can't be moved from there,
though. arch_move_irqs() is called once the scheduler has moved a vCPU
to another pCPU, but not necessarily from either of the two pCPUs, and
in sched_unit_migrate_finish() only after the scheduler locks have been
dropped: by then any vcpu_wake() can have the vCPU picked up by its new
pCPU and switched in. Moving the vCPU's
guest interrupt file from there would race with the vCPU running, which
could then enter the guest with hstatus.VGEIN still naming the old
file, i.e. a file of the new pCPU's IMSIC which may belong to another
vCPU. Worse, the hstatus.VGEIN written at the end of the move would go
into the saved context of a running vCPU, which the next trap from the
guest overwrites.

With A and B being, respectively, the old and the new interrupt file
of v:

    pCPU migrating v                  new pCPU of v
    ----------------                  -------------
    sched_unit_migrate_finish():
      - move v to the new pCPU
      - drop the scheduler locks
                                      vcpu_wake(v)
    arch_move_irqs(v):                v switched in, enters the guest
      - take, clear and map file B    with hstatus.VGEIN still naming
      - retarget the APLIC to file B  file A, i.e. a file of this
      - sync, save and clear file A   pCPU's IMSIC
      - fill file B
      - hstatus.VGEIN = B  -------->  lost: the next trap from the
                                      guest overwrites the frame

The file is thus moved by the vCPU itself, on its way back to the
guest: the scheduler moves a vCPU to another pCPU only while the vCPU
is descheduled, and once the vCPU is current, it can neither run
elsewhere nor be moved. For that, add a vintc_ops.enter_guest callback,
which a vINTC may leave unset, run by the new vintc_enter_guest() from
check_for_pcpu_work() for the vCPU about to enter the guest, and wire it
up in vAPLIC with imsic_migrate_vcpu(). vintc_enter_guest() comes first
there, as imsic_migrate_vcpu() may enable IRQs: the trap has been
handled by then and no lock is held, and interrupts injected into the
vCPU meanwhile still reach hvip through vcpu_flush_interrupts(), which
follows. With nothing left to do in arch_move_irqs(), turn its BUG_ON()
placeholder in asm/irq.h into an empty function. A move then goes as
follows:

    old pCPU of v                     new pCPU of v
    -------------                     -------------
    v switched out: HGEIE[A] = 1
    v moved to the new pCPU
    arch_move_irqs(v): nothing to do
                                      v switched in, on its way to the
                                      guest in check_for_pcpu_work():
                                      vintc_enter_guest(v):
                                        - take, clear and map file B
                                        - retarget the APLIC to file B
    sync, save and clear file A  <-IPI-
    HGEIE[A] = 0
                                        - fill file B
                                        - hstatus.VGEIN = B
                                      sret: the guest uses file B

A vCPU can thus be switched in on its new pCPU, and even be switched
out of it again, before its file has been moved there. The file's bit
in that pCPU's HGEIE then names a file of that pCPU's own IMSIC,
possibly another vCPU's: clearing it on switch-in would lose that
vCPU's wake-ups, and setting it on switch-out would observe a file
which isn't the vCPU's. Make imsic_ctxt_switch_from/to() touch HGEIE
only while the file belongs to the pCPU they run on. Meanwhile the file
stays observed by its old pCPU, whose HGEIE bit for it was set when the
vCPU left that pCPU:

    old pCPU of v                     new pCPU of v
    -------------                     -------------
    v switched out: HGEIE[A] = 1
    v moved to the new pCPU
                                      v switched in:
                                        HGEIE left alone
                                      v switched out again before
                                      entering the guest:
                                        HGEIE left alone
    MSI to file A: SGEI, v kicked

The hooks read the file and its pCPU under the read side of
vsfile_lock, as the move updates the two as a pair.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Make imsic_ctxt_switch_{from,to}() touch HGEIE only on the pCPU
   owning the vCPU's file, under the read side of vsfile_lock, moved
   here from "xen/riscv: wake up a descheduled vCPU on a guest external
   interrupt", and explain why in the commit message.
 - Make it explicit in the commit message that the scheduler moves a
   vCPU to another pCPU only while the vCPU is descheduled.
 - Rename from "xen/riscv: move a vCPU's guest interrupt file on its way
   to the guest", as suggested by Baptiste Le Duc: the file is moved by
   the earlier patches, this one hooks the move into the guest entry.
 - Name the interrupt files A and B rather than a and b in the commit
   message, and mark each step of a sequence in the diagrams with "-",
   as suggested by Baptiste Le Duc.
 - Drop vintc_ops.move_irqs, which no vINTC implements, and with it the
   implementation of arch_move_irqs() in intc.c: make it an empty static
   inline in asm/irq.h instead, as suggested by Baptiste Le Duc. Comment
   in vAPLIC next to .enter_guest on why the file isn't moved from
   arch_move_irqs().
 - Drop vsfile_lock on a single path in imsic_ctxt_switch_from(), as
   imsic_ctxt_switch_to() does.
 - Name the parameter of vintc_enter_guest() and of the .enter_guest
   hook curr rather than v, as for imsic_migrate_vcpu(): it is always
   the current vCPU.
 - Say in the commit message why vintc_enter_guest() comes first in
   check_for_pcpu_work().
---
Changes in v4:
 - Don't implement vintc_ops.move_irqs for vAPLIC: arch_move_irqs() can
   be called with the vCPU free to run on its new pCPU, so moving the
   vCPU's guest interrupt file from there would race with the vCPU
   running. Add vintc_ops.enter_guest instead, run by
   vintc_enter_guest() from check_for_pcpu_work(), and implement it for
   vAPLIC with imsic_migrate_vcpu().
 - Let a vINTC leave vintc_ops.move_irqs unset.
 - Make imsic_migrate_vcpu() cf_check, as it is an indirect call target.
 - Move right after "xen/riscv: restore register state in the new IMSIC
   VS-file", so that the hooks are wired up to a complete move of the
   vCPU's guest interrupt file.
 - Drop the Acked-by and the Reviewed-by, as the patch changed.
 - Rename from "xen/riscv: introduce arch_move_irqs()", as the
   vCPU's guest interrupt file is moved on its way to the guest
   rather than by arch_move_irqs().
 - Update the commit message accordingly.
---
Changes in v3:
 - Update the commit message: drop the two last paragraphs as they are
   stale.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/imsic.c             | 29 ++++++++++++++++++++++-------
 xen/arch/riscv/include/asm/imsic.h |  2 +-
 xen/arch/riscv/include/asm/intc.h  |  8 ++++++++
 xen/arch/riscv/include/asm/irq.h   |  5 ++++-
 xen/arch/riscv/intc.c              | 11 +++++++++++
 xen/arch/riscv/traps.c             |  2 ++
 xen/arch/riscv/vaplic.c            |  8 ++++++++
 7 files changed, 56 insertions(+), 9 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index e3600ddc908b..03f6115c1169 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -511,13 +511,14 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
 
 void cf_check imsic_ctxt_switch_from(struct vcpu *p)
 {
-    unsigned int guest_file_id = vcpu_guest_file_id(p);
+    struct vimsic_state *imsic_state = p->arch.vimsic_state;
+    unsigned long flags;
 
     /*
      * A vCPU using the s/w IMSIC VS-file (guest_file_id == 0) has no h/w
      * VS-file bound to a physical CPU, so there is nothing to observe.
      */
-    if ( !guest_file_id )
+    if ( !vcpu_guest_file_id(p) )
         return;
 
     /*
@@ -533,23 +534,37 @@ void cf_check imsic_ctxt_switch_from(struct vcpu *p)
      * has a pending-and-enabled interrupt. Hence an interrupt which arrived
      * before this point raises an SGEI as soon as the bit is set in HGEIE;
      * nothing is lost in between.
+     *
+     * @p may have been switched in on this pCPU before its file was moved
+     * here. Its bit in this pCPU's HGEIE would name a file of this pCPU, so
+     * leave HGEIE alone then: the pCPU owning the file still observes it.
      */
-    csr_set(CSR_HGEIE, BIT(guest_file_id, UL));
+    read_lock_irqsave(&imsic_state->vsfile_lock, flags);
+    if ( imsic_state->vsfile_cpu == smp_processor_id() )
+        csr_set(CSR_HGEIE, BIT(imsic_state->guest_file_id, UL));
+    read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
 }
 
 void cf_check imsic_ctxt_switch_to(struct vcpu *n)
 {
-    unsigned int guest_file_id = vcpu_guest_file_id(n);
+    struct vimsic_state *imsic_state = n->arch.vimsic_state;
+    unsigned long flags;
 
     /* A s/w VS-file is never observed through HGEIP. */
-    if ( !guest_file_id )
+    if ( !vcpu_guest_file_id(n) )
         return;
 
     /*
      * The vCPU is about to run, so hstatus.VGEIN delivers the VS-file's
      * interrupts to it directly and there is nothing left for Xen to observe.
+     *
+     * The file may not have been moved to this pCPU yet. Its bit in this
+     * pCPU's HGEIE would name a file of this pCPU, so leave HGEIE alone.
      */
-    csr_clear(CSR_HGEIE, BIT(guest_file_id, UL));
+    read_lock_irqsave(&imsic_state->vsfile_lock, flags);
+    if ( imsic_state->vsfile_cpu == smp_processor_id() )
+        csr_clear(CSR_HGEIE, BIT(imsic_state->guest_file_id, UL));
+    read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
 }
 
 /*
@@ -1386,7 +1401,7 @@ static void imsic_vsfile_move(struct vcpu *v)
  * it can neither run elsewhere nor be moved, which makes it the right
  * moment to move its file.
  */
-void imsic_migrate_vcpu(struct vcpu *curr)
+void cf_check imsic_migrate_vcpu(struct vcpu *curr)
 {
     ASSERT(curr == current);
     ASSERT(!local_irq_is_enabled());
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index b9ccfde39a04..434f4decfe68 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -145,6 +145,6 @@ int imsic_map_guest_file(struct vcpu *v, unsigned int vsfile_id);
 
 void imsic_vsfile_attach(struct vcpu *v);
 
-void imsic_migrate_vcpu(struct vcpu *curr);
+void cf_check imsic_migrate_vcpu(struct vcpu *curr);
 
 #endif /* RISCV_IMSIC_H */
diff --git a/xen/arch/riscv/include/asm/intc.h b/xen/arch/riscv/include/asm/intc.h
index 58196927aab2..ead62f7550e1 100644
--- a/xen/arch/riscv/include/asm/intc.h
+++ b/xen/arch/riscv/include/asm/intc.h
@@ -70,6 +70,12 @@ struct vintc_ops {
 
     /* Restore vINTC state of the vCPU being switched in */
     void (*ctxt_switch_to)(struct vcpu *n);
+
+    /*
+     * Update vINTC state of the current vCPU, which is about to enter the
+     * guest.
+     */
+    void (*enter_guest)(struct vcpu *curr);
 };
 
 struct vintc {
@@ -103,4 +109,6 @@ int vintc_reserve_virq(const struct domain *d, unsigned int virq);
 void vintc_ctxt_switch_from(struct vcpu *p);
 void vintc_ctxt_switch_to(struct vcpu *n);
 
+void vintc_enter_guest(struct vcpu *curr);
+
 #endif /* RISCV_INTC_H */
diff --git a/xen/arch/riscv/include/asm/irq.h b/xen/arch/riscv/include/asm/irq.h
index 2eb68a5baf04..7f7a9063f23c 100644
--- a/xen/arch/riscv/include/asm/irq.h
+++ b/xen/arch/riscv/include/asm/irq.h
@@ -41,9 +41,12 @@ struct irq_desc *irq_to_desc(unsigned int irq);
 struct cpu_user_regs;
 struct dt_device_node;
 
+/*
+ * Nothing to do: the vINTC state of a vCPU moved to another pCPU is updated
+ * by the vCPU itself on its way back to the guest, see vintc_enter_guest().
+ */
 static inline void arch_move_irqs(struct vcpu *v)
 {
-    BUG_ON("unimplemented");
 }
 
 int platform_get_irq(const struct dt_device_node *device, int index);
diff --git a/xen/arch/riscv/intc.c b/xen/arch/riscv/intc.c
index 70dfe6cd6f34..bdeaa0469a20 100644
--- a/xen/arch/riscv/intc.c
+++ b/xen/arch/riscv/intc.c
@@ -204,3 +204,14 @@ void vintc_ctxt_switch_to(struct vcpu *n)
 
     ops->ctxt_switch_to(n);
 }
+
+/* Update vINTC state of @curr, the vCPU about to enter the guest. */
+void vintc_enter_guest(struct vcpu *curr)
+{
+    const struct vintc_ops *ops = curr->domain->arch.vintc->ops;
+
+    ASSERT(curr == current);
+
+    if ( ops->enter_guest )
+        ops->enter_guest(curr);
+}
diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
index 3123e32adf8f..86d1877f6019 100644
--- a/xen/arch/riscv/traps.c
+++ b/xen/arch/riscv/traps.c
@@ -178,6 +178,8 @@ static void check_for_pcpu_work(void)
 {
     struct vcpu *curr = current;
 
+    vintc_enter_guest(curr);
+
     vcpu_sync_interrupts(curr);
 
     vcpu_flush_interrupts(curr);
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index e55c49480f47..146cb639ef19 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -684,6 +684,14 @@ static const struct vintc_ops vintc_ops = {
      */
     .ctxt_switch_from = imsic_ctxt_switch_from,
     .ctxt_switch_to = imsic_ctxt_switch_to,
+    /*
+     * The guest interrupt file is moved here rather than from
+     * arch_move_irqs(): the scheduler calls it from any pCPU, and in
+     * sched_unit_migrate_finish() with the vCPU free to run on its new pCPU
+     * meanwhile, while a guest interrupt file can only be moved safely by the
+     * vCPU itself.
+     */
+    .enter_guest = imsic_migrate_vcpu,
 };
 
 int domain_vaplic_init(struct domain *d)
-- 
2.56.1


