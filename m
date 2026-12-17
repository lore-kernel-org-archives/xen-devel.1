Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DD1606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qDWWxenP;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qDWWxenP
Received: from list by lists.xenproject.org with outflank-mailman.1537659.1717108 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE3n-0004Yw-Od; Thu, 17 Dec 2026 16:10:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537659.1717108; Thu, 17 Dec 2026 16:10:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE3n-0004Yn-Kt; Thu, 17 Dec 2026 16:10:27 +0000
Received: by outflank-mailman (input) for mailman id 1537659;
 Thu, 17 Dec 2026 16:10:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xeE3l-0004Wl-Qd
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:10:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeE3l-0082iB-5l
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 17:10:25 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b240969-2eae-0a2a0a5409dd-0a2a4501a8b8-22
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:25 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b240970-5bcc-0a2a45010019-c387df83bfa8-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:25 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id BF7941F76C;
 Thu, 17 Dec 2026 16:10:24 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 80F8113408;
 Thu, 17 Dec 2026 16:10:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 0E3LG3AJJGthBAAAD6G6ig
 (envelope-from <jgross@suse.com>); Thu, 17 Dec 2026 16:10:24 +0000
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
	t=1797523824; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aZKBBRIHkLW4Z0WywGK/Iu2F5UH/F+wffaxg6CFYhvM=;
	b=qDWWxenPePN+0c36n1NAy6gL1vUbrbA0PMweGb/zui8uE0nLAqs6wo0XELMTqgvCm4O2Hf
	h0jfYtoS7m6r886OAaaaV5eJQBydNLwRjpd1pD7aBigMG6ylyeqmIt7aIxlN9FQinh++9F
	N7FqyCY2SZW0YWkbgReZrMGpWVSZpO8=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797523824; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aZKBBRIHkLW4Z0WywGK/Iu2F5UH/F+wffaxg6CFYhvM=;
	b=qDWWxenPePN+0c36n1NAy6gL1vUbrbA0PMweGb/zui8uE0nLAqs6wo0XELMTqgvCm4O2Hf
	h0jfYtoS7m6r886OAaaaV5eJQBydNLwRjpd1pD7aBigMG6ylyeqmIt7aIxlN9FQinh++9F
	N7FqyCY2SZW0YWkbgReZrMGpWVSZpO8=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>
Subject: [PATCH 3/3] CHANGELOG.md: default of building qemu has changed
Date: Thu, 17 Dec 2026 17:10:05 +0100
Message-ID: <20261217161005.2181458-4-jgross@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217161005.2181458-1-jgross@suse.com>
References: <20261217161005.2181458-1-jgross@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -14.30
X-Spamd-Result: default: False [-14.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,gmail.com,xenproject.org];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TAGGED_RCPT(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 
X-purgate-ID: tlsNG-d62444/1797523825-4D75C5FD-9DFE4BF9/35/110847
X-purgate-type: clean
X-purgate-size: 838
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The default to build qemu has changed to not build it.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 CHANGELOG.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index f4798d13c5..b71c8c87a6 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -14,6 +14,8 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
    XENMEM_remove_from_physmap.
  - VCPUOP_register_{vcpu_time,runstate}_phys_area is no longer allowed against
    remote vCPUs.
+ - Per default qemu is no longer built when building Xen. To build it,
+   use "configure --without-system-qemu" (not security supported).
  - On Arm:
    - DesignWare PCIe host bridges use iATU window 0 for config space by
      default.  Use "pci-dw-legacy-cfg-atu" with hardware domain kernels
-- 
2.56.1


