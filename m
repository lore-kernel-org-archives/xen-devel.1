Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1489606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=LIbxc4Rj
Received: from list by lists.xenproject.org with outflank-mailman.1510039.1702808 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiTu-0001Ew-Rb; Wed, 02 Dec 2026 11:26:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510039.1702808; Wed, 02 Dec 2026 11:26:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiTs-00015S-Jq; Wed, 02 Dec 2026 11:26:36 +0000
Received: by outflank-mailman (input) for mailman id 1510039;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-0004EB-3q
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:11 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-00000006t0P-07qd;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiMv-0000000HXHL-2gcG;
 Wed, 02 Dec 2026 11:19:26 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=UskwA6lHiNHONz0lTZX1jVkHd0RsNmTimnzgNU+Ct1E=; b=LIbxc4RjrJc5jON3/njg7cWoT6
	T1n/nawo9Y0bYRxq7GEKc1ZjCP9htypbyTZFsG160Hyssucfrs4VcPdyuVaE3jQ+Qfc6HqUshH0rz
	T6sfbzNqSIdtw35fTpOqLBVhZtsocH2r6mUQHU4axG1Lz8xV62SUhpUuYLM18W9frFEg=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 56/65] x86/mm: write shadow stack tokens for the address the stack is used at
Date: Wed,  2 Dec 2026 11:18:12 +0000
Message-ID: <20261201-asi-hvm-v8-56-ccdab7ae3032@xenproject.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roger Pau Monne <roger.pau@citrix.com>

A supervisor shadow stack token holds the linear address it is used at.
On entry to Xen from a guest, and when an IST vector switches stacks,
the CPU takes SSP from MSR_PL0_SSP or from the interrupt SSP table, and
before it uses the shadow stack there, checks that the token at that
address contains the address itself, with the busy bit clear.  SETSSBSY,
on the SYSCALL and SYSENTER paths, checks it the same way.  So a token
must name the address its stack is used at, which need not be the
address memguard_guard_stack() writes it through.

The two are the same today: a stack is used at its directmap address.
But soon we'll want to make it possible for these to differ.

Give write_sss_token() the address the token is used at, separately
from the pointer it writes through.  No functional change.

Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>
Assisted-by: Claude Code:claude-fable-5, Claude Code:claude-opus-4-8, Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.

Changes since previously posted version ("x86: adventures in Address Space Isolation", v2):
- Split out of "x86/mm: switch to a per-CPU mapped stack when using
  ASI" (now "x86/mm: run every CPU on a per-CPU stack address"):
  write_sss_token()'s separate address alone, without
  memguard_guard_stack() taking a CPU.
---
 xen/arch/x86/mm.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/xen/arch/x86/mm.c b/xen/arch/x86/mm.c
index be429a174f..51f11d8a39 100644
--- a/xen/arch/x86/mm.c
+++ b/xen/arch/x86/mm.c
@@ -6797,17 +6797,20 @@ void free_pervcpu_mappings(struct vcpu *v)
     free_perdomain_l3(l3pg);
 }
 
-static void write_sss_token(unsigned long *ptr)
+static void write_sss_token(unsigned long *ptr, unsigned long va)
 {
     /*
      * A supervisor shadow stack token is its own linear address, with the
-     * busy bit (0) clear.
+     * busy bit (0) clear: @va is the address the token is used at.
      */
-    *ptr = (unsigned long)ptr;
+    *ptr = va;
 }
 
+/* Guard a xenheap stack, at @p, which is also the address it is used at. */
 void memguard_guard_stack(void *p)
 {
+    unsigned long va = (unsigned long)p;
+
     ASSERT(opt_fred >= 0); /* Confirm that FRED-ness has been resolved */
 
     /*
@@ -6818,17 +6821,22 @@ void memguard_guard_stack(void *p)
      */
     if ( IS_ENABLED(CONFIG_XEN_SHSTK) && !opt_fred )
     {
-        write_sss_token(p + (IST_MCE * IST_SHSTK_SIZE) - 8);
-        write_sss_token(p + (IST_NMI * IST_SHSTK_SIZE) - 8);
-        write_sss_token(p + (IST_DB  * IST_SHSTK_SIZE) - 8);
-        write_sss_token(p + (IST_DF  * IST_SHSTK_SIZE) - 8);
+        write_sss_token(p + (IST_MCE * IST_SHSTK_SIZE) - 8,
+                        va + (IST_MCE * IST_SHSTK_SIZE) - 8);
+        write_sss_token(p + (IST_NMI * IST_SHSTK_SIZE) - 8,
+                        va + (IST_NMI * IST_SHSTK_SIZE) - 8);
+        write_sss_token(p + (IST_DB  * IST_SHSTK_SIZE) - 8,
+                        va + (IST_DB  * IST_SHSTK_SIZE) - 8);
+        write_sss_token(p + (IST_DF  * IST_SHSTK_SIZE) - 8,
+                        va + (IST_DF  * IST_SHSTK_SIZE) - 8);
     }
     map_pages_to_xen((unsigned long)p, virt_to_mfn(p), 1, PAGE_HYPERVISOR_SHSTK);
 
     /* Primary Shadow Stack.  1x 4k in stack page 5. */
     p += PRIMARY_SHSTK_SLOT * PAGE_SIZE;
+    va += PRIMARY_SHSTK_SLOT * PAGE_SIZE;
     if ( IS_ENABLED(CONFIG_XEN_SHSTK) && !opt_fred )
-        write_sss_token(p + PAGE_SIZE - 8);
+        write_sss_token(p + PAGE_SIZE - 8, va + PAGE_SIZE - 8);
 
     map_pages_to_xen((unsigned long)p, virt_to_mfn(p), 1, PAGE_HYPERVISOR_SHSTK);
 }
-- 
2.56.0


