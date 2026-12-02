Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EB5606A323
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=KfZhxYx5
Received: from list by lists.xenproject.org with outflank-mailman.1510051.1702915 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUL-000709-Ae; Wed, 02 Dec 2026 11:27:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510051.1702915; Wed, 02 Dec 2026 11:27:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUJ-0006tp-P8; Wed, 02 Dec 2026 11:27:03 +0000
Received: by outflank-mailman (input) for mailman id 1510051;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-0004FH-Ht
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:11 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-00000006t1y-1y4Z;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiMq-0000000HXHL-3wVe;
 Wed, 02 Dec 2026 11:19:21 +0000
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
	bh=KvuU67vZkjzLNTf7qxzOu2+Y8CrTQXhpivQ1w8+odok=; b=KfZhxYx563SufCHV8YsM3fbh7e
	FUWsW/w921i4i0N4Mii957b4xQzvJ9rEFnBdXGQ2m/RaVOTttDORVLnGICChXFUXQSug/aSbRhibq
	xMHItuOFkHEJf4qXj5flsjvLAooTqX8+QlQbo1b2Fy2EmhGbfFNt+AlKC2rIDg0vBvHs=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 52/65] x86/smpboot: track per-CPU stack pages alongside stack_base
Date: Wed,  2 Dec 2026 11:18:08 +0000
Message-ID: <20261201-asi-hvm-v8-52-ccdab7ae3032@xenproject.org>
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

stack_base[] holds each CPU's stack as a directmap (or image) virtual
address, and users needing the underlying MFNs translate with
virt_to_mfn().  Once stacks can come from the domain heap, so that the
sparse directmap view, which maps the xenheap, holds no alias of them,
a stack's directmap address is no longer one that every context can
use: the authoritative datum is the page, not a virtual address.

Introduce stack_pg[], filled by cpu_alloc_stack() and cleared by the
free path.  It has no users yet: per-CPU stack mappings, which build
on the page rather than on a virtual address, are to come.

Assisted-by: Claude Code:claude-opus-4-8, Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.

Changes since previously posted version ("x86: adventures in Address Space Isolation", v2):
- New: v2 took the stacks' MFNs from stack_base[] with virt_to_mfn(),
  its stacks being xenheap pages.
---
 xen/arch/x86/include/asm/smp.h |  3 +++
 xen/arch/x86/smpboot.c         | 10 ++++++++++
 2 files changed, 13 insertions(+)

diff --git a/xen/arch/x86/include/asm/smp.h b/xen/arch/x86/include/asm/smp.h
index 572b39b01c..8278d0b225 100644
--- a/xen/arch/x86/include/asm/smp.h
+++ b/xen/arch/x86/include/asm/smp.h
@@ -72,6 +72,9 @@ extern cpumask_t **socket_cpumask;
 extern unsigned int disabled_cpus;
 extern bool unaccounted_cpus;
 
+/* The page underlying each CPU's stack; see stack_base[]. */
+extern struct page_info *stack_pg[NR_CPUS];
+
 void *cpu_alloc_stack(unsigned int cpu);
 
 #endif /* !__ASSEMBLER__ */
diff --git a/xen/arch/x86/smpboot.c b/xen/arch/x86/smpboot.c
index 285215b615..d03c19f4c0 100644
--- a/xen/arch/x86/smpboot.c
+++ b/xen/arch/x86/smpboot.c
@@ -89,6 +89,12 @@ static enum cpu_state {
 #define set_cpu_state(state) do { smp_mb(); cpu_state = (state); } while (0)
 
 void *stack_base[NR_CPUS];
+/*
+ * The page underlying each CPU's stack.  stack_base[] names the same stack,
+ * except that stack_base[0] holds the BSP's image stack (cpu0_stack) until
+ * the BSP moves to its heap stack, which stack_pg[0] names from allocation.
+ */
+struct page_info *stack_pg[NR_CPUS];
 
 void initialize_cpu_data(unsigned int cpu)
 {
@@ -1034,6 +1040,7 @@ static void cpu_smpboot_free(unsigned int cpu, bool remove)
         {
             memguard_unguard_stack(stack_base[cpu]);
             FREE_XENHEAP_PAGES(stack_base[cpu], STACK_ORDER);
+            stack_pg[cpu] = NULL;
         }
     }
 }
@@ -1050,7 +1057,10 @@ void *cpu_alloc_stack(unsigned int cpu)
     stack = alloc_xenheap_pages(STACK_ORDER, memflags);
 
     if ( stack )
+    {
+        stack_pg[cpu] = virt_to_page(stack);
         memguard_guard_stack(stack);
+    }
 
     return stack;
 }
-- 
2.56.0


