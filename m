Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842E3606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOb8sz8e
Received: from list by lists.xenproject.org with outflank-mailman.1552797.1724250 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizDX-0005fN-Qt; Wed, 30 Dec 2026 19:20:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552797.1724250; Wed, 30 Dec 2026 19:20:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizDX-0005fD-NF; Wed, 30 Dec 2026 19:20:11 +0000
Received: by outflank-mailman (input) for mailman id 1552797;
 Wed, 30 Dec 2026 19:20:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 1xizDW-0005eb-8l
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 19:20:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizDV-000KDw-Lu
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:20:09 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b355902-e002-0a2a0a5209dd-0a2a45099826-36
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:20:09 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b355968-be1a-0a2a45090019-ac6904febd4e-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:20:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C7A76619DF;
 Wed, 30 Dec 2026 19:20:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9CE1F000E4;
 Wed, 30 Dec 2026 19:20:07 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 79C94380820F; Wed, 30 Dec 2026 19:20:07 +0000 (UTC)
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
	s=k20260515; t=1798658407;
	bh=a8vm7ysTjjLPdEnJNL8In2tAwCmopBQ3hff6NpqPJHU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WOb8sz8eE/rrp/AzZtcP1IBsYYlQCMjRZrkiQw908zv9WadU20ViiKjZWtqZtZUVh
	 F33okjt6gs4QRyiVFfywOEWu19xmUtvx6+iS3mnxILrWmraY5xtcBXS/ICyaO0557b
	 evppADLoUHltQKDu6q6iQv2VaJjrsXqBDkY8RnYqoUclPPugJHXVqvcY3dxuYBTQGC
	 j7INxu8xdNPOfzQWXREw+E70+GklJgb/4eyemsjm+Gd1lTQzxFgL0aRVZPZMqmKakw
	 n5G/cJrp5y3yrDVcuxgF1m4wfJvnaysANvASOZ+YpL7FWX8WKDK/84YPKwwvBvpDIE
	 kb2M5AE9QfkBQ==
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v4 1/2] net: bound IPv6 checksum extension-header
 walks
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865840603.3642763.13318648738353060557.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:20:06 +0000
References: <20261225103919.2552792-1-shawnq1@163.com>
In-Reply-To: <20261225103919.2552792-1-shawnq1@163.com>
To: Shawn Shao <shawnq1@163.com>
Cc: netdev@vger.kernel.org, chunjie.zhu@citrix.com, xuanqiang.luo@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, xen-devel@lists.xenproject.org
X-purgate-ID: tlsNG-bad1c0/1798658409-BC4CB034-BB5DE30A/0/0
X-purgate-type: clean
X-purgate-size: 865
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 25 Dec 2026 10:39:19 +0000 you wrote:
> A code review found that skb_checksum_setup_ipv6() did not bound its
> extension-header walk. A nonlinear skb with a long chain can cause repeated
> pull-tail work before the packet is rejected.
> 
> Keep the walk within IP6_MAX_EXT_HDRS_CNT. The existing -EPROTO path
> rejects a chain that does not reach a transport header.
> 
> [...]

Here is the summary with links:
  - [net,v4,1/2] net: bound IPv6 checksum extension-header walks
    https://git.kernel.org/netdev/net/c/9b1ed5751a0a
  - [net,v4,2/2] net: test IPv6 checksum extension-header limit
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



