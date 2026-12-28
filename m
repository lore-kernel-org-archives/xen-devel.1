Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE191606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=pxYqsKot
Received: from list by lists.xenproject.org with outflank-mailman.1551648.1723378 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AC-0008J0-Oz; Mon, 28 Dec 2026 10:41:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551648.1723378; Mon, 28 Dec 2026 10:41:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AC-0008It-KI; Mon, 28 Dec 2026 10:41:12 +0000
Received: by outflank-mailman (input) for mailman id 1551648;
 Mon, 28 Dec 2026 10:41:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4d740005ffa@swg.vates.tech>)
 id 1xi8AA-00086c-SK
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:41:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8AA-001pry-5j
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:41:10 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4d740005ffa@swg.vates.tech>)
 id 6b323cb2-8faa-0a2a0a5109dd-0a2a4508c592-30
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:10 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4d740005ffa@swg.vates.tech>)
 id 6b323cc4-f659-0a2a45080019-b9ff1c228a05-4
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:10 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3d4d740005ffa.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:41:03 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 08A55920046;
 Mon, 28 Dec 2026 10:41:03 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=PcsyHfNRWFvf5VNWaXU7K4yuTz3aFRO2hCjhEW4jTQY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=pxYqsKotUwIBePbBbkj6XcIup0pLu88Cpeo9pnZEmD3G5KIu3YlpV5ily9AzDOm7iJwK7Glw7
 nSbH+FJk6QLbYG94a92Dgi7G5NJhfc12ZFOl25YpAyX4CKNPFo/Iio4solB6WAqSy06F5FKzArH
 8VorcgIlDVlKIjTCT73Ht0Nfbau/HN2BN5wcfKxMJ6YKjLfhnkQ2COMat9j22hYDlfDB/CnFEMe
 d+ftFF7CXgoLmg9c36dDajSSjYWGixlJreKC+pYbpKnVeCCTzAPATMV5k3Gc42JvZE4yRxaMmm/
 THSIEKJfLBaKJTUseiRseP9bU8tjmEK3FaD8CIOmkhAQ==
X-Zone-Loop: 992e98fb5a7625f9625028f0126ad01a0b5c14a17a0c
x-campaign-type: default
x-transaction-id: 5d6d7cfe-4453-438c-941b-f620e368b669
x-swg-uid: 01-531ca5b5-be2f-42f3-a9c4-1b353efea0d4
X-Mailer: Sweego
Message-ID:
 <1798454463.8631fc262581453bbf619ec5b2062170.1a2bc3d4d740005ffa@vates.tech>
x-swg-bid: 1798454463.8631fc262581453bbf619ec5b2062170.1a2bc3d4d740005ffa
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
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Michal Orzel <michal.orzel@arm.com>
Subject: [XTF][PATCH v2 2/8] build: refactor build system to support multiple arch
Date: Mon, 28 Dec 2026 11:40:48 +0100
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=12365; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=oGMG5/kJ6zOjBR5Jbsx0TVXkOVeMxan+O6OHeA1hlk8=; b=MmbyAoooA2YYwcgOOkD2eeofzQoqrnCDT4EouCOEMZuazPwHGg/0+omwOn/XznIfsTbYlTNo5 +hYOaq21biLDCVlX93Sh9MqYrJpcwwJ8p1+jU1GXgM/9Yfa37uC8eZp
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454463252
X-purgate-ID: tlsNG-c1860d/1798454470-CC97287B-8302DE64/0/0
X-purgate-type: clean
X-purgate-size: 12412
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Orzel <michal.orzel@arm.com>

Currently XTF build system is strictly made up for x86. Refactor the build
system so that it will be easier to add other platforms to XTF in the
future. This is done by generalizing the common makefiles to be
architecture independent and creating architecture specific makefiles.

Select the target architecture with ARCH, which defaults to the build
host's (uname -m), and map it to SRCARCH, which names the arch/ and build/
directories to use. For example, ARCH=x86_64 and ARCH=x86_32 both map to
SRCARCH=x86, so the build uses arch/x86 and build/x86 in both cases. Map
amd64 to x86 too, as this is what uname -m returns on FreeBSD. Building for
an architecture other than the host's needs a matching CROSS_COMPILE= along
with ARCH=. Document both in INSTALL.

Let each architecture list the environments it builds in ARCH_ENVS. Only
build the environments of a test which are in this list, and skip a test
which has none of them.

Signed-off-by: Michal Orzel <michal.orzel@arm.com>
[Baptiste: rename to build/x86/files.mk, move defcfg-* to arch.mk, keep
ALL_ENVIRONMENTS common, default ARCH to the host's, add SRCARCH, add
ARCH_ENVS, update INSTALL and docs/introduction.dox, change commit message]
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Open question: 32BIT_ENVIRONMENTS and 64BIT_ENVIRONMENTS are x86 specific
here, as no test uses them and all tests rely on x86. Should they rather
cover every architecture, so that a test can be built for all environments
of a given bitness? For now, a test listing only these fails the build on
another architecture with "TEST-ENVS should not be empty".
---
Changes in v2:
- Drop the mentions of riscv64 and of Xen's qemu-xtf.sh from the commit
  message and the Makefile comment, RISC-V is not introduced yet.
- Map ARCH=amd64 to SRCARCH=x86 (for FreeBSD hosts).
- Set ARCH_PATH from SRCARCH in build/common.mk instead of in
  build/x86/arch.mk, and add its include directory once in COMMON_FLAGS
  instead of appending it to COMMON_CFLAGS and COMMON_AFLAGS in
  build/x86/arch.mk.
- Set SRCARCH in build/common.mk instead of in the Makefile, so that
  running make in a single test directory works as before, and that targets
  such as clean work whatever ARCH is.
- Add BUILD_PATH, for the build/ directory of the target architecture.
- Keep PV_ENVIRONMENTS and HVM_ENVIRONMENTS in build/common.mk.
- Add ARCH_ENVS, the environments built for x86, to build/x86/arch.mk, and
  only build in build/gen.mk the environments of a test which are in it,
  moved here from the next patch.
- Document ARCH= and CROSS_COMPILE= in INSTALL, and mention CROSS_COMPILE=
  in the commit message.
- Drop comments in build/common.mk, build/gen.mk and build/x86/files.mk
  which only restated the code.
- Reword the comment about the variables files.mk sets, and move it next to
  the include.
- Drop Hiago's Reviewed-by because of the above changes.
---
 INSTALL                  |  8 +++++++-
 Makefile                 |  2 +-
 build/common.mk          | 48 ++++++++++++++++++++++++------------------------
 build/gen.mk             | 36 ++++++++++++++++++++++++------------
 build/x86/arch.mk        | 36 ++++++++++++++++++++++++++++++++++++
 build/{ => x86}/files.mk |  0
 docs/introduction.dox    |  5 ++++-
 7 files changed, 96 insertions(+), 39 deletions(-)

diff --git a/INSTALL b/INSTALL
index ed19623..98442a3 100644
--- a/INSTALL
+++ b/INSTALL
@@ -4,4 +4,10 @@ Build requirements:
  - GNU Make >= 3.81
  - GNU compatible compiler, capable of:
    -std=gnu99
-   -m64 and -m32
+   -m64 and -m32, for x86
+
+Target architecture:
+ - Selected with ARCH= (e.g. x86_64), which defaults to the build host's, as
+   reported by `uname -m`.
+ - Building for an architecture different from the host's needs
+   CROSS_COMPILE=, set to the prefix of a matching toolchain.
diff --git a/Makefile b/Makefile
index d98a4af..52238d8 100644
--- a/Makefile
+++ b/Makefile
@@ -25,7 +25,7 @@ endif
 
 xtftestdir := $(xtfdir)/tests
 
-export DESTDIR xtfdir xtftestdir
+export DESTDIR ARCH xtfdir xtftestdir
 
 ifeq ($(LLVM),) # GCC toolchain
 CC              := $(CROSS_COMPILE)gcc
diff --git a/build/common.mk b/build/common.mk
index c4125d9..3d94e70 100644
--- a/build/common.mk
+++ b/build/common.mk
@@ -1,23 +1,28 @@
+# Architecture independent/common configuration
+
+# Target architecture: ARCH= (e.g. x86_64), defaulting to the build
+# host's (uname -m). SRCARCH names its arch/ and build/ directory.
+SUPPORTED_ARCH := x86
+ARCH := $(or $(ARCH),$(shell uname -m))
+SRCARCH := $(shell echo '$(ARCH)' | \
+    sed -e 's/x86.*/x86/' -e 's/amd64/x86/')
+ifeq ($(filter $(SRCARCH),$(SUPPORTED_ARCH)),)
+$(error Architecture '$(ARCH)' not supported)
+endif
+
+ARCH_PATH  := $(ROOT)/arch/$(SRCARCH)
+BUILD_PATH := $(ROOT)/build/$(SRCARCH)
+
 ALL_CATEGORIES     := special functional xsa utility in-development
 
 ALL_ENVIRONMENTS   := pv64 pv32pae hvm64 hvm32pae hvm32pse hvm32
 
 PV_ENVIRONMENTS    := $(filter pv%,$(ALL_ENVIRONMENTS))
 HVM_ENVIRONMENTS   := $(filter hvm%,$(ALL_ENVIRONMENTS))
-32BIT_ENVIRONMENTS := $(filter pv32% hvm32%,$(ALL_ENVIRONMENTS))
-64BIT_ENVIRONMENTS := $(filter pv64% hvm64%,$(ALL_ENVIRONMENTS))
-
-# $(env)_guest => pv or hvm mapping
-$(foreach env,$(PV_ENVIRONMENTS),$(eval $(env)_guest := pv))
-$(foreach env,$(HVM_ENVIRONMENTS),$(eval $(env)_guest := hvm))
-
-# $(env)_arch => x86_32/64 mapping
-$(foreach env,$(32BIT_ENVIRONMENTS),$(eval $(env)_arch := x86_32))
-$(foreach env,$(64BIT_ENVIRONMENTS),$(eval $(env)_arch := x86_64))
 
 comma := ,
 
-COMMON_FLAGS := -pipe -nostdinc -fno-pic -I$(ROOT)/include -I$(ROOT)/arch/x86/include -MMD -MP
+COMMON_FLAGS := -pipe -nostdinc -fno-pic -I$(ROOT)/include -I$(ARCH_PATH)/include -MMD -MP
 
 cc-option = $(shell if [ -z "`echo 'int p=1;' | $(CC) $(1) -c -o /dev/null -x c - 2>&1`" ]; \
 			then echo y; else echo n; fi)
@@ -34,26 +39,21 @@ LDFLAGS-$(call ld-option,--warn-rwx-segments) += --no-warn-rwx-segments
 
 COMMON_AFLAGS := $(COMMON_FLAGS) $(COMMON_AFLAGS-y)
 COMMON_CFLAGS := $(COMMON_FLAGS) $(COMMON_CFLAGS-y)
+
+# Include architecture specific configuration
+include $(BUILD_PATH)/arch.mk
+
 COMMON_CFLAGS += -Wall -Wextra -Werror -std=gnu99 -Wstrict-prototypes -O3 -g
 COMMON_CFLAGS += -fno-common -fno-asynchronous-unwind-tables -fno-strict-aliasing
 COMMON_CFLAGS += -fno-stack-protector -ffreestanding
-COMMON_CFLAGS += -mno-red-zone -mno-sse
 COMMON_CFLAGS += -Wno-unused-parameter -Winline
 
-COMMON_AFLAGS-x86_32 := -m32
-COMMON_AFLAGS-x86_64 := -m64
-
-COMMON_CFLAGS-x86_32 := -m32 -mregparm=3
-COMMON_CFLAGS-x86_64 := -m64
-
-defcfg-pv    := $(ROOT)/config/default-pv.cfg.in
-defcfg-hvm   := $(ROOT)/config/default-hvm.cfg.in
-
 obj-perbits :=
 obj-perenv  :=
-include $(ROOT)/build/files.mk
 
-# Run once per environment to set up some common bits & pieces
+include $(BUILD_PATH)/files.mk
+
+# Set up some common bits and pieces for specified environment
 define PERENV_setup
 
 AFLAGS_$($(1)_arch) := $$(COMMON_AFLAGS) $$(COMMON_AFLAGS-$($(1)_arch))
@@ -62,7 +62,7 @@ CFLAGS_$($(1)_arch) := $$(COMMON_CFLAGS) $$(COMMON_CFLAGS-$($(1)_arch))
 AFLAGS_$(1) := $$(AFLAGS_$($(1)_arch)) $$(COMMON_AFLAGS-$(1)) -DCONFIG_ENV_$(1) -include arch/config.h
 CFLAGS_$(1) := $$(CFLAGS_$($(1)_arch)) $$(COMMON_CFLAGS-$(1)) -DCONFIG_ENV_$(1) -include arch/config.h
 
-link-$(1) := $(ROOT)/arch/x86/link-$(1).lds
+link-$(1) := $(ARCH_PATH)/link-$(1).lds
 
 LDFLAGS_$(1) := -T $$(link-$(1)) -nostdlib $(LDFLAGS-y)
 
diff --git a/build/gen.mk b/build/gen.mk
index df474a1..ee61710 100644
--- a/build/gen.mk
+++ b/build/gen.mk
@@ -1,3 +1,4 @@
+# Architecture independent makefile for compiling tests
 
 # Sanity checking of expected parameters
 
@@ -13,6 +14,9 @@ ifneq ($(filter-out $(ALL_ENVIRONMENTS),$(TEST-ENVS)),)
 $(error Unrecognised environments '$(filter-out $(ALL_ENVIRONMENTS),$(TEST-ENVS))')
 endif
 
+# Only build the environments of target arch.
+TEST-ENVS := $(filter $(ARCH_ENVS),$(TEST-ENVS))
+
 ifeq ($(CATEGORY),)
 $(error CATEGORY should not be empty)
 endif
@@ -31,32 +35,38 @@ else
 TEST-CFGS := $(foreach env,$(TEST-ENVS),test-$(env)-$(NAME).cfg)
 endif
 
-.PHONY: build
+.PHONY: build install install-each-env
+
+# Skip a test which has no environment for target arch
+ifeq ($(TEST-ENVS),)
+build install install-each-env:
+else
+
 build: $(foreach env,$(TEST-ENVS),test-$(env)-$(NAME)) $(TEST-CFGS)
+install: install-each-env
+
 build: info.json
 
 info.json: $(ROOT)/build/mkinfo.py Makefile
 	$(PYTHON) $< $@ "$(NAME)" "$(CATEGORY)" "$(TEST-ENVS)" "$(VARY-CFG)"
 
-.PHONY: install install-each-env
-install: install-each-env info.json
+install: info.json
 	@$(INSTALL_DIR) $(DESTDIR)$(xtftestdir)/$(NAME)
 	$(INSTALL_DATA) info.json $(DESTDIR)$(xtftestdir)/$(NAME)
 
-hvm64-format := $(firstword $(filter elf32-x86-64,$(shell $(OBJCOPY) --help)) elf32-i386)
-
 define PERENV_build
 
-ifneq ($(1),hvm64)
-# Generic link line for most environments
+# If any environment needs a special compilation/linking recipe instead of
+# the default one, a custom recipe called build-$(env) e.g. build-hvm64
+# should be created in $(BUILD_PATH)/arch.mk
+
 test-$(1)-$(NAME): $$(DEPS-$(1)) $$(link-$(1))
+ifndef build-$(1)
+	@# Generic link line for most environments
 	$(LD) $$(LDFLAGS_$(1)) $$(DEPS-$(1)) -o $$@
 else
-# hvm64 needs linking normally, then converting to elf32-x86-64 or elf32-i386
-test-$(1)-$(NAME): $$(DEPS-$(1)) $$(link-$(1))
-	$(LD) $$(LDFLAGS_$(1)) $$(DEPS-$(1)) -o $$@.tmp
-	$(OBJCOPY) $$@.tmp -O $(hvm64-format) $$@
-	rm -f $$@.tmp
+	@# Environment specific compilation recipe
+	$(call build-$(1))
 endif
 
 cfg-$(1) ?= $(defcfg-$($(1)_guest))
@@ -89,6 +99,8 @@ install-each-env: install-$(1) install-$(1).cfg
 endef
 $(foreach env,$(TEST-ENVS),$(eval $(call PERENV_build,$(env))))
 
+endif
+
 .PHONY: clean
 clean:
 	find $(ROOT) \( -name "*.o" -o -name "*.d" \) -delete
diff --git a/build/x86/arch.mk b/build/x86/arch.mk
new file mode 100644
index 0000000..94cf292
--- /dev/null
+++ b/build/x86/arch.mk
@@ -0,0 +1,36 @@
+# Architecture specific configuration for x86
+
+# Environments built for x86.
+ARCH_ENVS := pv64 pv32pae hvm64 hvm32pae hvm32pse hvm32
+
+32BIT_ENVIRONMENTS := $(filter pv32% hvm32%,$(ARCH_ENVS))
+64BIT_ENVIRONMENTS := $(filter pv64% hvm64%,$(ARCH_ENVS))
+
+# Default guest configfiles
+defcfg-pv    := $(ROOT)/config/default-pv.cfg.in
+defcfg-hvm   := $(ROOT)/config/default-hvm.cfg.in
+
+# $(env)_guest => defcfg-* selector
+$(foreach env,$(PV_ENVIRONMENTS),$(eval $(env)_guest := pv))
+$(foreach env,$(HVM_ENVIRONMENTS),$(eval $(env)_guest := hvm))
+
+# $(env)_arch => x86_32/64 mapping
+$(foreach env,$(32BIT_ENVIRONMENTS),$(eval $(env)_arch := x86_32))
+$(foreach env,$(64BIT_ENVIRONMENTS),$(eval $(env)_arch := x86_64))
+
+COMMON_CFLAGS += -mno-red-zone -mno-sse
+
+COMMON_AFLAGS-x86_32 := -m32
+COMMON_AFLAGS-x86_64 := -m64
+COMMON_CFLAGS-x86_32 := -m32 -mregparm=3
+COMMON_CFLAGS-x86_64 := -m64
+
+hvm64-format := $(firstword $(filter elf32-x86-64,$(shell $(OBJCOPY) --help)) elf32-i386)
+
+# Compilation recipe for hvm64
+# hvm64 needs linking normally, then converting to elf32-x86-64 or elf32-i386
+define build-hvm64
+	$(LD) $$(LDFLAGS_hvm64) $$(DEPS-hvm64) -o $$@.tmp
+	$(OBJCOPY) $$@.tmp -O $(hvm64-format) $$@
+	rm -f $$@.tmp
+endef
diff --git a/build/files.mk b/build/x86/files.mk
similarity index 100%
rename from build/files.mk
rename to build/x86/files.mk
diff --git a/docs/introduction.dox b/docs/introduction.dox
index b6194b3..0c27dc5 100644
--- a/docs/introduction.dox
+++ b/docs/introduction.dox
@@ -46,8 +46,11 @@ A test is built for one or more environments.  The environment encodes:
 All available environments are:
 @skipline ALL_ENVIRONMENTS
 
-Some more specific collections for environments are also available:
+Some more specific collections of x86 environments are also available:
 @skipline PV_ENVIRONMENTS
+@until HVM_ENVIRONMENTS
+@dontinclude build/x86/arch.mk
+@skipline 32BIT_ENVIRONMENTS
 @until 64BIT_ENVIRONMENTS
 
 An individual test, compiled for more than one environment, will end up with an

-- 
2.56.1


