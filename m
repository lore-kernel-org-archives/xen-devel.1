Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D1D606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaseLdgA
Received: from list by lists.xenproject.org with outflank-mailman.1545783.1720829 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgATn-00084h-MA; Wed, 23 Dec 2026 00:45:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545783.1720829; Wed, 23 Dec 2026 00:45:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgATn-00084a-J0; Wed, 23 Dec 2026 00:45:19 +0000
Received: by outflank-mailman (input) for mailman id 1545783;
 Wed, 23 Dec 2026 00:45:18 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgATm-00084U-40
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:45:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgATl-00EXBM-HL
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:45:17 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1997-2eae-0a2a0a5409dd-0a2a450197ea-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:45:17 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b199c-5bcc-0a2a45010019-ac6904fee47e-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:45:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D41C261425;
 Wed, 23 Dec 2026 00:45:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E951F000DA;
 Wed, 23 Dec 2026 00:45:13 +0000 (UTC)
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
	s=k20260515; t=1797986715;
	bh=N52/N/1rlJCmPdeRu8XeCmlnFy7heSjC7Qesls31+pY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VaseLdgA87bLdXGz3e9JsKBA4LFRPYlQN4M/Xc/wH7SPqgmH+oCWkj5rSo+Whka5L
	 vAmgtjo0+CkGdZwskGL2DrlPRD4vgnnqcltde0BpTpUPDED+tIAixWP+YAUpScyIhe
	 AJjsq5mWy+NColv32vpd0yfmi96/LrH0nv65FRtHWvFofR2GumKCPS7K7MnxU/dTGD
	 2ZskOuUjfW3PwtSAagOQ3jBygmbsmaYdQlXuPC2sg4vJ9yawBMSPnmovox/fsCAO9p
	 UruG4PFYZSF/We8sqD+UeP+gOAEhGRHgiQTZGtRGcBv3sOyRY00UINeXUvhLE/Quw3
	 NRAO+M1b0uFhw==
Date: Tue, 22 Dec 2026 16:45:12 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Subject: Re: [PATCH v4 21/30] xen/arm: Generate distance-map node for Dom0
 Device Tree
In-Reply-To: <20261221112107.338468-22-taka@valinux.co.jp>
Message-ID: <667c9fe8-d427-a7a6-dd65-cf015cdeaccb@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-22-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797986717-BDCEB5FD-EECE24D7/0/0
X-purgate-type: clean
X-purgate-size: 4815
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Generate the 'distance-map' node within the Domain-0 Device Tree.
> This ensures that distances are populated only for the specific NUMA
> nodes assigned to Domain-0.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Reduce stack usage by avoiding potentially large tables on the stack:
>   - `make_distance_map_node()`: dynamically allocate a table of the
>     required size.
> 
>  xen/arch/arm/domain_build.c           |  5 +++
>  xen/common/device-tree/domain-build.c | 50 +++++++++++++++++++++++++++
>  xen/include/xen/fdt-domain-build.h    |  6 ++++
>  3 files changed, 61 insertions(+)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index cb3ae52a14..a6f9b3c532 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -1637,6 +1637,7 @@ static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
>          /* The memory mapped timer is not supported by Xen. */
>          DT_MATCH_COMPATIBLE("arm,armv7-timer-mem"),
>          DT_MATCH_COMPATIBLE("xen,sci"),
> +        DT_MATCH_COMPATIBLE("numa-distance-map-v1"),
>          { /* sentinel */ },
>      };
>      static const struct dt_device_match timer_matches[] __initconst =
> @@ -1802,6 +1803,10 @@ static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
>          if ( res )
>              return res;
>  
> +        res = make_distance_map_node(d, kinfo->fdt);
> +        if ( res )
> +            return res;
> +
>          res = sci_dt_finalize(d, kinfo->fdt);
>          if ( res )
>              return res;
> diff --git a/xen/common/device-tree/domain-build.c b/xen/common/device-tree/domain-build.c
> index 2a3565ea43..b21a2ce62f 100644
> --- a/xen/common/device-tree/domain-build.c
> +++ b/xen/common/device-tree/domain-build.c
> @@ -13,6 +13,7 @@
>  #include <xen/static-shmem.h>
>  #include <xen/types.h>
>  #include <xen/vmap.h>
> +#include <xen/xvmalloc.h>
>  
>  #include <asm/p2m.h>
>  
> @@ -624,6 +625,55 @@ int __init make_memory_node(const struct kernel_info *kinfo, int addrcells,
>      return res;
>  }
>  
> +#ifdef CONFIG_NUMA
> +int __init make_distance_map_node(const struct domain *d, void *fdt)
> +{
> +    nodeid_t from, to;
> +    unsigned int count = 0;
> +    unsigned int nr_nodes = nodes_weight(d->node_affinity);

Dom0's memory nodes can be on nodes outside d->node_affinity: Xen falls
back to other nodes when the chosen ones are full, and reserved memory
sits wherever the hardware has it. Please build the map from
d->node_affinity plus the node of every memory bank written to dom0's
DT, so that every node dom0 sees has distances.

Also, a hardware domain built via dom0less never goes through
create_dom0(), so its node_affinity is still "all nodes".


> +    uint32_t *matrix;
> +    int res;
> +
> +    if ( nr_nodes <= 1 )
> +        return 0;
> +
> +    matrix = xvmalloc_array(uint32_t, nr_nodes, nr_nodes, 3);
> +    if ( !matrix )
> +        return -ENOMEM;
> +
> +    for_each_node_mask(from, d->node_affinity)
> +    {
> +        for_each_node_mask(to, d->node_affinity)
> +        {
> +            matrix[count * 3 + 0] = cpu_to_fdt32(from);
> +            matrix[count * 3 + 1] = cpu_to_fdt32(to);
> +            matrix[count * 3 + 2] = cpu_to_fdt32(__node_distance(from, to));
> +            count++;
> +        }
> +    }
> +
> +    res = fdt_begin_node(fdt, "distance-map");
> +    if ( res )
> +        goto out;
> +
> +    res = fdt_property_string(fdt, "compatible", "numa-distance-map-v1");
> +    if ( res )
> +        goto out;
> +
> +    res = fdt_property(fdt, "distance-matrix", matrix,
> +                       count * 3 * sizeof(*matrix));
> +    if ( res )
> +        goto out;
> +
> +    res = fdt_end_node(fdt);
> +
> + out:
> +    xvfree(matrix);
> +
> +    return res;
> +}
> +#endif /* CONFIG_NUMA */
> +
>  /*
>   * Local variables:
>   * mode: C
> diff --git a/xen/include/xen/fdt-domain-build.h b/xen/include/xen/fdt-domain-build.h
> index 8612e98dfd..819c168cfb 100644
> --- a/xen/include/xen/fdt-domain-build.h
> +++ b/xen/include/xen/fdt-domain-build.h
> @@ -34,6 +34,12 @@ int make_memory_node(const struct kernel_info *kinfo, int addrcells,
>                       int sizecells, const struct membanks *mem);
>  int make_timer_node(const struct kernel_info *kinfo);
>  
> +#ifdef CONFIG_NUMA
> +int make_distance_map_node(const struct domain *d, void *fdt);
> +#else /* CONFIG_NUMA */
> +#define make_distance_map_node(d, fdt) (0)
> +#endif /* CONFIG_NUMA */
> +
>  static inline int get_allocation_size(paddr_t size)
>  {
>      /*
> -- 
> 2.43.0
> 

