Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C54606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 20:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5SbvFNV
Received: from list by lists.xenproject.org with outflank-mailman.1542321.1718691 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xf0kt-0005Rd-Hh; Sat, 19 Dec 2026 20:10:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542321.1718691; Sat, 19 Dec 2026 20:10:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xf0kt-0005RW-DX; Sat, 19 Dec 2026 20:10:11 +0000
Received: by outflank-mailman (input) for mailman id 1542321;
 Sat, 19 Dec 2026 20:10:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 1xf0ks-0005RQ-PB
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 20:10:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xf0ks-003xk1-0h
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 21:10:10 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b26e417-bab6-0a2a0a5309dd-0a2a4501b934-48
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 21:10:09 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b26e4a0-5bcc-0a2a45010019-ac6904fea478-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 21:10:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4A8F060CAB;
 Sat, 19 Dec 2026 20:10:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37CD1F000D9;
 Sat, 19 Dec 2026 20:10:07 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 E9D3939D0C9C; Sat, 19 Dec 2026 20:10:07 +0000 (UTC)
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
	s=k20260515; t=1797711008;
	bh=8/K+URN+tkZshfUAdZtIDl++jvw54EEg/B0almKgB0U=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=A5SbvFNVu2Rq73s6gaj3rlNJuqSbrkCcQo4GBXvC+RmlbtJkBCp0ZDCvEQBsCzn77
	 JvzOmrrZne7LUkLcwVLX+iWIB1Qp1COhlECbU3KkJPgfKWilsuXIt14OyRVIcg5jZZ
	 M/q4eeVOL8/ad/3RtShiYGB5PKlTM9Iv8a9/xzDtHj9eLedw6Y51bCAyEc1mTona0J
	 1ORUSTr/aZy6ScdAiXTtZOzg1IQdqldGdyKpkrP5UXFkZnbwvP20jR6LGLaNufkmtO
	 EPmvrGxvwnmCPUjfCqcOYb+PD1/K/8sZEMAatLtyJTrP7sOh92oT2JZZ0rpJx6nVLI
	 nJJnWYTu0xubA==
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] xen-netback: set SKBFL_SHARED_FRAG in
 xenvif_skb_zerocopy_prepare()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771100649.2458928.17162698440835392789.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:10:06 +0000
References: <20261211155652.4156412-1-pointerliu@126.com>
In-Reply-To: <20261211155652.4156412-1-pointerliu@126.com>
To: Zizhen Liu <pointerliu@126.com>
Cc: wei.liu@kernel.org, paul@xen.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jonathan.lemon@gmail.com, xen-devel@lists.xenproject.org,
 netdev@vger.kernel.org
X-purgate-ID: tlsNG-d62444/1797711009-4CF505FD-6E000BF2/0/0
X-purgate-type: clean
X-purgate-size: 1098
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 23:56:52 +0800 you wrote:
> xenvif_skb_zerocopy_prepare() currently sets only SKBFL_ZEROCOPY_ENABLE
> in skb_shinfo(skb)->flags, omitting SKBFL_SHARED_FRAG (unlike every
> other zerocopy producer in the kernel which sets SKBFL_ZEROCOPY_FRAG).
> 
> Netback TX fragments are grant-mapped DomU pages that remain writable by
> the guest while in flight in Dom0. Because skb_has_shared_frag(skb)
> returns false, software checksum paths such as skb_checksum_help() and
> skb_crc32c_csum_help() skip linearizing the skb before computing the L4
> checksum over guest-mutable pages, allowing concurrent guest mutations
> to produce frames with mismatched checksums on egress.
> 
> [...]

Here is the summary with links:
  - [net] xen-netback: set SKBFL_SHARED_FRAG in xenvif_skb_zerocopy_prepare()
    https://git.kernel.org/netdev/net/c/f9586e5537ad

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



