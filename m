Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12647606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 06:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZjYUgkQb;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZjYUgkQb
Received: from list by lists.xenproject.org with outflank-mailman.1554114.1725040 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjWWG-0003oU-LU; Fri, 01 Jan 2027 06:53:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554114.1725040; Fri, 01 Jan 2027 06:53:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjWWG-0003oN-In; Fri, 01 Jan 2027 06:53:44 +0000
Received: by outflank-mailman (input) for mailman id 1554114;
 Fri, 01 Jan 2027 06:53:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xjWWF-0003oH-SD
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 06:53:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjWWE-00H9LQ-T6
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 07:53:42 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b374d65-02d0-0a2a0a5309dd-0a2a4504c0b8-6
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 07:53:42 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b374d76-b57f-0a2a45040019-c387df82edee-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 07:53:42 +0100
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id AACA621C4B;
 Fri,  1 Jan 2027 06:53:41 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 46BE513419;
 Fri,  1 Jan 2027 06:53:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id QxZtCnVNN2uOTgAAD6G6ig
 (envelope-from <jgross@suse.com>); Fri, 01 Jan 2027 06:53:41 +0000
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
	t=1798786421; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Zp6FQ1d5tS1kls6+yGj2pTOxQqxlOOtCbxDgSx/ZVL0=;
	b=ZjYUgkQbgTKOenQkzlnY6RcQCvA66fm70K6OmfHbj/eLFSChyS2AdJxhPJPk8LTHkreOMu
	t8H40KSZpcO6QXVAYWRymM1wjImqJKU588B1Fu8qoCEHrevHLVMz9crA5rM+9cYe+bG/wF
	z2mCbGmm/YRwgYxUBGsPG01USGv5Bl8=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=ZjYUgkQb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798786421; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Zp6FQ1d5tS1kls6+yGj2pTOxQqxlOOtCbxDgSx/ZVL0=;
	b=ZjYUgkQbgTKOenQkzlnY6RcQCvA66fm70K6OmfHbj/eLFSChyS2AdJxhPJPk8LTHkreOMu
	t8H40KSZpcO6QXVAYWRymM1wjImqJKU588B1Fu8qoCEHrevHLVMz9crA5rM+9cYe+bG/wF
	z2mCbGmm/YRwgYxUBGsPG01USGv5Bl8=
From: Juergen Gross <jgross@suse.com>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	sstabellini@kernel.org
Subject: [GIT PULL] xen: branch for v7.5-rc1 2nd batch
Date: Fri,  1 Jan 2027 07:53:40 +0100
Message-ID: <20270101065340.361769-1-jgross@suse.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: AACA621C4B
X-purgate-ID: tlsNG-ebf023/1798786422-C0EDEB50-186CFF28/35/110847
X-purgate-type: clean
X-purgate-size: 1388
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linus,

Please git pull the following tag:

 git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1a-tag

xen: branch for v7.5-rc1 2nd batch

It contains another batch of mostly minor fixes for Xen related drivers.


Thanks.

Juergen

 drivers/pci/xen-pcifront.c          |  4 ++--
 drivers/tty/hvc/hvc_xen.c           |  2 +-
 drivers/xen/gntdev-dmabuf.c         | 34 +++++++++++++++++++++++++++++++---
 drivers/xen/gntdev.c                | 12 +++++++++---
 drivers/xen/pvcalls-front.c         | 12 ++++++++----
 drivers/xen/xen-front-pgdir-shbuf.c |  9 +++++++--
 net/9p/trans_xen.c                  | 18 ++++++++++++------
 7 files changed, 70 insertions(+), 21 deletions(-)

Andrey Misiurov (1):
      xen/gntdev: don't unlink another thread's map on -EFAULT

Edwin Thankachan (1):
      xen/gntdev: split dma-buf segments at bus frame breaks

Mohammed Alquraini (2):
      9p/xen: don't read the ring order back from the shared page
      9p/xen: don't read the grant references back from the shared page

Yuho Choi (4):
      xen/front-pgdir-shbuf: allocate the page directory with alloc_pages_exact()
      xen/pcifront: Cancel the AER work after unbinding the event channel
      hvc/xen: End foreign access to the ring page on disconnect
      xen/pvcalls: don't trust data grant refs and ring order from the backend

