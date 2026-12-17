Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2466E606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mk8SeI8W;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EEF0XxyS
Received: from list by lists.xenproject.org with outflank-mailman.1537658.1717099 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE3i-0004HR-IY; Thu, 17 Dec 2026 16:10:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537658.1717099; Thu, 17 Dec 2026 16:10:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE3i-0004HG-Em; Thu, 17 Dec 2026 16:10:22 +0000
Received: by outflank-mailman (input) for mailman id 1537658;
 Thu, 17 Dec 2026 16:10:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xeE3h-0004GA-Ba
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:10:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeE3g-00EkfK-Oh
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 17:10:20 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b24095a-e002-0a2a0a5209dd-0a2a450790a2-40
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:20 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b24096c-b4ea-0a2a45070019-c387df838340-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:20 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 2CB951F791;
 Thu, 17 Dec 2026 16:10:19 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D760D13408;
 Thu, 17 Dec 2026 16:10:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id RQfEMWoJJGtRBAAAD6G6ig
 (envelope-from <jgross@suse.com>); Thu, 17 Dec 2026 16:10:18 +0000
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
	t=1797523820; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rlx3KGqq8Ig6coNhkXSS8QdrnFVk85anB1xztfmiDms=;
	b=mk8SeI8WvWHknkpexdlltSOM8dTGuS5xafDrRF0ETKWrJmWzXWoTiKA1gWKp36Dk60tNOU
	xv2OtIR5A7YE51RyFkNUC0qeqE/v8gQmAR9AoIO5nIOr3Ys56Hbr+gzrNBAY04PQHh7Nd7
	m+oSI9SShdLmUp6fP7pfI1Ms9vP0z3U=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797523819; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rlx3KGqq8Ig6coNhkXSS8QdrnFVk85anB1xztfmiDms=;
	b=EEF0XxySU15408zT5+muGNPEAfKEGXocCTY+/MTueZm0s8sNyi95GEaK/amLxkQsYhQLMx
	twJRwBSeMmKQU0cSRR+SSjc0eH9flZxHE42tnNwZ7Wfl1F4EmmrGLTp5P4/EZN9zjBtQF4
	SZphefzKv/dXrfj/kgHCwEjGGIWJNOM=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH 2/3] SUPPORT.md: clarify qemu support status
Date: Thu, 17 Dec 2026 17:10:04 +0100
Message-ID: <20261217161005.2181458-3-jgross@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217161005.2181458-1-jgross@suse.com>
References: <20261217161005.2181458-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -15.80
X-Spamd-Result: default: False [-15.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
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
X-Spam-Level: 
X-purgate-ID: tlsNG-ef75cf/1797523820-358C1AE4-E7F6B913/35/110847
X-purgate-type: clean
X-purgate-size: 755
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clarify that qemu is supported only externally (no support for qemu
built within the Xen build system).

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 SUPPORT.md | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/SUPPORT.md b/SUPPORT.md
index b090533912..2eeff61811 100644
--- a/SUPPORT.md
+++ b/SUPPORT.md
@@ -300,6 +300,13 @@ or itself will not be regarded a security issue.
 
     Status: Supported, Security support external
 
+### QEMU device model
+
+    Status: Supported, Security support external
+
+Note that qemu built within the Xen build system via
+"configure --without-system-qemu" is not security supported.
+
 ## Debugging, analysis, and crash post-mortem
 
 ### Host serial console
-- 
2.56.1


