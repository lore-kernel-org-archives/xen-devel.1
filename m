Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261C1606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7zBQ9VY
Received: from list by lists.xenproject.org with outflank-mailman.1529161.1712151 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcvMX-00041K-Ua; Mon, 14 Dec 2026 02:00:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529161.1712151; Mon, 14 Dec 2026 02:00:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcvMX-00041D-QS; Mon, 14 Dec 2026 02:00:25 +0000
Received: by outflank-mailman (input) for mailman id 1529161;
 Mon, 14 Dec 2026 02:00:24 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcvMW-000417-6V
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 02:00:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcvMV-000kqN-96
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 03:00:23 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f4da2-e002-0a2a0a5209dd-0a2a450caf2e-26
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:00:23 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f4db5-f479-0a2a450c0019-ac6904feba8a-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:00:22 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3847E60CEB;
 Mon, 14 Dec 2026 02:00:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EEC1F00936;
 Mon, 14 Dec 2026 02:00:18 +0000 (UTC)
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
	s=k20260515; t=1797213620;
	bh=SEQ7i3xdKjeSW7TKTyf5EOj2FR2E2gbp30J1WZ5jg5M=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=D7zBQ9VYAXfV7E3zQKTGKvm+Ch4LK+obuQyYv3XxvJNv5llBt8FntH1ljSeOcNiSe
	 5nuwvRgfojCTtRjwkDhWuHCMWvXlMfNMSon+bNKWpcsgmSZRFz56Rb1XVtL/ZqZdfi
	 X5sk/qJ+pdhYPmAorra/bYxQtIAFPp9mh0Ys7Ih5rUNsZvpaT1vJ2W9qxQxuIkomJ3
	 xHgyTC+bRwmNJiPJpXoesk4TsHhNrHn0kf2XXumuBwYKZYIVWDmWVesqaGBmpYWKJP
	 ShQg97oSYH/wox6di3LD+AVJYj1l9Fx+FYbG0UWYPM6OGszYhpmvDi+1TDfViUCWiM
	 FOVlsxVvTf39w==
Date: Sun, 13 Dec 2026 18:00:17 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jbeulich@suse.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Luca Fancellu <luca.fancellu@arm.com>
Subject: Re: [PATCH v5 14/22] xen/arm: vsmmuv3: Emulated SMMUv3 device tree
 node for dom0less
In-Reply-To: <d9ebebace7bce6e058f0dc9534dabfff7993e6eb.1793726692.git.milan_djokic@epam.com>
Message-ID: <f7a05ea3-f9a6-585e-b16a-41a846236508@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <d9ebebace7bce6e058f0dc9534dabfff7993e6eb.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797213623-50321A5B-A45B5EC9/0/0
X-purgate-type: clean
X-purgate-size: 6513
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
> XEN will create an Emulated SMMUv3 device tree node in the device tree
> to enable the dom0less domains to discover the virtual SMMUv3 during
> boot. Emulated SMMUv3 device tree node will only be created when cmdline
> option vsmmuv3 is enabled.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> Reviewed-by: Luca Fancellu <luca.fancellu@arm.com>
> ---
>  xen/arch/arm/dom0less-build.c         | 53 +++++++++++++++++++++++++++
>  xen/include/public/device_tree_defs.h |  1 +
>  2 files changed, 54 insertions(+)
> 
> diff --git a/xen/arch/arm/dom0less-build.c b/xen/arch/arm/dom0less-build.c
> index 6ad2a1b745..6bd705102f 100644
> --- a/xen/arch/arm/dom0less-build.c
> +++ b/xen/arch/arm/dom0less-build.c
> @@ -219,10 +219,63 @@ static int __init make_vpl011_uart_node(struct kernel_info *kinfo)
>  }
>  #endif
>  
> +#ifdef CONFIG_VIRTUAL_ARM_SMMU_V3
> +static int __init make_vsmmuv3_node(const struct kernel_info *kinfo)
> +{
> +    int res;
> +    char buf[24];
> +    __be32 reg[GUEST_ROOT_ADDRESS_CELLS + GUEST_ROOT_SIZE_CELLS];
> +    __be32 *cells;
> +    void *fdt = kinfo->fdt;
> +
> +    snprintf(buf, sizeof(buf), "iommu@%llx", GUEST_VSMMUV3_BASE);
> +
> +    res = fdt_begin_node(fdt, buf);
> +    if ( res )
> +        return res;
> +
> +    res = fdt_property_string(fdt, "compatible", "arm,smmu-v3");
> +    if ( res )
> +        return res;
> +
> +    /* Create reg property */
> +    cells = &reg[0];
> +    dt_child_set_range(&cells, GUEST_ROOT_ADDRESS_CELLS, GUEST_ROOT_SIZE_CELLS,
> +                       GUEST_VSMMUV3_BASE, GUEST_VSMMUV3_SIZE);
> +    res = fdt_property(fdt, "reg", reg,
> +                       (GUEST_ROOT_ADDRESS_CELLS +
> +                       GUEST_ROOT_SIZE_CELLS) * sizeof(*reg));
> +    if ( res )
> +        return res;
> +
> +    res = fdt_property_cell(fdt, "phandle", GUEST_PHANDLE_VSMMUV3);
> +    if ( res )
> +        return res;
> +
> +    res = fdt_property_cell(fdt, "#iommu-cells", 1);
> +    if ( res )
> +        return res;
> +
> +    res = fdt_end_node(fdt);
> +
> +    return res;
> +}
> +#endif
> +
>  int __init make_arch_nodes(struct kernel_info *kinfo)
>  {
>      int ret;
>  
> +
> +#ifdef CONFIG_VIRTUAL_ARM_SMMU_V3
> +    if ( viommu_get_type() == XEN_DOMCTL_CONFIG_VIOMMU_SMMUV3 )
> +    {
> +        ret = make_vsmmuv3_node(kinfo);
> +        if ( ret )
> +            return -EINVAL;
> +    }
> +#endif

The check should be changed so that only when the domain itself has a
vSMMUv3 (kinfo->bd.create_cfg.arch.viommu_type) then it gets a vSMMUv3
device tree node, not whenever the host has an SMMUv3.

Also, patch 4 should be modified so that direct mapped domUs do not get
the vSMMUv3 feature, something like:

+        if ( flags & CDF_directmap )
+            printk(XENLOG_WARNING
+                   "%s: vIOMMU not supported with direct-map, disabled\n",
+                   dt_node_name(node));

Other than that this patch is fine.

---

xen/arm: vsmmuv3: Emulated SMMUv3 device tree node for dom0less

From: Rahul Singh <rahul.singh@arm.com>

XEN will create an Emulated SMMUv3 device tree node in the device tree
to enable the dom0less domains to discover the virtual SMMUv3 during
boot. The node is only created for domains that have a vSMMUv3.

Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
Reviewed-by: Luca Fancellu <luca.fancellu@arm.com>
[stefano: create the node only for domains that have a vSMMUv3]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/d9ebebace7bce6e058f0dc9534dabfff7993e6eb.1793726692.git.milan_djokic@epam.com
---
 xen/arch/arm/dom0less-build.c         | 54 +++++++++++++++++++++++++++
 xen/include/public/device_tree_defs.h |  1 +
 2 files changed, 55 insertions(+)

diff --git a/xen/arch/arm/dom0less-build.c b/xen/arch/arm/dom0less-build.c
index b588866d1994..85094831ffba 100644
--- a/xen/arch/arm/dom0less-build.c
+++ b/xen/arch/arm/dom0less-build.c
@@ -219,10 +219,64 @@ static int __init make_vpl011_uart_node(struct kernel_info *kinfo)
 }
 #endif
 
+#ifdef CONFIG_VIRTUAL_ARM_SMMU_V3
+static int __init make_vsmmuv3_node(const struct kernel_info *kinfo)
+{
+    int res;
+    char buf[24];
+    __be32 reg[GUEST_ROOT_ADDRESS_CELLS + GUEST_ROOT_SIZE_CELLS];
+    __be32 *cells;
+    void *fdt = kinfo->fdt;
+
+    snprintf(buf, sizeof(buf), "iommu@%llx", GUEST_VSMMUV3_BASE);
+
+    res = fdt_begin_node(fdt, buf);
+    if ( res )
+        return res;
+
+    res = fdt_property_string(fdt, "compatible", "arm,smmu-v3");
+    if ( res )
+        return res;
+
+    /* Create reg property */
+    cells = &reg[0];
+    dt_child_set_range(&cells, GUEST_ROOT_ADDRESS_CELLS, GUEST_ROOT_SIZE_CELLS,
+                       GUEST_VSMMUV3_BASE, GUEST_VSMMUV3_SIZE);
+    res = fdt_property(fdt, "reg", reg,
+                       (GUEST_ROOT_ADDRESS_CELLS +
+                       GUEST_ROOT_SIZE_CELLS) * sizeof(*reg));
+    if ( res )
+        return res;
+
+    res = fdt_property_cell(fdt, "phandle", GUEST_PHANDLE_VSMMUV3);
+    if ( res )
+        return res;
+
+    res = fdt_property_cell(fdt, "#iommu-cells", 1);
+    if ( res )
+        return res;
+
+    res = fdt_end_node(fdt);
+
+    return res;
+}
+#endif
+
 int __init make_arch_nodes(struct kernel_info *kinfo)
 {
     int ret;
 
+
+#ifdef CONFIG_VIRTUAL_ARM_SMMU_V3
+    if ( kinfo->bd.create_cfg.arch.viommu_type ==
+         XEN_DOMCTL_CONFIG_VIOMMU_SMMUV3 )
+    {
+        ret = make_vsmmuv3_node(kinfo);
+        if ( ret )
+            return -EINVAL;
+    }
+#endif
+
     ret = make_psci_node(kinfo->fdt);
     if ( ret )
         return -EINVAL;
diff --git a/xen/include/public/device_tree_defs.h b/xen/include/public/device_tree_defs.h
index 9e80d0499dc3..7846a0425c6e 100644
--- a/xen/include/public/device_tree_defs.h
+++ b/xen/include/public/device_tree_defs.h
@@ -14,6 +14,7 @@
  */
 #define GUEST_PHANDLE_GIC (65000)
 #define GUEST_PHANDLE_IOMMU (GUEST_PHANDLE_GIC + 1)
+#define GUEST_PHANDLE_VSMMUV3 (GUEST_PHANDLE_IOMMU + 1)
 
 #define GUEST_ROOT_ADDRESS_CELLS 2
 #define GUEST_ROOT_SIZE_CELLS 2
-- 
2.47.3


