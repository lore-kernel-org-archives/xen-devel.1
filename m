Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FF4606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=uBMNVoXs;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=uBMNVoXs
Received: from list by lists.xenproject.org with outflank-mailman.1518167.1707027 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarr7-00080k-H6; Tue, 08 Dec 2026 09:51:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518167.1707027; Tue, 08 Dec 2026 09:51:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarr7-00080Z-Di; Tue, 08 Dec 2026 09:51:29 +0000
Received: by outflank-mailman (input) for mailman id 1518167;
 Tue, 08 Dec 2026 09:51:28 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xarr6-0007xX-6b
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:51:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xarr5-00BvYE-Ja
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:51:27 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d31a-bab6-0a2a0a5309dd-0a2a450bdca0-14
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:27 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d31f-b7e8-0a2a450b0019-c387df83b48a-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:27 +0100
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 2B83F20392;
 Tue,  8 Dec 2026 09:51:27 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7B2E7134C6;
 Tue,  8 Dec 2026 09:51:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id puDlEx7TF2uiewAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:51:26 +0000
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
	t=1796723487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vqWkyfDlE2/JughD39F33AzSUm6iDA/GyieZ3ea6ex8=;
	b=uBMNVoXswAqcqTFR2dcN5h1CgYs/Ccma3aEaxA67W0xO2fgkjUSCZKds1wh15zVJUz2P+9
	GCik20qkgoemZPf4nwevRDlsikY9Co3wKwaZ1erEMpnYi+UI0RuMIAwsRSCz1fImAI9RF/
	CgjFTTQdLBWowX0pLAy+BuKwFrN9o3g=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=uBMNVoXs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796723487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vqWkyfDlE2/JughD39F33AzSUm6iDA/GyieZ3ea6ex8=;
	b=uBMNVoXswAqcqTFR2dcN5h1CgYs/Ccma3aEaxA67W0xO2fgkjUSCZKds1wh15zVJUz2P+9
	GCik20qkgoemZPf4nwevRDlsikY9Co3wKwaZ1erEMpnYi+UI0RuMIAwsRSCz1fImAI9RF/
	CgjFTTQdLBWowX0pLAy+BuKwFrN9o3g=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Tamas K Lengyel <tamas@tklengyel.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH 4/5] xen/domain: add domain flag sched_ready
Date: Tue,  8 Dec 2026 10:50:59 +0100
Message-ID: <20261208095100.2551476-5-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208095100.2551476-1-jgross@suse.com>
References: <20261208095100.2551476-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2B83F20392
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-10.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCPT_COUNT_TWELVE(0.00)[19];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_CC(0.00)[suse.com,kernel.org,xen.org,arm.com,amd.com,epam.com,citrix.com,vates.tech,xenproject.org,wdc.com,gmail.com,tklengyel.com];
	DKIM_TRACE(0.00)[suse.com:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	R_RATELIMIT(0.00)[to_ip_from(RL6p3utaqbwjs8dr74dw4668tu)];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.51
X-purgate-ID: tlsNG-42698a/1796723487-1AAD89EA-B4DBC571/35/110847
X-purgate-type: clean
X-purgate-size: 4762
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new flag "sched_ready" in struct domain. It will be set after
all vcpus have been allocated.

Modify sched_move_domain() to reject moving a domain without the flag
being set.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 xen/arch/arm/domain_build.c   |  2 ++
 xen/arch/riscv/domain-build.c |  2 ++
 xen/arch/x86/mm/mem_sharing.c | 12 ++++++++----
 xen/common/domain.c           |  8 ++++++++
 xen/common/domctl.c           |  2 ++
 xen/common/sched/core.c       |  4 +++-
 xen/include/xen/sched.h       |  2 ++
 7 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index 57473507fa..a930594330 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -1905,6 +1905,8 @@ int __init construct_domain(struct domain *d, struct kernel_info *kinfo)
             vcpu_switch_to_aarch64_mode(d->vcpu[i]);
     }
 
+    d->sched_ready = true;
+
     domain_update_node_affinity(d);
 
     v->is_initialised = 1;
diff --git a/xen/arch/riscv/domain-build.c b/xen/arch/riscv/domain-build.c
index 4c8e505df0..8f586c60a6 100644
--- a/xen/arch/riscv/domain-build.c
+++ b/xen/arch/riscv/domain-build.c
@@ -43,6 +43,8 @@ int __init construct_domain(struct domain *d, struct kernel_info *kinfo)
         }
     }
 
+    d->sched_ready = true;
+
     domain_update_node_affinity(d);
 
     v->is_initialised = true;
diff --git a/xen/arch/x86/mm/mem_sharing.c b/xen/arch/x86/mm/mem_sharing.c
index a0ac018ac3..1d3cd1cd6b 100644
--- a/xen/arch/x86/mm/mem_sharing.c
+++ b/xen/arch/x86/mm/mem_sharing.c
@@ -1613,11 +1613,10 @@ int mem_sharing_fork_page(struct domain *d, gfn_t gfn, bool unsharing)
 static int bring_up_vcpus(struct domain *cd, struct domain *d)
 {
     unsigned int i;
-    int ret = -EINVAL;
+    int ret;
 
-    if ( d->max_vcpus != cd->max_vcpus ||
-        (ret = cpupool_move_domain(cd, d->cpupool)) )
-        return ret;
+    if ( d->max_vcpus != cd->max_vcpus )
+        return -EINVAL;
 
     for ( i = 0; i < cd->max_vcpus; i++ )
     {
@@ -1628,6 +1627,11 @@ static int bring_up_vcpus(struct domain *cd, struct domain *d)
             return -EINVAL;
     }
 
+    cd->sched_ready = true;
+
+    if ( (ret = cpupool_move_domain(cd, d->cpupool)) )
+        return ret;
+
     domain_update_node_affinity(cd);
     return 0;
 }
diff --git a/xen/common/domain.c b/xen/common/domain.c
index 8cec54c602..e7e5eacdc7 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1752,6 +1752,14 @@ int domain_unpause_by_systemcontroller(struct domain *d)
             domain_pending_scrub_free(d);
             return -EBUSY;
         }
+        if ( !d->sched_ready )
+        {
+            printk(XENLOG_ERR
+                   "%pd: cannot be started with not all vcpus allocated, destroying\n",
+                   d);
+            domain_crash(d);
+            return -EBUSY;
+        }
         d->creation_finished = true;
         arch_domain_creation_finished(d);
     }
diff --git a/xen/common/domctl.c b/xen/common/domctl.c
index 520981f74c..f4eea80cd1 100644
--- a/xen/common/domctl.c
+++ b/xen/common/domctl.c
@@ -721,6 +721,8 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
             }
         }
 
+        d->sched_ready = true;
+
         domain_update_node_affinity(d);
 
         break;
diff --git a/xen/common/sched/core.c b/xen/common/sched/core.c
index 9da93492a2..8ad21dd2fa 100644
--- a/xen/common/sched/core.c
+++ b/xen/common/sched/core.c
@@ -726,7 +726,7 @@ int sched_move_domain(struct domain *d, struct cpupool *c)
     unsigned int gran = cpupool_get_granularity(c);
     unsigned int n_units = d->vcpu[0] ? DIV_ROUND_UP(d->max_vcpus, gran) : 0;
 
-    if ( d->is_dying )
+    if ( d->is_dying || !d->sched_ready )
         return -EINVAL;
 
     for_each_vcpu ( d, v )
@@ -3544,6 +3544,8 @@ void __init sched_setup_dom0_vcpus(struct domain *d)
     for ( i = 1; i < d->max_vcpus; i++ )
         vcpu_create(d, i);
 
+    d->sched_ready = true;
+
     domain_update_node_affinity(d);
 }
 #endif
diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
index 31ffd25a9c..744ff3c94b 100644
--- a/xen/include/xen/sched.h
+++ b/xen/include/xen/sched.h
@@ -542,6 +542,8 @@ struct domain
     bool             is_console;
     /* Is this guest being debugged by dom0? */
     bool             debugger_attached;
+    /* Domain ready for scheduling (all vcpus allocated). */
+    bool             sched_ready;
     /*
      * Set to true at the very end of domain creation, when the domain is
      * unpaused for the first time by the systemcontroller.
-- 
2.56.0


