Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C7F606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiEFEYzR
Received: from list by lists.xenproject.org with outflank-mailman.1545822.1720901 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAlJ-0005tF-Lh; Wed, 23 Dec 2026 01:03:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545822.1720901; Wed, 23 Dec 2026 01:03:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAlJ-0005t4-Ii; Wed, 23 Dec 2026 01:03:25 +0000
Received: by outflank-mailman (input) for mailman id 1545822;
 Wed, 23 Dec 2026 01:03:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAlI-0005sm-HI
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:03:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAlH-005WJ2-Sx
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:03:23 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1dc6-8faa-0a2a0a5109dd-0a2a450ac602-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:03:23 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1dda-f2d2-0a2a450a0019-ac6904fea986-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:03:23 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6351A601DF;
 Wed, 23 Dec 2026 01:03:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E07E1F000D9;
 Wed, 23 Dec 2026 01:03:20 +0000 (UTC)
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
	s=k20260515; t=1797987802;
	bh=0cdchIkpPtV6vWrk3E+MCphDgq4D/MQrqqBidXkDoBY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AiEFEYzRyzI8Adm74hNa1duadl7NVQq3fYtcHm9wbJPO0J1uEFvCEYufLihb0/egU
	 Q+YkHgUaju/qOo01hZvSWJpF3sldDGF1uOnTQnae03eMF8j37z7eg8zplvHNcw5xrz
	 KOO471OVSu9aFnzLIR6ejEVmMl5a5tESph/1eXBRZZOpzYpv5rcI6QaL09Hk1JHgXk
	 0LREXLxJnt+1/DOvHqDFuQAmj3xNDS7vSKqJf8E5H6mswlezRNi9CyL8F0eanhy2VF
	 iA30EpqA9l7u609Z9k03IrYm9pqJ8av6tztJhJTWNdy2f5ZFLHDxkkC2AlqyDUfYlx
	 mUSnFaN8AxZHA==
Date: Tue, 22 Dec 2026 17:03:20 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v4 29/30] tools/libxl: Add 'numa-node-id' property to
 DomU CPU nodes
In-Reply-To: <20261221112107.338468-30-taka@valinux.co.jp>
Message-ID: <c2b07a58-bba2-f43c-caa0-4efc0ce7b454@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-30-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-4011c0/1797987803-536D6CFC-2DA7AF03/0/0
X-purgate-type: clean
X-purgate-size: 2598
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Add the 'numa-node-id' property to the cpu nodes in the Device
> Tree passed to DomU. This information is retrieved from the
> virtual NUMA configuration in the xl domain configuration file.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>


Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  tools/libs/light/libxl_arm.c | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
> index 025030a4e3..46deaf2e19 100644
> --- a/tools/libs/light/libxl_arm.c
> +++ b/tools/libs/light/libxl_arm.c
> @@ -595,7 +595,8 @@ static int make_chosen_node(libxl__gc *gc, void *fdt, bool ramdisk,
>      return 0;
>  }
>  
> -static int make_cpus_node(libxl__gc *gc, void *fdt, int nr_cpus,
> +static int make_cpus_node(libxl__gc *gc, void *fdt,
> +                          const libxl_domain_build_info *b_info,
>                            const struct arch_info *ainfo)
>  {
>      int res, i;
> @@ -610,7 +611,7 @@ static int make_cpus_node(libxl__gc *gc, void *fdt, int nr_cpus,
>      res = fdt_property_cell(fdt, "#size-cells", 0);
>      if (res) return res;
>  
> -    for (i = 0; i < nr_cpus; i++) {
> +    for (i = 0; i < b_info->max_vcpus; i++) {
>          const char *name;
>  
>          mpidr_aff = libxl__compute_mpdir(i);
> @@ -631,6 +632,17 @@ static int make_cpus_node(libxl__gc *gc, void *fdt, int nr_cpus,
>          res = fdt_property_regs(gc, fdt, 1, 0, 1, mpidr_aff);
>          if (res) return res;
>  
> +        if (b_info->num_vnuma_nodes) {
> +            unsigned int vnode;
> +            for (vnode = 0; vnode < b_info->num_vnuma_nodes; vnode++) {
> +                if (libxl_bitmap_test(&b_info->vnuma_nodes[vnode].vcpus, i)) {
> +                    res = fdt_property_u32(fdt, "numa-node-id", vnode);
> +                    if (res) return res;
> +                    break;
> +                }
> +            }
> +        }
> +
>          res = fdt_end_node(fdt);
>          if (res) return res;
>      }
> @@ -1414,7 +1426,7 @@ next_resize:
>  
>          FDT( make_root_properties(gc, vers, fdt) );
>          FDT( make_chosen_node(gc, fdt, !!dom->modules[0].blob, state, info) );
> -        FDT( make_cpus_node(gc, fdt, info->max_vcpus, ainfo) );
> +        FDT( make_cpus_node(gc, fdt, info, ainfo) );
>          FDT( make_psci_node(gc, fdt) );
>  
>          FDT( make_memory_nodes(gc, fdt, info, dom) );
> -- 
> 2.43.0
> 
> 

