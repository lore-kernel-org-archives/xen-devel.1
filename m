Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4D8606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=R86+IpwJ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sh+8G+78
Received: from list by lists.xenproject.org with outflank-mailman.1508296.1701219 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJR5-0006ag-Rx; Tue, 01 Dec 2026 08:42:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508296.1701219; Tue, 01 Dec 2026 08:42:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJR5-0006aY-Oc; Tue, 01 Dec 2026 08:42:03 +0000
Received: by outflank-mailman (input) for mailman id 1508296;
 Tue, 01 Dec 2026 08:42:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xYJR4-0006Zx-G3
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 08:42:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYJR3-006qqS-SH
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:42:01 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b0e8856-8faa-0a2a0a5109dd-0a2a4502e4ea-10
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 09:42:01 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b0e8859-4900-0a2a45020019-c387df82e5de-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 09:42:01 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 511602236E;
 Tue,  1 Dec 2026 08:42:00 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DBC97134E9;
 Tue,  1 Dec 2026 08:41:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id QwY6LFeIDmufXwAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 01 Dec 2026 08:41:59 +0000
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
	t=1796114521; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ov7JbhqHpht1jvuqC9+hweeWelMpyrUHonr1JAa+NNs=;
	b=R86+IpwJkAeKhWnT1PlN7mvROYMAOMj2akA5M6DWZoKHTLm3abRXJIswS9APUbRP22OYtp
	8Qdg3n5dYqp2/dJUjV7LDX98aANl7o4XS+0uVB3IkE3XVvj7rRbFdlK5+MBXOIeOtPeNUi
	YQTeyVUy51qFLMrkFyg4ezNyie05q8k=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796114520; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ov7JbhqHpht1jvuqC9+hweeWelMpyrUHonr1JAa+NNs=;
	b=sh+8G+78+oup4nD1IiCzbSLAmCflNY772Es4P2C/eloHroPSu8YjerZDvZQpAW8YRORXyg
	Xs04u67FgXNz3dXZeS9OhH/IujIE4nB3z0QmaC6w8/dSRiFiRBRlF1ktjOtRQ4M9DhI8cm
	uywzcGhZYHJ/60XQtuJUzWSwH6+YI3Y=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH 2/2] xen/domain: fix domain_pause() and domain_unpause()
Date: Tue,  1 Dec 2026 09:41:46 +0100
Message-ID: <20261201084146.3180387-3-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201084146.3180387-1-jgross@suse.com>
References: <20261201084146.3180387-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spamd-Result: default: False [-15.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -15.80
X-purgate-ID: tlsNG-720697/1796114521-F238B6C6-93FEA977/35/110847
X-purgate-type: clean
X-purgate-size: 1807
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Calls of domain_pause() can be nested. So there should be no action
other than handling the paused counter if a nested call is detected.

Especially calling arch_domain_unpause() unconditionally in
domain_unpause() is wrong, but the actions in domain_pause() can be
skipped, too, if the domain was paused already.

Fixes: f6a07643e1cc ("x86/viridian: freeze time reference counter when domain is paused")
Signed-off-by: Juergen Gross <jgross@suse.com>
---
 xen/common/domain.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/xen/common/domain.c b/xen/common/domain.c
index 0bef436ef3..2693805f98 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1624,17 +1624,19 @@ int vcpu_unpause_by_systemcontroller(struct vcpu *v)
 static void _domain_pause(struct domain *d, bool sync)
 {
     struct vcpu *v;
+    int pausing = atomic_inc_and_test(&d->pause_count);
 
-    atomic_inc(&d->pause_count);
-
-    for_each_vcpu ( d, v )
-        vcpu_sleep_nosync(v);
+    if ( pausing )
+        for_each_vcpu ( d, v )
+            vcpu_sleep_nosync(v);
 
+    /* Wait might be needed even if already paused, could have been nosync. */
     if ( sync )
         for_each_vcpu ( d, v )
             vcpu_wait_sleep(v);
 
-    arch_domain_pause(d);
+    if ( pausing )
+        arch_domain_pause(d);
 }
 
 void domain_pause(struct domain *d)
@@ -1652,11 +1654,13 @@ void domain_unpause(struct domain *d)
 {
     struct vcpu *v;
 
-    arch_domain_unpause(d);
-
     if ( atomic_dec_and_test(&d->pause_count) )
+    {
+        arch_domain_unpause(d);
+
         for_each_vcpu( d, v )
             vcpu_wake(v);
+    }
 }
 
 static int _domain_pause_by_systemcontroller(struct domain *d, bool sync)
-- 
2.56.0


