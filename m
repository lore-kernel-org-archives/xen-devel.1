Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95E3606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 02:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJGaxC2b
Received: from list by lists.xenproject.org with outflank-mailman.1525684.1711536 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcDGr-000843-9k; Sat, 12 Dec 2026 02:55:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525684.1711536; Sat, 12 Dec 2026 02:55:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcDGr-00083w-6v; Sat, 12 Dec 2026 02:55:37 +0000
Received: by outflank-mailman (input) for mailman id 1525684;
 Sat, 12 Dec 2026 02:55:36 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcDGp-00083q-RJ
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 02:55:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcDGp-008MuW-1S
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 03:55:35 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1cb741-e002-0a2a0a5209dd-0a2a45058308-30
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 03:55:35 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1cb7a5-4cb1-0a2a45050019-aceafc1f86d4-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 03:55:34 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8F44341E7B;
 Sat, 12 Dec 2026 02:55:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10DCB1F00936;
 Sat, 12 Dec 2026 02:55:30 +0000 (UTC)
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
	s=k20260515; t=1797044132;
	bh=KyqrpuC77TeFxDrwQllHtV6WvAfgxuSseZ20XBhj1yg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AJGaxC2bT1zsD0uvJcvoMhwiml3k/cy3M/XibPTEqrXjYzz1bz3Xpu/u0H/t5hupK
	 lRgMOoqceMcTa8JLoIrEwIEpCOYAjeoIu6jI/RLO2gZx9yeulG+4gh8aDuuGbeDpK4
	 Tweb6sMftLglQFBI/wpJGiQEms1cT1ezJu8lUVeY3isog2iCTGl9ZnfZEWRadUSxam
	 48G0C2HEwtKQTJWtChrM2z6p3nTjwDzu3Id/TBtmcC2JwgzArL28/oRhHpvFZjjwJ6
	 WdlzT8TMuWhGL9oTICE/ah84bWBnJrs+z56VVYY/bVI1aN2WE/oTaXJMv9EqwP/TvB
	 MPJhefrMu+RlA==
Date: Fri, 11 Dec 2026 18:55:30 -0800 (PST)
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
Subject: Re: [PATCH v5 11/22] xen/arm: vsmmuv3: Attach Stage-1 configuration
 to SMMUv3 hardware
In-Reply-To: <60014e87e1c8e125e59a87bd89ce4ce87d4a590f.1793726692.git.milan_djokic@epam.com>
Message-ID: <951ef54f-2f61-b728-cff2-d18caad6dbf0@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <60014e87e1c8e125e59a87bd89ce4ce87d4a590f.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1797044134-722AB2A1-1EC36EAD/0/0
X-purgate-type: clean
X-purgate-size: 9932
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Rahul Singh <rahul.singh@arm.com>
> 
> Attach the Stage-1 configuration to device STE to support nested
> translation for the guests.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

The fixes should be made to arm_smmu_attach_guest_config(), both for
SMMUs without stage-2.

The BYPASS case set stage = ARM_SMMU_DOMAIN_S2 unconditionally. With no
stage-2, s2_cfg is zero, so this installed a stage-2 STE with VMID/VTTBR
0 and the device's DMA stopped. It should install a real bypass STE for
the hardware domain, and aborts for DomUs.

The stage-1-only fallback was applied to any domain, so an unprivileged
domain's device could DMA anywhere. It is now refused for non-hardware
domains and kept only for the hardware domain.


---
xen/arm: vsmmuv3: Attach Stage-1 configuration to SMMUv3 hardware

From: Rahul Singh <rahul.singh@arm.com>

Attach the Stage-1 configuration to device STE to support nested
translation for the guests.

Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: do not force stage=S2 for a BYPASS STE when the SMMU has
 no stage-2; refuse stage-1-only translation for domUs]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/60014e87e1c8e125e59a87bd89ce4ce87d4a590f.1793726692.git.milan_djokic@epam.com
---
 xen/arch/arm/include/asm/iommu.h       |   7 ++
 xen/drivers/passthrough/arm/smmu-v3.c  | 141 +++++++++++++++++++++++++
 xen/drivers/passthrough/arm/vsmmu-v3.c |  18 ++++
 xen/include/xen/iommu.h                |   6 ++
 4 files changed, 172 insertions(+)

diff --git a/xen/arch/arm/include/asm/iommu.h b/xen/arch/arm/include/asm/iommu.h
index ad15477e243d..56bc9314a7da 100644
--- a/xen/arch/arm/include/asm/iommu.h
+++ b/xen/arch/arm/include/asm/iommu.h
@@ -20,6 +20,13 @@ struct arch_iommu
     void *priv;
 };
 
+struct iommu_guest_config {
+    paddr_t     s1ctxptr;
+    uint8_t     config;
+    uint8_t     s1fmt;
+    uint8_t     s1cdmax;
+};
+
 const struct iommu_ops *iommu_get_ops(void);
 void iommu_set_ops(const struct iommu_ops *ops);
 
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index 694ef18cfa51..ffa3a4ca2646 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -3155,6 +3155,37 @@ static struct arm_smmu_device *arm_smmu_get_by_dev(const struct device *dev)
 	return NULL;
 }
 
+static struct iommu_domain *arm_smmu_get_domain_by_sid(struct domain *d,
+				u32 sid)
+{
+	int i;
+	unsigned long flags;
+	struct iommu_domain *io_domain;
+	struct arm_smmu_domain *smmu_domain;
+	struct arm_smmu_master *master;
+	struct arm_smmu_xen_domain *xen_domain = dom_iommu(d)->arch.priv;
+
+	/*
+	 * Loop through the &xen_domain->contexts to locate a context
+	 * associated with the target SMMU and device SID
+	 */
+	list_for_each_entry(io_domain, &xen_domain->contexts, list) {
+		smmu_domain = to_smmu_domain(io_domain);
+
+		spin_lock_irqsave(&smmu_domain->devices_lock, flags);
+		list_for_each_entry(master, &smmu_domain->devices, domain_head) {
+			for (i = 0; i < master->num_streams; i++) {
+				if (sid != master->streams[i].id)
+					continue;
+				spin_unlock_irqrestore(&smmu_domain->devices_lock, flags);
+				return io_domain;
+			}
+		}
+		spin_unlock_irqrestore(&smmu_domain->devices_lock, flags);
+	}
+	return NULL;
+}
+
 static struct iommu_domain *arm_smmu_get_domain(struct domain *d,
 				struct device *dev)
 {
@@ -3515,6 +3546,115 @@ static void arm_smmu_resume(void)
 }
 #endif
 
+static int arm_smmu_attach_guest_config(struct domain *d, uint32_t sid,
+		const struct iommu_guest_config *cfg)
+{
+	int ret = -EINVAL;
+	unsigned long flags;
+	struct arm_smmu_master *master;
+	struct arm_smmu_domain *smmu_domain;
+	struct arm_smmu_xen_domain *xen_domain = dom_iommu(d)->arch.priv;
+	struct iommu_domain *io_domain;
+
+	spin_lock(&xen_domain->lock);
+	io_domain = arm_smmu_get_domain_by_sid(d, sid);
+	if (!io_domain) {
+		ret = -ENODEV;
+		goto out;
+	}
+
+	smmu_domain = to_smmu_domain(io_domain);
+
+	switch (cfg->config) {
+	case ARM_SMMU_DOMAIN_ABORT:
+		smmu_domain->abort = true;
+		smmu_domain->stage = cfg->config;
+		break;
+	case ARM_SMMU_DOMAIN_BYPASS:
+		smmu_domain->abort = false;
+		if (smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_S2) {
+			/* Install stage-2-only config */
+			smmu_domain->stage = ARM_SMMU_DOMAIN_S2;
+		} else if (is_hardware_domain(d)) {
+			/*
+			 * No stage-2 to confine the device. A real bypass STE
+			 * lets it reach the (identity-mapped) hardware domain
+			 * memory, which is fine as that domain is trusted.
+			 */
+			smmu_domain->stage = ARM_SMMU_DOMAIN_BYPASS;
+		} else {
+			/*
+			 * Without stage-2 a bypass would give an unprivileged
+			 * domain's device unrestricted DMA. Abort instead.
+			 */
+			smmu_domain->abort = true;
+			smmu_domain->stage = ARM_SMMU_DOMAIN_ABORT;
+		}
+		break;
+	case ARM_SMMU_DOMAIN_S1:
+		/* Check stage-1 support */
+		if (!(smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_S1)) {
+			dev_info(smmu_domain->smmu->dev,
+					"stage-1 not implemented\n");
+			goto out;
+		}
+
+		/* If stage-2 is not supported, configure stage-1 only */
+		if (!(smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_S2)) {
+			/*
+			 * Stage-1-only leaves the output addresses under guest
+			 * control with no stage-2 to confine them, so it only
+			 * provides isolation for the (identity-mapped) hardware
+			 * domain. Refuse it for any other domain.
+			 */
+			if (!is_hardware_domain(d)) {
+				dev_warn(smmu_domain->smmu->dev,
+						"stage-1-only unsafe for %pd, refusing\n", d);
+				goto out;
+			}
+			dev_warn(smmu_domain->smmu->dev,
+					"SMMU does not implement stage-2 translation support. "
+					"Fallback to stage-1-only translation configuration\n");
+			/* Enable Stage-1 translation. */
+			smmu_domain->stage = ARM_SMMU_DOMAIN_S1;
+		}
+		else {
+			/* Check nested support */
+			if (!(smmu_domain->smmu->features & ARM_SMMU_FEAT_NESTING)) {
+					dev_info(smmu_domain->smmu->dev,
+							"Nested translation not supported\n");
+					goto out;
+			}
+			smmu_domain->stage = ARM_SMMU_DOMAIN_NESTED;
+		}
+
+		/* Enable Stage-1 translation. */
+		smmu_domain->s1_cfg.s1ctxptr = cfg->s1ctxptr;
+		smmu_domain->s1_cfg.s1fmt = cfg->s1fmt;
+		smmu_domain->s1_cfg.s1cdmax = cfg->s1cdmax;
+		smmu_domain->abort = false;
+		break;
+	default:
+		goto out;
+	}
+
+	spin_lock_irqsave(&smmu_domain->devices_lock, flags);
+	/*
+	 * TODO: The same Stage-1 configuration is applied to all SIDs
+	 * belonging to this SMMU domain. PCI devices may require different
+	 * Stage-1 configurations for different SIDs, which is not supported
+	 * by the current implementation.
+	 */
+	list_for_each_entry(master, &smmu_domain->devices, domain_head)
+		arm_smmu_install_ste_for_dev(master);
+	spin_unlock_irqrestore(&smmu_domain->devices_lock, flags);
+
+	ret = 0;
+out:
+	spin_unlock(&xen_domain->lock);
+	return ret;
+}
+
 static const struct iommu_ops arm_smmu_iommu_ops = {
 	.page_sizes		= PAGE_SIZE_4K,
 	.init			= arm_smmu_iommu_xen_domain_init,
@@ -3532,6 +3672,7 @@ static const struct iommu_ops arm_smmu_iommu_ops = {
 	.suspend		= arm_smmu_suspend,
 	.resume			= arm_smmu_resume,
 #endif
+	.attach_guest_config = arm_smmu_attach_guest_config,
 };
 
 static __init int arm_smmu_dt_init(struct dt_device_node *dev,
diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
index ac8b3395db18..a4bb9ed5aa38 100644
--- a/xen/drivers/passthrough/arm/vsmmu-v3.c
+++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
@@ -352,8 +352,11 @@ static int arm_vsmmu_handle_cfgi_ste(struct virt_smmu *smmu, uint64_t *cmdptr)
     int ret;
     /* Only the first 8 bytes of the STE are currently used. */
     uint64_t ste[1];
+    struct domain *d = smmu->d;
+    struct domain_iommu *hd = dom_iommu(d);
     struct arm_vsmmu_s1_trans_cfg s1_cfg = {0};
     uint32_t sid = smmu_cmd_get_sid(cmdptr[0]);
+    struct iommu_guest_config guest_cfg = {0};
 
     ret = arm_vsmmu_find_ste(smmu, sid, ste);
     if ( ret )
@@ -363,6 +366,21 @@ static int arm_vsmmu_handle_cfgi_ste(struct virt_smmu *smmu, uint64_t *cmdptr)
     if ( ret )
         return (ret == -EAGAIN ) ? 0 : ret;
 
+    guest_cfg.s1ctxptr = s1_cfg.s1ctxptr;
+    guest_cfg.s1fmt = s1_cfg.s1fmt;
+    guest_cfg.s1cdmax = s1_cfg.s1cdmax;
+
+    if ( s1_cfg.bypassed )
+        guest_cfg.config = ARM_SMMU_DOMAIN_BYPASS;
+    else if ( s1_cfg.aborted )
+        guest_cfg.config = ARM_SMMU_DOMAIN_ABORT;
+    else
+        guest_cfg.config = ARM_SMMU_DOMAIN_S1;
+
+    ret = hd->platform_ops->attach_guest_config(d, sid, &guest_cfg);
+    if ( ret )
+        return ret;
+
     return 0;
 }
 
diff --git a/xen/include/xen/iommu.h b/xen/include/xen/iommu.h
index 37c4a1dc82ae..253f8bb6cb1b 100644
--- a/xen/include/xen/iommu.h
+++ b/xen/include/xen/iommu.h
@@ -312,6 +312,7 @@ static inline int iommu_add_dt_pci_sideband_ids(struct pci_dev *pdev)
 #endif /* HAS_DEVICE_TREE_DISCOVERY */
 
 struct page_info;
+struct iommu_guest_config;
 
 /*
  * Any non-zero value returned from callbacks of this type will cause the
@@ -387,6 +388,11 @@ struct iommu_ops {
 #endif
     /* Inhibit all interrupt generation, to be used at shutdown. */
     void (*quiesce)(void);
+
+#ifdef CONFIG_ARM
+    int (*attach_guest_config)(struct domain *d, uint32_t sid,
+                               const struct iommu_guest_config *cfg);
+#endif
 };
 
 /*
-- 
2.47.3


