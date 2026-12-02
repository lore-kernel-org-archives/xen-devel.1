Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33092606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=Qnp+hxwD
Received: from list by lists.xenproject.org with outflank-mailman.1509921.1702555 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiM5-0006O4-GL; Wed, 02 Dec 2026 11:18:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509921.1702555; Wed, 02 Dec 2026 11:18:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiM5-0006Nq-D2; Wed, 02 Dec 2026 11:18:33 +0000
Received: by outflank-mailman (input) for mailman id 1509921;
 Wed, 02 Dec 2026 11:18:31 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiM3-000695-UA
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:18:31 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiM3-00000006sng-2Gt3;
 Wed, 02 Dec 2026 11:18:31 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiM3-0000000HXHL-0Klj;
 Wed, 02 Dec 2026 11:18:31 +0000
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
	bh=4pm7x8MG7B5qGCsPk37SHX+U++Xc5IrODXZtgqzPH40=; b=Qnp+hxwDulXhm3o2YuWmC/l2Xt
	mLTBA+VFgcgczzu3+1WpeZrOF3J+cwnRkqTXRL5dz8kS6ivVy3BmG+EpBQzH9qjsP7dnhbyvuiRvz
	rWt/Wj9JGAOyAIyDAvjcuERRbIIZ1mOJJj4SGRRxy7Cb5DUVWESU9yB3ST9KJd4OQI4c=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Jason Andryuk <jason.andryuk@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 04/65] x86/svm: Pass struct vcpu to svm_vmcb_dump()
Date: Wed,  2 Dec 2026 11:17:20 +0000
Message-ID: <20261201-asi-hvm-v8-4-ccdab7ae3032@xenproject.org>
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

svm_vmcb_dump() prints virt_to_maddr() of the VMCB it's passed, which
is right only while VMCBs are reached through the directmap.  Pass
instead the vcpu, fish out the physical address from that, and map it
ourselves.

This prepares for moving VMCBs off the xenheap.

Assisted-by: Claude Code:claude-fable-5, Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
CC: Ross Lagerwall <ross.lagerwall@citrix.com>

Changes in v8:
- Map the VMCB through a pointer-to-const, as svm_vmcb_dump() only
  reads it.

Changes in v7:
- Rebase over "x86/svm: Drop 'struct' from the vmcb_struct type".
- Pass `struct vcpu` so that we can print the paddr (Jan Beulich).
- Retitle (was: "x86/svm: drop svm_vmcb_dump()'s paddr").
- Assert in svm_vmexit_handler() that its vmcb is still the vCPU's
  before dumping it.
- Message: VMCBs move off the xenheap.

Changes in v5:
- Keep VCPU_svm_vmcb: svm_asm_do_resume() now uses it, since
  df8d101a3854 ("x86/svm: Work around VMRUN's corruption of
  VMCB.INTR_SHADOW") in staging.
- Retitle (was: "x86/svm: drop svm_vmcb_dump()'s paddr and the unused
  VCPU_svm_vmcb").

Changes in v4:
- New in this version.
---
 xen/arch/x86/hvm/svm/svm.c  |  3 ++-
 xen/arch/x86/hvm/svm/vmcb.c | 20 ++++++++++++--------
 xen/arch/x86/hvm/svm/vmcb.h |  2 +-
 3 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/xen/arch/x86/hvm/svm/svm.c b/xen/arch/x86/hvm/svm/svm.c
index d5cfa78c57..00fbf631ad 100644
--- a/xen/arch/x86/hvm/svm/svm.c
+++ b/xen/arch/x86/hvm/svm/svm.c
@@ -2688,7 +2688,8 @@ void asmlinkage svm_vmexit_handler(void)
     if ( unlikely(exit_reason == VMEXIT_INVALID) )
     {
         gdprintk(XENLOG_ERR, "invalid VMCB state:\n");
-        svm_vmcb_dump(__func__, vmcb);
+        ASSERT(vmcb == v->arch.hvm.svm.vmcb);
+        svm_vmcb_dump(__func__, v);
         domain_crash(v->domain);
         goto out;
     }
diff --git a/xen/arch/x86/hvm/svm/vmcb.c b/xen/arch/x86/hvm/svm/vmcb.c
index f9e949659d..f90609198a 100644
--- a/xen/arch/x86/hvm/svm/vmcb.c
+++ b/xen/arch/x86/hvm/svm/vmcb.c
@@ -268,20 +268,26 @@ static void svm_dump_sel(const char *name, const struct segment_register *s)
            name, s->sel, s->attr, s->limit, s->base);
 }
 
-void svm_vmcb_dump(const char *from, const struct vmcb *vmcb)
+void svm_vmcb_dump(const char *from, const struct vcpu *v)
 {
     struct vcpu *curr = current;
+    paddr_t pa = v->arch.hvm.svm.vmcb_pa;
+    const struct vmcb *vmcb = SVM_MAP_VMCB_ONE(v, v->arch.hvm.svm.vmcb, pa);
 
     /*
      * If we are dumping the VMCB currently in context, some guest state may
      * still be cached in hardware.  Retrieve it.
      */
-    if ( vmcb == curr->arch.hvm.svm.vmcb )
+    if ( v == curr )
         svm_sync_vmcb(curr, vmcb_in_sync);
 
     printk("Dumping guest's current state at %s...\n", from);
+    /*
+     * Always print the vaddr from the vcpu struct; the local vmcb
+     * pointer variable may be a transient mapping.
+     */
     printk("Size of VMCB = %zu, paddr = %"PRIpaddr", vaddr = %p\n",
-           sizeof(struct vmcb), virt_to_maddr(vmcb), vmcb);
+           sizeof(struct vmcb), pa, v->arch.hvm.svm.vmcb);
 
     printk("cr_intercepts = %#x dr_intercepts = %#x "
            "exception_intercepts = %#x\n",
@@ -343,6 +349,8 @@ void svm_vmcb_dump(const char *from, const struct vmcb *vmcb)
     svm_dump_sel("LDTR", &vmcb->ldtr);
     svm_dump_sel("IDTR", &vmcb->idtr);
     svm_dump_sel("  TR", &vmcb->tr);
+
+    SVM_UNMAP_VMCB(v, vmcb);
 }
 
 bool svm_vmcb_isvalid(
@@ -437,17 +445,13 @@ static void cf_check vmcb_dump(unsigned char ch)
         printk("\n>>> Domain %d <<<\n", d->domain_id);
         for_each_vcpu ( d, v )
         {
-            const struct vmcb *vmcb;
-
             if ( !v->is_initialised )
             {
                 printk("\tVCPU %u: not initialized\n", v->vcpu_id);
                 continue;
             }
             printk("\tVCPU %d\n", v->vcpu_id);
-            vmcb = SVM_MAP_VMCB(v);
-            svm_vmcb_dump("key_handler", vmcb);
-            SVM_UNMAP_VMCB(v, vmcb);
+            svm_vmcb_dump("key_handler", v);
 
             process_pending_softirqs();
         }
diff --git a/xen/arch/x86/hvm/svm/vmcb.h b/xen/arch/x86/hvm/svm/vmcb.h
index 2ffb6b1b99..070a44ff6c 100644
--- a/xen/arch/x86/hvm/svm/vmcb.h
+++ b/xen/arch/x86/hvm/svm/vmcb.h
@@ -561,7 +561,7 @@ int  svm_create_vmcb(struct vcpu *v);
 void svm_destroy_vmcb(struct vcpu *v);
 
 void setup_vmcb_dump(void);
-void svm_vmcb_dump(const char *from, const struct vmcb *vmcb);
+void svm_vmcb_dump(const char *from, const struct vcpu *v);
 bool svm_vmcb_isvalid(const char *from, const struct vmcb *vmcb,
                       const struct vcpu *v, bool verbose);
 
-- 
2.56.0


