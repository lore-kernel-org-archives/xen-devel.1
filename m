Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C84606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZsnCPTsh;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZsnCPTsh
Received: from list by lists.xenproject.org with outflank-mailman.1518161.1707000 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarqq-00076t-NJ; Tue, 08 Dec 2026 09:51:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518161.1707000; Tue, 08 Dec 2026 09:51:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xarqq-00076k-KR; Tue, 08 Dec 2026 09:51:12 +0000
Received: by outflank-mailman (input) for mailman id 1518161;
 Tue, 08 Dec 2026 09:51:10 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xarqo-00076D-UD
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:51:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xarqo-00D4YB-7V
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:51:10 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d309-2eae-0a2a0a5409dd-0a2a450bcbf2-12
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:10 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b17d30d-b7e8-0a2a450b0019-c387df8290ce-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:51:10 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 97F9A33BDF;
 Tue,  8 Dec 2026 09:51:09 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2F74C134C6;
 Tue,  8 Dec 2026 09:51:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Tjp5AQ3TF2tvewAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:51:09 +0000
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
	t=1796723469; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f+5x+npH4JrIrgOAGiuDIcs4c4vyw3o5Gcwit3lo8W8=;
	b=ZsnCPTshgtKg8wSI1Ui5/+7xodRTDkJIaDiWRQyZRTV93RG7iKZTDSVtHzx1zboWd2lKbA
	ck1Tr5/MJ6v1AXO+xJbpxS5GIMXmO4qnuY1XiDBbhARJcGg8ls2rKJxKbQJGzKcDRMWd6/
	oH8JZF6GV15UkZf6zH/Gt4mQJYh54DM=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796723469; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f+5x+npH4JrIrgOAGiuDIcs4c4vyw3o5Gcwit3lo8W8=;
	b=ZsnCPTshgtKg8wSI1Ui5/+7xodRTDkJIaDiWRQyZRTV93RG7iKZTDSVtHzx1zboWd2lKbA
	ck1Tr5/MJ6v1AXO+xJbpxS5GIMXmO4qnuY1XiDBbhARJcGg8ls2rKJxKbQJGzKcDRMWd6/
	oH8JZF6GV15UkZf6zH/Gt4mQJYh54DM=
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
Subject: [PATCH 1/5] xen/domctl: simplify XEN_DOMCTL_max_vcpus handling
Date: Tue,  8 Dec 2026 10:50:56 +0100
Message-ID: <20261208095100.2551476-2-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208095100.2551476-1-jgross@suse.com>
References: <20261208095100.2551476-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-purgate-ID: tlsNG-42698a/1796723470-AB6D29EA-C9CD1BB1/35/110847
X-purgate-type: clean
X-purgate-size: 1682
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the handling of XEN_DOMCTL_max_vcpus pausing the domain is not
needed, as it will be paused anyway.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
Can we drop the test "if ( d->vcpu[i] != NULL )" as well? Or do we
want to support retries of XEN_DOMCTL_max_vcpus after failure?
---
 xen/common/domctl.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/xen/common/domctl.c b/xen/common/domctl.c
index b1a56600c6..520981f74c 100644
--- a/xen/common/domctl.c
+++ b/xen/common/domctl.c
@@ -703,14 +703,11 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
         unsigned int i, max = op->u.max_vcpus.max;
 
         ret = -EINVAL;
-        if ( (d == current->domain) || /* no domain_pause() */
-             (max != d->max_vcpus) )   /* max_vcpus set up in createdomain */
+        /* max_vcpus set up in createdomain, domain creation not finished. */
+        if ( max != d->max_vcpus || d->creation_finished )
             break;
 
-        /* Needed, for example, to ensure writable p.t. state is synced. */
-        domain_pause(d);
-
-        ret = -ENOMEM;
+        ret = 0;
 
         for ( i = 0; i < max; i++ )
         {
@@ -718,14 +715,14 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
                 continue;
 
             if ( vcpu_create(d, i) == NULL )
-                goto maxvcpu_out;
+            {
+                ret = -ENOMEM;
+                break;
+            }
         }
 
         domain_update_node_affinity(d);
-        ret = 0;
 
-    maxvcpu_out:
-        domain_unpause(d);
         break;
     }
 
-- 
2.56.0


