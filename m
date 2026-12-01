Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7C2606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fKmD51da;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=OmIR8v2V
Received: from list by lists.xenproject.org with outflank-mailman.1508294.1701210 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJQz-0006Ld-Lc; Tue, 01 Dec 2026 08:41:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508294.1701210; Tue, 01 Dec 2026 08:41:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJQz-0006LW-I8; Tue, 01 Dec 2026 08:41:57 +0000
Received: by outflank-mailman (input) for mailman id 1508294;
 Tue, 01 Dec 2026 08:41:56 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xYJQy-0006L6-67
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 08:41:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYJQx-004K8E-Au
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:41:55 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b0e8848-2eae-0a2a0a5409dd-0a2a4503e65c-34
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 09:41:55 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b0e8853-fae8-0a2a45030019-c387df83974e-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 09:41:55 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 800BF1F38E;
 Tue,  1 Dec 2026 08:41:54 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 06F94134E9;
 Tue,  1 Dec 2026 08:41:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id iXNuMlGIDmuYXwAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 01 Dec 2026 08:41:54 +0000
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
	t=1796114515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pKTcRtoQDYY/8UEV3mhbx8brk23gxyBlV2b838mbayM=;
	b=fKmD51daMsgCRwbf9Olht+nddX/i0PBAfpJQKdnZ1zyiOS6nTrNgrd7bKoMYCSOqafHjK7
	pwmUkCraJkMsVkAMZl+qUe81oCOm1CKiqhtAltHMwLfkBOnwV4HPSQLcbPzOoi7vsi+GWZ
	LdRBMmiDzxxp4eYG13CAdbBlUSKqjIc=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796114514; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pKTcRtoQDYY/8UEV3mhbx8brk23gxyBlV2b838mbayM=;
	b=OmIR8v2V7h/WXhCabfZv0Fy669L35CbHJoDvK7ACuFwjdXCnYWIKmhgn6KPXbcLO+d5p62
	ep2fRVU2+oLD6Mcp1ABD68bNdNNekV1y+6dNl8L640ZtBnEL7CtTlu8eyxWh7qgjWFwWgK
	u5aTBM7j/VpLktqadSmNz/dobXk7H/U=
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
Subject: [PATCH 1/2] xen/domain: optimize domain_pause()
Date: Tue,  1 Dec 2026 09:41:45 +0100
Message-ID: <20261201084146.3180387-2-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201084146.3180387-1-jgross@suse.com>
References: <20261201084146.3180387-1-jgross@suse.com>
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
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[11];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -15.80
X-Spam-Level: 
X-purgate-ID: tlsNG-33051d/1796114515-6E2D04E9-6A322537/35/110847
X-purgate-type: clean
X-purgate-size: 2191
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Today domain_pause() will call vcpu_sleep_sync() for all vcpus,
meaning that the vcpus are put to sleep one after another.

Optimize that by first calling vcpu_sleep_nosync() for all vcpus and
then wait for all to have entered the sleep state.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 xen/common/domain.c     |  8 ++++----
 xen/common/sched/core.c | 10 +++++++---
 xen/include/xen/sched.h |  1 +
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/xen/common/domain.c b/xen/common/domain.c
index 060f0e7a9d..0bef436ef3 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1627,12 +1627,12 @@ static void _domain_pause(struct domain *d, bool sync)
 
     atomic_inc(&d->pause_count);
 
+    for_each_vcpu ( d, v )
+        vcpu_sleep_nosync(v);
+
     if ( sync )
         for_each_vcpu ( d, v )
-            vcpu_sleep_sync(v);
-    else
-        for_each_vcpu ( d, v )
-            vcpu_sleep_nosync(v);
+            vcpu_wait_sleep(v);
 
     arch_domain_pause(d);
 }
diff --git a/xen/common/sched/core.c b/xen/common/sched/core.c
index 10b6eecccd..64a27f27d9 100644
--- a/xen/common/sched/core.c
+++ b/xen/common/sched/core.c
@@ -1000,10 +1000,8 @@ void vcpu_sleep_nosync(struct vcpu *v)
     rcu_read_unlock(&sched_res_rculock);
 }
 
-void vcpu_sleep_sync(struct vcpu *v)
+void vcpu_wait_sleep(struct vcpu *v)
 {
-    vcpu_sleep_nosync(v);
-
     while ( !vcpu_runnable(v) && v->is_running )
         cpu_relax();
 
@@ -1013,6 +1011,12 @@ void vcpu_sleep_sync(struct vcpu *v)
     sync_vcpu_execstate(v);
 }
 
+void vcpu_sleep_sync(struct vcpu *v)
+{
+    vcpu_sleep_nosync(v);
+    vcpu_wait_sleep(v);
+}
+
 void vcpu_wake(struct vcpu *v)
 {
     unsigned long flags;
diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
index 644cbf70d0..29ecc97c11 100644
--- a/xen/include/xen/sched.h
+++ b/xen/include/xen/sched.h
@@ -907,6 +907,7 @@ void vcpu_wake(struct vcpu *v);
 long vcpu_yield(void);
 void vcpu_sleep_nosync(struct vcpu *v);
 void vcpu_sleep_sync(struct vcpu *v);
+void vcpu_wait_sleep(struct vcpu *v);
 void vcpu_kick(struct vcpu *v);
 
 /*
-- 
2.56.0


