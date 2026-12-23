Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24859606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM7nuUWY
Received: from list by lists.xenproject.org with outflank-mailman.1545732.1720774 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgA19-0000am-CO; Wed, 23 Dec 2026 00:15:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545732.1720774; Wed, 23 Dec 2026 00:15:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgA19-0000ad-9V; Wed, 23 Dec 2026 00:15:43 +0000
Received: by outflank-mailman (input) for mailman id 1545732;
 Wed, 23 Dec 2026 00:15:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgA17-0000aV-IM
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:15:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgA16-0094wp-VM
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:15:40 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b125d-bab6-0a2a0a5309dd-0a2a4507c9c4-46
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:15:40 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b12ab-b4ea-0a2a45070019-aceafc1feb7c-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:15:40 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9526419BE;
 Wed, 23 Dec 2026 00:15:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7851F000D9;
 Wed, 23 Dec 2026 00:15:37 +0000 (UTC)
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
	s=k20260515; t=1797984938;
	bh=I01b5GC7l78oxw9m0gv/pGP6ewxcnR7xl2eb9d5tCwM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=fM7nuUWYjrh6sy1sxrDgYu1Ap6dqbq3Nuhe7u4PnL+2KeLP4oVqKF/EiCpRpno3AM
	 +OQZ3cioGpcR4lnulAsuzVvSP4j+oA72YtdrLk22gYEel8RoIxN6LlX8aNGsAFpcM5
	 OkE4wFZU6qr2236PIKnAyggg+xTYFI7pmdk6htr9zWqDPZuZdKlj+wfmoZ6rqjkCYt
	 0Vu3IBMiSXKq/q2Gcu1dJVrv08Jh6miqNt4DYD0DU/OLeDTmi1ps3wMCaHh3LLEv9t
	 q75+27jKjS182/4MD6pZ+XzXKyqTwmQmljAuHfaApw5YjlF3aGloKUBDdcxyecz4rd
	 9fx5ffBnv4CLA==
Date: Tue, 22 Dec 2026 16:15:36 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 15/30] xen/arm: Set Domain-0 node affinity from
 dom0_nodes option
In-Reply-To: <20261221112107.338468-16-taka@valinux.co.jp>
Message-ID: <67ed67cf-042e-1ffb-facd-fe0baf5125b7@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-16-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797984940-374D3AE4-82A6EC32/0/0
X-purgate-type: clean
X-purgate-size: 1358
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Set Domain-0's node affinity to run on the NUMA nodes specified via the
> 'dom0_nodes' boot command line option. If the option is omitted, the
> node affinity is configured to use all available NUMA nodes managed by
> Xen. When Xen is built with CONFIG_NUMA disabled, the node affinity
> falls back to using only NUMA node 0.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  xen/arch/arm/domain_build.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index e14cf4562e..fcda65b8f3 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -2135,6 +2135,13 @@ void __init create_dom0(void)
>      if ( llc_coloring_enabled && (rc = dom0_set_llc_colors(dom0)) )
>          panic("Error initializing LLC coloring for %pd (rc = %d)\n", dom0, rc);
>  
> +    nodes_and(dom0_nodes, dom0_nodes, node_online_map);
> +    if ( nodes_empty(dom0_nodes) )
> +        dom0_nodes = node_online_map;
> +
> +    dom0->node_affinity = dom0_nodes;
> +    dom0->auto_node_affinity = false;
> +
>      if ( vcpu_create(dom0, 0) == NULL )
>          panic("Error creating %pdv0\n", dom0);
>  
> -- 
> 2.43.0
> 

