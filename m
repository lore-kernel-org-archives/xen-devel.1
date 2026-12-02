Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99306606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=LdUWptwb
Received: from list by lists.xenproject.org with outflank-mailman.1510056.1702987 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUd-0002Im-O1; Wed, 02 Dec 2026 11:27:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510056.1702987; Wed, 02 Dec 2026 11:27:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUb-00026w-Bq; Wed, 02 Dec 2026 11:27:21 +0000
Received: by outflank-mailman (input) for mailman id 1510056;
 Wed, 02 Dec 2026 11:26:12 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTU-0004GU-1l
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:12 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-00000006t3W-3tKT;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiMr-0000000HXHL-3fiT;
 Wed, 02 Dec 2026 11:19:22 +0000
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
	bh=SPkFtm8MNLd1y5pKeaqInw0VqNzGHGYBNuwtrgLr30E=; b=LdUWptwbOuQVXbAwu0dHgJ0p+R
	t7wql8N5BhF+rIqEAY+t4U9f0nA8MS2As+dqAVHfE/SPu2TgKrs08xtgarqapeSHkFGDveSSE5GvD
	POs7KYsj8KU5FWo02EOjrbw8pvSEwQmUTN26lqMTJGArWbDx7uKY7Tkg92cX0/E6z3eM=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 53/65] x86: keep a per-CPU mirror of current for cross-CPU readers
Date: Wed,  2 Dec 2026 11:18:09 +0000
Message-ID: <20261201-asi-hvm-v8-53-ccdab7ae3032@xenproject.org>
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

get_cpu_current(cpu) reads another CPU's current vCPU by dereferencing
that CPU's stack (the cpu_info block at its top) through stack_base[].
It is the only runtime cross-CPU consumer of a stack address: the core
scheduling rendezvous (sched_switch_units()) and the runqueue dump use
it.  With per-CPU mapped stacks (Address Space Isolation), and even
more so once the stack pages have no alias in the sparse directmap
view, another CPU's stack is not reachable from every context, so the
value must live somewhere that is.

Keep a per-CPU mirror of current, written by set_current() alongside
the stack field (one extra store on context switch), plus the one
open-coded set_current() equivalent in cpu_smpboot_alloc(), and make
get_cpu_current() read the mirror.

Note that the pre-existing per_cpu(curr_vcpu) is not a substitute: it
tracks whose register state is loaded on the hardware, which lags
behind current across lazy idle switches, whereas the scheduler wants
the scheduling notion of current.  The stack-embedded field remains
authoritative for entry code, which only ever reads it on the local
CPU.

Groundwork for per-CPU stack mappings: cross-CPU readers of current
must not depend on reaching another CPU's stack once stacks are mapped
per-CPU.

Assisted-by: Claude Code:claude-opus-4-8, Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.

Changes since previously posted version ("x86: adventures in Address Space Isolation", v2):
- New: v2 left get_cpu_current() reading the other CPU's stack
  through stack_base[], which the full directmap kept reachable.
---
 xen/arch/x86/domain.c              |  1 +
 xen/arch/x86/include/asm/current.h | 15 ++++++++++++++-
 xen/arch/x86/include/asm/smp.h     |  7 +++----
 xen/arch/x86/smpboot.c             |  1 +
 4 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/xen/arch/x86/domain.c b/xen/arch/x86/domain.c
index f3e393088f..1df44f6216 100644
--- a/xen/arch/x86/domain.c
+++ b/xen/arch/x86/domain.c
@@ -79,6 +79,7 @@
 #endif
 
 DEFINE_PER_CPU(struct vcpu *, curr_vcpu);
+DEFINE_PER_CPU(struct vcpu *, current_vcpu);
 
 static void cf_check default_idle(void);
 void (*pm_idle) (void) __read_mostly = default_idle;
diff --git a/xen/arch/x86/include/asm/current.h b/xen/arch/x86/include/asm/current.h
index 875fe41d92..0e2218c0c4 100644
--- a/xen/arch/x86/include/asm/current.h
+++ b/xen/arch/x86/include/asm/current.h
@@ -101,8 +101,21 @@ static inline attr_const struct cpu_info *get_cpu_info(void)
     return get_cpu_info_from_stack(sp);
 }
 
+/*
+ * Mirror of the stack-embedded ->current_vcpu, for readers on other CPUs,
+ * which need not be able to reach this CPU's stack.  Entry code reads the
+ * stack copy.  Unlike per_cpu(curr_vcpu), which tracks whose state is loaded
+ * and lags behind current across lazy idle switches, this follows current.
+ */
+DECLARE_PER_CPU(struct vcpu *, current_vcpu);
+
 #define get_current()         (get_cpu_info()->current_vcpu)
-#define set_current(vcpu)     (get_cpu_info()->current_vcpu = (vcpu))
+#define set_current(v) do {                                    \
+    struct vcpu *set_current__v = (v);                          \
+                                                                \
+    this_cpu(current_vcpu) = set_current__v;                    \
+    get_cpu_info()->current_vcpu = set_current__v;              \
+} while ( 0 )
 #define current               (get_current())
 
 #define smp_processor_id()    (get_cpu_info()->processor_id)
diff --git a/xen/arch/x86/include/asm/smp.h b/xen/arch/x86/include/asm/smp.h
index 8278d0b225..77c489cfe5 100644
--- a/xen/arch/x86/include/asm/smp.h
+++ b/xen/arch/x86/include/asm/smp.h
@@ -63,11 +63,10 @@ void set_nr_sockets(void);
 extern cpumask_t **socket_cpumask;
 
 /*
- * To be used only while no context switch can occur on the cpu, i.e.
- * by certain scheduling code only.
+ * To be used only for an online CPU, and while no context switch can
+ * occur on it, i.e. by certain scheduling code only.
  */
-#define get_cpu_current(cpu) \
-    (get_cpu_info_from_stack((unsigned long)stack_base[cpu])->current_vcpu)
+#define get_cpu_current(cpu) per_cpu(current_vcpu, cpu)
 
 extern unsigned int disabled_cpus;
 extern bool unaccounted_cpus;
diff --git a/xen/arch/x86/smpboot.c b/xen/arch/x86/smpboot.c
index d03c19f4c0..4bd37e3c99 100644
--- a/xen/arch/x86/smpboot.c
+++ b/xen/arch/x86/smpboot.c
@@ -1088,6 +1088,7 @@ static int cpu_smpboot_alloc(unsigned int cpu)
     init_shadow_spec_ctrl_state(info);
 
     info->current_vcpu = idle_vcpu[cpu]; /* set_current() */
+    per_cpu(current_vcpu, cpu) = idle_vcpu[cpu];
     per_cpu(curr_vcpu, cpu) = idle_vcpu[cpu];
     per_cpu(pgtable_vcpu, cpu) = idle_vcpu[cpu];
 
-- 
2.56.0


