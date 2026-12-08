Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11388606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=pNtZlpU6;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=pNtZlpU6
Received: from list by lists.xenproject.org with outflank-mailman.1518165.1707018 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarr2-0007fY-8S; Tue, 08 Dec 2026 09:51:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518165.1707018; Tue, 08 Dec 2026 09:51:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarr2-0007fH-5e; Tue, 08 Dec 2026 09:51:24 +0000
Received: by outflank-mailman (input) for mailman id 1518165;
 Tue, 08 Dec 2026 09:51:22 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xarr0-0007co-6m
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:51:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xarqz-00D4bv-JX
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:51:21 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d309-2eae-0a2a0a5409dd-0a2a450bcbf2-42
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:21 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d319-b7e8-0a2a450b0019-c387df82cc08-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:21 +0100
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 22C1A33C98;
 Tue,  8 Dec 2026 09:51:21 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A376C134C6;
 Tue,  8 Dec 2026 09:51:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id qmOxHhjTF2uLewAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:51:20 +0000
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
	t=1796723481; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YT7ozIvyen4jz+iLKCQqd6hEgX7/2QvCbQgYLunC7/w=;
	b=pNtZlpU6RCrZebjxFX2YSPk++8NzUAC6zFHd/qt7eU7XmDSOoiKZ5M+J5IL3z8ViUQGZOC
	g0CcxhMcMIsmzGYAZidc7SWXxyqmT1CGuNRPJRpSHyM/MnS3Gx5E3XptWU/BjRX+WYHAxC
	ovsi1vA/z4hUABrO+lOA1SUgw96oB9A=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=pNtZlpU6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796723481; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YT7ozIvyen4jz+iLKCQqd6hEgX7/2QvCbQgYLunC7/w=;
	b=pNtZlpU6RCrZebjxFX2YSPk++8NzUAC6zFHd/qt7eU7XmDSOoiKZ5M+J5IL3z8ViUQGZOC
	g0CcxhMcMIsmzGYAZidc7SWXxyqmT1CGuNRPJRpSHyM/MnS3Gx5E3XptWU/BjRX+WYHAxC
	ovsi1vA/z4hUABrO+lOA1SUgw96oB9A=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH 3/5] xen/sched: ignore dying domains in cpupools
Date: Tue,  8 Dec 2026 10:50:58 +0100
Message-ID: <20261208095100.2551476-4-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208095100.2551476-1-jgross@suse.com>
References: <20261208095100.2551476-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 22C1A33C98
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Score: -12.01
X-purgate-ID: tlsNG-42698a/1796723481-A8AC89EA-0144FF41/35/110847
X-purgate-type: clean
X-purgate-size: 3510
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In order to avoid having to move a dying domain to Pool-0, just
decrement the cpupool's domain count when a domain is dying. This
allows to remove the last cpu from a cpupool with only dying domains
in it and to destroy the cpupool. As the domains still hold references
of the cpupool, the cpupool data will be released only after the last
dying domain has gone.

At the same time disallow to move a dying domain to another cpupool.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 xen/common/domain.c        |  5 +++--
 xen/common/sched/core.c    |  3 +++
 xen/common/sched/cpupool.c | 21 ++++++++++++++++++++-
 xen/include/xen/sched.h    |  1 +
 4 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/xen/common/domain.c b/xen/common/domain.c
index 288235efd4..8cec54c602 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1086,6 +1086,8 @@ struct domain *domain_create(domid_t domid,
     err = err ?: -EILSEQ; /* Release build safety. */
 
     d->is_dying = DOMDYING_dead;
+    cpupool_domain_dying(d);
+
     if ( hardware_domain == d )
     {
         if ( old_hwdom )
@@ -1335,8 +1337,7 @@ int domain_kill(struct domain *d)
         rc = domain_relinquish_resources(d);
         if ( rc != 0 )
             break;
-        if ( cpupool_move_domain(d, cpupool0) )
-            return -ERESTART;
+        cpupool_domain_dying(d);
         for_each_vcpu ( d, v )
         {
             unmap_guest_area(v, &v->vcpu_info_area);
diff --git a/xen/common/sched/core.c b/xen/common/sched/core.c
index 64a27f27d9..9da93492a2 100644
--- a/xen/common/sched/core.c
+++ b/xen/common/sched/core.c
@@ -726,6 +726,9 @@ int sched_move_domain(struct domain *d, struct cpupool *c)
     unsigned int gran = cpupool_get_granularity(c);
     unsigned int n_units = d->vcpu[0] ? DIV_ROUND_UP(d->max_vcpus, gran) : 0;
 
+    if ( d->is_dying )
+        return -EINVAL;
+
     for_each_vcpu ( d, v )
     {
         if ( v->affinity_broken )
diff --git a/xen/common/sched/cpupool.c b/xen/common/sched/cpupool.c
index e4e07c5336..d4d083d1c0 100644
--- a/xen/common/sched/cpupool.c
+++ b/xen/common/sched/cpupool.c
@@ -681,6 +681,24 @@ int cpupool_add_domain(struct domain *d, unsigned int poolid)
     return rc;
 }
 
+/*
+ * decrement domain counter for dying domain
+ */
+void cpupool_domain_dying(const struct domain *d)
+{
+    struct cpupool *c = d->cpupool;
+
+    if ( c == NULL )
+        return;
+
+    spin_lock(&cpupool_lock);
+
+    ASSERT(d->is_dying);
+    c->n_dom--;
+
+    spin_unlock(&cpupool_lock);
+}
+
 /*
  * remove a domain from a cpupool
  */
@@ -694,7 +712,8 @@ void cpupool_rm_domain(struct domain *d)
         return;
     spin_lock(&cpupool_lock);
     cpupool_id = c->cpupool_id;
-    c->n_dom--;
+    if ( !d->is_dying )
+        c->n_dom--;
     n_dom = c->n_dom;
     cpupool_put(c);
     d->cpupool = NULL;
diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
index 813c981bba..31ffd25a9c 100644
--- a/xen/include/xen/sched.h
+++ b/xen/include/xen/sched.h
@@ -1307,6 +1307,7 @@ static always_inline bool is_cpufreq_controller(const struct domain *d)
             cpufreq_controller == FREQCTL_dom0_kernel);
 }
 
+void cpupool_domain_dying(const struct domain *d);
 int cpupool_move_domain(struct domain *d, struct cpupool *c);
 int cpupool_do_sysctl(struct xen_sysctl_cpupool_op *op);
 unsigned int cpupool_get_id(const struct domain *d);
-- 
2.56.0


