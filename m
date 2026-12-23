Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3085E606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNeLiM65
Received: from list by lists.xenproject.org with outflank-mailman.1545830.1720909 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAmk-0006Yi-Up; Wed, 23 Dec 2026 01:04:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545830.1720909; Wed, 23 Dec 2026 01:04:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAmk-0006Yb-Rn; Wed, 23 Dec 2026 01:04:54 +0000
Received: by outflank-mailman (input) for mailman id 1545830;
 Wed, 23 Dec 2026 01:04:53 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAmj-0006YT-OU
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:04:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAmj-008V1N-5E
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:04:53 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1e30-2eae-0a2a0a5409dd-0a2a4504d7dc-2
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:04:53 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1e33-b57f-0a2a45040019-aceafc1fe498-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:04:52 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0B74643B6E;
 Wed, 23 Dec 2026 01:04:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3C71F000D9;
 Wed, 23 Dec 2026 01:04:50 +0000 (UTC)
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
	s=k20260515; t=1797987890;
	bh=Fvd+fQ3RXa/kDWOVojtRau+tVlNGlvWwr/wIIhrwJgc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=TNeLiM65k4dXGQl3hDIne7VVt2+//6JXkcdkDPQY+I5sRgBVBKYdeABzBR3AiOHvq
	 J1IKjSg4ymLaK74GVxPOMsxXt6iOTQz42MwaAdameq3qbKhtXReMMj1blGV962ABRk
	 2SHLnbnNDFNslVXlAZB8k29M4ZxBaA+EABmh8R9ai5CyR9qEZ0TvgKqs5K9XFJ8Y3P
	 nnw4FFEOxwctYLznQaFYzL6a2rOcZf4CiGBjEUqycrXN0gVqqzv6gX3Uak2QzotZrn
	 vH8zgOEHQbg155pcq2IYuk1k+Lg6inukuJTwTfpTUq1PoineGM+fCAxMyx3Ann3neV
	 daIFff0/Bu82A==
Date: Tue, 22 Dec 2026 17:04:49 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v4 30/30] tools/libxl: Create 'distance-map' node in DomU
 Device Tree
In-Reply-To: <20261221112107.338468-31-taka@valinux.co.jp>
Message-ID: <98d7c665-02d3-00f9-3f5c-bbefd613aa78@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-31-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797987893-C2AC8B50-5D6F7294/0/0
X-purgate-type: clean
X-purgate-size: 2627
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Create the 'distance-map' node in the Device Tree passed to DomU.
> This information is retrieved from the virtual NUMA configuration
> in the xl domain configuration file.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
>  tools/libs/light/libxl_arm.c | 35 +++++++++++++++++++++++++++++++++++
>  1 file changed, 35 insertions(+)
> 
> diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
> index 46deaf2e19..18f0a7cd13 100644
> --- a/tools/libs/light/libxl_arm.c
> +++ b/tools/libs/light/libxl_arm.c
> @@ -762,6 +762,39 @@ static int make_memory_nodes(libxl__gc *gc, void *fdt,
>      return 0;
>  }
>  
> +static int make_numa_distance_map(libxl__gc *gc, void *fdt,
> +                                  const libxl_domain_build_info *b_info)
> +{
> +    int i, j;
> +    uint32_t *matrix;
> +    int nr_nodes = b_info->num_vnuma_nodes;
> +    int idx = 0;
> +    int res;
> +
> +    if (nr_nodes == 0) return 0;
> +
> +    res = fdt_begin_node(fdt, "distance-map");
> +    if (res) return res;
> +
> +    res = fdt_property_string(fdt, "compatible", "numa-distance-map-v1");
> +    if (res) return res;
> +
> +    matrix = libxl__malloc(gc, sizeof(*matrix) * nr_nodes * nr_nodes * 3);
> +
> +    for (i = 0; i < nr_nodes; i++) {
> +        for (j = 0; j < nr_nodes; j++) {
> +            matrix[idx++] = cpu_to_fdt32(i);
> +            matrix[idx++] = cpu_to_fdt32(j);
> +            matrix[idx++] = cpu_to_fdt32(b_info->vnuma_nodes[i].distances[j]);

If the config has no "vdistances=", xl leaves every distance at 0 and
libxl accepts it. The guest then gets a distance-map of zeros, which
Linux rejects, and it turns NUMA off entirely.

Please check the distances first and leave out the distance-map if they
are invalid, so the guest falls back to its defaults.



> +        }
> +    }
> +
> +    res = fdt_property(fdt, "distance-matrix", matrix, sizeof(*matrix) * idx);
> +    if (res) return res;
> +
> +    return fdt_end_node(fdt);
> +}
> +
>  static int make_gicv2_node(libxl__gc *gc, void *fdt,
>                             uint64_t gicd_base, uint64_t gicd_size,
>                             uint64_t gicc_base, uint64_t gicc_size)
> @@ -1431,6 +1464,8 @@ next_resize:
>  
>          FDT( make_memory_nodes(gc, fdt, info, dom) );
>  
> +        FDT( make_numa_distance_map(gc, fdt, info) );
> +
>          switch (info->arch_arm.gic_version) {
>          case LIBXL_GIC_VERSION_V2:
>              FDT( make_gicv2_node(gc, fdt,
> -- 
> 2.43.0
> 
> 

