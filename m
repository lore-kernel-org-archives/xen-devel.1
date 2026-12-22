Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090D5606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4bPfU4K
Received: from list by lists.xenproject.org with outflank-mailman.1545502.1720498 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7Pn-00075o-Ip; Tue, 22 Dec 2026 21:28:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545502.1720498; Tue, 22 Dec 2026 21:28:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7Pn-00075g-Fn; Tue, 22 Dec 2026 21:28:59 +0000
Received: by outflank-mailman (input) for mailman id 1545502;
 Tue, 22 Dec 2026 21:28:58 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg7Pm-00074W-20
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 21:28:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg7Pk-00ALQ2-Q8
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:28:56 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2aeb4d-bab6-0a2a0a5309dd-0a2a4502981a-42
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:28:56 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2aeb97-4900-0a2a45020019-aceafc1fe020-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:28:56 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B366C40D6D;
 Tue, 22 Dec 2026 21:28:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96A2F1F000D9;
 Tue, 22 Dec 2026 21:28:53 +0000 (UTC)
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
	s=k20260515; t=1797974934;
	bh=OzL9mh0liDYcnbAg3/1hCtsXStrhQ7mYcgF5PdobPS8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=D4bPfU4KewBUzF/sS6e3dbgMtTM6PCTHYj6RJmXZV6o7DnmiCdj44Z5wxV+KK8H/p
	 IVHtQHahsZoYzIgSd/8sOzG3k4VOtJLJDJTd+iwXIlJchQx2NASCYLRQIaCkYBSAdi
	 3U4rnr1p+dwjAX8aJNqvwcw0f41nd/Nl8DAjUysXKhMr3b9gsI8/Yqkr+kvizR4fM1
	 sPxW+6eOaFZX8VhLj+2/7z9skZ2x9Wd9t3NUXB1jPp5GTBSLTx/lXFgMa76AC/lYkp
	 s9cBu1XxpZ+2q6osvQg/bWIAXDrTxHlrO+YFmxXgIM+TT+kilVhKtNxlFy/V8OEA+U
	 W7KPO92q3KQFQ==
Date: Tue, 22 Dec 2026 13:28:52 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/2] xen/arm: vgic: set nr_spis after allocating
 dist->spis
In-Reply-To: <20261221235247.136638-3-mykola_kvach@epam.com>
Message-ID: <bad12011-2855-4933-0e9e-4924a05bdf12@kernel.org>
References: <20261221235247.136638-1-mykola_kvach@epam.com> <20261221235247.136638-3-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797974936-F992F6C6-205B3EE9/0/0
X-purgate-type: clean
X-purgate-size: 1432
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Mykola Kvach wrote:
> When domain_vgic_init() fails, arch_domain_destroy() still calls
> domain_vgic_free().
> 
> In the new vGIC, dist->nr_spis is set before dist->spis is allocated.
> If this allocation fails, domain_vgic_free() loops over dist->nr_spis
> and dereferences a NULL pointer when reading irq->hw.
> 
> Set dist->nr_spis only after dist->spis is allocated.
> 
> Fixes: a37363599007 ("ARM: new VGIC: vgic-init: implement vgic_init")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
>  xen/arch/arm/vgic/vgic-init.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/vgic/vgic-init.c b/xen/arch/arm/vgic/vgic-init.c
> index 4eb49d9224..628aa05982 100644
> --- a/xen/arch/arm/vgic/vgic-init.c
> +++ b/xen/arch/arm/vgic/vgic-init.c
> @@ -139,11 +139,12 @@ int domain_vgic_init(struct domain *d, unsigned int nr_spis)
>      if ( nr_spis > (1020 - NR_LOCAL_IRQS) )
>          return -EINVAL;
>  
> -    dist->nr_spis = nr_spis;
>      dist->spis = xzalloc_array(struct vgic_irq, nr_spis);
>      if ( !dist->spis )
>          return  -ENOMEM;
>  
> +    dist->nr_spis = nr_spis;
> +
>      /*
>       * In the following code we do not take the irq struct lock since
>       * no other action on irq structs can happen while the VGIC is
> -- 
> 2.53.0
> 

