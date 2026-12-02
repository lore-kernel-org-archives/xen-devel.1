Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F78A606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=rDW73w/f
Received: from list by lists.xenproject.org with outflank-mailman.1509918.1702525 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiM1-0005YB-PP; Wed, 02 Dec 2026 11:18:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509918.1702525; Wed, 02 Dec 2026 11:18:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiM1-0005XW-Jw; Wed, 02 Dec 2026 11:18:29 +0000
Received: by outflank-mailman (input) for mailman id 1509918;
 Wed, 02 Dec 2026 11:18:28 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xYiM0-0005W0-LM
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:18:28 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiM0-00000006snH-105k;
 Wed, 02 Dec 2026 11:18:28 +0000
Received: from [217.155.165.12]
 (helo=0d551c38-7d31-4f5b-9244-acc6d616ddeb.fritz.box.net)
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xYiLz-0000000HXHL-39Kp;
 Wed, 02 Dec 2026 11:18:28 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=jWXYsGdos6cDi0cNu9GLpNEBNdZ3LL5b4cTSsZZd8K4=; b=rDW73w/fPi8YXZEM+TdIIhxYmi
	qt3Q0+73QULWt0nrKKCIwDopEX9wpE52bSfm5aAIiD8FQzWE7w5Ue/N5yR/t+aMm45ZXbMuUR1GH1
	QbOjc66vqIoWbpgPq/dvjQQWQHEL1MtwgGYfsrk99MspyOYqJr16hneFO8WAtQgqV17Y=;
From: George Dunlap <gwd@xenproject.org>
To: xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v8 01/65] x86/mm: mask _PAGE_AVAIL0 out of populate_perdomain_mapping()'s flags
Date: Wed,  2 Dec 2026 11:17:17 +0000
Message-ID: <20261201-asi-hvm-v8-1-ccdab7ae3032@xenproject.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the per-domain area, _PAGE_AVAIL0 in an L1 entry marks a page owned
by the area itself: destroy_perdomain_mapping() frees the page of any
present entry carrying it.  populate_perdomain_mapping() maps pages
owned by its caller, with the page-table flags the caller passes.  If
those flags included _PAGE_AVAIL0, tearing the mapping down would free
the caller's page, and the caller would then free it a second time.

Nothing prevents a caller from passing it.  Assert that the bit is
clear, and mask it out, so that release builds install an ordinary
mapping of the caller's page: dropping a bit that does not belong there
is preferable to crashing.

Fixes: 9f9e2532c20d ("x86/mm: introduce populate_perdomain_mapping()")
Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>
Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: George Dunlap <gwd@xenproject.org>
---
Changes in v8:
- New in this version.
---
 xen/arch/x86/mm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/xen/arch/x86/mm.c b/xen/arch/x86/mm.c
index dee06828b3..15f1825bc4 100644
--- a/xen/arch/x86/mm.c
+++ b/xen/arch/x86/mm.c
@@ -6381,6 +6381,10 @@ void populate_perdomain_mapping(const struct vcpu *v, unsigned long va,
     ASSERT(!nr || !l3_table_offset(va ^ (va + nr * PAGE_SIZE - 1)));
     ASSERT(local_irq_is_enabled());
 
+    /* Area-owned pages are installed by create_perdomain_mapping() only. */
+    ASSERT(!(flags & _PAGE_AVAIL0));
+    flags &= ~_PAGE_AVAIL0;
+
     if ( !nr )
         return;
 
-- 
2.56.0


