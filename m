Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7837606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ge9uSrZo
Received: from list by lists.xenproject.org with outflank-mailman.1545794.1720847 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAcO-00025h-PG; Wed, 23 Dec 2026 00:54:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545794.1720847; Wed, 23 Dec 2026 00:54:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAcO-00025a-Lv; Wed, 23 Dec 2026 00:54:12 +0000
Received: by outflank-mailman (input) for mailman id 1545794;
 Wed, 23 Dec 2026 00:54:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAcN-00025S-3H
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:54:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAcM-004ee2-Ga
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:54:10 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1b68-2eae-0a2a0a5409dd-0a2a450c9cec-32
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:54:10 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1bb1-f479-0a2a450c0019-ac6904fec870-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:54:10 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB9C860A6D;
 Wed, 23 Dec 2026 00:54:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0D941F000D9;
 Wed, 23 Dec 2026 00:54:06 +0000 (UTC)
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
	s=k20260515; t=1797987248;
	bh=1C/PmAtIYEMn0aPunvyBVjzbNcRYAjRPpSqRmzy7h1U=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ge9uSrZolexvkXpj1uhPgLSo1qxAHCml22RL5yNQBjTSJI0PgCQs2+4PiHu59Rgp3
	 OC/58HhxWAwL7l5hgD4d9oGSIYDS88QfRb0eBSB3QuVIPJo625uIBvIndvF2lEAddm
	 nZBmb6jKx5v3dy092QjYBFecYJgrpKJra1VOk9910wU8tTpW/7+S+5MeDFOUQ88oqA
	 Ig52NsmeQgjn0QiGWoqG6Q4UvnW6/0X+hyJZA3/ApNGTkaHDcTMDWavXVCWyRrnADr
	 GE5MG8YNtFFLdNfhqeR5CA1SFqNrtr/Qk5d1T7Ec5aOHNawgM+31VCHDVLeZa9S2TE
	 ORg2zv4ygB5tg==
Date: Tue, 22 Dec 2026 16:54:05 -0800 (PST)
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
Subject: Re: [PATCH v4 23/30] xen/arm: Use dedicated function for Static SHM
 Device Tree creation
In-Reply-To: <20261221112107.338468-24-taka@valinux.co.jp>
Message-ID: <85d9ac9c-39b1-1a16-5680-c6228e1dcb00@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-24-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797987250-018C5A5B-E3ADE4F2/0/0
X-purgate-type: clean
X-purgate-size: 3456
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Use a dedicated function to create Static SHM Device Tree nodes instead
> of reusing the generic memory node function.
> 
> Since the memory banks managing Static SHM repurpose the 'type' field
> for a different purpose via a union, separating this creation logic
> keeps the implementation clean and significantly improves maintainability.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
>  xen/arch/arm/domain_build.c           |  7 +++++++
>  xen/common/device-tree/domain-build.c | 21 +++++++++++++++++++++
>  xen/include/xen/fdt-domain-build.h    |  2 ++
>  3 files changed, 30 insertions(+)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index c3f766cd4c..1e15d0afb0 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -1909,6 +1909,13 @@ static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
>          if ( res )
>              return res;
>  
> +#ifdef CONFIG_STATIC_SHM
> +        res = make_raw_memory_node(kinfo, addrcells, sizecells,
> +                                   kernel_info_get_shm_mem_const(kinfo));

This only covers the hwdom. prepare_dtb_domU() still calls only
make_memory_node(), so dom0less domUs with xen,shared-mem never get
memory nodes for their SHM regions again. Please add the same call
there.



> +        if ( res )
> +            return res;
> +#endif /* CONFIG_STATIC_SHM */
> +
>          res = make_distance_map_node(d, kinfo->fdt);
>          if ( res )
>              return res;
> diff --git a/xen/common/device-tree/domain-build.c b/xen/common/device-tree/domain-build.c
> index b21a2ce62f..21e3cf8bf3 100644
> --- a/xen/common/device-tree/domain-build.c
> +++ b/xen/common/device-tree/domain-build.c
> @@ -625,6 +625,27 @@ int __init make_memory_node(const struct kernel_info *kinfo, int addrcells,
>      return res;
>  }
>  
> +int __init make_raw_memory_node(const struct kernel_info *kinfo, int addrcells,
> +                                int sizecells, const struct membanks *mem)
> +{
> +    int res = 0;
> +
> +    if ( mem->nr_banks == 0 )
> +        return 0;
> +
> +    dt_dprintk("Create raw memory nodes\n");
> +
> +    for ( unsigned int i = 0; i < mem->nr_banks; i++ )
> +    {
> +        res = make_memory_sibling_node(kinfo, addrcells, sizecells,
> +                                       &mem->bank[i]);
> +        if ( res )
> +            return res;
> +    }
> +
> +    return res;
> +}
> +
>  #ifdef CONFIG_NUMA
>  int __init make_distance_map_node(const struct domain *d, void *fdt)
>  {
> diff --git a/xen/include/xen/fdt-domain-build.h b/xen/include/xen/fdt-domain-build.h
> index 819c168cfb..8603c586d4 100644
> --- a/xen/include/xen/fdt-domain-build.h
> +++ b/xen/include/xen/fdt-domain-build.h
> @@ -32,6 +32,8 @@ int make_hypervisor_node(struct domain *d, const struct kernel_info *kinfo,
>                           int addrcells, int sizecells);
>  int make_memory_node(const struct kernel_info *kinfo, int addrcells,
>                       int sizecells, const struct membanks *mem);
> +int make_raw_memory_node(const struct kernel_info *kinfo, int addrcells,
> +                         int sizecells, const struct membanks *mem);
>  int make_timer_node(const struct kernel_info *kinfo);
>  
>  #ifdef CONFIG_NUMA
> -- 
> 2.43.0
> 

