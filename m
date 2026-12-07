Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252F4606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=sgWDZPnl
Received: from list by lists.xenproject.org with outflank-mailman.1517661.1706462 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xabWr-0000JA-Jo; Mon, 07 Dec 2026 16:25:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517661.1706462; Mon, 07 Dec 2026 16:25:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xabWr-0000Iz-HF; Mon, 07 Dec 2026 16:25:29 +0000
Received: by outflank-mailman (input) for mailman id 1517661;
 Mon, 07 Dec 2026 16:25:28 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xabWq-0000It-C6
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 16:25:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xabWp-00GO1Z-P5
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 17:25:27 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b16ddf6-2eae-0a2a0a5409dd-0a2a4509ed60-8
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 17:25:27 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b16ddf7-be1a-0a2a45090019-d155dd2de1c1-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 17:25:27 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so3747837f8f.3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 08:25:27 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0c9sm23982764f8f.28.2026.12.07.08.25.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:25:26 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1796660727; x=1797265527; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BlGWtc4B1tMb3hHp68mQCvrrujEKPmyYSsmMSDdeLbE=;
        b=sgWDZPnlFrAxvu1UZVAeY3ULtoJGGFIQ9Vk8/ZxBOFjDV/V5fvArMGvqYjKsLtjz38
         XLHL7YS9mvw3lUCFZe4kP1bN0h+Sze+8Nm1FqTGOiTT9ynvkCk3YjdNVmqwDsMttEVIw
         YDQ3YUWvDjQcFMw6KQJwravkDSvKfxZLbQbDk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660727; x=1797265527;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BlGWtc4B1tMb3hHp68mQCvrrujEKPmyYSsmMSDdeLbE=;
        b=2Nv8cLPFUqRLdSjdXOV5XEXiR2rhudDzKTbd+z0iND63aRBU0qxSBzhu83x11IxA9W
         rZSf4Ss+ocEJrrdL3yUXSl7s6VpHxjyLS/A5qopI55zoRvAApWanCdEaSkkjqIgkZamL
         7UAfgkxhI5Bktqxz7GJMswUVREX/h5OsgteU8kWuhleqJ7xalur2OWhJCX267CkvJeTT
         MBew7POVCRZveAFrch++KK2O8ouvKH6EWir1NvzmJ67MQkF4vhClsFyIOnS+X1FdBzjD
         esSsA1r0VHgiKVHpchTzzBwvw1D8XxHCmB5M1W+8U5W+3hZa2undokc+mzaZnwhwxX9i
         RPkw==
X-Gm-Message-State: AB4q+uGSsIQ6JTiq3jc9CGho/pR3HjbYx1CF/TTuIMV26ctlDcPXm6Cd
	CsyuFTBYVXx3/lpEkLXZCFmereX4PrujnA7Y7KqZNtYdHZdvdbMyB7uz1qO8uM6ngvvoAF1eZH4
	ZUCmZ
X-Gm-Gg: AZFdTZeswy0ENMY6JOgaC0JJqry55X8NqV+qbmhcKSOAyoXty8r92vQ0pDqbe+1UVWz
	1p6SjvPTnChmNrerMw4KqP0Kbi3UaSjTq64BMhWhCBHsJxXCMTwwSyejjqJpec5xTC4e89cToCd
	XN0wnkXMDfFTil0PvEVEnCCn4sarti3EH53UxCIgS45FG3WOmyguxF44aHDnFpQx+zvWGI3JVT5
	lJNBkx6VOvtvdZInBI/sOMoYHpwb4a4+jlIvxiOOXiehG5jev3bSQiu+emYNiLF7H3SDQmA9z67
	Vhhy9S6+7DYTtyUcmOWGeQ8eT9drfdTzfkp4Y9+lvKI5dbgaTNk87lGVm97Y5rm9dTFY6aloJdz
	AAIyIn9XfJ/SMMdsb13F/rwQ/UW/35GqV5/am6canColeKxX3XWGK3Bk/2dA5HO6Pu1d7mZhcTh
	K2bS3DRNlMPlfLnOeKS9FTl5Z/DQKechpDoRZvmiHI1FFq6pFMjhMmekZkEBeqsQ+g4auLWkIhh
	G67xAZL0V6GM4do7ghoRosWgeozoe+yZUAwcGmWvLdm4zBfGPD4X5ToTlk3SBBiLV+o86RwKOYB
	o8n+O9cn5EnJL0CydXvjT1sIP7plBkJ+pUPzLu3804jvpDammHS6M2xOzzQxfhmk+sRsLm9I/JT
	wrrYr
X-Received: by 2002:a05:6000:2f87:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4d1ebca0b25mr23023309f8f.39.1796660726657;
        Mon, 07 Dec 2026 08:25:26 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH] x86/traps: Correct setting of last_extable_addr in extable_fixup()
Date: Mon,  7 Dec 2026 16:25:24 +0000
Message-Id: <20261207162524.1182092-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796660727-BC4CB034-7DC57E94/0/0
X-purgate-type: clean
X-purgate-size: 1203
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Write last_extable_addr prior to modifying regs->rip to be the fixup address.
All this effects is diagnostics in asm_domain_crash_synchronous(), and only
when the caller has nothing more specific to pass in.

Fixes: c65da4f721ef ("x86/traps: Factor out extable_fixup() and make printing consistent")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jbeulich@suse.com>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/arch/x86/traps.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/traps.c b/xen/arch/x86/traps.c
index 5d0e4ead27b6..8577b4b221a8 100644
--- a/xen/arch/x86/traps.c
+++ b/xen/arch/x86/traps.c
@@ -1280,9 +1280,10 @@ static bool extable_fixup(struct cpu_user_regs *regs, bool print)
                vector_name(regs->entry_vector), regs->error_code,
                _p(regs->rip), _p(regs->rip), _p(fixup));
 
-    fixup_exception_return(regs, fixup, stub_ra);
     this_cpu(last_extable_addr) = regs->rip;
 
+    fixup_exception_return(regs, fixup, stub_ra);
+
     return true;
 }
 
-- 
2.39.5


