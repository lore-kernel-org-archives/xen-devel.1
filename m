Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB85606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKLj6ZAN
Received: from list by lists.xenproject.org with outflank-mailman.1548269.1722569 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSL-0007Wq-JS; Thu, 24 Dec 2026 16:14:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548269.1722569; Thu, 24 Dec 2026 16:14:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSJ-0007P4-Gn; Thu, 24 Dec 2026 16:14:15 +0000
Received: by outflank-mailman (input) for mailman id 1548269;
 Thu, 24 Dec 2026 16:14:05 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglS8-0005Ug-SP
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS8-00EYON-7x
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:04 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44bf-bab6-0a2a0a5309dd-0a2a4507ca64-16
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:04 +0100
Received: from [209.85.218.45] (helo=mail-ej1-f45.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44cc-b4ea-0a2a45070019-d155da2da40d-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:04 +0100
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so569499866b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:04 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:03 -0800 (PST)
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
        bh=YRVtkumjCCE1PuIDq3N7UhJ7+/eJ+EYxuEeW5ohjpUM=;
        b=yKLj6ZAN3lnjtXlvKsLl3BNEsizcCjQUlJ33IXsoJEMNsjLP+Heldxjlqr5zAYSdQR
         k8w0kVP3+gxgsJ23MqaHdYt5BT5Oj+cK0SkIr7oewfQcyI2gDS1jXKRwPrIKJ9Sg5AqE
         /lxyNqKzcaErp02RUaZOonxiDXHfpEnFkErWsnkjcrGhdxRkHu/0Qkbin6XIwmptZGU/
         RlKseD3CBUU/nkfazWSBOP1tVJ12dQfWMlfpQ6MB7QOy9RLKoUasf0BuAYt/3knO77rF
         Y1LT1RVtfWakcBy3JiDEHgPuqInbZtY7ScQKu+07X6EaZFN/6OD4kloGnxvB6E9oo3/y
         AtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128844; x=1798733644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YRVtkumjCCE1PuIDq3N7UhJ7+/eJ+EYxuEeW5ohjpUM=;
        b=fr7rPuantLzrFKdJjpfOAzuGfTzgrfx7lrgJWHRDeDdhRqCouUk2ehTwHgWw+RcbWu
         fkB6MaDjiBWjuPY1fgudKlYuG+T1skP2MTujGJ49W7LffjQDn7rTw+mP2YZqripfx9cK
         n8vY8q0lHvDjY0iXbDwATJU8x9myhF9YE/yfB1q1dxel71M95x43b3ST9ITkoM58TvCb
         A5vkUzefRXiE98+jrv5bxFySOuw5LN2PABuVWcJ977g7UwwVdYRXoEFMhJjVd5KMWG9d
         Ds/9blZ29fFGTxbsOXJznhhkhnamfJszxK/TdJ4VTqC1hv+1e//f7NNkn0E/j5U9Ih2Q
         aw3A==
X-Gm-Message-State: AB4q+uES1CBso7H0N+un6VAiC9sXKAn7C0RjP92m6Sy1VLzYT3sO6aCW
	JosbZHYO+rUIugeYynMxJpUoEAwEmVhGd/cbZdy9wH/enGoqyZk11iSC1vI3NQ==
X-Gm-Gg: AZFdTZdEJiiN6J+5lB42dib6A8jC5wbjFW/KoJnP36oUqfsnpiRC7f/bg5XoKxcOF2P
	4/IynEzerGk2l+0avD2CfuKBxjQx9DgJ76FMN2Gs977UUd35QCpkdM53DFd7qjrPhya0itsvcIa
	oTfDbJnIfavZF69EsP7sr9hvRSy2bqvIneLlz3maOgVmQjG9Xstd7eFpgi/T63UFYazOGVuQgVn
	UQcWyAGrpRoVoxyrUtGQhHqzcBH+kypWcUN+tQpcdt4ZibBqJqBz5rcOk3KXtbWAJToubbL+FmE
	D1Cn2fPfITDWu1Mo2NzslJ2QuB4IQ1tQJsViXwMmBmOcTP0LLYrLKlUg7+hpT2DZHC4luPQHF3L
	gqdjZk0OGCOt166iwPXLus8uM5GHmH229wk1M6WeOKJ2RKKvO2eop0dide0nf5WSTqOytt1GaLd
	lyJw6ouTD8clcp6/NshwlCcE3IYs2qqbWNMDqCCOwaeP8A7wOXEJSoZ8XC25WrMo5+06bo3jDPo
	yL95hoR0p6c8HePSqAX8ffmYYg/Xl1TP/yYWMDxBejHpvBJfKDsexOgcrBWjLRdE9EtpAYjjC+W
	FvJ5fvvbVprGEjhyu4xWTtFllgCxZPbSdsE8PxNCSYLX5MAfjC5QZcd/69BfAaiF86YvROsWxyG
	9DZdmOg27WPUZ3Zl2hwmNuxiOA7rCBmW8FmQ=
X-Received: by 2002:a17:906:c142:b0:c52:6c3a:58f2 with SMTP id a640c23a62f3a-c59ea7be753mr678728966b.7.1798128843458;
        Thu, 24 Dec 2026 08:14:03 -0800 (PST)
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
Subject: [PATCH v5 25/39] xen/riscv: introduce IMSIC h/w interrupt file attaching to vcpu
Date: Thu, 24 Dec 2026 17:12:59 +0100
Message-ID: <a06a718a515fc17e533b13cfff1d4228473fcfd1.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798128844-A7AD0AE4-5DF18097/0/0
X-purgate-type: clean
X-purgate-size: 19369
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce imsic_vsfile_attach() to give a vCPU a working guest
interrupt file.

A guest (VS) interrupt file has to be backed by one of the hardware
guest interrupt files of the pCPU the vCPU runs on, so that pCPU has to
be known first. arch_vcpu_create() is therefore not a suitable place:
the pCPU assigned to a vCPU can still change before the vCPU is first
scheduled, which would mean taking another file and remapping the
guest's IMSIC page to it. Call imsic_vsfile_attach() from
continue_new_vcpu() instead, i.e. when the vCPU is scheduled for the
first time; as that isn't an __init context, neither is
imsic_vsfile_attach().

imsic_vsfile_acquire() assigns the file with vgein_assign(), clears it,
maps it into the guest's G-stage and records it in the vCPU's IMSIC
state. The clearing is needed as the file may still hold the state of
its previous owner, and has to be done by the hart the file belongs to,
as an IMSIC VS-file is reachable only through that hart's hstatus.VGEIN.
A vCPU gets its file on the pCPU it runs on, so imsic_vsfile_local_clear()
is called directly, with IRQs disabled for the time hstatus.VGEIN selects
the file.

imsic_vsfile_local_clear() clears the EIx groups covering all the
identities of a guest interrupt file. The riscv,num-guest-ids property
may give such a file more identities than an S-file has, so the number
of groups, imsic_cfg.nr_eix, is computed from it rather than from
riscv,num-ids, after checking it against the limits of the AIA spec, as
it decides how many EIx registers are accessed.

A vCPU which can't be given a h/w guest interrupt file crashes its
domain, as s/w guest interrupt files aren't supported yet. If the file
can't be mapped into the guest, the guest external interrupt number
taken for it is released again rather than leaked.

imsic_update_state() records the vCPU's guest interrupt file id together
with the pCPU owning the file. The two are read as a pair, so they are
updated under vsfile_lock as a single unit.

The relevant translation tables at all IOMMUs would also have to be
updated, so that MSIs which devices send to the vCPU's interrupt file at
its guest-physical address reach the h/w guest interrupt file backing
it, but that is skipped for now as there is no IOMMU support for RISC-V.

The guest may program the vAPLIC target register of a h/w source for a
vCPU which hasn't run yet. That vCPU has no h/w guest interrupt file
yet, so there is nothing to point the h/w target register at, and
vaplic_target_write() only stores the value. Hence imsic_vsfile_attach()
calls vaplic_reconfigure_target(), which writes the stored value to the
h/w APLIC, pointing it at the newly acquired file.

The vCPU has never run at that point, so the freshly acquired and zeroed
file is all the interrupt state it has, and hstatus.VGEIN can be pointed
at it right away.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
The switch of hstatus.VGEIN to the file, and the restoring of hstatus
and vsiselect of the vCPU running on the pCPU afterwards, are done by
imsic_vsfile_select() and imsic_vsfile_restore(). Their only user is
imsic_vsfile_local_clear() for now, but the vCPU migration patches
which follow need the same around their own accesses to an IMSIC
VS-file, so it is kept in one place rather than open-coded in each.

Changes in v5:
 - Use imsic_is_hw_vsfile() instead of open-coding the check of
   vsfile_cpu.
 - Say in the comment above vaplic_hw_target_write() that
   imsic_vsfile_attach() rewrites the target once the vCPU is given a
   file.
 - Introduce IMSIC_EIX_GROUP_BITS and use it instead of 64 for the
   number of interrupt identities an EIx group covers, and drop "64-bit"
   from the comments on EIx groups.
 - Drop the reference to imsic_eix_check() from the comment above
   imsic_eix_write64().
 - s/a IMSIC/an IMSIC/ in a comment.
 - Rename imsic_vsfile_deselect() to imsic_vsfile_restore(): what was
   selected before is selected again, rather than nothing.
 - Reword the comment ahead of the ASSERT() in imsic_vsfile_acquire().
 - Compute imsic_cfg.nr_eix from the number of identities of a guest
   interrupt file rather than of an S-file, and check that number against
   the limits of the AIA spec.
---
Changes in v4:
 - s/HSTATUS.VGEIN/hstatus.VGEIN/ in a comment.
 - Reword the commit message paragraph on reconfiguring the vAPLIC
   target registers on the first attach.
 - Move ahead of the vCPU migration patches, so that the attach no longer
   has to be fitted into the finished migration code: imsic_vsfile_move()
   and its first_attach argument are gone, and imsic_vsfile_attach() is
   a plain sequence of its own.
 - Take over imsic_vsfile_acquire() and imsic_update_state() from
   "xen/riscv: remap interrupts to new IMSIC VS-file", and the clearing of
   the file, together with the helpers it needs, from "xen/riscv: prepare
   new IMSIC VS-file", which is gone. They come with the changes made to
   them in v4: imsic_eix_check() and imsic_vs_csr_write() used directly
   instead of the switchcase expansion pyramid, and the switch of
   hstatus.VGEIN factored out into imsic_vsfile_select() and
   imsic_vsfile_deselect().
 - Move the IOMMU TODO into imsic_vsfile_acquire(), next to the G-stage
   mapping it is the counterpart of.
 - Introduce imsic_vsfile_set_vgein(), to be shared with
   imsic_migrate_vcpu().
 - Clear the file with a direct call: the file is taken on the pCPU the
   vCPU runs on, so imsic_call_on_cpu() is left to "xen/riscv: remap
   interrupts to new IMSIC VS-file", which first needs another pCPU.
   Give imsic_vsfile_local_clear() a typed pointer, drop its cf_check.
---
Changes in v3:
 - imsic_update_state() is now implemented by "xen/riscv: remap
   interrupts to new IMSIC VS-file".
 - Share the code of imsic_vsfile_attach() and imsic_migrate_vcpu() in
   imsic_vsfile_move(), whose first_attach argument skips the part moving
   state out of the old file.
 - Call vaplic_reconfigure_target() on the first attach as well, so that
   vAPLIC targets the guest wrote for the vCPU before it got its file reach
   the h/w.
 - Replace panic() for a vCPU left without a h/w file by domain_crash():
   it can only happen to a vCPU whose first imsic_vsfile_acquire() failed
   and crashed its domain, and such a vCPU can still be migrated.
 - imsic_vsfile_acquire(), together with the vgein_release() on a
   mapping failure, is now introduced by "xen/riscv: remap interrupts to
   new IMSIC VS-file", without the cpu argument (the file is always
   taken on v->processor).
 - Include asm/imsic.h for imsic_vsfile_attach().
 - Drop imsic_nr_eix() in favour of imsic_cfg.nr_eix.
 - Drop vcpu_set_vgein(): with the code shared in imsic_vsfile_move(),
   hstatus.VGEIN is updated in one place only.
 - Rework the commit message: drop the stale vcpu_aia_init() name and
   the claim that the IMSIC state has no concurrent readers yet.
---
Changes in v2:
 - Update vcpu_aia_init() to catch sw interrupt file and update some
   debug messages in it.
 - Add vgein_release() if IMSIC h/w mapping failed.
 - imsic_update_state(): store v->processor rather than
   cpuid_to_hartid(), as ->vsfile_cpu is consumed as a Xen CPU id
   (aplic_hart_field(), cpumask_of()) and its NR_CPUS sentinel lives in
   that numbering space.
 - Drop parentheses around guest_file_id ? ... in imsic_update_state().
 - Rename vcpu_aia_init to imsic_vsfile_attach() and move the code to
   imsic.c.
---
---
 xen/arch/riscv/domain.c            |   3 +
 xen/arch/riscv/imsic.c             | 229 +++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/imsic.h |  16 ++
 xen/arch/riscv/vaplic.c            |   3 +-
 4 files changed, 250 insertions(+), 1 deletion(-)

diff --git a/xen/arch/riscv/domain.c b/xen/arch/riscv/domain.c
index 54223e328a72..4f5ac6ffa430 100644
--- a/xen/arch/riscv/domain.c
+++ b/xen/arch/riscv/domain.c
@@ -12,6 +12,7 @@
 #include <asm/cpufeature.h>
 #include <asm/csr.h>
 #include <asm/current.h>
+#include <asm/imsic.h>
 #include <asm/intc.h>
 #include <asm/mmio.h>
 #include <asm/riscv_encoding.h>
@@ -266,6 +267,8 @@ static void continue_new_vcpu(struct vcpu *prev)
 
     vcpu_set_vsxl(current);
 
+    imsic_vsfile_attach(current);
+
     /*
      * return_to_new_vcpu() sets up hstatus.SPV, sstatus.SPP and sepc so
      * that sret enters the guest in VS-mode. A trap taken in HS-mode
diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 48f6c794573f..0b27a63b39c3 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -25,8 +25,10 @@
 #include <xen/spinlock.h>
 #include <xen/xvmalloc.h>
 
+#include <asm/aia.h>
 #include <asm/imsic.h>
 #include <asm/p2m.h>
+#include <asm/vaplic.h>
 
 /*
  * Limits of the riscv,imsics DT properties, bounded by the width of the
@@ -87,11 +89,51 @@ do {                            \
     csr_clear(CSR_SIREG, v);    \
 } while (0)
 
+#define imsic_vs_csr_write(c, v)    \
+do {                                \
+    csr_write(CSR_VSISELECT, c);    \
+    csr_write(CSR_VSIREG, v);       \
+} while (0)
+
+/*
+ * On RV64 an EIx group is the even-numbered register alone, whereas on
+ * RV32 it is split into the even-numbered (low half) and the following
+ * odd-numbered (high half) register. ireg names the first, even-numbered
+ * register of such a group, among eip0..eip63 or eie0..eie63.
+ */
+static void imsic_eix_check(unsigned int ireg)
+{
+    ASSERT(!(ireg & 1));
+    ASSERT((ireg >= IMSIC_EIP0 && ireg < IMSIC_EIP0 + 64) ||
+           (ireg >= IMSIC_EIE0 && ireg < IMSIC_EIE0 + 64));
+}
+
+/* Write a whole EIx group. */
+static void imsic_eix_write64(unsigned int ireg, uint64_t val)
+{
+    imsic_eix_check(ireg);
+    imsic_vs_csr_write(ireg, val);
+    if ( IS_ENABLED(CONFIG_RISCV_32) )
+        imsic_vs_csr_write(ireg + 1, val >> 32);
+}
+
 unsigned int vcpu_guest_file_id(const struct vcpu *v)
 {
     return ACCESS_ONCE(v->arch.vimsic_state->guest_file_id);
 }
 
+static void imsic_update_state(struct vcpu *v, unsigned int guest_file_id)
+{
+    unsigned long flags;
+    struct vimsic_state *vimsic_state = v->arch.vimsic_state;
+    unsigned int cpu = guest_file_id ? v->processor : CPU_NONE;
+
+    write_lock_irqsave(&vimsic_state->vsfile_lock, flags);
+    vimsic_state->guest_file_id = guest_file_id;
+    vimsic_state->vsfile_cpu = cpu;
+    write_unlock_irqrestore(&vimsic_state->vsfile_lock, flags);
+}
+
 void __init imsic_ids_local_delivery(bool enable)
 {
     if ( enable )
@@ -349,8 +391,18 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
     if ( !dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
         tmp = imsic_cfg.nr_ids;
 
+    if ( (tmp < IMSIC_MIN_ID) || (tmp > IMSIC_MAX_ID) )
+    {
+        printk(XENLOG_ERR
+               "%s: invalid number of guest interrupt identities\n",
+               node->name);
+        return -ENOENT;
+    }
+
     guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
 
+    imsic_cfg.nr_eix = DIV_ROUND_UP(tmp + 1, IMSIC_EIX_GROUP_BITS);
+
     /* Compute base address */
     *nr_mmios = 0;
     rc = dt_device_get_address(node, *nr_mmios, &base_addr, NULL);
@@ -469,6 +521,77 @@ int cf_check vcpu_imsic_init(struct vcpu *v)
     return 0;
 }
 
+/*
+ * Arguments of the imsic_vsfile_local_*() helpers, which work on a guest
+ * interrupt file of the pCPU they run on.
+ */
+struct imsic_vsfile_data {
+    /* Guest interrupt file to work on, i.e. the hstatus.VGEIN selecting it. */
+    unsigned int hgei;
+    /* Number of EIx groups to cover, see imsic_cfg.nr_eix. */
+    unsigned int nr_eix;
+};
+
+/* The state of this hart imsic_vsfile_select() changes. */
+struct imsic_vsfile_ctx {
+    unsigned long hstatus;
+    unsigned long vsiselect;
+};
+
+/*
+ * vsiselect/vsireg only reach the guest interrupt file selected by
+ * hstatus.VGEIN, so point VGEIN at file @hgei of this hart for the accesses
+ * which follow. hstatus and vsiselect hold the state of the vCPU running on
+ * this pCPU: save them into @ctx, for imsic_vsfile_restore() to put back.
+ */
+static void imsic_vsfile_select(unsigned int hgei,
+                                struct imsic_vsfile_ctx *ctx)
+{
+    unsigned long hstatus;
+
+    ctx->vsiselect = csr_read(CSR_VSISELECT);
+    ctx->hstatus = csr_read(CSR_HSTATUS);
+
+    hstatus = ctx->hstatus & ~HSTATUS_VGEIN;
+    hstatus |= MASK_INSR(hgei, HSTATUS_VGEIN);
+    csr_write(CSR_HSTATUS, hstatus);
+}
+
+static void imsic_vsfile_restore(const struct imsic_vsfile_ctx *ctx)
+{
+    csr_write(CSR_HSTATUS, ctx->hstatus);
+    csr_write(CSR_VSISELECT, ctx->vsiselect);
+}
+
+static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
+{
+    unsigned int i;
+    struct imsic_vsfile_ctx ctx;
+    unsigned long flags;
+
+    /* We can only zero-out if we have an IMSIC VS-file */
+    if ( !idata->hgei )
+        return;
+
+    /* Nothing on this pCPU is to run with the file selected meanwhile. */
+    local_irq_save(flags);
+
+    imsic_vsfile_select(idata->hgei, &ctx);
+
+    imsic_vs_csr_write(IMSIC_EIDELIVERY, 0);
+    imsic_vs_csr_write(IMSIC_EITHRESHOLD, 0);
+
+    for ( i = 0; i < idata->nr_eix; i++ )
+    {
+        imsic_eix_write64(IMSIC_EIP0 + i * 2, 0);
+        imsic_eix_write64(IMSIC_EIE0 + i * 2, 0);
+    }
+
+    imsic_vsfile_restore(&ctx);
+
+    local_irq_restore(flags);
+}
+
 void cf_check vcpu_imsic_deinit(struct vcpu *v)
 {
     XVFREE(v->arch.vimsic_state);
@@ -790,3 +913,109 @@ int __init vimsic_make_domu_dt_node(struct kernel_info *kinfo,
 
     return fdt_end_node(fdt);
 }
+
+/*
+ * Take a h/w guest interrupt file on the pCPU @v runs on and make it the
+ * vCPU's one.
+ *
+ * hstatus.VGEIN is deliberately left alone: it must only point at a file
+ * which already holds the vCPU's interrupt state, and the file taken here is
+ * zeroed, which is all the state only a vCPU which hasn't run yet has. Hence
+ * it is up to the caller to set hstatus.VGEIN at the right moment, see
+ * imsic_vsfile_set_vgein().
+ *
+ * Returns the id of the file, or 0, with the domain crashed, if none could be
+ * taken.
+ */
+static unsigned int imsic_vsfile_acquire(struct vcpu *v)
+{
+    unsigned int cpu = v->processor;
+    struct imsic_vsfile_data vsfile_data = { .nr_eix = imsic_cfg.nr_eix };
+    unsigned int vsfile_id;
+    int rc;
+
+    /* @v's file is cleared below through the CSRs of this pCPU. */
+    ASSERT(cpu == smp_processor_id());
+
+    vsfile_id = vgein_assign(v);
+    if ( !vsfile_id )
+    {
+        /*
+         * vgein_assign() returns 0 when no free h/w guest interrupt file is
+         * available. s/w guest interrupt files aren't supported yet, so such
+         * a vCPU can't be run.
+         */
+        domain_crash(v->domain,
+                     "%pv: no free h/w guest interrupt file on CPU%u\n",
+                     v, cpu);
+        return 0;
+    }
+
+    vsfile_data.hgei = vsfile_id;
+
+    /* The file could still hold the state of its previous owner */
+    imsic_vsfile_local_clear(&vsfile_data);
+
+    rc = imsic_map_guest_file(v, vsfile_id);
+    if ( rc )
+    {
+        vgein_release(v, vsfile_id, cpu);
+
+        /* Can't continue w/o correctly mapped IMSIC interrupt file */
+        domain_crash(v->domain,
+                     "%pv: failed to map h/w guest interrupt file %u: %d\n",
+                     v, vsfile_id, rc);
+        return 0;
+    }
+
+    /*
+     * TODO: Modify the relevant translation tables at all IOMMUs so that MSIs
+     *       for this virtual interrupt file are sent to this physical one.
+     */
+    if ( iommu_enabled )
+        printk_once("IMSIC: IOMMU MSI retargeting is not implemented\n");
+
+    imsic_update_state(v, vsfile_id);
+
+    return vsfile_id;
+}
+
+/* Make guest interrupt file @hgei the source of @v's VS-level interrupts. */
+static void imsic_vsfile_set_vgein(struct vcpu *v, unsigned int hgei)
+{
+    struct cpu_user_regs *regs = vcpu_guest_cpu_user_regs(v);
+
+    regs->hstatus &= ~HSTATUS_VGEIN;
+    regs->hstatus |= MASK_INSR(hgei, HSTATUS_VGEIN);
+}
+
+/*
+ * Give a vCPU which is about to run for the first time its first h/w guest
+ * interrupt file, on the pCPU it runs on.
+ */
+void imsic_vsfile_attach(struct vcpu *v)
+{
+    unsigned int hgei;
+
+    if ( !aia_usable() )
+        return;
+
+    ASSERT(!imsic_is_hw_vsfile(v->arch.vimsic_state->vsfile_cpu));
+
+    /* Zero-out, map and start to use the IMSIC VS-file */
+    hgei = imsic_vsfile_acquire(v);
+    if ( !hgei )
+        return;
+
+    /*
+     * A target the guest has programmed for the vCPU so far reached only the
+     * stored copy, as there was no file to point the h/w register at.
+     */
+    vaplic_reconfigure_target(v);
+
+    /*
+     * The vCPU has never run yet, so the just zeroed out file is all the
+     * interrupt state it has and hstatus.VGEIN can be pointed at it at once.
+     */
+    imsic_vsfile_set_vgein(v, hgei);
+}
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index d619a5bb1280..c1d83b045895 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -31,6 +31,12 @@
 
 #define IMSIC_EIE0              0xC0
 
+/*
+ * Number of interrupt identities an EIx group covers: a single eipX/eieX
+ * register on RV64, an even/odd pair of them on RV32.
+ */
+#define IMSIC_EIX_GROUP_BITS    64
+
 struct imsic_msi {
     paddr_t base_addr;
     unsigned long offset;
@@ -55,6 +61,14 @@ struct imsic_config {
     /* Number off interrupt identities */
     unsigned int nr_ids;
 
+    /*
+     * Number of EIx groups needed to cover all the interrupt identities of a
+     * guest interrupt file, which are 0 (never valid, but it still occupies a
+     * bit) up to and including the number of identities such a file
+     * implements.
+     */
+    unsigned int nr_eix;
+
     /* MSI */
     const struct imsic_msi *msi;
 
@@ -103,4 +117,6 @@ int vimsic_make_domu_dt_node(struct kernel_info *kinfo, unsigned int *phandle);
 
 int imsic_map_guest_file(struct vcpu *v, unsigned int vsfile_id);
 
+void imsic_vsfile_attach(struct vcpu *v);
+
 #endif /* RISCV_IMSIC_H */
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index be87141d0780..912c8ac4c763 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -136,7 +136,8 @@ static uint32_t vaplic_target_read(const struct domain *d, unsigned int irqn)
  * With no vCPU named by @target, or no h/w guest interrupt file of it to point
  * the register at, the register gets the dummy target rather than keeping
  * whatever it held, which could name an interrupt file of Xen or of another
- * domain.
+ * domain. Once the vCPU is given a file, imsic_vsfile_attach() rewrites it,
+ * through vaplic_reconfigure_target().
  */
 static void vaplic_hw_target_write(const struct domain *d, unsigned int irqn,
                                    uint32_t target)
-- 
2.56.1


