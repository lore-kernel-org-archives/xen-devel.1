Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E365606A68F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yo9RUh7m;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yo9RUh7m
Received: from list by lists.xenproject.org with outflank-mailman.1518098.1706945 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7K-0005S8-3F; Tue, 08 Dec 2026 09:04:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518098.1706945; Tue, 08 Dec 2026 09:04:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar7J-0005Rx-W0; Tue, 08 Dec 2026 09:04:09 +0000
Received: by outflank-mailman (input) for mailman id 1518098;
 Tue, 08 Dec 2026 09:04:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xar7H-0005PR-VH
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:04:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xar7H-00BlSY-Br
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:04:07 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b17c802-e002-0a2a0a5209dd-0a2a450999a0-26
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:04:07 +0100
Received: from [195.135.223.131] (helo=smtp-out2.suse.de)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b17c807-be1a-0a2a45090019-c387df839e16-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:04:07 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id C312C1FDD3;
 Tue,  8 Dec 2026 09:04:06 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 08CC51339F;
 Tue,  8 Dec 2026 09:04:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id /O29NQXIF2unSQAAD6G6ig
 (envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:04:06 +0000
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
	t=1796720646; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xF4G9LGoW/WdjceCzTJDH084L01sYrB8dQlA7XSlsWo=;
	b=Yo9RUh7mG6ldGQImf8aRuhEC4bd6VcDBqJ/DENvozEKrWFSz31gE2HP9BAEFhUYNgrliib
	VWkitGHX7Bs1ds2RXleV0nW0cFJFAej8D9eL56uO6aVHgOAxqe6dSRMKJ5+2d5pS4CMdps
	P+Qghhb+RQS6W0EXL6tY10Vt7oGkz3Y=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796720646; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xF4G9LGoW/WdjceCzTJDH084L01sYrB8dQlA7XSlsWo=;
	b=Yo9RUh7mG6ldGQImf8aRuhEC4bd6VcDBqJ/DENvozEKrWFSz31gE2HP9BAEFhUYNgrliib
	VWkitGHX7Bs1ds2RXleV0nW0cFJFAej8D9eL56uO6aVHgOAxqe6dSRMKJ5+2d5pS4CMdps
	P+Qghhb+RQS6W0EXL6tY10Vt7oGkz3Y=
From: Juergen Gross <jgross@suse.com>
To: linux-kernel@vger.kernel.org,
	x86@kernel.org,
	virtualization@lists.linux.dev,
	linux-mm@kvack.org
Cc: m.v.b@runbox.com,
	Juergen Gross <jgross@suse.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	xen-devel@lists.xenproject.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 0/2] mm: Fix lazy MMU pause count wrap-around
Date: Tue,  8 Dec 2026 10:03:40 +0100
Message-ID: <20261208090342.2546852-1-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[runbox.com,suse.com,broadcom.com,kernel.org,redhat.com,alien8.de,linux.intel.com,zytor.com,oracle.com,lists.xenproject.org,infradead.org];
	RCPT_COUNT_TWELVE(0.00)[21];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[runbox.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-purgate-ID: tlsNG-bad1c0/1796720647-FD06B034-44755BFB/35/110847
X-purgate-type: clean
X-purgate-size: 756
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rework of Xen lazy MMU mode introduced a regression regarding the
creation of new tasks.

This series is a different approach as the original suggested fix by
M. Vefa Bicakci [1].

[1]: https://lore.kernel.org/lkml/20261102-xen-lazy-mmu-v1-1-d99a3050b76d@runbox.com/

Juergen Gross (2):
  x86/mm: Introduce arch_lazy_mmu_mode_init_tsk()
  mm: Don't over-/underflow lazy mmu mode counters

 arch/x86/include/asm/paravirt.h | 10 ++++++++++
 arch/x86/include/asm/pgtable.h  |  1 +
 arch/x86/kernel/paravirt.c      |  2 ++
 arch/x86/kernel/process.c       |  2 ++
 arch/x86/xen/mmu_pv.c           | 10 ++++++++++
 include/linux/pgtable.h         | 17 +++++++++--------
 6 files changed, 34 insertions(+), 8 deletions(-)

-- 
2.56.0


