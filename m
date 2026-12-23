Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0B4606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIMgRVF6
Received: from list by lists.xenproject.org with outflank-mailman.1545900.1721008 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBfv-0004BX-A1; Wed, 23 Dec 2026 02:01:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545900.1721008; Wed, 23 Dec 2026 02:01:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBfv-0004BQ-6z; Wed, 23 Dec 2026 02:01:55 +0000
Received: by outflank-mailman (input) for mailman id 1545900;
 Wed, 23 Dec 2026 02:01:53 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBft-0004BI-Hy
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:01:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBfs-0071yM-RU
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:01:52 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2b5d-2eae-0a2a0a5409dd-0a2a4502bba2-38
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:01:52 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2b8f-4900-0a2a45020019-ac6904fea8fc-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:01:52 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B529360F13;
 Wed, 23 Dec 2026 02:01:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26FB1F000D9;
 Wed, 23 Dec 2026 02:01:48 +0000 (UTC)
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
	s=k20260515; t=1797991310;
	bh=yIDq4o9j93iDkCXBqbGXtVtK9N8vsQN2u/Ve+f+Y/5o=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AIMgRVF6Yb/pXa8G21xMAoevSSOz/W3nrIfDRs5wnlSY18YevX4loJzr8Oi3dbS8o
	 woCTudXY03tRMKMK4Bx0gf1AAU31vBqrwJkLeeAKnFwSOCCGcp9x16d6gbVs7+BPU2
	 2T0nu+8s4prlH86QUH4WBT6QijstmxibnENn8XaUg9vQkh54fgJyXvqWQfQw8NTHlw
	 A8x0h6AbcpxuvNkPhllNGqJX4EBAAG6tlGS2j42fCF02nzBkK0LCeLfmHH+UyNTqLY
	 RS0E+rR7D9ma5MphjZpQSWBAe74mvNu6PE/TL8/Ek50UzkxEpjpo68Jml0DuHqOuPe
	 S4nI8OUA17Xyw==
Date: Tue, 22 Dec 2026 18:01:48 -0800 (PST)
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
Subject: Re: [PATCH 1/2] 9p/xen: don't read the ring order back from the
 shared page
In-Reply-To: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
Message-ID: <c834528e-af37-dfd7-b654-163bc180f4c0@kernel.org>
References: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797991312-F91236C6-C53C60B3/0/0
X-purgate-type: clean
X-purgate-size: 3071
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Mohammed Alquraini wrote:
> xen_9pfs_front_alloc_dataring() publishes the data ring order to the
> backend in the shared intf page, and the frontend reads it back from
> there: XEN_9PFS_RING_SIZE() uses it to size and mask the in and out
> rings, and xen_9pfs_front_free() uses it to bound the grant revocation
> loop and to size the free of the data pages. The intf page is granted
> to the backend with write access, so a malicious or buggy backend can
> change the order after the rings have been allocated.
> 
> With a larger order, p9_xen_request() can write and p9_xen_response()
> can read past the end of the data pages, at offsets the backend can
> choose through the ring indexes in the same page. At teardown,
> xen_9pfs_front_free() can read and write past the end of the intf page,
> and free_pages_exact() frees pages beyond the end of the allocation.
> 
> Keep a private copy of the order in struct xen_9pfs_dataring and use it
> instead.
> 
> Fixes: 36f9967531da ("9p/xen: increase XEN_9PFS_RING_ORDER")
> Cc: stable@kernel.org
> Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  net/9p/trans_xen.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
> index 690d941236b6..9c02aab53584 100644
> --- a/net/9p/trans_xen.c
> +++ b/net/9p/trans_xen.c
> @@ -22,7 +22,7 @@
>  
>  #define XEN_9PFS_NUM_RINGS 2
>  #define XEN_9PFS_RING_ORDER 9
> -#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE(ring->intf->ring_order)
> +#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE((ring)->ring_order)
>  
>  struct xen_9pfs_header {
>  	uint32_t size;
> @@ -38,6 +38,8 @@ struct xen_9pfs_dataring {
>  
>  	struct xen_9pfs_data_intf *intf;
>  	grant_ref_t ref;
> +	/* intf->ring_order is backend-writable */
> +	unsigned int ring_order;
>  	int evtchn;
>  	int irq;
>  	/* protect a ring from concurrent accesses */
> @@ -299,7 +301,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
>  		cancel_work_sync(&ring->work);
>  
>  		if (ring->data.in) {
> -			for (j = 0; j < (1 << ring->intf->ring_order); j++) {
> +			for (j = 0; j < (1 << ring->ring_order); j++) {
>  				grant_ref_t ref;
>  
>  				ref = ring->intf->ref[j];
> @@ -307,7 +309,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
>  				ring->intf->ref[j] = INVALID_GRANT_REF;
>  			}
>  			free_pages_exact(ring->data.in,
> -					 1UL << (ring->intf->ring_order +
> +					 1UL << (ring->ring_order +
>  						 XEN_PAGE_SHIFT));
>  			ring->data.in = NULL;
>  			ring->data.out = NULL;
> @@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
>  		ring->intf->ref[i] = ret;
>  	}
>  	ring->intf->ring_order = order;
> +	ring->ring_order = order;
>  	ring->data.in = bytes;
>  	ring->data.out = bytes + XEN_FLEX_RING_SIZE(order);
>  
> -- 
> 2.50.1 (Apple Git-155)
> 

