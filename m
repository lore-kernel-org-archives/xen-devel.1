Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6883F606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ldvomYNJ
Received: from list by lists.xenproject.org with outflank-mailman.1552015.1723705 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSid-0002dC-B1; Tue, 29 Dec 2026 08:38:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552015.1723705; Tue, 29 Dec 2026 08:38:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSid-0002cl-6u; Tue, 29 Dec 2026 08:38:07 +0000
Received: by outflank-mailman (input) for mailman id 1552015;
 Tue, 29 Dec 2026 08:38:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xiSib-0002aj-P5
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 08:38:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiSia-004okW-Gx
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 09:38:04 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b33715e-2eae-0a2a0a5409dd-0a2a4506cf66-20
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:38:04 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b33716c-3eaf-0a2a45060019-d155802fdc92-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:38:04 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so55122495e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 00:38:04 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm47038905f8f.33.2026.12.29.00.38.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:38:03 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533484; x=1799138284; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfJZe3dsPH4FuAkGz24PDIY1vhzyE8JVXhGKQY2gugk=;
        b=ldvomYNJvZPw3RC49BH7UBQg3pm8RWLbaQOh489NaLTTrezxSAWwEYk0uqmq/5DXAn
         WYpHwqRk4eIEyzl4hq4VcvMiUY5EKJYUN0wE+Gms+ZyklFBySa45LldrONIgVnDXu9N8
         ljurccrjwplgfcDADLyW9H0pg1b+j0c1+8plZIMyYUQe2P8ejyFHzM5r+eY6oKxO4iV/
         7uwjgqvTsnbypIiAU+sfVjuZVtsHARK6+dVgi/aC95wSB259nZ5ERbPyXu4Ta3vh8hdt
         tUQN+vxJ+5q4snxICWxH7mQGFHgyrYYCGzMhQPpVceIL5CkJeP03k8dN1dxXemuu09YV
         bGpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533484; x=1799138284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfJZe3dsPH4FuAkGz24PDIY1vhzyE8JVXhGKQY2gugk=;
        b=TKrIpsmfx+aKO8JcwQAGvglhSrApGyUfPIhC+eycmUN+iBPIDH3wDnwhKRrOqQrZue
         8KvO3E0MD9B7Prz4pIPyFSYIIVIOrU8CJIJNdiCqaTmKc82C8gVl+GSZ8KPcWgHiNgKu
         NkeBs3r/PGuYiAIFfO0+aI2HqE/LNhwagSOclt/EvUxpUPxgLMghjl5M6aFrFCF4ZWlP
         nRmHnhaDl//sM0Du8v0FxESBOpyptTrQ1O7LWiyWuHsltfXsBdkI0RQQ0EqvJphYRq/L
         cuvxfje5MB120GUwXIw/NOi1nGVCd7nSd1VOcFq0+dVa6jd0v5XadY2qM1xLXVWeCGTO
         LGgg==
X-Gm-Message-State: AB4q+uHd3KsnPvGCjbgEjT6Olhf3408AT5FKV5zMdpThH/EsI9uQmYn4
	f3NAS+Z+xDa7+T3UttXmnaxAMMa0W9+buPxHbv4TBNMXU9AgXk/gfPHQGX47cccDJOvWKMo4fkh
	4QfqlJuc=
X-Gm-Gg: AZFdTZfOs+qIqLGGSICAEjnarquun9vsumXdfaDkFOR744LIytF048QioY+CLwnOxZ/
	ymKFYXHIEHnPqljgd92sMMzvMHAGuVWj/840N6B4buiCJmkRghBxfuvb3ehzsePMe5SBZanlnD/
	6RFFVURsbhxXzS41VDWMuvLWSvuc2xXd3pAdwHbQDJOSCFvnuslvn37/wBh1nqX/2cuRJF/C2eP
	BUp/wcyKedLam1si6OgswXs6+tKpXQUUS5AR9FUezz844XrRGG/C23so8ia17AQOHsmJTt0a4eT
	2DzZ8b73HhhZcUbhYqURItqcWvG7wu1KoBAilNLf4oaQgG7EaTcuJhm48f55SsNycrZ+8bJVa0I
	GsNso/u5tctVEsoESW753245sOLBaYjiBcpADO1LI6YSRyGV68K/OEsEysc51JVqCuh1BW2S4eO
	3PQob7M0YdaYWznK70Jx3MeFvhgdW6Y0IoMwi2UuKnn1QRz0YZ9jvWAaQXFk8Kdc2/Z6dzEJHgn
	CeGnirS1M+B6ituugWCnRNZHfrEJWyF+fjxTVC4mBGi4hcl+wGTNypAMfnHR6OkBcYrmC7DHu2v
	V61GNA23R1jiJCSPtzGT2uD/NmAKIyhtnhSG2ihbODHe9D5nsO4htoQiJ8gCA5t9oFf9v6fUIJF
	ttCN6YgCbvsRMhH9ozU1uR6Y=
X-Received: by 2002:a05:600c:a00e:b0:4bd:ba56:1019 with SMTP id 5b1f17b1804b1-4bdcf8b47a3mr376745695e9.19.1798533483871;
        Tue, 29 Dec 2026 00:38:03 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 09:38:01 +0100
Subject: [PATCH 1/2] xen/riscv: implement d-cache maintenance with Zicbom
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-riscv-dcache-zicbom-v1-1-cefa0632d2bf@baylibre.com>
References: <20261229-riscv-dcache-zicbom-v1-0-cefa0632d2bf@baylibre.com>
In-Reply-To: <20261229-riscv-dcache-zicbom-v1-0-cefa0632d2bf@baylibre.com>
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Doug Goldstein <cardoe@cardoe.com>, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-16d1c6/1798533484-84301099-8422FB74/0/0
X-purgate-type: clean
X-purgate-size: 8292
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clean_dcache_va_range() and clean_and_invalidate_dcache_va_range() do
nothing, so flush_page_to_ram() leaves the content of a scrubbed page in
the d-cache. Guests are free to map their memory as non-cacheable, as
henvcfg.PBMTE is set, and can hence read from RAM what the previous owner
of the page had left there.

Devices whose DMA isn't coherent depend on the same functions.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/cpufeature.c             | 79 +++++++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/cpufeature.h |  3 +-
 xen/arch/riscv/include/asm/insn-defs.h  | 13 ++++++
 xen/arch/riscv/include/asm/page.h       | 39 +++++++++++++---
 4 files changed, 127 insertions(+), 7 deletions(-)

diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
index 32a464d572..14824e0293 100644
--- a/xen/arch/riscv/cpufeature.c
+++ b/xen/arch/riscv/cpufeature.c
@@ -20,7 +20,10 @@
 
 #include <asm/cpufeature.h>
 #include <asm/csr.h>
+#include <asm/extable.h>
 #include <asm/fixmap.h>
+#include <asm/insn-defs.h>
+#include <asm/page.h>
 
 #ifdef CONFIG_ACPI
 # error "cpufeature.c functions should be updated to support ACPI"
@@ -95,6 +98,8 @@ static __ro_after_init DECLARE_BITMAP(guest_isa, RISCV_ISA_EXT_MAX);
 /* "riscv,isa" string corresponding to guest_isa, shared by all domains. */
 static char *__ro_after_init guest_isa_str;
 
+unsigned int __ro_after_init cbom_block_size;
+
 static int __init dt_get_cpuid_from_node(const struct dt_device_node *cpu,
                                          unsigned long *dt_cpuid)
 {
@@ -188,6 +193,7 @@ static const struct riscv_isa_ext_entry __initconstrel riscv_isa_ext[] = {
     RISCV_ISA_EXT_ENTRY(c,              ANY),
     RISCV_ISA_EXT_ENTRY(v,              NONE),
     RISCV_ISA_EXT_ENTRY(h,              NONE),
+    RISCV_ISA_EXT_ENTRY(zicbom,         NONE),
     RISCV_ISA_EXT_ENTRY(zicntr,         ANY),
     RISCV_ISA_EXT_ENTRY(zicsr,          ANY),
     RISCV_ISA_EXT_ENTRY(zifencei,       ANY),
@@ -683,6 +689,52 @@ static bool __init probe_hw_ad_update(void)
     return a_set;
 }
 
+/*
+ * Return the cache block size @prop gives in the CPU nodes, or 0 if it isn't
+ * a valid one common to all CPUs.
+ */
+static unsigned int __init dt_get_cache_block_size(const char *prop)
+{
+    const struct dt_device_node *cpus = dt_find_node_by_path("/cpus");
+    const struct dt_device_node *cpu;
+    uint32_t size = 0;
+
+    dt_for_each_child_node(cpus, cpu)
+    {
+        uint32_t val;
+
+        if ( !dt_device_type_is_equal(cpu, "cpu") ||
+             !dt_device_is_available(cpu) )
+            continue;
+
+        if ( !dt_property_read_u32(cpu, prop, &val) || !val ||
+             (size && (val != size)) )
+            return 0;
+
+        size = val;
+    }
+
+    /* The size of a cache block is a power of 2. */
+    return multiple_bits_set(size) ? 0 : size;
+}
+
+/* cbo.clean and cbo.flush trap if M-mode has left menvcfg.CBCFE clear. */
+static bool __init probe_cbo(void)
+{
+    asm_inline goto (
+        ASM_ZICBOM("1: cbo.clean (%[va])")
+        ASM_EXTABLE(1b, %l[fault])
+        :
+        : [va] "r" (&cbom_block_size)
+        : "memory"
+        : fault );
+
+    return true;
+
+ fault:
+    return false;
+}
+
 void __init riscv_fill_hwcap(void)
 {
     unsigned int i;
@@ -723,6 +775,33 @@ void __init riscv_fill_hwcap(void)
               "Firmware (M-mode) left mstateen0.SE0 (bit 63) clear\n"
               "Please update OpenSBI / M-mode firmware\n");
 
+    if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_zicbom) )
+    {
+        unsigned int size = dt_get_cache_block_size("riscv,cbom-block-size");
+
+        if ( !size )
+            printk(XENLOG_WARNING
+                   "Zicbom: no usable \"riscv,cbom-block-size\"; ignored\n");
+        else if ( !probe_cbo() )
+            printk(XENLOG_WARNING
+                   "Zicbom: not enabled by M-mode firmware; ignored\n");
+        else
+            cbom_block_size = size;
+    }
+
+    /*
+     * Zicbom isn't mandatory: without it the d-cache is never cleaned, which
+     * is fine as long as nothing bypasses it. Report it, as a platform may
+     * have its own cache operations, to be wired up in cbo_va_range().
+     */
+    if ( !cbom_block_size )
+    {
+        __clear_bit(RISCV_ISA_EXT_zicbom, riscv_isa);
+        printk(XENLOG_WARNING
+               "Zicbom unavailable: the d-cache is never cleaned; wire up "
+               "this platform's cache operations in cbo_va_range()\n");
+    }
+
     /*
      * Zihintpause isn't mandatory: the encoding used by cpu_relax() is a
      * HINT which executes as a no-op on hardware without the extension.
diff --git a/xen/arch/riscv/include/asm/cpufeature.h b/xen/arch/riscv/include/asm/cpufeature.h
index d42189e8eb..245c1b6801 100644
--- a/xen/arch/riscv/include/asm/cpufeature.h
+++ b/xen/arch/riscv/include/asm/cpufeature.h
@@ -28,7 +28,8 @@ enum riscv_isa_ext_id {
     RISCV_ISA_EXT_m,
     RISCV_ISA_EXT_q,
     RISCV_ISA_EXT_v,
-    RISCV_ISA_EXT_zicntr = RISCV_ISA_EXT_BASE,
+    RISCV_ISA_EXT_zicbom = RISCV_ISA_EXT_BASE,
+    RISCV_ISA_EXT_zicntr,
     RISCV_ISA_EXT_zicsr,
     RISCV_ISA_EXT_zifencei,
     RISCV_ISA_EXT_zihintpause,
diff --git a/xen/arch/riscv/include/asm/insn-defs.h b/xen/arch/riscv/include/asm/insn-defs.h
index 1bcdbfde3f..94dfdb1902 100644
--- a/xen/arch/riscv/include/asm/insn-defs.h
+++ b/xen/arch/riscv/include/asm/insn-defs.h
@@ -7,4 +7,17 @@
     asm volatile ( "hfence.vvma %z0, %z1" \
                   :: "rJ" (vaddr), "rJ" (asid) : "memory" )
 
+/* Zicbom is probed at boot, so it can't be part of -march. */
+#define ASM_ZICBOM(insn)      \
+    ".option push\n"          \
+    ".option arch, +zicbom\n" \
+    insn "\n"                 \
+    ".option pop\n"
+
+#define CBO_CLEAN(vaddr) \
+    asm volatile ( ASM_ZICBOM("cbo.clean (%0)") :: "r" (vaddr) : "memory" )
+
+#define CBO_FLUSH(vaddr) \
+    asm volatile ( ASM_ZICBOM("cbo.flush (%0)") :: "r" (vaddr) : "memory" )
+
 #endif /* RISCV_INSN_DEFS_H */
diff --git a/xen/arch/riscv/include/asm/page.h b/xen/arch/riscv/include/asm/page.h
index 7a2ac2be4d..fb6dd1c1ce 100644
--- a/xen/arch/riscv/include/asm/page.h
+++ b/xen/arch/riscv/include/asm/page.h
@@ -8,10 +8,13 @@
 #include <xen/bug.h>
 #include <xen/const.h>
 #include <xen/errno.h>
+#include <xen/macros.h>
 #include <xen/types.h>
 
 #include <asm/atomic.h>
+#include <asm/insn-defs.h>
 #include <asm/page-bits.h>
+#include <asm/system.h>
 
 #define VPN_MASK                    (PAGETABLE_ENTRIES - 1UL)
 
@@ -196,21 +199,45 @@ static inline bool pte_is_superpage(pte_t p, unsigned int level)
     return (level > 0) && pte_is_mapping(p);
 }
 
+/* Size of the blocks Zicbom operates on, 0 if Zicbom can't be used. */
+extern unsigned int cbom_block_size;
+
+static always_inline void cbo_va_range(const void *p, unsigned long size,
+                                       bool invalidate)
+{
+    const unsigned long block_size = cbom_block_size;
+    unsigned long va = (unsigned long)p;
+    const unsigned long end = va + size;
+
+    if ( !block_size || !size )
+        return;
+
+    for ( va = ROUNDDOWN(va, block_size); va < end; va += block_size )
+    {
+        if ( invalidate )
+            CBO_FLUSH(va);
+        else
+            CBO_CLEAN(va);
+    }
+
+    /*
+     * Make sure the operations above, which fences treat as writes, are
+     * complete before continuing. fence.i doesn't order them.
+     */
+    RISCV_FENCE(w, iorw);
+}
+
 static inline int clean_and_invalidate_dcache_va_range(const void *p,
                                                        unsigned long size)
 {
-#ifndef CONFIG_QEMU_PLATFORM
-# error "should clean_and_invalidate_dcache_va_range() be updated?"
-#endif
+    cbo_va_range(p, size, true);
 
     return 0;
 }
 
 static inline int clean_dcache_va_range(const void *p, unsigned long size)
 {
-#ifndef CONFIG_QEMU_PLATFORM
-# error "should clean_dcache_va_range() be updated?"
-#endif
+    cbo_va_range(p, size, false);
 
     return 0;
 }

-- 
2.43.0


