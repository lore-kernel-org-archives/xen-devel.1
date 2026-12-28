Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E15E606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=lqgxBuj8
Received: from list by lists.xenproject.org with outflank-mailman.1551649.1723381 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AD-0008L5-1I; Mon, 28 Dec 2026 10:41:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551649.1723381; Mon, 28 Dec 2026 10:41:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AC-0008Kd-S2; Mon, 28 Dec 2026 10:41:12 +0000
Received: by outflank-mailman (input) for mailman id 1551649;
 Mon, 28 Dec 2026 10:41:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4f7b0005ffa@swg.vates.tech>)
 id 1xi8AB-00086i-DW
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:41:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8AA-005pzi-Qf
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:41:10 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4f7b0005ffa@swg.vates.tech>)
 id 6b323cbf-02d0-0a2a0a5309dd-0a2a450ac2b2-12
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:10 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4f7b0005ffa@swg.vates.tech>)
 id 6b323cc6-f2d2-0a2a450a0019-b9ff1c238a89-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:10 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3d4f7b0005ffa.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:41:04 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 92251920043;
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
 q=dns/txt; s=selector1; bh=vyVaErIajfdrqoAq8P/ZGTLRAQXJFKPnS3Iv6xMXKq4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=lqgxBuj84SL+8tx2q0os6gd7ajYQs6F3KdxnfqpAI8s0puNb7VPjaCn3hYtWv2gj6OgL1Rv0z
 8TK179qStDuiKHyfFMGm2/yi1icQsPmAwu1QbdAnPbGbk+StlBxFFtjsDbc25qx+SqqpfgX8qz1
 yT8Il7Wi7KxjYNm+LcPyRrdmRfzaufykScu8NRWUoudwfMuH6uE2Su7m7n8x0/GCK4UhCl+D16Z
 gJjrz8nDe5Bdde3GSxT6cu1m66q/UfODyPALkrU4oXphJhYgZdG0CvRBYzJXQuM8kdPNPYfWXZ+
 PT6DayzeNhyuUE4jRUNMqnHRnOvFITn9Vx+h4Eu17ecQ==
X-Zone-Loop: a37288a834f86a8308ed3572a592c1ab4f548965054c
x-campaign-type: default
x-transaction-id: e4b21755-3f30-44f6-b398-9a1263ac7149
x-swg-uid: 01-8e8b28eb-f5af-41de-96e3-f93222345890
X-Mailer: Sweego
Message-ID:
 <1798454464.8631fc262581453bbf619ec5b2062170.1a2bc3d4f7b0005ffa@vates.tech>
x-swg-bid: 1798454464.8631fc262581453bbf619ec5b2062170.1a2bc3d4f7b0005ffa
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
Subject: [XTF][PATCH v2 3/8] build: restrict tests to the environments of their architecture
Date: Mon, 28 Dec 2026 11:40:49 +0100
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=7538; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=o5oVCKcqKA1+sm/Aocq7j0zpXUuJMaSTZcOolBzqF84=; b=yUr3VesC/DXnUy5XGz2h3XEUwDjXaN5FOLQZxNu6j+QW/qz+IhxpUjuUKyGa/HDJdNSLbGUMT 78oeArnUo1ECRDQ6li8A5qkbd3uM1+0QQMbIRNj5/xpexCP6O2mDA7h
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454463795
X-purgate-ID: tlsNG-4011c0/1798454470-5A9D9CFC-5431C95D/0/0
X-purgate-type: clean
X-purgate-size: 7540
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, all tests get the build rules of every known environment, and
those listing $(ALL_ENVIRONMENTS) would pick up the environments of any
architecture added later. Most tests rely on x86 support (PV/HVM
environments, x86 headers and hypercall ABI), so building them for another
architecture fails.

Only set up the environments of the target architecture, listed in
ARCH_ENVS. Switch the tests listing $(ALL_ENVIRONMENTS) to
$(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS), which is the same set, as all of
them rely on x86. Such a test has no environment on another architecture,
so it builds and installs nothing there.

ALL_ENVIRONMENTS remains the list of every known environment, whatever the
target architecture, so that a misspelled environment is still rejected.
Strip TEST-ENVS when checking that it isn't empty, so that a list made of
several empty collections is rejected too.

Update docs/introduction.dox accordingly.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v2:
- Restore the "TEST-ENVS should not be empty" check.
- Move filtering TEST-ENVS to the previous patch, which now skips a test
  with no environment for the target architecture as a whole, instead of
  only its info.json.
- Change the subject and the commit message accordingly.
- Drop Hiago's Reviewed-by because of the above changes.
---
 build/common.mk               | 2 +-
 build/gen.mk                  | 2 +-
 docs/introduction.dox         | 7 ++++++-
 tests/argo/Makefile           | 2 +-
 tests/cpuid-faulting/Makefile | 2 +-
 tests/cpuid/Makefile          | 2 +-
 tests/debug-regs/Makefile     | 2 +-
 tests/example/Makefile        | 2 +-
 tests/msr/Makefile            | 2 +-
 tests/selftest/Makefile       | 2 +-
 tests/xsa-122/Makefile        | 2 +-
 tests/xsa-188/Makefile        | 2 +-
 tests/xsa-317/Makefile        | 2 +-
 13 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/build/common.mk b/build/common.mk
index 3d94e70..e292c22 100644
--- a/build/common.mk
+++ b/build/common.mk
@@ -93,7 +93,7 @@ DEPS-$(1) = \
 
 endef
 
-$(foreach env,$(ALL_ENVIRONMENTS),$(eval $(call PERENV_setup,$(env))))
+$(foreach env,$(ARCH_ENVS),$(eval $(call PERENV_setup,$(env))))
 
 define move-if-changed
 	if ! cmp -s $(1) $(2); then mv -f $(1) $(2); else rm -f $(1); fi
diff --git a/build/gen.mk b/build/gen.mk
index ee61710..5ee4bba 100644
--- a/build/gen.mk
+++ b/build/gen.mk
@@ -6,7 +6,7 @@ ifeq ($(NAME),)
 $(error NAME should be specified)
 endif
 
-ifeq ($(TEST-ENVS),)
+ifeq ($(strip $(TEST-ENVS)),)
 $(error TEST-ENVS should not be empty)
 endif
 
diff --git a/docs/introduction.dox b/docs/introduction.dox
index 0c27dc5..6b464f8 100644
--- a/docs/introduction.dox
+++ b/docs/introduction.dox
@@ -56,6 +56,11 @@ Some more specific collections of x86 environments are also available:
 An individual test, compiled for more than one environment, will end up with an
 individual microkernel binary for each specified environment.
 
+A test is only built for its environments belonging to the target architecture
+(`ARCH=`, by default the build host's), listed in `ARCH_ENVS`.  A
+test with none of them builds nothing, which is how tests specific to one
+architecture are expressed.
+
 @subsection Variations
 
 Variations are optional.  Some tests may only want to run the binary once, but
@@ -76,7 +81,7 @@ some information, and writes out some default files:
     $ ./make-new-test.sh
     Test name: example
     Category [utility]: special
-    Environments [hvm32]: $(ALL_ENVIRONMENTS)
+    Environments [hvm32]: $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
     Extra xl.cfg? [y/N]: n
     Writing default tests/example/Makefile
     Writing default tests/example/main.c
diff --git a/tests/argo/Makefile b/tests/argo/Makefile
index c6b3113..a0c3b83 100644
--- a/tests/argo/Makefile
+++ b/tests/argo/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := argo
 CATEGORY  := in-development
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 obj-perenv += main.o
 
diff --git a/tests/cpuid-faulting/Makefile b/tests/cpuid-faulting/Makefile
index 574408c..3d808c5 100644
--- a/tests/cpuid-faulting/Makefile
+++ b/tests/cpuid-faulting/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := cpuid-faulting
 CATEGORY  := functional
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 obj-perenv += main.o
 
diff --git a/tests/cpuid/Makefile b/tests/cpuid/Makefile
index 6cf92a3..7f8799f 100644
--- a/tests/cpuid/Makefile
+++ b/tests/cpuid/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := cpuid
 CATEGORY  := utility
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 TEST-EXTRA-CFG := extra.cfg.in
 
diff --git a/tests/debug-regs/Makefile b/tests/debug-regs/Makefile
index 5cd035e..28d9a5b 100644
--- a/tests/debug-regs/Makefile
+++ b/tests/debug-regs/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := debug-regs
 CATEGORY  := in-development
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 obj-perenv += main.o
 
diff --git a/tests/example/Makefile b/tests/example/Makefile
index 6c5a981..1635151 100644
--- a/tests/example/Makefile
+++ b/tests/example/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := example
 CATEGORY  := special
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 obj-perenv += main.o
 
diff --git a/tests/msr/Makefile b/tests/msr/Makefile
index 0c0cecd..70f275a 100644
--- a/tests/msr/Makefile
+++ b/tests/msr/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := msr
 CATEGORY  := utility
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 obj-perenv += main.o
 
diff --git a/tests/selftest/Makefile b/tests/selftest/Makefile
index 4555f89..513fd17 100644
--- a/tests/selftest/Makefile
+++ b/tests/selftest/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := selftest
 CATEGORY  := special
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 obj-perenv += main.o
 
diff --git a/tests/xsa-122/Makefile b/tests/xsa-122/Makefile
index 040d060..27967ff 100644
--- a/tests/xsa-122/Makefile
+++ b/tests/xsa-122/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := xsa-122
 CATEGORY  := xsa
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 obj-perenv += main.o
 
diff --git a/tests/xsa-188/Makefile b/tests/xsa-188/Makefile
index de56394..c2410ee 100644
--- a/tests/xsa-188/Makefile
+++ b/tests/xsa-188/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := xsa-188
 CATEGORY  := xsa
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 obj-perenv += main.o
 
diff --git a/tests/xsa-317/Makefile b/tests/xsa-317/Makefile
index f930b03..f8b47a4 100644
--- a/tests/xsa-317/Makefile
+++ b/tests/xsa-317/Makefile
@@ -2,7 +2,7 @@ include $(ROOT)/build/common.mk
 
 NAME      := xsa-317
 CATEGORY  := xsa
-TEST-ENVS := $(ALL_ENVIRONMENTS)
+TEST-ENVS := $(PV_ENVIRONMENTS) $(HVM_ENVIRONMENTS)
 
 TEST-EXTRA-CFG := extra.cfg.in
 

-- 
2.56.1


