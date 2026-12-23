Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9A9606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCLGiieB
Received: from list by lists.xenproject.org with outflank-mailman.1545716.1720747 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9wT-0007by-FL; Wed, 23 Dec 2026 00:10:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545716.1720747; Wed, 23 Dec 2026 00:10:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9wT-0007br-Cg; Wed, 23 Dec 2026 00:10:53 +0000
Received: by outflank-mailman (input) for mailman id 1545716;
 Wed, 23 Dec 2026 00:10:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9wS-0007ag-3n
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:10:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9wR-004ZiR-H8
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:10:51 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b113f-e002-0a2a0a5209dd-0a2a450183a0-38
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:10:51 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b118a-5bcc-0a2a45010019-ac6904fe9bba-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:10:51 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9A54960576;
 Wed, 23 Dec 2026 00:10:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762591F000D9;
 Wed, 23 Dec 2026 00:10:47 +0000 (UTC)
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
	s=k20260515; t=1797984649;
	bh=kDU/hPOmCXQEJr/hGkS2wZyPRiVm9rnwPedT+AsBmMU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dCLGiieB+SjOxzEncZ+ReyGvumXXt610jZIEoDk0a4+6s0lHfZ0OOajwh8lpTGTTL
	 qR6HQ6VvyNWvm7YWSxqQvKj3KzLtnICOp9Is9iEwWeTNRAe0q0xf08XrqWKqcXiWjV
	 NabrRNMhfDOdDC/ah19FD9xWTQAeSwAjrKNupaM4OtIo21s8n+2XCC83FKwjF3LAr2
	 UII9DD1JlQZHmzlVyjcJPFM3wyIFUO657+Y6rNDEUFDplWeN1qx7yDS7BV0RYVzJHN
	 sF3I03y/woRXWinFOR3YQCkB4qPQwblOYgE9dcmjhbhlbubqxQUcPf4AE6Mg4KN01D
	 ty8LXLqTXtrdQ==
Date: Tue, 22 Dec 2026 16:10:46 -0800 (PST)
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
Subject: Re: [PATCH v4 12/30] xen/arm: acpi: Parse CPU NUMA node information
 from MADT and SRAT
In-Reply-To: <20261221112107.338468-13-taka@valinux.co.jp>
Message-ID: <551e7f3f-95eb-d60d-7bab-0d935ed50de8@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-13-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797984651-4F3425FD-5230389C/0/0
X-purgate-type: clean
X-purgate-size: 8412
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> During Xen boot, extract the NUMA node assignment for each CPU
> using the ACPI MADT GICC and SRAT GICC Affinity structures.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> 
>  xen/arch/arm/acpi/boot.c        | 60 +++++++++++++++++++++++++++++++++
>  xen/drivers/acpi/Makefile       |  2 ++
>  xen/drivers/acpi/cpu-acpiid.c   | 36 ++++++++++++++++++++
>  xen/drivers/acpi/cpu-topology.c | 15 +--------
>  xen/include/xen/acpi.h          | 17 ++++++++--
>  5 files changed, 114 insertions(+), 16 deletions(-)
>  create mode 100644 xen/drivers/acpi/cpu-acpiid.c
> 
> diff --git a/xen/arch/arm/acpi/boot.c b/xen/arch/arm/acpi/boot.c
> index fc7ecb5749..917587763c 100644
> --- a/xen/arch/arm/acpi/boot.c
> +++ b/xen/arch/arm/acpi/boot.c
> @@ -140,6 +140,55 @@ acpi_parse_gic_cpu_interface(struct acpi_subtable_header *header,
>      return 0;
>  }
>  
> +#ifdef CONFIG_ACPI_NUMA
> +static int __init
> +acpi_parse_gicc_affinity(struct acpi_subtable_header *table_header,
> +                         const unsigned long end)
> +{
> +    const struct acpi_srat_gicc_affinity *pa =
> +        container_of(table_header, struct acpi_srat_gicc_affinity, header);
> +    nodeid_t node;
> +    unsigned int cpu;
> +
> +    if ( table_header->length < sizeof(*pa) ||
> +         (unsigned long)table_header + sizeof(*pa) > end )
> +        return -EINVAL;
> +
> +    if ( !(pa->flags & ACPI_SRAT_GICC_ENABLED) )
> +        return 0;
> +
> +    node = setup_node(pa->proximity_domain);
> +    if ( node == NUMA_NO_NODE )
> +    {
> +        printk(XENLOG_WARNING "SRAT: Failed to setup node for PXM %u\n",
> +               pa->proximity_domain);
> +        return -EINVAL;
> +    }

This runs from acpi_smp_init_cpus(), after numa_initmem_init() has
already brought the nodes online. A node with CPUs but no memory is
created here too late: it is never brought online, and its CPUs end
up on an offline node.

Please create the gicc nodes earlier, in acpi_numa_arch_fixup(). Here we
can just use pxm_to_node() and skip the entry if the node is not online.


> +    for_each_possible_cpu(cpu)
> +    {
> +        if ( acpi_cpu_to_acpiid(cpu) == pa->acpi_processor_uid )
> +        {
> +            if ( (cpu == 0) && (node != 0) )
> +            {
> +                printk(XENLOG_WARNING
> +                       "The boot cpu belongs to Numa node %u\n", node);
> +                clear_node_cpumask(0);
> +            }
> +
> +            numa_set_node(cpu, node);
> +            numa_add_cpu(cpu);
> +            return 0;
> +        }
> +    }
> +
> +    dprintk(XENLOG_INFO, "SRAT: GICC UID %u not found in enabled CPUs\n",
> +            pa->acpi_processor_uid);
> +
> +    return 0;
> +}
> +#endif /* CONFIG_ACPI_NUMA */
> +
>  /* Parse GIC cpu interface entries in MADT for SMP init */
>  void __init acpi_smp_init_cpus(void)
>  {
> @@ -168,6 +217,17 @@ void __init acpi_smp_init_cpus(void)
>      for ( i = 0; i < enabled_cpus; i++ )
>          cpumask_set_cpu(i, &cpu_possible_map);
>  
> +#ifdef CONFIG_ACPI_NUMA
> +    if ( !numa_disabled() )
> +    {
> +        count = acpi_table_parse_srat(ACPI_SRAT_TYPE_GICC_AFFINITY,
> +                                      acpi_parse_gicc_affinity, 0);

Only CPUs with a gicc affinity entry get a node. The others stay on node
0 (which could potentially even be offline) and are not in any
node_to_cpumask[]. Before parsing the SRAT, it would be better to put
every CPU on first_node(node_online_map) and numa_add_cpu() it, as for
DT. Then we could call clear_node_cpumask(cpu) for every CPU the SRAT
moves, not only CPU0.


> +        if ( count < 0 )
> +            printk(XENLOG_WARNING
> +                   "SRAT: Error parsing GICC affinity entries\n");
> +    }
> +#endif /* CONFIG_ACPI_NUMA */
> +
>      /* Make boot-up look pretty */
>      printk("%d CPUs enabled, %d CPUs total\n", enabled_cpus, total_cpus);
>  }
> diff --git a/xen/drivers/acpi/Makefile b/xen/drivers/acpi/Makefile
> index 60feac4b93..e4e89acb35 100644
> --- a/xen/drivers/acpi/Makefile
> +++ b/xen/drivers/acpi/Makefile
> @@ -3,6 +3,8 @@ obj-y += utilities/
>  obj-$(CONFIG_X86) += apei/
>  
>  obj-bin-y += tables.init.o
> +obj-$(CONFIG_ACPI_CPU_TOPOLOGY) += cpu-acpiid.init.o
> +obj-$(CONFIG_GENERIC_ACPI_NUMA) += cpu-acpiid.init.o
>  obj-$(CONFIG_ACPI_NUMA) += numa.o
>  obj-y += osl.o
>  obj-$(CONFIG_PM_STATS) += pmstat.o
> diff --git a/xen/drivers/acpi/cpu-acpiid.c b/xen/drivers/acpi/cpu-acpiid.c
> new file mode 100644
> index 0000000000..d1ec9cc2a5
> --- /dev/null
> +++ b/xen/drivers/acpi/cpu-acpiid.c
> @@ -0,0 +1,36 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
> +#include <xen/acpi.h>
> +#include <xen/init.h>
> +
> +static uint32_t __initdata map_cpu_acpiid[NR_CPUS] = {
> +    [0 ... NR_CPUS - 1] = INVALID_ACPIID
> +};
> +
> +/*
> + * The first argument 'cpu' is the logical CPU ID assigned by Xen,
> + * and the second argument 'acpi_id' the 32-bit ACPI processor ID.
> + */
> +void __init acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id)
> +{
> +    ASSERT(cpu < ARRAY_SIZE(map_cpu_acpiid));
> +
> +    map_cpu_acpiid[cpu] = acpi_id;
> +}
> +
> +uint32_t __init acpi_cpu_to_acpiid(unsigned int cpu)
> +{
> +    ASSERT(cpu < ARRAY_SIZE(map_cpu_acpiid));
> +
> +    return map_cpu_acpiid[cpu];
> +}
> +
> +/*
> + * Local variables:
> + * mode: C
> + * c-file-style: "BSD"
> + * c-basic-offset: 4
> + * tab-width: 4
> + * indent-tabs-mode: nil
> + * End:
> + */
> diff --git a/xen/drivers/acpi/cpu-topology.c b/xen/drivers/acpi/cpu-topology.c
> index d727e6f15e..29a2c72960 100644
> --- a/xen/drivers/acpi/cpu-topology.c
> +++ b/xen/drivers/acpi/cpu-topology.c
> @@ -8,19 +8,6 @@
>  
>  #define ACPI_PPTT_MAX_LEVELS 16
>  
> -static uint32_t __initdata map_cpu_acpiid[NR_CPUS] = {
> -    [0 ... NR_CPUS - 1] = INVALID_ACPIID
> -};
> -
> -/*
> - * The first argument 'cpu' is the logical CPU ID assigned by Xen,
> - * and the second argument 'acpi_id' the 32-bit ACPI processor ID.
> - */
> -void __init acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id)
> -{
> -    map_cpu_acpiid[cpu] = acpi_id;
> -}
> -
>  static unsigned int __init get_logical_id(unsigned int key,
>                                            unsigned int *map,
>                                            unsigned int *count)
> @@ -171,7 +158,7 @@ int __init acpi_init_cpu_topology(void)
>  
>      for_each_possible_cpu(cpu)
>      {
> -        uint32_t acpi_id = map_cpu_acpiid[cpu];
> +        uint32_t acpi_id = acpi_cpu_to_acpiid(cpu);
>          struct cpu_topology *topo = &cpu_topology[cpu];
>          const struct acpi_pptt_processor *proc;
>          unsigned int level;
> diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
> index 9eceefa82f..3754e510a0 100644
> --- a/xen/include/xen/acpi.h
> +++ b/xen/include/xen/acpi.h
> @@ -140,12 +140,10 @@ static inline int acpi_boot_table_init(void)
>  
>  #ifdef CONFIG_ACPI_CPU_TOPOLOGY
>  
> -void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id);
>  int acpi_init_cpu_topology(void);
>  
>  #else /* CONFIG_ACPI_CPU_TOPOLOGY */
>  
> -static inline void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id) {}
>  static inline int acpi_init_cpu_topology(void)
>  {
>      return -EOPNOTSUPP;
> @@ -153,6 +151,21 @@ static inline int acpi_init_cpu_topology(void)
>  
>  #endif /* CONFIG_ACPI_CPU_TOPOLOGY */
>  
> +#if defined(CONFIG_ACPI_CPU_TOPOLOGY) || defined(CONFIG_GENERIC_ACPI_NUMA)
> +
> +void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id);
> +uint32_t acpi_cpu_to_acpiid(unsigned int cpu);
> +
> +#else /* defined(CONFIG_ACPI_CPU_TOPOLOGY) || defined(CONFIG_GENERIC_ACPI_NUMA) */
> +
> +static inline void acpi_map_cpu_acpiid(unsigned int cpu, uint32_t acpi_id) {}
> +static inline uint32_t acpi_cpu_to_acpiid(unsigned int cpu)
> +{
> +    return INVALID_ACPIID;
> +}
> +
> +#endif /* defined(CONFIG_ACPI_CPU_TOPOLOGY) || defined(CONFIG_GENERIC_ACPI_NUMA) */
> +
>  #ifdef CONFIG_ACPI_NUMA
>  nodeid_t pxm_to_node(unsigned int pxm);
>  int acpi_numa_init(void);
> -- 
> 2.43.0
> 

