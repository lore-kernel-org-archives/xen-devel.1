Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096B1606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9cy7OF1
Received: from list by lists.xenproject.org with outflank-mailman.1545720.1720757 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9xb-00083S-Nt; Wed, 23 Dec 2026 00:12:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545720.1720757; Wed, 23 Dec 2026 00:12:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9xb-00083L-LG; Wed, 23 Dec 2026 00:12:03 +0000
Received: by outflank-mailman (input) for mailman id 1545720;
 Wed, 23 Dec 2026 00:12:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9xa-00083D-Kk
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:12:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9xZ-00AgXl-Fs
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:12:01 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b11bd-8faa-0a2a0a5109dd-0a2a45048834-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:12:01 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b11cf-b57f-0a2a45040019-aceafc1fac46-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:12:01 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 552D74396E;
 Wed, 23 Dec 2026 00:11:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E48F21F000D9;
 Wed, 23 Dec 2026 00:11:57 +0000 (UTC)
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
	s=k20260515; t=1797984719;
	bh=FYLrNzKxOYlAG0hyVDyZKQ6mzgiuOLE38k7s5jyshek=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=V9cy7OF18j8Z2PD8kh8kmeNaNg5jytzL9TNqNwX9bEjHZxPI5yyYpnmp8Mz+bh/D+
	 Fl+GEd4hFBfhOEdnBwWYXzDBkUoQhf1RkZuRXezBB0Yn5oS7tmbknUV/uBQUA4ymFL
	 G6qe6md1pyzPdv3+4riim97up0lwCXWNfd04z/xAFCrn2dnbHaV4k8z67KC8PE1bxR
	 MhQc2oMDBkWa74icnl4aoP393gPGPWKFCdyD4+N4n+uDpWzLeDU7MSKoq+X2F/TUc+
	 AAuYmvuDyeX/6QMv9lnyQ3qLzb2nGPayI8W36stZzaB8cCYognPNpPewOO5ajUJXiB
	 Ab3OayC6PWh9w==
Date: Tue, 22 Dec 2026 16:11:57 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 13/30] xen/acpi: Read NUMA node distance from ACPI
 SLIT
In-Reply-To: <20261221112107.338468-14-taka@valinux.co.jp>
Message-ID: <e536d1f4-7241-4990-c088-26ac5f33270a@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-14-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797984721-C1ED6B50-1E3719A3/0/0
X-purgate-type: clean
X-purgate-size: 4321
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Read the relative distance information between NUMA nodes from
> the ACPI SLIT and register it in the same distance table used
> when parsing the Device Tree distance-map node.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> 
>  xen/common/gen-numa.c   |  2 +-
>  xen/drivers/acpi/srat.c | 56 +++++++++++++++++++++++++++++++++++++++++
>  xen/include/xen/acpi.h  |  2 ++
>  3 files changed, 59 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/common/gen-numa.c b/xen/common/gen-numa.c
> index 4c2283fb18..65fa4b10bc 100644
> --- a/xen/common/gen-numa.c
> +++ b/xen/common/gen-numa.c
> @@ -62,7 +62,7 @@ void __init numa_distance_table_init(void)
>      if ( acpi_disabled )
>          dt_numa_distance_table_init();
>      else
> -        ; /* TODO: Initialize the distance-map table with ACPI SLIT */
> +        acpi_numa_distance_table_init();
>  }
>  
>  unsigned int numa_node_to_arch_nid(nodeid_t n)
> diff --git a/xen/drivers/acpi/srat.c b/xen/drivers/acpi/srat.c
> index 4731c036a5..4ef0e19cf2 100644
> --- a/xen/drivers/acpi/srat.c
> +++ b/xen/drivers/acpi/srat.c
> @@ -7,6 +7,7 @@
>  #include <xen/bootinfo.h>
>  #include <xen/init.h>
>  #include <xen/lib.h>
> +#include <xen/nodemask.h>
>  #include <xen/numa.h>
>  
>  struct pxm2node {
> @@ -89,6 +90,61 @@ nodeid_t __init setup_node(uint32_t pxm)
>  
>  void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
>  {
> +    /* Do nothing at this point */
> +}
> +
> +void __init acpi_numa_distance_table_init(void)
> +{
> +    struct acpi_table_header *table_header;
> +    const struct acpi_table_slit *slit;
> +    acpi_status status = acpi_get_table(ACPI_SIG_SLIT, 0, &table_header);
> +    const size_t base_size = offsetof(struct acpi_table_slit, entry);
> +    uint64_t localities;
> +    unsigned int i, j;
> +
> +    if ( ACPI_FAILURE(status) )
> +        /* A missing SLIT is benign. */
> +        return;
> +
> +    if ( table_header->length < base_size )
> +    {
> +        printk(XENLOG_WARNING "SLIT: Table length (%u) is too small\n",
> +               table_header->length);
> +        return;
> +    }
> +
> +    slit = container_of(table_header, const struct acpi_table_slit, header);
> +    localities = slit->locality_count;
> +
> +    /* Validate table length (guarding against 64-bit multiplication overflow) */
> +    if ( !localities || localities > UINT32_MAX ||
> +         localities * localities > table_header->length - base_size )
> +    {
> +        printk(XENLOG_WARNING
> +               "SLIT: Invalid locality_count (%"PRIu64") for table length %u\n",
> +               localities, table_header->length);
> +        return;
> +    }
> +
> +    /* Systems supporting SLIT guarantee contiguous PXM values (0 .. N-1) */
> +    for ( i = 0; i < localities; i++ )
> +    {
> +        const nodeid_t from_node = pxm_to_node(i);
> +
> +        if ( from_node == NUMA_NO_NODE )
> +            continue;
> +
> +        for ( j = 0; j < localities; j++ )
> +        {
> +            const nodeid_t to_node = pxm_to_node(j);
> +
> +            if ( to_node == NUMA_NO_NODE )
> +                continue;
> +
> +            numa_set_distance(from_node, to_node,
> +                              slit->entry[localities * i + j]);
> +        }
> +    }
>  }
>  
>  static int __init membank_assign_numa_node(struct membanks *mem,
> diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
> index 3754e510a0..aa191f039a 100644
> --- a/xen/include/xen/acpi.h
> +++ b/xen/include/xen/acpi.h
> @@ -171,9 +171,11 @@ nodeid_t pxm_to_node(unsigned int pxm);
>  int acpi_numa_init(void);
>  nodeid_t setup_node(unsigned int pxm);
>  unsigned int numa_node_to_pxm(nodeid_t n);
> +void acpi_numa_distance_table_init(void);
>  #else /* CONFIG_ACPI_NUMA */
>  static inline int acpi_numa_init(void) {return 0;}
>  #define numa_node_to_pxm(n) (n)
> +static inline void acpi_numa_distance_table_init(void) {}
>  #endif /* CONFIG_ACPI_NUMA */
>  
>  int get_cpu_id(u32 acpi_id);
> -- 
> 2.43.0
> 

