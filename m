Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A247606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmV+YIN8
Received: from list by lists.xenproject.org with outflank-mailman.1548273.1722585 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSQ-0008Te-RT; Thu, 24 Dec 2026 16:14:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548273.1722585; Thu, 24 Dec 2026 16:14:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSO-0008NL-Fd; Thu, 24 Dec 2026 16:14:20 +0000
Received: by outflank-mailman (input) for mailman id 1548273;
 Thu, 24 Dec 2026 16:14:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSB-0005r4-5A
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSA-00AOIO-EH
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:06 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b4-2eae-0a2a0a5409dd-0a2a4503b2b8-16
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:06 +0100
Received: from [209.85.218.43] (helo=mail-ej1-f43.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44cc-b64b-0a2a45030019-d155da2bd40e-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:04 +0100
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c56ac34384bso469183966b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:04 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:04 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128844; x=1798733644; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qj700TLvTfG/mEEnYnvyi3LsqPfM3QDJ7EieANc6fbE=;
        b=BmV+YIN8qcfREOvLdh2aWICzTDiD36kquXg9TB+W69rjcuwMCSLrg1QEA8itzJHu3+
         tfoZZ/umV/7Q9EXFzuJEiVtbm1USI0GkcohFS/Jdq3XO/+Fb+w9lqvulScW4B4QP+UGa
         kvFd2RXjJVneKOtqNnbLI4Szd0cDpy9estzVsS/JCktEfTCqicqQJTZymyezirylYAhK
         mtvuAgJPLeNEQZK1AQ+Ys0lKNgftS4wutkEuok1sdfSOP8+viPPJ+HaBCPW5Lz9bKsT2
         TEL5lzXbcg+a6u7eLdsOkl7aD0whcJU/tP9VMPzzQ+6pusxuB4PdTscoIYz/7yoz6vFi
         dp/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128844; x=1798733644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qj700TLvTfG/mEEnYnvyi3LsqPfM3QDJ7EieANc6fbE=;
        b=q+SDq9z3OIFiN7rBQjKNX7tEGICOZGYthSlnBUoW+dzGZNSpDzYnidBeWF9DbrfqHI
         llPP7FxYDmLcjQS6jxATgforjNBbUT7j7rllcPcUn3xbodB8syoAT+wnLs4cLwDn5aX1
         zpNaj5nQnDgYIzEuLKnPtM1qko2fZmuKj+81zN5ckX8DpddMPfSMUSFC2NP1K3gK95p/
         GdIukaNzbTKSYqCau5FK7CJUtn4OuIauuJMnORLocIJVmw6zCaFwgz1lJQprotTYPH5q
         ujaHcuLbjf0DNLCKhzq6SrBmNxc2a6YpWbPk6ZOnc50FS0AyIo+vwoxP1r3JgOP4pdBF
         Nvtg==
X-Gm-Message-State: AB4q+uF8xmJMllNYSg0qbin/mo/F+AWQsF2g4I5+5N4Q+Ja+EBQticIP
	CS/xFOXlKIL0BEtbmGV/6BXKOzEnTOR42hoHDimrW8H6INkP8W9tKOdUUPaLBg==
X-Gm-Gg: AZFdTZcEPy3ytrufp1OOpHxkfdlOTHpUs/gT4CaBE/aDdpRVazmZsakp5aeJfXiTHq+
	PSameEey6zKzvgSu1MLvLGCJkISAuvHxdMe/gfCKNfNj7Gv+bB/u9vRbBLw442NCHE3CKnNZ9EK
	N0jfXxixejHxAn1nyB/W3HaqDmc8caZJwIVgXkxqXGf3Ik6nu4ZsfFDSTwCFP0/ISjToGrUK4Qp
	PHuz+AQxI+Zys1nk4ljJLCefHlpHysXmmGXJOkR1uIhl2EbhiN6Pa7XNvNvy9Zne4wGBFzZPNjq
	ib6m2WKDbORwjMf3crorbglzZMM/X+C6mpmcRqn4Zgm/Id17a8V2FeidGxl2KeVgs+sNk2lWDSF
	Rg83E1ilckplNcMN+mUmZVfii70XJWH1jQS95jLQub82cSQDYdd193hBYhJOE7sdIux82/LNozB
	TTkKPHGhJTHiDbf0ZP7HSor4hq21rMwM9znglBYaCUsWutNYOMHPel29bTfncqpP1aPjXtjEsxi
	r2f6n/vWbx890sVgV+IsViFrYFmCsiLoaBfHKYxQNu8nS4mkgPUiswHjt6b3t+c7BodkrfetHxN
	MQqmvdkT7nGJtXACFnDNRMKUvLI9HXetEwLHRH4681CMxD/Oik0HGm0J14Hu5B8U2OLOWBPFVaF
	k5fKsT38xVMla0Q==
X-Received: by 2002:a17:907:9605:b0:c55:a2bc:f868 with SMTP id a640c23a62f3a-c59ea960077mr571362966b.48.1798128844371;
        Thu, 24 Dec 2026 08:14:04 -0800 (PST)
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
Subject: [PATCH v5 26/39] xen/riscv: wake up a descheduled vCPU on a guest external interrupt
Date: Thu, 24 Dec 2026 17:13:00 +0100
Message-ID: <f8643ea2838953e65637221014ea8ba204be809c.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1798128844-3275A87D-B8C1F4AE/0/0
X-purgate-type: clean
X-purgate-size: 12694
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While a vCPU is running, MSIs written to its h/w IMSIC guest interrupt
file are delivered straight to VS-mode. Once the vCPU is descheduled
nobody observes that file anymore, so a guest blocked on such an
interrupt would stay blocked until some unrelated event happens to
schedule it again.

Let Xen observe the file in that window: on deschedule set the vCPU's
bit in HGEIE, which turns an interrupt pending in its VS-file into an
HS-level SGEI, and clear the bit again on schedule-in. HGEIP only
reports an interrupt file number, so to find the vCPU to kick, keep a
per-pCPU owners[] array indexed by file number and updated in
vgein_assign()/vgein_release() together with the VGEIN bitmap. The SGEI
handler clears the HGEIE bits it has seen before kicking their owners,
so that the interrupt doesn't keep firing until the vCPU is switched in.

This is enough for a descheduled vCPU never to miss a wake-up. An
interrupt a VS-file signals (pending, enabled and above the threshold,
with eidelivery on) always shows up in HGEIP, but it reaches VS-mode
only while hstatus.VGEIN selects that file, and raises an SGEI only
while the file's HGEIE bit is set. Once the vCPU is descheduled,
hstatus.VGEIN no longer selects its file, so HGEIE is Xen's only way to
notice the interrupt. And as HGEIP reflects the current state of the
file rather than being latched, an interrupt which became pending before
the HGEIE bit got set still raises the SGEI as soon as it is.

SGEIs are enabled once per pCPU, in vgein_init() next to the
initialisation of HGEIE, as the enable is the same whichever vCPU runs.

Nothing frees the VGEIN slot of a vCPU going away, nor drops its
owners[] entry, as there is no vCPU teardown path to hook it into yet.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Move the check that the vCPU's file belongs to the pCPU, done under
   the read side of vsfile_lock in imsic_ctxt_switch_{from,to}(), to
   "xen/riscv: hook IMSIC VS-file migration into guest entry": nothing
   moves a file before it, so a vCPU can't be switched in on a pCPU its
   file doesn't belong to.
 - Comment on hgei_interrupt() masking the files in HGEIE.
 - Drop v->arch.hie, whose value never changes, and enable SGEIs once
   per pCPU in vgein_init() instead, clearing the bit again in
   vgein_deinit(). This leaves csrs_ctxt_switch_{from,to}() unchanged.
---
Changes in v4:
 - Explain in the commit message why arming HGEIE is enough for a
   descheduled vCPU never to miss a wake-up.
 - Drop the ASSERT() on bit 0 of the HGEIP/HGEIE mask in
   hgei_interrupt(): the bit is read-only zero, and owners[0] is never
   set anyway.
 - Check in vgein_release() that the file is released by its owner.
 - Reword the comment in imsic_ctxt_switch_from(): HGEIP reports the
   interrupt whether the vCPU runs or not, it's hstatus.VGEIN no longer
   selecting the file and the HGEIE bit which make the difference.
 - Fold in "xen/riscv: add IMSIC vCPU context switch handlers", whose
   handlers had nothing to do on their own:
   imsic_ctxt_switch_{from,to}() and their hook-up now come with their
   first use. Unlike there, imsic_ctxt_switch_from() doesn't record the
   pCPU: imsic_update_state() records it together with the file.
 - Touch HGEIE only on the pCPU owning the vCPU's file, under the read
   side of vsfile_lock.
 - Move right after "xen/riscv: introduce IMSIC h/w interrupt file
   attaching to vcpu", so that a descheduled vCPU can be woken up as soon
   as it has a h/w guest interrupt file. The handling of HGEIE on a vCPU
   migration moves to "xen/riscv: save and clear the old IMSIC VS-file
   on vCPU migration".
 - Add cf_check to the declarations of imsic_ctxt_switch_{from,to}().
 - Explain in csrs_ctxt_switch_{from,to}() why hie isn't saved and why
   vsie is written after it.
---
Changes in v3:
 - Drop the unrelated cpu_callback() change.
 - Read HGEIP and HGEIE in separate statements (MISRA C Rule 13.2).
 - Check that guest interrupt file ID 0 isn't reported once, ahead of
   the loop in hgei_interrupt(), instead of on every iteration.
 - Drop the VGEIN_DEBUG print from hgei_interrupt().
 - Explain in imsic_ctxt_switch_from() why setting the HGEIE bit last
   doesn't lose an interrupt.
 - Initialise hie with BIT(IRQ_S_GEXT, UL) and explain why SGEIs are
   enabled.
 - Arm HGEIE of the new interrupt file on v->processor, as the
   new_vsfile_cpu local variable is gone from imsic_migrate_vcpu().
 - Describe in the commit message why HGEIE is armed for a vCPU which
   is migrated while it isn't running.
 - Correct the commit message: vgein_release() is called on vCPU
   migration.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/aia.c               | 46 +++++++++++++++++++++++++++++-
 xen/arch/riscv/imsic.c             | 44 ++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/aia.h   |  2 ++
 xen/arch/riscv/include/asm/imsic.h |  3 ++
 xen/arch/riscv/traps.c             |  5 ++++
 xen/arch/riscv/vaplic.c            |  6 ++++
 6 files changed, 105 insertions(+), 1 deletion(-)

diff --git a/xen/arch/riscv/aia.c b/xen/arch/riscv/aia.c
index b330da918154..8f073066ccec 100644
--- a/xen/arch/riscv/aia.c
+++ b/xen/arch/riscv/aia.c
@@ -18,6 +18,13 @@ struct vgein_ctrl {
     /* The least-significant bits are implemented first, apart from bit 0 */
     unsigned long bmp;
     spinlock_t lock;
+    /*
+     * Guest interrupt file IDs run from 1 to geilen inclusive (0 means that
+     * no guest external interrupt source is selected), and geilen can never
+     * exceed BITS_PER_LONG - 1, so indexing this array by the ID directly
+     * always fits.
+     */
+    struct vcpu *owners[BITS_PER_LONG];
     unsigned int geilen;
 };
 
@@ -34,7 +41,10 @@ bool aia_usable(void)
     return _aia_usable;
 }
 
-/* HGEIE is a per-hart CSR, so this has to run on the CPU being initialized. */
+/*
+ * HGEIE and hie are per-hart CSRs, so this has to run on the CPU being
+ * initialized.
+ */
 static int vgein_init(void)
 {
     struct vgein_ctrl *vgein = &this_cpu(vgein);
@@ -50,11 +60,18 @@ static int vgein_init(void)
     if ( !vgein->geilen )
         return -EOPNOTSUPP;
 
+    /*
+     * Enable SGEIs, so that a guest interrupt file marked in HGEIE while
+     * its vCPU is descheduled can raise an interrupt to Xen.
+     */
+    csr_set(CSR_HIE, BIT(IRQ_S_GEXT, UL));
+
     return 0;
 }
 
 static void vgein_deinit(void)
 {
+    csr_clear(CSR_HIE, BIT(IRQ_S_GEXT, UL));
     csr_write(CSR_HGEIE, 0);
 }
 
@@ -138,7 +155,10 @@ unsigned int vgein_assign(struct vcpu *v)
     if ( vgein_id > vgein->geilen )
         vgein_id = 0;
     else
+    {
         __set_bit(vgein_id, bmp);
+        vgein->owners[vgein_id] = v;
+    }
 
     spin_unlock_irqrestore(&vgein->lock, flags);
 
@@ -161,6 +181,8 @@ void vgein_release(struct vcpu *v, unsigned int vgein_id, unsigned int cpu)
     spin_lock_irqsave(&vgein->lock, flags);
     if ( !__test_and_clear_bit(vgein_id, &vgein->bmp) )
         ASSERT_UNREACHABLE();
+    ASSERT(vgein->owners[vgein_id] == v);
+    vgein->owners[vgein_id] = NULL;
     spin_unlock_irqrestore(&vgein->lock, flags);
 
 #ifdef VGEIN_DEBUG
@@ -168,3 +190,25 @@ void vgein_release(struct vcpu *v, unsigned int vgein_id, unsigned int cpu)
             __func__, v, vgein_id, cpu, vgein->bmp);
 #endif
 }
+
+void hgei_interrupt(void)
+{
+    unsigned long hgei_mask, flags;
+    struct vgein_ctrl *vgein = &this_cpu(vgein);
+
+    hgei_mask = csr_read(CSR_HGEIP);
+    hgei_mask &= csr_read(CSR_HGEIE);
+
+    /* Stop observing the files which raised the SGEI. */
+    csr_clear(CSR_HGEIE, hgei_mask);
+
+    spin_lock_irqsave(&vgein->lock, flags);
+
+    for_each_set_bit ( guest_file_id, hgei_mask )
+    {
+        if ( vgein->owners[guest_file_id] )
+            vcpu_kick(vgein->owners[guest_file_id]);
+    }
+
+    spin_unlock_irqrestore(&vgein->lock, flags);
+}
diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 0b27a63b39c3..b77a306e3b0b 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -20,6 +20,7 @@
 #include <xen/init.h>
 #include <xen/libfdt/libfdt.h>
 #include <xen/macros.h>
+#include <xen/rwlock.h>
 #include <xen/sched.h>
 #include <xen/smp.h>
 #include <xen/spinlock.h>
@@ -428,6 +429,49 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
     return 0;
 }
 
+void cf_check imsic_ctxt_switch_from(struct vcpu *p)
+{
+    unsigned int guest_file_id = vcpu_guest_file_id(p);
+
+    /*
+     * A vCPU using the s/w IMSIC VS-file (guest_file_id == 0) has no h/w
+     * VS-file bound to a physical CPU, so there is nothing to observe.
+     */
+    if ( !guest_file_id )
+        return;
+
+    /*
+     * Start to observe the VS-file from HS-mode. HGEIP reports a
+     * pending-and-enabled interrupt of the VS-file whether the vCPU runs or
+     * not, but once it is switched out hstatus.VGEIN no longer selects the
+     * file, so the interrupt isn't delivered to VS-mode. Setting the file's
+     * bit in HGEIE turns it into an SGEI instead, which lets Xen wake the
+     * vCPU up.
+     *
+     * An MSI is recorded in the VS-file's eip[] array until the guest claims
+     * it, and HGEIP isn't latched but reflects whether the file currently
+     * has a pending-and-enabled interrupt. Hence an interrupt which arrived
+     * before this point raises an SGEI as soon as the bit is set in HGEIE;
+     * nothing is lost in between.
+     */
+    csr_set(CSR_HGEIE, BIT(guest_file_id, UL));
+}
+
+void cf_check imsic_ctxt_switch_to(struct vcpu *n)
+{
+    unsigned int guest_file_id = vcpu_guest_file_id(n);
+
+    /* A s/w VS-file is never observed through HGEIP. */
+    if ( !guest_file_id )
+        return;
+
+    /*
+     * The vCPU is about to run, so hstatus.VGEIN delivers the VS-file's
+     * interrupts to it directly and there is nothing left for Xen to observe.
+     */
+    csr_clear(CSR_HGEIE, BIT(guest_file_id, UL));
+}
+
 /*
  * Map the physical IMSIC guest interrupt file (G-file) assigned to vCPU
  * into the domain's stage-2 guest-physical address space.
diff --git a/xen/arch/riscv/include/asm/aia.h b/xen/arch/riscv/include/asm/aia.h
index 8e4eb2f6b14e..6a05bdd8c236 100644
--- a/xen/arch/riscv/include/asm/aia.h
+++ b/xen/arch/riscv/include/asm/aia.h
@@ -12,4 +12,6 @@ void aia_init(void);
 unsigned int vgein_assign(struct vcpu *v);
 void vgein_release(struct vcpu *v, unsigned int vgein_id, unsigned int cpu);
 
+void hgei_interrupt(void);
+
 #endif /* RISCV_AIA_H */
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index c1d83b045895..08d56e590f88 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -115,6 +115,9 @@ unsigned int vcpu_guest_file_id(const struct vcpu *v);
 
 int vimsic_make_domu_dt_node(struct kernel_info *kinfo, unsigned int *phandle);
 
+void cf_check imsic_ctxt_switch_from(struct vcpu *p);
+void cf_check imsic_ctxt_switch_to(struct vcpu *n);
+
 int imsic_map_guest_file(struct vcpu *v, unsigned int vsfile_id);
 
 void imsic_vsfile_attach(struct vcpu *v);
diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
index 26467182de5f..3123e32adf8f 100644
--- a/xen/arch/riscv/traps.c
+++ b/xen/arch/riscv/traps.c
@@ -12,6 +12,7 @@
 #include <xen/sched.h>
 #include <xen/softirq.h>
 
+#include <asm/aia.h>
 #include <asm/cpufeature.h>
 #include <asm/emulate.h>
 #include <asm/extable.h>
@@ -274,6 +275,10 @@ void do_trap(struct cpu_user_regs *cpu_regs)
                 timer_interrupt();
                 break;
 
+            case IRQ_S_GEXT:
+                hgei_interrupt();
+                break;
+
             default:
                 intr_handled = false;
                 break;
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index 912c8ac4c763..e55c49480f47 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -678,6 +678,12 @@ static const struct mmio_handler_ops vaplic_mmio_ops = {
 static const struct vintc_ops vintc_ops = {
     .vcpu_init = vcpu_imsic_init,
     .vcpu_deinit = vcpu_imsic_deinit,
+    /*
+     * MSI delivery is the only supported mode, so the vAPLIC state to save
+     * and restore is always the IMSIC one.
+     */
+    .ctxt_switch_from = imsic_ctxt_switch_from,
+    .ctxt_switch_to = imsic_ctxt_switch_to,
 };
 
 int domain_vaplic_init(struct domain *d)
-- 
2.56.1


