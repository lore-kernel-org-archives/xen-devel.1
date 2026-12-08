Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C5D606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jf1FLXV9;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=luyqKHHe
Received: from list by lists.xenproject.org with outflank-mailman.1518180.1707037 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarrD-00007G-R5; Tue, 08 Dec 2026 09:51:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518180.1707037; Tue, 08 Dec 2026 09:51:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarrD-000078-MI; Tue, 08 Dec 2026 09:51:35 +0000
Received: by outflank-mailman (input) for mailman id 1518180;
 Tue, 08 Dec 2026 09:51:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xarrC-00005Y-Qa
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:51:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xarrC-00BvbL-7B
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:51:34 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d321-8faa-0a2a0a5109dd-0a2a450cd36a-18
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:34 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d326-f479-0a2a450c0019-c387df82adba-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:34 +0100
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id D039433BDF;
 Tue,  8 Dec 2026 09:51:32 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 874A8134C6;
 Tue,  8 Dec 2026 09:51:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id nNKCFyTTF2vRewAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:51:32 +0000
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
	t=1796723493; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kne5eU1Nn/LPZ6jUBdgj1fa4ajBiFexx1GbovxDc/5c=;
	b=jf1FLXV9J0oQ+z6fRGyKlGiZRVdWa0genXcD9JXFyyw+4vBl/q6NQBv2dWv6kybjbmwokH
	IDBCni87NN7gXpx25yNdVRTpOmvazIIPSPe64WzrUksXbnjIBPmAysVZS09UxaSqNELunj
	OqNirLeejYgeCRqyO9Cm2AI6DUOHrE4=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=luyqKHHe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796723492; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kne5eU1Nn/LPZ6jUBdgj1fa4ajBiFexx1GbovxDc/5c=;
	b=luyqKHHeg//l/RZxkB8dXs/IrUTvSatJ3wSJ0GDKg0XzC7Lvi/UhJMybFSMAunGqckDgvE
	K0BHrjCGAqSzMc433PnmrO0lVqB/aZ0op69jF13yxbWrn1bYTaeq4bLhzlzREUMEFUEwed
	h4TJWueU6KZJKkua1pCFPXkDlxBf8UE=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH 5/5] xen/sched: revert commit 4835c078e5cf
Date: Tue,  8 Dec 2026 10:51:00 +0100
Message-ID: <20261208095100.2551476-6-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208095100.2551476-1-jgross@suse.com>
References: <20261208095100.2551476-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D039433BDF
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
	TO_DN_SOME(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_THREE(0.00)[4];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Score: -12.01
X-purgate-ID: tlsNG-d25034/1796723494-50B3DA5B-42C62841/35/110847
X-purgate-type: clean
X-purgate-size: 1726
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With sched_move_domain() now really moving the domain if all vcpus are
present, commit 4835c078e5cf ("xen/sched: core: skip missing vcpu slots
in sched_move_domain()") can be reverted.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 xen/common/sched/core.c | 32 --------------------------------
 1 file changed, 32 deletions(-)

diff --git a/xen/common/sched/core.c b/xen/common/sched/core.c
index 8ad21dd2fa..7b302b5176 100644
--- a/xen/common/sched/core.c
+++ b/xen/common/sched/core.c
@@ -747,38 +747,6 @@ int sched_move_domain(struct domain *d, struct cpupool *c)
 
     for ( unit_idx = 0; unit_idx < n_units; unit_idx++ )
     {
-        /*
-         * A vcpu slot can be missing if creation failed partway
-         * through. A dying domain is being torn down regardless, so
-         * skip the unit -- but a domain that isn't dying still needs
-         * every vcpu it has schedulable, so fail instead of silently
-         * dropping some of them.
-         */
-        bool vcpu_failed = false;
-
-        for ( unsigned int i = 0;
-              i < gran && unit_idx * gran + i < d->max_vcpus; i++ )
-        {
-            if ( !d->vcpu[unit_idx * gran + i] )
-            {
-                vcpu_failed = true;
-                break;
-            }
-        }
-
-        if ( vcpu_failed )
-        {
-            if ( !d->is_dying )
-            {
-                sched_move_domain_cleanup(c->sched, new_units, domdata);
-                rcu_read_unlock(&sched_res_rculock);
-
-                return -EINVAL;
-            }
-
-            continue;
-        }
-
         unit = sched_alloc_unit_mem();
         if ( unit )
         {
-- 
2.56.0


