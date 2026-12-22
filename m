Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC46606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQ4eWQhN
Received: from list by lists.xenproject.org with outflank-mailman.1544916.1720043 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfx5m-0003iE-JX; Tue, 22 Dec 2026 10:27:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544916.1720043; Tue, 22 Dec 2026 10:27:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfx5m-0003i7-Gi; Tue, 22 Dec 2026 10:27:38 +0000
Received: by outflank-mailman (input) for mailman id 1544916;
 Tue, 22 Dec 2026 10:27:37 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <cristian.andrei1423@gmail.com>) id 1xfx5k-0003i0-Pm
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 10:27:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfx5j-006CtJ-Ad
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:27:35 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <cristian.andrei1423@gmail.com>)
 id 6b2a5094-8faa-0a2a0a5109dd-0a2a450b95d0-6
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 11:27:35 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <cristian.andrei1423@gmail.com>)
 id 6b2a5097-b7e8-0a2a450b0019-d155802be5b6-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 11:27:35 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so4239385e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:27:35 -0800 (PST)
Received: from localhost ([2a02:2f0b:8a00:ce01:6b3c:1d7e:e03a:24f0])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda36873absm234293005e9.0.2026.12.22.02.27.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:27:33 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935255; x=1798540055; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tk6Xpn7WFbg4+UlaQrmkYYG7lG5uqgkwaDh/dgLpvtQ=;
        b=RQ4eWQhNt0ejZaMgu+qtLGtqo4QW2icYZ2ZU3PQCGPiq1wZSl5h8jsJSekTVMrdn5A
         Ymu+8O+U9C+FkFIo40lBagI0M4197zwqBbScp14D9idPv1Kcpr8KqOUjTbtRPCvbgG3u
         96exNQQdtQuPebKHvfpfoGGNBxT57CRp6Qdp29CbHqHqOvX9j9r5Jbq1CEN2mWLw0l/Y
         1CbzdDFLuI6QqbPGM4+lCE50Ehy0bV366gaFNUBJzvGXRDdvJ8HaBCBokkDPYxS8myHO
         3CmUrnXuNKuS5BMY9VFISBQ5FvdMZGjbvmlZswQJ6W3I8YpKoRxbjjHZsAmaLWFE+5Sq
         dIrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935255; x=1798540055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tk6Xpn7WFbg4+UlaQrmkYYG7lG5uqgkwaDh/dgLpvtQ=;
        b=QSbEyQScv8MT3fwgBb6lB42MHT3DEuwPLaai0SQaoFessk/EHSUQ/Uki2aXTtW841F
         RbJNZWglvh3/xPj7jxZAP+ts5PQo/NXOn6Y9a0hZdpGI3TBmscYONjcM5wn3hd/hLOwJ
         tYHDW8uJy63weFwOqcxZ9zueVGsMOStqBVRXHvuXA4gZBRwm6rgIjDAKwD9Fm/qniwBV
         9P2V0AZtLoqr0bvUxD7ZyL9pLlDwIeGcI2PskIaTvECsS0BrlTojMfROTLde2ujE4Wkc
         609A75HCagKVlw+/Kp9syYNfXqA6yzmt/WaWYk5Qq5Nm5k6HrLIpNBI5njFyCB8TpwhQ
         Om0w==
X-Gm-Message-State: AB4q+uFqRBls0vd0lZKkSns2WxmQfxaXSiuuUAVDs4G5hPfNB46S6v5U
	o/HiVMielRkIU09ld8N6b3ubiq5hNiA0Ss20jT7lZv1SwoweGSx0omGxt/PXLSmY
X-Gm-Gg: AZFdTZczkTisp9bJm4zh39dHEO0biviGgHGkVfisjWAEN32isarC24gfmufUjxWgHHU
	RPrB/6cWlRXngEy0OcGwoPBp1eLgqbP0Harg+ZjWG11avg+6XR06filWiJfAidlzN67niHlLprS
	udb6PneeVZJBw/aUFPaHn+LpKvhP3S4DHM6ZUxxlI7VCjalEKfoynygfO6D9y6b9TodSCAWB1FU
	mFKRSXdH6wXFSNwyehi0wLcHFPocotAvgAl04fzQfWx6N3MNbmx+TgVdphpiDdPZCu7ls5GkSRh
	V303lMNzgW+ljRlX65FTNwuYiYO7lg8uI/GqIkmM0EErPGu+su+/ye83W/atW5bXrG2BCYKViwr
	iF1lCZq+Kacx++bzheDXFymTHWMtNSKiGk99i0cga4ytP59yMSevAn3ICXHgTpv1CjsOeFTBDpU
	N2uD2TE7RVg5rKPL/R29pH6NKhcA/on6TS/Ss9jqhKwLtSjCZQ5WAC+sBxdGzTjt/dSjp3jQk9i
	jxevEApaau70tzoRylQKaZrzNQ1F3QFFpXDAHiXtuWqZ9QgAHHRqp+2Ed1IlG4H1SCYG9S5jEh+
	HEpTup+nSuUwqmBcafR1AAkxeBBz64QeMg0KZoru2ItQosb+DU7wqambUC03c7w=
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr30753625e9.0.1797935254424;
        Tue, 22 Dec 2026 02:27:34 -0800 (PST)
From: Cristian Andrei <cristian.andrei1423@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Denis Mukhin <dmukhin@ford.com>,
	Cristian Andrei <cristian.andrei1423@gmail.com>
Subject: [PATCH v3] xen/riscv: support riscv,isa-extensions devicetree property
Date: Tue, 22 Dec 2026 12:26:26 +0200
Message-ID: <20261222102626.28654-1-cristian.andrei1423@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797935255-AA6DA9EA-E35C101D/0/0
X-purgate-type: clean
X-purgate-size: 16283
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xen only parses the riscv,isa devicetree property, which Linux has
deprecated in favour of riscv,isa-base plus riscv,isa-extensions [1].
Xen panics if no CPU node has riscv,isa, so a devicetree using only
the new properties cannot boot Xen.

Use riscv,isa-extensions when the CPU node has a valid pair:
riscv,isa-extensions and riscv,isa-base must both be present,
and riscv,isa-base must match the base ISA Xen is built for
("rv64i" or "rv32i"). Otherwise, fall back to the legacy riscv,isa,
with a warning if the pair is present but invalid. Add a shared helper,
riscv_isa_ext_probe(), so that cpufeature.c and smpboot.c agree on
which property a CPU uses.

Currently, a CPU with neither property is skipped with a message.
Make this an error instead, as a skipped CPU is left out of the ISA
intersection and Xen could then use extensions that CPU lacks.

CPU nodes for which dt_get_cpuid_from_node() fails, i.e. without a
valid reg property, are still skipped: without a hart ID, Xen can
never start that hart and it never runs Xen code, so leaving it out of
the ISA intersection is harmless. The exception is the boot hart,
which is already running Xen; that case isn't detected yet. Add a
comment explaining this and a debug message when such a node is
skipped.

Add a per-CPU fallback so that any mix of new and legacy CPUs works.
This deviates from Linux, which skips CPUs without riscv,isa-extensions
and could assume extensions those CPUs lack.

Track the first CPU with a flag instead of testing whether the
intersection is empty: with riscv,isa-extensions a CPU's set can be
empty, which would make a later CPU look like the first one. This
can't happen with the legacy riscv,isa, where 'i' is always set.

dt_processor_hartid(), used during interrupt-controller setup, also
only reads riscv,isa. Make it use the new property too, with the same
legacy fallback.

[1] Linux commit aeb71e42caae ("dt-bindings: riscv: deprecate riscv,isa")

Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Signed-off-by: Cristian Andrei <cristian.andrei1423@gmail.com>
---

Changes in v3:
- Fall back to riscv,isa instead of panicking when the
riscv,isa-extensions/riscv,isa-base pair is invalid, in both
cpufeature.c and smpboot.c.
- Print the probe's messages with XENLOG_WARNING instead of
XENLOG_ERR, as now Xen continues.
- Mark riscv_isa_ext_probe() and dt_processor_hartid() __init.
- Replace the switch with an if, as only two outcomes are left.
- Use the node name in the panic messages, and reword them and the
smpboot.c message for the fallback.
- Update the commit message, the comment above riscv_isa_ext_probe()
and booting.txt for the fallback.

Tested on QEMU (virt, aia=aplic-imsic, -cpu rv64,svpbmt=on), debug
build:
- QEMU's own DT, 1 and 2 CPUs: boots
- only riscv,isa-extensions, 1 and 2 CPUs: boots
- only the legacy riscv,isa, 2 CPUs: boots
- mixed (CPU 0 new, CPU 1 legacy), 2 CPUs: boots
- CPU 1 with only one of riscv,isa-extensions and riscv,isa-base,
  plus riscv,isa (each way): boots, with a warning, using riscv,isa
- CPU 1 with riscv,isa-base "rv32i" and no riscv,isa: panics, as
  expected
- CPU 1 with only riscv,isa-extensions and no riscv,isa: panics, as
  expected
- CPU 1 with only riscv,isa-base and no riscv,isa, or without reg:
  cannot be tested in QEMU, as OpenSBI stops before Xen starts

 CHANGELOG.md                            |   3 +
 docs/misc/riscv/booting.txt             |   4 +-
 xen/arch/riscv/cpufeature.c             | 150 +++++++++++++++---------
 xen/arch/riscv/include/asm/cpufeature.h |   2 +
 xen/arch/riscv/smpboot.c                |  22 +++-
 5 files changed, 121 insertions(+), 60 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index f4798d13c5..70799649d5 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -27,6 +27,9 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
 ### Added
  - On Arm:
    - R-Car Gen5 PCI host controller support.
+ - On RISC-V:
+   - Support for riscv,isa-extensions devicetree cpu property, alongside
+     the legacy riscv,isa.
 
 ### Removed
  - On Arm:
diff --git a/docs/misc/riscv/booting.txt b/docs/misc/riscv/booting.txt
index 14212ed62f..2aa63f618f 100644
--- a/docs/misc/riscv/booting.txt
+++ b/docs/misc/riscv/booting.txt
@@ -2,7 +2,9 @@ System requirements
 ===================
 
 The following extensions are required by Xen. Xen panics at boot if any of
-them is missing from the riscv,isa property of the CPU nodes:
+them is missing from the riscv,isa or riscv,isa-extensions property of the
+CPU nodes, with the riscv,isa-extensions and riscv,isa-base pair taking
+precedence over the legacy riscv,isa when the pair is valid:
 - I, M, A, Zicsr, Zifencei:
   Base ISA Xen is compiled for.
 - C:
diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
index 32a464d572..3ebc9242cb 100644
--- a/xen/arch/riscv/cpufeature.c
+++ b/xen/arch/riscv/cpufeature.c
@@ -42,10 +42,11 @@ struct riscv_isa_ext_data {
  *
  * These flags express Xen's policy, not the ISA's rules: extensions which
  * are architecturally tied to one XLEN (Zilsd on RV32, say) need no special
- * treatment here, as they can only ever appear in the "riscv,isa" of a host
- * of that XLEN, and guest_isa is masked against the host ISA bitmap anyway.
- * They are only of use for extensions Xen chooses not to expose to guests of
- * a given width despite the hardware implementing them.
+ * treatment here, as they can only ever appear in the "riscv,isa" or
+ * "riscv,isa-extensions" of a host of that XLEN, and guest_isa is masked
+ * against the host ISA bitmap anyway. They are only of use for extensions
+ * Xen chooses not to expose to guests of a given width despite the hardware
+ * implementing them.
  */
 #define RISCV_ISA_EXT_GUEST_NONE 0
 #define RISCV_ISA_EXT_GUEST_RV32 (1U << 0)
@@ -455,10 +456,47 @@ static int __init riscv_isa_parse_string(const char *isa,
     return -EINVAL;
 }
 
-static void __init riscv_fill_hwcap_from_isa_string(void)
+/*
+ * Checks the state of the riscv,isa-extensions / riscv,isa-base properties
+ * in the DT.
+ * 0: use riscv,isa-extensions;
+ * -ENOENT: new binding absent, use legacy riscv,isa;
+ * -EINVAL: if only one of the pair is present or if riscv,isa-base doesn't
+ *          match the build, should fall back to riscv,isa
+ */
+int __init riscv_isa_ext_probe(const struct dt_device_node *cpu)
+{
+    const char *base;
+    const char *expected_base = IS_ENABLED(CONFIG_RISCV_64) ? "rv64i" : "rv32i";
+    bool isa_ext_exists = dt_property_read_bool(cpu, "riscv,isa-extensions");
+    bool isa_base_exists = !dt_property_read_string(cpu, "riscv,isa-base",
+                                                    &base);
+
+    if ( !isa_ext_exists && !isa_base_exists )
+        return -ENOENT;
+
+    if ( !isa_ext_exists || !isa_base_exists )
+    {
+        printk(XENLOG_WARNING "%s: need both riscv,isa-extensions and riscv,isa-base\n",
+               dt_node_full_name(cpu));
+        return -EINVAL;
+    }
+
+    if ( strcmp(base, expected_base) )
+    {
+        printk(XENLOG_WARNING "%s: riscv,isa-base \"%s\" doesn't match %s\n",
+               dt_node_full_name(cpu), base, expected_base);
+        return -EINVAL;
+    }
+
+    return 0;
+}
+
+static void __init riscv_fill_hwcap_from_dt(void)
 {
     const struct dt_device_node *cpus = dt_find_node_by_path("/cpus");
     const struct dt_device_node *cpu;
+    bool first_cpu = true;
 
     if ( !cpus )
     {
@@ -471,6 +509,7 @@ static void __init riscv_fill_hwcap_from_isa_string(void)
         DECLARE_BITMAP(this_isa, RISCV_ISA_EXT_MAX);
         const char *isa;
         unsigned long cpuid;
+        int ret;
 
         bitmap_zero(this_isa, RISCV_ISA_EXT_MAX);
 
@@ -480,58 +519,60 @@ static void __init riscv_fill_hwcap_from_isa_string(void)
         if ( !dt_device_is_available(cpu) )
             continue;
 
+        /*
+         * Without a valid reg property there is no hart ID, so Xen can never
+         * start this hart and it never runs Xen code. Leaving it out of the
+         * ISA intersection is therefore harmless. The exception is the boot
+         * hart, which is already running Xen. That case isn't detected yet.
+         */
         if ( dt_get_cpuid_from_node(cpu, &cpuid) < 0 )
-            continue;
-
-        if ( dt_property_read_string(cpu, "riscv,isa", &isa) )
         {
-            printk("Unable to find \"riscv,isa\" devicetree entry "
-                   "for DT's cpu%ld node\n", cpuid);
+            printk(XENLOG_DEBUG "%s: no hart ID, skipping this CPU node\n",
+                   dt_node_full_name(cpu));
             continue;
         }
 
-        for ( unsigned int i = 0; (isa[i] != '\0'); i++ )
-            if ( !isdigit(isa[i]) && (isa[i] != '_') && !islower(isa[i]) )
-                panic("According to DT binding riscv,isa must be lowercase\n");
+        ret = riscv_isa_ext_probe(cpu);
 
-        if ( riscv_isa_parse_string(isa, this_isa) )
-            panic("Check riscv,isa in dts file\n");
-
-        if ( bitmap_empty(riscv_isa, RISCV_ISA_EXT_MAX) )
-            bitmap_copy(riscv_isa, this_isa, RISCV_ISA_EXT_MAX);
+        /* Try riscv,isa-extensions, fall back to the deprecated riscv,isa */
+        if ( ret == 0 )
+        {
+            for ( unsigned int i = 0; i < ARRAY_SIZE(riscv_isa_ext); i++ )
+                if ( dt_property_match_string(cpu, "riscv,isa-extensions",
+                                              riscv_isa_ext[i].name) >= 0 )
+                    __set_bit(riscv_isa_ext[i].id, this_isa);
+        }
         else
-            bitmap_and(riscv_isa, riscv_isa, this_isa, RISCV_ISA_EXT_MAX);
-    }
-}
-
-static bool __init has_isa_extensions_property(void)
-{
-    const struct dt_device_node *cpus = dt_find_node_by_path("/cpus");
-    const struct dt_device_node *cpu;
-
-    if ( !cpus )
-    {
-        printk("Missing /cpus node in the device tree?\n");
-        return false;
-    }
-
-    dt_for_each_child_node(cpus, cpu)
-    {
-        const char *isa;
+        {
+            if ( ret == -EINVAL )
+                printk(XENLOG_WARNING "%s: invalid riscv,isa-base/riscv,isa-extensions, falling back to riscv,isa\n",
+                       dt_node_full_name(cpu));
 
-        if ( !dt_device_type_is_equal(cpu, "cpu") )
-            continue;
+            if ( dt_property_read_string(cpu, "riscv,isa", &isa) )
+                panic("%s: no valid \"riscv,isa-base\" or \"riscv,isa-extensions\" and no \"riscv,isa\"\n",
+                      dt_node_full_name(cpu));
 
-        if ( !dt_device_is_available(cpu) )
-            continue;
+            for ( unsigned int i = 0; isa[i] != '\0'; i++ )
+                if ( !isdigit(isa[i]) && (isa[i] != '_') && !islower(isa[i]) )
+                    panic("According to DT binding riscv,isa must be lowercase\n");
 
-        if ( dt_property_read_string(cpu, "riscv,isa-extensions", &isa) )
-            continue;
+            if ( riscv_isa_parse_string(isa, this_isa) )
+                panic("%s: riscv,isa failed to parse \"%s\"\n",
+                      dt_node_full_name(cpu), isa);
+        }
 
-        return true;
+        /*
+         * The intersection may legitimately become empty, so don't use
+         * bitmap_empty(riscv_isa) to detect the first CPU.
+         */
+        if ( first_cpu )
+        {
+            bitmap_copy(riscv_isa, this_isa, RISCV_ISA_EXT_MAX);
+            first_cpu = false;
+        }
+        else
+            bitmap_and(riscv_isa, riscv_isa, this_isa, RISCV_ISA_EXT_MAX);
     }
-
-    return false;
 }
 
 bool riscv_isa_extension_available(const unsigned long *isa_bitmap,
@@ -690,16 +731,10 @@ void __init riscv_fill_hwcap(void)
     bool all_extns_available = true;
     unsigned long tmp;
 
-    riscv_fill_hwcap_from_isa_string();
+    riscv_fill_hwcap_from_dt();
 
     if ( bitmap_empty(riscv_isa, RISCV_ISA_EXT_MAX) )
-    {
-        const char *failure_msg = has_isa_extensions_property() ?
-                                  "\"riscv,isa-extension\" isn't supported" :
-                                  "\"riscv,isa\" parsing failed";
-
-        panic("HW capabilities parsing failed: %s\n", failure_msg);
-    }
+        panic("HW cap: no usable CPU node found or ISA intersection is empty\n");
 
     if ( csr_read_safe(CSR_STIMECMP, &tmp) )
     {
@@ -707,9 +742,10 @@ void __init riscv_fill_hwcap(void)
                 "SSTC detected; supported for Xen use, but not for guests\n");
 
         /*
-         * As there is no any guarantee that SSTC will be added to riscv,isa
-         * property by OpenSBI(it doesn't add it now) or whatever ran before
-         * Xen, it is needed to set this bit manually.
+         * As there is no guarantee that SSTC will be added to
+         * riscv,isa or riscv,isa-extensions property by OpenSBI
+         * (it doesn't add it now) or whatever ran before Xen,
+         * it is needed to set this bit manually.
          *
          * Guest isolation is maintained by not setting ENVCFG_STCE in henvcfg.
          */
@@ -752,7 +788,7 @@ void __init riscv_fill_hwcap(void)
         __set_bit(hw_update ? RISCV_ISA_EXT_svadu : RISCV_ISA_EXT_svade,
                   riscv_isa);
         printk(XENLOG_WARNING
-               "Svade/Svadu missing from \"riscv,isa\" - probed as %s\n",
+               "Svade/Svadu missing from \"riscv,isa\" or \"riscv,isa-extensions\" - probed as %s\n",
                hw_update ? "svadu" : "svade");
     }
 
diff --git a/xen/arch/riscv/include/asm/cpufeature.h b/xen/arch/riscv/include/asm/cpufeature.h
index d42189e8eb..bafb43068b 100644
--- a/xen/arch/riscv/include/asm/cpufeature.h
+++ b/xen/arch/riscv/include/asm/cpufeature.h
@@ -47,6 +47,7 @@ enum riscv_isa_ext_id {
 };
 
 struct domain;
+struct dt_device_node;
 
 void riscv_fill_hwcap(void);
 void init_guest_isa(struct domain *d);
@@ -54,6 +55,7 @@ const char *get_guest_isa_str(void);
 
 bool riscv_isa_extension_available(const unsigned long *isa_bitmap,
                                    enum riscv_isa_ext_id id);
+int riscv_isa_ext_probe(const struct dt_device_node *cpu);
 
 #endif /* __ASSEMBLER__ */
 
diff --git a/xen/arch/riscv/smpboot.c b/xen/arch/riscv/smpboot.c
index 3b8bf98e20..f407006305 100644
--- a/xen/arch/riscv/smpboot.c
+++ b/xen/arch/riscv/smpboot.c
@@ -6,6 +6,7 @@
 #include <xen/sections.h>
 #include <xen/types.h>
 
+#include <asm/cpufeature.h>
 #include <asm/current.h>
 
 cpumask_t __read_mostly cpu_online_map;
@@ -52,7 +53,7 @@ static unsigned long dt_get_hartid(const struct dt_device_node *cpun)
  * Returns the hartid of the given device tree node, or -ENODEV if the node
  * isn't an enabled and valid RISC-V hart node.
  */
-int dt_processor_hartid(const struct dt_device_node *node,
+int __init dt_processor_hartid(const struct dt_device_node *node,
                         unsigned long *hartid)
 {
     const char *isa;
@@ -77,9 +78,26 @@ int dt_processor_hartid(const struct dt_device_node *node,
         return -ENODEV;
     }
 
+    ret = riscv_isa_ext_probe(node);
+    if ( ret == 0 )
+    {
+        if ( dt_property_match_string(node, "riscv,isa-extensions", "i") < 0 ||
+             dt_property_match_string(node, "riscv,isa-extensions", "m") < 0 ||
+             dt_property_match_string(node, "riscv,isa-extensions", "a") < 0 )
+        {
+            printk(XENLOG_ERR "CPU with hartid=%#lx does not support ima\n",
+                   *hartid);
+            return -ENODEV;
+        }
+
+        return 0;
+    }
+
+    /* Fall back to legacy riscv,isa property */
     if ( (ret = dt_property_read_string(node, "riscv,isa", &isa)) )
     {
-        printk("CPU with hartid=%#lx has no \"riscv,isa\" property\n", *hartid);
+        printk(XENLOG_ERR "CPU with hartid=%#lx has no usable riscv,isa-extensions/riscv,isa-base or riscv,isa\n",
+               *hartid);
         return ret;
     }
 
-- 
2.56.1


