Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B75606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=EJ2x8vgI
Received: from list by lists.xenproject.org with outflank-mailman.1510053.1702947 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUT-0000IG-GE; Wed, 02 Dec 2026 11:27:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510053.1702947; Wed, 02 Dec 2026 11:27:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiUR-00009x-Mu; Wed, 02 Dec 2026 11:27:11 +0000
Received: by outflank-mailman (input) for mailman id 1510053;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-0004Ej-DG
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:26:11 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiTT-00000006t0p-0iZw;
 Wed, 02 Dec 2026 11:26:11 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiN6-0000000HXHL-0ZJy;
 Wed, 02 Dec 2026 11:19:36 +0000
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
	bh=1mfntIqyagvWwW4QR57Dd+i1gQbuczNoRm1eAL+tWXg=; b=EJ2x8vgI57+IwQSc2XY7dJ+VdU
	9otOAtFeeY6RiGzcr1uew7yJFMzPPvWyGL6Eywfj99SVvAaHMmnYsHpG3oX2cjvn08UMBHue0nBoK
	sttnch5qz8s7JCcPdpehfciU/FT5c0gocrjT+roJJFcnYlK+HkE/1ihUnkhuWCcZ52CU=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v8 65/65] xen/wait: crash the domain if the saved stack is not this CPU's
Date: Wed,  2 Dec 2026 11:18:21 +0000
Message-ID: <20261201-asi-hvm-v8-65-ccdab7ae3032@xenproject.org>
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

check_wakeup_from_wait() copies the frames which __prepare_to_wait()
saved back to the absolute address they were taken from (wqv->esp), in
the stack the vCPU ran on when it went to wait.  That is the stack it
runs on now only because the vCPU stayed pinned to the same pCPU, which
the function checks (VCPU_AFFINITY_WAIT), crashing the domain if the
pin was lost.  Each pCPU's stack is at an address of its own (with
per-CPU stacks, at PCPU_STACK_VIRT()), so if anything else let the vCPU
resume elsewhere, the copy would write into another pCPU's stack, which
that pCPU may be using, and the vCPU would go on running on it; on the
page-tables of a cpu_stack vCPU, which map no other pCPU's stack there,
the copy would fault instead.

Check the address itself as well: crash the domain, as for a lost pin,
unless wqv->esp lies in the stack this CPU runs on
(ptr_on_current_stack(): one XOR and a test).  The two failures share
the crash path.

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.

Changes since previously posted version ("x86: adventures in Address Space Isolation", v2):
- New.
---
 xen/common/wait.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/xen/common/wait.c b/xen/common/wait.c
index 2a12055f78..4e9145aa13 100644
--- a/xen/common/wait.c
+++ b/xen/common/wait.c
@@ -197,12 +197,19 @@ void check_wakeup_from_wait(void)
     if ( unlikely(!(curr->affinity_broken & VCPU_AFFINITY_WAIT)) )
     {
         gdprintk(XENLOG_ERR, "vcpu affinity lost\n");
-        domain_crash(curr->domain);
+        goto crash;
+    }
 
-        /* Re-initiate scheduler and don't longjmp(). */
-        raise_softirq(SCHEDULE_SOFTIRQ);
-        for ( ; ; )
-            do_softirq();
+    /*
+     * The frames go back to the address they were taken from, which must lie
+     * in the stack this CPU runs on, not in another CPU's.
+     */
+    if ( unlikely(!ptr_on_current_stack(wqv->esp)) )
+    {
+        gdprintk(XENLOG_ERR,
+                 "saved stack pointer %p not on this CPU's stack\n",
+                 wqv->esp);
+        goto crash;
     }
 
     /*
@@ -247,6 +254,14 @@ void check_wakeup_from_wait(void)
                      "c" ((char *)get_cpu_info() - (char *)wqv->esp)
                    : "memory" );
     unreachable();
+
+ crash:
+    domain_crash(curr->domain);
+
+    /* Re-initiate scheduler and don't longjmp(). */
+    raise_softirq(SCHEDULE_SOFTIRQ);
+    for ( ; ; )
+        do_softirq();
 }
 
 #else /* !CONFIG_X86 */
-- 
2.56.0


