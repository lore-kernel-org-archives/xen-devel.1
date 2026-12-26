Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAA0606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBSglFt6
Received: from list by lists.xenproject.org with outflank-mailman.1550990.1723098 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhXmP-00050B-WB; Sat, 26 Dec 2026 19:50:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1550990.1723098; Sat, 26 Dec 2026 19:50:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhXmP-000500-RV; Sat, 26 Dec 2026 19:50:13 +0000
Received: by outflank-mailman (input) for mailman id 1550990;
 Sat, 26 Dec 2026 19:50:12 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 1xhXmO-0004zu-LG
 for xen-devel@lists.xenproject.org; Sat, 26 Dec 2026 19:50:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhXmN-0002iI-Mj
 for xen-devel@lists.xenproject.org; Sat, 26 Dec 2026 20:50:11 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b301971-8faa-0a2a0a5109dd-0a2a4507e6d4-48
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 20:50:11 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b301a71-b4ea-0a2a45070019-aceafc1fed2a-3
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 20:50:11 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E323B408C9;
 Sat, 26 Dec 2026 19:50:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17551F000D9;
 Sat, 26 Dec 2026 19:50:08 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 B6C7139253DF; Sat, 26 Dec 2026 19:50:08 +0000 (UTC)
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
	s=k20260515; t=1798314608;
	bh=Bz37bnPReA4szoi/SDmQPXqLPRwzIFjpLI0sMSzJIFs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kBSglFt6LiCeQR3ca8+9X6tSQk/to1s+bRjG0dUK8e0NsPbSQCh8YB7jUVxouhNVY
	 s0GZDHWgGXh59U6GFQP4DUkmBHWffvxuUayyTMxGLYkoR3JSgCeR2K7IHdQKzecqfq
	 dQqTcr4oCZfwv7u5rB4hz2jxLL3Qh0764OHmeqaYy/eT/ziX9qV4C7buvBLzN84jvI
	 JvlRCTsK0Oj7N0VSbuBjDAtMh78HCu8dZaRYJHXKBqUgt92a4c47+aANm0Eg11ojx/
	 Bn9XRiKc2z86grHfcRYzwHhsgdV1RSGvs5voX5qvGxbEZk61U2idd3Sd0l3j6uRGbJ
	 aGmYyroaXpqIQ==
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831460754.1012555.16917491831878854372.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:50:07 +0000
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>
To: Chunjie Zhu <chunjie.zhu@citrix.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 xen-devel@lists.xenproject.org, jgross@suse.com, jbeulich@aol.com,
 sstabellini@kernel.org, wei.liu@kernel.org, paul@xen.org,
 linux-kernel@vger.kernel.org
X-purgate-ID: tlsNG-ef75cf/1798314611-A70DDAE4-0AD2A821/0/0
X-purgate-type: clean
X-purgate-size: 728
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 15:29:18 +0800 you wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Wei Liu and Paul Durrant are listed as maintainers of the Xen network
> backend driver, but neither of them is active on it any more:
> 
> - Wei Liu confirmed by private email that he no longer works on
>   xen-netback and agreed to be removed.
> 
> [...]

Here is the summary with links:
  - [net,v2] MAINTAINERS: xen-netback: update maintainers
    https://git.kernel.org/netdev/net/c/4fce9bc1ad26

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



