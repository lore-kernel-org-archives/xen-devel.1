Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D011E606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qEt6Gw+h;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qEt6Gw+h
Received: from list by lists.xenproject.org with outflank-mailman.1537655.1717082 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE3X-0003nT-60; Thu, 17 Dec 2026 16:10:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537655.1717082; Thu, 17 Dec 2026 16:10:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeE3X-0003nL-1s; Thu, 17 Dec 2026 16:10:11 +0000
Received: by outflank-mailman (input) for mailman id 1537655;
 Thu, 17 Dec 2026 16:10:09 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xeE3V-0003n6-IZ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:10:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeE3U-005j9U-Li
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 17:10:08 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b24095b-bab6-0a2a0a5309dd-0a2a4504b38c-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:08 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b240960-b57f-0a2a45040019-c387df83a222-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:10:08 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 25CC61F76C;
 Thu, 17 Dec 2026 16:10:08 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AD29713408;
 Thu, 17 Dec 2026 16:10:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id CCKbJF8JJGtGBAAAD6G6ig
 (envelope-from <jgross@suse.com>); Thu, 17 Dec 2026 16:10:07 +0000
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
	t=1797523808; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=omp40A3UvuGdYpwH8r/w+oaKwpVqZHJf5qBU169A25M=;
	b=qEt6Gw+hhGGUhiV0iZymOfX9X7G1w5T+HdSKiH3GSRJUU68aT6UrexsHJHy4gmGpWEUH+N
	dODXwHb9YlPkaITCvqO2RweIatc+qKq0EuWEVmwZzekvXydJVPdQKUFaixEZTK5rMikVpb
	WCZSQMP0JFXXF/bJNm+dlsV9mnkDqxs=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797523808; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=omp40A3UvuGdYpwH8r/w+oaKwpVqZHJf5qBU169A25M=;
	b=qEt6Gw+hhGGUhiV0iZymOfX9X7G1w5T+HdSKiH3GSRJUU68aT6UrexsHJHy4gmGpWEUH+N
	dODXwHb9YlPkaITCvqO2RweIatc+qKq0EuWEVmwZzekvXydJVPdQKUFaixEZTK5rMikVpb
	WCZSQMP0JFXXF/bJNm+dlsV9mnkDqxs=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>
Subject: [PATCH 0/3] No longer build qemu per default
Date: Thu, 17 Dec 2026 17:10:02 +0100
Message-ID: <20261217161005.2181458-1-jgross@suse.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -10.30
X-Spamd-Result: default: False [-10.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[suse.com,vates.tech,citrix.com,amd.com,xenproject.org,xen.org,kernel.org,gmail.com];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_SEVEN(0.00)[11];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 
X-purgate-ID: tlsNG-ebf023/1797523808-C34C3B50-6501E2D7/35/110847
X-purgate-type: clean
X-purgate-size: 712
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of building qemu when building Xen, use the system's qemu
per default.

This resolves a security support problem, as otherwise we would be
required to continuously update our qemu version to fix eventual
security issues.

Building qemu together with Xen is still possible, bit this is not
security supported.

Juergen Gross (3):
  tools/configure: make "--with-system-qemu" the default
  SUPPORT.md: clarify qemu support status
  CHANGELOG.md: default of building qemu has changed

 CHANGELOG.md       |  2 ++
 SUPPORT.md         |  7 +++++++
 tools/configure    | 10 +++-------
 tools/configure.ac | 10 +++-------
 4 files changed, 15 insertions(+), 14 deletions(-)

-- 
2.56.1


