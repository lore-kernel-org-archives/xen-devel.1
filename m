Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC528606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D55T2rLK
Received: from list by lists.xenproject.org with outflank-mailman.1545700.1720730 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9n4-0005B3-9i; Wed, 23 Dec 2026 00:01:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545700.1720730; Wed, 23 Dec 2026 00:01:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9n4-0005Aw-6m; Wed, 23 Dec 2026 00:01:10 +0000
Received: by outflank-mailman (input) for mailman id 1545700;
 Wed, 23 Dec 2026 00:01:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9n2-0005Ao-O2
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:01:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9n2-000Pu5-0y
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:01:08 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0f12-e002-0a2a0a5209dd-0a2a4501974a-48
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:01:08 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0f42-5bcc-0a2a45010019-ac6904fee77c-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:01:07 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7306E60D5E;
 Wed, 23 Dec 2026 00:01:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77AC61F000D9;
 Wed, 23 Dec 2026 00:01:04 +0000 (UTC)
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
	s=k20260515; t=1797984066;
	bh=Y5H0C3Z3vTQz6H78plINY23igyUuz3kOOXIY7EWMuyI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=D55T2rLKv18cTY95/pJ6dgd16WujBlFJUQI/I8Pmk8I2DtfDp2TxBI71GnnTVrRF3
	 cdXgEMCfgi6uvpVkIy5RpaO61NXE1gjDCXWFDxzClBVnxaS9rJajFa++x9wi//vIYT
	 ETKeYDE4flVp1EpWrBVss5Ld3BTdX1Qt89pxFfo0LXgT5Q0DbP+9tPAzzuEKmpjiVj
	 6vFU4A43VIU73IP1S9Z38umdu8efVfpqeshOoqFEc2sYO+91LplRrn0ncrHv09B92T
	 ZpSN1Ciuc8jk+IHWOiQA0ZxhTvTppKP7b88l0dI7PU6wWSUJFv4gN4JBKKTUbIUpjB
	 Bi0X76SS5Qh4Q==
Date: Tue, 22 Dec 2026 16:01:03 -0800 (PST)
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
Subject: Re: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
In-Reply-To: <20261221112107.338468-11-taka@valinux.co.jp>
Message-ID: <62d7437e-ec1f-475e-1985-1d5168ba7a0e@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-11-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797984067-4F74C5FD-8FF17497/0/0
X-purgate-type: clean
X-purgate-size: 4949
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Implement generic ACPI-based NUMA support under CONFIG_ACPI_NUMA.
> When CONFIG_ACPI_NUMA is enabled, provide the architecture-specific
> functions for ARM that are invoked during ACPI table parsing at
> Xen boot time.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> 
>  xen/arch/arm/numa.c       |  4 ----
>  xen/arch/arm/setup.c      |  2 ++
>  xen/common/Kconfig        | 10 ++++++++--
>  xen/drivers/acpi/Makefile |  1 +
>  xen/drivers/acpi/srat.c   | 38 ++++++++++++++++++++++++++++++++++++++
>  xen/include/xen/acpi.h    |  4 +++-
>  6 files changed, 52 insertions(+), 7 deletions(-)
>  create mode 100644 xen/drivers/acpi/srat.c
> 
> diff --git a/xen/arch/arm/numa.c b/xen/arch/arm/numa.c
> index 145f38cb04..9286428d5a 100644
> --- a/xen/arch/arm/numa.c
> +++ b/xen/arch/arm/numa.c
> @@ -8,10 +8,6 @@
>  #include <xen/init.h>
>  #include <xen/numa.h>
>  
> -#if CONFIG_ACPI_NUMA
> -#error "ACPI NUMA isn't supported yet."
> -#endif /* CONFIG_ACPI_NUMA */
> -
>  bool arch_numa_disabled(void)
>  {
>      return false;
> diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
> index 0746ebea7d..c5a579fc9a 100644
> --- a/xen/arch/arm/setup.c
> +++ b/xen/arch/arm/setup.c
> @@ -341,6 +341,8 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
>  
>      if ( acpi_disabled )
>          dt_numa_memory_affinity_init();
> +    else
> +        acpi_numa_init();
>  
>      numa_initmem_init(0x0UL, 0x1UL << (PADDR_BITS - 12));
>  
> diff --git a/xen/common/Kconfig b/xen/common/Kconfig
> index 79694d9356..24620de012 100644
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -244,8 +244,14 @@ config DEVICE_TREE_NUMA
>  	  the CPU and memory nodes of a Device Tree defines the NUMA node
>  	  to which they belong.
>  
> -	  Note: Implementation for parsing NUMA info from the ACPI SRAT
> -	  is currently missing.
> +config GENERIC_ACPI_NUMA
> +	bool "ACPI based NUMA support"
> +	depends on HAS_GENERIC_NUMA && ACPI
> +	select ACPI_NUMA
> +	select GENERIC_NUMA

With GENERIC_ACPI_NUMA=y and HAS_PCI this patch doesn't link:
pci_physdev_op() calls pxm_to_node() under CONFIG_ACPI_NUMA, and Arm
only gets pxm_to_node() in the next patch, so this patch breaks
bisection.


> +	help
> +	  ACPI based NUMA support.
> +	  Parsing NUMA information from the ACPI SRAT and SLIT.
>  
>  config STATIC_MEMORY
>  	bool "Static Allocation Support (UNSUPPORTED)" if UNSUPPORTED
> diff --git a/xen/drivers/acpi/Makefile b/xen/drivers/acpi/Makefile
> index 8337f4cc8b..60feac4b93 100644
> --- a/xen/drivers/acpi/Makefile
> +++ b/xen/drivers/acpi/Makefile
> @@ -7,6 +7,7 @@ obj-$(CONFIG_ACPI_NUMA) += numa.o
>  obj-y += osl.o
>  obj-$(CONFIG_PM_STATS) += pmstat.o
>  obj-$(CONFIG_PM_OP) += pm-op.o
> +obj-$(CONFIG_GENERIC_ACPI_NUMA) += srat.o
>  obj-$(CONFIG_ACPI_CPU_TOPOLOGY) += cpu-topology.init.o
>  
>  obj-$(CONFIG_X86) += hwregs.o
> diff --git a/xen/drivers/acpi/srat.c b/xen/drivers/acpi/srat.c
> new file mode 100644
> index 0000000000..32c530c2a5
> --- /dev/null
> +++ b/xen/drivers/acpi/srat.c
> @@ -0,0 +1,38 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * ACPI SRAT (System Resource Affinity Table) support
> + */
> +
> +#include <xen/acpi.h>
> +#include <xen/init.h>
> +
> +void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
> +{
> +}
> +
> +void __init
> +acpi_numa_memory_affinity_init(const struct acpi_srat_mem_affinity *ma)
> +{
> +}
> +
> +void __init acpi_numa_arch_fixup(void) {}
> +
> +void __init
> +acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
> +{
> +}
> +
> +void __init
> +acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
> +{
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
> diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
> index ba3f08f33a..b3dc3e8c46 100644
> --- a/xen/include/xen/acpi.h
> +++ b/xen/include/xen/acpi.h
> @@ -82,7 +82,6 @@ char * __acpi_map_table (paddr_t phys, unsigned long size);
>  bool __acpi_unmap_table(const void *ptr, unsigned long size);
>  int acpi_boot_init (void);
>  int acpi_boot_table_init (void);
> -int acpi_numa_init (void);
>  int erst_init(void);
>  void acpi_hest_init(void);
>  
> @@ -155,6 +154,9 @@ static inline int acpi_init_cpu_topology(void)
>  
>  #ifdef CONFIG_ACPI_NUMA
>  nodeid_t pxm_to_node(unsigned int pxm);
> +int acpi_numa_init(void);
> +#else /* CONFIG_ACPI_NUMA */
> +static inline int acpi_numa_init(void) {return 0;}
>  #endif /* CONFIG_ACPI_NUMA */
>  
>  int get_cpu_id(u32 acpi_id);
> -- 
> 2.43.0
> 

