Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC625606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiLlV8Ic
Received: from list by lists.xenproject.org with outflank-mailman.1545671.1720695 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9fL-0001Dd-GG; Tue, 22 Dec 2026 23:53:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545671.1720695; Tue, 22 Dec 2026 23:53:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9fL-0001DS-Bz; Tue, 22 Dec 2026 23:53:11 +0000
Received: by outflank-mailman (input) for mailman id 1545671;
 Tue, 22 Dec 2026 23:53:10 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9fJ-0001DM-UX
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:53:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9fJ-008Lnw-Bd
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:53:09 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0c67-bab6-0a2a0a5309dd-0a2a4504b622-36
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:53:09 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0d63-b57f-0a2a45040019-aceafc1fa06c-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:53:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3500440670;
 Tue, 22 Dec 2026 23:53:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC7B11F000D9;
 Tue, 22 Dec 2026 23:53:04 +0000 (UTC)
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
	s=k20260515; t=1797983587;
	bh=/IwV66qr0IFhP5ee/9qLp9XF4vitsPNhOpUhvEOkds0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZiLlV8Icjb06fg8DPBWEw1eqpfvQvQbOsDE7U1eBw5K/HUqzre6bQjvyt2VPnsxci
	 /8ki9LgMP3aEiQ9zDyJkGftayVVZQCujpogBAV63KCTcYV6giXG996DUJwn3LfTDFh
	 +LkUSIbBHa6InmW5STvlGgn4w2gZwvSBFAIwf6z6ZqvLRiwroPtoymflzyRP+uVV60
	 H98BQ2NBaOcXrLwOxJLAjxHLF40iLMBXD6bptqDDbFLA1tTk0c6GxU9Kx+nnz3QwU1
	 yb4Aetnd1x2wmKZ7vTKqC1/O50VOgtpExfTd0pDofekTMd4Jrk+roMCqeMkS+/Wjpi
	 ozbPZGymf6bhA==
Date: Tue, 22 Dec 2026 15:53:02 -0800 (PST)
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
Subject: Re: [PATCH v4 05/30] xen/device-tree: Read NUMA node distance from
 Device Tree 'distance-map'
In-Reply-To: <20261221112107.338468-6-taka@valinux.co.jp>
Message-ID: <81a29d79-9a5c-b05f-69a2-94effcff4a48@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-6-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797983589-504DBB50-5FDF0D89/0/0
X-purgate-type: clean
X-purgate-size: 8905
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Read the distance between NUMA nodes from the Device Tree's
> 'distance-map' node.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
> Changes in v4:
> - Dispatch to `dt_numa_parse_distance_map_v1()` on `numa-distance-map-v1`
>   in `dt_numa_distance_table_init()` to prepare for a future
>   `numa-distance-map-v2` binding.
> - Do not log an error when a `distance-map` node is absent from the
>   Device Tree.
> 
>  xen/arch/arm/numa.c           |  5 ---
>  xen/arch/arm/setup.c          |  2 ++
>  xen/common/Makefile           |  1 +
>  xen/common/device-tree/numa.c | 59 +++++++++++++++++++++++++++++++
>  xen/common/gen-numa.c         | 66 +++++++++++++++++++++++++++++++++++
>  xen/include/xen/dt-numa.h     |  2 ++
>  xen/include/xen/numa.h        |  7 ++++
>  7 files changed, 137 insertions(+), 5 deletions(-)
>  create mode 100644 xen/common/gen-numa.c
> 
> diff --git a/xen/arch/arm/numa.c b/xen/arch/arm/numa.c
> index d3a332fb5d..145f38cb04 100644
> --- a/xen/arch/arm/numa.c
> +++ b/xen/arch/arm/numa.c
> @@ -22,11 +22,6 @@ unsigned int numa_node_to_arch_nid(nodeid_t n)
>      return numa_node_to_dt_nid(n);
>  }
>  
> -uint8_t __node_distance(nodeid_t a, nodeid_t b)
> -{
> -    return 10;  /* temporary */
> -}
> -
>  int __init arch_numa_setup(const char *opt)
>  {
>      /* parse "numa=" option */
> diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
> index f55c259cb1..0746ebea7d 100644
> --- a/xen/arch/arm/setup.c
> +++ b/xen/arch/arm/setup.c
> @@ -364,6 +364,8 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
>          device_tree_flattened = NULL;
>      }
>  
> +    numa_distance_table_init();
> +
>      init_IRQ();
>  
>      platform_init();
> diff --git a/xen/common/Makefile b/xen/common/Makefile
> index 25a9feef10..fcbf329316 100644
> --- a/xen/common/Makefile
> +++ b/xen/common/Makefile
> @@ -17,6 +17,7 @@ obj-y += domid.o
>  obj-$(CONFIG_HAS_SHARED_INFO) += event_2l.o
>  obj-y += event_channel.o
>  obj-$(CONFIG_EVTCHN_FIFO) += event_fifo.o
> +obj-$(CONFIG_GENERIC_NUMA) += gen-numa.o
>  obj-$(CONFIG_GRANT_TABLE) += grant_table.o
>  obj-y += gzip/
>  obj-$(CONFIG_HYPFS) += hypfs.o
> diff --git a/xen/common/device-tree/numa.c b/xen/common/device-tree/numa.c
> index a3e61d4c64..5094fbe92f 100644
> --- a/xen/common/device-tree/numa.c
> +++ b/xen/common/device-tree/numa.c
> @@ -3,10 +3,69 @@
>  #include <xen/bootinfo.h>
>  #include <xen/bootfdt.h>
>  #include <xen/device_tree.h>
> +#include <xen/errno.h>
>  #include <xen/init.h>
>  #include <xen/libfdt/libfdt.h>
> +#include <xen/nodemask.h>
>  #include <xen/numa.h>
>  
> +/*
> + * Derived from Linux kernel 7.0's $drivers/of/of_numa.c
> + * Parse the '/distance-map' node from the flattened device tree
> + * and extract the 3-tuple triplets <node-a, node-b, distance>.
> + */
> +static void __init dt_numa_parse_distance_map_v1(const void *fdt, int node)
> +{
> +    const struct fdt_property *prop;
> +    const __be32 *matrix;
> +    int len = 0;
> +    unsigned int entry_count;
> +    unsigned int i;
> +
> +    prop = fdt_get_property(fdt, node, "distance-matrix", &len);
> +    if ( !prop || len <= 0 )
> +    {
> +        return;
> +    }
> +
> +    matrix = (const __be32 *)prop->data;
> +    entry_count = len / sizeof(*matrix);
> +
> +    if ( entry_count % 3 )
> +    {
> +        printk(XENLOG_WARNING "Invalid distance-matrix\n");
> +        return;
> +    }
> +
> +    for ( i = 0; i + 2 < entry_count; i += 3 )
> +    {
> +        unsigned int nodea, nodeb, distance;
> +
> +        nodea = dt_next_cell(1, &matrix);
> +        nodeb = dt_next_cell(1, &matrix);
> +        distance = dt_next_cell(1, &matrix);
> +
> +        numa_set_distance(nodea, nodeb, distance);
> +
> +        /* Set default distance of node B->A same as A->B */
> +        if ( nodeb > nodea )
> +            numa_set_distance(nodeb, nodea, distance);
> +    }
> +}
> +
> +void __init dt_numa_distance_table_init(void)
> +{
> +    const void *fdt = device_tree_flattened;
> +    int node;
> +
> +    node = fdt_path_offset(fdt, "/distance-map");
> +    if ( node < 0 )
> +        return;
> +
> +    if ( fdt_node_check_compatible(fdt, node, "numa-distance-map-v1") == 0 )
> +        dt_numa_parse_distance_map_v1(fdt, node);
> +}
> +
>  /*
>   * Initialize memory affinity by registering bootinfo memory banks into Xen's
>   * NUMA subsystem.
> diff --git a/xen/common/gen-numa.c b/xen/common/gen-numa.c
> new file mode 100644
> index 0000000000..0f887c01cd
> --- /dev/null
> +++ b/xen/common/gen-numa.c
> @@ -0,0 +1,66 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/*
> + * Derived from Linux kernel 7.0's $mm/numa_memblks.c
> + */
> +
> +#include <xen/acpi.h>
> +#include <xen/dt-numa.h>
> +#include <xen/init.h>
> +#include <xen/nodemask.h>
> +#include <xen/numa.h>
> +#include <xen/xvmalloc.h>
> +
> +static uint8_t *__ro_after_init numa_distance;
> +
> +uint8_t __node_distance(nodeid_t from, nodeid_t to)
> +{
> +    const unsigned int nr_nodes = last_node(node_online_map) + 1;
> +
> +    /* Out-of-bounds or invalid nodes */
> +    if ( from >= nr_nodes || to >= nr_nodes )
> +        return NUMA_NO_DISTANCE;
> +
> +    if ( numa_distance )
> +        return numa_distance[from * nr_nodes + to];
> +
> +    return from == to ? NUMA_LOCAL_DISTANCE : NUMA_REMOTE_DISTANCE;
> +}
> +
> +void __init numa_set_distance(unsigned int from, unsigned int to,
> +                              unsigned int distance)
> +{
> +    const unsigned int nr_nodes = last_node(node_online_map) + 1;
> +
> +    if ( (from == to && distance != NUMA_LOCAL_DISTANCE) ||
> +         (from != to && distance <= NUMA_LOCAL_DISTANCE) ||
> +         distance > NUMA_NO_DISTANCE || from >= nr_nodes || to >= nr_nodes )
> +        printk(XENLOG_WARNING "Invalid distance[node%u -> node%u] = %u\n",
> +               from, to, distance);
> +    else if ( numa_distance )
> +        numa_distance[from * nr_nodes + to] = distance;
> +}
> +
> +void __init numa_distance_table_init(void)
> +{
> +    const unsigned int nr_nodes = last_node(node_online_map) + 1;
> +    unsigned int i, j;
> +
> +    numa_distance = xvmalloc_array(uint8_t, nr_nodes, nr_nodes);
> +    if ( !numa_distance )
> +    {
> +        printk(XENLOG_ERR
> +               "Failed to allocate memory for numa distance-map table\n");
> +        return;
> +    }
> +
> +    /* Fill with the default distances */
> +    for ( i = 0; i < nr_nodes; i++ )
> +        for ( j = 0; j < nr_nodes; j++ )
> +            numa_distance[i * nr_nodes + j] =
> +                i == j ? NUMA_LOCAL_DISTANCE : NUMA_REMOTE_DISTANCE;
> +
> +    if ( acpi_disabled )
> +        dt_numa_distance_table_init();
> +    else
> +        ; /* TODO: Initialize the distance-map table with ACPI SLIT */
> +}
> diff --git a/xen/include/xen/dt-numa.h b/xen/include/xen/dt-numa.h
> index 6f9fc762dd..6acb18ca25 100644
> --- a/xen/include/xen/dt-numa.h
> +++ b/xen/include/xen/dt-numa.h
> @@ -8,10 +8,12 @@
>  #ifdef CONFIG_DEVICE_TREE_NUMA
>  
>  void dt_numa_memory_affinity_init(void);
> +void dt_numa_distance_table_init(void);
>  
>  #else /* CONFIG_DEVICE_TREE_NUMA */
>  
>  static inline void dt_numa_memory_affinity_init(void) {}
> +static inline void dt_numa_distance_table_init(void) {}
>  
>  #endif /* CONFIG_DEVICE_TREE_NUMA */
>  
> diff --git a/xen/include/xen/numa.h b/xen/include/xen/numa.h
> index 0c24b65bb9..97aefab0d2 100644
> --- a/xen/include/xen/numa.h
> +++ b/xen/include/xen/numa.h
> @@ -13,6 +13,8 @@ typedef uint8_t nodeid_t;
>  
>  #define NUMA_NO_NODE     0xFF
>  #define NUMA_NO_DISTANCE 0xFF
> +#define NUMA_LOCAL_DISTANCE      10
> +#define NUMA_REMOTE_DISTANCE     20
>  
>  #ifdef CONFIG_NR_NUMA_NODES
>  #define MAX_NUMNODES CONFIG_NR_NUMA_NODES
> @@ -137,6 +139,10 @@ extern bool numa_update_node_memblks(nodeid_t node, unsigned int arch_nid,
>                                       paddr_t start, paddr_t size, bool hotplug);
>  extern void numa_set_processor_nodes_parsed(nodeid_t node);
>  
> +extern void numa_set_distance(unsigned int from, unsigned int to,
> +                              unsigned int distance);
> +extern void numa_distance_table_init(void);
> +
>  #else
>  
>  /* Fake one node for now. See also node_online_map. */
> @@ -163,6 +169,7 @@ static inline nodeid_t mfn_to_nid(mfn_t mfn)
>  
>  static inline void numa_initmem_init(unsigned long start_pfn,
>                                       unsigned long end_pfn) {}
> +static inline void numa_distance_table_init(void) {}
>  
>  #endif
>  
> -- 
> 2.43.0
> 

