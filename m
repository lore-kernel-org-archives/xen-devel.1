Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96211606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WH7yCFDf
Received: from list by lists.xenproject.org with outflank-mailman.1545705.1720739 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9tK-0005iW-Tj; Wed, 23 Dec 2026 00:07:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545705.1720739; Wed, 23 Dec 2026 00:07:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9tK-0005iP-QZ; Wed, 23 Dec 2026 00:07:38 +0000
Received: by outflank-mailman (input) for mailman id 1545705;
 Wed, 23 Dec 2026 00:07:38 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9tK-0005iJ-4q
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:07:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9tI-004ZNr-GD
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:07:36 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b10b8-bab6-0a2a0a5309dd-0a2a4504b85e-32
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:07:36 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b10c6-b57f-0a2a45040019-aceafc1fc92e-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:07:35 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BFE0C44F76;
 Wed, 23 Dec 2026 00:07:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9942E1F000D9;
 Wed, 23 Dec 2026 00:07:31 +0000 (UTC)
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
	s=k20260515; t=1797984453;
	bh=mmo9Rf5J5N7Y6GnzFpjT1YLpklm07N5cpFIRUz8yr2k=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=WH7yCFDfSm8zJUo+FKEEvNiY4WVpqBbn7UMgTRvZpDqp3q1i3cQLajieZbMtR4OKe
	 uEVYxo+OMS0HfUYSw088AFcIAWb3cqVfRbxh7SA2G8FSTxjCluUJaUZddfrtTfsjaK
	 5xPJANmm2EyOnTbifbMkVBHXwrtzUDGHYAGvO7Q9maKy6Bjtf22ipnL0jwRo3afEUx
	 aW2Vp6giDhQVg1PEDVXgJ/qeAvGFpvEdBxKdKioD+T7VtTd90ZH2JAVQKzvs2wetxe
	 0JmvDrWYMjxnxD+jXdhaV8ewljEYdAQvJrmjFkZ6jqEZ5pI2Xr1SqsN9Lxu0uYibdT
	 AKgWmgB/PD0xQ==
Date: Tue, 22 Dec 2026 16:07:30 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v4 11/30] xen/arm: acpi: Apply SRAT memory affinity
 information to membanks
In-Reply-To: <20261221112107.338468-12-taka@valinux.co.jp>
Message-ID: <d40018b3-c87a-8a0b-f876-2a3fd544c5f2@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-12-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797984456-C34C3B50-42E71307/0/0
X-purgate-type: clean
X-purgate-size: 10518
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Extract NUMA information from the ACPI SRAT Memory Affinity
> structures during Xen boot, and apply it to the membanks
> managing physical memory regions.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> - Move prototypes of functions required when NUMA is enabled from the
>   x86-specific header to the common `xen/include/xen/numa.h` header.
> 
> 
>  xen/arch/arm/numa.c             |   6 -
>  xen/arch/x86/include/asm/numa.h |   3 -
>  xen/common/gen-numa.c           |   5 +
>  xen/drivers/acpi/srat.c         | 192 ++++++++++++++++++++++++++++++++
>  xen/include/xen/acpi.h          |   4 +
>  5 files changed, 201 insertions(+), 9 deletions(-)
> 
> diff --git a/xen/arch/arm/numa.c b/xen/arch/arm/numa.c
> index 9286428d5a..b27db16289 100644
> --- a/xen/arch/arm/numa.c
> +++ b/xen/arch/arm/numa.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <xen/bootinfo.h>
> -#include <xen/dt-numa.h>
>  #include <xen/init.h>
>  #include <xen/numa.h>
>  
> @@ -13,11 +12,6 @@ bool arch_numa_disabled(void)
>      return false;
>  }
>  
> -unsigned int numa_node_to_arch_nid(nodeid_t n)
> -{
> -    return numa_node_to_dt_nid(n);
> -}
> -
>  int __init arch_numa_setup(const char *opt)
>  {
>      /* parse "numa=" option */
> diff --git a/xen/arch/x86/include/asm/numa.h b/xen/arch/x86/include/asm/numa.h
> index 6ac4abc420..65cfa4f261 100644
> --- a/xen/arch/x86/include/asm/numa.h
> +++ b/xen/arch/x86/include/asm/numa.h
> @@ -5,11 +5,8 @@
>  
>  typedef u8 nodeid_t;
>  
> -extern int srat_rev;
> -
>  #define ZONE_ALIGN (1UL << (MAX_ORDER+PAGE_SHIFT))
>  
> -extern nodeid_t setup_node(unsigned int pxm);
>  extern void srat_detect_node(int cpu);
>  
>  extern nodeid_t apicid_to_node[];
> diff --git a/xen/common/gen-numa.c b/xen/common/gen-numa.c
> index 0f887c01cd..4c2283fb18 100644
> --- a/xen/common/gen-numa.c
> +++ b/xen/common/gen-numa.c
> @@ -64,3 +64,8 @@ void __init numa_distance_table_init(void)
>      else
>          ; /* TODO: Initialize the distance-map table with ACPI SLIT */
>  }
> +
> +unsigned int numa_node_to_arch_nid(nodeid_t n)
> +{
> +    return acpi_disabled ? numa_node_to_dt_nid(n) : numa_node_to_pxm(n);
> +}
> diff --git a/xen/drivers/acpi/srat.c b/xen/drivers/acpi/srat.c
> index 32c530c2a5..4731c036a5 100644
> --- a/xen/drivers/acpi/srat.c
> +++ b/xen/drivers/acpi/srat.c
> @@ -4,15 +4,203 @@
>   */
>  
>  #include <xen/acpi.h>
> +#include <xen/bootinfo.h>
>  #include <xen/init.h>
> +#include <xen/lib.h>
> +#include <xen/numa.h>
> +
> +struct pxm2node {
> +    uint32_t pxm;
> +    nodeid_t node;
> +};
> +
> +static struct pxm2node __read_mostly pxm2node[MAX_NUMNODES] =
> +    { [0 ... MAX_NUMNODES - 1] = { .node = NUMA_NO_NODE } };
> +
> +static inline bool node_found(unsigned int idx, uint32_t pxm)
> +{
> +    return (pxm2node[idx].pxm == pxm) && (pxm2node[idx].node != NUMA_NO_NODE);
> +}
> +
> +uint32_t numa_node_to_pxm(nodeid_t n)
> +{
> +    unsigned int i;
> +
> +    if ( (n < ARRAY_SIZE(pxm2node)) && (pxm2node[n].node == n) )
> +        return pxm2node[n].pxm;
> +    for ( i = 0; i < ARRAY_SIZE(pxm2node); i++ )
> +        if ( pxm2node[i].node == n )
> +            return pxm2node[i].pxm;
> +    return 0;
> +}
> +
> +nodeid_t pxm_to_node(uint32_t pxm)
> +{
> +    unsigned int i;
> +
> +    if ( (pxm < ARRAY_SIZE(pxm2node)) && node_found(pxm, pxm) )
> +        return pxm2node[pxm].node;

If the SRAT is rejected (numa_fw_bad()) or NUMA is off, pxm2node[]
keeps its entries and this still hands out a node that was never
brought online. Please return NUMA_NO_NODE first when numa_disabled().


> +    for ( i = 0; i < ARRAY_SIZE(pxm2node); i++ )
> +        if ( node_found(i, pxm) )
> +            return pxm2node[i].node;
> +
> +    return NUMA_NO_NODE;
> +}
> +
> +nodeid_t __init setup_node(uint32_t pxm)
> +{
> +    nodeid_t node;
> +    unsigned int idx;
> +    static unsigned int __initdata nodes_found = 0;
> +
> +    BUILD_BUG_ON(MAX_NUMNODES >= NUMA_NO_NODE);
> +
> +    node = pxm_to_node(pxm);
> +    if ( node != NUMA_NO_NODE )
> +        return node;
> +
> +    if ( (pxm < ARRAY_SIZE(pxm2node)) && (pxm2node[pxm].node == NUMA_NO_NODE) )
> +    {
> +        /* Try to maintain indexing of pxm2node by pxm */
> +        idx = pxm;
> +        goto finish;
> +    }
> +
> +    for ( idx = 0; idx < ARRAY_SIZE(pxm2node); idx++ )
> +        if ( pxm2node[idx].node == NUMA_NO_NODE )
> +            goto finish;
> +
> +    printk_once(XENLOG_WARNING
> +                "SRAT: Too many proximity domains (%#x)\n", pxm);
> +
> +    return NUMA_NO_NODE;
> +
> + finish:
> +    if ( nodes_found >= MAX_NUMNODES )
> +        return NUMA_NO_NODE;
> +
> +    node = nodes_found++;
> +    pxm2node[idx].pxm = pxm;
> +    pxm2node[idx].node = node;
> +
> +    return node;
> +}
>  
>  void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
>  {
>  }
>  
> +static int __init membank_assign_numa_node(struct membanks *mem,
> +                                           paddr_t srat_start,
> +                                           paddr_t srat_size,
> +                                           nodeid_t node)
> +{
> +    paddr_t srat_end = srat_start + srat_size;
> +    unsigned int i;
> +
> +    for ( i = 0; i < mem->nr_banks; i++ )
> +    {
> +        paddr_t bank_start = mem->bank[i].start;
> +        paddr_t bank_end = bank_start + mem->bank[i].size;
> +        paddr_t ov_start = max(bank_start, srat_start);
> +        paddr_t ov_end = min(bank_end, srat_end);
> +        unsigned int extra_banks;
> +
> +        if ( ov_start >= ov_end )
> +            continue;
> +
> +        extra_banks = (bank_start < ov_start ? 1 : 0) +
> +                      (ov_end < bank_end ? 1 : 0);
> +
> +        if ( mem->nr_banks + extra_banks > mem->max_banks )
> +        {
> +            printk(XENLOG_ERR
> +                   "NUMA: Too many memory banks after splitting for SRAT\n");
> +            return -ENOSPC;
> +        }
> +
> +        if ( extra_banks > 0 )
> +        {
> +            memmove(&mem->bank[i + 1 + extra_banks], &mem->bank[i + 1],
> +                    (mem->nr_banks - i - 1) * sizeof(mem->bank[0]));
> +            mem->nr_banks += extra_banks;
> +        }
> +
> +        if ( bank_start < ov_start )
> +        {
> +            mem->bank[i].size = ov_start - bank_start;
> +            i++;
> +            mem->bank[i] = mem->bank[i - 1];
> +        }
> +
> +        mem->bank[i].start = ov_start;
> +        mem->bank[i].size = ov_end - ov_start;
> +        set_numa_nodeid(&mem->bank[i], node);
> +
> +        if ( ov_end < bank_end )
> +        {
> +            i++;
> +            mem->bank[i] = mem->bank[i - 1];
> +            mem->bank[i].start = ov_end;
> +            mem->bank[i].size = bank_end - ov_end;
> +            set_numa_nodeid(&mem->bank[i], bank_start < ov_start ?
> +                            get_numa_nodeid(&mem->bank[i - 2])
> +                            : NUMA_NO_NODE);

The node given to the part of the bank after the SRAT range depends
on where the range starts:

- range starts inside the bank: bank[i - 2] is the head of the same
  bank, so the tail keeps the bank's original node;
- range starts at or before the bank: there is no head, and the tail
  gets NUMA_NO_NODE.
  
Is that intended? If not, save the bank's node before splitting and
use it for the tail in both cases.


> +        }
> +    }
> +
> +    return 0;
> +}
> +
>  void __init
>  acpi_numa_memory_affinity_init(const struct acpi_srat_mem_affinity *ma)
>  {
> +    uint32_t pxm;
> +    nodeid_t node;
> +
> +    if ( numa_disabled() )
> +        return;
> +
> +    numa_fw_nid_name = "PXM";
> +
> +    if ( ma->header.length != sizeof(struct acpi_srat_mem_affinity) )
> +    {
> +        numa_fw_bad();
> +        return;
> +    }
> +
> +    if ( !(ma->flags & ACPI_SRAT_MEM_ENABLED) )
> +        return;
> +
> +    if ( !numa_memblks_available() )
> +    {
> +        dprintk(XENLOG_WARNING,
> +                "Too many numa entries, try bigger NR_NODE_MEMBLKS!\n");
> +        numa_fw_bad();
> +        return;
> +    }
> +
> +    pxm = ma->proximity_domain;
> +    if ( srat_rev < 2 )
> +        pxm &= 0xff;
> +    node = setup_node(pxm);
> +    if ( node == NUMA_NO_NODE )
> +    {
> +        numa_fw_bad();
> +        return;
> +    }
> +
> +    if ( membank_assign_numa_node(bootinfo_get_mem(), ma->base_address,
> +                                  ma->length, node) < 0 )
> +    {
> +        numa_fw_bad();
> +        return;
> +    }
> +
> +    if ( !numa_update_node_memblks(node, pxm, ma->base_address, ma->length,
> +                                   !!(ma->flags & ACPI_SRAT_MEM_HOT_PLUGGABLE)) )
> +        numa_fw_bad();
>  }
>  
>  void __init acpi_numa_arch_fixup(void) {}
> @@ -20,11 +208,15 @@ void __init acpi_numa_arch_fixup(void) {}
>  void __init
>  acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
>  {
> +    printk(XENLOG_WARNING
> +           "This architecture doesn't have Processor Local APIC/SAPIC affinity");
>  }
>  
>  void __init
>  acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
>  {
> +    printk(XENLOG_WARNING
> +           "This architecture doesn't have Processor Local x2APIC affinity");
>  }
>  
>  /*
> diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
> index b3dc3e8c46..9eceefa82f 100644
> --- a/xen/include/xen/acpi.h
> +++ b/xen/include/xen/acpi.h
> @@ -63,6 +63,7 @@
>  extern acpi_physical_address rsdp_hint;
>  
>  extern bool opt_acpi_verbose;
> +extern int srat_rev;
>  
>  enum acpi_interrupt_id {
>  	ACPI_INTERRUPT_PMI	= 1,
> @@ -155,8 +156,11 @@ static inline int acpi_init_cpu_topology(void)
>  #ifdef CONFIG_ACPI_NUMA
>  nodeid_t pxm_to_node(unsigned int pxm);
>  int acpi_numa_init(void);
> +nodeid_t setup_node(unsigned int pxm);
> +unsigned int numa_node_to_pxm(nodeid_t n);
>  #else /* CONFIG_ACPI_NUMA */
>  static inline int acpi_numa_init(void) {return 0;}
> +#define numa_node_to_pxm(n) (n)
>  #endif /* CONFIG_ACPI_NUMA */
>  
>  int get_cpu_id(u32 acpi_id);
> -- 
> 2.43.0
> 

