Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FAF606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 14:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jZ195l4c;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jZ195l4c
Received: from list by lists.xenproject.org with outflank-mailman.1542097.1718673 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xevm8-0007nO-6L; Sat, 19 Dec 2026 14:51:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542097.1718673; Sat, 19 Dec 2026 14:51:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xevm8-0007nH-2s; Sat, 19 Dec 2026 14:51:08 +0000
Received: by outflank-mailman (input) for mailman id 1542097;
 Sat, 19 Dec 2026 14:51:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xevm7-0007nB-0d
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 14:51:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xevm6-00FwLP-Dj
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 15:51:06 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b269977-2eae-0a2a0a5409dd-0a2a45079cfc-48
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:51:06 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b2699da-b4ea-0a2a45070019-c387df83d17a-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:51:06 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id DDF521FAAC;
 Sat, 19 Dec 2026 14:51:05 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A0C601363A;
 Sat, 19 Dec 2026 14:51:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id cXU+ItmZJmtRSwAAD6G6ig
 (envelope-from <jgross@suse.com>); Sat, 19 Dec 2026 14:51:05 +0000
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
	t=1797691865; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=O1gb1seJfQZJ30w0ZKZ8IyzYru+z3i8kMwbbgSBxJzg=;
	b=jZ195l4cr/Fkm7xpmBSqahKVOmvwR9tvZRK5tDlQlDtNY21QxSbr5l9wr+5cCsE8zb+YED
	0R/VED2dQXF/TJWhZrPJ65eDYhXm44GAfbp9Pg4xvgYSDuMR0s0AUW+Pin5hlrBnb8rHRy
	zipNcu8gLc9NzqB/eCYaDxsUnDZpTj4=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797691865; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=O1gb1seJfQZJ30w0ZKZ8IyzYru+z3i8kMwbbgSBxJzg=;
	b=jZ195l4cr/Fkm7xpmBSqahKVOmvwR9tvZRK5tDlQlDtNY21QxSbr5l9wr+5cCsE8zb+YED
	0R/VED2dQXF/TJWhZrPJ65eDYhXm44GAfbp9Pg4xvgYSDuMR0s0AUW+Pin5hlrBnb8rHRy
	zipNcu8gLc9NzqB/eCYaDxsUnDZpTj4=
From: Juergen Gross <jgross@suse.com>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	sstabellini@kernel.org
Subject: [GIT PULL] xen: branch for v7.5-rc1
Date: Sat, 19 Dec 2026 15:51:05 +0100
Message-ID: <20261219145105.3438058-1-jgross@suse.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 
X-purgate-ID: tlsNG-ef75cf/1797691866-A4ECEAE4-6C43C12A/35/110847
X-purgate-type: clean
X-purgate-size: 2598
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linus,

Please git pull the following tag:

 git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1-tag

xen: branch for v7.5-rc1

It contains mostly some small fixes, a few cleanups, and a small series
by me improving statistic data handling in the xen-blkback driver.


Thanks.

Juergen

 arch/arm/xen/grant-table.c          |  4 ++++
 arch/x86/xen/grant-table.c          |  9 ++++++++
 drivers/block/xen-blkback/blkback.c | 41 ++++++++-----------------------------
 drivers/block/xen-blkback/common.h  | 23 +++++++++++++--------
 drivers/block/xen-blkback/xenbus.c  | 22 +++++++++++++++-----
 drivers/pci/xen-pcifront.c          |  8 ++++----
 drivers/xen/events/events_base.c    | 16 +++++++++++----
 drivers/xen/grant-dma-ops.c         | 12 +++++++++++
 drivers/xen/grant-table.c           |  5 ++++-
 drivers/xen/privcmd.c               |  5 ++++-
 drivers/xen/pvcalls-front.c         | 10 ++++++---
 drivers/xen/swiotlb-xen.c           | 11 ++++++++++
 drivers/xen/xen-pciback/pci_stub.c  |  2 ++
 drivers/xen/xen-scsiback.c          |  3 +++
 drivers/xen/xenbus/xenbus.h         |  2 +-
 include/xen/grant_table.h           |  1 +
 16 files changed, 114 insertions(+), 60 deletions(-)

Changyul Lee (1):
      xen/virtio: Fix use-after-free of grant DMA data after rebind

Haoxiang Li (2):
      xen/blkback: Fix memory leak in xen_blkif_init()
      xen/grant-table: fix resource leak in gnttab_init()

Juergen Gross (3):
      xen-blkback: Remove statistics logging on console
      xen-blkback: move statistics data into sub-structure
      xen-blkback: make statistics data persistent across disconnect/connect

Julian Vetter (1):
      xen/events: Mark rebound IPI ports pending on resume

Lin Liu (1):
      xen/swiotlb: Bounce mappings that cross the segment boundary

Lunfan Zhang (1):
      xen/xenbus: make XEN_BUS_ID_SIZE large enough for 5-digit domids

Mike Rapoport (Microsoft) (1):
      xen/events: replace page allocator calls with k[mz]alloc()

Praneeth Balasubramanian (1):
      xen-pciback: Hold the device lock when initializing seized devices late

Sasha Levin (1):
      xen/pcifront: make sh_info_lock a raw spinlock

Suyuan Wang (1):
      xen/pvcalls: return -EINTR from recvmsg when the wait is interrupted

Yehyeong Lee (1):
      xen/scsiback: disable the IRQ before draining in-flight requests

Yuho Choi (1):
      xen/privcmd: unregister xenstore notifier on init failure

Ziheng Wei (1):
      xen/pvcalls: use free_page() for sring in pvcalls_front_remove()

