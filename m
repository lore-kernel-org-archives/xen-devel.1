Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E661A606A682
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Nagyikbi
Received: from list by lists.xenproject.org with outflank-mailman.1551650.1723396 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AE-0000HZ-Ds; Mon, 28 Dec 2026 10:41:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551650.1723396; Mon, 28 Dec 2026 10:41:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AE-0000HQ-94; Mon, 28 Dec 2026 10:41:14 +0000
Received: by outflank-mailman (input) for mailman id 1551650;
 Mon, 28 Dec 2026 10:41:13 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d52240005ffa@swg.vates.tech>)
 id 1xi8AC-0008Is-PS
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:41:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8AC-001pry-6B
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:41:12 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d52240005ffa@swg.vates.tech>)
 id 6b323cb2-8faa-0a2a0a5109dd-0a2a4508c592-32
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:12 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d52240005ffa@swg.vates.tech>)
 id 6b323cc4-f659-0a2a45080019-b9ff1c228a05-5
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:12 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3d52240005ffa.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:41:05 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1C613920046;
 Mon, 28 Dec 2026 10:41:04 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=DFGPe0nwPFeyF6pZfHUewGbhR1WfF86qgMw+LGVC2Hs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Nagyikbiaaolo4gTEDUhZyHt17BIC5q+YOpvP0FNXpzLk1BU33ldBRRLTvWni5QIqyALrVvmO
 PrrRLaMzX5ObMrHY2BQA+HCpDl+EBglYhU9IklWmbC3MH14FW0JSJXIfP9Q32BBLjtY76JmJ+zh
 HcUmnrpf1pFuM69ttmgg94qlk00cq0G7F+Xpvj6t24hGa+8RfJ1Q7z+29UpIXPJhhkhkR2CCqqU
 CazA6s1cAAL8dJ8B+nuKTSbRaKWVBtxkNRtAKythYYAYr9xKLoZ20HC2H5tIZGFQseaXMdJgD5P
 fwA4r5h4Af5gPK8JLBiJTcOJRMXB8aJ6TLmRIjPPFjhQ==
X-Zone-Loop: be5a3108b96bf568f55badaa25f91ceda633379a910e
x-campaign-type: default
x-transaction-id: 0a5b3c7f-9d3c-44a9-85a4-12ef72a42197
x-swg-uid: 01-64297792-c9a3-4eff-8155-a9d00a0bb81c
X-Mailer: Sweego
Message-ID:
 <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d52240005ffa@vates.tech>
x-swg-bid: 1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d52240005ffa
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>
Subject: [XTF][PATCH v2 4/8] riscv: add minimal build support
Date: Mon, 28 Dec 2026 11:40:50 +0100
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=13884; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=iOq8n5ghhjuDotrEgwBkCn/1yERMn0TFf3RRziHKdO0=; b=/QHmE2adQU1dr33V6XKsTFUrMaWKpWSVcHpi2sWLnTV8sKacHsH1uCYu8hMK7UndOT9Xf5rHo DeUvvUBuITjDYn8qI/pIO7+1hVmckDYewZcAAP67ZBNPhSGT7t3UDX1
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454464313
X-purgate-ID: tlsNG-c1860d/1798454472-CCF4F87B-29926DDA/0/0
X-purgate-type: clean
X-purgate-size: 13886
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lay the groundwork for running XTF tests as RISC-V guests, so that
ARCH=riscv64, with a RISC-V CROSS_COMPILE=, can build a test image.

Only RV64 is supported, as Xen only runs RV64 guests for now. RISC-V has no
PV/HVM split either, so a single riscv64 environment and a single default
xl configuration are enough. Add it to ALL_ENVIRONMENTS, and build only it
on RISC-V.

There is no common RISC-V setup code yet, so _image_start only clears .bss,
points sp at a one page boot_stack and calls test_main() directly. .bss has
to be cleared because the test binary doesn't include it. Add __start_bss
to the common linker script for this, and clear up to the existing
__end_user_bss, as the user .bss directly follows. While at it, fix the
messages of the __start_user_bss and __end_user_bss asserts, which named
the user data symbols.

Link at 0x80000000, the base of guest RAM where Xen places RISC-V guests
(GUEST_RAM0_BASE). The image is not position independent, as absolute
addresses in data are fixed at link time, so it relies on Xen loading it
exactly there. As this address is out of reach of the default medlow code
model, build with -mcmodel=medany.

Build with:
1. -march=rv64imac -mabi=lp64, rather than the toolchain default (usually
   rv64gc/lp64d), because the guest never enables the FPU, so the compiler
   must not emit F/D instructions.
2. -mno-relax, because ld.lld before LLVM 15, still in CI, rejects the
   R_RISCV_ALIGN relocations that relaxation emits.
3. -msmall-data-limit=0, so that GCC puts small variables in .bss rather
   than .sbss. The linker script doesn't list .sbss, so head.S wouldn't
   clear it and these variables could start with stale values.

Clang needs --target= to cross-compile, which was only passed with LLVM=.
Derive it from CROSS_COMPILE in build/common.mk for any clang instead, so
that CC=clang works along with CROSS_COMPILE= too.

Update INSTALL accordingly.

No test lists the riscv64 environment yet, so a RISC-V build produces
nothing at this point.

Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Andrew, this is based on your "riscv" prototype (76b9fad), which carries no
Signed-off-by. Would you be okay with me adding yours, or would you rather
be credited some other way?
---
Changes in v2:
- Clear .bss in head.S, including the user .bss.
- Build with -msmall-data-limit=0, so that GCC doesn't put small variables
  in .sbss, which the linker script doesn't list and head.S wouldn't clear.
- Declare boot_stack in C, in the new arch/riscv/setup.c.
- Use a single lla to set up sp.
- Add a wfi to the final loop.
- Rename _elf_start to _image_start, as the image isn't an ELF.
- Add a minimal arch/asm_macros.h, and use GLOBAL() in head.S.
- Move the flags common to C and assembly to RISCV_FLAGS.
- Pass --target= to any clang in build/common.mk, instead of only with
  LLVM= in the Makefile.
- Reject RV32 in the linker script, and ARCH=riscv32 in build/common.mk, as
  it is not supported yet.
- Document the RISC-V requirements and riscv64 in INSTALL.
- Mention in the commit message that the image has to be loaded at
  XTF_VIRT_START.
- Export CROSS_COMPILE from the Makefile, as build/common.mk needs it for
  --target= even when it is set in Makefile.local.
- Set riscv64_arch to rv64, so that per-arch and per-environment objects
  have different names.
- Delete the intermediate ELF once converted, as for hvm64, instead of
  keeping it as test-*-syms.
- Drop Hiago's Reviewed-by because of the above changes.
---
 INSTALL                              |  8 +++++---
 Makefile                             |  4 ++--
 arch/riscv/head.S                    | 28 ++++++++++++++++++++++++++++
 arch/riscv/include/arch/asm_macros.h | 21 +++++++++++++++++++++
 arch/riscv/include/arch/config.h     | 17 +++++++++++++++++
 arch/riscv/include/arch/link.lds.h   | 18 ++++++++++++++++++
 arch/riscv/include/arch/page.h       | 16 ++++++++++++++++
 arch/riscv/include/arch/setup.h      |  9 +++++++++
 arch/riscv/setup.c                   |  5 +++++
 build/common.mk                      | 12 +++++++++---
 build/riscv/arch.mk                  | 27 +++++++++++++++++++++++++++
 build/riscv/files.mk                 |  4 ++++
 common/link.lds.S                    |  6 ++++--
 config/default-riscv.cfg.in          |  6 ++++++
 14 files changed, 171 insertions(+), 10 deletions(-)

diff --git a/INSTALL b/INSTALL
index 98442a3..cca19a7 100644
--- a/INSTALL
+++ b/INSTALL
@@ -5,9 +5,11 @@ Build requirements:
  - GNU compatible compiler, capable of:
    -std=gnu99
    -m64 and -m32, for x86
+   -march=rv64imac and -mabi=lp64, for RISC-V
 
 Target architecture:
- - Selected with ARCH= (e.g. x86_64), which defaults to the build host's, as
-   reported by `uname -m`.
+ - Selected with ARCH= (e.g. x86_64, riscv64), which defaults to the build
+   host's, as reported by `uname -m`.
  - Building for an architecture different from the host's needs
-   CROSS_COMPILE=, set to the prefix of a matching toolchain.
+   CROSS_COMPILE=, set to the prefix of a matching toolchain, e.g.:
+     make ARCH=riscv64 CROSS_COMPILE=riscv64-linux-gnu-
diff --git a/Makefile b/Makefile
index 52238d8..611e3f8 100644
--- a/Makefile
+++ b/Makefile
@@ -25,7 +25,7 @@ endif
 
 xtftestdir := $(xtfdir)/tests
 
-export DESTDIR ARCH xtfdir xtftestdir
+export DESTDIR ARCH CROSS_COMPILE xtfdir xtftestdir
 
 ifeq ($(LLVM),) # GCC toolchain
 CC              := $(CROSS_COMPILE)gcc
@@ -36,7 +36,7 @@ else # LLVM toolchain
 
 # Optional -$NUM version when multiple toolchains are installed
 ver := $(filter -%,$(LLVM))
-CC              := clang$(ver) $(if $(CROSS_COMPILE),--target=$(notdir $(CROSS_COMPILE:%-=%)))
+CC              := clang$(ver)
 LD              := ld.lld$(ver)
 OBJCOPY         := llvm-objcopy$(ver)
 undefine ver
diff --git a/arch/riscv/head.S b/arch/riscv/head.S
new file mode 100644
index 0000000..b62ebf3
--- /dev/null
+++ b/arch/riscv/head.S
@@ -0,0 +1,28 @@
+#include <xtf/asm_macros.h>
+
+#include <arch/page.h>
+
+        .section ".text.head", "ax", %progbits
+
+GLOBAL(_image_start)
+        /* Zeroing .bss section */
+        lla t0, __start_bss
+        lla t1, __end_user_bss
+1:      sd zero, (t0)
+        addi t0, t0, 8
+        bltu t0, t1, 1b
+
+        /* sp = &boot_stack[PAGE_SIZE] */
+        lla      sp, boot_stack + PAGE_SIZE
+
+        call    test_main
+
+1:      wfi
+        j       1b
+
+/*
+ * Local variables:
+ * tab-width: 8
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/arch/riscv/include/arch/asm_macros.h b/arch/riscv/include/arch/asm_macros.h
new file mode 100644
index 0000000..5453d0c
--- /dev/null
+++ b/arch/riscv/include/arch/asm_macros.h
@@ -0,0 +1,21 @@
+/**
+ * @file arch/riscv/include/arch/asm_macros.h
+ *
+ * Macros for use in riscv assembly files.
+ */
+#ifndef XTF_RISCV_ASM_MACROS_H
+#define XTF_RISCV_ASM_MACROS_H
+
+#define ALIGN .balign 16
+
+#endif /* XTF_RISCV_ASM_MACROS_H */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/arch/riscv/include/arch/config.h b/arch/riscv/include/arch/config.h
new file mode 100644
index 0000000..7f9e376
--- /dev/null
+++ b/arch/riscv/include/arch/config.h
@@ -0,0 +1,17 @@
+#ifndef XTF_RISCV_CONFIG_H
+#define XTF_RISCV_CONFIG_H
+
+/* Xen loads RISC-V guests at the base of guest RAM (GUEST_RAM0_BASE). */
+#define XTF_VIRT_START 0x80000000
+
+#endif /* XTF_RISCV_CONFIG_H */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/arch/riscv/include/arch/link.lds.h b/arch/riscv/include/arch/link.lds.h
new file mode 100644
index 0000000..10868d8
--- /dev/null
+++ b/arch/riscv/include/arch/link.lds.h
@@ -0,0 +1,18 @@
+#ifdef LINKER_HEADER
+
+#ifndef __riscv
+# error Bad architecture to link with
+#endif
+
+#if __riscv_xlen == 32
+# error RV32 is not supported yet
+#elif __riscv_xlen == 64
+OUTPUT_FORMAT("elf64-littleriscv")
+#else
+# error Bad __riscv_xlen to link with
+#endif
+
+OUTPUT_ARCH(riscv)
+ENTRY(_image_start)
+
+#endif /* LINKER_HEADER */
diff --git a/arch/riscv/include/arch/page.h b/arch/riscv/include/arch/page.h
new file mode 100644
index 0000000..fa6249d
--- /dev/null
+++ b/arch/riscv/include/arch/page.h
@@ -0,0 +1,16 @@
+#ifndef XTF_RISCV_PAGE_H
+#define XTF_RISCV_PAGE_H
+
+#define PAGE_SIZE 4096
+
+#endif /* XTF_RISCV_PAGE_H */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/arch/riscv/include/arch/setup.h b/arch/riscv/include/arch/setup.h
new file mode 100644
index 0000000..4c86d1f
--- /dev/null
+++ b/arch/riscv/include/arch/setup.h
@@ -0,0 +1,9 @@
+#ifndef XTF_RISCV_SETUP_H
+#define XTF_RISCV_SETUP_H
+
+#include <arch/page.h>
+#include <stdint.h>
+
+extern uint8_t boot_stack[PAGE_SIZE];
+
+#endif /* XTF_RISCV_SETUP_H */
diff --git a/arch/riscv/setup.c b/arch/riscv/setup.c
new file mode 100644
index 0000000..c46313a
--- /dev/null
+++ b/arch/riscv/setup.c
@@ -0,0 +1,5 @@
+#include <xtf/compiler.h>
+
+#include <arch/setup.h>
+
+uint8_t boot_stack[PAGE_SIZE] __page_aligned_bss;
diff --git a/build/common.mk b/build/common.mk
index e292c22..a7cb072 100644
--- a/build/common.mk
+++ b/build/common.mk
@@ -2,10 +2,10 @@
 
 # Target architecture: ARCH= (e.g. x86_64), defaulting to the build
 # host's (uname -m). SRCARCH names its arch/ and build/ directory.
-SUPPORTED_ARCH := x86
+SUPPORTED_ARCH := x86 riscv
 ARCH := $(or $(ARCH),$(shell uname -m))
 SRCARCH := $(shell echo '$(ARCH)' | \
-    sed -e 's/x86.*/x86/' -e 's/amd64/x86/')
+    sed -e 's/x86.*/x86/' -e 's/amd64/x86/' -e 's/riscv64/riscv/')
 ifeq ($(filter $(SRCARCH),$(SUPPORTED_ARCH)),)
 $(error Architecture '$(ARCH)' not supported)
 endif
@@ -15,7 +15,7 @@ BUILD_PATH := $(ROOT)/build/$(SRCARCH)
 
 ALL_CATEGORIES     := special functional xsa utility in-development
 
-ALL_ENVIRONMENTS   := pv64 pv32pae hvm64 hvm32pae hvm32pse hvm32
+ALL_ENVIRONMENTS   := pv64 pv32pae hvm64 hvm32pae hvm32pse hvm32 riscv64
 
 PV_ENVIRONMENTS    := $(filter pv%,$(ALL_ENVIRONMENTS))
 HVM_ENVIRONMENTS   := $(filter hvm%,$(ALL_ENVIRONMENTS))
@@ -24,6 +24,12 @@ comma := ,
 
 COMMON_FLAGS := -pipe -nostdinc -fno-pic -I$(ROOT)/include -I$(ARCH_PATH)/include -MMD -MP
 
+# Clang is a cross compiler on its own: when used with a GNU CROSS_COMPILE
+# toolchain, give it the matching target.
+ifneq ($(and $(CROSS_COMPILE),$(findstring clang,$(CC))),)
+COMMON_FLAGS += --target=$(notdir $(CROSS_COMPILE:%-=%))
+endif
+
 cc-option = $(shell if [ -z "`echo 'int p=1;' | $(CC) $(1) -c -o /dev/null -x c - 2>&1`" ]; \
 			then echo y; else echo n; fi)
 
diff --git a/build/riscv/arch.mk b/build/riscv/arch.mk
new file mode 100644
index 0000000..8164523
--- /dev/null
+++ b/build/riscv/arch.mk
@@ -0,0 +1,27 @@
+# Architecture specific configuration for riscv
+
+# Xen only runs RV64 guests for now.
+ARCH_ENVS := riscv64
+
+# Default guest configfile
+defcfg-riscv := $(ROOT)/config/default-riscv.cfg.in
+
+# $(env)_guest => defcfg-* selector
+riscv64_guest := riscv
+
+# $(env)_arch mapping, only RV64 supported now.
+riscv64_arch := rv64
+
+# Flags which must match between C and assembly.
+RISCV_FLAGS := -march=rv64imac -mabi=lp64 -mno-relax -msmall-data-limit=0
+
+COMMON_AFLAGS += $(RISCV_FLAGS)
+COMMON_CFLAGS += $(RISCV_FLAGS) -mcmodel=medany
+
+# Compilation recipe for riscv64
+# riscv64 needs linking normally, then converting to a binary format
+define build-riscv64
+	$(LD) $$(LDFLAGS_riscv64) $$(DEPS-riscv64) -o $$@.tmp
+	$(OBJCOPY) $$@.tmp -O binary $$@
+	rm -f $$@.tmp
+endef
diff --git a/build/riscv/files.mk b/build/riscv/files.mk
new file mode 100644
index 0000000..621db96
--- /dev/null
+++ b/build/riscv/files.mk
@@ -0,0 +1,4 @@
+# Architecture specific files compiled and linked for riscv
+
+obj-perenv += $(ROOT)/arch/riscv/head.o
+obj-perenv += $(ROOT)/arch/riscv/setup.o
diff --git a/common/link.lds.S b/common/link.lds.S
index f5836b6..26b173e 100644
--- a/common/link.lds.S
+++ b/common/link.lds.S
@@ -68,6 +68,7 @@ SECTIONS
         } :text
 
         .bss : {
+        __start_bss = .;
                 *(.bss)
         . = ALIGN(PAGE_SIZE);
                 *(.bss.page_aligned)
@@ -92,8 +93,9 @@ ASSERT(IS_ALIGNED(__start_user_text, PAGE_SIZE), "__start_user_text misaligned")
 ASSERT(IS_ALIGNED(__end_user_text,   PAGE_SIZE), "__end_user_text misaligned");
 ASSERT(IS_ALIGNED(__start_user_data, PAGE_SIZE), "__start_user_data misaligned");
 ASSERT(IS_ALIGNED(__end_user_data,   PAGE_SIZE), "__end_user_data misaligned");
-ASSERT(IS_ALIGNED(__start_user_bss,  PAGE_SIZE), "__start_user_data misaligned");
-ASSERT(IS_ALIGNED(__end_user_bss,    PAGE_SIZE), "__end_user_data misaligned");
+ASSERT(IS_ALIGNED(__start_bss,       PAGE_SIZE), "__start_bss misaligned");
+ASSERT(IS_ALIGNED(__start_user_bss,  PAGE_SIZE), "__start_user_bss misaligned");
+ASSERT(IS_ALIGNED(__end_user_bss,    PAGE_SIZE), "__end_user_bss misaligned");
 
 /* Architecture may provide any extra asserts. */
 #define LINKER_FOOTER
diff --git a/config/default-riscv.cfg.in b/config/default-riscv.cfg.in
new file mode 100644
index 0000000..26c0c50
--- /dev/null
+++ b/config/default-riscv.cfg.in
@@ -0,0 +1,6 @@
+name="test-@@ENV@@-@@NAME@@@@VARIATION@@"
+
+vcpus=@@VCPUS@@
+
+memory=128
+kernel="@@XTFDIR@@/tests/@@NAME@@/test-@@ENV@@-@@NAME@@"

-- 
2.56.1


