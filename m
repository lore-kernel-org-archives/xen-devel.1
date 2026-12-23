Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F202606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty/hy0hH
Received: from list by lists.xenproject.org with outflank-mailman.1545925.1721053 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBnG-0006vQ-Su; Wed, 23 Dec 2026 02:09:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545925.1721053; Wed, 23 Dec 2026 02:09:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBnG-0006vJ-Q3; Wed, 23 Dec 2026 02:09:30 +0000
Received: by outflank-mailman (input) for mailman id 1545925;
 Wed, 23 Dec 2026 02:09:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBnF-0006v9-7j
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:09:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBnE-009I1X-L3
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:09:28 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2d04-8faa-0a2a0a5109dd-0a2a4501d958-44
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:09:28 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2d57-5bcc-0a2a45010019-ac6904fec7ea-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:09:28 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2C20761543;
 Wed, 23 Dec 2026 02:09:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B2C11F000D9;
 Wed, 23 Dec 2026 02:09:25 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991766;
	bh=AazEou6Tu4TPnoqM/1gTzTtN0HUMi2O+R+173SKdp9w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Ty/hy0hHqMU7deKOyRVMLIQWTvKQcl3HM5aNiU3tJDihv3nRWmJrkFwzNr+Ld7xto
	 kRwYc0022JzaPCY0tsq/6/0UnN4KrxX/IUyWyd5Kzksu1k/I3hGp3+ThE+7oLa4I39
	 v+PeaCsM0sji0J5GFEW2U2DeSKrHeQoWonqLIOX8JcTSJwJs61ixKd1V2K1fi+PLFQ
	 +bUyHKNXkqSfPXs2BSODc6vX4rhocZp92IaEafPg4+FutFKhOYT6U4Gofc4jG6pXW7
	 OlsEZrdDPkkAzrYatBaqIl+q3v8IwS5lHhBJdNhBSeeDRVXfkNswhKNhpX1YS0bccK
	 YelhzXVDioGxw==
Date: Tue, 22 Dec 2026 18:09:25 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xen/pvcalls: end the ring grants when create_active()
 fails
In-Reply-To: <20261212174841.1056612-2-oss.patchbox@gmail.com>
Message-ID: <a691490b-3bd1-8a32-15db-24368f71a94a@kernel.org>
References: <20261212174841.1056612-2-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797991768-4D95F5FD-87E6255D/0/0
X-purgate-type: clean
X-purgate-size: 2396
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026, Yuho Choi wrote:
> create_active() grants the 16 data pages and the interface page to the
> backend before it sets up the event channel. If that fails, it frees
> only the event channel, and the callers then free the pages with all 17
> grants still active: the refs leak, and the backend can still map the
> pages after they are reused. End the grants as
> pvcalls_front_destroy_active() does.
> 
> Fixes: cb1c7d9bbc87 ("xen/pvcalls: implement connect command")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> An LLM helped me write this patch and the reproduction test, and run
> the test.
> 
> This applies with or without my earlier patch for this file [1].
> 
> Tested on xen/tip for-linus-7.4a 2b66f2cc7532, as an HVM guest under
> QEMU's KVM Xen emulation with a local, test-only pvcalls backend. A test
> module took all free event channels, so pvcalls_front_connect() failed
> in create_active() with -ENOSPC. Two seconds later the backend could map
> 17 refs it had never been given, and wrote into them. Without this patch
> (3/3), page_poison=1 then reported "pagealloc: memory corruption" 10
> times. With it (3/3), no new ref could be mapped and nothing was reported.
> 
> [1] https://lore.kernel.org/r/20261212155943.905304-2-oss.patchbox@gmail.com
> 
>  drivers/xen/pvcalls-front.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
> index 3e7aa807c317..4c2471f6cb00 100644
> --- a/drivers/xen/pvcalls-front.c
> +++ b/drivers/xen/pvcalls-front.c
> @@ -455,6 +455,9 @@ static int create_active(struct sock_mapping *map, evtchn_port_t *evtchn)
>  out_error:
>  	if (*evtchn > 0)
>  		xenbus_free_evtchn(pvcalls_front_dev, *evtchn);
> +	for (i = 0; i < (1 << PVCALLS_RING_ORDER); i++)
> +		gnttab_end_foreign_access(map->active.ring->ref[i], NULL);

ring->ref[] lives in the page shared with the backend, so this trusts
backend-writable data again, which your other patch just stopped doing.
Please use the private copy instead:

  gnttab_end_foreign_access(map->active.data_refs[i], NULL);

with that:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>



> +	gnttab_end_foreign_access(map->active.ref, NULL);
>  	return ret;
>  }
>  
> 
> base-commit: 2b66f2cc753243a6adb3e9a5c038b0fc59ba7ec9
> -- 
> 2.56.1
> 

