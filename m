Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A08B606A687
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 17:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1sEcfY6
Received: from list by lists.xenproject.org with outflank-mailman.1555192.1725296 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xk2xz-0006qW-Sx; Sat, 02 Jan 2027 17:32:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555192.1725296; Sat, 02 Jan 2027 17:32:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xk2xz-0006qN-Q1; Sat, 02 Jan 2027 17:32:31 +0000
Received: by outflank-mailman (input) for mailman id 1555192;
 Sat, 02 Jan 2027 17:32:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pr-tracker-bot@kernel.org>) id 1xk2xy-0006qG-2x
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 17:32:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xk2xx-006vxV-2r
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 18:32:29 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pr-tracker-bot@kernel.org>)
 id 6b393451-2eae-0a2a0a5409dd-0a2a4506c1b4-28
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 18:32:28 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pr-tracker-bot@kernel.org>)
 id 6b3934ab-3eaf-0a2a45060019-ac6904febd68-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 18:32:28 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4E32861210;
 Sat,  2 Jan 2027 17:32:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0704D1F000D2;
 Sat,  2 Jan 2027 17:32:27 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 F3DAA391AFC3; Sat,  2 Jan 2027 17:32:26 +0000 (UTC)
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
	s=k20260515; t=1798911147;
	bh=rks9kaAhR5uof5wo4ldw320gCbEP4gumgihnxGY7V3c=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=k1sEcfY636PJbjw8sw7F+WO34qiah+9IAPEIdYPge5Qm7h25j81nTEEE5QS9pMCKC
	 5Wjk/sHLNaMLrU/xhy30SnBJjprD1eYQvPy5vFNT/fVvoCyR7dFoIGRQ7krpxkOcM8
	 vTND/aOV6o3SJ2bLbK7Rm/EjTBBfwTFYSbySlX3O3oVg7CGVX0ZMdSJjnHiNfN4bUV
	 HKl8hj8DrXfpqhObZ+ag1Zf+0XnOYNhS8osNMU5YSXhPKWZdy4mBnmLGJHz9nYzDLT
	 ql1IfQ1vdTzxxNgcT8ZlK+Xe3mDdj8YmtXs2PUVCJ70UxXZh9Ur97XQzV5bhBShrWD
	 TNXBCz5i2kbSQ==
Subject: Re: [GIT PULL] xen: branch for v7.5-rc1 2nd batch
From: pr-tracker-bot@kernel.org
In-Reply-To: <20270101065340.361769-1-jgross@suse.com>
References: <20270101065340.361769-1-jgross@suse.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20270101065340.361769-1-jgross@suse.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1a-tag
X-PR-Tracked-Commit-Id: 937f44def44a11fe79880dffaf2e2f88011178a1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: dc3fb804880b89d8480321da07ef2f187faf484c
Message-Id: <179891114544.819826.17049128201231236843.pr-tracker-bot@kernel.org>
Date: Sat, 02 Jan 2027 17:32:25 +0000
To: Juergen Gross <jgross@suse.com>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org, sstabellini@kernel.org
X-purgate-ID: tlsNG-16d1c6/1798911148-FEB50099-D3DF7452/0/0
X-purgate-type: clean
X-purgate-size: 364
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Fri,  1 Jan 2027 07:53:40 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1a-tag

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/dc3fb804880b89d8480321da07ef2f187faf484c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

