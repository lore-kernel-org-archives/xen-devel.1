Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D264B606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khl7anuD
Received: from list by lists.xenproject.org with outflank-mailman.1548283.1722622 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSa-0002J0-2A; Thu, 24 Dec 2026 16:14:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548283.1722622; Thu, 24 Dec 2026 16:14:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSY-0002Aa-Iy; Thu, 24 Dec 2026 16:14:30 +0000
Received: by outflank-mailman (input) for mailman id 1548283;
 Thu, 24 Dec 2026 16:14:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSE-0006Rv-9N
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSD-00AOIO-Jo
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:09 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b9-2eae-0a2a0a5409dd-0a2a4508bef2-38
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:09 +0100
Received: from [209.85.218.54] (helo=mail-ej1-f54.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d1-f659-0a2a45080019-d155da36a450-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:09 +0100
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so569509166b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:09 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:08 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128849; x=1798733649; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+PxmRlYLkKLJ8VzcFxNCNVrDbBeICJDrSZhHRuknQc=;
        b=khl7anuDKv3Qr3ZOAZvDwzY93oePv7OBsZCRdi5+9Px2FVyY5g0Un0pqqKcorzuBPQ
         eC6cSvuHUWlsCGhhZMvq209YDfGakvafusGJVnU1R7xuP00zYj970CM9ymQumq+eGa/L
         jTdhINhnXWyJI8ON924aRosUgx2tGBt/g3ZX+Se+QMHfCMnS/nbgB1OMJHBJDWWB/rmD
         jZAdRdo5Tl3d613356YLgjrVNMQ7jeyfp5WsYBn+qSLCTvUbyOZL6mRLQSMh4jtmU1+l
         VnWLGU72z9Tggda2153Y0sCDkw7r+d/FSlFE+9Yw7xQLMFM0gEauWL6C1GsWGK+qlt0j
         62Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128849; x=1798733649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+PxmRlYLkKLJ8VzcFxNCNVrDbBeICJDrSZhHRuknQc=;
        b=qMaDyTLkGOI86OwYT2OHTogqrwdABsE397iYA1lVDie0DA0A/VH+ybpcXCPfgcxrfs
         rT6F28GzAMnsJ9uEJGj7qca7mVyncR3f8Z7qdyEtFmN8jIDtKiYW+sLIC0xCuqQF6Dr8
         xysHs/GnBm1UNG4DzM1s8PK6ZQORfDXEqBDcQI83RgrDdxYU9A7ESSYSTvCo4j/w0YU8
         /cDfrXKhv09EyoaZEzIHk/ZBRGQfhcKl4lIMSLgSE6zg/l+biG+rv6oDRz63Phbg2H5w
         7U3rEzm+0Hsm3T4Oii+x5Md5/WTa5qrHeimpGklCEC3ukv7fKfVj/uwMTju8Ji6Y0x+D
         U0pw==
X-Gm-Message-State: AB4q+uGgo1zVFZFoqutpal6W2R7L/8uC2S5ie8KC2QyCal5+BouDQPbZ
	zz9U2zqCNQS2kAJ4tCTwntlbbcdnvMJkv6AuA3N7MxUCeMYcH4/BAZpVkGa4Fw==
X-Gm-Gg: AZFdTZcMhOd0I9z5SnqAvTNdatbFcBOkqGPKKlpWymiCQU6OfrHtLaUqKLmgFVa66+J
	piKAUD/oWbr/WsN69mROY33sNW30z7mFjm0JT1tW2RzHysOjteyLbwKgs8VKZh7tG/uVn52hifS
	rlRC/CVnmkfblYwbu0drbMgMWvA2/6Tzk04HBpboKAjCq3aaAdNQQh/eAKC04sdX5zoo+zKtnpP
	WWEhtVyNEkjzv1xc4GXeZWDlTAZ41Nj+Ds/J2lAZRG6FnT9l34D48KVExQaCyia9h3r9uQT7uRf
	V/HoPGxmQTaW0cii64O4cc4Bq1/KP4v1h30VYWaKOBaShnzqg+uoorE+0VDdEoFV+oiZlhEqxEQ
	+5Rf2Qe/LXkYPYHqHJtxH6WRofQC4fCfdl1F0M9ooUMAkDsRjdydmUz1tsiveA6ArGCrVeh4Nwm
	3XB3KXAFQ8W6BZnOtdbxRSQlSdSOKLWbTFxyLq33WP0eCnE4M35XTS09V2NUV3hVhxkR3laE45/
	+6hRXtHid/F2QvDaqLNPqxVcvQ117DEig2c8GIJBaZABN9C4lxRAPUuhwD5eH8s4Oy2QLo1sXLt
	j5qZRgmpPBebvtreLAPS64ujkSrgPKLRxGONdGDzdDycPYivpD8RnL45sejCMqGqzfP4nftxxml
	cQmFri+wo4YkUOA==
X-Received: by 2002:a17:907:859f:b0:c4c:c62a:b9b3 with SMTP id a640c23a62f3a-c59ea825753mr632336366b.22.1798128848918;
        Thu, 24 Dec 2026 08:14:08 -0800 (PST)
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
Subject: [PATCH v5 31/39] xen/riscv: save and clear the old IMSIC VS-file on vCPU migration
Date: Thu, 24 Dec 2026 17:13:05 +0100
Message-ID: <5b1493e6f73cd0d3e4209c951e13e9ce9fed18e4.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798128849-D775B87B-7D4B4A85/0/0
X-purgate-type: clean
X-purgate-size: 11827
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a vCPU migrates to another pCPU, its guest interrupt file has to
move as well: the eidelivery, eithreshold and eip/eie state of the old
IMSIC VS-file has to be carried over to the newly acquired one.

Once all interrupt producers have been retargeted to the new VS-file,
so that nothing can reach the old one anymore, read the state of the
old one and clear it at the same time. This has to be done on the pCPU
owning the old VS-file, as a guest interrupt file is only accessible
through vsiselect/vsireg with hstatus.VGEIN selecting it. After that
the old VS-file is no longer in use and its guest external interrupt
number can be released.

The synchronization with the APLIC has to be done by that very pCPU
too, right before, so do both from the new imsic_vsfile_local_drain(),
in a single IPI: the move is done by the vCPU on its way back to the
guest, which each IPI delays.

imsic_ctxt_switch_from() armed HGEIE for the old VS-file when the vCPU
was switched out, but once the file is left there is nothing for Xen to
observe in it. Hence clear its bit with the new
imsic_local_hgeie_clear(), from imsic_vsfile_local_read_clear(), which
already runs on the pCPU owning the file.

The state is saved into struct imsic_mrif. Its eix[] array follows the
layout of a memory-resident interrupt file (MRIF) as defined by the AIA
specification: pairs of 64-bit interrupt-pending and interrupt-enable
doublewords, each pair covering 64 interrupt identities. eithreshold and
eidelivery aren't part of an MRIF and are stored next to it as they
belong to the interrupt file state too. Using the MRIF layout allows the
same structure to hold the interrupt file of a vCPU which doesn't own a
hardware guest interrupt file, which is how the AIA specification
describes MRIFs being used by a hypervisor.

Here the structure is only a temporary copy of a guest interrupt file:
it is filled and consumed by Xen alone and its address is never given
to an IOMMU, so no MSI is ever recorded into it. Hence plain
(non-atomic) accesses are sufficient and it can live on the stack.

The saved state still has to be restored into the new VS-file, so keep
the BUG_ON("unimplemented") placeholder at the end of
imsic_vsfile_move() to avoid silently losing the guest's interrupt
state.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - Use IMSIC_EIX_GROUP_BITS instead of 64 in IMSIC_MAX_EIX and in the
   comment on the EIx group layout.
 - Drop the reference to imsic_eix_check() from the comment above
   imsic_eix_swap64().
 - Keep the return type and the name of imsic_vsfile_local_read_clear()
   on one line.
 - Drop the blank line after the comment on the MRIF accesses.
 - Use imsic_vsfile_restore(), the new name of imsic_vsfile_deselect().
---
Changes in v4:
 - Drop imsic_switchcase_ret() and imsic_eix_swap(), following the
   removal of the switchcase expansion pyramid: imsic_eix_swap64() uses
   imsic_vs_csr_swap() directly.
 - Name imsic_eix_check() in the comment above imsic_eix_swap64() rather
   than saying "above".
 - Use imsic_vsfile_select() and imsic_vsfile_deselect().
 - Say "hardware guest interrupt file" in the commit message, to make
   clear which vCPUs an MRIF can serve.
 - Clear the HGEIE bit of the old interrupt file in
   imsic_vsfile_local_read_clear(), through the new
   imsic_local_hgeie_clear(), moved here from "xen/riscv: wake up a
   descheduled vCPU on a guest external interrupt".
 - Save and clear the old file in imsic_vsfile_move(), which now does
   the move for imsic_migrate_vcpu().
 - Synchronize with the APLIC and save and clear the old file in a
   single IPI, from the new imsic_vsfile_local_drain(), which replaces
   imsic_vsfile_read_clear(). imsic_vsfile_local_read_clear(), no longer
   an IPI callback itself, takes a typed pointer and drops cf_check.
---
Changes in v3:
 - Reword the commit message: explain why the MRIF layout is used and
   why the copy isn't an MSI target, drop references to later patches.
 - Compare vsfile_cpu against CPU_NONE instead of NR_CPUS.
 - Introduce imsic_switchcase_ret() here, together with its first user,
   drop its unused variadic form and leave the trailing semicolon to
   its users.
 - Introduce the mrif member of struct imsic_vsfile_data here, together
   with its first user.
 - Initialise vsfile_data.mrif in imsic_migrate_vcpu() with a compound
   literal instead of adding a separate tmrif local variable, so the MRIF
   the old interrupt file is dumped into is visibly the one later
   restored from.
 - Drop the redundant parentheses around the arguments of
   imsic_vs_csr_swap() and its unnecessary local variable.
 - Use plain 64 instead of BITS_PER_TYPE(uint64_t) for the number of
   interrupt identities covered by an EIx group, and explain in the
   comment ahead of IMSIC_MAX_EIX where it comes from (the MRIF layout
   from the AIA spec).
 - Keep each EIx group of the MRIF as a uint64_t and introduce
   imsic_eix_swap64() to swap a whole group, which lets the
   #ifdef CONFIG_RISCV_32 in imsic_vsfile_local_read_clear() go.
 - Add missing break after ASSERT_UNREACHABLE() in the default case of
   imsic_eix_swap().
 - Use MASK_INSR() to set HSTATUS.VGEIN in
   imsic_vsfile_local_read_clear().
 - Explain in imsic_vsfile_local_read_clear() why hstatus and vsiselect
   are saved and restored.
 - Reword the comment on why no atomic accessors are needed to store
   the values into the MRIF.
 - Take the number of EIx groups from vsfile_data.nr_eix, as the
   nr_hw_eix local variable is gone from imsic_migrate_vcpu().
 - Move the vgein_release() stub to "xen/riscv: remap interrupts to new
   IMSIC VS-file", where it gains its first user.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/imsic.c | 117 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 106 insertions(+), 11 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 02e8773175ab..c091e0661bfb 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -68,6 +68,28 @@ static unsigned int __ro_after_init guest_num_msis;
  */
 #define GUEST_IMSIC_MAX_MSIS 255U
 
+/*
+ * The interrupt identities an IMSIC interrupt file provides are 0 (which is
+ * never valid, but still occupies a bit) up to IMSIC_MAX_ID inclusive, so
+ * IMSIC_MAX_ID + 1 bits have to be covered.
+ *
+ * Each EIx group covers IMSIC_EIX_GROUP_BITS identities, matching the
+ * memory-resident interrupt file (MRIF) layout from the AIA spec, where
+ * pending and enable bits are stored as pairs of 64-bit doublewords.
+ */
+#define IMSIC_MAX_EIX DIV_ROUND_UP(IMSIC_MAX_ID + 1, IMSIC_EIX_GROUP_BITS)
+
+struct imsic_mrif_eix {
+    uint64_t eip;
+    uint64_t eie;
+};
+
+struct imsic_mrif {
+    struct imsic_mrif_eix eix[IMSIC_MAX_EIX];
+    unsigned long eithreshold;
+    unsigned long eidelivery;
+};
+
 #define IMSIC_DISABLE_EIDELIVERY    0
 #define IMSIC_ENABLE_EIDELIVERY     1
 #define IMSIC_DISABLE_EITHRESHOLD   1
@@ -97,6 +119,12 @@ do {                            \
     csr_clear(CSR_SIREG, v);    \
 } while (0)
 
+#define imsic_vs_csr_swap(c, v)     \
+({                                  \
+    csr_write(CSR_VSISELECT, c);    \
+    csr_swap(CSR_VSIREG, v);        \
+})
+
 #define imsic_vs_csr_write(c, v)    \
 do {                                \
     csr_write(CSR_VSISELECT, c);    \
@@ -125,6 +153,19 @@ static void imsic_eix_write64(unsigned int ireg, uint64_t val)
         imsic_vs_csr_write(ireg + 1, val >> 32);
 }
 
+/* Swap a whole EIx group. */
+static uint64_t imsic_eix_swap64(unsigned int ireg, uint64_t val)
+{
+    uint64_t old;
+
+    imsic_eix_check(ireg);
+    old = imsic_vs_csr_swap(ireg, val);
+    if ( IS_ENABLED(CONFIG_RISCV_32) )
+        old |= (uint64_t)imsic_vs_csr_swap(ireg + 1, val >> 32) << 32;
+
+    return old;
+}
+
 unsigned int vcpu_guest_file_id(const struct vcpu *v)
 {
     return ACCESS_ONCE(v->arch.vimsic_state->guest_file_id);
@@ -600,6 +641,8 @@ struct imsic_vsfile_data {
     unsigned int hgei;
     /* Number of EIx groups to cover, see imsic_cfg.nr_eix. */
     unsigned int nr_eix;
+    /* Where the interrupt file state is saved to or restored from. */
+    struct imsic_mrif *mrif;
 };
 
 /* The state of this hart imsic_vsfile_select() changes. */
@@ -720,6 +763,55 @@ static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
     local_irq_restore(flags);
 }
 
+/*
+ * Stop observing an interrupt file which a vCPU leaves when it moves to
+ * another pCPU, by clearing the bit imsic_ctxt_switch_from() set.
+ */
+static void imsic_local_hgeie_clear(unsigned int hgei)
+{
+    csr_clear(CSR_HGEIE, BIT(hgei, UL));
+}
+
+static void imsic_vsfile_local_read_clear(
+    const struct imsic_vsfile_data *idata)
+{
+    unsigned int i;
+    struct imsic_mrif *mrif = idata->mrif;
+    struct imsic_vsfile_ctx ctx;
+
+    imsic_local_hgeie_clear(idata->hgei);
+
+    imsic_vsfile_select(idata->hgei, &ctx);
+
+    /*
+     * No atomic accessors are needed to store the values into the MRIF here,
+     * as imsic_vsfile_move() always passes it a pointer to a temporary MRIF
+     * on the stack.
+     */
+    mrif->eidelivery = imsic_vs_csr_swap(IMSIC_EIDELIVERY, 0);
+    mrif->eithreshold = imsic_vs_csr_swap(IMSIC_EITHRESHOLD, 0);
+    for ( i = 0; i < idata->nr_eix; i++ )
+    {
+        mrif->eix[i].eip = imsic_eix_swap64(IMSIC_EIP0 + i * 2, 0);
+        mrif->eix[i].eie = imsic_eix_swap64(IMSIC_EIE0 + i * 2, 0);
+    }
+
+    imsic_vsfile_restore(&ctx);
+}
+
+/*
+ * Make sure that the MSIs already sent to the interrupt file @data names have
+ * arrived there, then save and clear the file. Both have to be done by the
+ * pCPU owning the file, and doing them together takes a single IPI.
+ */
+static void cf_check imsic_vsfile_local_drain(void *data)
+{
+    const struct imsic_vsfile_data *idata = data;
+
+    imsic_aplic_sync(data);
+    imsic_vsfile_local_read_clear(idata);
+}
+
 void cf_check vcpu_imsic_deinit(struct vcpu *v)
 {
     XVFREE(v->arch.vimsic_state);
@@ -1177,6 +1269,7 @@ static void imsic_vsfile_move(struct vcpu *v)
 {
     struct imsic_vsfile_data vsfile_data = {
         .nr_eix = imsic_cfg.nr_eix,
+        .mrif = &(struct imsic_mrif){ },
     };
     struct vimsic_state *imsic_state = v->arch.vimsic_state;
     unsigned long flags;
@@ -1212,18 +1305,20 @@ static void imsic_vsfile_move(struct vcpu *v)
     vaplic_reconfigure_target(v);
 
     /*
-     * Synchronizing interactions between a hart and the APLIC.
-     *
-     * The MSIs to be flushed are the ones still on their way to the old
-     * interrupt file, so the barrier has to be done by the pCPU which owns
-     * that file.
-     */
-    imsic_call_on_cpu(old_vsfile_cpu, imsic_aplic_sync, NULL);
-
-    /*
-     * At this point, all interrupt producers have been moved
-     * to the new IMSIC VS-file.
+     * Synchronize with the APLIC, so that no straggler MSI reaches the old
+     * interrupt file anymore, then read and clear the old file's register
+     * state into the MRIF. Both have to be done by the pCPU owning the old
+     * file.
      */
+    imsic_call_on_cpu(old_vsfile_cpu, imsic_vsfile_local_drain,
+                      &(struct imsic_vsfile_data){
+                          .hgei = old_vsfile_id,
+                          .nr_eix = vsfile_data.nr_eix,
+                          .mrif = vsfile_data.mrif,
+                      });
+
+    /* Free-up old IMSIC VS-file */
+    vgein_release(v, old_vsfile_id, old_vsfile_cpu);
 
     BUG_ON("unimplemented");
 }
-- 
2.56.1


