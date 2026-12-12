Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D05606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETPZd3fo
Received: from list by lists.xenproject.org with outflank-mailman.1527389.1712020 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcVOD-0005Iv-LI; Sat, 12 Dec 2026 22:16:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527389.1712020; Sat, 12 Dec 2026 22:16:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcVOD-0005In-He; Sat, 12 Dec 2026 22:16:25 +0000
Received: by outflank-mailman (input) for mailman id 1527389;
 Sat, 12 Dec 2026 22:16:24 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <netdev-bot+sashiko@kernel.org>) id 1xcVOC-0005GX-L4
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 22:16:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcVOC-006txF-1z
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 23:16:24 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <netdev-bot+sashiko@kernel.org>)
 id 6b1dc747-bab6-0a2a0a5309dd-0a2a4508e76c-40
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 23:16:24 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <netdev-bot+sashiko@kernel.org>)
 id 6b1dc7b6-f659-0a2a45080019-aceafc1fb516-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 23:16:23 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1D622413AA;
 Sat, 12 Dec 2026 22:16:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D30F1F01564;
 Sat, 12 Dec 2026 22:16:21 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Subject:From:To:Cc:Date:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113782;
	bh=3ARgrBx8lu7Ivj7DGuZeK9Gr0PAa3muc/32RiN2kd70=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ETPZd3foATQtr5fG/R7nmMNJ1gU/EfXgbT8lQM5AUGIUjeNmHmtRWG83NGu8dhrVm
	 E6bajcMWqhvDWMRvAWZWu3/EibhUHWbTkq4krN36+81eV/2evVyPQdT3UxOisJ6sda
	 CLlYtgnjjDozyPXqgIkYnteK3NAoCUvbvRTYn0hTEYW5rdt+xqbiy3/T3IV45Cwdnu
	 8Lc0Kw4kaTdOKxIgoKVUri+2Auj8ZzWr02vCfgZ1bXLy6wWvGBjAWC/Y8mEI1ddT11
	 FAjumrQ3qsRZ6t3ztu536gFA8yeohISDpQIdYhbq5uJi8aQxGOOujTgIbhShGQshNc
	 Uj2qH4YX3tLjA==
Subject: Re: [PATCH net 2/2] xen-netfront: keep the TX slot until its grant
 has been ended
From: netdev-bot+sashiko@kernel.org
To: oss.patchbox@gmail.com
Cc: jgross@suse.com, sstabellini@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 oleksandr_tyshchenko@epam.com, jbeulich@suse.com,
 xen-devel@lists.xenproject.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 22:16:20 +0000
Message-ID: <179711378087.3136.8202390871054407602@kernel.org>
In-Reply-To: <20261211213852.642577-6-oss.patchbox@gmail.com>
References: <20261211213852.642577-6-oss.patchbox@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-purgate-ID: tlsNG-c1860d/1797113784-DFAD487B-A815BD39/0/0
X-purgate-type: clean
X-purgate-size: 3210
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In drivers/net/xen-netfront.c, the patch now leaves a TX slot
  populated in xennet_tx_buf_gc() when gnttab_end_foreign_access_ref()…

--

xen-netfront: keep the TX slot until its grant has been ended

This patch reorders xennet_tx_buf_gc() so that a TX slot's tx_link and
tx_skbs entries are cleared only after gnttab_end_foreign_access_ref()
succeeds. If the grant is still in use, the slot stays populated, and
xennet_release_tx_bufs() can deal with it later at disconnect.

> diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
> index 18e71ffc41936..14fd228b442f7 100644
> --- a/drivers/net/xen-netfront.c
> +++ b/drivers/net/xen-netfront.c
> @@ -429,15 +429,15 @@ static bool xennet_tx_buf_gc(struct netfront_queue *queue)
>  				goto err;
>  			}
>  
> -			queue->tx_link[id] = TX_LINK_NONE;
> -			skb = queue->tx_skbs[id];
> -			queue->tx_skbs[id] = NULL;
>  			if (unlikely(!gnttab_end_foreign_access_ref(
>  				queue->grant_tx_ref[id]))) {
>  				dev_alert(dev,
>  					  "Grant still in use by backend domain\n");
>  				goto err;
>  			}
> +			queue->tx_link[id] = TX_LINK_NONE;
> +			skb = queue->tx_skbs[id];
> +			queue->tx_skbs[id] = NULL;

[Severity: Low]
Should the commit message say that this change depends on the previous
patch, 7ef677bf6671 ("xen-netfront: don't free a TX skb whose grant is
still in use")?

With this reorder, a slot whose grant the backend still holds keeps
tx_skbs[id] set and tx_link[id] == TX_PENDING. That slot then reaches
xennet_release_tx_bufs() on disconnect.

The commit message says the skb can be freed later "or leak it if the
grant is still in use". Only the previous patch adds that behaviour,
through gnttab_try_end_foreign_access().

The two patches have different Fixes: tags (a884daa61a7d here, and
cefe0078eea5 on the previous one). Their hunks don't overlap, so this
patch applies cleanly on its own.

If a stable tree picks up only this patch, the baseline
xennet_release_tx_bufs() would run on that slot:

drivers/net/xen-netfront.c:xennet_release_tx_bufs() {
    ...
		skb = queue->tx_skbs[i];
		queue->tx_skbs[i] = NULL;
		get_page(queue->grant_tx_page[i]);
		gnttab_end_foreign_access(queue->grant_tx_ref[i],
					  queue->grant_tx_page[i]);
		...
		dev_kfree_skb_irq(skb);
    ...
}

Without this patch, such a slot was skipped and leaked. With only this
patch, could the skb head (usually slab memory) be freed and reused
while the backend still has the read-only grant mapped?

Would a stable prerequisite note, or a mention of the previous patch in
the commit message, help prevent a partial backport?

>  			gnttab_release_grant_reference(
>  				&queue->gref_tx_head, queue->grant_tx_ref[id]);
>  			queue->grant_tx_ref[id] = INVALID_GRANT_REF;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211213852.642577-4-oss.patchbox%40gmail.com

