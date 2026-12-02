Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788D5606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=YZmh0GP1
Received: from list by lists.xenproject.org with outflank-mailman.1510016.1702636 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiTV-0004LT-6R; Wed, 02 Dec 2026 11:26:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510016.1702636; Wed, 02 Dec 2026 11:26:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiTU-0004Ju-T7; Wed, 02 Dec 2026 11:26:12 +0000
Received: by outflank-mailman (input) for mailman id 1510016;
 Wed, 02 Dec 2026 11:26:10 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTS-0004CA-BP
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:10 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTS-00000006sxR-0dRE;
 Wed, 02 Dec 2026 11:26:10 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiN4-0000000HXHL-3tGp;
 Wed, 02 Dec 2026 11:19:35 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=7jD2tK6vKtCPAOd49x5SdZw0xNUedk5XKfVgVuKcw8w=; b=YZmh0GP19FEdobsyHzRL0hKYlL
	ZdHYOSrAQerZIOdKyqVuOTKsNHtL7gFeNtREFvrhds92ge75meOw3YXnHmYVk/a2gffou8whiY4nt
	c+ItvTrfE4X2dA7hxNP5LWRYl/HlrdVYnuTMcamSopUGv4toj352zlTkq56/qt697els=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 64/65] x86/traps: name the CPU whose stack a fatal page fault hit
Date: Wed,  2 Dec 2026 11:18:20 +0000
Message-ID: <20261201-asi-hvm-v8-64-ccdab7ae3032@xenproject.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With per-CPU stacks, each pCPU runs on its stack at PCPU_STACK_VIRT(),
and the page-tables of a cpu_stack vCPU map there the stack of the pCPU
it runs on and no other.  Code which reaches into another pCPU's stack
while such page-tables are loaded takes a fatal page fault, as does
code touching a part of its own stack which the page-tables leave
unmapped.  The console then shows an address in the per-CPU stack
sub-area, which says whose stack it is only to someone who works it
out from the layout.

When a fatal page fault in Xen hits the per-CPU stack sub-area, add a
line to the panic message naming the CPU whose stack the address lies
in, the page of that stack, and whether it is this CPU's or another's;
or saying that no CPU's stack is there.  Nothing else changes, and
nothing is added without per-CPU stacks.  The panic, with the two dumps
before it, moves into fatal_page_fault(), not inlined, so that the
line's buffer is not in handle_PF()'s stack frame.

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.
---
 xen/arch/x86/traps.c | 43 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/xen/arch/x86/traps.c b/xen/arch/x86/traps.c
index 6d3c16bebb..042f820d8e 100644
--- a/xen/arch/x86/traps.c
+++ b/xen/arch/x86/traps.c
@@ -1723,6 +1723,42 @@ static int fixup_page_fault(unsigned long addr, struct cpu_user_regs *regs)
     return 0;
 }
 
+/*
+ * A fatal page fault in Xen.  With per-CPU stacks, also name the CPU whose
+ * stack @addr lies in, if it lies in the per-CPU stack sub-area.  Not
+ * inlined, so that the line's buffer is not in handle_PF()'s frame.
+ */
+static void noinline noreturn fatal_page_fault(
+    const struct cpu_user_regs *regs, unsigned int error_code,
+    unsigned long addr)
+{
+    unsigned long off = addr - PCPU_STACK_VIRT_START;
+    unsigned int cpu = off >> (STACK_ORDER + PAGE_SHIFT);
+    char stack[80] = "";
+
+    if ( cpu_stack_enabled &&
+         off < PCPU_STACK_VIRT_END - PCPU_STACK_VIRT_START )
+    {
+        if ( cpu < nr_cpu_ids && stack_pg[cpu] )
+            snprintf(stack, sizeof(stack),
+                     "In CPU%u's stack, page %lu of %u: %s CPU's\n", cpu,
+                     PFN_DOWN(off) & ((1UL << STACK_ORDER) - 1),
+                     1U << STACK_ORDER,
+                     cpu == smp_processor_id() ? "this" : "another");
+        else
+            snprintf(stack, sizeof(stack),
+                     "In the per-CPU stack area, at no CPU's stack\n");
+    }
+
+    show_execution_state(regs);
+    show_page_walk(addr);
+    panic("FATAL PAGE FAULT\n"
+          "[error_code=%04x]\n"
+          "Faulting linear address: %p\n"
+          "%s",
+          error_code, _p(addr), stack);
+}
+
 static void handle_PF(struct cpu_user_regs *regs, unsigned long addr /* cr2 */)
 {
     unsigned int error_code;
@@ -1776,12 +1812,7 @@ static void handle_PF(struct cpu_user_regs *regs, unsigned long addr /* cr2 */)
         }
 
     fatal:
-        show_execution_state(regs);
-        show_page_walk(addr);
-        panic("FATAL PAGE FAULT\n"
-              "[error_code=%04x]\n"
-              "Faulting linear address: %p\n",
-              error_code, _p(addr));
+        fatal_page_fault(regs, error_code, addr);
     }
 
     pv_inject_page_fault(regs->error_code, addr);
-- 
2.56.0


