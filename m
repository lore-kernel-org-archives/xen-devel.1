Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9384606A336
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzJjMUF4
Received: from list by lists.xenproject.org with outflank-mailman.1545477.1720454 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg6zW-00021D-Nk; Tue, 22 Dec 2026 21:01:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545477.1720454; Tue, 22 Dec 2026 21:01:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg6zW-000212-Iz; Tue, 22 Dec 2026 21:01:50 +0000
Received: by outflank-mailman (input) for mailman id 1545477;
 Tue, 22 Dec 2026 21:01:48 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kuba@kernel.org>) id 1xg6zU-00020w-Jb
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 21:01:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg6zT-00E5Yu-8G
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:01:47 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kuba@kernel.org>)
 id 6b2ae523-e002-0a2a0a5209dd-0a2a450cb062-24
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:01:47 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kuba@kernel.org>)
 id 6b2ae539-f479-0a2a450c0019-aceafc1f858c-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:01:46 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AAADC410BE;
 Tue, 22 Dec 2026 21:01:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BBEE1F000DA;
 Tue, 22 Dec 2026 21:01:44 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:Cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973304;
	bh=xZIDtdSwAWbiozCbRQ6ZEk5a0ds8BfHVwaVvLVOBUzI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mzJjMUF4Uc83qN/RD0uHoCBhnXYV583X8oDIBHEVts+qvg+NHdB+anvSLtq6ccipR
	 zseiAIbhN+W6A9dMEZ/5wGbwzPe4PLhHuRS8dWah8cZGn22RnESZvwYdC67TUbbhNt
	 eIuLHKmXPQZ6yYA6QXoMu4NLTgeoffG82nTIpBeRSi84QzEotMfOkZTWk4xVUMmAU0
	 qM4r6pj35txObTZ9n9F8W+HTnPdw+jZAvg9N5IenmX8v7xjqo3iF1hgRAub8fi6s+A
	 +NanFXX1vjSBZ4ksjskHCG0ZKJ2eEYgyllkEqX70xqX39uY+wgTAZGElh7NruQCcg4
	 VIGCxQKfHxmGA==
Date: Tue, 22 Dec 2026 13:01:43 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Juergen Gross <jgross@suse.com>
Cc: Yuho Choi <oss.patchbox@gmail.com>, Stefano Stabellini
 <sstabellini@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Oleksandr Tyshchenko
 <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>,
 xen-devel@lists.xenproject.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] xen-netfront: release TX grants safely on
 disconnect
Message-ID: <20261222130143.47a6c10f@kernel.org>
In-Reply-To: <20261211213852.642577-4-oss.patchbox@gmail.com>
References: <20261211213852.642577-4-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1797973307-014C7A5B-0DB794F5/0/0
X-purgate-type: clean
X-purgate-size: 732
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 21:38:30 +0000 Yuho Choi wrote:
> Two fixes for TX slots whose grant the backend still uses.
> 
> Patch 1 makes xennet_release_tx_bufs() free a TX skb only after its
> grant has been ended. The skb head is usually slab memory, which
> get_page() cannot pin, so today the head can be freed while the backend
> still maps it, and get_page() warns about it since v6.14.
> 
> Patch 2 keeps a TX slot in place when xennet_tx_buf_gc() fails to end
> its grant, so that the disconnect path can still release it instead of
> losing track of the skb. It relies on patch 1.

Juergen, these needs your eyes even tho they are tagged for net.
Please take them via your tree if they look good.
-- 
pw-bot: nap

