Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F48606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQy/lF6I
Received: from list by lists.xenproject.org with outflank-mailman.1545819.1720891 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAkz-0005TY-ER; Wed, 23 Dec 2026 01:03:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545819.1720891; Wed, 23 Dec 2026 01:03:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAkz-0005TR-Bt; Wed, 23 Dec 2026 01:03:05 +0000
Received: by outflank-mailman (input) for mailman id 1545819;
 Wed, 23 Dec 2026 01:03:04 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAkx-0005Ss-VO
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:03:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAkx-00EZVH-CP
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:03:03 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1dc1-bab6-0a2a0a5309dd-0a2a450bbf28-2
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:03:03 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1dc5-b7e8-0a2a450b0019-aceafc1f98f8-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:03:03 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EDC5B4307C;
 Wed, 23 Dec 2026 01:03:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98A51F000D9;
 Wed, 23 Dec 2026 01:02:59 +0000 (UTC)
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
	s=k20260515; t=1797987780;
	bh=9wRDa9vMZJimh+csNaztrxw8zub8LsetrXPDeOm9+jI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=fQy/lF6IFjQuYBVmB/jGL2cezFX9CN0laz+KxXaJRBNAYPyFad5OJrGq5Wv7CLjZd
	 Kb48RcpelFkPHBr3SWzgcQMQqmqcIORVJUNFZcA9kneemyQa2JwGNYxBHRB4Cgh02T
	 Z27IqibbgaUrdbqFfzG1WDi3lcKa5a9EJnPw2UGQR9zTCckqpC+CHaMBdNz5THs7RQ
	 /chZp619ia2IPQPsIvTQ+o/IKNuENVGjTVld56Hzji6EsY24vboEW7iSkRmFwxwjVF
	 O8L1hipXOk/C5TSbmGZePIwqEafnMRK/nzw483yhjuc+LldpNP36u+oRkijRBqrImc
	 PlKPnGH+cGrDA==
Date: Tue, 22 Dec 2026 17:02:59 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v4 28/30] tools/libxl: Add 'numa-node-id' property to
 DomU memory nodes
In-Reply-To: <20261221112107.338468-29-taka@valinux.co.jp>
Message-ID: <11326b99-b748-c74e-9ec4-10a564b4cd2b@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-29-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797987783-AB8D19EA-DD9B0073/0/0
X-purgate-type: clean
X-purgate-size: 4214
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Add the 'numa-node-id' property to the memory nodes in the Device
> Tree passed to DomU. The NUMA node to which each memory node
> belongs is determined based on the virtual NUMA configuration
> specified in the xl domain configuration file.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  tools/libs/light/libxl_arm.c | 50 +++++++++++++++++++++++++++++-------
>  1 file changed, 41 insertions(+), 9 deletions(-)
> 
> diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
> index df8a13af5d..025030a4e3 100644
> --- a/tools/libs/light/libxl_arm.c
> +++ b/tools/libs/light/libxl_arm.c
> @@ -694,25 +694,53 @@ static int make_optee_node(libxl__gc *gc, void *fdt)
>  }
>  
>  static int make_memory_nodes(libxl__gc *gc, void *fdt,
> +                             const libxl_domain_build_info *b_info,
>                               const struct xc_dom_image *dom)
>  {
>      int res, i;
>      const char *name;
>      const uint64_t bankbase[] = GUEST_RAM_BANK_BASES;
>  
> -    for (i = 0; i < GUEST_RAM_BANKS; i++) {
> -        name = GCSPRINTF("memory@%"PRIx64, bankbase[i]);
> +    if (dom->nr_vmemranges == 0) {
> +        for (i = 0; i < GUEST_RAM_BANKS; i++) {
> +            name = GCSPRINTF("memory@%"PRIx64, bankbase[i]);
>  
> -        LOG(DEBUG, "Creating placeholder node /%s", name);
> +            LOG(DEBUG, "Creating placeholder node /%s", name);
>  
> +            res = fdt_begin_node(fdt, name);
> +            if (res) return res;
> +
> +            res = fdt_property_string(fdt, "device_type", "memory");
> +            if (res) return res;
> +
> +            res = fdt_property_regs(gc, fdt, GUEST_ROOT_ADDRESS_CELLS,
> +                                    GUEST_ROOT_SIZE_CELLS, 1, 0, 0);
> +            if (res) return res;
> +
> +            res = fdt_end_node(fdt);
> +            if (res) return res;
> +        }
> +
> +        return 0;
> +    }
> +
> +    for (i = 0; i < dom->nr_vmemranges; i++) {
> +        uint64_t start_addr = dom->vmemranges[i].start;
> +        uint64_t size = dom->vmemranges[i].end - start_addr;
> +        uint32_t nid = dom->vmemranges[i].nid;
> +        uint64_t regs[2] = { cpu_to_fdt64(start_addr), cpu_to_fdt64(size) };
> +
> +        name = GCSPRINTF("memory@%"PRIx64, start_addr);
>          res = fdt_begin_node(fdt, name);
>          if (res) return res;
>  
>          res = fdt_property_string(fdt, "device_type", "memory");
>          if (res) return res;
>  
> -        res = fdt_property_regs(gc, fdt, GUEST_ROOT_ADDRESS_CELLS, GUEST_ROOT_SIZE_CELLS,
> -                                1, 0, 0);
> +        res = fdt_property(fdt, "reg", regs, sizeof(regs));
> +        if (res) return res;
> +
> +        res = fdt_property_u32(fdt, "numa-node-id", nid);
>          if (res) return res;
>  
>          res = fdt_end_node(fdt);
> @@ -1389,7 +1417,7 @@ next_resize:
>          FDT( make_cpus_node(gc, fdt, info->max_vcpus, ainfo) );
>          FDT( make_psci_node(gc, fdt) );
>  
> -        FDT( make_memory_nodes(gc, fdt, dom) );
> +        FDT( make_memory_nodes(gc, fdt, info, dom) );
>  
>          switch (info->arch_arm.gic_version) {
>          case LIBXL_GIC_VERSION_V2:
> @@ -1740,10 +1768,14 @@ int libxl__arch_domain_finalise_hw_description(libxl__gc *gc,
>      if (res)
>          return res;
>  
> -    for (i = 0; i < GUEST_RAM_BANKS; i++) {
> -        const uint64_t size = (uint64_t)dom->rambank_size[i] << XC_PAGE_SHIFT;
> +    if (d_config->b_info.num_vnuma_nodes == 0) {
> +        for (i = 0; i < GUEST_RAM_BANKS; i++) {
> +            const uint64_t size = (uint64_t)dom->rambank_size[i] << XC_PAGE_SHIFT;
>  
> -        finalise_one_node(gc, fdt, "/memory", bankbase[i], size);
> +            finalise_one_node(gc, fdt, "/memory", bankbase[i], size);
> +        }
> +    } else {
> +        LOG(DEBUG, "vNUMA enabled: skipping memory node finalisation as nodes are already populated");
>      }
>  
>      if (dom->acpi_modules[0].data) {
> -- 
> 2.43.0
> 
> 

