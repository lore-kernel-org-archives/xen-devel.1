Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9432606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SmyvTIIp
Received: from list by lists.xenproject.org with outflank-mailman.1548266.1722555 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSG-0006Zl-58; Thu, 24 Dec 2026 16:14:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548266.1722555; Thu, 24 Dec 2026 16:14:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSE-0006Td-CI; Thu, 24 Dec 2026 16:14:10 +0000
Received: by outflank-mailman (input) for mailman id 1548266;
 Thu, 24 Dec 2026 16:14:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglS7-0005I6-Nq
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS7-00AOIO-3d
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:03 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44ca-2eae-0a2a0a5409dd-0a2a4504aafe-2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:03 +0100
Received: from [209.85.218.53] (helo=mail-ej1-f53.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44ca-b57f-0a2a45040019-d155da35c101-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:03 +0100
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so493526466b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:03 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:02 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128842; x=1798733642; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0Gh+qPlY4DyW3aEfVkTagaIYpT9WKHQkw8kJFY6mxE=;
        b=SmyvTIIpl0hQHAE6BKtBobMkkpjoxonsQY3lxfr8FJAF5GyG2HGOaFd5akI9LcvKcD
         SdDur6sU29weYSV7tjt/b4Ojb5LnL0NmrhwQXSDzCb10euLNd3oEoi04lIPgmky0lpbC
         7K5SYSKi8MV5kTNlwN97iLBq3Cxcq5pYb7MWBc1D15U/uwiwp+VJoLtrjlrY/papHD3Y
         YmYcf+0T80ZhWNVimbl5BAhJ+o5nxrKEjkVbZDc71SBH7OKI78FSwhjgjk+BiuM1NGCt
         zMiUyIwAo8lYulyJV1FKz/KwYB/SbONa8AYNxEc4ee/2xcAcfEEu3ur4s/wvZeQ6Zv4e
         8D3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128842; x=1798733642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+0Gh+qPlY4DyW3aEfVkTagaIYpT9WKHQkw8kJFY6mxE=;
        b=uulWVirivD2G87FPiRaWHSNzK5wctcXrUCa1c45qKbHkavYom40JhscZxrzLtOZGZC
         2mhJQyU12ycS1bnD/pyHVq9JMMCqV1LW/pDVUtI4pwCBrQ9tEdinBsgdJ7QRZqFz+T1m
         68+aGBssL7wxOkfVYazg/BD4fPuaOGEtAZI5KR8iRZqi9iYQNF7kDgRT1Ri3H74Ztaq3
         kUOfZFRooYQrvQqBBOlcSKohKokIHFR0+rhvaOohgsyUW7TQzpsl1OARRSfHbGAMKbNa
         qE6ACg5s6Fjuh39W9QiODjT0yN4xwa1pQ2vixnUAr12eJm/Yl9fvkY1EyouimgY7GGPj
         HXVw==
X-Gm-Message-State: AB4q+uFIqpTvBicy4pA2C6r3w97dKrJKPhCguXq/1+cZNHq/ZvCFh9v0
	UPxGwuwyBCBk+qq6ltuT6x+enH4FewscAJBGVmvnDSVrsbYzluAqurr1Cv2Upw==
X-Gm-Gg: AZFdTZf+wIriGBzvszFUhZKoA8rvfPdYP1csHnSBhD4Mvu4WEFnieqzAJlUGy3mUh7M
	4weXWXplpb+qlXM9kbjuzLGevp6epir16mSK7P2LwxlkfqXR9yQ3dr91QXKuKJYIArMAbi+2bf1
	25jLJwsB77ae+M1QulMQ8B8trGblliMPHgQTKgyk+2uM4OhAx0ewFKWrufbo1O7QVraLZNqH07m
	JkI/J4cXs2vUEz/+cKbDmiJn5O8dDubo7tE8Iz5b37L44wwMmUusJ44dI2DS2fgZ9eDQ3AFdeS9
	E62anDo8DAq3vO2VV472hTkAwVv9MFHqMAjI1O6VW2dk92eFQ18VifoF9k+yuT9tOGSdd3eQyo1
	tYsS0E+QqkQ2UozYJZToXfjagfegWL2iwifjVuF9mnnrn4vySClKPRhadbLoJEISzP2DsgLy573
	n3KG/0qKhEMB7pedZdUEgcFMh1OOx+XsVKhcg2MNBIcDgo34BJFMEdmRm+ue7lVoUEfH5TP7gIH
	CAcP9TOUkdrlR8xNWdg4Wkzk6ZK4t0uMlYQsQTbYzjT83s2xPo31FjQLN+z4EYx96TqSKMuT3RN
	QT+uYFE9hXW8S2whKdS9M8q2shgn+ryrZkSbOOkNEZSjnpNfxolq9F7vxZ8zpfFrP9bjF24k7bf
	WWrpPvKF4ZPL5oA==
X-Received: by 2002:a17:907:2d23:b0:c55:5357:607d with SMTP id a640c23a62f3a-c59ea7c03f8mr563128066b.15.1798128842393;
        Thu, 24 Dec 2026 08:14:02 -0800 (PST)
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
Subject: [PATCH v5 24/39] xen/riscv: introduce vaplic_reconfigure_target()
Date: Thu, 24 Dec 2026 17:12:58 +0100
Message-ID: <e7e73e67758e3eb75ab4ad6fd71512721355c278.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798128843-C14D3B50-8EBBDC66/0/0
X-purgate-type: clean
X-purgate-size: 9560
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a vCPU is migrated to a different pCPU, its IMSIC guest interrupt
file changes. Any APLIC interrupt previously configured to deliver an
MSI to the old interrupt file must be retargeted to the new one.

Implement vaplic_reconfigure_target() to walk the h/w interrupts routed
to the domain and rewrite the APLIC TARGET register of every one whose
guest-programmed target names the vCPU, building the new value with
aplic_msi_target_gen(). Each source is rewritten under its vaplic_source
lock, so that it can't race with a guest write of the same target
register. Nothing calls it yet.

This is correct only as part of step 3 of the sequence in the AIA spec's
"Migrating a virtual hart to a different guest interrupt file". Before
it is called, the new file must be cleared, with eidelivery set to 0,
and recorded in the vCPU's IMSIC state, which aplic_msi_target_gen()
takes the new target from. Once it returns, Xen must synchronize with
the APLIC.

That is also why an interrupt raised mid-retarget isn't lost. An MSI
sent before its source's TARGET register is rewritten is latched in the
old file's eip, the synchronization ensures it has arrived there, and
steps 4 and 5 merge that eip into the new file. One sent after the
rewrite lands in the new file and stays pending there until eidelivery
is restored (step 6).

Also assert in aplic_msi_target_gen() that the physical APLIC is in MSI
delivery mode, which all of its callers rely on.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
vaplic_reconfigure_target() gets its first user in "xen/riscv: introduce
IMSIC h/w interrupt file attaching to vcpu", and is then used by
"xen/riscv: retarget interrupt producers to new IMSIC VS-file" too.
---
Changes in v5:
 - Add the Reviewed-by: Baptiste Le Duc gave for v4 provided the last two
   changes below were made.
 - Explain in the comment above aplic_msi_target_gen() why v->processor
   can't be used, now that "xen/riscv: implement virtual APLIC MMIO
   emulation" no longer refers to a vCPU migration there, and keep the
   requirement on whoever publishes a new interrupt file in a paragraph
   of its own.
 - Reword the comment above aplic_msi_target_gen() on what vsfile_lock
   does and doesn't guarantee.
 - Use domain_vcpu() in vaplic_target_decode_vcpu(), which applies
   array_index_nospec() to the guest-supplied hart index.
---
Changes in v4:
 - Walk hw_irqs rather than used_irqs: only a h/w source has a physical
   TARGET register to rewrite. The MSIs of a virtual source are injected
   by Xen into whichever interrupt file the vCPU has at that moment, so
   such a source needs no retargeting.
 - Explain in the commit message why an interrupt raised mid-retarget
   isn't lost.
 - Word the comment above aplic_msi_target_gen() as a requirement on
   whoever publishes a new interrupt file, as nothing calls
   vaplic_reconfigure_target() yet.
 - Move right before "xen/riscv: introduce IMSIC h/w interrupt file
   attaching to vcpu", its first user.
 - Don't call the zero value of target[] a reset value, as the AIA spec
   doesn't define one, and mention that skipping EIID 0 also keeps
   unprogrammed sources from being retargeted along with vCPU0.
---
Changes in v3:
 - Update the commit message.
 - Replace aplic_reconfigure_target() in aplic.c with
   vaplic_reconfigure_target() in vaplic.c: the sources to retarget are
   chosen from the guest's view of the target registers, decoded by the
   new vaplic_target_decode_vcpu(), instead of by matching the h/w
   registers against the old guest file id and pCPU, which drops the
   old_guest_file_id and old_cpu parameters. Each source is rewritten
   under its vaplic_source lock, so it can't race with a guest write of the
   same target register.
 - Hold vsfile_lock for reading while retargeting, as aplic_msi_target_gen()
   requires. Lock order is the vaplic_source lock, then vsfile_lock, then
   aplic.lock (taken by aplic_hw_write_reg()).
 - Replace the BUG_ON() on MSI delivery mode with an ASSERT() in
   aplic_msi_target_gen(), so that none of its callers can miss it; direct
   delivery mode isn't supported, so there's no way to get there in
   release builds either.
 - Update the comment above aplic_msi_target_gen() about why vsfile_lock
   has to be held.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/aplic.c              | 14 +++++++
 xen/arch/riscv/include/asm/vaplic.h |  3 ++
 xen/arch/riscv/vaplic.c             | 60 +++++++++++++++++++++++++++++
 3 files changed, 77 insertions(+)

diff --git a/xen/arch/riscv/aplic.c b/xen/arch/riscv/aplic.c
index ca2e1c424af8..641f98047246 100644
--- a/xen/arch/riscv/aplic.c
+++ b/xen/arch/riscv/aplic.c
@@ -131,6 +131,13 @@ static unsigned long aplic_hart_index(unsigned int cpu)
  * interrupt file, which is the pCPU recorded in vsfile_cpu. The caller has
  * to hold vsfile_lock until the result is written to the h/w, so that the
  * guest file id and that pCPU are read as a consistent pair.
+ *
+ * v->processor can't be used instead: during a migration it names the new
+ * pCPU before the interrupt file is moved there. The lock doesn't keep the
+ * result up to date, though: a value built just before a migration updates
+ * the pair still targets the old file. The migration code therefore has to
+ * call vaplic_reconfigure_target() once it has updated the pair, to rewrite
+ * every source targeting the vCPU.
  */
 uint32_t aplic_msi_target_gen(const struct vcpu *v, uint32_t base_val)
 {
@@ -141,6 +148,13 @@ uint32_t aplic_msi_target_gen(const struct vcpu *v, uint32_t base_val)
     ASSERT(rw_is_locked(&vimsic_state->vsfile_lock));
     ASSERT(imsic_is_hw_vsfile(vimsic_state->vsfile_cpu));
 
+    /*
+     * The callers rely on the physical APLIC being in MSI delivery mode.
+     * Checking that here rather than in each of them means none can be
+     * missed should direct delivery mode ever be supported.
+     */
+    ASSERT(aplic_msi_mode());
+
     hart_index = aplic_hart_index(vimsic_state->vsfile_cpu);
 
     base_val &= APLIC_TARGET_EIID;
diff --git a/xen/arch/riscv/include/asm/vaplic.h b/xen/arch/riscv/include/asm/vaplic.h
index 9a121904a346..843b78e80ad8 100644
--- a/xen/arch/riscv/include/asm/vaplic.h
+++ b/xen/arch/riscv/include/asm/vaplic.h
@@ -17,6 +17,7 @@
 #include <asm/intc.h>
 
 struct domain;
+struct vcpu;
 
 #define to_vaplic(d) container_of((d)->arch.vintc, struct vaplic, vintc)
 
@@ -50,4 +51,6 @@ struct vaplic {
 int domain_vaplic_init(struct domain *d);
 void domain_vaplic_deinit(struct domain *d);
 
+void vaplic_reconfigure_target(const struct vcpu *v);
+
 #endif /* RISCV_VAPLIC_H */
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index 57e3853518b5..be87141d0780 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -250,6 +250,66 @@ static void vaplic_hw_sourcecfg_write(const struct domain *d,
     spin_unlock_irqrestore(&src->lock, flags);
 }
 
+/* Decode the target vCPU from a TARGET snapshot (NULL if none). */
+static struct vcpu *vaplic_target_decode_vcpu(const struct domain *d,
+                                              uint32_t target)
+{
+    unsigned int hart_idx = MASK_EXTR(target, APLIC_TARGET_HART_IDX);
+
+    /*
+     * Skip a source whose EIID is 0: interrupt identity 0 is never valid at
+     * an IMSIC, so such a source delivers nothing and needs no retargeting.
+     * The AIA spec leaves target[] UNSPECIFIED after reset, but the vAPLIC
+     * state is zero-initialized, so this also covers every source the guest
+     * hasn't programmed yet, which would otherwise decode as targeting vCPU0
+     * (hart index 0) and have its h/w TARGET register needlessly rewritten
+     * on every vCPU0 migration.
+     * The range check of domain_vcpu() is only a guard: the write path refuses
+     * to record values with an out-of-range hart index.
+     */
+    if ( !(target & APLIC_TARGET_EIID) )
+        return NULL;
+
+    return domain_vcpu(d, hart_idx);
+}
+
+void vaplic_reconfigure_target(const struct vcpu *v)
+{
+    struct domain *d = v->domain;
+    struct vaplic *vaplic = to_vaplic(d);
+    struct vimsic_state *vimsic_state = v->arch.vimsic_state;
+    unsigned int irqn;
+
+    bitmap_for_each ( irqn, d->arch.vintc->hw_irqs, d->arch.vintc->nr_virqs )
+    {
+        struct vaplic_source *src = &vaplic->regs.sources[irqn];
+        unsigned long flags;
+        uint32_t target;
+
+        /* APLIC interrupt sources start from 1, there is no source 0. */
+        if ( !irqn )
+            continue;
+
+        spin_lock_irqsave(&src->lock, flags);
+
+        target = read_atomic(&src->target);
+
+        if ( vaplic_target_decode_vcpu(d, target) == v )
+        {
+            /*
+             * IRQs are already off under src->lock so no need for *_irqsave
+             * here.
+             */
+            read_lock(&vimsic_state->vsfile_lock);
+            aplic_hw_write_reg(offsetof(struct aplic_regs, target[irqn - 1]),
+                               aplic_msi_target_gen(v, target));
+            read_unlock(&vimsic_state->vsfile_lock);
+        }
+
+        spin_unlock_irqrestore(&src->lock, flags);
+    }
+}
+
 /* Number of setie[] words covering the sources of @d. */
 static unsigned int vaplic_nr_words(const struct domain *d)
 {
-- 
2.56.1


