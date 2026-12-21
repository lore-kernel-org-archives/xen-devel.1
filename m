Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBC8606A339
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UARaUHhy
Received: from list by lists.xenproject.org with outflank-mailman.1544627.1719830 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnC5-0008T7-8K; Mon, 21 Dec 2026 23:53:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544627.1719830; Mon, 21 Dec 2026 23:53:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnC5-0008Sy-3n; Mon, 21 Dec 2026 23:53:29 +0000
Received: by outflank-mailman (input) for mailman id 1544627;
 Mon, 21 Dec 2026 23:53:28 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pr-tracker-bot@kernel.org>) id 1xfnC4-0008Rt-BJ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 23:53:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfnC3-004emk-Oi
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 00:53:27 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pr-tracker-bot@kernel.org>)
 id 6b29bb89-bab6-0a2a0a5309dd-0a2a450887e2-42
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:53:27 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pr-tracker-bot@kernel.org>)
 id 6b29bbf6-f659-0a2a45080019-aceafc1fcf12-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:53:27 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9724B40DE2;
 Mon, 21 Dec 2026 23:53:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCEF1F000DA;
 Mon, 21 Dec 2026 23:53:25 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 6FB693808236; Mon, 21 Dec 2026 23:53:25 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Subject:From:In-Reply-To:References:Date:To:Cc"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897205;
	bh=cUanq5+IEZSPbbEbwoQQCeG/p2xTNjX4z9AGB565kNA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UARaUHhyUXKdYop0IvcGpsG3lSs5zELVc1SNgNt5tWccU5hsHYfUzZS9onyjG4WdP
	 Yc1i4AetxnlqHPVulIgKDm9qZVCJ2+HrLZ2xwbaK0csUgZbgf+fFjY3L3W2zYGr2+M
	 7PvZ9VsmrWTkpTZXmBoN/++64q3QjWff78LoESTsIYvCmcyk3kGpyeFInS6/GNXOuz
	 Qz05O2p85aiE2ARAEurD0c6cY+4vcMk99CCdnxQoCHCkSN0oy+dc5URXdnFO3b1Kwr
	 pvNByFDsV80w2EMA5PCBmvbpBX7LV59GTUEWBQoGUiVW4K2EqvsneyBIQ0yy/7Rm4A
	 Lw5ZMdG1v3/yw==
Subject: Re: [GIT PULL] xen: branch for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219145105.3438058-1-jgross@suse.com>
References: <20261219145105.3438058-1-jgross@suse.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219145105.3438058-1-jgross@suse.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1-tag
X-PR-Tracked-Commit-Id: ba922dcedc28239b45e2beee85c31744064a52f5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4b56e93cdae346b0c56dcfa698bd285bc0102b4b
Message-Id: <179789720447.470419.5981062933033495034.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:24 +0000
To: Juergen Gross <jgross@suse.com>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org, sstabellini@kernel.org
X-purgate-ID: tlsNG-c1860d/1797897207-D534D87B-8E00E093/0/0
X-purgate-type: clean
X-purgate-size: 363
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Sat, 19 Dec 2026 15:51:05 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1-tag

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4b56e93cdae346b0c56dcfa698bd285bc0102b4b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

