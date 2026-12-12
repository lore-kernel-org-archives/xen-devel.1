Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAD8606A325
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXClpIus
Received: from list by lists.xenproject.org with outflank-mailman.1527388.1712015 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcVOD-0005Gl-DZ; Sat, 12 Dec 2026 22:16:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527388.1712015; Sat, 12 Dec 2026 22:16:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcVOD-0005Gd-Ah; Sat, 12 Dec 2026 22:16:25 +0000
Received: by outflank-mailman (input) for mailman id 1527388;
 Sat, 12 Dec 2026 22:16:24 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <netdev-bot+sashiko@kernel.org>) id 1xcVOB-0005G8-UH
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 22:16:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcVOB-00AVVZ-B9
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 23:16:23 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <netdev-bot+sashiko@kernel.org>)
 id 6b1dc79e-8faa-0a2a0a5109dd-0a2a4504d7bc-18
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 23:16:23 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <netdev-bot+sashiko@kernel.org>)
 id 6b1dc7b5-b57f-0a2a45040019-aceafc1fdbe0-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 23:16:22 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C870843B19;
 Sat, 12 Dec 2026 22:16:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F02221F01562;
 Sat, 12 Dec 2026 22:16:19 +0000 (UTC)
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
	s=k20260515; t=1797113780;
	bh=HUmLGelxH+Okq//sAckY0RzkEUSHncZ9NFMUP28SzUc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AXClpIus0YV/o0qWmlNXi/WKTENV4qvv8rF3CWatd8h2rpahPq2wXmEC2+Jf4SpCM
	 b77C37dU/iw4Yu/WayKWeh5PqUANin5Th59VEhA8EfyY6ZzsDY6gVybjCkOO8T9D5S
	 q/ivzf9oyrYBniFjmgOEFjenHLR6r+1aUSPCX0IOXaMEbkkA91JhMA3hbBz0NINS0k
	 6hFQsyZrd7QNKWVjv2uSfF2pyponKWZJ2dByIlEi/iKdZJnzJ/US2Rm1jAyZvGdKjm
	 7svVJ0WNfijJ3n46aqt+LvQZKGJecvi49b6FwvtR8CXkCw8RtpATIxlKZ7ywJhPy6a
	 qeCJ8TQlmFGGw==
Subject: Re: [PATCH net 1/2] xen-netfront: don't free a TX skb whose grant is
 still in use
From: netdev-bot+sashiko@kernel.org
To: oss.patchbox@gmail.com
Cc: jgross@suse.com, sstabellini@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 oleksandr_tyshchenko@epam.com, jbeulich@suse.com,
 xen-devel@lists.xenproject.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 22:16:19 +0000
Message-ID: <179711377943.3136.9172276485543231459@kernel.org>
In-Reply-To: <20261211213852.642577-5-oss.patchbox@gmail.com>
References: <20261211213852.642577-5-oss.patchbox@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-purgate-ID: tlsNG-ebf023/1797113783-C16D2B50-6BD8976A/0/0
X-purgate-type: clean
X-purgate-size: 5860
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In xennet_release_tx_bufs() (drivers/net/xen-netfront.c), when
  gnttab_try_end_foreign_access() fails because the backend still has a…
- [Low] xen-netfront: grant_tx_page becomes write-only dead code

--

xen-netfront: don't free a TX skb whose grant is still in use

This patch changes xennet_release_tx_bufs() so that it ends each TX grant
with gnttab_try_end_foreign_access() before freeing the skb. Before, it took
a page reference and passed the page to gnttab_end_foreign_access(). If the
backend still has the grant mapped, the skb is now leaked instead of freed,
because the skb head is usually slab memory that get_page() cannot pin.

> diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
> index b82b3bdb2fb31..18e71ffc41936 100644
> --- a/drivers/net/xen-netfront.c
> +++ b/drivers/net/xen-netfront.c
> @@ -1442,13 +1442,18 @@ static void xennet_release_tx_bufs(struct netfront_queue *queue)
>  
>  		skb = queue->tx_skbs[i];
>  		queue->tx_skbs[i] = NULL;
> -		get_page(queue->grant_tx_page[i]);
> -		gnttab_end_foreign_access(queue->grant_tx_ref[i],
> -					  queue->grant_tx_page[i]);
> +		/*
> +		 * The skb head is usually slab memory, which get_page() cannot
> +		 * pin, so leak the skb if the backend still uses the grant.
> +		 */
> +		if (gnttab_try_end_foreign_access(queue->grant_tx_ref[i]))
> +			dev_kfree_skb_irq(skb);
> +		else
> +			dev_alert_once(&queue->info->netdev->dev,
> +				       "Grant still in use by backend domain, leaking skb\n");
>  		queue->grant_tx_page[i] = NULL;
>  		queue->grant_tx_ref[i] = INVALID_GRANT_REF;

[Severity: Low]
With get_page() and gnttab_end_foreign_access() gone, does anything
still read queue->grant_tx_page[]? As far as I can tell those two calls
were its only readers, added by cefe0078eea5. Nothing reads the array
after the follow-up patch in this series either.

That leaves the array and every store into it write-only:

  - grant_tx_page[NET_TX_RING_SIZE] in struct netfront_queue, which is
    2 KiB per queue on 64-bit
  - the store in xennet_tx_setup_grant() for every TX slot
  - the clear in xennet_tx_buf_gc() for every TX completion
  - the clears in xennet_init_queue() and here in
    xennet_release_tx_bufs()

The info->page assignment in xennet_make_txreqs() looks like it was
only there to feed the xennet_tx_setup_grant() store, so it may be
unnecessary now too.

Nothing breaks because of this. Should the array and these stores be
removed in this series, though? Or is a later change going to need
them again? If they are being kept on purpose, could the commit message
say so?

[Severity: Medium]

What happens to the grant reference when gnttab_try_end_foreign_access()
fails here? Overwriting queue->grant_tx_ref[i] with INVALID_GRANT_REF looks
like it throws away the only record of it.

Before this patch, a failure went through gnttab_end_foreign_access() into
gnttab_add_deferred(), and gnttab_handle_deferred() retried about once a
second:

drivers/xen/grant-table.c:gnttab_handle_deferred() {
    ...
		if (_gnttab_end_foreign_access_ref(entry->ref)) {
			...
			put_free_entry(entry->ref);
			...
			put_page(entry->page);
    ...
}

Now nothing retries the ref. It was claimed from gref_tx_head, so
gnttab_free_grant_references(queue->gref_tx_head) in
xennet_disconnect_backend() won't return it either.

With grant table v1, gnttab_end_foreign_access_ref_v1() returns 0 and leaves
the flags alone when GTF_reading or GTF_writing is set:

	flags = *pflags;
	do {
		if (flags & (GTF_reading|GTF_writing))
			return 0;
	} while (!sync_try_cmpxchg(pflags, &flags, 0));

Does that leave GTF_permit_access set on the entry for good? If so, the
backend could map the frame again even after it has unmapped it.

Does this also leak the whole skb when the busy slot only grants a frag
page? Each slot holds its own skb reference from skb_get() in
xennet_make_one_txreq(), so one stuck slot keeps alive:

  - the head
  - all frag pages
  - skb->sk through sk_wmem_alloc, which also pins the socket and its netns

Frag pages are refcounted, so the old get_page() plus deferral handled
those slots correctly and eventually freed everything.

A backend that is only slow to unmap is affected too. The deferred timer
used to clean that up. Now it looks like a permanent leak of up to
NET_TX_RING_SIZE refs and skbs per queue on each disconnect.

The follow-up commit "xen-netfront: keep the TX slot until its grant has
been ended" sends more slots down this path. Slots whose grant failed in
xennet_tx_buf_gc() now stay populated and end up here. The leak is still
there at the end of the series.

gnttab_end_foreign_access(ref, NULL) is not a drop-in fix. With a NULL page,
gnttab_add_deferred() calls get_page() on pfn_to_page(gfn), which is the
slab page again.

Would one of these work instead?

  - defer the end-access while holding the skb rather than a page reference
  - keep get_page() plus deferral for frag slots, and leak only the
    slab-backed head slot

The commit message says the skb is leaked. Should it also say that grant
entries are no longer revoked or reclaimed on disconnect?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211213852.642577-4-oss.patchbox%40gmail.com

