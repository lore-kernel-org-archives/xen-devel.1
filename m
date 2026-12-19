Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444E2606A32D
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 02:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEGpNZfS
Received: from list by lists.xenproject.org with outflank-mailman.1541379.1718611 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xejnr-0007el-VS; Sat, 19 Dec 2026 02:04:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541379.1718611; Sat, 19 Dec 2026 02:04:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xejnr-0007ee-Rq; Sat, 19 Dec 2026 02:04:07 +0000
Received: by outflank-mailman (input) for mailman id 1541379;
 Sat, 19 Dec 2026 02:04:07 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xejnr-0007eY-82
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 02:04:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xejnp-00DvjM-6F
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 03:04:05 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25e5dc-bab6-0a2a0a5309dd-0a2a45069322-34
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 03:04:05 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25e613-195a-0a2a45060019-aceafc1f8310-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 03:04:04 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A486941B06;
 Sat, 19 Dec 2026 02:04:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428911F000D9;
 Sat, 19 Dec 2026 02:04:01 +0000 (UTC)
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
	s=k20260515; t=1797645842;
	bh=OHDXukkdAwbJrs5J1/1kkV1mYhTR5JzjpTrH7tWPl1k=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dEGpNZfSP/fQPdF6smPINCre98+Wutk23k5Lvz/UpgfZ4w0CFnlqDSpa9B4jsOXNV
	 asAsU3LCUQy5JcnLTRSvBL7RRUxd6Usw6B6yLS3mLUJw5RrYypbWG3ASSAbXZb0Jkd
	 Ua9hxUXiUawWFABvooHGVan9BVDV4e1dkHD6wY80bbU3wigOuwLxZ+nXQfNE72bgtr
	 HaazQ4sf6t30pwXdM+6HUvQJa/EEzpckF3VhuQY2EfrNYxQd9UhLJEsW8Q46YuAbYR
	 vFVjOAmDLvb1BnZCj7JIaMu0dpKpjtUiuR4wR1yYIabX/G2IQHSoKkA4yuZ/rECsLo
	 PYbEyakYx2cgQ==
Date: Fri, 18 Dec 2026 18:04:00 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Andrey Misiurov <andrey.misyrov@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, 
    stable@vger.kernel.org
Subject: Re: [PATCH] xen/gntdev: don't unlink another thread's map on
 -EFAULT
In-Reply-To: <20261213162841.3746050-1-andrey.misyrov@gmail.com>
Message-ID: <6cad454d-3190-71f2-c87d-d80608477867@kernel.org>
References: <20261213162841.3746050-1-andrey.misyrov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797645844-F460277B-9DFC18FA/0/0
X-purgate-type: clean
X-purgate-size: 2997
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026, Andrey Misiurov wrote:
> Commit 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and
> mmap") drops priv->lock before copy_to_user(). If the copy fails, the
> ioctl re-takes the lock and looks its map up again by index and count.
> 
> The index is not unique over time: gntdev_add_map() hands out the
> first free range. Another thread on the same fd can unmap the new map
> and map another one of the same size, which gets the same index:
> 
>   ioctl thread                        other thread
>   gntdev_add_map()  /* index 0 */
>   mutex_unlock(&priv->lock)
>                                       IOCTL_GNTDEV_UNMAP_GRANT_REF(0)
>                                       IOCTL_GNTDEV_MAP_GRANT_REF
>                                         /* index 0 again */
>   copy_to_user() fails
>   gntdev_find_map_index(0)
>   list_del()  /* other thread's map */
> 
> The other thread's map is gone, and its next unmap of that index
> fails with -ENOENT.
> 
> Hold a reference on the map across copy_to_user(), and on failure
> unlink it only if this map is still on the list.
> 
> Fixes: 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and mmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
> Reproduced in a Xen HVM guest (i3.large) on a Debian 6.1.192 kernel,
> with xen-gntdev built from 6.1.192 plus the stable backport of
> 7620a997e485; the code of gntdev_ioctl_map_grant_ref() is the same as
> in mainline. The op struct sits on a userfaultfd write-protected page,
> so copy_to_user() blocks; meanwhile a second thread does UNMAP(0) and
> MAP(count 1) on the same fd, then the page is made read-only and the
> fault woken, so the copy fails with -EFAULT.
> 
>  drivers/xen/gntdev.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
> index 385ba47..67d0017 100644
> --- a/drivers/xen/gntdev.c
> +++ b/drivers/xen/gntdev.c
> @@ -670,19 +670,25 @@ static long gntdev_ioctl_map_grant_ref(struct gntdev_priv *priv,
>  	mutex_lock(&priv->lock);
>  	gntdev_add_map(priv, map);
>  	op.index = map->index << PAGE_SHIFT;
> +	refcount_inc(&map->users);
>  	mutex_unlock(&priv->lock);
>  
>  	if (copy_to_user(u, &op, sizeof(op)) != 0) {
> +		bool listed;
> +
>  		mutex_lock(&priv->lock);
> -		map = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
> -					    op.count);
> -		if (map)
> +		listed = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
> +					       op.count) == map;
> +		if (listed)
>  			list_del(&map->next);
>  		mutex_unlock(&priv->lock);
> +		if (listed)
> +			gntdev_put_map(priv, map);
>  		gntdev_put_map(priv, map);
>  		return -EFAULT;
>  	}
>  
> +	gntdev_put_map(priv, map);
>  	return 0;
>  }
>  
> 
> base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
> 

