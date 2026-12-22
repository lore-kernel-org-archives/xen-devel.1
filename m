Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1A3606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaZRmO8t
Received: from list by lists.xenproject.org with outflank-mailman.1545680.1720702 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9jB-0001lG-T7; Tue, 22 Dec 2026 23:57:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545680.1720702; Tue, 22 Dec 2026 23:57:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9jB-0001l9-QM; Tue, 22 Dec 2026 23:57:09 +0000
Received: by outflank-mailman (input) for mailman id 1545680;
 Tue, 22 Dec 2026 23:57:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9jA-0001l3-Vj
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:57:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9j9-0092nL-Md
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:57:07 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0dd7-bab6-0a2a0a5309dd-0a2a450a9b6c-42
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:57:07 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0e51-f2d2-0a2a450a0019-aceafc1fb976-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:57:07 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4196743DD4;
 Tue, 22 Dec 2026 23:57:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF7C1F000D9;
 Tue, 22 Dec 2026 23:57:03 +0000 (UTC)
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
	s=k20260515; t=1797983825;
	bh=HfjMbGRcMKZ/GzsdbVjx7g22nkkSwXT7r9Uk+DNogjc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=kaZRmO8tFUxdDAClY69C/kCY9um6jeOzB+8gazLm9updnM6CNUtP0J0k5fYvkCStB
	 yIKyM/Kd0UiMEPoJhOvSuj2GDbUrDVTgwjB3leYDMy73iv9r4emzEmtghU0LYy+bWX
	 iv4RyOzFPF4Mlrns3xISxmuRGomiv6sIQHP2mV/rhrj3PyMxnSZU3FZncWaezWyK9v
	 tOFkLXgys7iLdSUnHziUaQaVbfj3jbd2m9w80Zx7GIMEi5CmH40sN9VjkWN+9C3q6A
	 bZ0kCrnKSy6mCfewtlXrw98ApvTbbHrDLfa+wt4kHnVTRUHJKnZ4fS/vKBNwH+eNB1
	 yJBH/rHsj70Xg==
Date: Tue, 22 Dec 2026 15:57:01 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Ryoji Okamoto <okamoto@valinux.co.jp>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v4 06/30] xen/arm: Enable PCI passthrough on Device Tree
 NUMA systems
In-Reply-To: <20261221112107.338468-7-taka@valinux.co.jp>
Message-ID: <eb566ce5-8b9f-d745-82ce-c6246b3fbfc7@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-7-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-4011c0/1797983827-52ADCCFC-AE489E8A/0/0
X-purgate-type: clean
X-purgate-size: 8867
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> When NUMA is enabled via Device Tree on Arm, PCI passthrough fails to
> work properly because PCI devices / host bridges are not associated with
> valid NUMA node IDs.
> 
> Update the Device Tree PCI initialization to parse the 'numa-node-id'
> property and assign NUMA node IDs to PCI host bridges and devices.
> 
> Fixes: "f9187cf17597" (xen/arm: Add PHYSDEVOP_pci_device_(*add/remove) support for ARM)
> Signed-off-by: Ryoji Okamoto <okamoto@valinux.co.jp>
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Assign vPCI devices to appropriate NUMA nodes.
> - Move prototypes of functions required when NUMA is enabled from the
>   x86-specific header to the common `xen/include/xen/numa.h` header.
> 
> 
>  xen/arch/arm/smpboot.c               | 14 ++-----
>  xen/arch/x86/include/asm/numa.h      |  2 -
>  xen/common/device-tree/device-tree.c | 55 ++++++++++++++++++++++++++++
>  xen/drivers/pci/physdev.c            | 36 ++++++++++++------
>  xen/include/xen/acpi.h               |  5 +++
>  xen/include/xen/device_tree.h        | 17 +++++++++
>  6 files changed, 104 insertions(+), 25 deletions(-)
> 
> diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
> index 1ae1dde3b8..3c3757d16e 100644
> --- a/xen/arch/arm/smpboot.c
> +++ b/xen/arch/arm/smpboot.c
> @@ -300,18 +300,10 @@ static void __init dt_smp_init_cpus(void)
>  
>  #ifdef CONFIG_DEVICE_TREE_NUMA
>              {
> -                unsigned int nid;
> +                unsigned int nid = dt_get_numa_nodeid(cpu);
>  
> -                if ( numa_disabled() ||
> -                     !dt_property_read_u32(cpu, "numa-node-id", &nid) )
> -                    nid = 0; /* default node */
> -
> -                if ( nid >= MAX_NUMNODES )
> -                {
> -                    printk(XENLOG_WARNING
> -                           "Numa node id %u exceeds maximum value\n", nid);
> -                    nid = 0;
> -                }
> +                if ( numa_disabled() || (nid == NUMA_NO_NODE) )
> +                     nid = 0; /* default node */
>  
>                  if ( (i == 0) && (nid != 0) )
>                  {
> diff --git a/xen/arch/x86/include/asm/numa.h b/xen/arch/x86/include/asm/numa.h
> index a1365526c4..6ac4abc420 100644
> --- a/xen/arch/x86/include/asm/numa.h
> +++ b/xen/arch/x86/include/asm/numa.h
> @@ -7,8 +7,6 @@ typedef u8 nodeid_t;
>  
>  extern int srat_rev;
>  
> -extern nodeid_t pxm_to_node(unsigned int pxm);
> -
>  #define ZONE_ALIGN (1UL << (MAX_ORDER+PAGE_SHIFT))
>  
>  extern nodeid_t setup_node(unsigned int pxm);
> diff --git a/xen/common/device-tree/device-tree.c b/xen/common/device-tree/device-tree.c
> index 0b5375f151..f7eb8a36e3 100644
> --- a/xen/common/device-tree/device-tree.c
> +++ b/xen/common/device-tree/device-tree.c
> @@ -17,6 +17,7 @@
>  #include <xen/lib.h>
>  #include <xen/libfdt/libfdt.h>
>  #include <xen/mm.h>
> +#include <xen/numa.h>
>  #include <xen/stdarg.h>
>  #include <xen/string.h>
>  #include <xen/cpumask.h>
> @@ -2315,6 +2316,60 @@ int dt_map_id(const struct dt_device_node *np, uint32_t id,
>      return 0;
>  }
>  
> +#ifdef CONFIG_DEVICE_TREE_NUMA
> +static unsigned int dt_get_numa_nodeid_locked(const struct dt_device_node *np)
> +{
> +    unsigned int nid;
> +    u32 len;
> +    const __be32 *value = NULL;
> +
> +    for ( ; np; np = np->parent )
> +    {
> +        value = dt_get_property(np, "numa-node-id", &len);
> +        if ( value )
> +            break;
> +    }
> +
> +    if ( !value )
> +        return NUMA_NO_NODE;
> +
> +    if ( len != sizeof(*value) )
> +    {
> +        printk(XENLOG_WARNING
> +               "%s: invalid numa-node-id length %u (expected %zu bytes)\n",
> +               dt_node_full_name(np), len, sizeof(*value));

This is reached at run time from PHYSDEVOP_pci_device_add, which any
guest can issue, before the XSM check. Only a malformed host DT triggers
it, but please use XENLOG_G_WARNING here and for the "exceeds maximum
value" message below, so it is rate-limited.

with that:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> +        return NUMA_NO_NODE;
> +    }
> +
> +    nid = be32_to_cpu(*value);
> +    if ( nid >= MAX_NUMNODES )
> +    {
> +        printk(XENLOG_WARNING
> +               "%s: NUMA node ID %u exceeds maximum value\n",
> +               dt_node_full_name(np), nid);
> +        return NUMA_NO_NODE;
> +    }
> +
> +    return nid;
> +}
> +
> +nodeid_t dt_get_numa_nodeid(const struct dt_device_node *np)
> +{
> +    nodeid_t nid;
> +    bool need_lock = system_state >= SYS_STATE_active;
> +
> +    if ( need_lock )
> +        read_lock(&dt_host_lock);
> +
> +    nid = dt_get_numa_nodeid_locked(np);
> +
> +    if ( need_lock )
> +        read_unlock(&dt_host_lock);
> +
> +    return nid;
> +}
> +#endif
> +
>  /*
>   * Local variables:
>   * mode: C
> diff --git a/xen/drivers/pci/physdev.c b/xen/drivers/pci/physdev.c
> index 5695c300f7..b9484c98c2 100644
> --- a/xen/drivers/pci/physdev.c
> +++ b/xen/drivers/pci/physdev.c
> @@ -1,4 +1,5 @@
>  
> +#include <xen/acpi.h>
>  #include <xen/guest_access.h>
>  #include <xen/hypercall.h>
>  #include <xen/init.h>
> @@ -36,19 +37,30 @@ ret_t pci_physdev_op(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          else
>              pdev_info.is_virtfn = false;
>  
> -#ifdef CONFIG_NUMA
> -        if ( add.flags & XEN_PCI_DEV_PXM )
> -        {
> -            uint32_t pxm;
> -            size_t optarr_off = offsetof(struct physdev_pci_device_add, optarr) /
> -                                sizeof(add.optarr[0]);
> -
> -            if ( copy_from_guest_offset(&pxm, arg, optarr_off, 1) )
> -                break;
> -
> -            node = pxm_to_node(pxm);
> +        if ( !acpi_disabled ) {
> +#ifdef CONFIG_ACPI_NUMA
> +            if ( add.flags & XEN_PCI_DEV_PXM )
> +            {
> +                uint32_t pxm;
> +                size_t optarr_off =
> +                    offsetof(struct physdev_pci_device_add, optarr) /
> +                    sizeof(add.optarr[0]);
> +
> +                if ( copy_from_guest_offset(&pxm, arg, optarr_off, 1) )
> +                    break;
> +
> +                node = pxm_to_node(pxm);
> +            }
> +#endif /* CONFIG_ACPI_NUMA */
> +        } else {
> +#ifdef CONFIG_DEVICE_TREE_NUMA
> +            struct pci_host_bridge *bridge =
> +                pci_find_host_bridge(add.seg, add.bus);
> +
> +            if ( bridge )
> +                node = dt_get_numa_nodeid(bridge->dt_node);
> +#endif /* CONFIG_DEVICE_TREE_NUMA */
>          }
> -#endif
>  
>          ret = pci_add_device(add.seg, add.bus, add.devfn, &pdev_info, node);
>          break;
> diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
> index 9788586be4..ba3f08f33a 100644
> --- a/xen/include/xen/acpi.h
> +++ b/xen/include/xen/acpi.h
> @@ -58,6 +58,7 @@
>  
>  #include <acpi/acpi.h>
>  #include <asm/acpi.h>
> +#include <asm/numa.h>
>  
>  extern acpi_physical_address rsdp_hint;
>  
> @@ -152,6 +153,10 @@ static inline int acpi_init_cpu_topology(void)
>  
>  #endif /* CONFIG_ACPI_CPU_TOPOLOGY */
>  
> +#ifdef CONFIG_ACPI_NUMA
> +nodeid_t pxm_to_node(unsigned int pxm);
> +#endif /* CONFIG_ACPI_NUMA */
> +
>  int get_cpu_id(u32 acpi_id);
>  
>  unsigned int acpi_register_gsi (u32 gsi, int edge_level, int active_high_low);
> diff --git a/xen/include/xen/device_tree.h b/xen/include/xen/device_tree.h
> index 76ae1e674a..44e2277ab5 100644
> --- a/xen/include/xen/device_tree.h
> +++ b/xen/include/xen/device_tree.h
> @@ -17,6 +17,7 @@
>  #include <public/device_tree_defs.h>
>  #include <xen/bug.h>
>  #include <xen/kernel.h>
> +#include <xen/numa.h>
>  #include <xen/string.h>
>  #include <xen/types.h>
>  #include <xen/list.h>
> @@ -917,6 +918,22 @@ int dt_map_id(const struct dt_device_node *np, uint32_t id,
>  
>  struct dt_device_node *dt_find_node_by_phandle(dt_phandle handle);
>  
> +/**
> + * dt_get_numa_nodeid - Get the NUMA node ID of a device tree node.
> + * @np: device tree node.
> + *
> + * If the node has no numa-node-id property, walk up the device tree
> + * until the property is found.
> + *
> + * Return: NUMA node ID on success, or NUMA_NO_NODE if the property
> + * is not found or is invalid.
> + */
> +#ifdef CONFIG_DEVICE_TREE_NUMA
> +nodeid_t dt_get_numa_nodeid(const struct dt_device_node *np);
> +#else /* CONFIG_DEVICE_TREE_NUMA */
> +#define dt_get_numa_nodeid(np) 0
> +#endif /* CONFIG_DEVICE_TREE_NUMA */
> +
>  #ifdef CONFIG_DEVICE_TREE_DEBUG
>  #define dt_dprintk(fmt, args...)  \
>      printk(XENLOG_DEBUG fmt, ## args)
> -- 
> 2.43.0
> 

