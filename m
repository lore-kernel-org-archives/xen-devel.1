Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3328C606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyYhH20z
Received: from list by lists.xenproject.org with outflank-mailman.1545500.1720490 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7Pb-0006nI-9c; Tue, 22 Dec 2026 21:28:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545500.1720490; Tue, 22 Dec 2026 21:28:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7Pb-0006nB-5j; Tue, 22 Dec 2026 21:28:47 +0000
Received: by outflank-mailman (input) for mailman id 1545500;
 Tue, 22 Dec 2026 21:28:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg7PZ-0006n5-TE
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 21:28:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg7PZ-0082ku-26
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:28:45 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2aeb7f-e002-0a2a0a5209dd-0a2a450b924a-12
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:28:45 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2aeb8b-b7e8-0a2a450b0019-ac6904feae06-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:28:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3B91962343;
 Tue, 22 Dec 2026 21:28:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53171F000D9;
 Tue, 22 Dec 2026 21:28:41 +0000 (UTC)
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
	s=k20260515; t=1797974922;
	bh=pP/llEfO9FWqkZ8NULUl3hGCoXJ5jK0u29ERQT53PZA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NyYhH20z8aXcvtrSXvFTYhRXkowKTGul0Hqbu53+VVVqMwlW8zIz7mhqEWSoXrmCb
	 csBpYOTkc3nmfhkSAPC2LS8Xy3bdu+pXnWSTwmpm5PZwjuVN+IL2XUCWTaF2HFd8Q2
	 v8F8pSm1zpdRBwuDXnadDnNScZCnD/+/J5ll/RgnLmxEFHrrGhuVGBojVx+dDCZLB0
	 et0PRdbi99eGmJlFOpT6q+deWVYnljJWHMEcnjBr6R70K0KSbe8mULRSixrMeqKjCk
	 H283Tl9qkWUeQB+tlAAxrxIoeig7W8t8qwPuKU/T5Py7aqqq0DE++DYVgLeVJI+DCK
	 T5Vr+kAav0hQA==
Date: Tue, 22 Dec 2026 13:28:40 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 1/2] xen/arm: vgic: check pending_irqs before releasing
 SPIs
In-Reply-To: <20261221235247.136638-2-mykola_kvach@epam.com>
Message-ID: <15160212-bb72-5722-8e8e-55ac8954e385@kernel.org>
References: <20261221235247.136638-1-mykola_kvach@epam.com> <20261221235247.136638-2-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797974925-1A4DB9EA-076DC5FF/0/0
X-purgate-type: clean
X-purgate-size: 1488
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
> In the classic vGIC, nr_spis (and nr_espis) are set before
> shared_irqs and pending_irqs are allocated. If either allocation
> fails, pending_irqs is NULL, and domain_vgic_free() dereferences
> a NULL pointer when reading p->desc.
> 
> Check that pending_irqs is not NULL before running the SPI loop.
> Still run the rest of domain_vgic_free() to free other memory.
> 
> Fixes: 28e8ad25bb3d ("xen/arm: Release IRQ routed to a domain when it's destroying")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
>  xen/arch/arm/vgic.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/xen/arch/arm/vgic.c b/xen/arch/arm/vgic.c
> index b15ce32abd..3cb6e90d4f 100644
> --- a/xen/arch/arm/vgic.c
> +++ b/xen/arch/arm/vgic.c
> @@ -380,6 +380,9 @@ void domain_vgic_free(struct domain *d)
>      int i;
>      int ret;
>  
> +    if ( !d->arch.vgic.pending_irqs )
> +        goto out;
> +
>      for ( i = NR_LOCAL_IRQS; i < vgic_num_alloc_irqs(d); i++ )
>      {
>          struct pending_irq *p;
> @@ -396,6 +399,7 @@ void domain_vgic_free(struct domain *d)
>          }
>      }
>  
> + out:
>      if ( d->arch.vgic.handler )
>          d->arch.vgic.handler->domain_free(d);
>      xfree(d->arch.vgic.shared_irqs);
> -- 
> 2.53.0
> 

