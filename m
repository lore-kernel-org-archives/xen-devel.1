Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76F2606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMzEbGJg
Received: from list by lists.xenproject.org with outflank-mailman.1545763.1720820 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAPy-0007Xe-7t; Wed, 23 Dec 2026 00:41:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545763.1720820; Wed, 23 Dec 2026 00:41:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAPy-0007XX-4d; Wed, 23 Dec 2026 00:41:22 +0000
Received: by outflank-mailman (input) for mailman id 1545763;
 Wed, 23 Dec 2026 00:41:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAPw-0007XO-60
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:41:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAPt-006syc-Uh
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:41:17 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b186f-e002-0a2a0a5209dd-0a2a4502c29e-26
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:41:17 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b18ac-4900-0a2a45020019-aceafc1f9186-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:41:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F25C41720;
 Wed, 23 Dec 2026 00:41:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C4D1F000D9;
 Wed, 23 Dec 2026 00:41:14 +0000 (UTC)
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
	s=k20260515; t=1797986475;
	bh=BjtEIgj2rpuD6P4uMRAa2HnKz7fvfYnBVJQ+1ZKAYr4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=HMzEbGJg0KP8zbm+GwSYy5lKCYWrZgOdh7X0Ts9zvtFwfe28sexvoksOOm2ZlQZLZ
	 w7CUJHp5jlnRPe7yfhrb0hGBvt7injqJG8NMOjCbvzcmFwCqAbTnMjJrug3r7UuXue
	 EQw6sYwGDzffd6/urs6dOmL9JziMBGQxyeeZNHCPqt1cD9xOVRx29WUNovAzwFHNvH
	 BZDSwrcep0OLhrUALwcwiWiRWKydfA9oQM0w9RMT28liI46Fl6AwLbAS22O7oMzgXx
	 i1JBG0qQ6MHiv3Xc8M4tgbhmi+y2FyS891NQRsn+jJbcKlCUBm6TvPPYBffzYWtruN
	 bEJhgHNFXSSxA==
Date: Tue, 22 Dec 2026 16:41:13 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 20/30] xen/arm: Export Dom0 vCPU-to-NUMA node mapping
 to Device Tree
In-Reply-To: <20261221112107.338468-21-taka@valinux.co.jp>
Message-ID: <b5bd2824-f70f-ab6e-ecda-0fc362823b41@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-21-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797986477-F972E6C6-D9AEFAAD/0/0
X-purgate-type: clean
X-purgate-size: 1522
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Export the mapping between Domain-0 vCPUs and their assigned NUMA nodes
> into the Device Tree generated for Domain-0.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
>  xen/arch/arm/domain_build.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index ccc0792126..cb3ae52a14 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -1433,6 +1433,15 @@ int __init make_cpus_node(const struct domain *d, struct kernel_info *kinfo)
>                  return res;
>          }
>  
> +        if ( IS_ENABLED(CONFIG_NUMA) )

make_cpus_node() also builds the /cpus node of dom0less domUs, so they
get a numa-node-id too. For them map_vcpu_to_node() makes it up (vCPU i
-> node i, as node_affinity is all nodes), while all their memory is on
node 0. So I think it should be:

  if ( IS_ENABLED(CONFIG_NUMA) && !d->auto_node_affinity )


Also with dom0_vcpus_pin, vCPU i runs on pCPU i, but map_vcpu_to_node()
ignores it. With pinning, we should use the node of the pinned pCPU.


> +        {
> +            nodeid_t target_node = map_vcpu_to_node(d, cpu);
> +
> +            res = fdt_property_u32(fdt, "numa-node-id", target_node);
> +            if ( res )
> +                return res;
> +        }
> +
>          res = fdt_end_node(fdt);
>          if ( res )
>              return res;
> -- 
> 2.43.0
> 

