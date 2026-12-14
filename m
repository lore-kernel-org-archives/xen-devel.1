Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC85606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxiyMTbM
Received: from list by lists.xenproject.org with outflank-mailman.1529270.1712178 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcwKZ-0005el-KQ; Mon, 14 Dec 2026 03:02:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529270.1712178; Mon, 14 Dec 2026 03:02:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcwKZ-0005ee-Hh; Mon, 14 Dec 2026 03:02:27 +0000
Received: by outflank-mailman (input) for mailman id 1529270;
 Mon, 14 Dec 2026 03:02:26 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcwKY-0005eY-A3
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 03:02:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcwKX-00AzSK-NG
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:02:25 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f5c3a-bab6-0a2a0a5309dd-0a2a450c95d0-6
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:02:25 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f5c3f-f479-0a2a450c0019-aceafc1fdd10-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:02:25 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 462CA44779;
 Mon, 14 Dec 2026 03:02:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091B81F00936;
 Mon, 14 Dec 2026 03:02:21 +0000 (UTC)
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
	s=k20260515; t=1797217343;
	bh=3oExTCMqYd+6LBtyzKYhVF7+MNDnQ5e//aLq6l8hc2s=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VxiyMTbMJkcM10nxKehJ8YeFnopqcoexXf9QNHQAhcP96UCeJszgF22GEVrcK6Np8
	 sneNCvibc57Bxx5STsQ6TJazoxtQDRNTeRHQss7+EVQXZEtF7F81qV9+lFnnnc83Ea
	 yj0Lp2GO4T6zYrXCoEJy0KgDlf0FsUL2prHUSy4A5sQwrbg4lXY26LW39IbSztihEJ
	 ih9mbAZGE12L40KDs5pKFC8bcTdwSCl8Vx0s0Z559BHI3Au3Y9qd4kGhv6Ponhc4Q0
	 7dIrVtd1+bq0qxTiOf1zScKIfaxj67+qDS4UJjI27vlfbLkf421xzbwT2ELdTfGHQK
	 /aqiv0QurHz0g==
Date: Sun, 13 Dec 2026 19:02:21 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>
Subject: Re: [PATCH v5 19/22] xen/arm: vIOMMU: Modify the partial device tree
 for dom0less
In-Reply-To: <eda58449cb79816d97f32f79323e98d1f07f923f.1793726692.git.milan_djokic@epam.com>
Message-ID: <d8afca6c-7f4d-5c24-41ab-249583689504@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <eda58449cb79816d97f32f79323e98d1f07f923f.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797217345-770D9A5B-2A21C413/0/0
X-purgate-type: clean
X-purgate-size: 6287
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
> To configure IOMMU in guest for passthrough devices, user will need to
> copy the unmodified "iommus" property from host device tree to partial
> device tree. To enable the dom0 linux kernel to configure the IOMMU

This is the dom0less domU's device tree, not dom0's.


> correctly replace the phandle in partial device tree with virtual
> IOMMU phandle when "iommus" property is set.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/common/device-tree/dom0less-build.c | 45 ++++++++++++++++++++++++-
>  1 file changed, 44 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/common/device-tree/dom0less-build.c b/xen/common/device-tree/dom0less-build.c
> index a877e695ad..970f89ef68 100644
> --- a/xen/common/device-tree/dom0less-build.c
> +++ b/xen/common/device-tree/dom0less-build.c
> @@ -332,7 +332,46 @@ static int __init handle_prop_pfdt(struct kernel_info *kinfo,
>      return ( propoff != -FDT_ERR_NOTFOUND ) ? propoff : 0;
>  }
>  
> -static int __init scan_pfdt_node(struct kernel_info *kinfo, const void *pfdt,
> +#ifdef CONFIG_ARM_VIRTUAL_IOMMU
> +static int __init modify_pfdt_node(void *pfdt, int nodeoff)
> +{
> +    int proplen, i, rc;
> +    const fdt32_t *prop;
> +    fdt32_t *prop_c;
> +
> +    prop = fdt_getprop(pfdt, nodeoff, "iommus", &proplen);
> +    if ( !prop )
> +        return -EINVAL;

scan_pfdt_node() calls this on every subnode of /passthrough and
/aliases, and fails the domain build on any error. So any node without
"iommus" breaks the domain build. A node without "iommus" isn't behind
an IOMMU and should return 0.

Also, this rewrites "iommus" to GUEST_PHANDLE_VSMMUV3 even when the
domain has no vIOMMU.


> +    prop_c = xzalloc_bytes(proplen);
> +    if ( !prop_c )
> +        return -ENOMEM;
> +
> +    for ( i = 0; i < proplen / 8; ++i )
> +    {
> +        prop_c[i * 2] = cpu_to_fdt32(GUEST_PHANDLE_VSMMUV3);
> +        prop_c[i * 2 + 1] = prop[i * 2 + 1];
> +    }
> +
> +    rc = fdt_setprop(pfdt, nodeoff, "iommus", prop_c, proplen);
> +    if ( rc )
> +    {
> +        dprintk(XENLOG_ERR, "Can't set the iommus property in partial FDT");
> +        goto out;
> +    }
> +
> + out:
> +    xfree(prop_c);
> +    return rc;
> +}
> +#else
> +static inline int __init modify_pfdt_node(void *pfdt, int nodeoff)
> +{
> +    return -EOPNOTSUPP;
> +}
> +#endif

This breaks dom0less passthrough with a partial DT for everyone without
CONFIG_ARM_VIRTUAL_IOMMU. It should return 0.

I made this changes below.

---

xen/arm: vIOMMU: Modify the partial device tree for dom0less

From: Rahul Singh <rahul.singh@arm.com>

To configure IOMMU in guest for passthrough devices, user will need to
copy the unmodified "iommus" property from host device tree to partial
device tree. To enable the dom0less domU kernel to configure the IOMMU
correctly replace the phandle in partial device tree with virtual
IOMMU phandle when "iommus" property is set and the domain has a
vIOMMU. Nodes without "iommus" are left unchanged.

Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: leave nodes without "iommus", and domains without a vIOMMU,
 unchanged; fix the commit message]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/eda58449cb79816d97f32f79323e98d1f07f923f.1793726692.git.milan_djokic@epam.com
---
 xen/common/device-tree/dom0less-build.c | 53 ++++++++++++++++++++++++-
 1 file changed, 52 insertions(+), 1 deletion(-)

diff --git a/xen/common/device-tree/dom0less-build.c b/xen/common/device-tree/dom0less-build.c
index a877e695ad11..46d730459dac 100644
--- a/xen/common/device-tree/dom0less-build.c
+++ b/xen/common/device-tree/dom0less-build.c
@@ -332,7 +332,54 @@ static int __init handle_prop_pfdt(struct kernel_info *kinfo,
     return ( propoff != -FDT_ERR_NOTFOUND ) ? propoff : 0;
 }
 
-static int __init scan_pfdt_node(struct kernel_info *kinfo, const void *pfdt,
+#ifdef CONFIG_ARM_VIRTUAL_IOMMU
+static int __init modify_pfdt_node(void *pfdt, int nodeoff,
+                                   const struct kernel_info *kinfo)
+{
+    int proplen, i, rc;
+    const fdt32_t *prop;
+    fdt32_t *prop_c;
+
+    /* Only a domain with a vIOMMU has a vIOMMU node to point at. */
+    if ( kinfo->bd.create_cfg.arch.viommu_type ==
+         XEN_DOMCTL_CONFIG_VIOMMU_NONE )
+        return 0;
+
+    /* Nodes that aren't behind an IOMMU are left as they are. */
+    prop = fdt_getprop(pfdt, nodeoff, "iommus", &proplen);
+    if ( !prop )
+        return 0;
+
+    prop_c = xzalloc_bytes(proplen);
+    if ( !prop_c )
+        return -ENOMEM;
+
+    for ( i = 0; i < proplen / 8; ++i )
+    {
+        prop_c[i * 2] = cpu_to_fdt32(GUEST_PHANDLE_VSMMUV3);
+        prop_c[i * 2 + 1] = prop[i * 2 + 1];
+    }
+
+    rc = fdt_setprop(pfdt, nodeoff, "iommus", prop_c, proplen);
+    if ( rc )
+    {
+        dprintk(XENLOG_ERR, "Can't set the iommus property in partial FDT");
+        goto out;
+    }
+
+ out:
+    xfree(prop_c);
+    return rc;
+}
+#else
+static inline int __init modify_pfdt_node(void *pfdt, int nodeoff,
+                                          const struct kernel_info *kinfo)
+{
+    return 0;
+}
+#endif
+
+static int __init scan_pfdt_node(struct kernel_info *kinfo, void *pfdt,
                                  int nodeoff,
                                  uint32_t address_cells, uint32_t size_cells,
                                  bool scan_passthrough_prop)
@@ -358,6 +405,10 @@ static int __init scan_pfdt_node(struct kernel_info *kinfo, const void *pfdt,
     node_next = fdt_first_subnode(pfdt, nodeoff);
     while ( node_next > 0 )
     {
+        rc = modify_pfdt_node(pfdt, node_next, kinfo);
+        if ( rc )
+            return rc;
+
         rc = scan_pfdt_node(kinfo, pfdt, node_next, address_cells, size_cells,
                             scan_passthrough_prop);
         if ( rc )
-- 
2.47.3


