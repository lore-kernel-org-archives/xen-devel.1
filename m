Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54942606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+c15uHu
Received: from list by lists.xenproject.org with outflank-mailman.1548281.1722613 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSX-0001pj-Nl; Thu, 24 Dec 2026 16:14:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548281.1722613; Thu, 24 Dec 2026 16:14:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSW-0001jR-Gw; Thu, 24 Dec 2026 16:14:28 +0000
Received: by outflank-mailman (input) for mailman id 1548281;
 Thu, 24 Dec 2026 16:14:10 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSD-0006H7-9l
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSC-00EYSn-LG
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:08 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b5-bab6-0a2a0a5309dd-0a2a450bc3b4-42
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:08 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d0-c87a-0a2a450b0019-d155da2abda3-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:08 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c59a1620ef2so477643666b.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:08 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:07 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128848; x=1798733648; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IePo17K+5k0no2Pk7sGPoS2HzKq01PT4S1kaF0rZ3Yc=;
        b=Z+c15uHubEKKmVpxDMp9KbAAV8IjYUa7eWK438eWA+9/h/OlfLo/r6tphON3Ap7gqv
         DnORKm2sXAyJDpeqU5yZisE/997H6ku3tMLmBDy1syB06DCEDSjrlxN/nT8oZrJtMBCT
         d292j42r2B9If8wnzZ/40ADOsFF1r+ARUSeBOZmLbwNxB2rKhct1niy2xpm+hbXXiNct
         h1N7tqZmTFKuL9LuUg8l4yhNo0FseZ+UwcuESZ6d1l3U5VJrip5zP4se9lFE5HJNqNFx
         85U1TWJTwzTWsPO4jOR1zZIeVA1THqzDFURHQpv13IdPGeQqLNnOn4ehLibWHvHs8nek
         PJDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128848; x=1798733648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IePo17K+5k0no2Pk7sGPoS2HzKq01PT4S1kaF0rZ3Yc=;
        b=LQiIS4D8JDm7Iq5WsoXY3UdAVVzR65t+lE7CgT7q0vVKo2/v5KyLoibW5C+cD8cIec
         7Q4aU3ELjQiNsDBGQVZMiiFNqP2hOXhBeFw1IzsNEU2qrkrDUpnVNQa88jLlkN4UUICv
         RjiMPIqi4Bw9mWEyWUlUK8gtdqSpS3XRYDXVaIxgyulbWI9GxWBXJpL2pKFBpiSKTHC3
         4ySjMQDPUbW1MjGlv8Ih5n0KJVuNLdZXk29tcZTM9UuanPvoMhA+aemWFZwpsauO6BPf
         GI1ZvVJzmOFbRMUXbJrq/D7uYqCosiAjU5uv4HjoPOWNF6Y2R3tauBaz+DHjjCgqkRlY
         1XPQ==
X-Gm-Message-State: AB4q+uFZIQvv0LGbgLYXHujnM3jllDVPWGLfyPRiRQoomn+esD5yacag
	mKPiEPIwOLL5MlBsMKuNmevTNGfe8+ZyMMAN4mKUDYoYXd/pOcGk+BU9aGnc8Q==
X-Gm-Gg: AZFdTZcFpDR137u5xS+fYuC7W8XDVBvqk+PBBb10FHNa9DECSagWsxk+JCE9+btFik6
	Go8RnzZTHWo37R3JEryeDpDlDcXXFoDy7y5yW/dSmug0S/URxCn5wlRFfG7MLB+aqti8YdgTh0+
	KpsY4Wb+u8Zs35oCMHbA3+O3Vzlk9JSiSOdcELYXnHfmltggT130h79Wt/8qa5iI+G76Y/qxuFl
	DPj5xvyjgJwQ0JSuMHqagR9Bvd/ULh38Ly1XaOa9MXQkK2kwVNWTDq5v5MRzcmiKLky+h79tfVZ
	qAIrVxpzyLsDcr/cybywuQ/vWn4bMyhBM88EzkM1g+EBXm5imQRi8K2eTCr2Z+SiuL6ArqZkZp7
	FRcKuNF2Zp3SQSep0n853xmp/ivJd3ctegBoI/B8Iuv5L7r81FAJWxA12HTKeMqfwc92qKnHW6u
	0iD16ujOKomdyNElY0/1iaciiSzUkRzndpvgLyX2tDEwgsh859zyOzcaQyunZP+PLRp86VK0kfR
	ROUcoz5yfCYO5Z7bN+68LNm7nSwAd+FqCmUHOE2DVpxopWO5yOeRKOC0TUZe5YCCbGR8H+SRTVV
	Wf8fG9pG1U5ppQwz89W7A7i8T2HpMCXQ5ITppRWuxG/ADCvyC5IcBuZQWdFtaXKmwRFpP7BMmIb
	qQo8Ci8z5fcYtHw==
X-Received: by 2002:a17:907:3e07:b0:c59:9fd6:4c7b with SMTP id a640c23a62f3a-c59ea8258c2mr606408666b.42.1798128847980;
        Thu, 24 Dec 2026 08:14:07 -0800 (PST)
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
Subject: [PATCH v5 30/39] xen/riscv: retarget interrupt producers to new IMSIC VS-file
Date: Thu, 24 Dec 2026 17:13:04 +0100
Message-ID: <6ad663e8412333a387986106dbee76f8020126fe.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798128848-6691264D-C65E266F/0/0
X-purgate-type: clean
X-purgate-size: 12229
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the first steps of migrating a vCPU to a different guest
interrupt file: take a new one on the vCPU's new pCPU with
imsic_vsfile_acquire(), which brings it to a clean state, maps it into
the guest's G-stage in place of the old one and records it in the
vCPU's IMSIC state. Then, if any interrupts at an APLIC are forwarded by
MSIs to the old interrupt file, reconfigure the APLIC to send them to
the new interrupt file.

Should no new file be taken, clear hstatus.VGEIN: the domain is
crashed, but the vCPU may still enter the guest, as nothing processes
softirqs on its way back to the guest yet, and the id of the old file
would name a file of the new pCPU's IMSIC.

Synchronize with the APLIC to ensure that no straggler MSIs will arrive
at the old interrupt file by running imsic_aplic_sync() on the pCPU
which owns that file, through the new imsic_call_on_cpu(): unlike the
new file, the old one belongs to another pCPU, which an IPI has to be
sent to.

The move maps the new file into the guest's G-stage, which takes the
p2m lock, and sends IPIs to the pCPU owning the old file, both of which
need IRQs enabled, while imsic_migrate_vcpu() is called with them
disabled. So do it in the new imsic_vsfile_move() and have
imsic_migrate_vcpu() enable IRQs around it, only when there is
something to move, which takes them to be disabled on entry, as an
ASSERT() checks. Enabling them is safe, as they are disabled there only
because traps from the guest are taken so. An interrupt taken meanwhile
can't change the hstatus, sepc and sstatus which the vCPU enters the
guest with, as they are restored from its saved registers, nor
deschedule the vCPU, as softirqs aren't processed from interrupt
context.

Only a h/w file of another pCPU is moved: imsic_vsfile_needs_move()
keeps imsic_vsfile_move() from being reached for any other, as an
ASSERT() there checks.

Keep the BUG_ON("unimplemented") placeholder at the end of
imsic_vsfile_move() to guard against silent incorrect behaviour or
unexpected panics in guest VMs until the move is fully implemented.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Once check_for_pcpu_work() processes pending softirqs after
vintc_enter_guest(), as done by "xen/riscv: drain pending softirqs
before returning to a guest" [1], a vCPU whose domain was crashed there
is descheduled instead of entering the guest.

[1] https://gitlab.com/xen-project/people/olkur/xen/-/commit/28f52451b8cc5f95b013aa2fb183885b0281c408
---
Changes in v5:
 - Clear hstatus.VGEIN when no new file could be taken, so that a vCPU
   of the crashed domain entering the guest doesn't reach a file of the
   new pCPU's IMSIC.
 - Say in the comment above imsic_migrate_vcpu() that it is called with
   IRQs disabled.
 - Rename from "xen/riscv: remap interrupts to new IMSIC VS-file", as
   suggested by Baptiste Le Duc: the patch retargets the interrupt
   producers, while the interrupt state is moved by later patches.
 - Follow the renaming of the parameter of imsic_migrate_vcpu() to curr.
 - Say in the commit message why enabling IRQs in imsic_migrate_vcpu() is
   safe.
---
Changes in v4:
 - Fold in "xen/riscv: prepare new IMSIC VS-file": with
   imsic_vsfile_acquire() already introduced by "xen/riscv: introduce
   IMSIC h/w interrupt file attaching to vcpu", taking and zeroing out
   the new file is a single call.
 - Move imsic_vsfile_acquire(), imsic_update_state(), the stubs of
   imsic_map_guest_file() and vgein_release() and the IOMMU TODO out of
   this patch, as they come with the attach now.
 - Move the file in the new imsic_vsfile_move(), which
   imsic_migrate_vcpu() runs with IRQs enabled, as imsic_migrate_vcpu()
   is now called with them disabled, by the vCPU itself on its way back
   to the guest.
 - Introduce imsic_call_on_cpu() here rather than in "xen/riscv:
   introduce IMSIC h/w interrupt file attaching to vcpu", as the old
   file is the first one to belong to another pCPU.
 - Don't panic() for a vCPU without a h/w file:
   imsic_vsfile_needs_move() keeps such a vCPU from being moved at all,
   so just ASSERT() it.
 - Update the commit message accordingly.
---
Changes in v3:
 - Update the commit message.
 - Move imsic_aplic_sync() and imsic_local_is_pending() to "xen/riscv:
   implement APLIC-IMSIC-hart sync barrier for vCPU migration" and only
   call the helper here.
 - compare old_vsfile_cpu against CPU_NONE instead of NR_CPUS.
 - Call vaplic_reconfigure_target() instead of aplic_reconfigure_target().
 - Update the comment at the start of the migration: at that point the new
   IMSIC VS-file is only being prepared, the interrupt producers are moved
   to it later.
 - Factor taking a h/w guest interrupt file (assign, zero out, map into
   G-stage and record in the per-vCPU IMSIC state) out of
   imsic_migrate_vcpu() into imsic_vsfile_acquire(), introduced here
   instead of in "xen/riscv: introduce IMSIC h/w interrupt file attaching
   to vcpu".
 - Crash the domain instead of BUG_ON()ing when no h/w guest interrupt
   file is free, and report which file could not be mapped.
 - Introduce the vgein_release() stub here, together with its first
   user: release the h/w guest interrupt file taken by
   imsic_vsfile_acquire() if mapping it into the guest fails. Drop the
   stray "\n" from its BUG_ON().
 - Clarify the comment ahead of imsic_vsfile_acquire() on why setting
   hstatus.VGEIN is left to the caller.
 - Implement imsic_update_state() here instead of leaving it a stub until
   "xen/riscv: introduce IMSIC h/w interrupt file attaching to vcpu": all
   it needs, vsfile_lock and CPU_NONE, is available already. The s/w
   IMSIC VS-file is recorded with vsfile_cpu == CPU_NONE rather than
   NR_CPUS.
 - Make imsic_update_state() static and drop its declaration from
   asm/imsic.h: imsic_vsfile_acquire() is its only user.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/imsic.c | 115 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 107 insertions(+), 8 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 56c31533eab6..02e8773175ab 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -591,7 +591,9 @@ int cf_check vcpu_imsic_init(struct vcpu *v)
 
 /*
  * Arguments of the imsic_vsfile_local_*() helpers, which work on a guest
- * interrupt file of the pCPU they run on.
+ * interrupt file of the pCPU they run on. Those run on another pCPU go
+ * through imsic_call_on_cpu(), which passes a single pointer, hence the
+ * arguments are bundled.
  */
 struct imsic_vsfile_data {
     /* Guest interrupt file to work on, i.e. the hstatus.VGEIN selecting it. */
@@ -631,6 +633,33 @@ static void imsic_vsfile_restore(const struct imsic_vsfile_ctx *ctx)
     csr_write(CSR_VSISELECT, ctx->vsiselect);
 }
 
+/*
+ * Execute func() on the pCPU which owns the IMSIC interrupt file func() is
+ * going to work with.
+ *
+ * An IMSIC VS-file is reachable only through hstatus.VGEIN of the hart the
+ * file belongs to, and a guest interrupt file index is meaningless on any
+ * other hart, so such work always has to be done by that very hart.
+ *
+ * The local case runs with IRQs disabled to provide func() with the same
+ * environment it is given when it is called from the function call IPI
+ * handler.
+ */
+static void imsic_call_on_cpu(unsigned int cpu, void (*func)(void *),
+                              struct imsic_vsfile_data *data)
+{
+    if ( cpu == smp_processor_id() )
+    {
+        unsigned long flags;
+
+        local_irq_save(flags);
+        func(data);
+        local_irq_restore(flags);
+    }
+    else
+        on_selected_cpus(cpumask_of(cpu), func, data, 1);
+}
+
 /*
  * Ensure that all the MSIs the APLIC has already generated for the hart this
  * runs on have really reached the hart's IMSIC.
@@ -643,7 +672,7 @@ static void imsic_vsfile_restore(const struct imsic_vsfile_ctx *ctx)
  * other hart, it has to be executed by the pCPU owning the interrupt file the
  * MSIs were being sent to.
  */
-static void __maybe_unused imsic_aplic_sync(void *unused)
+static void cf_check imsic_aplic_sync(void *unused)
 {
     imsic_local_eix_update(imsic_sync_id(&imsic_cfg), 1, true, false);
 
@@ -1125,7 +1154,8 @@ void imsic_vsfile_attach(struct vcpu *v)
  * imsic_migrate_vcpu(). A vCPU without a h/w file has none to move.
  *
  * No lock is needed: vsfile_cpu of a running vCPU is changed only by the vCPU
- * itself, when it acquires a file in imsic_vsfile_attach().
+ * itself, when it acquires a file in imsic_vsfile_attach() or
+ * imsic_migrate_vcpu().
  *
  * TODO: a s/w file, once supported, has to be moved too.
  */
@@ -1138,20 +1168,89 @@ static bool imsic_vsfile_needs_move(const struct vcpu *curr)
     return imsic_is_hw_vsfile(cpu) && cpu != smp_processor_id();
 }
 
+/*
+ * Move the h/w guest interrupt file of @v to the pCPU @v runs on, following
+ * "Migrating a virtual hart to a different guest interrupt file" in the AIA
+ * spec. Only called by imsic_migrate_vcpu(), see the requirements there.
+ */
+static void imsic_vsfile_move(struct vcpu *v)
+{
+    struct imsic_vsfile_data vsfile_data = {
+        .nr_eix = imsic_cfg.nr_eix,
+    };
+    struct vimsic_state *imsic_state = v->arch.vimsic_state;
+    unsigned long flags;
+    unsigned int old_vsfile_id;
+    unsigned int old_vsfile_cpu;
+
+    ASSERT(local_irq_is_enabled());
+    ASSERT(imsic_vsfile_needs_move(v));
+
+    read_lock_irqsave(&imsic_state->vsfile_lock, flags);
+    old_vsfile_id = imsic_state->guest_file_id;
+    old_vsfile_cpu = imsic_state->vsfile_cpu;
+    read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
+
+    /*
+     * At this point, all interrupt producers are still using the old IMSIC
+     * VS-file. Allocate and clear the new one before redirecting anything
+     * to it.
+     */
+
+    /* Zero-out, map and start to use the new IMSIC VS-file */
+    vsfile_data.hgei = imsic_vsfile_acquire(v);
+    if ( !vsfile_data.hgei )
+    {
+        imsic_vsfile_set_vgein(v, 0);
+        return;
+    }
+
+    /*
+     * If any interrupts at an APLIC are forwarded by MSIs to the old interrupt
+     * file, reconfigure the APLIC to send them to the new interrupt file.
+     */
+    vaplic_reconfigure_target(v);
+
+    /*
+     * Synchronizing interactions between a hart and the APLIC.
+     *
+     * The MSIs to be flushed are the ones still on their way to the old
+     * interrupt file, so the barrier has to be done by the pCPU which owns
+     * that file.
+     */
+    imsic_call_on_cpu(old_vsfile_cpu, imsic_aplic_sync, NULL);
+
+    /*
+     * At this point, all interrupt producers have been moved
+     * to the new IMSIC VS-file.
+     */
+
+    BUG_ON("unimplemented");
+}
+
 /*
  * Make the h/w guest interrupt file of @curr belong to the pCPU @curr runs on.
  *
- * Has to be called by @curr itself (see the ASSERT() below), right before it
- * enters the guest. The scheduler moves a vCPU to another pCPU only while
- * the vCPU is descheduled. While @curr is current, it can neither run
- * elsewhere nor be moved, which makes it the right moment to move its file.
+ * Has to be called by @curr itself, right before it enters the guest, hence
+ * with IRQs disabled (see the ASSERT()s below). The scheduler moves a vCPU
+ * to another pCPU only while the vCPU is descheduled. While @curr is current,
+ * it can neither run elsewhere nor be moved, which makes it the right
+ * moment to move its file.
  */
 void imsic_migrate_vcpu(struct vcpu *curr)
 {
     ASSERT(curr == current);
+    ASSERT(!local_irq_is_enabled());
 
     if ( !imsic_vsfile_needs_move(curr) )
         return;
 
-    BUG_ON("unimplemented");
+    /*
+     * The move maps the new file into the guest's G-stage, which takes the
+     * p2m lock, and sends IPIs to the pCPU owning the old file: both need
+     * IRQs enabled.
+     */
+    local_irq_enable();
+    imsic_vsfile_move(curr);
+    local_irq_disable();
 }
-- 
2.56.1


