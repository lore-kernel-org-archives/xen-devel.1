Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E370606A321
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMg31fSA
Received: from list by lists.xenproject.org with outflank-mailman.1548235.1722428 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRt-0002aD-Ka; Thu, 24 Dec 2026 16:13:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548235.1722428; Thu, 24 Dec 2026 16:13:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRt-0002Yp-FV; Thu, 24 Dec 2026 16:13:49 +0000
Received: by outflank-mailman (input) for mailman id 1548235;
 Thu, 24 Dec 2026 16:13:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRr-0001zL-Go
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRq-00Fwv8-Tq
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:46 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d4461-e002-0a2a0a5209dd-0a2a4507d48c-42
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:46 +0100
Received: from [209.85.218.45] (helo=mail-ej1-f45.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44ba-b4ea-0a2a45070019-d155da2db9fe-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:46 +0100
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so403948166b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:46 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:46 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128826; x=1798733626; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4pN8BuN4qzN2FrEerSrDf5fnd/E/z+dC0cdd/yJrQs=;
        b=JMg31fSAX664bCVPQq2KKRmUtSXDRzEJHPtyCpp2nJgBPRlaVipuj60ZsFLhRKuKzo
         LUMYiEQIcSuTqmwzPjjD5vp07AEpcg1J7QXK1lkqK+Q0mLwxwjLskqbOPIvsUWly1YQb
         EqkmNDN/EJ/rCbhlOW0wqClS4HldUEQEEUwcUawHM/ui4Bts+GU4e/Ef8oxTVjKRNRA7
         Nb1tOG9tyGfdV8JA4N6ArziX2G04gRo7pCMJ3aOZE0brPW1A0kAPR7eTHqApU3EWDtOT
         ZiwRNaqn81vlKG+5EgMU82OmEYUfFCMxmWY58pTy31FUjoaArOz8AlFP6D9d5byB8EEu
         OGPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128826; x=1798733626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4pN8BuN4qzN2FrEerSrDf5fnd/E/z+dC0cdd/yJrQs=;
        b=JY+xC0rmxE2s7H4wz3UVgyzrI+Fje1yI7RJjK7/3zVRh1yyzrVJ5UbMCs+Fn5hgMhG
         /4eVsw0KwiqjbiA/foqUPyGsoxkWqj4zlZ7XjYNqPApRmVHS4M/REGOlgp6P40zvjxsu
         iv+hFT8vzcw/tJxzHuDUseB0wZbW2ncdAqDVZkbAuNHIA27P+s6RMV2+LQ01vBgLU0J2
         Bd9Lii5ToTXi8rPwakPVodUSagZfxvTfTQKMG5QRpBbAHOxFVRR9wapXrP5j+8oEL5gE
         21nIR2MuPH4duepO+0t9CgR6DxCkKk7a93tpQZp5kgsCPV2wb+a2GIwem07oTpTrru3N
         rtig==
X-Gm-Message-State: AB4q+uGNX/ncl4e57lYyDaTGgTMCkydrY59VRZxUNd8WUtAbVgJZ22gn
	cfrHTJXUE56HDM4/FEzN++l019WFocYSPid8fw4oLck7xPAefwp4CxJCGNmZPQ==
X-Gm-Gg: AZFdTZeUd1AInri2/zfvLgwaVWnrGzhdfo0nLkGO9Fk1+y9P16AXMBniXUW3vOzVzG0
	aYb76PCK9LL/34wldYlqKpkj7Betuc4zXhQdxbSx7p8U6ciLemb3FsNHEewGX/QJ4Fu3VgFMd8r
	Cfm3wNUQKpDbAtgDuPLZhgHza78KD52JkVjO0UfhN6p9lsPWMTU07YQiuTCtBlthN9B9KI7fQ75
	8nkGvTgRhDXSs6U09lwCLHJi79sZj4OECxgkwJVnDmuUpj/8bLuWH9rWa1ag0J5syLJSBkP4qE5
	iKFVl7jbWvWk6W6zscAQ/8xQeVVGhe2avj/K8LDHol2w9DkHBMIsN8y3oRBJ3grc3ekK3svR5b+
	IRGOMdz8jCtPxGqUZ9nOXoxEv1MWisuxWoWF8ZidexkjIqee/jqmP5B2Aq+DlRpTot9afi93x8P
	s1Li1lz0rHpPvsmoxMKIL1TEH/Kj5gRO+2eHdqMnJFQthQUmKphK4QE98HbAB694ZA1lcYlTRXm
	Xbx4Gavij8cc+yZlhNhLRi9jjfn5z094FsEUzaF8nk0/N4EePsy0x5IoprlJJxplvZ3CM4/ut62
	9fpcQn/66Als/fHJ6DYstLvIsqlJzcSP9O6Cuk9TQYD61b+/w6gsVQuoPlWFIkYxnjmfmUqen3U
	auEYn2chQvdglrvQ=
X-Received: by 2002:a17:907:9408:b0:c55:bfd9:921a with SMTP id a640c23a62f3a-c59ea801dbcmr676354866b.9.1798128826253;
        Thu, 24 Dec 2026 08:13:46 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 07/39] xen/riscv: claim the VMID before writing HGATP
Date: Thu, 24 Dec 2026 17:12:41 +0100
Message-ID: <3b8f42277c274188f086f4ac89f3fe58f9406ecd.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798128826-A6EDEAE4-55E7B4BE/0/0
X-purgate-type: clean
X-purgate-size: 12680
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VMID is currently claimed on guest entry, by p2m_handle_vmenter(),
but the context switch writes HGATP before that, with the VMID the vCPU
last held. That VMID may be stale: after a generation wrap, it may
already have been re-issued to a vCPU of another domain. From the HGATP
write on, the hart may speculatively walk the incoming domain's p2m,
even while still in HS-mode, and cache its G-stage translations under
that stale VMID. The other vCPU would then hit them with no flush in
between, and so get access to this domain's memory.

Therefore, claim the VMID in p2m_vmid_switch_to(), called by
p2m_ctxt_switch_to() right before the HGATP write. The claim logic is
reworked as follows:

 - VMIDs are a per-hart resource, so the (generation, vmid) pair of a
   vCPU which last ran on another hart is invalidated, and a new VMID is
   claimed for it, moving the hart to a new generation with a local
   flush when no VMID is left.
 - Nothing is switched in for the idle vCPU, so HGATP keeps pointing at
   the p2m of the last non-idle domain which ran on the hart. Track that
   domain per hart (hgatp_domain) and keep the hart in its dirty_cpumask
   until a vCPU of another domain is switched in: p2m_tlb_flush() then
   goes on reaching the hart, and a domain which idles between two runs
   on the same hart keeps its VMIDs.
 - When the domain changes, the hart leaves the old domain's
   dirty_cpumask while its TLB may still hold that domain's G-stage
   translations, so it is moved to a new VMID generation, which makes
   none of them reachable again. It joins the new domain's dirty_cpumask
   before HGATP is written; a full barrier there, paired with one in
   p2m_tlb_flush(), guarantees that a concurrent P2M change either
   reaches the hart with an HFENCE.GVMA or is visible to it before it
   walks the p2m.

That leaves p2m_handle_vmenter() with nothing to do, so drop it together
with its call from check_for_pcpu_work(): a VMID is only ever invalidated
while its vCPU isn't running, and p2m_tlb_flush() drops stale entries
with a remote HFENCE.GVMA rather than by retiring VMIDs. Unlike
p2m_handle_vmenter(), HGATP is written unconditionally, as it holds the
G-stage root too, which on a context switch belongs to another domain.

Nothing calls p2m_ctxt_switch_to() yet, as context_switch() is still a
stub, and so no guest vCPU runs which p2m_handle_vmenter() could be
called for.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v5:
 - New patch, split out of "xen/riscv: implement vCPU context
   switching".
 - Set last_cpu in p2m_vmid_switch_to() instead of schedule_tail().
 - Describe in the commit message how the VMID is claimed now, and what
   a stale VMID in HGATP leads to.
 - s/hgatp_owner/hgatp_domain/, as it is the last non-idle domain which
   ran on the hart rather than one owning the hart.
---
---
 xen/arch/riscv/domain.c             |   2 +
 xen/arch/riscv/include/asm/domain.h |   5 +
 xen/arch/riscv/include/asm/p2m.h    |   1 -
 xen/arch/riscv/p2m.c                | 161 +++++++++++++++++++---------
 xen/arch/riscv/traps.c              |   2 -
 5 files changed, 119 insertions(+), 52 deletions(-)

diff --git a/xen/arch/riscv/domain.c b/xen/arch/riscv/domain.c
index 683c37c0ee5a..8006e41e2f70 100644
--- a/xen/arch/riscv/domain.c
+++ b/xen/arch/riscv/domain.c
@@ -152,6 +152,8 @@ int arch_vcpu_create(struct vcpu *v)
     if ( is_idle_vcpu(v) )
         return 0;
 
+    v->arch.last_cpu = CPU_NONE;
+
     vcpu_csr_init(v);
 
     if ( (rc = vcpu_vtimer_init(v)) )
diff --git a/xen/arch/riscv/include/asm/domain.h b/xen/arch/riscv/include/asm/domain.h
index 8c48833353f5..c698559c3600 100644
--- a/xen/arch/riscv/include/asm/domain.h
+++ b/xen/arch/riscv/include/asm/domain.h
@@ -28,6 +28,11 @@ struct arch_vcpu_io {
 struct arch_vcpu {
     struct vcpu_vmid vmid;
 
+    /*
+     * The last CPU this vCPU ran on. Initialised to CPU_NONE.
+     */
+    unsigned int last_cpu;
+
     /*
      * Callee saved registers for Xen's state used to switch from
      * prev's stack to the next's stack during context switch.
diff --git a/xen/arch/riscv/include/asm/p2m.h b/xen/arch/riscv/include/asm/p2m.h
index c0538281517f..1104854c4021 100644
--- a/xen/arch/riscv/include/asm/p2m.h
+++ b/xen/arch/riscv/include/asm/p2m.h
@@ -262,7 +262,6 @@ struct page_info *p2m_get_page_from_gfn(struct p2m_domain *p2m, gfn_t gfn,
 
 void p2m_ctxt_switch_from(struct vcpu *p);
 void p2m_ctxt_switch_to(struct vcpu *n);
-void p2m_handle_vmenter(void);
 
 #endif /* RISCV_P2M_H */
 
diff --git a/xen/arch/riscv/p2m.c b/xen/arch/riscv/p2m.c
index a2d81a9c8a95..1592017f013b 100644
--- a/xen/arch/riscv/p2m.c
+++ b/xen/arch/riscv/p2m.c
@@ -243,6 +243,15 @@ static void p2m_tlb_flush(struct p2m_domain *p2m)
 
     p2m->need_flush = false;
 
+    /*
+     * Order the p2m updates above against the read of dirty_cpumask below,
+     * pairing with the barrier in p2m_vmid_switch_to(). Either that hart is
+     * seen here and gets an HFENCE.GVMA, or it adds itself to the mask
+     * afterwards, in which case it starts walking this p2m only once the
+     * updates are visible to it.
+     */
+    smp_mb();
+
     sbi_remote_hfence_gvma(d->dirty_cpumask, 0, 0);
 }
 
@@ -1497,16 +1506,114 @@ void p2m_ctxt_switch_from(struct vcpu *p)
      * VMID, world-switch code should zero vsatp, then swap hgatp, then
      * finally write the new vsatp value what will be done in
      * p2m_ctxt_switch_to().
-     * Note, that also HGATP update could happen in p2m_handle_vmenter().
      */
     p->arch.vsatp = csr_swap(CSR_VSATP, 0);
 
     /*
-     * Nothing to do with HGATP as it will be update in p2m_ctxt_switch_to()
-     * or/and in p2m_handle_vmenter().
+     * Nothing to do with HGATP as it will be updated in
+     * p2m_ctxt_switch_to().
      */
 }
 
+/*
+ * Domain whose p2m this hart's HGATP points at. ctxt_switch_to() bails out
+ * early for the idle vCPU, so HGATP survives a pass through idle and keeps
+ * pointing at the last non-idle domain which ran here. That domain, rather
+ * than the one the scheduler switched away from, is the one this hart's
+ * G-stage translations belong to. The hart also keeps its place in that
+ * domain's dirty_cpumask: p2m_tlb_flush() goes on reaching it, and a domain
+ * which idles between two runs on the same hart keeps its VMIDs.
+ *
+ * TODO: nothing resets hgatp_domain when its domain is destroyed, so a hart
+ *       which stays idle from the domain's last run until it is freed is
+ *       left with a dangling pointer. Once domain_relinquish_resources()
+ *       tears down the p2m, it has to reset hgatp_domain of every hart still
+ *       pointing at the domain (cmpxchg() against d), i.e. before the RCU
+ *       grace period of domain_destroy() and so before the domain is freed.
+ */
+static DEFINE_PER_CPU(struct domain *, hgatp_domain);
+
+/*
+ * Update this hart's place in the dirty_cpumask of the domains involved,
+ * claim a VMID for n and record this hart as the last one n ran on. Must be
+ * called before HGATP is pointed at n's p2m, as it is written with the VMID
+ * claimed here.
+ */
+static void p2m_vmid_switch_to(struct vcpu *n)
+{
+    unsigned int cpu = smp_processor_id();
+    struct domain *hgatp_d = this_cpu(hgatp_domain);
+    bool need_flush;
+
+    ASSERT(!is_idle_vcpu(n));
+
+    if ( hgatp_d != n->domain )
+    {
+        /*
+         * Once this hart drops out of that domain's dirty_cpumask it stops
+         * being a target of p2m_tlb_flush(), while its TLB may still hold
+         * G-stage translations of that domain: none of the vCPUs of that
+         * domain which ran here has had its VMID invalidated. Move the hart
+         * to a new VMID generation so that none of them can be reached
+         * again.
+         *
+         * This has to precede the VMID claim below, so that n gets a VMID of
+         * the new generation.
+         */
+        if ( hgatp_d )
+        {
+            vmid_flush_hart();
+
+            cpumask_clear_cpu(cpu, hgatp_d->dirty_cpumask);
+        }
+
+        /*
+         * Mark this hart in the incoming domain's dirty_cpumask before HGATP
+         * is pointed at its p2m: from that write on the hart may cache the
+         * p2m's translations, so p2m_tlb_flush() must already reach it.
+         */
+        cpumask_set_cpu(cpu, n->domain->dirty_cpumask);
+
+        /*
+         * Pairs with the barrier in p2m_tlb_flush(). cpumask_set_cpu() is an
+         * unordered AMO on RISC-V, so without this a concurrent flusher could
+         * read the mask without this hart in it while this hart is already
+         * walking the p2m it is about to be pointed at.
+         */
+        smp_mb();
+
+        this_cpu(hgatp_domain) = n->domain;
+    }
+
+    /*
+     * VMIDs and generations are per hart, so a pair issued on another hart
+     * may match this hart's generation by coincidence. Reset the generation
+     * to 0, which no hart ever uses, so that a fresh VMID is claimed from
+     * this hart's pool.
+     */
+    if ( n->arch.last_cpu != cpu )
+    {
+        vmid_flush_vcpu(n);
+        n->arch.last_cpu = cpu;
+    }
+
+    /*
+     * Claim the VMID before the caller writes HGATP rather than on guest
+     * entry: from that write on, speculation may fill the TLB with this
+     * domain's G-stage entries tagged with that VMID. A stale VMID may
+     * already have been re-issued to a vCPU of another domain, which would
+     * then hit these entries.
+     */
+    need_flush = vmid_handle_vmenter(&n->arch.vmid);
+
+    /*
+     * A VMID isn't re-used until the generation it was issued in wraps, so a
+     * G-stage flush is needed only when vmid_handle_vmenter() says so.
+     */
+    if ( unlikely(need_flush) )
+        local_hfence_gvma_all();
+}
+
 /*
  * As speculation may occur at any time, an incorrect set of page tables could
  * be used. Therefore, this function must be called only after all other guest
@@ -1521,11 +1628,9 @@ void p2m_ctxt_switch_to(struct vcpu *n)
     if ( is_idle_vcpu(n) )
         return;
 
+    p2m_vmid_switch_to(n);
+
     csr_write(CSR_HGATP, construct_hgatp(p2m, n->arch.vmid.vmid));
-    /*
-     * As VMID is unique per vCPU and just re-used here thereby there is no
-     * need for G-stage TLB flush here.
-     */
 
     csr_write(CSR_VSATP, n->arch.vsatp);
 
@@ -1541,48 +1646,6 @@ void p2m_ctxt_switch_to(struct vcpu *n)
     flush_tlb_guest_local();
 }
 
-void p2m_handle_vmenter(void)
-{
-    struct vcpu *curr = current;
-    struct p2m_domain *p2m = p2m_get_hostp2m(curr->domain);
-    struct vcpu_vmid *p_vmid = &curr->arch.vmid;
-    unsigned short old_vmid, new_vmid;
-    bool need_flush;
-
-    BUG_ON(is_idle_vcpu(curr));
-
-    old_vmid = p_vmid->vmid;
-    need_flush = vmid_handle_vmenter(p_vmid);
-    new_vmid = p_vmid->vmid;
-
-#ifdef P2M_DEBUG
-    printk("%pv: oldvmid(%d) new_vmid(%d), need_flush(%d)\n",
-           curr, old_vmid, new_vmid, need_flush);
-#endif
-
-    /*
-     * There is no need to set VSATP to 0 to stop speculation before updating
-     * HGATP, as VSATP is not modified here.
-     */
-    if ( old_vmid != new_vmid )
-        csr_write(CSR_HGATP, construct_hgatp(p2m, p_vmid->vmid));
-
-    /*
-     * There is also no need to flush G-stage TLB unconditionally as old VMID
-     * won't be reused until need_flush is set to true.
-     */
-    if ( unlikely(need_flush) )
-        local_hfence_gvma_all();
-
-    /*
-     * There is also no need to flush the VS-stage TLB: even if speculation
-     * occurs (VSATP + old HGATP were used), it will use the old VMID, which
-     * won't be reused until need_flush is set to true. When VMIDs aren't
-     * available there is no old VMID to rely on, but then need_flush is set
-     * on every entry, so the flush above covers that case.
-     */
-}
-
 struct page_info *get_page_from_gfn(struct domain *d, unsigned long gfn,
                                     p2m_type_t *t, p2m_query_t q)
 {
diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
index dd53454f23f4..2db3b74f95cf 100644
--- a/xen/arch/riscv/traps.c
+++ b/xen/arch/riscv/traps.c
@@ -178,8 +178,6 @@ static void check_for_pcpu_work(void)
     vcpu_sync_interrupts(curr);
 
     vcpu_flush_interrupts(curr);
-
-    p2m_handle_vmenter();
 }
 
 static void timer_interrupt(void)
-- 
2.56.1


