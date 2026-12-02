Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37411606A337
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=1ddq7rc2
Received: from list by lists.xenproject.org with outflank-mailman.1510058.1702967 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUY-0001MD-Kq; Wed, 02 Dec 2026 11:27:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510058.1702967; Wed, 02 Dec 2026 11:27:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUW-0001Gu-UJ; Wed, 02 Dec 2026 11:27:16 +0000
Received: by outflank-mailman (input) for mailman id 1510058;
 Wed, 02 Dec 2026 11:26:12 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTU-0004GQ-1K
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:12 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-00000006t2v-39Np;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiMu-0000000HXHL-2YvQ;
 Wed, 02 Dec 2026 11:19:25 +0000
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
	bh=khCzC9HUhs3iLR0GygAqR9O5G1Jcj3LaPBP0ggMA2Ns=; b=1ddq7rc2DgilB9TYv/dmAavVf+
	5r5pf+zXMretunBc14W83Fqqn5g5hyDM/TbO6JYTcEnnw83pp7B0cOjnL5Cqc79JChtj79TYqjeyr
	KXVoWw8TIDeSsl70/e2JCmqo3yqYeFLxGdxDJqr5sJlUZC+HWGDjByG7cZ87w5XCUNZ0=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 55/65] x86/spec-ctrl: keep cpu-stack off while XPTI is enabled
Date: Wed,  2 Dec 2026 11:18:11 +0000
Message-ID: <20261201-asi-hvm-v8-55-ccdab7ae3032@xenproject.org>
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

XPTI gives each pCPU a root page-table of its own, which the pCPU runs
on while a 64-bit PV guest using XPTI is in context.  It maps the pCPU's
stack, cloned at its directmap address: the entry paths read the
stack's cpu_info block before they switch to the full page-tables, so
the stack must be mapped at the address the pCPU runs on in both.

Per-CPU stacks, as the cpu-stack option describes them, move every
pCPU onto a stack at an address of its own.  Giving XPTI's root
page-tables their own mapping of the stack there is left for a later
change.  Until then, keep cpu-stack off, for every domain kind, while
XPTI is enabled for the hardware domain or for other PV domains, by
default or explicitly, and say so in the boot log.

XPTI's own handling is unchanged: with cpu-stack off its root clones
the stack's directmap alias, as before.

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.

Changes since previously posted version ("x86: adventures in Address Space Isolation", v2):
- New.
---
 docs/misc/xen-command-line.pandoc |  5 ++++-
 xen/arch/x86/spec_ctrl.c          | 17 +++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-line.pandoc
index 4404d70661..1941d790dd 100644
--- a/docs/misc/xen-command-line.pandoc
+++ b/docs/misc/xen-command-line.pandoc
@@ -238,7 +238,9 @@ are meant to be used for debugging purposes only.**
   addresses, the stack of the CPU it runs on and no other; the page-tables
   of all other contexts map every CPU's stack there.  `cpu-stack` relies
   on `vcpu-pt`: enabling the former enables the latter, and disabling the
-  latter disables the former, whichever comes last.
+  latter disables the former, whichever comes last.  It is disabled, with
+  a boot-log warning, while XPTI is enabled for the hardware domain or for
+  PV domains (see `xpti`), by default or explicitly.
 
 * `directmap` (only available when Xen is built with
   `CONFIG_SPARSE_DIRECTMAP`) runs guest contexts on a sparse view of the
@@ -3166,6 +3168,7 @@ other for a PV domain.  Enabled explicitly, as a whole or with `dom0` or
 `domu`, XPTI keeps the PV domains it covers off the sparse view, and the boot
 log says so.  Left to its default, XPTI is disabled for the PV domains using
 the sparse view, with a boot-log warning where it would otherwise be enabled.
+While XPTI is enabled, for `dom0` or `domu`, `asi=cpu-stack` is disabled.
 
 ### xsave (x86)
 > `= <boolean>`
diff --git a/xen/arch/x86/spec_ctrl.c b/xen/arch/x86/spec_ctrl.c
index 474ce8b026..feb46b5826 100644
--- a/xen/arch/x86/spec_ctrl.c
+++ b/xen/arch/x86/spec_ctrl.c
@@ -2422,6 +2422,23 @@ void __init init_speculation_mitigations(void)
 
     xpti_init_default();
 
+    /*
+     * XPTI's per-CPU root page-table, on which a CPU runs while a PV guest
+     * using XPTI is in context, maps the CPU's stack at its directmap
+     * address.  Per-CPU stacks run each CPU on its stack at an address of
+     * its own; until XPTI's root page-table is given its own mapping of the
+     * stack there, they stay off while XPTI is enabled, for the hardware
+     * domain or for other PV domains, wherever they would be in use: for
+     * HVM domains, a PVH hardware domain included.
+     */
+    if ( IS_ENABLED(CONFIG_PV) && IS_ENABLED(CONFIG_HVM) &&
+         (opt_xpti_hwdom || opt_xpti_domu) &&
+         (opt_cpu_stack_hvm || (opt_dom0_pvh && opt_pvh_cpu_stack_hwdom)) )
+    {
+        printk(XENLOG_WARNING "XPTI enabled, disabling cpu-stack\n");
+        opt_cpu_stack_hvm = opt_pvh_cpu_stack_hwdom = false;
+    }
+
     l1tf_calculations();
 
     /*
-- 
2.56.0


