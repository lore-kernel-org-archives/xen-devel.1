Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B91606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+Y+gSFj
Received: from list by lists.xenproject.org with outflank-mailman.1525394.1711420 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBKE-0002ch-4E; Sat, 12 Dec 2026 00:50:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525394.1711420; Sat, 12 Dec 2026 00:50:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBKE-0002ca-0T; Sat, 12 Dec 2026 00:50:58 +0000
Received: by outflank-mailman (input) for mailman id 1525394;
 Sat, 12 Dec 2026 00:50:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcBKC-0002cM-OH
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:50:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcBKC-00050f-5J
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:50:56 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c98e7-bab6-0a2a0a5309dd-0a2a4504e34c-34
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:50:56 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9a6e-b57f-0a2a45040019-aceafc1fd73c-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:50:55 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AA15C40B99;
 Sat, 12 Dec 2026 00:50:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007151F00936;
 Sat, 12 Dec 2026 00:50:51 +0000 (UTC)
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
	s=k20260515; t=1797036653;
	bh=4O1+mtPenRyAdG2xG62Jv70QFI6nVEZWWnP7N3R9bH0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=W+Y+gSFj2Fh7VznOyZu9tWXGnkWIYaFZQjEGo1v/KecHj+xeZvkB0V8J6Rh8aXg72
	 RMx9YzBLrpBa51+wyqyH5bwPrKuI8Oc/tuzAQ6JIzPYHwUlR0HmpKcoA9czo2kp1tV
	 2b0nIzMLOEnwvWP8ITitzH4/RsrV1H4vrRwxJTwCF1IR4Xh0tPNEl/u/shRJ6ncAic
	 ku79eysoXN1fjgx1hSRD+/hr72yCjJYRIYwANq6P/iV2WmmeO4dIR52W+iT4j/MSAq
	 U8gST5WsYhBHJbGTIs6Uc8XWXjnGPRpzD4my9VsTvarVqf8Rbz6wCfFDClj7jrsBbi
	 GGCS5z/KtIOEw==
Date: Fri, 11 Dec 2026 16:50:51 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.com>
Subject: Re: [PATCH v5 05/22] xen/arm: vsmmuv3: Add dummy support for virtual
 SMMUv3 for guests
In-Reply-To: <a6d7f93fc74bed5c2b0a6057b88542660fd30128.1793726692.git.milan_djokic@epam.com>
Message-ID: <5a62a8ef-6904-7827-1877-561f7d8ec4a0@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <a6d7f93fc74bed5c2b0a6057b88542660fd30128.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1988010433-1797036653=:3321280"
X-purgate-ID: tlsNG-ebf023/1797036656-530CDB50-367ECEE6/0/0
X-purgate-type: clean
X-purgate-size: 27942
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1988010433-1797036653=:3321280
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> domain_viommu_init() will be called during domain creation and will add
> the dummy trap handler for virtual IOMMUs for guests.
> 
> A host IOMMU list will be created when host IOMMU devices are probed
> and this list will be used to create the IOMMU device tree node for
> dom0. For dom0, 1-1 mapping will be established between vIOMMU in dom0
> and physical IOMMU.
> 
> For domUs, the 1-N mapping will be established between domU and physical
> IOMMUs. A new area has been reserved in the arm guest physical map at
> which the emulated vIOMMU node is created in the device tree.
> 
> Also set the vIOMMU type to vSMMUv3 to enable vIOMMU framework to call
> vSMMUv3 domain creation/destroy functions.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/arch/arm/domain.c                  |   6 +-
>  xen/arch/arm/include/asm/domain.h      |   5 ++
>  xen/arch/arm/include/asm/viommu.h      |  36 ++++++++
>  xen/drivers/passthrough/Kconfig        |   8 ++
>  xen/drivers/passthrough/arm/Makefile   |   1 +
>  xen/drivers/passthrough/arm/smmu-v3.c  |   7 ++
>  xen/drivers/passthrough/arm/viommu.c   |  84 ++++++++++++++++-
>  xen/drivers/passthrough/arm/vsmmu-v3.c | 119 +++++++++++++++++++++++++
>  xen/drivers/passthrough/arm/vsmmu-v3.h |  20 +++++
>  xen/include/public/arch-arm.h          |   5 ++
>  10 files changed, 289 insertions(+), 2 deletions(-)
>  create mode 100644 xen/drivers/passthrough/arm/vsmmu-v3.c
>  create mode 100644 xen/drivers/passthrough/arm/vsmmu-v3.h
> 
> diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
> index 950163a927..94dfd2f291 100644
> --- a/xen/arch/arm/domain.c
> +++ b/xen/arch/arm/domain.c
> @@ -668,7 +668,8 @@ int arch_sanitise_domain_config(const struct xen_domctl_createdomain *config)
>          return -EINVAL;
>      }
>  
> -    if ( config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
> +    if ( config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE &&
> +         config->arch.viommu_type != viommu_get_type() )
>      {
>          dprintk(XENLOG_INFO,
>                  "vIOMMU type requested not supported by the platform or Xen\n");
> @@ -724,6 +725,9 @@ int arch_domain_create(struct domain *d,
>  
>      count += domain_vpci_get_num_mmio_handlers(d);
>  
> +    if ( config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
> +        count += domain_viommu_get_num_mmio_handlers(d);
> +
>      if ( (rc = domain_io_init(d, count + MAX_IO_HANDLER)) != 0 )
>          goto fail;
>  
> diff --git a/xen/arch/arm/include/asm/domain.h b/xen/arch/arm/include/asm/domain.h
> index c3d2c4981f..70af0bf8b7 100644
> --- a/xen/arch/arm/include/asm/domain.h
> +++ b/xen/arch/arm/include/asm/domain.h
> @@ -102,6 +102,11 @@ struct arch_domain
>  #ifdef CONFIG_MPU
>      uint8_t v8r_el1_msa;
>  #endif
> +
> +#ifdef CONFIG_ARM_VIRTUAL_IOMMU
> +    struct list_head viommu_list;     /* List of virtual IOMMUs */
> +#endif
> +
>  }  __cacheline_aligned;
>  
>  struct arch_vcpu
> diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm/viommu.h
> index 95f82d9cf5..287595068b 100644
> --- a/xen/arch/arm/include/asm/viommu.h
> +++ b/xen/arch/arm/include/asm/viommu.h
> @@ -3,9 +3,23 @@
>  #define __ARCH_ARM_VIOMMU_H__
>  
>  #include <xen/lib.h>
> +#include <xen/list.h>
>  #include <xen/types.h>
>  #include <public/xen.h>
>  
> +/* data structure for each hardware IOMMU */
> +struct host_iommu {
> +    struct list_head entry;
> +    /* IOMMU DT node used to establish virtual to physical IOMMU/SID mapping */
> +    const struct dt_device_node *dt_node;
> +    /* Used for dom0 vIOMMU instantiation (1-1 MMIO regions mappings) */
> +    paddr_t addr;
> +    /* Used for dom0 vIOMMU instantiation (1-1 MMIO regions mappings) */
> +    paddr_t size;
> +    /* Used for dom0 EVTQ and GERROR interrupts (1-1 IRQ mapping) */
> +    uint32_t irq;
> +};
> +
>  struct viommu_ops {
>      /*
>       * Called during domain construction if toolstack requests to enable
> @@ -32,9 +46,15 @@ struct viommu_desc {
>  
>  #ifdef CONFIG_ARM_VIRTUAL_IOMMU
>  
> +extern struct list_head host_iommu_list;
> +
>  int domain_viommu_init(struct domain *d, uint8_t viommu_type);
>  int viommu_relinquish_resources(struct domain *d);
>  uint8_t viommu_get_type(void);
> +void add_to_host_iommu_list(paddr_t addr, paddr_t size,
> +                            const struct dt_device_node *node);
> +void set_cur_viommu(const struct viommu_desc *desc);
> +unsigned int domain_viommu_get_num_mmio_handlers(struct domain *d);
>  
>  #else
>  
> @@ -56,6 +76,22 @@ static inline int viommu_relinquish_resources(struct domain *d)
>      return 0;
>  }
>  
> +static inline void __init add_to_host_iommu_list(paddr_t addr, paddr_t size,
> +                                          const struct dt_device_node *node)
> +{
> +    return;
> +}
> +
> +static inline unsigned int domain_viommu_get_num_mmio_handlers(struct domain *d)
> +{
> +    return 0;
> +}
> +
> +static inline void __init set_cur_viommu(const struct viommu_desc *desc)
> +{
> +    return;
> +}
> +
>  #endif /* CONFIG_ARM_VIRTUAL_IOMMU */
>  
>  #endif /* __ARCH_ARM_VIOMMU_H__ */
> diff --git a/xen/drivers/passthrough/Kconfig b/xen/drivers/passthrough/Kconfig
> index a92cfbea98..40d072822f 100644
> --- a/xen/drivers/passthrough/Kconfig
> +++ b/xen/drivers/passthrough/Kconfig
> @@ -40,6 +40,14 @@ config ARM_VIRTUAL_IOMMU
>  	help
>  	  Support virtual IOMMU infrastructure to implement vIOMMU.
>  
> +config VIRTUAL_ARM_SMMU_V3
> +	bool "ARM Ltd. Virtual SMMUv3 Support (UNSUPPORTED)"
> +	depends on ARM_SMMU_V3 && ARM_VIRTUAL_IOMMU
> +	help
> +	 Support for implementations of the virtual ARM System MMU architecture
> +	 version 3. Virtual SMMUv3 is unsupported feature and should not be used
> +	 in production.
> +
>  endif
>  
>  config AMD_IOMMU
> diff --git a/xen/drivers/passthrough/arm/Makefile b/xen/drivers/passthrough/arm/Makefile
> index c3783188e3..c8f0a5f802 100644
> --- a/xen/drivers/passthrough/arm/Makefile
> +++ b/xen/drivers/passthrough/arm/Makefile
> @@ -3,3 +3,4 @@ obj-$(CONFIG_ARM_SMMU) += smmu.o
>  obj-$(CONFIG_IPMMU_VMSA) += ipmmu-vmsa.o
>  obj-$(CONFIG_ARM_SMMU_V3) += smmu-v3.o
>  obj-$(CONFIG_ARM_VIRTUAL_IOMMU) += viommu.o
> +obj-$(CONFIG_VIRTUAL_ARM_SMMU_V3) += vsmmu-v3.o
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
> index 0b26bb27a2..b85ad730db 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.c
> +++ b/xen/drivers/passthrough/arm/smmu-v3.c
> @@ -93,6 +93,7 @@
>  #include <asm/platform.h>
>  
>  #include "smmu-v3.h"
> +#include "vsmmu-v3.h"
>  
>  #define ARM_SMMU_VTCR_SH_IS		3
>  #define ARM_SMMU_VTCR_RGN_WBWA		1
> @@ -2887,6 +2888,9 @@ static int __init arm_smmu_device_probe(struct platform_device *pdev)
>  	list_add(&smmu->devices, &arm_smmu_devices);
>  	spin_unlock(&arm_smmu_devices_lock);
>  
> +	/* Add to host IOMMU list to initialize vIOMMU for dom0 */
> +	add_to_host_iommu_list(ioaddr, iosize, dev_to_dt(pdev));
> +
>  	return 0;
>  
>  
> @@ -3240,6 +3244,9 @@ static __init int arm_smmu_dt_init(struct dt_device_node *dev,
>  
>  	platform_features &= smmu->features;
>  
> +	/* Set vIOMMU type to SMMUv3 */
> +	vsmmuv3_set_type();
> +
>  	return 0;
>  }
>  
> diff --git a/xen/drivers/passthrough/arm/viommu.c b/xen/drivers/passthrough/arm/viommu.c
> index 0c0efd668e..2b16f11017 100644
> --- a/xen/drivers/passthrough/arm/viommu.c
> +++ b/xen/drivers/passthrough/arm/viommu.c
> @@ -2,12 +2,55 @@
>  
>  #include <xen/errno.h>
>  #include <xen/init.h>
> +#include <xen/irq.h>
>  #include <xen/types.h>
> +#include <xen/sched.h>
> +#include <xen/domain-layout.h>
>  
>  #include <asm/viommu.h>
>  
> +/* List of all host IOMMUs */
> +LIST_HEAD(host_iommu_list);
> +
>  /* Struct to hold the vIOMMU ops and vIOMMU type */
>  static const struct viommu_desc __ro_after_init *cur_viommu;
> +static bool host_iommu_list_incomplete;
> +
> +/* Common function for adding to host_iommu_list */
> +void __init add_to_host_iommu_list(paddr_t addr, paddr_t size,
> +                            const struct dt_device_node *node)
> +{
> +    struct host_iommu *iommu_data;
> +    int irq;
> +
> +    iommu_data = xzalloc(struct host_iommu);
> +    if ( !iommu_data )
> +    {
> +        host_iommu_list_incomplete = true;
> +        printk(XENLOG_WARNING
> +               "vIOMMU: Cannot allocate memory for host IOMMU data\n");
> +        return;
> +    }
> +
> +    iommu_data->addr = addr;
> +    iommu_data->size = size;
> +    iommu_data->dt_node = node;
> +    irq = platform_get_irq(node, 0);
> +    if ( irq < 0 )
> +    {
> +        host_iommu_list_incomplete = true;
> +        printk(XENLOG_WARNING
> +               "vIOMMU: disabling support because IOMMU @0x%"PRIx64
> +               " has no usable IRQ (%d)\n", addr, irq);
> +        xfree(iommu_data);
> +        return;
> +    }
> +    iommu_data->irq = irq;
> +
> +    printk("vIOMMU: Found IOMMU @0x%"PRIx64"\n", addr);
> +
> +    list_add_tail(&iommu_data->entry, &host_iommu_list);
> +}
>  
>  int domain_viommu_init(struct domain *d, uint8_t viommu_type)
>  {
> @@ -33,12 +76,51 @@ int viommu_relinquish_resources(struct domain *d)
>  
>  uint8_t viommu_get_type(void)
>  {
> -    if ( !cur_viommu )
> +    if ( !cur_viommu || host_iommu_list_incomplete ||
> +         list_empty(&host_iommu_list) )
>          return XEN_DOMCTL_CONFIG_VIOMMU_NONE;
>  
>      return cur_viommu->viommu_type;
>  }
>  
> +void __init set_cur_viommu(const struct viommu_desc *desc)
> +{
> +    if ( cur_viommu && (cur_viommu != desc) )
> +    {
> +        printk("WARNING: Cannot set vIOMMU, already set to a different value\n");
> +        return;
> +    }
> +
> +    cur_viommu = desc;
> +}
> +
> +unsigned int domain_viommu_get_num_mmio_handlers(struct domain *d)
> +{
> +    if ( domain_use_host_layout(d) )
> +    {
> +        struct host_iommu *hw_iommu;
> +        int count = 0;
> +
> +        /*
> +        * For hardware domain, vIOMMU per pIOMMU is exposed. Number of
> +        * regions required for the configuration space is equal to number of
> +        * host IOMMUs.
> +        */
> +        list_for_each_entry(hw_iommu, &host_iommu_list, entry)
> +        {
> +            count++;
> +        }
> +
> +        return count;
> +    }
> +
> +    /*
> +     * For unpriviliged domains, single vIOMMU is exposed and requires one
> +     * region to cover the configuration space.
> +     */
> +    return 1;
> +}
> +
>  /*
>   * Local variables:
>   * mode: C
> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
> new file mode 100644
> index 0000000000..7540c6fc54
> --- /dev/null
> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
> @@ -0,0 +1,119 @@
> +/* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
> +
> +#include <xen/param.h>
> +#include <xen/sched.h>
> +#include <xen/domain-layout.h>
> +#include <asm/mmio.h>
> +#include <asm/viommu.h>
> +
> +struct virt_smmu {
> +    struct      domain *d;
> +    struct      list_head viommu_list;
> +};
> +
> +static int vsmmuv3_mmio_write(struct vcpu *v, mmio_info_t *info,
> +                              register_t r, void *priv)
> +{
> +    BUG_ON("unimplemented");
> +    return IO_HANDLED;
> +}
> +
> +static int vsmmuv3_mmio_read(struct vcpu *v, mmio_info_t *info,
> +                             register_t *r, void *priv)
> +{
> +    BUG_ON("unimplemented");
> +    return IO_HANDLED;
> +}

These stubs should return 0 instead of BUG_ON. Any guest access with
vSMMU could crash Xen otherwise. Returning 0 injects a data abort into
the guest instead.

With this fix:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

---

xen/arm: vsmmuv3: Add dummy support for virtual SMMUv3 for guests

From: Rahul Singh <rahul.singh@arm.com>

domain_viommu_init() will be called during domain creation and will add
the dummy trap handler for virtual IOMMUs for guests.

A host IOMMU list will be created when host IOMMU devices are probed
and this list will be used to create the IOMMU device tree node for
dom0. For dom0, 1-1 mapping will be established between vIOMMU in dom0
and physical IOMMU.

For domUs, the 1-N mapping will be established between domU and physical
IOMMUs. A new area has been reserved in the arm guest physical map at
which the emulated vIOMMU node is created in the device tree.

Also set the vIOMMU type to vSMMUv3 to enable vIOMMU framework to call
vSMMUv3 domain creation/destroy functions.

Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: return 0 (data abort) from the stub MMIO handlers instead of
 BUG_ON("unimplemented"), which is always true and crashed Xen]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/a6d7f93fc74bed5c2b0a6057b88542660fd30128.1793726692.git.milan_djokic@epam.com
---
 xen/arch/arm/domain.c                  |   6 +-
 xen/arch/arm/include/asm/domain.h      |   5 ++
 xen/arch/arm/include/asm/viommu.h      |  36 ++++++++
 xen/drivers/passthrough/Kconfig        |   8 ++
 xen/drivers/passthrough/arm/Makefile   |   1 +
 xen/drivers/passthrough/arm/smmu-v3.c  |   7 ++
 xen/drivers/passthrough/arm/viommu.c   |  84 ++++++++++++++++-
 xen/drivers/passthrough/arm/vsmmu-v3.c | 119 +++++++++++++++++++++++++
 xen/drivers/passthrough/arm/vsmmu-v3.h |  20 +++++
 xen/include/public/arch-arm.h          |   5 ++
 10 files changed, 289 insertions(+), 2 deletions(-)
 create mode 100644 xen/drivers/passthrough/arm/vsmmu-v3.c
 create mode 100644 xen/drivers/passthrough/arm/vsmmu-v3.h

diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index 530869f99223..3aaf6f1106e5 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -668,7 +668,8 @@ int arch_sanitise_domain_config(const struct xen_domctl_createdomain *config)
         return -EINVAL;
     }
 
-    if ( config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
+    if ( config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE &&
+         config->arch.viommu_type != viommu_get_type() )
     {
         dprintk(XENLOG_INFO,
                 "vIOMMU type requested not supported by the platform or Xen\n");
@@ -724,6 +725,9 @@ int arch_domain_create(struct domain *d,
 
     count += domain_vpci_get_num_mmio_handlers(d);
 
+    if ( config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
+        count += domain_viommu_get_num_mmio_handlers(d);
+
     if ( (rc = domain_io_init(d, count + MAX_IO_HANDLER)) != 0 )
         goto fail;
 
diff --git a/xen/arch/arm/include/asm/domain.h b/xen/arch/arm/include/asm/domain.h
index c3d2c4981fbd..70af0bf8b752 100644
--- a/xen/arch/arm/include/asm/domain.h
+++ b/xen/arch/arm/include/asm/domain.h
@@ -102,6 +102,11 @@ struct arch_domain
 #ifdef CONFIG_MPU
     uint8_t v8r_el1_msa;
 #endif
+
+#ifdef CONFIG_ARM_VIRTUAL_IOMMU
+    struct list_head viommu_list;     /* List of virtual IOMMUs */
+#endif
+
 }  __cacheline_aligned;
 
 struct arch_vcpu
diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm/viommu.h
index 95f82d9cf582..287595068bec 100644
--- a/xen/arch/arm/include/asm/viommu.h
+++ b/xen/arch/arm/include/asm/viommu.h
@@ -3,9 +3,23 @@
 #define __ARCH_ARM_VIOMMU_H__
 
 #include <xen/lib.h>
+#include <xen/list.h>
 #include <xen/types.h>
 #include <public/xen.h>
 
+/* data structure for each hardware IOMMU */
+struct host_iommu {
+    struct list_head entry;
+    /* IOMMU DT node used to establish virtual to physical IOMMU/SID mapping */
+    const struct dt_device_node *dt_node;
+    /* Used for dom0 vIOMMU instantiation (1-1 MMIO regions mappings) */
+    paddr_t addr;
+    /* Used for dom0 vIOMMU instantiation (1-1 MMIO regions mappings) */
+    paddr_t size;
+    /* Used for dom0 EVTQ and GERROR interrupts (1-1 IRQ mapping) */
+    uint32_t irq;
+};
+
 struct viommu_ops {
     /*
      * Called during domain construction if toolstack requests to enable
@@ -32,9 +46,15 @@ struct viommu_desc {
 
 #ifdef CONFIG_ARM_VIRTUAL_IOMMU
 
+extern struct list_head host_iommu_list;
+
 int domain_viommu_init(struct domain *d, uint8_t viommu_type);
 int viommu_relinquish_resources(struct domain *d);
 uint8_t viommu_get_type(void);
+void add_to_host_iommu_list(paddr_t addr, paddr_t size,
+                            const struct dt_device_node *node);
+void set_cur_viommu(const struct viommu_desc *desc);
+unsigned int domain_viommu_get_num_mmio_handlers(struct domain *d);
 
 #else
 
@@ -56,6 +76,22 @@ static inline int viommu_relinquish_resources(struct domain *d)
     return 0;
 }
 
+static inline void __init add_to_host_iommu_list(paddr_t addr, paddr_t size,
+                                          const struct dt_device_node *node)
+{
+    return;
+}
+
+static inline unsigned int domain_viommu_get_num_mmio_handlers(struct domain *d)
+{
+    return 0;
+}
+
+static inline void __init set_cur_viommu(const struct viommu_desc *desc)
+{
+    return;
+}
+
 #endif /* CONFIG_ARM_VIRTUAL_IOMMU */
 
 #endif /* __ARCH_ARM_VIOMMU_H__ */
diff --git a/xen/drivers/passthrough/Kconfig b/xen/drivers/passthrough/Kconfig
index a92cfbea9835..40d072822f6c 100644
--- a/xen/drivers/passthrough/Kconfig
+++ b/xen/drivers/passthrough/Kconfig
@@ -40,6 +40,14 @@ config ARM_VIRTUAL_IOMMU
 	help
 	  Support virtual IOMMU infrastructure to implement vIOMMU.
 
+config VIRTUAL_ARM_SMMU_V3
+	bool "ARM Ltd. Virtual SMMUv3 Support (UNSUPPORTED)"
+	depends on ARM_SMMU_V3 && ARM_VIRTUAL_IOMMU
+	help
+	 Support for implementations of the virtual ARM System MMU architecture
+	 version 3. Virtual SMMUv3 is unsupported feature and should not be used
+	 in production.
+
 endif
 
 config AMD_IOMMU
diff --git a/xen/drivers/passthrough/arm/Makefile b/xen/drivers/passthrough/arm/Makefile
index 8f69b09cd2b0..782ad4c02ce2 100644
--- a/xen/drivers/passthrough/arm/Makefile
+++ b/xen/drivers/passthrough/arm/Makefile
@@ -3,3 +3,4 @@ obj-$(CONFIG_ARM_SMMU) += smmu.o
 obj-$(CONFIG_IPMMU_VMSA) += ipmmu-vmsa.o
 obj-$(CONFIG_ARM_SMMU_V3) += smmu-v3.o
 obj-$(CONFIG_ARM_VIRTUAL_IOMMU) += viommu.o
+obj-$(CONFIG_VIRTUAL_ARM_SMMU_V3) += vsmmu-v3.o
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index 3e9a5844736f..4191b88c046a 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -94,6 +94,7 @@
 #include <asm/suspend.h>
 
 #include "smmu-v3.h"
+#include "vsmmu-v3.h"
 
 #ifdef CONFIG_SYSTEM_SUSPEND
 #define init_or_smmu_suspend
@@ -2982,6 +2983,9 @@ static int __init arm_smmu_device_probe(struct platform_device *pdev)
 	list_add(&smmu->devices, &arm_smmu_devices);
 	spin_unlock(&arm_smmu_devices_lock);
 
+	/* Add to host IOMMU list to initialize vIOMMU for dom0 */
+	add_to_host_iommu_list(ioaddr, iosize, dev_to_dt(pdev));
+
 	return 0;
 
 out_free:
@@ -3485,6 +3489,9 @@ static __init int arm_smmu_dt_init(struct dt_device_node *dev,
 
 	platform_features &= smmu->features;
 
+	/* Set vIOMMU type to SMMUv3 */
+	vsmmuv3_set_type();
+
 	return 0;
 }
 
diff --git a/xen/drivers/passthrough/arm/viommu.c b/xen/drivers/passthrough/arm/viommu.c
index 0c0efd668e79..2b16f110177d 100644
--- a/xen/drivers/passthrough/arm/viommu.c
+++ b/xen/drivers/passthrough/arm/viommu.c
@@ -2,12 +2,55 @@
 
 #include <xen/errno.h>
 #include <xen/init.h>
+#include <xen/irq.h>
 #include <xen/types.h>
+#include <xen/sched.h>
+#include <xen/domain-layout.h>
 
 #include <asm/viommu.h>
 
+/* List of all host IOMMUs */
+LIST_HEAD(host_iommu_list);
+
 /* Struct to hold the vIOMMU ops and vIOMMU type */
 static const struct viommu_desc __ro_after_init *cur_viommu;
+static bool host_iommu_list_incomplete;
+
+/* Common function for adding to host_iommu_list */
+void __init add_to_host_iommu_list(paddr_t addr, paddr_t size,
+                            const struct dt_device_node *node)
+{
+    struct host_iommu *iommu_data;
+    int irq;
+
+    iommu_data = xzalloc(struct host_iommu);
+    if ( !iommu_data )
+    {
+        host_iommu_list_incomplete = true;
+        printk(XENLOG_WARNING
+               "vIOMMU: Cannot allocate memory for host IOMMU data\n");
+        return;
+    }
+
+    iommu_data->addr = addr;
+    iommu_data->size = size;
+    iommu_data->dt_node = node;
+    irq = platform_get_irq(node, 0);
+    if ( irq < 0 )
+    {
+        host_iommu_list_incomplete = true;
+        printk(XENLOG_WARNING
+               "vIOMMU: disabling support because IOMMU @0x%"PRIx64
+               " has no usable IRQ (%d)\n", addr, irq);
+        xfree(iommu_data);
+        return;
+    }
+    iommu_data->irq = irq;
+
+    printk("vIOMMU: Found IOMMU @0x%"PRIx64"\n", addr);
+
+    list_add_tail(&iommu_data->entry, &host_iommu_list);
+}
 
 int domain_viommu_init(struct domain *d, uint8_t viommu_type)
 {
@@ -33,12 +76,51 @@ int viommu_relinquish_resources(struct domain *d)
 
 uint8_t viommu_get_type(void)
 {
-    if ( !cur_viommu )
+    if ( !cur_viommu || host_iommu_list_incomplete ||
+         list_empty(&host_iommu_list) )
         return XEN_DOMCTL_CONFIG_VIOMMU_NONE;
 
     return cur_viommu->viommu_type;
 }
 
+void __init set_cur_viommu(const struct viommu_desc *desc)
+{
+    if ( cur_viommu && (cur_viommu != desc) )
+    {
+        printk("WARNING: Cannot set vIOMMU, already set to a different value\n");
+        return;
+    }
+
+    cur_viommu = desc;
+}
+
+unsigned int domain_viommu_get_num_mmio_handlers(struct domain *d)
+{
+    if ( domain_use_host_layout(d) )
+    {
+        struct host_iommu *hw_iommu;
+        int count = 0;
+
+        /*
+        * For hardware domain, vIOMMU per pIOMMU is exposed. Number of
+        * regions required for the configuration space is equal to number of
+        * host IOMMUs.
+        */
+        list_for_each_entry(hw_iommu, &host_iommu_list, entry)
+        {
+            count++;
+        }
+
+        return count;
+    }
+
+    /*
+     * For unpriviliged domains, single vIOMMU is exposed and requires one
+     * region to cover the configuration space.
+     */
+    return 1;
+}
+
 /*
  * Local variables:
  * mode: C
diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
new file mode 100644
index 000000000000..563fe97857da
--- /dev/null
+++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
@@ -0,0 +1,119 @@
+/* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
+
+#include <xen/param.h>
+#include <xen/sched.h>
+#include <xen/domain-layout.h>
+#include <asm/mmio.h>
+#include <asm/viommu.h>
+
+struct virt_smmu {
+    struct      domain *d;
+    struct      list_head viommu_list;
+};
+
+static int vsmmuv3_mmio_write(struct vcpu *v, mmio_info_t *info,
+                              register_t r, void *priv)
+{
+    /* Not emulated yet: inject a data abort. */
+    return 0;
+}
+
+static int vsmmuv3_mmio_read(struct vcpu *v, mmio_info_t *info,
+                             register_t *r, void *priv)
+{
+    /* Not emulated yet: inject a data abort. */
+    return 0;
+}
+
+static const struct mmio_handler_ops vsmmuv3_mmio_handler = {
+    .read  = vsmmuv3_mmio_read,
+    .write = vsmmuv3_mmio_write,
+};
+
+static int vsmmuv3_init_single(struct domain *d, paddr_t addr, paddr_t size)
+{
+    struct virt_smmu *smmu;
+
+    smmu = xzalloc(struct virt_smmu);
+    if ( !smmu )
+        return -ENOMEM;
+
+    smmu->d = d;
+
+    register_mmio_handler(d, &vsmmuv3_mmio_handler, addr, size, smmu);
+
+    /* Register the vIOMMU to be able to clean it up later. */
+    list_add_tail(&smmu->viommu_list, &d->arch.viommu_list);
+
+    return 0;
+}
+
+static int domain_vsmmuv3_init(struct domain *d)
+{
+    int ret;
+
+    INIT_LIST_HEAD(&d->arch.viommu_list);
+
+    if ( domain_use_host_layout(d) )
+    {
+        struct host_iommu *hw_iommu;
+
+        list_for_each_entry(hw_iommu, &host_iommu_list, entry)
+        {
+            ret = vsmmuv3_init_single(d, hw_iommu->addr, hw_iommu->size);
+            if ( ret )
+                return ret;
+        }
+    }
+    else
+    {
+        ret = vsmmuv3_init_single(d, GUEST_VSMMUV3_BASE, GUEST_VSMMUV3_SIZE);
+        if ( ret )
+            return ret;
+    }
+
+    return 0;
+}
+
+static int vsmmuv3_relinquish_resources(struct domain *d)
+{
+    struct virt_smmu *pos, *temp;
+
+    /* Cope with uninitialized vIOMMU */
+    if ( list_head_is_null(&d->arch.viommu_list) )
+        return 0;
+
+    list_for_each_entry_safe(pos, temp, &d->arch.viommu_list, viommu_list )
+    {
+        list_del(&pos->viommu_list);
+        xfree(pos);
+    }
+
+    return 0;
+}
+
+static const struct viommu_ops vsmmuv3_ops = {
+    .domain_init = domain_vsmmuv3_init,
+    .relinquish_resources = vsmmuv3_relinquish_resources,
+};
+
+static const struct viommu_desc vsmmuv3_desc = {
+    .ops = &vsmmuv3_ops,
+    .viommu_type = XEN_DOMCTL_CONFIG_VIOMMU_SMMUV3,
+};
+
+void __init vsmmuv3_set_type(void)
+{
+    const struct viommu_desc *desc = &vsmmuv3_desc;
+
+    set_cur_viommu(desc);
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.h b/xen/drivers/passthrough/arm/vsmmu-v3.h
new file mode 100644
index 000000000000..9f4c86abd5bb
--- /dev/null
+++ b/xen/drivers/passthrough/arm/vsmmu-v3.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
+#ifndef __ARCH_ARM_VSMMU_V3_H__
+#define __ARCH_ARM_VSMMU_V3_H__
+
+#include <asm/viommu.h>
+
+#ifdef CONFIG_VIRTUAL_ARM_SMMU_V3
+
+void vsmmuv3_set_type(void);
+
+#else
+
+static inline void __init vsmmuv3_set_type(void)
+{
+    return;
+}
+
+#endif /* CONFIG_VIRTUAL_ARM_SMMU_V3 */
+
+#endif /* __ARCH_ARM_VSMMU_V3_H__ */
diff --git a/xen/include/public/arch-arm.h b/xen/include/public/arch-arm.h
index a7d456be083e..7c76f2afd480 100644
--- a/xen/include/public/arch-arm.h
+++ b/xen/include/public/arch-arm.h
@@ -335,6 +335,7 @@ DEFINE_XEN_GUEST_HANDLE(vcpu_guest_context_t);
 #define XEN_DOMCTL_CONFIG_ARM_V8R_EL1_MSA_VMSA    2
 
 #define XEN_DOMCTL_CONFIG_VIOMMU_NONE   0
+#define XEN_DOMCTL_CONFIG_VIOMMU_SMMUV3 1
 
 struct xen_arch_domainconfig {
     /* IN */
@@ -449,6 +450,10 @@ typedef uint64_t xen_callback_t;
 #define GUEST_GICV3_GICR0_BASE     xen_mk_ullong(0x03020000) /* vCPU0..127 */
 #define GUEST_GICV3_GICR0_SIZE     xen_mk_ullong(0x01000000)
 
+/* vsmmuv3 MMIO mappings */
+#define GUEST_VSMMUV3_BASE     xen_mk_ullong(0x04040000)
+#define GUEST_VSMMUV3_SIZE     xen_mk_ullong(0x00020000)
+
 /*
  * 256 MB is reserved for VPCI configuration space based on calculation
  * 256 buses x 32 devices x 8 functions x 4 KB = 256 MB
-- 
2.47.3

--8323329-1988010433-1797036653=:3321280--

