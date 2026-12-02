Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1CA606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=MzW8deyL
Received: from list by lists.xenproject.org with outflank-mailman.1510067.1703075 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUy-0006o0-Ok; Wed, 02 Dec 2026 11:27:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510067.1703075; Wed, 02 Dec 2026 11:27:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUw-0006e8-UH; Wed, 02 Dec 2026 11:27:42 +0000
Received: by outflank-mailman (input) for mailman id 1510067;
 Wed, 02 Dec 2026 11:26:12 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTU-0004Hd-A8
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:12 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTU-00000006t4X-0jKM;
 Wed, 02 Dec 2026 11:26:12 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiMq-0000000HXHL-03EP;
 Wed, 02 Dec 2026 11:19:20 +0000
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
	bh=3WxmoBlnZ/r74TzJLpJMcTeGKxmsrfeIqVsxaNnzkU0=; b=MzW8deyL/Ke60tS5PMZgBiG7vI
	0hlw4jervfm5fHrD146STTYjQqrQs3RbvdiGvCyBvC475f36bG8JN/YK7hQBOwgoqBrKW12igkdN0
	aclT+qefV5WDosrgXTu3FisIehwOMcBOadCS9p1lUL1IOB03T+jAB30lSJTPMp3TpQW4=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 51/65] x86/traps: have show_stack_overflow() expect the stack the TSS names
Date: Wed,  2 Dec 2026 11:18:07 +0000
Message-ID: <20261201-asi-hvm-v8-51-ccdab7ae3032@xenproject.org>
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

show_stack_overflow() says when a double fault's stack pointer is off
the CPU's stack, by comparing the stack it is on with stack_base[],
the address the stack was allocated at.  Eventually we plan to have
stack_base[] be zero under some conditions.

The TSS's rsp0 names the stack the CPU was set up to run on:
load_system_tables() takes it from the running stack pointer, as
init_fred_tss() does with FRED, and the report prints it already.
Compare with that instead.  Once smp_prepare_cpus() has recorded the
BSP's stack, the two name the same stack; a later change runs CPUs on
their stacks at an address other than the one they were allocated at.
Before smp_prepare_cpus(), stack_base[0] is NULL, so the check as it
stands reports any double fault on the BSP as off its stack; rsp0
names the BSP's stack from traps_init() on.

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.

Changes since previously posted version ("x86: adventures in Address Space Isolation", v2):
- Split out of "x86/mm: switch to a per-CPU mapped stack when using
  ASI" (now "x86/mm: run every CPU on a per-CPU stack address"), where
  PCPU_STACK_VIRT() was expected with per-CPU stacks in use only; rsp0
  is now expected in all cases.
---
 xen/arch/x86/traps.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/xen/arch/x86/traps.c b/xen/arch/x86/traps.c
index 256f240546..6ecbe171fc 100644
--- a/xen/arch/x86/traps.c
+++ b/xen/arch/x86/traps.c
@@ -856,10 +856,13 @@ static void show_stack_overflow(unsigned int cpu, const struct cpu_user_regs *re
     unsigned long esp = regs->rsp;
     unsigned long curr_stack_base = esp & ~(STACK_SIZE - 1);
     unsigned long esp_top, esp_bottom;
+    /* The stack this CPU runs on, as its TSS names it. */
+    const void *stack =
+        _p(per_cpu(tss_page, cpu).tss.rsp0 & ~(STACK_SIZE - 1));
 
-    if ( _p(curr_stack_base) != stack_base[cpu] )
+    if ( _p(curr_stack_base) != stack )
         printk("Current stack base %p differs from expected %p\n",
-               _p(curr_stack_base), stack_base[cpu]);
+               _p(curr_stack_base), stack);
 
     esp_bottom = (esp | (STACK_SIZE - 1)) + 1;
     esp_top    = esp_bottom - PRIMARY_STACK_SIZE;
-- 
2.56.0


