Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05E9606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvJBJHff
Received: from list by lists.xenproject.org with outflank-mailman.1545650.1720667 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9WS-0006wL-5a; Tue, 22 Dec 2026 23:44:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545650.1720667; Tue, 22 Dec 2026 23:44:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9WS-0006wE-23; Tue, 22 Dec 2026 23:44:00 +0000
Received: by outflank-mailman (input) for mailman id 1545650;
 Tue, 22 Dec 2026 23:43:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9WQ-0006w8-K1
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:43:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9WQ-000N7U-0y
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:43:58 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0b0c-e002-0a2a0a5209dd-0a2a450186de-16
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:43:57 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0b3c-5bcc-0a2a45010019-aceafc1fc16a-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:43:57 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8D48A41999;
 Tue, 22 Dec 2026 23:43:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8957C1F000D9;
 Tue, 22 Dec 2026 23:43:53 +0000 (UTC)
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
	s=k20260515; t=1797983035;
	bh=MnxfAIc55a/FzDVuf6hWfyTDhD6cGd5ts6VvRWTTVJ0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=kvJBJHff1oG+x2xoMzyToCFO3x8TAi0msoi9BrXeHqOx8DD2tA2iMYjV4adVF5saS
	 beCDQ8XoFry7rbgc0BFDx13s6XzLO5KhqsZUF3YjlcHQ8CUMjpPgF8z4YQB9s+YtzD
	 U/LxYetV7juqbZkJhSkoznDAma1v8YtwBP6KpMhRWxcPjHrRE5CWZJzIkZSrhY3ZZE
	 zJZwIPjXRNkYf8By8YnveSeYj8d7TmXfJ1WZ77yvGd5Ww/Olq0WOSO4VfV0aOSmQS1
	 HSyba8N7LCU1g3oQthwCxBizwWsMk+nwCzWRe0CSMGuIO78TTEocimCDbF8uAWmcd+
	 HKEvNcsJ6YArA==
Date: Tue, 22 Dec 2026 15:43:51 -0800 (PST)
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
Subject: Re: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
In-Reply-To: <20261221112107.338468-3-taka@valinux.co.jp>
Message-ID: <5b8ae3ad-6ed9-95e7-f344-bcf286f3accf@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-3-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797983037-4E5455FD-BA84D15E/0/0
X-purgate-type: clean
X-purgate-size: 13073
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Introduce the CONFIG_DEVICE_TREE_NUMA configuration option for
> Device Tree-based NUMA support. This option enables CONFIG_GENERIC_NUMA,
> which in turn automatically selects CONFIG_NUMA. While this option is
> currently restricted to the ARM architecture, it is designed to be
> selectable for RISC-V and PPC in the future.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Allow selecting the NUMA Kconfig options without `CONFIG_UNSUPPORTED`.
> - Validate `numa-node-id` values for memory and CPU nodes.
> 
>  xen/arch/arm/Kconfig                  |  1 +
>  xen/arch/arm/setup.c                  |  6 +++++
>  xen/arch/arm/smpboot.c                |  2 ++
>  xen/common/Kconfig                    | 19 ++++++++++++++
>  xen/common/device-tree/Makefile       |  1 +
>  xen/common/device-tree/bootinfo-fdt.c | 33 ++++++++++++++++++++++++
>  xen/common/device-tree/numa.c         | 37 +++++++++++++++++++++++++++
>  xen/common/numa.c                     |  1 +
>  xen/include/xen/bootinfo.h            | 23 +++++++++++++++++
>  xen/include/xen/dt-numa.h             | 10 ++++++++
>  xen/include/xen/numa.h                |  4 +++
>  11 files changed, 137 insertions(+)
>  create mode 100644 xen/common/device-tree/numa.c
> 
> diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
> index 9b744e5012..66c820269d 100644
> --- a/xen/arch/arm/Kconfig
> +++ b/xen/arch/arm/Kconfig
> @@ -23,6 +23,7 @@ config ARM
>  	select HAS_DOM0LESS
>  	select HAS_HWDOM_SYSTEM_SUSPEND if !MPU
>  	select HAS_GENERIC_CPU_TOPOLOGY
> +	select HAS_GENERIC_NUMA
>  	select HAS_GRANT_CACHE_FLUSH if GRANT_TABLE
>  	select HAS_SHARED_INFO
>  	select HAS_STACK_PROTECTOR

At this point, nothing on Arm calls numa_add_cpu(), so
with DEVICE_TREE_NUMA=y every node_to_cpumask[] is empty and credit's
load balancing finds no CPU to pull work from. And arm32's setup_mm()
hands memory to the heap before numa_initmem_init() runs. Probably we
should move this change to the next patch.

Also, it should be "if ARM_64" ?



> diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
> index 1e7e3ca7db..f55c259cb1 100644
> --- a/xen/arch/arm/setup.c
> +++ b/xen/arch/arm/setup.c
> @@ -21,6 +21,7 @@
>  #include <xen/serial.h>
>  #include <xen/sched.h>
>  #include <xen/console.h>
> +#include <xen/dt-numa.h>
>  #include <xen/err.h>
>  #include <xen/init.h>
>  #include <xen/irq.h>
> @@ -338,6 +339,11 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
>      /* Parse the ACPI tables for possible boot-time configuration */
>      acpi_boot_table_init();
>  
> +    if ( acpi_disabled )
> +        dt_numa_memory_affinity_init();
> +
> +    numa_initmem_init(0x0UL, 0x1UL << (PADDR_BITS - 12));

On the non-numa path this makes node 0 span the whole physical address
space. I think it should be the end of RAM instead:

  numa_initmem_init(0x0UL, max_page)


>      end_boot_allocator();
>  
>      /*
> diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
> index 93e3245ae4..9db1021ea6 100644
> --- a/xen/arch/arm/smpboot.c
> +++ b/xen/arch/arm/smpboot.c
> @@ -50,8 +50,10 @@ integer_param("maxcpus", max_cpus);
>  /* CPU logical map: map xen cpuid to an MPIDR */
>  register_t __cpu_logical_map[NR_CPUS] = { [0 ... NR_CPUS-1] = MPIDR_INVALID };
>  
> +#ifndef CONFIG_NUMA
>  /* Fake one node for now. See also xen/numa.h */
>  nodemask_t __read_mostly node_online_map = { { [0] = 1UL } };
> +#endif /* CONFIG_NUMA */
>  
>  /* Xen stack for bringing up the first CPU. */
>  static unsigned char __initdata cpu0_boot_stack[STACK_SIZE]
> diff --git a/xen/common/Kconfig b/xen/common/Kconfig
> index 7707048032..79694d9356 100644
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -149,6 +149,9 @@ config HAS_FAST_MULTIPLY
>  config HAS_GENERIC_CPU_TOPOLOGY
>  	bool
>  
> +config HAS_GENERIC_NUMA
> +	bool
> +
>  config HAS_HWDOM_SYSTEM_SUSPEND
>  	bool
>  
> @@ -228,6 +231,22 @@ config ACPI_CPU_TOPOLOGY
>  config NUMA
>  	bool
>  
> +config GENERIC_NUMA
> +	bool
> +	select NUMA
> +
> +config DEVICE_TREE_NUMA
> +	bool "Device tree based NUMA support"
> +	depends on HAS_GENERIC_NUMA && DEVICE_TREE_PARSE
> +	select GENERIC_NUMA
> +	help
> +	  Device tree based NUMA support. The "numa-node-id" property in
> +	  the CPU and memory nodes of a Device Tree defines the NUMA node
> +	  to which they belong.
> +
> +	  Note: Implementation for parsing NUMA info from the ACPI SRAT
> +	  is currently missing.
> +
>  config STATIC_MEMORY
>  	bool "Static Allocation Support (UNSUPPORTED)" if UNSUPPORTED
>  	depends on HAS_STATIC_MEMORY
> diff --git a/xen/common/device-tree/Makefile b/xen/common/device-tree/Makefile
> index b15b3382d2..e154656780 100644
> --- a/xen/common/device-tree/Makefile
> +++ b/xen/common/device-tree/Makefile
> @@ -10,6 +10,7 @@ obj-$(CONFIG_OVERLAY_DTB) += dt-overlay.o
>  obj-$(CONFIG_DEVICE_TREE_DUMP) += fdt-dump.init.o
>  obj-$(CONFIG_HAS_DEVICE_TREE_DISCOVERY) += intc.o
>  obj-$(CONFIG_DOMAIN_BUILD_HELPERS) += kernel.o
> +obj-$(CONFIG_DEVICE_TREE_NUMA) += numa.init.o
>  obj-$(CONFIG_STATIC_EVTCHN) += static-evtchn.init.o
>  obj-$(CONFIG_STATIC_MEMORY) += static-memory.init.o
>  obj-$(CONFIG_STATIC_SHM) += static-shmem.init.o
> diff --git a/xen/common/device-tree/bootinfo-fdt.c b/xen/common/device-tree/bootinfo-fdt.c
> index 1064cea4e9..20317e1f03 100644
> --- a/xen/common/device-tree/bootinfo-fdt.c
> +++ b/xen/common/device-tree/bootinfo-fdt.c
> @@ -121,6 +121,9 @@ static int __init device_tree_get_meminfo(const void *fdt, int node,
>      const __be32 *cell;
>      u32 reg_cells = address_cells + size_cells;
>      paddr_t start, size;
> +#ifdef CONFIG_GENERIC_NUMA
> +    unsigned int nid;
> +#endif /* CONFIG_GENERIC_NUMA */
>  
>      if ( !device_tree_node_is_available(fdt, node) )
>          return 0;
> @@ -136,6 +139,20 @@ static int __init device_tree_get_meminfo(const void *fdt, int node,
>      if ( !prop )
>          return -ENOENT;
>  
> +#ifdef CONFIG_GENERIC_NUMA
> +    /*
> +     * When booted via EFI, the DT data provided to device_tree_get_meminfo()
> +     * does not include 'numa-node-id'. The memory NUMA node information
> +     * needs to be populated later from the ACPI SRAT in acpi_boot_table_init().
> +     */

On an EFI Device Tree boot (no ACPI) this information is never filled
in: the banks come from the EFI memory map, which has no node
information, and no SRAT is parsed. So all memory ends up on node 0,
while the CPUs still get their "numa-node-id" from the DT. Better to
disable DT NUMA on EFI boots for now, in dt_numa_memory_affinity_init()
if efi_enabled(EFI_BOOT).


> +    nid = device_tree_get_u32(fdt, node, "numa-node-id", 0);
> +    if ( nid >= MAX_NUMNODES )
> +    {
> +        printk("Warning: Numa node id %u exceeds maximum value\n", nid);
> +        nid = 0;
> +    }
> +#endif /* CONFIG_GENERIC_NUMA */
> +
>      cell = (const __be32 *)prop->data;
>      banks = fdt32_to_cpu(prop->len) / (reg_cells * sizeof (u32));
>  
> @@ -158,6 +175,7 @@ static int __init device_tree_get_meminfo(const void *fdt, int node,
>          mem->bank[mem->nr_banks].start = start;
>          mem->bank[mem->nr_banks].size = size;
>          mem->bank[mem->nr_banks].type = type;
> +        set_numa_nodeid(&mem->bank[mem->nr_banks], nid);
>          mem->nr_banks++;
>      }
>  
> @@ -579,6 +597,21 @@ int __init domain_fdt_begin_node(void *fdt, const char *name, uint64_t unit)
>      return fdt_begin_node(fdt, buf);
>  }
>  
> +#ifdef CONFIG_GENERIC_NUMA
> +int __init arch_get_ram_range(unsigned int idx, paddr_t *start, paddr_t *end)
> +{
> +    const struct membanks *mem = bootinfo_get_mem();
> +
> +    if ( idx >= mem->nr_banks )
> +        return -ENOENT;
> +
> +    *start = mem->bank[idx].start;
> +    *end = *start + mem->bank[idx].size;
> +
> +    return 0;
> +}
> +#endif /* CONFIG_GENERIC_NUMA */
> +
>  /*
>   * Local variables:
>   * mode: C
> diff --git a/xen/common/device-tree/numa.c b/xen/common/device-tree/numa.c
> new file mode 100644
> index 0000000000..a3e61d4c64
> --- /dev/null
> +++ b/xen/common/device-tree/numa.c
> @@ -0,0 +1,37 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */

For your information, Xen preferred license is GPL-2.0-only. Also later
on code from Linux is added to this file and the code from Linux is
GPL-2.0-only.


> +
> +#include <xen/bootinfo.h>
> +#include <xen/bootfdt.h>
> +#include <xen/device_tree.h>
> +#include <xen/init.h>
> +#include <xen/libfdt/libfdt.h>
> +#include <xen/numa.h>
> +
> +/*
> + * Initialize memory affinity by registering bootinfo memory banks into Xen's
> + * NUMA subsystem.
> + */
> +void __init dt_numa_memory_affinity_init(void)
> +{
> +    const struct membanks *mem = bootinfo_get_mem();
> +    unsigned int bank;
> +    nodeid_t nid;
> +
> +    numa_fw_nid_name = "DT";
> +
> +    for ( bank = 0 ; bank < mem->nr_banks; bank++ )
> +    {
> +        nid = get_numa_nodeid(&mem->bank[bank]);
> +
> +        if ( numa_memblks_available() )
> +            numa_update_node_memblks(nid, nid, mem->bank[bank].start,
> +                                     mem->bank[bank].size, false);

the return value is ignored


> +        else
> +        {
> +            dprintk(XENLOG_WARNING,
> +                "Too many numa entries, try bigger NR_NODE_MEMBLKS!\n");
> +            numa_fw_bad();
> +            break;
> +        }
> +    }

A node that has CPUs but no memory never comes online.
numa_process_nodes() only brings online nodes in memory_nodes_parsed or
processor_nodes_parsed, and only the memory banks are registered before
numa_initmem_init(): the CPUs are mapped to nodes later, in
dt_smp_init_cpus(). x86 calls numa_set_processor_nodes_parsed() while
parsing the SRAT CPU entries. It would be best to do the same here: walk
/cpus in the flattened DT and call numa_set_processor_nodes_parsed()
with each CPU's "numa-node-id".


> +}
> diff --git a/xen/common/numa.c b/xen/common/numa.c
> index 92f8f1cedc..79eb340694 100644
> --- a/xen/common/numa.c
> +++ b/xen/common/numa.c
> @@ -14,6 +14,7 @@
>  #include <xen/pfn.h>
>  #include <xen/sched.h>
>  #include <xen/softirq.h>
> +#include <xen/vmap.h>
>  #endif /* __XEN__ */
>  
>  static nodemask_t __initdata processor_nodes_parsed;
> diff --git a/xen/include/xen/bootinfo.h b/xen/include/xen/bootinfo.h
> index 60ef25f3cf..c5c5ce4c4b 100644
> --- a/xen/include/xen/bootinfo.h
> +++ b/xen/include/xen/bootinfo.h
> @@ -5,6 +5,7 @@
>  #include <xen/bootfdt.h>
>  #include <xen/kernel.h>
>  #include <xen/macros.h>
> +#include <xen/numa.h>
>  #include <xen/xmalloc.h>
>  
>  #define NR_MEM_BANKS 256
> @@ -55,6 +56,9 @@ struct shmem_membank_extra {
>  struct membank {
>      paddr_t start;
>      paddr_t size;
> +#ifdef CONFIG_GENERIC_NUMA
> +    nodeid_t numa_id;
> +#endif /* CONFIG_GENERIC_NUMA */
>      union {
>          enum membank_type type;
>  #ifdef CONFIG_STATIC_SHM
> @@ -222,4 +226,23 @@ void fw_unreserved_regions(paddr_t s, paddr_t e,
>   */
>  void discard_initial_modules(void);
>  
> +#ifdef CONFIG_GENERIC_NUMA
> +
> +static inline nodeid_t get_numa_nodeid(const struct membank *bank)
> +{
> +    return numa_disabled() ? 0 : bank->numa_id;
> +}
> +
> +static inline void set_numa_nodeid(struct membank *bank, nodeid_t nid)
> +{
> +    bank->numa_id = numa_disabled() ? 0 : nid;
> +}
> +
> +#else /* CONFIG_GENERIC_NUMA */
> +
> +#define get_numa_nodeid(bank) (0)
> +#define set_numa_nodeid(bank, nid) {}
> +
> +#endif /* CONFIG_GENERIC_NUMA */
> +
>  #endif /* XEN_BOOTINFO_H */
> diff --git a/xen/include/xen/dt-numa.h b/xen/include/xen/dt-numa.h
> index e369fe313d..6f9fc762dd 100644
> --- a/xen/include/xen/dt-numa.h
> +++ b/xen/include/xen/dt-numa.h
> @@ -5,6 +5,16 @@
>  
>  #define numa_node_to_dt_nid(n)  (n)
>  
> +#ifdef CONFIG_DEVICE_TREE_NUMA
> +
> +void dt_numa_memory_affinity_init(void);
> +
> +#else /* CONFIG_DEVICE_TREE_NUMA */
> +
> +static inline void dt_numa_memory_affinity_init(void) {}
> +
> +#endif /* CONFIG_DEVICE_TREE_NUMA */
> +
>  #endif /* XEN_DT_NUMA_H */
>  
>  /*
> diff --git a/xen/include/xen/numa.h b/xen/include/xen/numa.h
> index 8ef22b1086..f58f9f9326 100644
> --- a/xen/include/xen/numa.h
> +++ b/xen/include/xen/numa.h
> @@ -4,6 +4,7 @@
>  #include <xen/mm-frame.h>
>  
>  #ifdef CONFIG_NUMA
> +#include <xen/cpumask.h>
>  #include <xen/pdx.h>
>  #include <asm/numa.h>
>  #else
> @@ -157,6 +158,9 @@ static inline nodeid_t mfn_to_nid(mfn_t mfn)
>      return 0;
>  }
>  
> +static inline void numa_initmem_init(unsigned long start_pfn,
> +                                     unsigned long end_pfn) {}
> +
>  #endif
>  
>  #define page_to_nid(pg) mfn_to_nid(page_to_mfn(pg))
> -- 
> 2.43.0
> 

