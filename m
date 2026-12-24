Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4330E606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX5ZRhdl
Received: from list by lists.xenproject.org with outflank-mailman.1548274.1722597 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSU-00014q-Ci; Thu, 24 Dec 2026 16:14:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548274.1722597; Thu, 24 Dec 2026 16:14:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglST-00010L-1o; Thu, 24 Dec 2026 16:14:25 +0000
Received: by outflank-mailman (input) for mailman id 1548274;
 Thu, 24 Dec 2026 16:14:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSB-0005us-FS
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSA-00AOIO-Qg
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:06 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b4-2eae-0a2a0a5409dd-0a2a4503b2b8-18
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:06 +0100
Received: from [209.85.218.44] (helo=mail-ej1-f44.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44ce-b64b-0a2a45030019-d155da2cec46-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:06 +0100
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so428273766b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:06 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:05 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128846; x=1798733646; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFts81yVcyJYNV+Hz+LIPngHufqXcsV+5RD6QxY8ESU=;
        b=EX5ZRhdlObOYsNPF+weHtZ7TqEYa+e/T0Hi8oB9mZBO/sUtGeqzRr354aDWxhw7oNv
         4E9/p1kuwHsL3cFp4+UN8Bjr4RajDM5a4U1A5w7jSop7ASs4Q5TPPtU4kRYVRPr5AFzL
         sRHB/Bf2LFNuWAOcVmkZwpnjaktezV5rgC+DujdHZt+6ih3Vj06d/qVu/akOjNtW5PQq
         IvHn+Wl8PFthvoiEFGRQSNXiHYe7y3aVXa22hNrRefPn2CvjhFz3dB3CSueWhUnuGi6P
         JnMLiNRzyYa/E/fIE72UAQybhtXCup3CQewS1W4iAdr6sCTjn2WVMgVmt/UCGYfZEAkz
         8kBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128846; x=1798733646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFts81yVcyJYNV+Hz+LIPngHufqXcsV+5RD6QxY8ESU=;
        b=sPAGBng9/d6hJxzwijrHUv8/80gYSBw5VtgC+ioR5Uuy4jnk+PajDpuKKzN/FE+pSK
         SRkNSkXdJ0JiDQyStsYNCnvgn3yuM7LgwgKUUPlIj4U5GnrGe6cMefcy3rPLP0A+3jQx
         wKXA41gN/T4zpLlJha6p9dinHL5VtrRMAADUalNpzYK7lqjXffM5UWGbWgi29IzRQfI3
         y5/wZ56EPS9ewqZCUlQgCk9E2QTBdzMoDTh2Addq4/iS4pdiQyn0ZSaQrs69ksJASDdu
         kB/TEsIg4btS/2nx27qO9uNE10B9En4SKs9pfW2wYnpg03d/+sMqAoAEiHxulEHcFqCr
         1Xmg==
X-Gm-Message-State: AB4q+uHJgd5xBgZwtbD1Wa6URGtynkv8xGu2AvLle/HQeOHP5pWsT3G7
	86eKoeE9lcvIRI4B/43XDrATdF0sNixw6PRyigG/ek4/YAcvtPirT/vB5IcTFg==
X-Gm-Gg: AZFdTZeAL8HiNiVdeIs9kQ75KiP3qtJTEdtVRvjfEvrCg9R/4n8eYzmK4DMEGkerU/9
	5MAyJBQOn5mLTynHs5N0VgCOT2peb4Gu3aPzufF+WaQwIgBADq5mft1Nx+UqqGAGh//uX8dVm20
	9VAac6GUk6Ea4bRFcGecw2ndznLPXGhh9M9LSHHGt6mIGbblMUF5XDHxSgyGNE6atuMzrPueYqr
	8WqGqnOiyIrLaL6lBf94QFhnu7z5vZAlE6fxlUj4+mI5KXXpfEaNOYxJS5f/5KyRFVlvpltnBAP
	Lk+KAqSvSINLbOaQ9GUKL55tYK9w65z+JhF74TYg7eYDozmO1bKABTRHl33D6ueNQyT5EOAUG46
	yjfM3EyKR0kgJRAy3qi+x16Is/KoQOOwP141VngVpDImHGyGolbN53XVmE8ZKqMVi5elDkpU1ZJ
	apWMHKoyPlJee1CWperB0gqEV2ctQrSHCnp+OyrDn8qfaG7pXkfFdoQlJ5QQ2eO2gqMALWMIEa/
	GXrvVNt4OmFo557fECN5xFruwqFcUqZjhk/2xDKRI1ZPN4gXdOiGXi3LE5QrSVF5UAxhRt3obO3
	4TcZYLfHGp6UO9q0nrePAmn5SGmPIFf4w+3/SzYgW48t53g40foj1ig6+S0wPhlm147dbmsD3/k
	DHz2ownL7HAVczw==
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr568930766b.42.1798128846183;
        Thu, 24 Dec 2026 08:14:06 -0800 (PST)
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
Subject: [PATCH v5 28/39] xen/riscv: implement APLIC-IMSIC-hart sync barrier for vCPU migration
Date: Thu, 24 Dec 2026 17:13:02 +0100
Message-ID: <cf3867f3aa73397384976103f5706572bf544025.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1798128846-CFB5087D-B2BC2261/0/0
X-purgate-type: clean
X-purgate-size: 12309
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a vCPU is moved to a different guest interrupt file, MSIs that the
APLIC has already sent towards the old file may still be in flight. They
must land before the old file's state is saved and the switch is done,
otherwise they would be lost.

To wait for them, use the APLIC's genmsi register. Writing it makes the
APLIC itself send an MSI (an "extempore" MSI) with a given interrupt
identity to a given hart. genmsi can only target the hart's hypervisor-
level interrupt file, not a guest one, but the AIA spec guarantees that
all MSIs previously sent by the same APLIC to the same hart become
visible at the hart's IMSIC before the extempore MSI does. So once the
extempore MSI has been delivered, no older MSI from this APLIC to the
hart can still be in flight, whichever interrupt file it targets.

genmsi's Busy bit clearing only tells that the APLIC has sent the
extempore MSI, not that it has arrived, so the sequence described in the
AIA spec under "Synchronizing interactions between a hart and the APLIC"
is split in two. aplic_genmsi_barrier() does the APLIC side, while
imsic_aplic_sync() does the hart side: it clears the pending bit of the
reserved identity before the genmsi write and spins on it afterwards,
which is what tells that the extempore MSI, and hence every older MSI
from this APLIC to this hart, has really arrived. Keeping the hart side
in imsic.c leaves the APLIC code free of the IMSIC local CSR accessors.

The last interrupt identity (nr_ids) is reserved for this purpose. As
Xen gives each APLIC source the EIID equal to its number, the sources
from nr_ids on are left unused, so that none of them can satisfy the
barrier early.

Migration doesn't use the barrier at this stage, so imsic_aplic_sync()
is marked __maybe_unused for now.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Use imsic_eix_isel() in imsic_local_is_pending().
 - Reword the comments on the identities usable by the barrier, on the
   barrier targeting the hart's supervisor-level interrupt file, and on
   the fence before the write to genmsi.
---
Changes in v4:
 - Order the pending bit clear before the genmsi write with
   RISCV_FENCE(o, o).
 - Replace the sync_id field of struct imsic_config with imsic_sync_id(),
   as it always equals nr_ids.
 - Limit the APLIC sources Xen uses to the identities below the reserved
   ones, as told by the new imsic_nr_free_ids(), and turn the sync_id
   check in imsic_irq_enable() into an ASSERT().
 - Mark imsic_aplic_sync() __maybe_unused rather than referencing it
   from imsic_migrate_vcpu(), which now comes after this patch.
---
Changes in v3:
 - Rename from "xen/riscv: implement APLIC-hart sync barrier for vCPU
   migration", as the barrier waits for the MSIs to reach the hart's IMSIC.
 - Re-word the commit message, describing in it how the sequence is split
   between aplic_genmsi_barrier() and imsic_aplic_sync().
 - Move imsic_aplic_sync(), imsic_local_is_pending() and imsic_csr_read()
   here from "xen/riscv: remap interrupts to new IMSIC VS-file", so that
   both halves of the synchronization sequence are introduced together.
 - s/aplic_hart_field/aplic_hart_index/ following the rename of the helper
   in "xen/riscv: implement virtual APLIC MMIO emulation".
 - Drop masking of sync_id with APLIC_TARGET_EIID, which could silently
   chop off bits; instead add BUILD_BUG_ON() and ASSERT() to make it
   explicit that sync_id always fits into the EIID field.
 - Drop the redundant parentheses around the macro argument in
   imsic_csr_read().
 - Use unsigned int for isel in imsic_local_is_pending() and drop the
   redundant !! as the function returns bool.
 - Rename the unused argument of imsic_aplic_sync() to unused.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/aplic.c             | 51 ++++++++++++++++++++++++++++++
 xen/arch/riscv/imsic.c             | 48 ++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/aplic.h |  3 ++
 xen/arch/riscv/include/asm/imsic.h | 23 ++++++++++++++
 4 files changed, 125 insertions(+)

diff --git a/xen/arch/riscv/aplic.c b/xen/arch/riscv/aplic.c
index 641f98047246..c2120ab40e2d 100644
--- a/xen/arch/riscv/aplic.c
+++ b/xen/arch/riscv/aplic.c
@@ -27,7 +27,9 @@
 #include <asm/imsic.h>
 #include <asm/intc.h>
 #include <asm/io.h>
+#include <asm/processor.h>
 #include <asm/riscv_encoding.h>
+#include <asm/smp.h>
 
 static struct aplic_priv aplic = {
     .lock = SPIN_LOCK_UNLOCKED,
@@ -198,6 +200,37 @@ void aplic_hw_write_reg(unsigned int offset, uint32_t value)
     spin_unlock_irqrestore(&aplic.lock, flags);
 }
 
+/*
+ * As needed, synchronize with all IOMMUs and APLICs to ensure that no
+ * straggler MSIs will arrive at the old interrupt file after this step.
+ */
+void aplic_genmsi_barrier(void)
+{
+    const struct imsic_config *imsic = imsic_get_config();
+    unsigned int cpu = smp_processor_id();
+    unsigned long flags;
+    uint32_t val;
+
+    /*
+     * imsic_sync_id() is nr_ids, which imsic_parse_node() limits to
+     * IMSIC_MAX_ID, so it always fits into the EIID field.
+     */
+    BUILD_BUG_ON(IMSIC_MAX_ID > MASK_EXTR(~0U, APLIC_TARGET_EIID));
+    ASSERT(imsic_sync_id(imsic) <= IMSIC_MAX_ID);
+
+    val = MASK_INSR(aplic_hart_index(cpu), APLIC_TARGET_HART_IDX) |
+          imsic_sync_id(imsic);
+
+    spin_lock_irqsave(&aplic.lock, flags);
+
+    writel(val, &aplic.regs->genmsi);
+
+    while ( readl(&aplic.regs->genmsi) & APLIC_GENMSI_BUSY )
+        cpu_relax();
+
+    spin_unlock_irqrestore(&aplic.lock, flags);
+}
+
 static void __init aplic_init_hw_interrupts(void)
 {
     unsigned int i;
@@ -228,6 +261,7 @@ static int __init cf_check aplic_init(void)
     uint64_t size, paddr;
     const struct dt_device_node *imsic_node;
     const struct dt_device_node *node = aplic_info.node;
+    const struct imsic_config *imsic;
     int rc;
 
     /* Check for associated imsic node */
@@ -252,6 +286,23 @@ static int __init cf_check aplic_init(void)
         panic("%s: failed to get number of interrupt sources\n",
               node->full_name);
 
+    /*
+     * Xen drives the APLIC in MSI delivery mode only, mapping each source 1:1
+     * to an interrupt identity of its own IMSIC interrupt file: source i is
+     * given EIID i (see aplic_set_irq_affinity()). Hence only the sources
+     * 1..imsic_nr_free_ids() can be used: the identities above are either
+     * reserved or not implemented.
+     */
+    imsic = imsic_get_config();
+    if ( aplic_info.num_irqs > imsic_nr_free_ids(imsic) )
+    {
+        printk(XENLOG_WARNING
+               "%s: only %u of %u interrupt sources usable with %u IMSIC identities\n",
+               node->full_name, imsic_nr_free_ids(imsic), aplic_info.num_irqs,
+               imsic->nr_ids);
+        aplic_info.num_irqs = imsic_nr_free_ids(imsic);
+    }
+
     guest_aplic_num_sources = min(GUEST_APLIC_MAX_SOURCES, aplic_info.num_irqs);
 
     if ( aplic_info.num_irqs > ARRAY_SIZE(aplic.regs->sourcecfg) )
diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 7af4f3c4c953..c0db94b2e85d 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -27,6 +27,7 @@
 #include <xen/xvmalloc.h>
 
 #include <asm/aia.h>
+#include <asm/aplic.h>
 #include <asm/imsic.h>
 #include <asm/p2m.h>
 #include <asm/vaplic.h>
@@ -72,6 +73,12 @@ static unsigned int __ro_after_init guest_num_msis;
 #define IMSIC_DISABLE_EITHRESHOLD   1
 #define IMSIC_ENABLE_EITHRESHOLD    0
 
+#define imsic_csr_read(c)       \
+({                              \
+    csr_write(CSR_SISELECT, c); \
+    csr_read(CSR_SIREG);        \
+})
+
 #define imsic_csr_write(c, v)   \
 do {                            \
     csr_write(CSR_SISELECT, c); \
@@ -195,6 +202,8 @@ void imsic_irq_enable(unsigned int irq)
      * spin_lock_irqsave() should be used instead of spin_lock().
      */
     ASSERT(!local_irq_is_enabled());
+    /* aplic_init() keeps the APLIC sources off the reserved identities. */
+    ASSERT(irq && irq <= imsic_nr_free_ids(&imsic_cfg));
 
     spin_lock(&imsic_cfg.lock);
     /*
@@ -234,6 +243,14 @@ void imsic_irq_disable(unsigned int irq)
     spin_unlock(&imsic_cfg.lock);
 }
 
+static bool imsic_local_is_pending(unsigned int id)
+{
+    unsigned long isel = imsic_eix_isel(IMSIC_EIP0, id);
+    unsigned long bit = BIT(id % BITS_PER_LONG, UL);
+
+    return imsic_csr_read(isel) & bit;
+}
+
 /* Callers aren't intended to changed imsic_cfg so return const. */
 const struct imsic_config *imsic_get_config(void)
 {
@@ -614,6 +631,37 @@ static void imsic_vsfile_restore(const struct imsic_vsfile_ctx *ctx)
     csr_write(CSR_VSISELECT, ctx->vsiselect);
 }
 
+/*
+ * Ensure that all the MSIs the APLIC has already generated for the hart this
+ * runs on have really reached the hart's IMSIC.
+ *
+ * The barrier is the one described by the AIA specification in
+ * "Synchronizing interactions between a hart and the APLIC": ask the APLIC to
+ * send an MSI to the hart's supervisor-level interrupt file and wait until it
+ * shows up as pending there; earlier MSIs to the hart's guest interrupt files
+ * have then arrived too. As it says nothing about MSIs on their way to any
+ * other hart, it has to be executed by the pCPU owning the interrupt file the
+ * MSIs were being sent to.
+ */
+static void __maybe_unused imsic_aplic_sync(void *unused)
+{
+    imsic_local_eix_update(imsic_sync_id(&imsic_cfg), 1, true, false);
+
+    /*
+     * The clear above must reach the IMSIC before the extempore MSI sets the
+     * bit again, otherwise the bit stays clear and the loop below never ends.
+     * FENCE treats a CSR write as device output (O), which neither
+     * spin_lock() nor the "fence w,o" of writel() in aplic_genmsi_barrier()
+     * orders before the write to genmsi.
+     */
+    RISCV_FENCE(o, o);
+
+    aplic_genmsi_barrier();
+
+    while ( !imsic_local_is_pending(imsic_sync_id(&imsic_cfg)) )
+        cpu_relax();
+}
+
 static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
 {
     unsigned int i;
diff --git a/xen/arch/riscv/include/asm/aplic.h b/xen/arch/riscv/include/asm/aplic.h
index 6a1f19944365..bf24a3486cf9 100644
--- a/xen/arch/riscv/include/asm/aplic.h
+++ b/xen/arch/riscv/include/asm/aplic.h
@@ -89,6 +89,7 @@
 #define APLIC_SETIPNUM_BE               0x2004
 
 #define APLIC_GENMSI                    0x3000
+#define APLIC_GENMSI_BUSY               BIT(12, U)
 
 #define APLIC_TARGET_BASE               0x3004
 #define APLIC_TARGET_LAST               0x3ffc
@@ -169,4 +170,6 @@ struct aplic_regs {
 uint32_t aplic_hw_read_reg(unsigned int offset);
 void aplic_hw_write_reg(unsigned int offset, uint32_t value);
 
+void aplic_genmsi_barrier(void);
+
 #endif /* RISCV_APLIC_H */
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index 08d56e590f88..f02d30cfcce3 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -76,6 +76,29 @@ struct imsic_config {
     spinlock_t lock;
 };
 
+/*
+ * The identities of Xen's own interrupt file are allocated statically:
+ *  - the reserved ones are taken from the top down; so far that's only the
+ *    last one, nr_ids, for APLIC-to-hart synchronization;
+ *  - 1 .. imsic_nr_free_ids(), i.e. all those below the reserved ones, are
+ *    left for the APLIC sources, as Xen gives source N the EIID N
+ *    (aplic_init() drops the sources which don't fit).
+ * A new reserved identity has to be taken below the lowest one reserved so
+ * far, with imsic_nr_free_ids() lowered accordingly.
+ */
+
+/* Interrupt identity reserved for APLIC-to-hart synchronization. */
+static inline unsigned int imsic_sync_id(const struct imsic_config *cfg)
+{
+    return cfg->nr_ids;
+}
+
+/* Interrupt identities 1 .. imsic_nr_free_ids() aren't reserved. */
+static inline unsigned int imsic_nr_free_ids(const struct imsic_config *cfg)
+{
+    return imsic_sync_id(cfg) - 1;
+}
+
 struct vimsic_state {
     /* IMSIC VS-file */
     rwlock_t vsfile_lock;
-- 
2.56.1


