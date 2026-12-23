Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D95A606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrXkooB9
Received: from list by lists.xenproject.org with outflank-mailman.1545902.1721018 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBgF-0004Vf-HC; Wed, 23 Dec 2026 02:02:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545902.1721018; Wed, 23 Dec 2026 02:02:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBgF-0004VY-E1; Wed, 23 Dec 2026 02:02:15 +0000
Received: by outflank-mailman (input) for mailman id 1545902;
 Wed, 23 Dec 2026 02:02:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBgE-0004Ti-8B
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:02:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBgD-00Ats9-51
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:02:13 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2ba2-bab6-0a2a0a5309dd-0a2a4509cee2-6
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:02:12 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2ba3-be1a-0a2a45090019-ac6904fe85e2-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:02:12 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A9C9C60F13;
 Wed, 23 Dec 2026 02:02:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B478A1F000D9;
 Wed, 23 Dec 2026 02:02:09 +0000 (UTC)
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
	s=k20260515; t=1797991331;
	bh=8rzbnrJqgF9EzrM/smVkbwTIH25koFqJnRVXCRFDd+k=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KrXkooB97NqQQKBaD451SppMfDEt89tg2qr+Puz7fC6V8KSAMF6JIenAP+pcuimnD
	 YCEg+ndlazv5kypAwmB1RCOwzgtD6o9U0LNlJcbnpwJkO5BqpBlsg58UoteageoPEa
	 5qET82Xf6kViumLVCeDL4vpc6rNVzPhUSIUCDJoT40+1eRbsFDGRCwyULK0RLRCjVT
	 3DVc8UA9emFelmM6piUuXQQI5ROh9+i1sqfS+22kyfuwHmmM8mLyvsSFaAj6wJjZ0C
	 ZRaEmgcJDNSjm6fJoDo4/zuhdf49AWEDTTt0lcYUmwfLOGAOFaFHBkItVnPfID+5PM
	 jJlAkUvwAJOfw==
Date: Tue, 22 Dec 2026 18:02:08 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
cc: Eric Van Hensbergen <ericvh@kernel.org>, 
    Latchesar Ionkov <lucho@ionkov.net>, 
    Dominique Martinet <asmadeus@codewreck.org>, 
    Christian Schoenebeck <linux_oss@crudebyte.com>, 
    Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, v9fs@lists.linux.dev, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, 
    stable@kernel.org
Subject: Re: [PATCH 2/2] 9p/xen: don't read the grant references back from
 the shared page
In-Reply-To: <20261222085713.34698-2-mohammed.saad.alquraini@gmail.com>
Message-ID: <27a50347-e7fb-9beb-d523-b3097542b8ac@kernel.org>
References: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com> <20261222085713.34698-2-mohammed.saad.alquraini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797991332-BDAC0034-F359B484/0/0
X-purgate-type: clean
X-purgate-size: 3159
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Mohammed Alquraini wrote:
> xen_9pfs_front_alloc_dataring() publishes the grant reference of each
> data page to the backend in the shared intf page, and the frontend
> reads them back from there: xen_9pfs_front_free() and the error path of
> xen_9pfs_front_alloc_dataring() pass intf->ref[] to
> gnttab_end_foreign_access(). The intf page is granted to the backend
> with write access, so a malicious or buggy backend can replace the
> references.
> 
> The frontend then ends grants that it does not own, which can revoke
> access given elsewhere in the guest and put a reference on the grant
> table free list twice. gnttab_end_foreign_access() does not check the
> reference against the size of the grant table, so an out-of-range
> value can make it read and write out of bounds. The data page grants
> whose references were replaced are never ended, but free_pages_exact()
> still frees the pages, so the backend keeps access to them after they
> are returned to the page allocator.
> 
> Keep a private copy of the references in struct xen_9pfs_dataring and
> use it to end the grants and to reset the entries afterwards.
> xen_9pfs_front_init() caps the order at XEN_9PFS_RING_ORDER, so a
> fixed-size array is enough.
> 
> Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
> Cc: stable@kernel.org
> Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  net/9p/trans_xen.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
> index 9c02aab53584..91fc90355c6f 100644
> --- a/net/9p/trans_xen.c
> +++ b/net/9p/trans_xen.c
> @@ -48,6 +48,8 @@ struct xen_9pfs_dataring {
>  	struct xen_9pfs_data data;
>  	wait_queue_head_t wq;
>  	struct work_struct work;
> +	/* intf->ref[] is backend-writable */
> +	grant_ref_t refs[1 << XEN_9PFS_RING_ORDER];
>  };
>  
>  /* One per 9pfs share */
> @@ -304,9 +306,9 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
>  			for (j = 0; j < (1 << ring->ring_order); j++) {
>  				grant_ref_t ref;
>  
> -				ref = ring->intf->ref[j];
> +				ref = ring->refs[j];
>  				gnttab_end_foreign_access(ref, NULL);
> -				ring->intf->ref[j] = INVALID_GRANT_REF;
> +				ring->refs[j] = INVALID_GRANT_REF;
>  			}
>  			free_pages_exact(ring->data.in,
>  					 1UL << (ring->ring_order +
> @@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
>  		if (ret < 0)
>  			goto out;
>  		ring->intf->ref[i] = ret;
> +		ring->refs[i] = ret;
>  	}
>  	ring->intf->ring_order = order;
>  	ring->ring_order = order;
> @@ -400,7 +403,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
>  out:
>  	if (bytes) {
>  		for (i--; i >= 0; i--)
> -			gnttab_end_foreign_access(ring->intf->ref[i], NULL);
> +			gnttab_end_foreign_access(ring->refs[i], NULL);
>  		free_pages_exact(bytes, 1UL << (order + XEN_PAGE_SHIFT));
>  		ring->data.in = NULL;
>  		ring->data.out = NULL;
> -- 
> 2.50.1 (Apple Git-155)
> 

