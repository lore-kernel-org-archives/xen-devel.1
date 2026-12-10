Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07893606A32E
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=j52n+Ng/;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tLqs9SyD
Received: from list by lists.xenproject.org with outflank-mailman.1520818.1708369 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbYZx-0001Bv-MW; Thu, 10 Dec 2026 07:28:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520818.1708369; Thu, 10 Dec 2026 07:28:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbYZx-0001Bo-Jc; Thu, 10 Dec 2026 07:28:37 +0000
Received: by outflank-mailman (input) for mailman id 1520818;
 Thu, 10 Dec 2026 07:28:36 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xbYZw-0001Bi-Oi
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 07:28:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbYZv-00Gl6K-RF
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:28:35 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b1a5493-e002-0a2a0a5209dd-0a2a4504d690-28
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:28:35 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b1a54a3-b57f-0a2a45040019-c387df8293aa-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:28:35 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 0929822401;
 Thu, 10 Dec 2026 07:28:34 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 906E3134AB;
 Thu, 10 Dec 2026 07:28:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 19VpGaFUGmtcJgAAD6G6ig
 (envelope-from <jgross@suse.com>); Thu, 10 Dec 2026 07:28:33 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=susede1 header.d=suse.com header.i="@suse.com" header.h="From:Date:Message-ID:To:Cc:MIME-Version:Content-Transfer-Encoding"; dkim=pass header.s=susede1 header.d=suse.com header.i="@suse.com" header.h="From:Date:Message-ID:To:Cc:MIME-Version:Content-Transfer-Encoding"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796887715; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=bQtA88dW+dXjoo9BMUD4AkgCoAM3iLguZe5bNhJRvw8=;
	b=j52n+Ng/rUuQPMWG++N3BcoOxps7T/4sRMCauiY1+CFtuJ2hWY9NmbNZdnlQlmox0QaInu
	lKBWjLjFSvpd67XxLMtU1gEq9IoW5yCWCOXewVKyYyD2VOsD0gTNgD6KKamf25jKwiJPp3
	muKR2mTN3ka7uwU2CjDXN0mbX5xcMPg=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796887714; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=bQtA88dW+dXjoo9BMUD4AkgCoAM3iLguZe5bNhJRvw8=;
	b=tLqs9SyDlNKTJ6ipbtaMQsojVYPbCGQttTw0cH097OzDNwco/+1+EIhDUoUwhWBFQsKSfa
	mCIsYtEvBrxET0P9mM9x+ed5o+Annkckv2gt9b/o8PVpvJxEiOquUIb7m5mQw0nFDCtbDJ
	V17EIem/KF9lJ7Dw3GrIUXUWdjmGpBM=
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
Subject: [PATCH] SUPPORT.md: fix default scheduler statement
Date: Thu, 10 Dec 2026 08:28:31 +0100
Message-ID: <20261210072831.2765295-1-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.998];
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,support.md:url];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-purgate-ID: tlsNG-ebf023/1796887715-53EC6B50-EA3C897A/35/110847
X-purgate-type: clean
X-purgate-size: 960
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Credit2 is the default scheduler per xen/common/sched/Kconfig, but in
SUPPORT.md the credit scheduler is mentioned to be the default.

Fix SUPPORT.md.

Fixes: dafd936dddbd ("Make credit2 the default scheduler")
Signed-off-by: Juergen Gross <jgross@suse.com>
---
 SUPPORT.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/SUPPORT.md b/SUPPORT.md
index eb07332462..ae2dbecac3 100644
--- a/SUPPORT.md
+++ b/SUPPORT.md
@@ -458,14 +458,14 @@ time on the same physical core.
 ### Credit Scheduler
 
 A weighted proportional fair share virtual CPU scheduler.
-This is the default scheduler.
 
     Status: Supported
 
 ### Credit2 Scheduler
 
 A general purpose scheduler for Xen,
-designed with particular focus on fairness, responsiveness, and scalability
+designed with particular focus on fairness, responsiveness, and scalability.
+This is the default scheduler.
 
     Status: Supported
 
-- 
2.56.0


