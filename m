Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC00606A330
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rospieFF;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rospieFF
Received: from list by lists.xenproject.org with outflank-mailman.1518162.1707008 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarqv-0007Ma-TH; Tue, 08 Dec 2026 09:51:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518162.1707008; Tue, 08 Dec 2026 09:51:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarqv-0007MT-QW; Tue, 08 Dec 2026 09:51:17 +0000
Received: by outflank-mailman (input) for mailman id 1518162;
 Tue, 08 Dec 2026 09:51:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xarqu-0007Lr-L0
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:51:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xarqt-00544v-Qm
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:51:15 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d312-8faa-0a2a0a5109dd-0a2a4507eb18-8
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:15 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d313-b4ea-0a2a45070019-c387df839d32-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:15 +0100
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 4DA1220365;
 Tue,  8 Dec 2026 09:51:15 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 011B8134C6;
 Tue,  8 Dec 2026 09:51:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id tPt2MhLTF2uFewAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:51:14 +0000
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
	t=1796723475; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kuwy4nOo7x/9GV4w05wyoHdnO5xmpQSvpDZBhvi/WWI=;
	b=rospieFFSf7XpPYzQbHWi1DAmjuu3enFnUzr13Bbhpn5Hli3m0rm54XDj5/IYLo5+II5Rp
	tbLo4NE5ui2VaV/wASNBKKe0r8nLPN4RMQfMerHEXYbhJgvxWQQZrll5LW2mYPtfNFckiL
	rZghiyucWDQb9WGj4pGX2boYLsx+wjo=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=rospieFF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796723475; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kuwy4nOo7x/9GV4w05wyoHdnO5xmpQSvpDZBhvi/WWI=;
	b=rospieFFSf7XpPYzQbHWi1DAmjuu3enFnUzr13Bbhpn5Hli3m0rm54XDj5/IYLo5+II5Rp
	tbLo4NE5ui2VaV/wASNBKKe0r8nLPN4RMQfMerHEXYbhJgvxWQQZrll5LW2mYPtfNFckiL
	rZghiyucWDQb9WGj4pGX2boYLsx+wjo=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH 2/5] xen/sched: let domain take a reference of its cpupool
Date: Tue,  8 Dec 2026 10:50:57 +0100
Message-ID: <20261208095100.2551476-3-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208095100.2551476-1-jgross@suse.com>
References: <20261208095100.2551476-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.com:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 4DA1220365
X-purgate-ID: tlsNG-ef75cf/1796723475-A4AC8AE4-80C1FBA1/35/110847
X-purgate-type: clean
X-purgate-size: 2907
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In order to prepare allowing dying domains to stay in their cpupool,
let a domain take a reference of its cpupool.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 xen/common/sched/cpupool.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/xen/common/sched/cpupool.c b/xen/common/sched/cpupool.c
index 640578201f..e4e07c5336 100644
--- a/xen/common/sched/cpupool.c
+++ b/xen/common/sched/cpupool.c
@@ -224,13 +224,18 @@ static struct cpupool *cpupool_find_by_id(unsigned int poolid)
     return __cpupool_find_by_id(poolid, true);
 }
 
+static void cpupool_get(struct cpupool *pool)
+{
+    atomic_inc(&pool->refcnt);
+}
+
 static struct cpupool *__cpupool_get_by_id(unsigned int poolid, bool exact)
 {
     struct cpupool *c;
     spin_lock(&cpupool_lock);
     c = __cpupool_find_by_id(poolid, exact);
     if ( c != NULL )
-        atomic_inc(&c->refcnt);
+        cpupool_get(c);
     spin_unlock(&cpupool_lock);
     return c;
 }
@@ -390,19 +395,23 @@ static int cpupool_destroy(struct cpupool *c)
 static int cpupool_move_domain_locked(struct domain *d, struct cpupool *c)
 {
     int ret;
+    struct cpupool *old_c = d->cpupool;
 
-    if ( unlikely(d->cpupool == c) )
+    if ( unlikely(old_c == c) )
         return 0;
 
-    d->cpupool->n_dom--;
     ret = sched_move_domain(d, c);
-    if ( ret )
-        d->cpupool->n_dom++;
-    else
+    if ( !ret )
+    {
+        old_c->n_dom--;
+        cpupool_put(old_c);
+        cpupool_get(c);
         c->n_dom++;
+    }
 
     return ret;
 }
+
 int cpupool_move_domain(struct domain *d, struct cpupool *c)
 {
     int ret;
@@ -559,7 +568,7 @@ static int cpupool_unassign_cpu_start(struct cpupool *c, unsigned int cpu)
             goto out_rcu;
     }
     cpupool_moving_cpu = cpu;
-    atomic_inc(&c->refcnt);
+    cpupool_get(c);
     cpupool_cpu_moving = c;
     cpumask_andnot(c->cpu_valid, c->cpu_valid, cpus);
     cpumask_and(c->res_valid, c->cpu_valid, &sched_res_mask);
@@ -660,6 +669,7 @@ int cpupool_add_domain(struct domain *d, unsigned int poolid)
         rc = -ENODEV;
     else
     {
+        cpupool_get(c);
         c->n_dom++;
         n_dom = c->n_dom;
         d->cpupool = c;
@@ -678,13 +688,15 @@ void cpupool_rm_domain(struct domain *d)
 {
     unsigned int cpupool_id;
     int n_dom;
+    struct cpupool *c = d->cpupool;
 
-    if ( d->cpupool == NULL )
+    if ( c == NULL )
         return;
     spin_lock(&cpupool_lock);
-    cpupool_id = d->cpupool->cpupool_id;
-    d->cpupool->n_dom--;
-    n_dom = d->cpupool->n_dom;
+    cpupool_id = c->cpupool_id;
+    c->n_dom--;
+    n_dom = c->n_dom;
+    cpupool_put(c);
     d->cpupool = NULL;
     spin_unlock(&cpupool_lock);
     debugtrace_printk("cpupool_rm_domain(dom=%d,pool=%u) n_dom %d\n",
-- 
2.56.0


