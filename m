Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50594606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DeANy0KJ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DeANy0KJ
Received: from list by lists.xenproject.org with outflank-mailman.1513752.1705225 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZNWA-0001OX-5P; Fri, 04 Dec 2026 07:15:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513752.1705225; Fri, 04 Dec 2026 07:15:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZNWA-0001OP-1A; Fri, 04 Dec 2026 07:15:42 +0000
Received: by outflank-mailman (input) for mailman id 1513752;
 Fri, 04 Dec 2026 07:15:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xZNW8-0001NM-OT
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 07:15:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZNW7-0046H1-UJ
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 08:15:39 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b126895-bab6-0a2a0a5309dd-0a2a4502af00-12
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:15:39 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b12689b-4900-0a2a45020019-c387df83ce70-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:15:39 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 8885A1F7D4;
 Fri,  4 Dec 2026 07:15:39 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 06D3E1352B;
 Fri,  4 Dec 2026 07:15:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id yRrmM5poEmvVCwAAD6G6ig
 (envelope-from <jgross@suse.com>); Fri, 04 Dec 2026 07:15:39 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=susede1 header.d=suse.com header.i="@suse.com" header.h="From:Date:Message-ID:To:Cc:MIME-Version:Content-Transfer-Encoding:In-Reply-To:References"; dkim=pass header.s=susede1 header.d=suse.com header.i="@suse.com" header.h="From:Date:Message-ID:To:Cc:MIME-Version:Content-Transfer-Encoding:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796368539; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8e+AGWxtigZo1xAOCW92q8ZiDGbW6hyG834TDeIWWI0=;
	b=DeANy0KJuGc3nxG0fzpU0fREy6arppAzeeLgc1tu3FwVCM3zspahB2yUwh3u4wCKyu9dvm
	qedSKe+YMbYJyDmuG3UAN+EGbb9xBTBU+GDlnFhCzrZgTlN3w4ajIqGSNFqnl7PMTDZNwH
	yfYVRRwvFhuwd3aKpao5APvhWMpMrVA=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796368539; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8e+AGWxtigZo1xAOCW92q8ZiDGbW6hyG834TDeIWWI0=;
	b=DeANy0KJuGc3nxG0fzpU0fREy6arppAzeeLgc1tu3FwVCM3zspahB2yUwh3u4wCKyu9dvm
	qedSKe+YMbYJyDmuG3UAN+EGbb9xBTBU+GDlnFhCzrZgTlN3w4ajIqGSNFqnl7PMTDZNwH
	yfYVRRwvFhuwd3aKpao5APvhWMpMrVA=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Tamas K Lengyel <tamas@tklengyel.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v3 2/2] xen/domain: make domain pause_count a plain unsigned int
Date: Fri,  4 Dec 2026 08:15:23 +0100
Message-ID: <20261204071523.369318-3-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204071523.369318-1-jgross@suse.com>
References: <20261204071523.369318-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-15.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.996];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[13];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -15.80
X-Spam-Level: 
X-purgate-ID: tlsNG-720697/1796368539-F238B6C6-61F51A4E/35/110847
X-purgate-type: clean
X-purgate-size: 7523
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the domain's pause count is modified only under lock, there
is no need to use atomic updates on it.

Make it a plain unsigned int.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 xen/arch/arm/mem_access.c     |  2 +-
 xen/arch/x86/hvm/vmx/vmcs.c   |  8 ++++----
 xen/arch/x86/mm/mem_access.c  |  2 +-
 xen/arch/x86/mm/mem_sharing.c |  3 +--
 xen/arch/x86/mm/p2m-ept.c     |  6 +++---
 xen/common/domain.c           | 12 +++++-------
 xen/common/keyhandler.c       |  5 ++---
 xen/include/xen/sched.h       |  5 +++--
 8 files changed, 20 insertions(+), 23 deletions(-)

diff --git a/xen/arch/arm/mem_access.c b/xen/arch/arm/mem_access.c
index 2af92bb402..51dc383eec 100644
--- a/xen/arch/arm/mem_access.c
+++ b/xen/arch/arm/mem_access.c
@@ -452,7 +452,7 @@ int p2m_get_mem_access(struct domain *d, gfn_t gfn,
 
 void arch_p2m_set_access_required(struct domain *d, bool access_required)
 {
-    ASSERT(atomic_read(&d->pause_count));
+    ASSERT(d->pause_count);
     p2m_get_hostp2m(d)->access_required = access_required;
 }
 
diff --git a/xen/arch/x86/hvm/vmx/vmcs.c b/xen/arch/x86/hvm/vmx/vmcs.c
index 2508d57fc1..49ea7290b2 100644
--- a/xen/arch/x86/hvm/vmx/vmcs.c
+++ b/xen/arch/x86/hvm/vmx/vmcs.c
@@ -1710,7 +1710,7 @@ int vmx_domain_enable_pml(struct domain *d)
     struct vcpu *v;
     int rc;
 
-    ASSERT(atomic_read(&d->pause_count));
+    ASSERT(d->pause_count);
 
     if ( vmx_domain_pml_enabled(d) )
         return 0;
@@ -1740,7 +1740,7 @@ void vmx_domain_disable_pml(struct domain *d)
 {
     struct vcpu *v;
 
-    ASSERT(atomic_read(&d->pause_count));
+    ASSERT(d->pause_count);
 
     if ( !vmx_domain_pml_enabled(d) )
         return;
@@ -1759,7 +1759,7 @@ void vmx_domain_flush_pml_buffers(struct domain *d)
 {
     struct vcpu *v;
 
-    ASSERT(atomic_read(&d->pause_count));
+    ASSERT(d->pause_count);
 
     if ( !vmx_domain_pml_enabled(d) )
         return;
@@ -1784,7 +1784,7 @@ void vmx_domain_update_eptp(struct domain *d)
     struct p2m_domain *p2m = p2m_get_hostp2m(d);
     struct vcpu *v;
 
-    ASSERT(atomic_read(&d->pause_count));
+    ASSERT(d->pause_count);
 
     for_each_vcpu ( d, v )
         vmx_vcpu_update_eptp(v, p2m->ept.eptp);
diff --git a/xen/arch/x86/mm/mem_access.c b/xen/arch/x86/mm/mem_access.c
index e55e53f44c..a24688c325 100644
--- a/xen/arch/x86/mm/mem_access.c
+++ b/xen/arch/x86/mm/mem_access.c
@@ -446,7 +446,7 @@ int p2m_get_mem_access(struct domain *d, gfn_t gfn, xenmem_access_t *access,
 
 void arch_p2m_set_access_required(struct domain *d, bool access_required)
 {
-    ASSERT(atomic_read(&d->pause_count));
+    ASSERT(d->pause_count);
 
     p2m_get_hostp2m(d)->access_required = access_required;
 
diff --git a/xen/arch/x86/mm/mem_sharing.c b/xen/arch/x86/mm/mem_sharing.c
index 5c7a0ff30e..a0ac018ac3 100644
--- a/xen/arch/x86/mm/mem_sharing.c
+++ b/xen/arch/x86/mm/mem_sharing.c
@@ -2200,8 +2200,7 @@ int mem_sharing_memop(XEN_GUEST_HANDLE_PARAM(xen_mem_sharing_op_t) arg)
          * Sanity check only, the client should keep the domains paused for
          * the duration of this op.
          */
-        if ( !atomic_read(&d->pause_count) ||
-             !atomic_read(&cd->pause_count) )
+        if ( !d->pause_count || !cd->pause_count )
         {
             rcu_unlock_domain(cd);
             rc = -EINVAL;
diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 204bdb054a..01721a85c4 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -1325,7 +1325,7 @@ static void ept_set_ad_sync(struct domain *d, bool value)
 static void ept_enable_pml(struct p2m_domain *p2m)
 {
     /* Domain must have been paused */
-    ASSERT(atomic_read(&p2m->domain->pause_count));
+    ASSERT(p2m->domain->pause_count);
 
     /*
      * No need to return whether vmx_domain_enable_pml has succeeded, as
@@ -1343,7 +1343,7 @@ static void ept_enable_pml(struct p2m_domain *p2m)
 static void ept_disable_pml(struct p2m_domain *p2m)
 {
     /* Domain must have been paused */
-    ASSERT(atomic_read(&p2m->domain->pause_count));
+    ASSERT(p2m->domain->pause_count);
 
     vmx_domain_disable_pml(p2m->domain);
 
@@ -1373,7 +1373,7 @@ static void cf_check ept_disable_hardware_log_dirty(struct p2m_domain *p2m)
 static void cf_check ept_flush_pml_buffers(struct p2m_domain *p2m)
 {
     /* Domain must have been paused */
-    ASSERT(atomic_read(&p2m->domain->pause_count));
+    ASSERT(p2m->domain->pause_count);
 
     vmx_domain_flush_pml_buffers(p2m->domain);
 }
diff --git a/xen/common/domain.c b/xen/common/domain.c
index 5f183a0d83..3b981207fc 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1050,7 +1050,7 @@ struct domain *domain_create(domid_t domid,
         goto fail;
 
     d->controller_pause_count = 1;
-    atomic_inc(&d->pause_count);
+    d->pause_count = 1;
 
     if ( (err = evtchn_init(d, config->max_evtchn_port)) != 0 )
         goto fail;
@@ -1629,8 +1629,7 @@ static void _domain_pause(struct domain *d, bool sync)
 
     spin_lock(&d->pause_lock);
 
-    pause = !atomic_read(&d->pause_count);
-    atomic_inc(&d->pause_count);
+    pause = !d->pause_count++;
     if ( pause )
         arch_domain_pause(d);
 
@@ -1664,9 +1663,8 @@ void domain_unpause(struct domain *d)
 
     spin_lock(&d->pause_lock);
 
-    ASSERT(atomic_read(&d->pause_count));
-    atomic_dec(&d->pause_count);
-    unpause = !atomic_read(&d->pause_count);
+    ASSERT(d->pause_count);
+    unpause = !--d->pause_count;
     if ( unpause )
         arch_domain_unpause(d);
 
@@ -1988,7 +1986,7 @@ void unmap_guest_area(struct vcpu *v, struct guest_area *area)
     struct page_info *pg;
 
     if ( v != current )
-        ASSERT(atomic_read(&v->pause_count) | atomic_read(&d->pause_count));
+        ASSERT(atomic_read(&v->pause_count) | d->pause_count);
 
     domain_lock(d);
     map = area->map;
diff --git a/xen/common/keyhandler.c b/xen/common/keyhandler.c
index 7103bf20a7..7006d74bb7 100644
--- a/xen/common/keyhandler.c
+++ b/xen/common/keyhandler.c
@@ -283,9 +283,8 @@ static void cf_check dump_domains(unsigned char key)
         process_pending_softirqs();
 
         printk("General information for domain %u:\n", d->domain_id);
-        printk("    refcnt=%d dying=%d pause_count=%d\n",
-               atomic_read(&d->refcnt), d->is_dying,
-               atomic_read(&d->pause_count));
+        printk("    refcnt=%d dying=%d pause_count=%u\n",
+               atomic_read(&d->refcnt), d->is_dying, d->pause_count);
         printk("    nr_pages=%u xenheap_pages=%u"
 #ifdef CONFIG_MEM_SHARING
                " shared_pages=%u"
diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
index 628521b9ab..813c981bba 100644
--- a/xen/include/xen/sched.h
+++ b/xen/include/xen/sched.h
@@ -574,7 +574,8 @@ struct domain
     evtchn_port_t    suspend_evtchn;
 
     spinlock_t       pause_lock;
-    atomic_t         pause_count;
+    unsigned int     pause_count;
+
     atomic_t         refcnt;
 
     unsigned long    vm_assist;
@@ -1054,7 +1055,7 @@ static inline bool vcpu_runnable(const struct vcpu *v)
 {
     return !(v->pause_flags |
              atomic_read(&v->pause_count) |
-             atomic_read(&v->domain->pause_count));
+             v->domain->pause_count);
 }
 
 static inline bool is_vcpu_dirty_cpu(unsigned int cpu)
-- 
2.56.0


