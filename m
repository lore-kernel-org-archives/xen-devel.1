Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E82606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr7HTzAe
Received: from list by lists.xenproject.org with outflank-mailman.1545752.1720803 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAJe-000588-CN; Wed, 23 Dec 2026 00:34:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545752.1720803; Wed, 23 Dec 2026 00:34:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAJe-00057z-8j; Wed, 23 Dec 2026 00:34:50 +0000
Received: by outflank-mailman (input) for mailman id 1545752;
 Wed, 23 Dec 2026 00:34:49 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAJd-00057t-J8
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:34:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAJc-008RSk-Sf
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:34:48 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b16d7-8faa-0a2a0a5109dd-0a2a4502e544-42
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:34:48 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1727-4900-0a2a45020019-aceafc1fd180-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:34:48 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 707CE413A1;
 Wed, 23 Dec 2026 00:34:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38FF31F000D9;
 Wed, 23 Dec 2026 00:34:45 +0000 (UTC)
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
	s=k20260515; t=1797986086;
	bh=gIyd5xAfoL4Ksc9L6BXFgCCiK2hCtNEow4ZYrAZK6T0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Xr7HTzAeb9n0spNlfvPTU1p30xIie+DDOjkgqN9kMg732Xwk1RNct+TYfM1Ixq2Ur
	 6388/Jme3MnD0JQgDyRjiVb4q80lv9waVCaIGWswD5MqtoB6gfB+tuRTBSqa0xz2Dj
	 LrvEOw/ShJ5oXKZNe8stzCvJ5qJ9XFZONa7NXvt76H0AMXj74RLGI5qqox7eznAeni
	 rnwg2LIpCvD3dP2kSTAcwtlGblzF3IIX0P9A/MLqZFvepz5r8INM3UZZkhcVDSyROm
	 NXz7yTwyA9trVbbCoHAFCQwfxn3ayPL31/W0m105FCqdzTPGJJbFPuVCR92sth4rAv
	 nEwCeImV5mRZA==
Date: Tue, 22 Dec 2026 16:34:44 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 18/30] xen/arm: Balance Dom0 vCPU assignment across
 NUMA nodes
In-Reply-To: <20261221112107.338468-19-taka@valinux.co.jp>
Message-ID: <5754e49e-7dc3-3afe-904e-8cd251b93e7b@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-19-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797986088-F3B9F6C6-B19F00B7/0/0
X-purgate-type: clean
X-purgate-size: 3051
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Configure the assignment of Dom0 vCPUs to NUMA nodes, aiming to balance
> the compute load across the available nodes.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Reduce stack usage by avoiding potentially large tables on the stack:
>   - `map_vcpu_to_node()`: compute the target node directly instead.
> 
>  xen/arch/arm/domain_build.c | 41 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 41 insertions(+)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index 58bff77ccf..6a10a9f87d 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -1291,6 +1291,29 @@ int __init make_psci_node(void *fdt)
>      return res;
>  }
>  
> +/*
> + * Map vCPU IDs to NUMA node IDs
> + */
> +static nodeid_t __init map_vcpu_to_node(const struct domain *d,
> +                                         unsigned int vcpu_id)
> +{
> +    unsigned int nr_nodes = nodes_weight(d->node_affinity);
> +    unsigned int vcpus_per_node = (d->max_vcpus + nr_nodes - 1) / nr_nodes;
> +    unsigned int node_idx = vcpu_id / vcpus_per_node;

d->node_affinity may include nodes with no CPUs in the cpupool
(memory-only nodes): vcpu_set_hard_affinity() then fails with -EINVAL,
which is ignored. Please only count nodes that have CPUs in
cpupool_valid_cpus(d->cpupool).

Rounding up leaves nodes unused, e.g. 6 vCPUs on 4 nodes gives
0,0,1,1,2,2. vcpu_id * nr_nodes / d->max_vcpus spreads them evenly.



> +    unsigned int count = 0;
> +    nodeid_t n;
> +
> +    ASSERT(node_idx < nr_nodes);
> +
> +    for_each_node_mask(n, d->node_affinity)
> +        if ( count++ == node_idx )
> +            return n;
> +
> +    BUG();
> +
> +    return NUMA_NO_NODE;
> +}
> +
>  int __init make_cpus_node(const struct domain *d, struct kernel_info *kinfo)
>  {
>      int res;
> @@ -1987,6 +2010,24 @@ int __init construct_domain(struct domain *d, struct kernel_info *kinfo)
>              vcpu_switch_to_aarch64_mode(d->vcpu[i]);
>      }
>  
> +    /*
> +     * If Dom0 has specific NUMA node affinity configured, bind each vCPU
> +     * to its designated physical node.
> +     */
> +    for ( i = 0; i < d->max_vcpus; i++ )
> +    {
> +        struct vcpu *v = d->vcpu[i];

This pins vCPUs to nodes also in the following cases:

- dom0less domUs: construct_domain() builds them too, and with their
  default node_affinity (NODE_MASK_ALL)
- dom0_vcpus_pin: sched_init_vcpu() has already pinned each vCPU to
  one pCPU
- dom0_nodes=relaxed: this makes the hard affinity one node
  

> +        nodeid_t pnode;
> +        const cpumask_t *nodemask;
> +
> +        if ( !v ) continue;
> +
> +        pnode = map_vcpu_to_node(d, i);
> +        nodemask = &node_to_cpumask(pnode);
> +
> +        vcpu_set_hard_affinity(v, nodemask);
> +    }
> +
>      domain_update_node_affinity(d);
>  
>      v->is_initialised = 1;
> -- 
> 2.43.0
> 

