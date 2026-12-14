Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D38606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2BFy9+u
Received: from list by lists.xenproject.org with outflank-mailman.1529285.1712187 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcwbi-0000BT-13; Mon, 14 Dec 2026 03:20:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529285.1712187; Mon, 14 Dec 2026 03:20:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcwbh-0000BM-U0; Mon, 14 Dec 2026 03:20:09 +0000
Received: by outflank-mailman (input) for mailman id 1529285;
 Mon, 14 Dec 2026 03:20:09 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcwbh-0000BF-0W
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 03:20:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcwbg-00Cl1z-0z
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:20:08 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f5fd4-2eae-0a2a0a5409dd-0a2a45049eae-38
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:20:07 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f6066-b57f-0a2a45040019-ac6904fee274-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:20:07 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C0CF461387;
 Mon, 14 Dec 2026 03:20:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86991F00936;
 Mon, 14 Dec 2026 03:20:03 +0000 (UTC)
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
	s=k20260515; t=1797218405;
	bh=InzsiLM96GN+UqccqDBGcNqxQJVhHA+9jnwTQeL57sI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=b2BFy9+uznkLc+ZHAPIgpyEcV3M0XuKo1dfKXbttj9HTZj8Wn1+mikmMbRK28s2N1
	 0VODLEgf4XSFed0VP0JE0bFwIX+CCL+Ks3fkxjK8bzJOvrN8yj7mA3zH2WOORy0efN
	 KAfsIUrPnlzksr5cgm0OIIL0csxCX/FGgnyNcWgfKn0gpei1phR1mwLXcyhR5QWegN
	 Un2QT79FobwRw4xdIyB3SytOH1cfrAPGWRICIvi4Ln86fPct8kpz9GE32teEup+OnS
	 yWBMdVOvwWGLPFOmHAPN7FHt+4/2qEy4EfsSR56HeOVfdhxkEbwUQSAX7nPHb4vXAn
	 N9+3ezMkvWgxg==
Date: Sun, 13 Dec 2026 19:20:02 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Rahul Singh <rahul.singh@arm.com>, Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.com>
Subject: Re: [PATCH v5 20/22] xen/arm: vIOMMU vSID->pSID mapping layer
In-Reply-To: <112c09580e509dd89db411fd61e556d8637582d4.1793726692.git.milan_djokic@epam.com>
Message-ID: <c33ee69f-a714-f691-f9c8-7baf236a97c9@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <112c09580e509dd89db411fd61e556d8637582d4.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797218407-520D5B50-5C8539B8/0/0
X-purgate-type: clean
X-purgate-size: 34941
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> Introduce a vIOMMU mapping layer to support passthrough of IOMMU devices
> attached to different physical IOMMUs, including devices with the same
> Stream ID.
> 
> Add a new generic vIOMMU API, viommu_allocate_vsid(), which allocates a
> guest vSID and maps it to the input pSID and the backing physical SMMU.
> 
> Once the mapping is established, the guest uses the vSID for stage-1
> commands, and Xen translates the vSID to the corresponding pSID before
> processing the command on the physical SMMU.
> 
> Implement usage of the new API for dom0less guests. Allocate vSIDs when
> creating the guest device tree and replace the original pSIDs with vSIDs
> that are subsequently used by the guest driver.
> 
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/arch/arm/include/asm/viommu.h       |  12 ++
>  xen/common/device-tree/dom0less-build.c |  35 +++--
>  xen/drivers/passthrough/arm/smmu-v3.c   |  10 +-
>  xen/drivers/passthrough/arm/viommu.c    |   9 ++
>  xen/drivers/passthrough/arm/vsmmu-v3.c  | 184 +++++++++++++++++++++++-
>  xen/include/xen/iommu.h                 |   6 +-
>  6 files changed, 242 insertions(+), 14 deletions(-)
> 
> diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm/viommu.h
> index 5ae21042f0..3d0eb92655 100644
> --- a/xen/arch/arm/include/asm/viommu.h
> +++ b/xen/arch/arm/include/asm/viommu.h
> @@ -34,6 +34,16 @@ struct viommu_ops {
>       * Called during domain destruction to free resources used by vIOMMU.
>       */
>      int (*relinquish_resources)(struct domain *d);
> +
> +    /*
> +     * Allocate free vSID/vRID for the guest device and establish vID->pID mapping
> +     * Called during domain device assignment.
> +     * Returns 0 on success and sets vsid argument to newly allocated vSID/vRID
> +     * mapped to physical ID (id argument).
> +     * Negative error code returned if allocation fails.
> +     */
> +    int (*allocate_vsid)(struct domain *d, uint32_t id, uint32_t phandle,
> +                         uint32_t *vsid);
>  };
>  
>  struct viommu_desc {
> @@ -54,6 +64,8 @@ extern struct list_head host_iommu_list;
>  int domain_viommu_init(struct domain *d, uint8_t viommu_type);
>  int viommu_relinquish_resources(struct domain *d);
>  uint8_t viommu_get_type(void);
> +int viommu_allocate_vsid(struct domain *d, uint32_t id, uint32_t phandle,
> +                         uint32_t *vsid);
>  void add_to_host_iommu_list(paddr_t addr, paddr_t size,
>                              const struct dt_device_node *node,
>                              const void *iommu);
> diff --git a/xen/common/device-tree/dom0less-build.c b/xen/common/device-tree/dom0less-build.c
> index 970f89ef68..3b2a888698 100644
> --- a/xen/common/device-tree/dom0less-build.c
> +++ b/xen/common/device-tree/dom0less-build.c
> @@ -32,6 +32,10 @@
>  #include <xen/static-memory.h>
>  #include <xen/static-shmem.h>
>  
> +#ifdef CONFIG_ARM_VIRTUAL_IOMMU
> +#include <asm/viommu.h>
> +#endif
> +
>  #define XENSTORE_PFN_LATE_ALLOC UINT64_MAX
>  
>  static domid_t __initdata xs_domid = DOMID_INVALID;
> @@ -333,11 +337,12 @@ static int __init handle_prop_pfdt(struct kernel_info *kinfo,
>  }
>  
>  #ifdef CONFIG_ARM_VIRTUAL_IOMMU
> -static int __init modify_pfdt_node(void *pfdt, int nodeoff)
> +static int __init modify_pfdt_node(void *pfdt, int nodeoff, struct domain *d)
>  {
>      int proplen, i, rc;
>      const fdt32_t *prop;
>      fdt32_t *prop_c;
> +    uint32_t psid, phandle, vsid;
>  
>      prop = fdt_getprop(pfdt, nodeoff, "iommus", &proplen);
>      if ( !prop )
> @@ -347,10 +352,23 @@ static int __init modify_pfdt_node(void *pfdt, int nodeoff)
>      if ( !prop_c )
>          return -ENOMEM;
>  
> +    /* 
> +     * Assign <vIOMMU vSID> pairs to iommus property and establish
> +     * vSID->pSID mappings
> +     */
>      for ( i = 0; i < proplen / 8; ++i )
>      {
> +        phandle = fdt32_to_cpu(prop[i * 2]);
> +        psid = fdt32_to_cpu(prop[i * 2 + 1]);
> +        rc = viommu_allocate_vsid(d, psid, phandle, &vsid);
> +        if ( rc )
> +        {
> +            dprintk(XENLOG_ERR, "(DOMID=%u) Failed to allocate vSID for "
> +                    "pSID: %u, pIOMMU: %u", d->domain_id, psid, phandle);
> +            goto out;
> +        }
>          prop_c[i * 2] = cpu_to_fdt32(GUEST_PHANDLE_VSMMUV3);
> -        prop_c[i * 2 + 1] = prop[i * 2 + 1];
> +        prop_c[i * 2 + 1] = cpu_to_fdt32(vsid);
>      }
>  
>      rc = fdt_setprop(pfdt, nodeoff, "iommus", prop_c, proplen);
> @@ -365,7 +383,8 @@ static int __init modify_pfdt_node(void *pfdt, int nodeoff)
>      return rc;
>  }
>  #else
> -static inline int __init modify_pfdt_node(void *pfdt, int nodeoff)
> +static inline int __init modify_pfdt_node(void *pfdt, int nodeoff,
> +                                          struct domain *d)
>  {
>      return -EOPNOTSUPP;
>  }
> @@ -374,7 +393,7 @@ static inline int __init modify_pfdt_node(void *pfdt, int nodeoff)
>  static int __init scan_pfdt_node(struct kernel_info *kinfo, void *pfdt,
>                                   int nodeoff,
>                                   uint32_t address_cells, uint32_t size_cells,
> -                                 bool scan_passthrough_prop)
> +                                 bool scan_passthrough_prop, struct domain *d)
>  {
>      int rc = 0;
>      void *fdt = kinfo->fdt;
> @@ -397,12 +416,12 @@ static int __init scan_pfdt_node(struct kernel_info *kinfo, void *pfdt,
>      node_next = fdt_first_subnode(pfdt, nodeoff);
>      while ( node_next > 0 )
>      {
> -        rc = modify_pfdt_node(pfdt, node_next);
> +        rc = modify_pfdt_node(pfdt, node_next, d);
>          if ( rc )
>              return rc;
>  
>          rc = scan_pfdt_node(kinfo, pfdt, node_next, address_cells, size_cells,
> -                            scan_passthrough_prop);
> +                            scan_passthrough_prop, d);
>          if ( rc )
>              return rc;
>  
> @@ -489,7 +508,7 @@ static int __init domain_handle_dtb_boot_module(struct domain *d,
>              res = scan_pfdt_node(kinfo, pfdt, node_next,
>                                   DT_ROOT_NODE_ADDR_CELLS_DEFAULT,
>                                   DT_ROOT_NODE_SIZE_CELLS_DEFAULT,
> -                                 false);
> +                                 false, d);
>              if ( res )
>                  goto out;
>              continue;
> @@ -499,7 +518,7 @@ static int __init domain_handle_dtb_boot_module(struct domain *d,
>              res = scan_pfdt_node(kinfo, pfdt, node_next,
>                                   DT_ROOT_NODE_ADDR_CELLS_DEFAULT,
>                                   DT_ROOT_NODE_SIZE_CELLS_DEFAULT,
> -                                 true);
> +                                 true, d);
>              if ( res )
>                  goto out;
>              continue;
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
> index f213b3de12..b0ec004960 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.c
> +++ b/xen/drivers/passthrough/arm/smmu-v3.c
> @@ -3103,7 +3103,7 @@ static struct arm_smmu_device *arm_smmu_get_by_dev(const struct device *dev)
>  }
>  
>  static struct iommu_domain *arm_smmu_get_domain_by_sid(struct domain *d,
> -				u32 sid)
> +				u32 sid, const struct arm_smmu_device *smmu)
>  {
>  	int i;
>  	unsigned long flags;
> @@ -3119,6 +3119,9 @@ static struct iommu_domain *arm_smmu_get_domain_by_sid(struct domain *d,
>  	list_for_each_entry(io_domain, &xen_domain->contexts, list) {
>  		smmu_domain = to_smmu_domain(io_domain);
>  
> +		if (smmu_domain->smmu != smmu)
> +			continue;
> +
>  		spin_lock_irqsave(&smmu_domain->devices_lock, flags);
>  		list_for_each_entry(master, &smmu_domain->devices, domain_head) {
>  			for (i = 0; i < master->num_streams; i++) {
> @@ -3347,7 +3350,8 @@ static void arm_smmu_iommu_xen_domain_teardown(struct domain *d)
>  }
>  
>  static int arm_smmu_attach_guest_config(struct domain *d, uint32_t sid,
> -		const struct iommu_guest_config *cfg)
> +				const struct iommu_guest_config *cfg,
> +				const struct arm_smmu_device *smmu)
>  {
>  	int ret = -EINVAL;
>  	unsigned long flags;
> @@ -3357,7 +3361,7 @@ static int arm_smmu_attach_guest_config(struct domain *d, uint32_t sid,
>  	struct iommu_domain *io_domain;
>  
>  	spin_lock(&xen_domain->lock);
> -	io_domain = arm_smmu_get_domain_by_sid(d, sid);
> +	io_domain = arm_smmu_get_domain_by_sid(d, sid, smmu);
>  	if (!io_domain) {
>  		ret = -ENODEV;
>  		goto out;
> diff --git a/xen/drivers/passthrough/arm/viommu.c b/xen/drivers/passthrough/arm/viommu.c
> index b4b91ab1cb..e476567b49 100644
> --- a/xen/drivers/passthrough/arm/viommu.c
> +++ b/xen/drivers/passthrough/arm/viommu.c
> @@ -76,6 +76,15 @@ int viommu_relinquish_resources(struct domain *d)
>      return cur_viommu->ops->relinquish_resources(d);
>  }
>  
> +int viommu_allocate_vsid(struct domain *d, uint32_t id, uint32_t phandle,
> +                         uint32_t *vsid)
> +{
> +    if ( !cur_viommu )
> +        return -ENODEV;
> +
> +    return cur_viommu->ops->allocate_vsid(d, id, phandle, vsid);
> +}
> +
>  uint8_t viommu_get_type(void)
>  {
>      if ( !cur_viommu || host_iommu_list_incomplete ||
> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
> index 24588affe9..5d225ccc08 100644
> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
> @@ -86,6 +86,8 @@
>  #define smmu_get_ste_s1ctxptr(x)    FIELD_PREP(STRTAB_STE_0_S1CTXPTR_MASK, \
>                                      FIELD_GET(STRTAB_STE_0_S1CTXPTR_MASK, x))
>  
> +#define MAX_VSID   (1 << SMMU_IDR1_SIDSIZE)
> +
>  /* event queue entry */
>  struct arm_smmu_evtq_ent {
>      /* Common fields */
> @@ -133,6 +135,14 @@ struct arm_vsmmu_queue {
>      uint8_t     max_n_shift;
>  };
>  
> +/* vSID->pSID mapping entry */
> +struct vsid_entry {
> +    struct list_head entry;
> +    uint32_t    vsid;
> +    uint32_t    psid;
> +    struct arm_smmu_device *smmu;
> +};
> +
>  struct virt_smmu {
>      struct      domain *d;
>      struct      list_head viommu_list;
> @@ -157,6 +167,8 @@ struct virt_smmu {
>      spinlock_t  cr2_lock;
>      spinlock_t  strtab_cfg_lock;
>      spinlock_t  irq_cfg_lock;
> +    spinlock_t vsids_lock;
> +    struct list_head vsids;
>  };
>  
>  /* Helper functions */
> @@ -379,8 +391,31 @@ int arm_vsmmu_handle_evt(struct domain *d, struct device *dev, uint64_t *evt)
>      }
>      else
>      {
> +        uint32_t sid = FIELD_GET(EVTQ_0_SID, evt[0]);
> +        struct vsid_entry *vsid;
> +        bool found = false;
> +
>          smmu = list_entry(d->arch.viommu_list.next,
>                            struct virt_smmu, viommu_list);
> +
> +        spin_lock(&smmu->vsids_lock);
> +
> +        /* Translate pSID->vSID */
> +        list_for_each_entry(vsid, &smmu->vsids, entry)
> +        {
> +            if ( vsid->psid == sid && vsid->smmu->dev == dev )
> +            {
> +                evt[0] &= ~EVTQ_0_SID;
> +                evt[0] |= FIELD_PREP(EVTQ_0_SID, vsid->vsid);
> +                found = true;
> +                break;
> +            }
> +        }
> +
> +        spin_unlock(&smmu->vsids_lock);
> +
> +        if ( !found )
> +            return -ENOENT;
>      }
>  
>      ret = arm_vsmmu_write_evtq(smmu, evt);
> @@ -558,6 +593,71 @@ static int arm_vsmmu_handle_cfgi_ste(struct virt_smmu *smmu, uint64_t *cmdptr)
>      struct arm_vsmmu_s1_trans_cfg s1_cfg = {0};
>      uint32_t sid = smmu_cmd_get_sid(cmdptr[0]);
>      struct iommu_guest_config guest_cfg = {0};
> +    struct arm_smmu_device *phys_smmu = NULL;
> +    struct host_iommu *host_iommu;
> +    uint32_t psid;
> +    struct arm_smmu_evtq_ent ent = {
> +        .opcode = EVT_ID_BAD_STREAMID,
> +        .sid = sid,
> +        .c_bad_ste_streamid = {
> +            .ssid = 0,
> +            .ssv = false,
> +        },
> +    };
> +
> +    /* vIOMMU->pIOMMU identity mapped for HW domain */
> +    if ( domain_use_host_layout(d) )
> +    {
> +        psid = sid;
> +        list_for_each_entry(host_iommu, &host_iommu_list, entry)
> +        {
> +            if ( host_iommu->addr == smmu->addr )
> +            {
> +                phys_smmu = (struct arm_smmu_device *) host_iommu->iommu;
> +                break;
> +            }
> +        }
> +    }
> +    else {
> +        struct vsid_entry *vsid_entry;
> +        bool entry_found = false;
> +
> +        spin_lock(&smmu->vsids_lock);
> +        /* vSID out of range or no vSIDs allocated */
> +        if ( sid >= MAX_VSID || list_empty(&smmu->vsids) )
> +        {
> +            spin_unlock(&smmu->vsids_lock);
> +            arm_vsmmu_send_event(smmu, &ent);
> +            return -EINVAL;
> +        }
> +
> +        /* get vSID entry corresponding to passed vSID */
> +        list_for_each_entry(vsid_entry, &smmu->vsids, entry)
> +            if ( vsid_entry->vsid == sid )
> +            {
> +                entry_found = true;
> +                break;
> +            }
> +
> +        /* vSID not mapped */
> +        if ( !entry_found )
> +        {
> +            spin_unlock(&smmu->vsids_lock);
> +            arm_vsmmu_send_event(smmu, &ent);
> +            return -EINVAL;
> +        }
> +
> +        psid = vsid_entry->psid;
> +        phys_smmu = vsid_entry->smmu;
> +        spin_unlock(&smmu->vsids_lock);
> +    }
> +
> +    /* vSID mapped to invalid physical SMMU */
> +    if (!phys_smmu)
> +    {
> +        arm_vsmmu_send_event(smmu, &ent);
> +        return -EINVAL;
> +    }
>  
>      ret = arm_vsmmu_find_ste(smmu, sid, ste);
>      if ( ret )
> @@ -578,7 +678,7 @@ static int arm_vsmmu_handle_cfgi_ste(struct virt_smmu *smmu, uint64_t *cmdptr)
>      else
>          guest_cfg.config = ARM_SMMU_DOMAIN_S1;
>  
> -    ret = hd->platform_ops->attach_guest_config(d, sid, &guest_cfg);
> +    ret = hd->platform_ops->attach_guest_config(d, psid, &guest_cfg, phys_smmu);
>      if ( ret )
>          return ret;
>  
> @@ -1189,6 +1289,13 @@ static int vsmmuv3_init_single(struct domain *d, paddr_t addr,
>      smmu->cmdq.ent_size = CMDQ_ENT_DWORDS * DWORDS_BYTES;
>      smmu->evtq.ent_size = EVTQ_ENT_DWORDS * DWORDS_BYTES;
>  
> +    /*
> +     * vSID->pSID mapping layer is only used in the context of domains that
> +     * are not direct-mapped
> +     */
> +    if ( !domain_use_host_layout(d) )
> +        INIT_LIST_HEAD(&smmu->vsids);
> +
>      spin_lock_init(&smmu->cmd_queue_lock);
>      spin_lock_init(&smmu->evt_queue_lock);
>      spin_lock_init(&smmu->gerror_lock);
> @@ -1197,6 +1304,7 @@ static int vsmmuv3_init_single(struct domain *d, paddr_t addr,
>      spin_lock_init(&smmu->cr2_lock);
>      spin_lock_init(&smmu->strtab_cfg_lock);
>      spin_lock_init(&smmu->irq_cfg_lock);
> +    spin_lock_init(&smmu->vsids_lock);
>  
>      ret = vgic_reserve_virq(d, virq);
>      if ( !ret )
> @@ -1317,8 +1425,16 @@ static int vsmmuv3_relinquish_resources(struct domain *d)
>      if ( list_head_is_null(&d->arch.viommu_list) )
>          return 0;
>  
> -    list_for_each_entry_safe(pos, temp, &d->arch.viommu_list, viommu_list )
> +    list_for_each_entry_safe(pos, temp, &d->arch.viommu_list, viommu_list)
>      {
> +        struct vsid_entry *vsid, *vsid_temp;
> +
> +        list_for_each_entry_safe(vsid, vsid_temp, &pos->vsids, entry)
> +        {
> +            list_del(&vsid->entry);
> +            xfree(vsid);
> +        }

The virt_smmu comes from xzalloc(), so for a host-layout domain vsids
is {NULL, NULL}. Always INIT_LIST_HEAD(&smmu->vsids).

I also agree with Mykyta's points.

---

xen/arm: vIOMMU vSID->pSID mapping layer

From: Milan Djokic <milan_djokic@epam.com>

Introduce a vIOMMU mapping layer to support passthrough of IOMMU devices
attached to different physical IOMMUs, including devices with the same
Stream ID.

Add a new generic vIOMMU API, viommu_allocate_vsid(), which allocates a
guest vSID and maps it to the input pSID and the backing physical SMMU.

Once the mapping is established, the guest uses the vSID for stage-1
commands, and Xen translates the vSID to the corresponding pSID before
processing the command on the physical SMMU.

Implement usage of the new API for dom0less guests. Allocate vSIDs when
creating the guest device tree and replace the original pSIDs with vSIDs
that are subsequently used by the guest driver.

Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: always initialise the vsids list; give a (pSMMU, pSID) that is
 already mapped its existing vSID; pass the physical IOMMU to the generic
 attach_guest_config hook as const void *; se printk()]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/112c09580e509dd89db411fd61e556d8637582d4.1793726692.git.milan_djokic@epam.com
---
 xen/arch/arm/include/asm/viommu.h       |  12 ++
 xen/common/device-tree/dom0less-build.c |  37 ++++-
 xen/drivers/passthrough/arm/smmu-v3.c   |  11 +-
 xen/drivers/passthrough/arm/viommu.c    |   9 ++
 xen/drivers/passthrough/arm/vsmmu-v3.c  | 194 +++++++++++++++++++++++-
 xen/include/xen/iommu.h                 |   3 +-
 6 files changed, 252 insertions(+), 14 deletions(-)

diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm/viommu.h
index 2cb28cad4811..36c28e14a74b 100644
--- a/xen/arch/arm/include/asm/viommu.h
+++ b/xen/arch/arm/include/asm/viommu.h
@@ -34,6 +34,16 @@ struct viommu_ops {
      * Called during domain destruction to free resources used by vIOMMU.
      */
     int (*relinquish_resources)(struct domain *d);
+
+    /*
+     * Allocate free vSID/vRID for the guest device and establish vID->pID mapping
+     * Called during domain device assignment.
+     * Returns 0 on success and sets vsid argument to newly allocated vSID/vRID
+     * mapped to physical ID (id argument).
+     * Negative error code returned if allocation fails.
+     */
+    int (*allocate_vsid)(struct domain *d, uint32_t id, uint32_t phandle,
+                         uint32_t *vsid);
 };
 
 struct viommu_desc {
@@ -54,6 +64,8 @@ extern struct list_head host_iommu_list;
 int domain_viommu_init(struct domain *d, uint8_t viommu_type);
 int viommu_relinquish_resources(struct domain *d);
 uint8_t viommu_get_type(void);
+int viommu_allocate_vsid(struct domain *d, uint32_t id, uint32_t phandle,
+                         uint32_t *vsid);
 void add_to_host_iommu_list(paddr_t addr, paddr_t size,
                             const struct dt_device_node *node,
                             const void *iommu);
diff --git a/xen/common/device-tree/dom0less-build.c b/xen/common/device-tree/dom0less-build.c
index 46d730459dac..ef45ea370b37 100644
--- a/xen/common/device-tree/dom0less-build.c
+++ b/xen/common/device-tree/dom0less-build.c
@@ -32,6 +32,10 @@
 #include <xen/static-memory.h>
 #include <xen/static-shmem.h>
 
+#ifdef CONFIG_ARM_VIRTUAL_IOMMU
+#include <asm/viommu.h>
+#endif
+
 #define XENSTORE_PFN_LATE_ALLOC UINT64_MAX
 
 static domid_t __initdata xs_domid = DOMID_INVALID;
@@ -334,11 +338,13 @@ static int __init handle_prop_pfdt(struct kernel_info *kinfo,
 
 #ifdef CONFIG_ARM_VIRTUAL_IOMMU
 static int __init modify_pfdt_node(void *pfdt, int nodeoff,
-                                   const struct kernel_info *kinfo)
+                                   const struct kernel_info *kinfo,
+                                   struct domain *d)
 {
     int proplen, i, rc;
     const fdt32_t *prop;
     fdt32_t *prop_c;
+    uint32_t psid, phandle, vsid;
 
     /* Only a domain with a vIOMMU has a vIOMMU node to point at. */
     if ( kinfo->bd.create_cfg.arch.viommu_type ==
@@ -354,10 +360,24 @@ static int __init modify_pfdt_node(void *pfdt, int nodeoff,
     if ( !prop_c )
         return -ENOMEM;
 
+    /*
+     * Assign <vIOMMU vSID> pairs to iommus property and establish
+     * vSID->pSID mappings
+     */
     for ( i = 0; i < proplen / 8; ++i )
     {
+        phandle = fdt32_to_cpu(prop[i * 2]);
+        psid = fdt32_to_cpu(prop[i * 2 + 1]);
+        rc = viommu_allocate_vsid(d, psid, phandle, &vsid);
+        if ( rc )
+        {
+            printk(XENLOG_ERR
+                   "%pd: failed to allocate vSID for pSID %u, IOMMU phandle %u: %d\n",
+                   d, psid, phandle, rc);
+            goto out;
+        }
         prop_c[i * 2] = cpu_to_fdt32(GUEST_PHANDLE_VSMMUV3);
-        prop_c[i * 2 + 1] = prop[i * 2 + 1];
+        prop_c[i * 2 + 1] = cpu_to_fdt32(vsid);
     }
 
     rc = fdt_setprop(pfdt, nodeoff, "iommus", prop_c, proplen);
@@ -373,7 +393,8 @@ static int __init modify_pfdt_node(void *pfdt, int nodeoff,
 }
 #else
 static inline int __init modify_pfdt_node(void *pfdt, int nodeoff,
-                                          const struct kernel_info *kinfo)
+                                          const struct kernel_info *kinfo,
+                                          struct domain *d)
 {
     return 0;
 }
@@ -382,7 +403,7 @@ static inline int __init modify_pfdt_node(void *pfdt, int nodeoff,
 static int __init scan_pfdt_node(struct kernel_info *kinfo, void *pfdt,
                                  int nodeoff,
                                  uint32_t address_cells, uint32_t size_cells,
-                                 bool scan_passthrough_prop)
+                                 bool scan_passthrough_prop, struct domain *d)
 {
     int rc = 0;
     void *fdt = kinfo->fdt;
@@ -405,12 +426,12 @@ static int __init scan_pfdt_node(struct kernel_info *kinfo, void *pfdt,
     node_next = fdt_first_subnode(pfdt, nodeoff);
     while ( node_next > 0 )
     {
-        rc = modify_pfdt_node(pfdt, node_next, kinfo);
+        rc = modify_pfdt_node(pfdt, node_next, kinfo, d);
         if ( rc )
             return rc;
 
         rc = scan_pfdt_node(kinfo, pfdt, node_next, address_cells, size_cells,
-                            scan_passthrough_prop);
+                            scan_passthrough_prop, d);
         if ( rc )
             return rc;
 
@@ -497,7 +518,7 @@ static int __init domain_handle_dtb_boot_module(struct domain *d,
             res = scan_pfdt_node(kinfo, pfdt, node_next,
                                  DT_ROOT_NODE_ADDR_CELLS_DEFAULT,
                                  DT_ROOT_NODE_SIZE_CELLS_DEFAULT,
-                                 false);
+                                 false, d);
             if ( res )
                 goto out;
             continue;
@@ -507,7 +528,7 @@ static int __init domain_handle_dtb_boot_module(struct domain *d,
             res = scan_pfdt_node(kinfo, pfdt, node_next,
                                  DT_ROOT_NODE_ADDR_CELLS_DEFAULT,
                                  DT_ROOT_NODE_SIZE_CELLS_DEFAULT,
-                                 true);
+                                 true, d);
             if ( res )
                 goto out;
             continue;
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index c36951324fc5..eccd34376670 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -3206,7 +3206,7 @@ static struct arm_smmu_device *arm_smmu_get_by_dev(const struct device *dev)
 }
 
 static struct iommu_domain *arm_smmu_get_domain_by_sid(struct domain *d,
-				u32 sid)
+				u32 sid, const struct arm_smmu_device *smmu)
 {
 	int i;
 	unsigned long flags;
@@ -3222,6 +3222,9 @@ static struct iommu_domain *arm_smmu_get_domain_by_sid(struct domain *d,
 	list_for_each_entry(io_domain, &xen_domain->contexts, list) {
 		smmu_domain = to_smmu_domain(io_domain);
 
+		if (smmu_domain->smmu != smmu)
+			continue;
+
 		spin_lock_irqsave(&smmu_domain->devices_lock, flags);
 		list_for_each_entry(master, &smmu_domain->devices, domain_head) {
 			for (i = 0; i < master->num_streams; i++) {
@@ -3610,8 +3613,10 @@ static void arm_smmu_resume(void)
 #endif
 
 static int arm_smmu_attach_guest_config(struct domain *d, uint32_t sid,
-		const struct iommu_guest_config *cfg)
+				const struct iommu_guest_config *cfg,
+				const void *piommu)
 {
+	const struct arm_smmu_device *smmu = piommu;
 	int ret = -EINVAL;
 	unsigned long flags;
 	struct arm_smmu_master *master;
@@ -3620,7 +3625,7 @@ static int arm_smmu_attach_guest_config(struct domain *d, uint32_t sid,
 	struct iommu_domain *io_domain;
 
 	spin_lock(&xen_domain->lock);
-	io_domain = arm_smmu_get_domain_by_sid(d, sid);
+	io_domain = arm_smmu_get_domain_by_sid(d, sid, smmu);
 	if (!io_domain) {
 		ret = -ENODEV;
 		goto out;
diff --git a/xen/drivers/passthrough/arm/viommu.c b/xen/drivers/passthrough/arm/viommu.c
index 94ac4de093ec..348760bc6579 100644
--- a/xen/drivers/passthrough/arm/viommu.c
+++ b/xen/drivers/passthrough/arm/viommu.c
@@ -78,6 +78,15 @@ int viommu_relinquish_resources(struct domain *d)
     return cur_viommu->ops->relinquish_resources(d);
 }
 
+int viommu_allocate_vsid(struct domain *d, uint32_t id, uint32_t phandle,
+                         uint32_t *vsid)
+{
+    if ( !cur_viommu )
+        return -ENODEV;
+
+    return cur_viommu->ops->allocate_vsid(d, id, phandle, vsid);
+}
+
 uint8_t viommu_get_type(void)
 {
     if ( !cur_viommu || host_iommu_list_incomplete || viommu_unsupported ||
diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
index 861980b8c6c6..006f02064a69 100644
--- a/xen/drivers/passthrough/arm/vsmmu-v3.c
+++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
@@ -114,6 +114,8 @@
 #define smmu_get_ste_s1ctxptr(x)    FIELD_PREP(STRTAB_STE_0_S1CTXPTR_MASK, \
                                     FIELD_GET(STRTAB_STE_0_S1CTXPTR_MASK, x))
 
+#define MAX_VSID   (1 << SMMU_IDR1_SIDSIZE)
+
 /* event queue entry */
 struct arm_smmu_evtq_ent {
     /* Common fields */
@@ -161,6 +163,14 @@ struct arm_vsmmu_queue {
     uint8_t     max_n_shift;
 };
 
+/* vSID->pSID mapping entry */
+struct vsid_entry {
+    struct list_head entry;
+    uint32_t    vsid;
+    uint32_t    psid;
+    struct arm_smmu_device *smmu;
+};
+
 struct virt_smmu {
     struct      domain *d;
     struct      list_head viommu_list;
@@ -185,6 +195,8 @@ struct virt_smmu {
     spinlock_t  cr2_lock;
     spinlock_t  strtab_cfg_lock;
     spinlock_t  irq_cfg_lock;
+    spinlock_t vsids_lock;
+    struct list_head vsids;
 };
 
 /* Helper functions */
@@ -416,8 +428,31 @@ int arm_vsmmu_handle_evt(struct domain *d, struct device *dev, uint64_t *evt)
     }
     else
     {
+        uint32_t sid = FIELD_GET(EVTQ_0_SID, evt[0]);
+        struct vsid_entry *vsid;
+        bool found = false;
+
         smmu = list_entry(d->arch.viommu_list.next,
                           struct virt_smmu, viommu_list);
+
+        spin_lock(&smmu->vsids_lock);
+
+        /* Translate pSID->vSID */
+        list_for_each_entry(vsid, &smmu->vsids, entry)
+        {
+            if ( vsid->psid == sid && vsid->smmu->dev == dev )
+            {
+                evt[0] &= ~EVTQ_0_SID;
+                evt[0] |= FIELD_PREP(EVTQ_0_SID, vsid->vsid);
+                found = true;
+                break;
+            }
+        }
+
+        spin_unlock(&smmu->vsids_lock);
+
+        if ( !found )
+            return -ENOENT;
     }
 
     ret = arm_vsmmu_write_evtq(smmu, evt);
@@ -595,6 +630,71 @@ static int arm_vsmmu_handle_cfgi_ste(struct virt_smmu *smmu, uint64_t *cmdptr)
     struct arm_vsmmu_s1_trans_cfg s1_cfg = {0};
     uint32_t sid = smmu_cmd_get_sid(cmdptr[0]);
     struct iommu_guest_config guest_cfg = {0};
+    struct arm_smmu_device *phys_smmu = NULL;
+    struct host_iommu *host_iommu;
+    uint32_t psid;
+    struct arm_smmu_evtq_ent ent = {
+        .opcode = EVT_ID_BAD_STREAMID,
+        .sid = sid,
+        .c_bad_ste_streamid = {
+            .ssid = 0,
+            .ssv = false,
+        },
+    };
+
+    /* vIOMMU->pIOMMU identity mapped for HW domain */
+    if ( domain_use_host_layout(d) )
+    {
+        psid = sid;
+        list_for_each_entry(host_iommu, &host_iommu_list, entry)
+        {
+            if ( host_iommu->addr == smmu->addr )
+            {
+                phys_smmu = (struct arm_smmu_device *) host_iommu->iommu;
+                break;
+            }
+        }
+    }
+    else {
+        struct vsid_entry *vsid_entry;
+        bool entry_found = false;
+
+        spin_lock(&smmu->vsids_lock);
+        /* vSID out of range or no vSIDs allocated */
+        if ( sid >= MAX_VSID || list_empty(&smmu->vsids) )
+        {
+            spin_unlock(&smmu->vsids_lock);
+            arm_vsmmu_send_event(smmu, &ent);
+            return -EINVAL;
+        }
+
+        /* get vSID entry corresponding to passed vSID */
+        list_for_each_entry(vsid_entry, &smmu->vsids, entry)
+            if ( vsid_entry->vsid == sid )
+            {
+                entry_found = true;
+                break;
+            }
+
+        /* vSID not mapped */
+        if ( !entry_found )
+        {
+            spin_unlock(&smmu->vsids_lock);
+            arm_vsmmu_send_event(smmu, &ent);
+            return -EINVAL;
+        }
+
+        psid = vsid_entry->psid;
+        phys_smmu = vsid_entry->smmu;
+        spin_unlock(&smmu->vsids_lock);
+    }
+
+    /* vSID mapped to invalid physical SMMU */
+    if (!phys_smmu)
+    {
+        arm_vsmmu_send_event(smmu, &ent);
+        return -EINVAL;
+    }
 
     ret = arm_vsmmu_find_ste(smmu, sid, ste);
     if ( ret )
@@ -615,7 +715,7 @@ static int arm_vsmmu_handle_cfgi_ste(struct virt_smmu *smmu, uint64_t *cmdptr)
     else
         guest_cfg.config = ARM_SMMU_DOMAIN_S1;
 
-    ret = hd->platform_ops->attach_guest_config(d, sid, &guest_cfg);
+    ret = hd->platform_ops->attach_guest_config(d, psid, &guest_cfg, phys_smmu);
     if ( ret )
         return ret;
 
@@ -1224,6 +1324,13 @@ static int vsmmuv3_init_single(struct domain *d, paddr_t addr,
     smmu->cmdq.ent_size = CMDQ_ENT_DWORDS * DWORDS_BYTES;
     smmu->evtq.ent_size = EVTQ_ENT_DWORDS * DWORDS_BYTES;
 
+    /*
+     * vSID->pSID mapping layer is only used in the context of domains that
+     * are not direct-mapped, but the list is walked on teardown for all
+     * domains.
+     */
+    INIT_LIST_HEAD(&smmu->vsids);
+
     spin_lock_init(&smmu->cmd_queue_lock);
     spin_lock_init(&smmu->evt_queue_lock);
     spin_lock_init(&smmu->gerror_lock);
@@ -1232,6 +1339,7 @@ static int vsmmuv3_init_single(struct domain *d, paddr_t addr,
     spin_lock_init(&smmu->cr2_lock);
     spin_lock_init(&smmu->strtab_cfg_lock);
     spin_lock_init(&smmu->irq_cfg_lock);
+    spin_lock_init(&smmu->vsids_lock);
 
     ret = vgic_reserve_virq(d, virq);
     if ( !ret )
@@ -1326,8 +1434,16 @@ static int vsmmuv3_relinquish_resources(struct domain *d)
     if ( list_head_is_null(&d->arch.viommu_list) )
         return 0;
 
-    list_for_each_entry_safe(pos, temp, &d->arch.viommu_list, viommu_list )
+    list_for_each_entry_safe(pos, temp, &d->arch.viommu_list, viommu_list)
     {
+        struct vsid_entry *vsid, *vsid_temp;
+
+        list_for_each_entry_safe(vsid, vsid_temp, &pos->vsids, entry)
+        {
+            list_del(&vsid->entry);
+            xfree(vsid);
+        }
+
         list_del(&pos->viommu_list);
         xfree(pos);
     }
@@ -1335,8 +1451,82 @@ static int vsmmuv3_relinquish_resources(struct domain *d)
     return 0;
 }
 
+static int vsmmuv3_allocate_vsid(struct domain *d, uint32_t id,
+                                 uint32_t phandle, uint32_t *vsid)
+{
+    uint32_t i = 0;
+    struct virt_smmu *smmu;
+    struct host_iommu *host_iommu;
+    struct arm_smmu_device *phys_smmu = NULL;
+    struct vsid_entry *entry;
+
+    /* vSID->pSID mapping layer not used for direct-mapped domains */
+    if ( domain_use_host_layout(d) )
+        return -EOPNOTSUPP;
+
+    if ( list_head_is_null(&d->arch.viommu_list) )
+        return -ENODEV;
+
+    smmu = list_first_entry(&d->arch.viommu_list, struct virt_smmu, viommu_list);
+
+    /*
+     * Find the physical SMMU corresponding to the device-tree phandle.
+     */
+    list_for_each_entry(host_iommu, &host_iommu_list, entry)
+    {
+        if ( host_iommu->dt_node->phandle == phandle )
+        {
+            phys_smmu = (struct arm_smmu_device *) host_iommu->iommu;
+            break;
+        }
+    }
+
+    if ( !phys_smmu )
+        return -ENODEV;
+
+    spin_lock(&smmu->vsids_lock);
+    /*
+     * A stream that is already mapped keeps its vSID. Otherwise the first
+     * free vSID index is the number of entries.
+     */
+    list_for_each_entry(entry, &smmu->vsids, entry)
+    {
+        if ( entry->psid == id && entry->smmu == phys_smmu )
+        {
+            *vsid = entry->vsid;
+            spin_unlock(&smmu->vsids_lock);
+            return 0;
+        }
+        i++;
+    }
+
+    /* Max number of vSIDs already allocated? */
+    if ( i == MAX_VSID )
+    {
+        spin_unlock(&smmu->vsids_lock);
+        return -ENOMEM;
+    }
+
+    entry = xzalloc(struct vsid_entry);
+    if ( !entry )
+    {
+        spin_unlock(&smmu->vsids_lock);
+        return -ENOMEM;
+    }
+
+    /* Establish vSID->pSID mapping */
+    entry->vsid = i;
+    entry->psid = id;
+    entry->smmu = phys_smmu;
+    *vsid = entry->vsid;
+    list_add_tail(&entry->entry, &smmu->vsids);
+    spin_unlock(&smmu->vsids_lock);
+    return 0;
+}
+
 static const struct viommu_ops vsmmuv3_ops = {
     .domain_init = domain_vsmmuv3_init,
+    .allocate_vsid = vsmmuv3_allocate_vsid,
     .relinquish_resources = vsmmuv3_relinquish_resources,
 };
 
diff --git a/xen/include/xen/iommu.h b/xen/include/xen/iommu.h
index 253f8bb6cb1b..245aa19c9706 100644
--- a/xen/include/xen/iommu.h
+++ b/xen/include/xen/iommu.h
@@ -391,7 +391,8 @@ struct iommu_ops {
 
 #ifdef CONFIG_ARM
     int (*attach_guest_config)(struct domain *d, uint32_t sid,
-                               const struct iommu_guest_config *cfg);
+                               const struct iommu_guest_config *cfg,
+                               const void *piommu);
 #endif
 };
 
-- 
2.47.3


