Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F92606A334
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4nuWD/s
Received: from list by lists.xenproject.org with outflank-mailman.1545738.1720784 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgA4H-0001Xp-Ug; Wed, 23 Dec 2026 00:18:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545738.1720784; Wed, 23 Dec 2026 00:18:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgA4H-0001Xi-RT; Wed, 23 Dec 2026 00:18:57 +0000
Received: by outflank-mailman (input) for mailman id 1545738;
 Wed, 23 Dec 2026 00:18:56 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgA4G-0001Xb-Gv
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:18:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgA4F-00AhSE-Nw
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:18:55 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b134e-e002-0a2a0a5209dd-0a2a4503d3ce-18
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:18:55 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b136e-fae8-0a2a45030019-aceafc1f8918-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:18:55 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 72034405A5;
 Wed, 23 Dec 2026 00:18:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E501F000D9;
 Wed, 23 Dec 2026 00:18:52 +0000 (UTC)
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
	s=k20260515; t=1797985133;
	bh=dwJ8x4+bCq50vh45wCbAf4ry86/jr9GsQcGJGSPGr/8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=g4nuWD/sv/cHhWKHRHmNExkNNWCeZHQwzpxp0EJXRpnbhk4PE/GS7pxeZ3vmdrsZO
	 +kY3MSb4cC/n6VqsjY6bqpPmlX62J7qPExPU1FBeMG36A7s7ogZJ4vNVQbzBLELBaL
	 fgYR5/OoV4Ra6+Oa6iiMUOJkgxnL8Irq8O5AHGcLDR++NXOjBgiaYs/TsoOejvI+F+
	 XUt0GVR1qhiWepcxM6ZhN1Dna4nQbXU9qoVQ0pPWQE9RlrMcleHm6DYip19/l98w28
	 8TYTPTJsDGeg3qZQ1glkAMZeimQZksfhBQPTBOjkNnj3oD/ciYVqXi148l2xxoeGlK
	 nGinKcNkOHuXw==
Date: Tue, 22 Dec 2026 16:18:51 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 16/30] xen/arm: acpi: Support PXM values in dom0_nodes
 parameter
In-Reply-To: <20261221112107.338468-17-taka@valinux.co.jp>
Message-ID: <28040b85-b0b8-ec9e-20bb-a24eda9d49a7@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-17-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797985135-75EFF4E9-44841F97/0/0
X-purgate-type: clean
X-purgate-size: 2112
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> When booting with Device Tree, the 'dom0_nodes' boot parameter
> specifies logical NUMA node IDs, whereas when booting with ACPI,
> it specifies ACPI Proximity Domain (PXM) values instead, matching
> the x86 behavior.
> 
> During Dom0 creation on ACPI systems, convert the PXM values
> into Xen's internal NUMA node IDs. This allows the rest of
> the Dom0 construction logic to work identically to the Device
> Tree path.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> 
>  xen/arch/arm/domain_build.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index fcda65b8f3..5ea77632c4 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -2135,6 +2135,22 @@ void __init create_dom0(void)
>      if ( llc_coloring_enabled && (rc = dom0_set_llc_colors(dom0)) )
>          panic("Error initializing LLC coloring for %pd (rc = %d)\n", dom0, rc);
>  
> +#ifdef CONFIG_ACPI_NUMA
> +    if ( !acpi_disabled )
> +    {
> +        nodemask_t dom0_pxms = dom0_nodes;
> +        unsigned int pxm;
> +
> +        nodes_clear(dom0_nodes);
> +        for_each_node_mask(pxm, dom0_pxms)

pxm are 32-bit values and need not be below MAX_NUMNODES, but
parse_dom0_nodes() rejects anything >= MAX_NUMNODES before they get
here, so e.g. dom0_nodes=100 is refused although pxm 100 is valid.

Please store the raw values in an array, as x86 does with
dom0_pxms[], and convert them here: pxm_to_node() on ACPI, the
number as a node ID on DT.


> +        {
> +            node = pxm_to_node(pxm);
> +            if ( node != NUMA_NO_NODE )
> +                node_set(node, dom0_nodes);
> +        }
> +    }
> +#endif /* CONFIG_ACPI_NUMA */
> +
>      nodes_and(dom0_nodes, dom0_nodes, node_online_map);
>      if ( nodes_empty(dom0_nodes) )
>          dom0_nodes = node_online_map;
> -- 
> 2.43.0
> 

