Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D568D606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 05:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT0mqLSR
Received: from list by lists.xenproject.org with outflank-mailman.1518930.1707461 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbA6g-0004W3-HK; Wed, 09 Dec 2026 05:20:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518930.1707461; Wed, 09 Dec 2026 05:20:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbA6g-0004Vw-Em; Wed, 09 Dec 2026 05:20:46 +0000
Received: by outflank-mailman (input) for mailman id 1518930;
 Wed, 09 Dec 2026 05:20:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 1xbA6f-0004Vq-8K
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 05:20:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbA6e-000uW3-9C
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 06:20:44 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b18e529-2eae-0a2a0a5409dd-0a2a450aa008-16
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:20:44 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <patchwork-bot+netdevbpf@kernel.org>)
 id 6b18e52a-f2d2-0a2a450a0019-aceafc1fa18c-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:20:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0747A454A3;
 Wed,  9 Dec 2026 05:20:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02451F00A11;
 Wed,  9 Dec 2026 05:20:41 +0000 (UTC)
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3D1F3808236; Wed,  9 Dec 2026 05:20:41 +0000 (UTC)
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
	s=k20260515; t=1796793641;
	bh=6uLW1zKjh2mGt2YKZ5rnn8xC+/r3vDdIbNYtyZXoHxs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QT0mqLSRrZ4ZYEp2nVQPP0EoE1jAQ5sMrnfxhkHeCnrV4PAFCVo0c2ExtfH22a3qP
	 Do/Thm0htsJj/LUXKLD9G4Ybo8FP3ItvrL3m8qrCm04aHgjixB4E4Pg0Oe8F9r1kZ7
	 Dsq0ApEEROCnpuA2NcQjdWVoFh5lZkL167oarvCot1jrC5opfhjp6l2jXtyZbjSSmd
	 EnsN1iJNWZMzUVdlBPbpZd5AWdziobtPhEKLCecfzJIaIIICr2BwGsYhoirkf9tbs7
	 hF2nqBMC0I2vocm2uU5HjA0BzPUpOXcx9YRYcqffqQoF2mIGHScccSVGlqrz2O6Rcd
	 2AHlIXoiZGc8A==
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] xen-netback: size the queue name for multi-digit
 ids
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679364039.1636849.15906840180474779768.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:40 +0000
References: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
In-Reply-To: <20261202044203.292-1-chenaibing@cmss.chinamobile.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: wei.liu@kernel.org, paul@xen.org, xen-devel@lists.xenproject.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-purgate-ID: tlsNG-4011c0/1796793644-51CC3CFC-01F67F5E/0/0
X-purgate-type: clean
X-purgate-size: 923
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 12:42:03 +0800 you wrote:
> xenvif_connect() names each queue with
> 
> 	snprintf(queue->name, sizeof(queue->name), "%s-q%u",
> 		 be->vif->dev->name, queue->id);
> 
> QUEUE_NAME_SIZE is IFNAMSIZ + 5, which has room for a three digit queue
> id.  The interface name can be 15 characters and %u can print ten
> digits, so the format can produce 28 bytes including the terminator into
> a 21 byte buffer.  gcc notices this in a W=1 build, and CONFIG_WERROR
> turns it into a build failure:
> 
> [...]

Here is the summary with links:
  - [net-next] xen-netback: size the queue name for multi-digit ids
    https://git.kernel.org/netdev/net-next/c/e0684dc62b4e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



