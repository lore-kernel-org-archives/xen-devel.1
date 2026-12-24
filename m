Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0734606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJ+TQfcU
Received: from list by lists.xenproject.org with outflank-mailman.1548263.1722538 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSB-0005pG-G4; Thu, 24 Dec 2026 16:14:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548263.1722538; Thu, 24 Dec 2026 16:14:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglSA-0005j7-5s; Thu, 24 Dec 2026 16:14:06 +0000
Received: by outflank-mailman (input) for mailman id 1548263;
 Thu, 24 Dec 2026 16:14:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglS5-0004tN-ND
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:14:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglS5-00EDuG-3T
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:14:01 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b8-8faa-0a2a0a5109dd-0a2a4502872e-20
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:01 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c8-4900-0a2a45020019-d155da30a444-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:14:01 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so569494166b.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:14:01 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:00 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128840; x=1798733640; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NajCfvmXeYLgt9HAZ0NacJcS5aAeV8SglH64zozOH1g=;
        b=hJ+TQfcUHmoTfhGYq2av7UdlfoNhWUf6Fi+5HUYkBjuj3xxOSyzu/nPxaJ7c7oelt+
         m4RVxIKe598MTMcGXTG5sSUCDCiJOkiIdm+5tRpIe2u+C81bD2KyS15ler3WZYFelozO
         fAK3ZePgzwRLPcWAWkOzJ6NseCWEBW7dmI1KzNR1OR//pvOXRPvUhNc1jHqT7sl/jDRe
         cCr6ez7qkbrt/x/ma0tg5ZEzDpzgqXX8FdPvOv0onf8ioGAac2G9KLEwZyCnypjt03S/
         sSOk0uPkPiCOHcY0m2lDWsCk6oGCbeVcNO1AtmSg5PzkxmlYlaAcoO4PRMJqAYwC1Y1V
         Qm0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128840; x=1798733640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NajCfvmXeYLgt9HAZ0NacJcS5aAeV8SglH64zozOH1g=;
        b=wz9xjTL1nbq2le9iN6XJ9At8OqdmDQgLn/5cWIvKGd58yu9SP3CZTU63bkIabIp1qc
         qI+cRV2381sHOeOXIEV+mYpR9Yn94ydXTsB6yrCIhqSDFbnZeNmPclcMhRDYrK7P0j8r
         SfwOWlLEpagkIdPZH/xatTUU4fO38g0cVcPZ2+/xzFKZhGl7vWUQ7laBCNg3bdnJqOUa
         vXH3GWXhVx7qnvUAh8Du3zkRySRY7XpCMD3uNVi4iVWU4WHpddQrb5o5CmRL5lspuGU1
         cvjn897lpFw80JO77R2AmYE4Tj+/gZZB8pPQ8bzwuduvT0vG0nfkFswWEqJvH8zCOSkW
         q1dg==
X-Gm-Message-State: AB4q+uFkcnGbmHTG6ODNCr4knZKYwvw6eY0Xx9l9bZDDcJ1LXRC2SRxe
	2Uvq1zYmBtkbCkhtAX90+DlcVxvmU9eTGEgFl0f6SnhKhZUGBVaI6rgTkj2X6Q==
X-Gm-Gg: AZFdTZdjatJXSlVti4vo1By3H9e9hzc+KUYNmg0BEikbpfi7H8fNPTxlrKspczr+iXL
	z8TPGhkzKYK6J7LnxbcwXXVZ1KS+opP6dUQNeZzN9fjryrUfn6V1EUKm3VecllkKWLoCgvqPuNz
	7LS1wXfj/i+bTfOTb7vnfq98eFek8uzCcJtV6AXcwNFJl1Bhz/kG/WMKTe4oJY/k4rr+pqpG6FP
	+mfXLc6qfDhgsAejLdLXDuNYXCwuiUXyggfvQUNeobyux6rG8GOTV0Vf7a832KM5S3Z9M957ohi
	DaIMxWfh8M28Gljwm9KbReXZWbEswWP93ASP1v0UVySLCgsmCjWgYWDnXwjCleDCfQXAUN2FxKS
	0MzY0DyrUIO/8hxqlJ9b8/6olynCrxD84LzV0xodtvAgj4UaQW3yVYHVK3hR2LXf66HiCl1LV71
	eBALlAFIRdBUeeKsiQI7Z2f7aM16Twg6nwz1z/TuZkB5FIubBJoMz+Kn4sCPOJo6Yl86fmdQNJW
	oAmEefEkCcZKyR3HHE4htRhxLtGnMwtfVU/Vc161pdgVcd5mzaR+9UgDRfcgg0fSrfZY/8nf7wv
	exnFHrCeIH47Ztw1FZO6E/DOosXxbfuoCnFajO3qVbOBHxChhzd/yeApII437ZdQzCK/zzoyPVt
	bdCYg4YZtAP1b3A==
X-Received: by 2002:a17:907:9d1a:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c59ea7f83cbmr651532666b.11.1798128840468;
        Thu, 24 Dec 2026 08:14:00 -0800 (PST)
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
	Stefano Stabellini <sstabellini@kernel.org>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v5 22/39] xen/riscv: add basic VGEIN management for AIA guests
Date: Thu, 24 Dec 2026 17:12:56 +0100
Message-ID: <fba2255a6c7f5a0722a15bc9bead66b7a829cd00.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798128841-FA12B6C6-2718FE38/0/0
X-purgate-type: clean
X-purgate-size: 7980
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It was decided to add support for IMSIC from the start instead of having APLIC
operate in direct delivery mode, as it requires a trap-and-emulation approach,
which is not optimal from a performance standpoint.

AIA provides a hardware-accelerated mechanism for delivering external
interrupts to domains via "guest interrupt files" located in IMSIC.
A single physical hart can implement multiple such files (up to GEILEN),
allowing several virtual harts to receive interrupts directly from hardware.

Introduce per-CPU tracking of guest interrupt file identifiers (VGEIN)
for systems implementing AIA specification. Each CPU maintains
a bitmap describing which guest interrupt files are currently in use.

Implement helpers to initialize the bitmap based on the number of available
guest interrupt files (GEILEN), assign a VGEIN to a vCPU, and release it
when no longer needed.

vgein_release() takes the pCPU the VGEIN belongs to explicitly rather
than relying on v->processor, as the two may differ: a vCPU moved to
another pCPU has to release the VGEIN of the pCPU it leaves, while
v->processor already names the new one. As the bitmap of a pCPU may thus
be changed from another pCPU, it is protected by a lock.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Acked-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
vgein_assign() gets its first user in "xen/riscv: introduce IMSIC h/w
interrupt file attaching to vcpu", and vgein_release() one taking the
VGEIN of another pCPU in "xen/riscv: save and clear the old IMSIC
VS-file on vCPU migration".
---
Changes in v5:
 - Nothing changed. Only rebase.
---
Changes in v4:
 - Include <xen/sched.h> here, as this is where v gets dereferenced.
 - Move ahead of the patches using vgein_assign() and vgein_release(),
   introducing them here instead of replacing stubs, and explain in the
   commit message why vgein_release() takes the pCPU and the bitmap is
   protected by a lock.
---
Changes in v3:
 - Add Acked-by: Jan Beulich <jbeulich@suse.com>.
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>.
---
Changes in v2:
 - make vgein_init() pCPU agnostic as it is working with CSR which could be
   read only on local pCPU itself.
 - Move introduction of vgein_ctrl->owners[] to separate patch.
 - Add ASSERT() and re-init vgein->bmp with 0.
 - Update the commit message (drop the last sentence as ->hstatus isn't
   filled anymore in in vgein_*() functions).
 - Introduce vgein_deinit().
---
---
 xen/arch/riscv/aia.c             | 147 +++++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/aia.h |   5 ++
 2 files changed, 152 insertions(+)

diff --git a/xen/arch/riscv/aia.c b/xen/arch/riscv/aia.c
index e31c9c2d24b6..b330da918154 100644
--- a/xen/arch/riscv/aia.c
+++ b/xen/arch/riscv/aia.c
@@ -1,11 +1,31 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 
+#include <xen/bitops.h>
+#include <xen/cpu.h>
 #include <xen/errno.h>
 #include <xen/init.h>
+#include <xen/sched.h>
 #include <xen/sections.h>
+#include <xen/spinlock.h>
 #include <xen/types.h>
 
+#include <asm/aia.h>
 #include <asm/cpufeature.h>
+#include <asm/csr.h>
+#include <asm/current.h>
+
+struct vgein_ctrl {
+    /* The least-significant bits are implemented first, apart from bit 0 */
+    unsigned long bmp;
+    spinlock_t lock;
+    unsigned int geilen;
+};
+
+/*
+ * VGEIN control structure for each physical CPU to track which VS (guest)
+ * interrupt file IDs are in use.
+ */
+static DEFINE_PER_CPU(struct vgein_ctrl, vgein);
 
 static bool __ro_after_init _aia_usable;
 
@@ -14,10 +34,137 @@ bool aia_usable(void)
     return _aia_usable;
 }
 
+/* HGEIE is a per-hart CSR, so this has to run on the CPU being initialized. */
+static int vgein_init(void)
+{
+    struct vgein_ctrl *vgein = &this_cpu(vgein);
+
+    spin_lock_init(&vgein->lock);
+
+    csr_write(CSR_HGEIE, ~0UL);
+    vgein->geilen = flsl(csr_read(CSR_HGEIE) >> 1);
+    csr_write(CSR_HGEIE, 0);
+
+    vgein->bmp = 0;
+
+    if ( !vgein->geilen )
+        return -EOPNOTSUPP;
+
+    return 0;
+}
+
+static void vgein_deinit(void)
+{
+    csr_write(CSR_HGEIE, 0);
+}
+
+static int cf_check cpu_callback(struct notifier_block *nfb,
+                                 unsigned long action, void *hcpu)
+{
+    unsigned int cpu = (unsigned long)hcpu;
+    int rc = 0;
+
+    switch ( action )
+    {
+    case CPU_STARTING:
+        rc = vgein_init();
+        if ( rc )
+            printk(XENLOG_ERR "AIA: failed to init vgein for CPU%u: %d\n",
+                   cpu, rc);
+        break;
+
+    case CPU_DYING:
+        vgein_deinit();
+        break;
+    }
+
+    return notifier_from_errno(rc);
+}
+
+static struct notifier_block cpu_nfb = {
+    .notifier_call = cpu_callback,
+};
+
 void __init aia_init(void)
 {
+    int rc;
+
     if ( !riscv_isa_extension_available(NULL, RISCV_ISA_EXT_ssaia) )
+    {
+        dprintk(XENLOG_WARNING, "SSAIA isn't present in riscv,isa\n");
+        return;
+    }
+
+    if ( (rc = vgein_init()) )
+    {
+        dprintk(XENLOG_ERR, "vgein_init() failed: %d\n", rc);
         return;
+    }
 
     _aia_usable = true;
+
+    register_cpu_notifier(&cpu_nfb);
+}
+
+unsigned int vgein_assign(struct vcpu *v)
+{
+    unsigned int vgein_id;
+    struct vgein_ctrl *vgein = &per_cpu(vgein, v->processor);
+    unsigned long *bmp = &vgein->bmp;
+    unsigned long flags;
+
+    if ( !vgein->geilen )
+        return 0;
+
+    spin_lock_irqsave(&vgein->lock, flags);
+    /*
+     * The vgein_id shouldn't be zero, as it will indicate that no guest
+     * external interrupt source is selected for VS-level external interrupts
+     * according to RISC-V privileged spec:
+     *   Hypervisor Status Register (hstatus) in RISC-V privileged spec:
+     *
+     *   The VGEIN (Virtual Guest External Interrupt Number) field selects
+     *   a guest external interrupt source for VS-level external interrupts.
+     *   VGEIN is a WLRL field that must be able to hold values between zero
+     *   and the maximum guest external interrupt number (known as GEILEN),
+     *   inclusive.
+     *   When VGEIN=0, no guest external interrupt source is selected for
+     *   VS-level external interrupts.
+     *
+     * So start to search from bit number 1.
+     */
+    vgein_id = find_next_zero_bit(bmp, vgein->geilen + 1, 1);
+
+    if ( vgein_id > vgein->geilen )
+        vgein_id = 0;
+    else
+        __set_bit(vgein_id, bmp);
+
+    spin_unlock_irqrestore(&vgein->lock, flags);
+
+#ifdef VGEIN_DEBUG
+    gprintk(XENLOG_DEBUG, "%s: %pv: vgein_id(%u), xen_cpu%u_bmp=%#lx\n",
+            __func__, v, vgein_id, v->processor, *bmp);
+#endif
+
+    return vgein_id;
+}
+
+void vgein_release(struct vcpu *v, unsigned int vgein_id, unsigned int cpu)
+{
+    unsigned long flags;
+    struct vgein_ctrl *vgein = &per_cpu(vgein, cpu);
+
+    if ( !vgein_id )
+        return;
+
+    spin_lock_irqsave(&vgein->lock, flags);
+    if ( !__test_and_clear_bit(vgein_id, &vgein->bmp) )
+        ASSERT_UNREACHABLE();
+    spin_unlock_irqrestore(&vgein->lock, flags);
+
+#ifdef VGEIN_DEBUG
+    gprintk(XENLOG_DEBUG, "%s: %pv: vgein_id(%u), xen_cpu%u_bmp=%#lx\n",
+            __func__, v, vgein_id, cpu, vgein->bmp);
+#endif
 }
diff --git a/xen/arch/riscv/include/asm/aia.h b/xen/arch/riscv/include/asm/aia.h
index aaa4bf91fc75..8e4eb2f6b14e 100644
--- a/xen/arch/riscv/include/asm/aia.h
+++ b/xen/arch/riscv/include/asm/aia.h
@@ -3,8 +3,13 @@
 #ifndef RISCV_AIA_H
 #define RISCV_AIA_H
 
+struct vcpu;
+
 bool aia_usable(void);
 
 void aia_init(void);
 
+unsigned int vgein_assign(struct vcpu *v);
+void vgein_release(struct vcpu *v, unsigned int vgein_id, unsigned int cpu);
+
 #endif /* RISCV_AIA_H */
-- 
2.56.1


