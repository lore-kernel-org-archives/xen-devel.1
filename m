Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8512C606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObkEaT6T
Received: from list by lists.xenproject.org with outflank-mailman.1529133.1712134 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcuXh-0003j5-UI; Mon, 14 Dec 2026 01:07:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529133.1712134; Mon, 14 Dec 2026 01:07:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcuXh-0003iy-QH; Mon, 14 Dec 2026 01:07:53 +0000
Received: by outflank-mailman (input) for mailman id 1529133;
 Mon, 14 Dec 2026 01:07:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcuXg-0003im-JT
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 01:07:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcuXg-00CWsc-0V
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 02:07:52 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f4143-bab6-0a2a0a5309dd-0a2a4506886a-20
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:07:51 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f4166-195a-0a2a45060019-ac6904fe80c0-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:07:51 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4D1126014A;
 Mon, 14 Dec 2026 01:07:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABEA1F01563;
 Mon, 14 Dec 2026 01:07:48 +0000 (UTC)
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
	s=k20260515; t=1797210470;
	bh=jTGrprdJsLCT0wNaVOnVP/ShR0Rpc3yI5+8iCKGHtuE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ObkEaT6TkhqR1gI3xrLarBcbSUd+u8skmFLjN3fGp7gWwtyHmtBIbOu3rFNuXApY4
	 Taio5Qz9DqnD37FW4gfBaRRo9VjrmTgbWcOqgj39i6KTKVnw/2rAwcV8h/c+BXaG0j
	 u2tiHBGr+LWRIa15UpncPFEN8TmhKzHLrpFlYBOgAfB8U8BEyheOHOCr7EYm8USG6F
	 /wHmqkcZ9awF73RDTwHE9UDtQod5K1CCWjWhjc5hdIZ+L2hZitMYGCJAlwp5R577uc
	 NDo1nLEONEpb0dWwdJnvc+HB1BEztFgDWIh2yWTOtGiCLXYJbnKw2QOrCR3YMVgplX
	 zYghyQm1HTiJw==
Date: Sun, 13 Dec 2026 17:07:47 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v5 13/22] xen/arm: vsmmuv3: IOMMU device tree node for
 dom0
In-Reply-To: <4f88272d7a7d8c46dffffc688cb92ba2ac47d5ce.1793726692.git.milan_djokic@epam.com>
Message-ID: <0878fb4c-861a-e32f-5573-296c81d81c80@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <4f88272d7a7d8c46dffffc688cb92ba2ac47d5ce.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797210471-1F4C977B-74B07D21/0/0
X-purgate-type: clean
X-purgate-size: 10122
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> XEN will create an IOMMU device tree node in the device tree
> to enable the dom0 to discover the virtual SMMUv3 during dom0 boot.
> IOMMU device tree node will only be created when viommu is enabled
> via Kconfig build options.
> 
> "iommus" property will be added for dom0 devices to virtual
> IOMMU node to enable the dom0 linux kernel to configure the IOMMU.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/arch/arm/domain_build.c       | 104 +++++++++++++++++++++++++++++-
>  xen/arch/arm/include/asm/viommu.h |   1 +
>  2 files changed, 103 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index f749f9ae10..79727ce206 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -558,9 +558,12 @@ static int __init write_properties(struct domain *d, struct kernel_info *kinfo,
>              continue;
>          }
>  
> -        if ( iommu_node )
> +        /*
> +         * Expose IOMMU specific properties to hwdom when vIOMMU is
> +         * enabled.
> +         */
> +        if ( iommu_node && viommu_get_type() == XEN_DOMCTL_CONFIG_VIOMMU_NONE )
>          {
> -            /* Don't expose IOMMU specific properties to hwdom */
>              if ( dt_property_name_is_equal(prop, "iommus") )
>                  continue;
>  
> @@ -1468,6 +1471,97 @@ int __init make_timer_node(const struct kernel_info *kinfo)
>      return res;
>  }
>  
> +#ifdef CONFIG_ARM_VIRTUAL_IOMMU
> +static int __init make_hwdom_viommu_node(const struct kernel_info *kinfo,
> +                                         struct dt_device_node *node)
> +{
> +    uint32_t len;
> +    int res;
> +    char buf[24];
> +    void *fdt = kinfo->fdt;
> +    const void *prop = NULL;
> +    const struct dt_device_node *iommu = NULL;
> +    struct host_iommu *iommu_data;
> +    gic_interrupt_t intr;
> +
> +    if ( list_empty(&host_iommu_list) )
> +        return 0;
> +
> +    list_for_each_entry( iommu_data, &host_iommu_list, entry )
> +    {
> +        if ( iommu_data->hwdom_node_created ||
> +             iommu_data->dt_node->parent != node->parent )
> +            continue;
> +
> +        iommu = iommu_data->dt_node;
> +
> +        snprintf(buf, sizeof(buf), "iommu@%"PRIx64, iommu_data->addr);
> +
> +        res = fdt_begin_node(fdt, buf);
> +        if ( res )
> +            return res;
> +
> +        prop = dt_get_property(iommu, "compatible", &len);
> +        if ( !prop )
> +        {
> +            res = -FDT_ERR_XEN(ENOENT);
> +            return res;
> +        }
> +
> +        res = fdt_property(fdt, "compatible", prop, len);
> +        if ( res )
> +            return res;
> +
> +        if ( iommu->phandle )
> +        {
> +            res = fdt_property_cell(fdt, "phandle", iommu->phandle);
> +            if ( res )
> +                return res;
> +        }
> +
> +        /* Use the same reg regions as the IOMMU node in host DTB. */
> +        prop = dt_get_property(iommu, "reg", &len);
> +        if ( !prop )
> +        {
> +            printk(XENLOG_ERR "vIOMMU: Can't find IOMMU reg property.\n");
> +            res = -FDT_ERR_XEN(ENOENT);
> +            return res;
> +        }
> +
> +        res = fdt_property(fdt, "reg", prop, len);
> +        if ( res )
> +            return res;
> +
> +        prop = dt_get_property(iommu, "#iommu-cells", &len);
> +        if ( !prop )
> +        {
> +            res = -FDT_ERR_XEN(ENOENT);
> +            return res;
> +        }
> +
> +        res = fdt_property(fdt, "#iommu-cells", prop, len);
> +        if ( res )
> +            return res;
> +
> +        res = fdt_property_string(fdt, "interrupt-names", "combined");
> +        if ( res )
> +            return res;
> +
> +        set_interrupt(intr, iommu_data->irq, 0xf, DT_IRQ_TYPE_LEVEL_HIGH);
> +
> +        res = fdt_property_interrupts(kinfo, &intr, 1);
> +        if ( res )
> +            return res;
> +
> +        iommu_data->hwdom_node_created = true;
> +
> +        fdt_end_node(fdt);

we should check for the return value here as well

> +    }
> +
> +    return res;

res should be initialized

> +}

with those:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

---

xen/arm: vsmmuv3: IOMMU device tree node for dom0

From: Rahul Singh <rahul.singh@arm.com>

XEN will create an IOMMU device tree node in the device tree
to enable the dom0 to discover the virtual SMMUv3 during dom0 boot.
IOMMU device tree node will only be created when viommu is enabled
via Kconfig build options.

"iommus" property will be added for dom0 devices to virtual
IOMMU node to enable the dom0 linux kernel to configure the IOMMU.

Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: initialise res in make_hwdom_viommu_node(),
 and check the return value of fdt_end_node()]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/4f88272d7a7d8c46dffffc688cb92ba2ac47d5ce.1793726692.git.milan_djokic@epam.com
---
 xen/arch/arm/domain_build.c       | 106 +++++++++++++++++++++++++++++-
 xen/arch/arm/include/asm/viommu.h |   1 +
 2 files changed, 105 insertions(+), 2 deletions(-)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index ea9447afc3e6..b4215a9dc952 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -558,9 +558,12 @@ static int __init write_properties(struct domain *d, struct kernel_info *kinfo,
             continue;
         }
 
-        if ( iommu_node )
+        /*
+         * Expose IOMMU specific properties to hwdom when vIOMMU is
+         * enabled.
+         */
+        if ( iommu_node && viommu_get_type() == XEN_DOMCTL_CONFIG_VIOMMU_NONE )
         {
-            /* Don't expose IOMMU specific properties to hwdom */
             if ( dt_property_name_is_equal(prop, "iommus") )
                 continue;
 
@@ -1502,6 +1505,99 @@ int __init make_timer_node(const struct kernel_info *kinfo)
     return res;
 }
 
+#ifdef CONFIG_ARM_VIRTUAL_IOMMU
+static int __init make_hwdom_viommu_node(const struct kernel_info *kinfo,
+                                         struct dt_device_node *node)
+{
+    uint32_t len;
+    int res = 0;
+    char buf[24];
+    void *fdt = kinfo->fdt;
+    const void *prop = NULL;
+    const struct dt_device_node *iommu = NULL;
+    struct host_iommu *iommu_data;
+    gic_interrupt_t intr;
+
+    if ( list_empty(&host_iommu_list) )
+        return 0;
+
+    list_for_each_entry( iommu_data, &host_iommu_list, entry )
+    {
+        if ( iommu_data->hwdom_node_created ||
+             iommu_data->dt_node->parent != node->parent )
+            continue;
+
+        iommu = iommu_data->dt_node;
+
+        snprintf(buf, sizeof(buf), "iommu@%"PRIx64, iommu_data->addr);
+
+        res = fdt_begin_node(fdt, buf);
+        if ( res )
+            return res;
+
+        prop = dt_get_property(iommu, "compatible", &len);
+        if ( !prop )
+        {
+            res = -FDT_ERR_XEN(ENOENT);
+            return res;
+        }
+
+        res = fdt_property(fdt, "compatible", prop, len);
+        if ( res )
+            return res;
+
+        if ( iommu->phandle )
+        {
+            res = fdt_property_cell(fdt, "phandle", iommu->phandle);
+            if ( res )
+                return res;
+        }
+
+        /* Use the same reg regions as the IOMMU node in host DTB. */
+        prop = dt_get_property(iommu, "reg", &len);
+        if ( !prop )
+        {
+            printk(XENLOG_ERR "vIOMMU: Can't find IOMMU reg property.\n");
+            res = -FDT_ERR_XEN(ENOENT);
+            return res;
+        }
+
+        res = fdt_property(fdt, "reg", prop, len);
+        if ( res )
+            return res;
+
+        prop = dt_get_property(iommu, "#iommu-cells", &len);
+        if ( !prop )
+        {
+            res = -FDT_ERR_XEN(ENOENT);
+            return res;
+        }
+
+        res = fdt_property(fdt, "#iommu-cells", prop, len);
+        if ( res )
+            return res;
+
+        res = fdt_property_string(fdt, "interrupt-names", "combined");
+        if ( res )
+            return res;
+
+        set_interrupt(intr, iommu_data->irq, 0xf, DT_IRQ_TYPE_LEVEL_HIGH);
+
+        res = fdt_property_interrupts(kinfo, &intr, 1);
+        if ( res )
+            return res;
+
+        iommu_data->hwdom_node_created = true;
+
+        res = fdt_end_node(fdt);
+        if ( res )
+            return res;
+    }
+
+    return res;
+}
+#endif
+
 static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
                               struct dt_device_node *node,
                               p2m_type_t p2mt)
@@ -1570,6 +1666,12 @@ static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
     if ( dt_match_node(timer_matches, node) )
         return make_timer_node(kinfo);
 
+#ifdef CONFIG_ARM_VIRTUAL_IOMMU
+    if ( device_get_class(node) == DEVICE_IOMMU &&
+         viommu_get_type() != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
+        return make_hwdom_viommu_node(kinfo, node);
+#endif
+
     /* Skip nodes used by Xen */
     if ( dt_device_used_by(node) == DOMID_XEN )
     {
diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm/viommu.h
index 7690a0191cc2..2cb28cad4811 100644
--- a/xen/arch/arm/include/asm/viommu.h
+++ b/xen/arch/arm/include/asm/viommu.h
@@ -20,6 +20,7 @@ struct host_iommu {
     paddr_t size;
     /* Used for dom0 EVTQ and GERROR interrupts (1-1 IRQ mapping) */
     uint32_t irq;
+    bool hwdom_node_created;
 };
 
 struct viommu_ops {
-- 
2.47.3


