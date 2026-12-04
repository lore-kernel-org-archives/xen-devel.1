Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC6C606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=gRIc2UMP;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=XwN4NCMG
Received: from list by lists.xenproject.org with outflank-mailman.1513749.1705207 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZNVz-0000vY-Oe; Fri, 04 Dec 2026 07:15:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513749.1705207; Fri, 04 Dec 2026 07:15:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZNVz-0000vP-J1; Fri, 04 Dec 2026 07:15:31 +0000
Received: by outflank-mailman (input) for mailman id 1513749;
 Fri, 04 Dec 2026 07:15:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jgross@suse.com>) id 1xZNVy-0000vJ-Jt
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 07:15:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZNVx-00EsbY-Pl
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 08:15:29 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jgross@suse.com>)
 id 6b12688c-2eae-0a2a0a5409dd-0a2a450ac360-16
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:15:29 +0100
Received: from [195.135.223.130] (helo=smtp-out1.suse.de)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jgross@suse.com>)
 id 6b126891-f2d2-0a2a450a0019-c387df829046-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:15:29 +0100
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id E75DA37F90;
 Fri,  4 Dec 2026 07:15:27 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 18C851352B;
 Fri,  4 Dec 2026 07:15:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id VpGeNI5oEmteCwAAD6G6ig
 (envelope-from <jgross@suse.com>); Fri, 04 Dec 2026 07:15:27 +0000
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
	t=1796368529; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xvoAgLdCknZ2zG1/Jed3V0XN4DZ5PoIKeKGMIlqZ1N4=;
	b=gRIc2UMPFHFlUx8Hb4HEBrTYuwraJiHZJphuiftZdcof6j6h8OKm4YtqKxBgwE48KzA/fo
	F2luDc4CipfPOfU6mKhkdzqxdbToasELbIhLbCHa1n8d9yGVOGqj1fslaalOOWk6rFp6Ix
	O7jqoZlrH2WnHJywkjozeyQP2jbPFRI=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796368527; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xvoAgLdCknZ2zG1/Jed3V0XN4DZ5PoIKeKGMIlqZ1N4=;
	b=XwN4NCMGW49azmxRyAaRrAEbiQM+F8fvAcl/pWk8l72ER2g/iZ3QpDloe1Ro8dGxKxz3JH
	RwWHLxkINdE4GdPljARqX7/bSFhrwdInOouyS7kHF3obViXslJ7kDX0eHaodxbWZzXhu/A
	ZaGXG97MTS3xykcwmqQw5teTH7uBET0=
From: Juergen Gross <jgross@suse.com>
To: xen-devel@lists.xenproject.org
Cc: Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Tamas K Lengyel <tamas@tklengyel.com>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v3 0/2] fix nested domain_pause() calls
Date: Fri,  4 Dec 2026 08:15:21 +0100
Message-ID: <20261204071523.369318-1-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[13];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-purgate-ID: tlsNG-4011c0/1796368529-534D7CFC-45C64EBB/35/110847
X-purgate-type: clean
X-purgate-size: 759
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix nested doamin_pause() calls, which will call arch_domain_unpause()
with the domain still left paused.

Changes in V3:
- switch to pause_lock in patch 1
- add new patch 2

Juergen Gross (2):
  xen/domain: fix domain_pause() and domain_unpause()
  xen/domain: make domain pause_count a plain unsigned int

 xen/arch/arm/mem_access.c     |  2 +-
 xen/arch/x86/hvm/vmx/vmcs.c   |  8 ++++----
 xen/arch/x86/mm/mem_access.c  |  2 +-
 xen/arch/x86/mm/mem_sharing.c |  3 +--
 xen/arch/x86/mm/p2m-ept.c     |  6 +++---
 xen/common/domain.c           | 34 +++++++++++++++++++++++++---------
 xen/common/keyhandler.c       |  5 ++---
 xen/include/xen/sched.h       |  6 ++++--
 8 files changed, 41 insertions(+), 25 deletions(-)

-- 
2.56.0


