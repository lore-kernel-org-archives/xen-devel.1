Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A5A606A32C
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVsKRHbO
Received: from list by lists.xenproject.org with outflank-mailman.1511977.1704293 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ3bm-0004ib-RT; Thu, 03 Dec 2026 10:00:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511977.1704293; Thu, 03 Dec 2026 10:00:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ3bm-0004iU-Om; Thu, 03 Dec 2026 10:00:10 +0000
Received: by outflank-mailman (input) for mailman id 1511977;
 Thu, 03 Dec 2026 10:00:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 1xZ3bl-0004iO-HE
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:00:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ3bk-001J68-Cw
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:00:08 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b113d98-8faa-0a2a0a5109dd-0a2a4502db3e-44
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:00:08 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b113da6-4900-0a2a45020019-aceafc1fd87c-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:00:08 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E6AD840A81;
 Thu,  3 Dec 2026 10:00:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDCF81F000C1;
 Thu,  3 Dec 2026 10:00:05 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 AE7C03808236; Thu,  3 Dec 2026 10:00:05 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Subject:From:Date:References:In-Reply-To:To:Cc"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292005;
	bh=dqsmS/WZ0q+auiKPjiWdWRQBYFygvA5MW5jV8cfWuP0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VVsKRHbOTROd2LghdZZX0HWwDcmt6PgPtI381WHnLfSZ0OoI/d4gqbOaSz9E8oJGC
	 gdbnz9p1K1EZiTALNx+FPXsumpUXslYwfC4/5kPbex1psWcZTROJcN45WQUKbhtp1s
	 jM9zGGKPndiEqZkdBIdhkOW76vP+ppv61HGIqUejiK0A0+tb3g0xirPZsba2+7JroK
	 lq74uWOrJp7Z6w5Ne8sAV2moQGbBFpKvrQaLNND7jSH5DSCcyjXVkAHHBrEuYDlfeT
	 SieKJkU6WLqbcjWWp6ySNB2WCRTsQqJ8jmUaSuAKLyJSewjCbDshegEMpBGEbOxfs1
	 oV3abG75Dv9yA==
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] xen-netfront: unwind created queues when page_pool
 creation fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179629200424.2495538.12584496318238936967.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 10:00:04 +0000
References: <20261125111129.3109095-1-mark.syms@citrix.com>
In-Reply-To: <20261125111129.3109095-1-mark.syms@citrix.com>
To: Mark Syms <mark.syms@citrix.com>
Cc: jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hawk@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me,
 netdev@vger.kernel.org, xen-devel@lists.xenproject.org, bpf@vger.kernel.org,
 stable@vger.kernel.org
X-purgate-ID: tlsNG-720697/1796292008-F29966C6-C73D6D5A/0/0
X-purgate-type: clean
X-purgate-size: 1014
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 25 Nov 2026 11:11:29 +0000 you wrote:
> If xennet_create_page_pool() fails for any queue after the first,
> xennet_create_queues() returns without undoing the queues it has
> already set up, and talk_to_netback() then frees info->queues. The
> NAPI instances of those queues stay on the netdev's napi_list,
> pointing into the freed array, and their page pools, XDP rxq
> registrations and grant references leak, as do the grant references
> of the queue that failed. Reaching this needs an allocation failure
> in page_pool_create() or the XDP rxq registration during connect or
> resume.
> 
> [...]

Here is the summary with links:
  - [net] xen-netfront: unwind created queues when page_pool creation fails
    https://git.kernel.org/netdev/net-next/c/21e3bc509753

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



