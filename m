Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CF3606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omgJlcq/
Received: from list by lists.xenproject.org with outflank-mailman.1548291.1722653 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSg-0003jp-UV; Thu, 24 Dec 2026 16:14:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548291.1722653; Thu, 24 Dec 2026 16:14:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSf-0003ZU-Hy; Thu, 24 Dec 2026 16:14:37 +0000
Received: by outflank-mailman (input) for mailman id 1548291;
 Thu, 24 Dec 2026 16:14:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglSH-000726-CX
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglSG-00AOIO-Nd
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:12 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b9-2eae-0a2a0a5409dd-0a2a4508bef2-42
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:12 +0100
Received: from [209.85.218.41] (helo=mail-ej1-f41.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44d4-f659-0a2a45080019-d155da29e8cb-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:12 +0100
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so385936166b.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:12 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.14.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:11 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128852; x=1798733652; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ohs/FPBMvGDecJd37a/9ua4twp1C3WxsFYIOsmdanBg=;
        b=omgJlcq/g4oE0kB9rSlFpDeQFXbV9u+cPMd+GLR1YvM3wdwrJvYmcWFqBuxMKtXbMn
         RtQh8NcbAztrq99crSEe+LFSgrNpJofmJ09FpYaKy0nE1vajoQj+7G4t7LEDnHNFDmQD
         dkOYTfnZ4pbYJt6PbqYtsPTRO+oUEWMqnEb+p6HxMmy4pzoL5R1xDpz2lb0Km+OL6YV2
         aoM3AQneicJNMRybZfmn1TbyG/CWvIk0jbsvMglVPH88iMCOvqn3MkH1wESC+J+60VOr
         LQ+pIhaPkzS2xe2IvweUmUSBtVHbFafTcIHCjGnfR1eH3uT1rWF4R/imZY5T97m+8XsH
         TEWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128852; x=1798733652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ohs/FPBMvGDecJd37a/9ua4twp1C3WxsFYIOsmdanBg=;
        b=P5jzypsNdTd+re0YzZ2PygIfiYCjaRbDC4nQw5PKCZcf8zf+5nVPsAZxb+sGHJ9QD/
         vnEw94Y6Nriq6OAnky4Alzp5TZrp15pdyalobipG8DFHJUIrsxCoo1wcPTV4jJLYcmuL
         6dUxTbeRnWpChfnPX/3IFnQiJzI+Qv1an5ieUcpZ4V4vRVzgcWLz34IZpAyVa45EZM5g
         7yGDxvbyptSGi9wfo/TIn3HYGEzWGcqI2g4/cRIX5NVj2FpsBL46bQZjy99YPDaBzmCO
         m6GCcHFtJvuP0RfqcLWZE0V6WY1EwdecM+S5eVQ7yFuSDJCu/k+3NiNMkI1mU2zFuYxe
         F/XA==
X-Gm-Message-State: AB4q+uHjxSEbVK9l8hXun4HUgfXKbp2URTp1ovypg2tTcWWLl9rjkO/t
	Y/9rwN83cEF73eXTla5JdVpui+WO3cWhta2WeAfHVD/cIcXTu5DEbgCM/zlt+Q==
X-Gm-Gg: AZFdTZcswkBnlP4h6OIruYiNa3LZP1bMrtQutZN5sbezZf6p9wYuEcZNov+Ey4jsXyK
	3lPhBreUNyCVhSKxyFC77cSMnu0d9i+H7RgYdijo3OvbHZ3WiNFpLaxrluuwCFBkEUI1PWGtbss
	oVAKPw08IyaFiB+6MAaWHxDJR+Q+aW3+D+Lc9lpAJaGVm2z37cP/6pZu23vqIqEjuplC61CzCkH
	XGJORi4FkAyHitEPxfgcAvrJCktfArjhDGidrZAx+l5+1dAlVHJnrmtd7X2hqfQEQl4V6bAMgQE
	rUvCLmmQ/jD9a3vt5lZFbJPP4RRs5rUaemPr5wRMl85NYMrwgk/MxqKKU2tNaLi3rgvNcMHu2kf
	tKNbrF48cQGvf1xLWEa7Ddsvv2vqubnLFZ5yPWJAH0w81Civ24AVCa36Ipyr2/b6SUR54R304qh
	pMw8tlxFxza2NG3JtDTOo28MhQGMcE/bHH9XzzLGg8NVZi14uuf0F19PviSBHamj+BbI/ddOuqK
	ud7kKSSttpGGonb2Ao1Mx5KET6Pr1Hmbufa1OZIYbBdVYSxFMmDwtjoP0N6Hkk151hcugN7m1Xk
	pjb+Y/WhHYcRY9c/4TBZFIZ42jWLbdBJ/ZFAiRomvwq2ta9GPDE5V1N8OGAZ/z1m1SCnp1qG2Cy
	Wsfz/4QHuY7/FDA==
X-Received: by 2002:a17:907:7b8e:b0:c55:822b:18c9 with SMTP id a640c23a62f3a-c59ea805c37mr678850266b.27.1798128851886;
        Thu, 24 Dec 2026 08:14:11 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>
Subject: [PATCH v5 34/39] xen/riscv: send MSIs to a vCPU's guest interrupt file
Date: Thu, 24 Dec 2026 17:13:08 +0100
Message-ID: <6d80e9db980dbbf49642f883c4b4ac3a958d8a7f.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798128852-CCD7087B-E130D91C/0/0
X-purgate-type: clean
X-purgate-size: 10469
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vAPLIC has to send some MSIs itself, i.e. make an interrupt identity
pending in a vCPU's guest interrupt file, as an MSI addressed to that
file would.

Unlike the VS-level CSRs, which reach only the interrupt file of the
pCPU they are accessed on, a write to the SETIPNUM_LE register of an
interrupt file works from any pCPU. So map the interrupt files of each
hart in imsic_init(), and add vcpu_imsic_inject(), which writes an
identity to that register of the h/w guest interrupt file a vCPU owns.

vcpu_imsic_inject() holds the read side of vsfile_lock across the write,
so that a migration, which publishes the new file under the write side
and drains the old one only afterwards, can't drain the file between
the choice of the file and the write. A fence keeps the write ahead of
the release of the read side, whose own barrier orders only memory
accesses. Even so, the AIA spec (in my understanding) lets the write
take effect in the old file only after the drain has read it, which
would lose the interrupt or make it pending in the file of the vCPU
given the old file next, and its procedure for migrating a virtual hart
to another guest interrupt file synchronizes only with IOMMUs and APLICs.
Until this is clarified (https://github.com/riscv/riscv-aia/issues/172),
assume that a write by a hart to an interrupt file takes effect in the
file immediately, and thus before the drain reads it. Say so in
docs/misc/riscv/booting.txt. KVM, for one, doesn't wait for such a write
either, though that by itself is a weak argument.

A vCPU has no h/w guest interrupt file until it runs for the first time,
and s/w guest interrupt files aren't supported yet, so an injection into
such a vCPU fails with -EOPNOTSUPP.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
vcpu_imsic_inject() gets its users in "xen/riscv: emulate the vAPLIC
genmsi register", for the MSIs a guest asks for through genmsi, and in
"xen/riscv: emulate the pending bits and MSIs of virtual vAPLIC
sources", for the MSIs of virtual vAPLIC sources.

Regarding the FENCE(o,w) after writel() in the injection function:
wouldn't it be better to just update the __io_aw() definition with
FENCE(o,w), so that such cases can never be missed? Would that lead to
an extra performance drop? Is writel() expected to be used only with
MMIO addresses?

Also, I checked the Linux implementation: __io_aw() indirectly *can*
lead to RISCV_FENCE(o, w) through MMIOWB, which is selected
unconditionally for RISC-V. Interestingly, with __io_aw() defined as:
  #define __io_aw()	mmiowb_set_pending()
RISCV_FENCE(o, w) is applied for a spinlock when it's unlocked, but not
for rwlocks, so in Linux FENCE(o,w) is still needed after writel() when
an rwlock is used.

---
Changes in v5:
 - Use imsic_is_hw_vsfile() instead of open-coding the check of
   vsfile_cpu.
 - Assume that the write has taken effect in the old file by the time a
   migration drains it, as "xen/riscv: sync with IMSIC VS-file injections
   on vCPU migration", which waited for it, is dropped. Say so in the
   commit message and add it to docs/misc/riscv/booting.txt.
---
Changes in v4:
 - New patch.
---
---
 docs/misc/riscv/booting.txt        | 31 ++++++++++++++
 xen/arch/riscv/imsic.c             | 67 +++++++++++++++++++++++++++++-
 xen/arch/riscv/include/asm/imsic.h |  8 ++++
 3 files changed, 105 insertions(+), 1 deletion(-)

diff --git a/docs/misc/riscv/booting.txt b/docs/misc/riscv/booting.txt
index 283aa49a3b64..cda2d68ea11d 100644
--- a/docs/misc/riscv/booting.txt
+++ b/docs/misc/riscv/booting.txt
@@ -46,3 +46,34 @@ Some of them are nevertheless recommended, as functionality depends on them:
   implemented, so on such hardware a guest-page fault reported with a zero
   htval crashes the domain. See resolve_faulting_gpa() in
   xen/arch/riscv/emulate.c.
+
+Platform assumptions
+====================
+
+Xen relies on the assumption that a write by a hart to an IMSIC interrupt
+file takes effect in the file immediately, while the AIA specification
+guarantees only that it does so eventually. Under this assumption, a fence
+is enough to make sure that an interrupt Xen injects into a guest interrupt
+file isn't lost when Xen moves the vCPU owning the file to another pCPU and
+reads the old file. More details can be found in [1].
+
+The patch [2] tried to do without this assumption by reserving an identity
+in every guest interrupt file, writing it to the old file before reading
+the file and waiting for it to become pending there. That still can't fully
+guarantee that the guest doesn't interfere with the synchronization, as a
+guest can make the reserved identity pending itself, so the solution isn't
+ideal. Also, as the number of identities given to a guest has to be one
+less than a multiple of 64, reserving one can take a group of 64 identities
+from a guest: of the 255 identities QEMU provides, a guest gets 191. On a
+platform whose guest interrupt files implement only 63 identities, an
+identity can't be reserved at all, and Xen panics at boot.
+
+Another way would be to wait for some time before giving the old guest
+interrupt file to another vCPU, until all the writes to it have taken
+effect. That isn't a good solution either, as the AIA specification doesn't
+bound the time a store to seteipnum_le may take to set the pending bit in
+the file's eip array.
+
+[1] https://github.com/riscv/riscv-aia/issues/172
+
+[2] https://lore.kernel.org/xen-devel/14a3fd206ac6e16dc0ea17b13f698c7a7822abf3.1794562488.git.oleksii.kurochko@gmail.com/
diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 03f6115c1169..afa1aed7f299 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -24,11 +24,13 @@
 #include <xen/sched.h>
 #include <xen/smp.h>
 #include <xen/spinlock.h>
+#include <xen/vmap.h>
 #include <xen/xvmalloc.h>
 
 #include <asm/aia.h>
 #include <asm/aplic.h>
 #include <asm/imsic.h>
+#include <asm/io.h>
 #include <asm/p2m.h>
 #include <asm/vaplic.h>
 
@@ -191,10 +193,16 @@ static void imsic_update_state(struct vcpu *v, unsigned int guest_file_id)
     unsigned long flags;
     struct vimsic_state *vimsic_state = v->arch.vimsic_state;
     unsigned int cpu = guest_file_id ? v->processor : CPU_NONE;
+    void __iomem *vsfile_va = NULL;
+
+    if ( guest_file_id )
+        vsfile_va = imsic_cfg.msi[cpu].files_va +
+                    guest_file_id * IMSIC_MMIO_PAGE_SZ;
 
     write_lock_irqsave(&vimsic_state->vsfile_lock, flags);
     vimsic_state->guest_file_id = guest_file_id;
     vimsic_state->vsfile_cpu = cpu;
+    vimsic_state->vsfile_va = vsfile_va;
     write_unlock_irqrestore(&vimsic_state->vsfile_lock, flags);
 }
 
@@ -764,6 +772,45 @@ static void cf_check imsic_aplic_sync(void *unused)
         cpu_relax();
 }
 
+/*
+ * Make interrupt identity @iid pending in @v's IMSIC interrupt file, as an MSI
+ * addressed to that file would.
+ *
+ * An identity an IMSIC would ignore is ignored here too, and reported as
+ * success. -EOPNOTSUPP means that @v has no h/w guest interrupt file (a vCPU
+ * is given one only when it runs for the first time), and s/w guest interrupt
+ * files aren't supported yet.
+ */
+int vcpu_imsic_inject(const struct vcpu *v, unsigned int iid)
+{
+    struct vimsic_state *imsic = v->arch.vimsic_state;
+    unsigned long flags;
+    int rc = 0;
+
+    /* Identity 0 and identities the file doesn't implement are ignored. */
+    if ( !iid || iid > guest_num_msis )
+        return 0;
+
+    read_lock_irqsave(&imsic->vsfile_lock, flags);
+
+    if ( imsic_is_hw_vsfile(imsic->vsfile_cpu) )
+    {
+        writel(iid, imsic->vsfile_va + IMSIC_MMIO_SETIPNUM_LE);
+
+        /*
+         * Keep the write ahead of the release of the read side, whose barrier
+         * orders only memory accesses.
+         */
+        RISCV_FENCE(o, w);
+    }
+    else
+        rc = -EOPNOTSUPP;
+
+    read_unlock_irqrestore(&imsic->vsfile_lock, flags);
+
+    return rc;
+}
+
 static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
 {
     unsigned int i;
@@ -1021,6 +1068,18 @@ int __init imsic_init(const struct dt_device_node *node)
         msi[cpu].base_addr = mmios[index].base_addr;
         msi[cpu].offset = reloff;
 
+        msi[cpu].files_va =
+            ioremap(msi[cpu].base_addr + msi[cpu].offset,
+                    IMSIC_HART_SIZE(imsic_cfg.guest_index_bits));
+        if ( !msi[cpu].files_va )
+        {
+            printk(XENLOG_ERR
+                   "%s: failed to map the interrupt files of cpu%u\n",
+                   node->name, cpu);
+            rc = -ENOMEM;
+            goto imsic_init_err;
+        }
+
         nr_handlers++;
     }
 
@@ -1042,7 +1101,13 @@ int __init imsic_init(const struct dt_device_node *node)
 
  imsic_init_err:
     xvfree(mmios);
-    xvfree(msi);
+    if ( msi )
+    {
+        for ( unsigned int i = 0; i < nr_cpu_ids; i++ )
+            if ( msi[i].files_va )
+                iounmap(msi[i].files_va);
+        xvfree(msi);
+    }
 
     return rc;
 }
diff --git a/xen/arch/riscv/include/asm/imsic.h b/xen/arch/riscv/include/asm/imsic.h
index 434f4decfe68..160474d9d19b 100644
--- a/xen/arch/riscv/include/asm/imsic.h
+++ b/xen/arch/riscv/include/asm/imsic.h
@@ -19,6 +19,8 @@
 #define IMSIC_MMIO_PAGE_SHIFT   12
 #define IMSIC_MMIO_PAGE_SZ      (1UL << IMSIC_MMIO_PAGE_SHIFT)
 
+#define IMSIC_MMIO_SETIPNUM_LE  0x00
+
 #define IMSIC_MIN_ID            63
 #define IMSIC_MAX_ID            2047
 
@@ -40,6 +42,8 @@
 struct imsic_msi {
     paddr_t base_addr;
     unsigned long offset;
+    /* Xen's mapping of this hart's interrupt files, to send MSIs to them. */
+    void __iomem *files_va;
 };
 
 struct imsic_config {
@@ -112,6 +116,8 @@ struct vimsic_state {
      * h/w IMSIC VS-file -> vsfile_cpu < NR_CPUS
      */
     unsigned int vsfile_cpu;
+    /* Xen's mapping of the h/w IMSIC VS-file, NULL while there is none. */
+    void __iomem *vsfile_va;
 };
 
 static inline bool imsic_is_hw_vsfile(unsigned int vsfile_cpu)
@@ -147,4 +153,6 @@ void imsic_vsfile_attach(struct vcpu *v);
 
 void cf_check imsic_migrate_vcpu(struct vcpu *curr);
 
+int vcpu_imsic_inject(const struct vcpu *v, unsigned int iid);
+
 #endif /* RISCV_IMSIC_H */
-- 
2.56.1


