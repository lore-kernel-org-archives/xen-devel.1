Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ED1606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=hv4mqV3N
Received: from list by lists.xenproject.org with outflank-mailman.1551681.1723430 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8DB-000346-3h; Mon, 28 Dec 2026 10:44:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551681.1723430; Mon, 28 Dec 2026 10:44:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8DB-00033z-19; Mon, 28 Dec 2026 10:44:17 +0000
Received: by outflank-mailman (input) for mailman id 1551681;
 Mon, 28 Dec 2026 10:44:15 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d54d10005ffa@swg.vates.tech>)
 id 1xi8D9-00033t-SW
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:44:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8D9-00BnOu-9I
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:44:15 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d54d10005ffa@swg.vates.tech>)
 id 6b323d7b-02d0-0a2a0a5309dd-0a2a450ad3c2-6
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:44:15 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d54d10005ffa@swg.vates.tech>)
 id 6b323cc6-f2d2-0a2a450a0019-b9ff1c238a89-4
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:15 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3d54d10005ffa.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:41:05 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1ECA792006A;
 Mon, 28 Dec 2026 10:41:05 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=tAU334uQkexbPWeu673Ng3dcVY8YjD4YV3EVlTKpP88=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=hv4mqV3N946hz98MJAHEbtCwcpcY71iNonLTvpUYU6Fh9s4e/fpFUzOsugyiQP9O9JPNUCupz
 hVB/5NHTegEQLQer4NxAK8Fq58jHCQ1fAMFwM0t6cjNUZITYtnZWVdPRdeGOy5NF/TMNfZDtJeC
 EBItgFra++Pr08izfaOqjMfDCPcULsQSQmfqVBym0HZ3dhfKOjDEyFBxCe8F9EV4unkljzb/L93
 gNXUri4a5xR5mfvxreysrPGr9054BKNgFQ6Fae/qvXjlqrK8seFz3z4b/t6SQIBgeCdDLioZlDz
 7CC+5wxT0IdKrq2shYw48fN6cZocX9BktQPKSIupA96g==
X-Zone-Loop: 3468e60a77d4e5138de85ee35241b5f594863aae794e
x-campaign-type: default
x-transaction-id: 9e86d8e8-a827-47db-b0ee-21bb866fdbdf
x-swg-uid: 01-289ab537-3e17-473e-952d-097e637ea7f3
X-Mailer: Sweego
Message-ID:
 <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d54d10005ffa@vates.tech>
x-swg-bid: 1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d54d10005ffa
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
	Hiago De Franco <hfranco@baylibre.com>
Subject: [XTF][PATCH v2 6/8] tests: add a minimal RISC-V stub test
Date: Mon, 28 Dec 2026 11:40:52 +0100
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=3215; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=svmmkA/p6lUgC6vp7AglQ5dxp9L/TT4nv3St3HeYGBY=; b=/2jmCMAK604tqLe9fXkRAP8d+6IZPyl25xbD2qWXwomIMBM+NqYShV4d7ZU0l3CdRCFP+j2Dk FNJH46XL0fRAY4wUvRdh01K8vU8xMXkcieuisKLVnjnPyOVs09WAZEh
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454465337
X-purgate-ID: tlsNG-4011c0/1798454475-52CDBCFC-FF96C73F/13/0
X-purgate-type: clean
X-purgate-size: 3217
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is no libxtf support for RISC-V yet. Add a stand-alone test to check
the toolchain, the build system and the guest image layout end to end.

Xen on RISC-V has no hypercall support yet: every guest ecall goes to its
virtual SBI. The test therefore prints a message, then the test result line
harnesses look for, with the legacy SBI console putchar extension, which
Xen implements. It has no way to shut the domain down cleanly yet, so it
spins once done. For the same reason, leave xtf-runner support for later.

It belongs to the special category, like the example test, and is only
built for riscv64.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v2:
- Drop the newline from test_title, and print it separately.
- Don't mention hypercalls as the only way to shut the domain down in the
  commit message.
- List the test in docs/all-tests.dox.
- Mention in the commit message that xtf-runner support is left for later.
---
 docs/all-tests.dox       |  2 ++
 tests/stubriscv/Makefile |  9 +++++++++
 tests/stubriscv/main.c   | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/docs/all-tests.dox b/docs/all-tests.dox
index 0dc8660..9cfe90c 100644
--- a/docs/all-tests.dox
+++ b/docs/all-tests.dox
@@ -13,6 +13,8 @@ than useful test.
 @subpage test-selftest - A set of sanity tests of the framework environment
 and functionality.
 
+@subpage test-stubriscv - A minimal RISC-V stub, checking the
+toolchain, the build system and the guest image layout.
 
 @section index-functional Functional tests
 
diff --git a/tests/stubriscv/Makefile b/tests/stubriscv/Makefile
new file mode 100644
index 0000000..f348a50
--- /dev/null
+++ b/tests/stubriscv/Makefile
@@ -0,0 +1,9 @@
+include $(ROOT)/build/common.mk
+
+NAME      := stubriscv
+CATEGORY  := special
+TEST-ENVS := riscv64
+
+obj-perenv += main.o
+
+include $(ROOT)/build/gen.mk
diff --git a/tests/stubriscv/main.c b/tests/stubriscv/main.c
new file mode 100644
index 0000000..1a21180
--- /dev/null
+++ b/tests/stubriscv/main.c
@@ -0,0 +1,46 @@
+/**
+ * @file tests/stubriscv/main.c
+ * @ref test-stubriscv - Minimal RISC-V stub.
+ *
+ * @page test-stubriscv RISC-V stub
+ *
+ * Print a message and the test result through the legacy SBI console putchar
+ * extension, without any hypercall.
+ *
+ * @see tests/stubriscv/main.c
+ */
+
+#define SBI_EXT_0_1_CONSOLE_PUTCHAR 1
+
+const char test_title[] = "Hello from XTF guest";
+
+static void sbi_putchar(char c)
+{
+    register unsigned long a0 asm ("a0") = c;
+    register unsigned long a7 asm ("a7") = SBI_EXT_0_1_CONSOLE_PUTCHAR;
+
+    asm volatile ("ecall" : "+r" (a0) : "r" (a7) : "memory");
+}
+
+static void sbi_puts(const char *s)
+{
+    for ( ; *s; s++ )
+        sbi_putchar(*s);
+}
+
+void test_main(void)
+{
+    sbi_puts(test_title);
+    sbi_puts("\n");
+    sbi_puts("Test result: SUCCESS\n");
+}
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

-- 
2.56.1


