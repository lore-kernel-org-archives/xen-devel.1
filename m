Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A34606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 01:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1GA/Xhz
Received: from list by lists.xenproject.org with outflank-mailman.1525528.1711501 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcCNY-0002av-Hh; Sat, 12 Dec 2026 01:58:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525528.1711501; Sat, 12 Dec 2026 01:58:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcCNY-0002am-EJ; Sat, 12 Dec 2026 01:58:28 +0000
Received: by outflank-mailman (input) for mailman id 1525528;
 Sat, 12 Dec 2026 01:58:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcCNW-0002aT-RH
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:58:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcCNV-004xmp-Pj
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 02:58:25 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1ca9e1-2eae-0a2a0a5409dd-0a2a4501d920-16
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:58:25 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1caa40-5bcc-0a2a45010019-ac6904fea6ba-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:58:25 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D729B601C8;
 Sat, 12 Dec 2026 01:58:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AFE11F00936;
 Sat, 12 Dec 2026 01:58:21 +0000 (UTC)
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
	s=k20260515; t=1797040703;
	bh=lSPfC6QUZXu4RHrRzmgrWUyiN3cqKjKWchimtjwLm7c=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=T1GA/XhzlO4FIn7wROv6B/B0oj6CXSAHV89qvAu0bhUfjlldXZXPA8Gg3JJF2+lhj
	 fZnlNVP6Npa7th9OEIM65hvEPHy1kHtOUtafpiGB83Anf3uTpkMS4vYmeEgyNbHaAe
	 U4Na1YCkg10QLeNpRGr1hPniIfvFt7a3YXt1UPSAfalFS2OTXCt2kuXmUWNIYFlQlO
	 x45Wy15Az2bAliGEY/YiNG+qSiAFsmN33NRBXfvCZpPIesNFlHiRoE6ve2WvTlJVgk
	 I5z7+e8STe2vNCciM7mr/GxBQPFlQ4QInb4Gn0Vt3x299tcM2ReZEfA2SQFMFBDja/
	 7vQzcJRh6WaDA==
Date: Fri, 11 Dec 2026 17:58:20 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Rahul Singh <rahul.singh@arm.com>, Robin Murphy <robin.murphy@arm.com>, 
    Will Deacon <will@kernel.org>
Subject: Re: [PATCH v5 07/22] xen/arm: smmuv3: Extend HW features detection
 and apply errata
In-Reply-To: <6a25a02d52ad58d406200ebbe9aa17ca0e997104.1793726692.git.milan_djokic@epam.com>
Message-ID: <dea56840-a72b-5fca-faa6-5a8e4890f4b8@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <6a25a02d52ad58d406200ebbe9aa17ca0e997104.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797040705-4CB565FD-818ED6EC/0/0
X-purgate-type: clean
X-purgate-size: 21063
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> Backport Linux commits 4bbd63eb685b and fd86b5944215, adapted to the
> Xen SMMUv3 implementation, applying errata workarounds to prevent
> nesting on MMU-600 and MMU-700 products.
> 
> Detect IOMMU hardware features and store them in the IOMMU host list
> for each probed SMMUv3 device, allowing the emulated IOMMU to advertise
> features supported by the physical IOMMU.
> 
> Linux commits:
> 
>   4bbd63eb685b ("iommu/arm-smmu-v3: Work around MMU-600 erratum 1076982")
>   fd86b5944215 ("iommu/arm-smmu-v3: Add explicit feature for nesting")
> 
> Link: https://lore.kernel.org/all/08adbe3d01024d8382a478325f73b56851f76e49.1683731256.git.robin.murphy@arm.com/
> Link: https://lore.kernel.org/all/136c3f4a3a84cc14a5a1978ace57dfd3ed67b688.1683731256.git.robin.murphy@arm.com/
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 4bbd63eb685b
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git fd86b5944215
> 
> Signed-off-by: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Will Deacon <will@kernel.org>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

The stage-1 and nesting checks should run once at SMMU probe time. If
any SMMU lacks stage 1, or has stage 2 without nesting, the vIOMMU type
should stay NONE and domains should simply get no vIOMMU.

When checking that all SMMUs match, only the feature bits the vSMMU
exposes should be compared.

With this:

Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>

---
xen/arm: smmuv3: Extend HW features detection and apply errata

From: Milan Djokic <milan_djokic@epam.com>

Backport Linux commits 4bbd63eb685b and fd86b5944215, adapted to the
Xen SMMUv3 implementation, applying errata workarounds to prevent
nesting on MMU-600 and MMU-700 products.

Detect IOMMU hardware features and store them in the IOMMU host list
for each probed SMMUv3 device, allowing the emulated IOMMU to advertise
features supported by the physical IOMMU.

Linux commits:

  4bbd63eb685b ("iommu/arm-smmu-v3: Work around MMU-600 erratum 1076982")
  fd86b5944215 ("iommu/arm-smmu-v3: Add explicit feature for nesting")

Link: https://lore.kernel.org/all/08adbe3d01024d8382a478325f73b56851f76e49.1683731256.git.robin.murphy@arm.com/
Link: https://lore.kernel.org/all/136c3f4a3a84cc14a5a1978ace57dfd3ed67b688.1683731256.git.robin.murphy@arm.com/
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 4bbd63eb685b
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git fd86b5944215

Signed-off-by: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Will Deacon <will@kernel.org>
Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: check stage-1/nesting support once at probe time and leave the
vIOMMU type NONE when an SMMU lacks it; compare only the features the
vSMMU exposes across SMMUs]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/6a25a02d52ad58d406200ebbe9aa17ca0e997104.1793726692.git.milan_djokic@epam.com
---
 xen/arch/arm/include/asm/viommu.h      |  14 +++-
 xen/drivers/passthrough/arm/smmu-v3.c  |  83 +++++++++++++++++--
 xen/drivers/passthrough/arm/smmu-v3.h  |  32 +++++++-
 xen/drivers/passthrough/arm/viommu.c   |  13 ++-
 xen/drivers/passthrough/arm/vsmmu-v3.c | 106 +++++++++++++++++++++++--
 xen/drivers/passthrough/arm/vsmmu-v3.h |   6 +-
 6 files changed, 232 insertions(+), 22 deletions(-)

diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm/viommu.h
index 287595068bec..7690a0191cc2 100644
--- a/xen/arch/arm/include/asm/viommu.h
+++ b/xen/arch/arm/include/asm/viommu.h
@@ -12,6 +12,8 @@ struct host_iommu {
     struct list_head entry;
     /* IOMMU DT node used to establish virtual to physical IOMMU/SID mapping */
     const struct dt_device_node *dt_node;
+    /* Physical IOMMU device structure used to detect supported features */
+    const void *iommu;
     /* Used for dom0 vIOMMU instantiation (1-1 MMIO regions mappings) */
     paddr_t addr;
     /* Used for dom0 vIOMMU instantiation (1-1 MMIO regions mappings) */
@@ -52,8 +54,10 @@ int domain_viommu_init(struct domain *d, uint8_t viommu_type);
 int viommu_relinquish_resources(struct domain *d);
 uint8_t viommu_get_type(void);
 void add_to_host_iommu_list(paddr_t addr, paddr_t size,
-                            const struct dt_device_node *node);
+                            const struct dt_device_node *node,
+                            const void *iommu);
 void set_cur_viommu(const struct viommu_desc *desc);
+void viommu_set_unsupported(void);
 unsigned int domain_viommu_get_num_mmio_handlers(struct domain *d);
 
 #else
@@ -77,7 +81,8 @@ static inline int viommu_relinquish_resources(struct domain *d)
 }
 
 static inline void __init add_to_host_iommu_list(paddr_t addr, paddr_t size,
-                                          const struct dt_device_node *node)
+                                          const struct dt_device_node *node,
+                                          const void *iommu)
 {
     return;
 }
@@ -92,6 +97,11 @@ static inline void __init set_cur_viommu(const struct viommu_desc *desc)
     return;
 }
 
+static inline void __init viommu_set_unsupported(void)
+{
+    return;
+}
+
 #endif /* CONFIG_ARM_VIRTUAL_IOMMU */
 
 #endif /* __ARCH_ARM_VIOMMU_H__ */
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index 4191b88c046a..694ef18cfa51 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -2593,6 +2593,37 @@ err_free_irqs:
 	return ret;
 }
 
+static void arm_smmu_device_iidr_probe(struct arm_smmu_device *smmu)
+{
+	u32 reg;
+	unsigned int implementer, productid, variant, revision;
+
+	reg = readl_relaxed(smmu->base + ARM_SMMU_IIDR);
+	implementer = FIELD_GET(IIDR_IMPLEMENTER, reg);
+	productid = FIELD_GET(IIDR_PRODUCTID, reg);
+	variant = FIELD_GET(IIDR_VARIANT, reg);
+	revision = FIELD_GET(IIDR_REVISION, reg);
+
+	switch (implementer) {
+	case IIDR_IMPLEMENTER_ARM:
+		switch (productid) {
+		case IIDR_PRODUCTID_ARM_MMU_600:
+			/* Arm erratum 1076982 */
+			if (variant == 0 && revision <= 2)
+				smmu->features &= ~ARM_SMMU_FEAT_SEV;
+			/* Arm erratum 1209401 */
+			if (variant < 2)
+				smmu->features &= ~ARM_SMMU_FEAT_NESTING;
+			break;
+		case IIDR_PRODUCTID_ARM_MMU_700:
+			/* Arm errata 2268618, 2812531 */
+			smmu->features &= ~ARM_SMMU_FEAT_NESTING;
+			break;
+		}
+		break;
+	}
+}
+
 static int arm_smmu_device_hw_probe(struct arm_smmu_device *smmu)
 {
 	u32 reg;
@@ -2681,8 +2712,10 @@ static int arm_smmu_device_hw_probe(struct arm_smmu_device *smmu)
 	switch (FIELD_GET(IDR0_TTF, reg)) {
 	case IDR0_TTF_AARCH32_64:
 		smmu->ias = 40;
+		smmu->features |= ARM_SMMU_FEAT_TTF_AARCH32_64;
 		fallthrough;
 	case IDR0_TTF_AARCH64:
+		smmu->features |= ARM_SMMU_FEAT_TTF_AARCH64;
 		break;
 	default:
 		dev_err(smmu->dev, "AArch64 table format not supported!\n");
@@ -2691,6 +2724,8 @@ static int arm_smmu_device_hw_probe(struct arm_smmu_device *smmu)
 
 	/* ASID/VMID sizes */
 	smmu->vmid_bits = reg & IDR0_VMID16 ? 16 : 8;
+	if (reg & IDR0_ASID16)
+		smmu->features |= ARM_SMMU_FEAT_ASID_16;
 
 	/* IDR1 */
 	reg = readl_relaxed(smmu->base + ARM_SMMU_IDR1);
@@ -2730,12 +2765,18 @@ static int arm_smmu_device_hw_probe(struct arm_smmu_device *smmu)
 	smmu->evtq.max_stalls = FIELD_GET(IDR5_STALL_MAX, reg);
 
 	/* Page sizes */
-	if (reg & IDR5_GRAN64K)
+	if (reg & IDR5_GRAN64K) {
 		smmu->pgsize_bitmap |= SZ_64K | SZ_512M;
-	if (reg & IDR5_GRAN16K)
+		smmu->features |= ARM_SMMU_FEAT_GRAN64K;
+	}
+	if (reg & IDR5_GRAN16K) {
 		smmu->pgsize_bitmap |= SZ_16K | SZ_32M;
-	if (reg & IDR5_GRAN4K)
+		smmu->features |= ARM_SMMU_FEAT_GRAN16K;
+	}
+	if (reg & IDR5_GRAN4K) {
 		smmu->pgsize_bitmap |= SZ_4K | SZ_2M | SZ_1G;
+		smmu->features |= ARM_SMMU_FEAT_GRAN4K;
+	}
 
 	/* Input address size */
 	if (FIELD_GET(IDR5_VAX, reg) == IDR5_VAX_52_BIT)
@@ -2768,15 +2809,46 @@ static int arm_smmu_device_hw_probe(struct arm_smmu_device *smmu)
 		fallthrough;
 	case IDR5_OAS_48_BIT:
 		smmu->oas = 48;
+		smmu->features |= ARM_SMMU_FEAT_OAS_48_BIT;
 		break;
 	}
 
 	smmu->oas = min_t(unsigned long, PADDR_BITS, smmu->oas);
 	smmu->ias = max(smmu->ias, smmu->oas);
 
+	switch (smmu->oas) {
+	case 32:
+		smmu->features |= ARM_SMMU_FEAT_OAS_32_BIT;
+		break;
+	case 36:
+		smmu->features |= ARM_SMMU_FEAT_OAS_36_BIT;
+		break;
+	case 40:
+		smmu->features |= ARM_SMMU_FEAT_OAS_40_BIT;
+		break;
+	case 42:
+		smmu->features |= ARM_SMMU_FEAT_OAS_42_BIT;
+		break;
+	case 44:
+		smmu->features |= ARM_SMMU_FEAT_OAS_44_BIT;
+		break;
+	case 48:
+		smmu->features |= ARM_SMMU_FEAT_OAS_48_BIT;
+		break;
+	case 52:
+		smmu->features |= ARM_SMMU_FEAT_OAS_52_BIT;
+		break;
+	}
+
 	/* Xen: Set maximum Stage-2 input size supported by the SMMU. */
 	p2m_restrict_ipa_bits(smmu->ias);
 
+	if ((smmu->features & ARM_SMMU_FEAT_TRANS_S1) &&
+		(smmu->features & ARM_SMMU_FEAT_TRANS_S2))
+		smmu->features |= ARM_SMMU_FEAT_NESTING;
+
+	arm_smmu_device_iidr_probe(smmu);
+
 	dev_info(smmu->dev, "ias %lu-bit, oas %lu-bit (features 0x%08x)\n",
 		 smmu->ias, smmu->oas, smmu->features);
 	return 0;
@@ -2982,9 +3054,8 @@ static int __init arm_smmu_device_probe(struct platform_device *pdev)
 	spin_lock(&arm_smmu_devices_lock);
 	list_add(&smmu->devices, &arm_smmu_devices);
 	spin_unlock(&arm_smmu_devices_lock);
-
 	/* Add to host IOMMU list to initialize vIOMMU for dom0 */
-	add_to_host_iommu_list(ioaddr, iosize, dev_to_dt(pdev));
+	add_to_host_iommu_list(ioaddr, iosize, dev_to_dt(pdev), (void *) smmu);
 
 	return 0;
 
@@ -3490,7 +3561,7 @@ static __init int arm_smmu_dt_init(struct dt_device_node *dev,
 	platform_features &= smmu->features;
 
 	/* Set vIOMMU type to SMMUv3 */
-	vsmmuv3_set_type();
+	vsmmuv3_set_type(smmu);
 
 	return 0;
 }
diff --git a/xen/drivers/passthrough/arm/smmu-v3.h b/xen/drivers/passthrough/arm/smmu-v3.h
index 7499cf20e6b1..57b5732cbb84 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.h
+++ b/xen/drivers/passthrough/arm/smmu-v3.h
@@ -60,6 +60,16 @@
 #define IDR5_VAX			GENMASK(11, 10)
 #define IDR5_VAX_52_BIT			1
 
+#define ARM_SMMU_IIDR			0x18
+#define IIDR_PRODUCTID			GENMASK(31, 20)
+#define IIDR_VARIANT			GENMASK(19, 16)
+#define IIDR_REVISION			GENMASK(15, 12)
+#define IIDR_IMPLEMENTER		GENMASK(11, 0)
+
+#define IIDR_IMPLEMENTER_ARM		0x43b
+#define IIDR_PRODUCTID_ARM_MMU_600	0x483
+#define IIDR_PRODUCTID_ARM_MMU_700	0x487
+
 #define ARM_SMMU_CR0			0x20
 #define CR0_ATSCHK			(1 << 4)
 #define CR0_CMDQEN			(1 << 3)
@@ -603,10 +613,24 @@ struct arm_smmu_device {
 #define ARM_SMMU_FEAT_COHERENCY		(1 << 8)
 #define ARM_SMMU_FEAT_TRANS_S1		(1 << 9)
 #define ARM_SMMU_FEAT_TRANS_S2		(1 << 10)
-#define ARM_SMMU_FEAT_STALLS		(1 << 11)
-#define ARM_SMMU_FEAT_HYP		(1 << 12)
-#define ARM_SMMU_FEAT_STALL_FORCE	(1 << 13)
-#define ARM_SMMU_FEAT_VAX		(1 << 14)
+#define ARM_SMMU_FEAT_NESTING	    (1 << 11)
+#define ARM_SMMU_FEAT_STALLS		(1 << 12)
+#define ARM_SMMU_FEAT_HYP		(1 << 13)
+#define ARM_SMMU_FEAT_STALL_FORCE	(1 << 14)
+#define ARM_SMMU_FEAT_VAX		(1 << 15)
+#define ARM_SMMU_FEAT_ASID_16		(1 << 16)
+#define ARM_SMMU_FEAT_TTF_AARCH64		(1 << 17)
+#define ARM_SMMU_FEAT_TTF_AARCH32_64	(1 << 18)
+#define ARM_SMMU_FEAT_GRAN64K	(1 << 19)
+#define ARM_SMMU_FEAT_GRAN16K	(1 << 20)
+#define ARM_SMMU_FEAT_GRAN4K	(1 << 21)
+#define ARM_SMMU_FEAT_OAS_32_BIT	(1 << 22)
+#define ARM_SMMU_FEAT_OAS_36_BIT	(1 << 23)
+#define ARM_SMMU_FEAT_OAS_40_BIT	(1 << 24)
+#define ARM_SMMU_FEAT_OAS_42_BIT	(1 << 25)
+#define ARM_SMMU_FEAT_OAS_44_BIT	(1 << 26)
+#define ARM_SMMU_FEAT_OAS_48_BIT	(1 << 27)
+#define ARM_SMMU_FEAT_OAS_52_BIT	(1 << 28)
 	u32				features;
 
 #define ARM_SMMU_OPT_SKIP_PREFETCH	(1 << 0)
diff --git a/xen/drivers/passthrough/arm/viommu.c b/xen/drivers/passthrough/arm/viommu.c
index 2b16f110177d..94ac4de093ec 100644
--- a/xen/drivers/passthrough/arm/viommu.c
+++ b/xen/drivers/passthrough/arm/viommu.c
@@ -15,10 +15,13 @@ LIST_HEAD(host_iommu_list);
 /* Struct to hold the vIOMMU ops and vIOMMU type */
 static const struct viommu_desc __ro_after_init *cur_viommu;
 static bool host_iommu_list_incomplete;
+/* Set when a host IOMMU cannot back the vIOMMU: no domain gets one. */
+static bool __ro_after_init viommu_unsupported;
 
 /* Common function for adding to host_iommu_list */
 void __init add_to_host_iommu_list(paddr_t addr, paddr_t size,
-                            const struct dt_device_node *node)
+                            const struct dt_device_node *node,
+                            const void *iommu)
 {
     struct host_iommu *iommu_data;
     int irq;
@@ -46,6 +49,7 @@ void __init add_to_host_iommu_list(paddr_t addr, paddr_t size,
         return;
     }
     iommu_data->irq = irq;
+    iommu_data->iommu = iommu;
 
     printk("vIOMMU: Found IOMMU @0x%"PRIx64"\n", addr);
 
@@ -76,13 +80,18 @@ int viommu_relinquish_resources(struct domain *d)
 
 uint8_t viommu_get_type(void)
 {
-    if ( !cur_viommu || host_iommu_list_incomplete ||
+    if ( !cur_viommu || host_iommu_list_incomplete || viommu_unsupported ||
          list_empty(&host_iommu_list) )
         return XEN_DOMCTL_CONFIG_VIOMMU_NONE;
 
     return cur_viommu->viommu_type;
 }
 
+void __init viommu_set_unsupported(void)
+{
+    viommu_unsupported = true;
+}
+
 void __init set_cur_viommu(const struct viommu_desc *desc)
 {
     if ( cur_viommu && (cur_viommu != desc) )
diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
index 563fe97857da..138fa35b7e2b 100644
--- a/xen/drivers/passthrough/arm/vsmmu-v3.c
+++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
@@ -6,9 +6,36 @@
 #include <asm/mmio.h>
 #include <asm/viommu.h>
 
+#include "smmu-v3.h"
+#include "vsmmu-v3.h"
+
+/*
+ * Physical SMMU features the vSMMU reflects to guests, or relies on.
+ * Physical SMMUs may differ in any other feature.
+ */
+#define VSMMU_FEATURES_MASK (ARM_SMMU_FEAT_2_LVL_STRTAB |                  \
+                             ARM_SMMU_FEAT_TT_LE | ARM_SMMU_FEAT_TT_BE |   \
+                             ARM_SMMU_FEAT_TRANS_S1 |                      \
+                             ARM_SMMU_FEAT_TRANS_S2 |                      \
+                             ARM_SMMU_FEAT_NESTING |                       \
+                             ARM_SMMU_FEAT_ASID_16 |                       \
+                             ARM_SMMU_FEAT_TTF_AARCH64 |                   \
+                             ARM_SMMU_FEAT_TTF_AARCH32_64 |                \
+                             ARM_SMMU_FEAT_GRAN64K |                       \
+                             ARM_SMMU_FEAT_GRAN16K |                       \
+                             ARM_SMMU_FEAT_GRAN4K |                        \
+                             ARM_SMMU_FEAT_OAS_32_BIT |                    \
+                             ARM_SMMU_FEAT_OAS_36_BIT |                    \
+                             ARM_SMMU_FEAT_OAS_40_BIT |                    \
+                             ARM_SMMU_FEAT_OAS_42_BIT |                    \
+                             ARM_SMMU_FEAT_OAS_44_BIT |                    \
+                             ARM_SMMU_FEAT_OAS_48_BIT |                    \
+                             ARM_SMMU_FEAT_OAS_52_BIT)
+
 struct virt_smmu {
     struct      domain *d;
     struct      list_head viommu_list;
+    uint32_t    features;
 };
 
 static int vsmmuv3_mmio_write(struct vcpu *v, mmio_info_t *info,
@@ -30,7 +57,8 @@ static const struct mmio_handler_ops vsmmuv3_mmio_handler = {
     .write = vsmmuv3_mmio_write,
 };
 
-static int vsmmuv3_init_single(struct domain *d, paddr_t addr, paddr_t size)
+static int vsmmuv3_init_single(struct domain *d, paddr_t addr, paddr_t size,
+                               uint32_t features)
 {
     struct virt_smmu *smmu;
 
@@ -39,6 +67,7 @@ static int vsmmuv3_init_single(struct domain *d, paddr_t addr, paddr_t size)
         return -ENOMEM;
 
     smmu->d = d;
+    smmu->features = features;
 
     register_mmio_handler(d, &vsmmuv3_mmio_handler, addr, size, smmu);
 
@@ -51,23 +80,64 @@ static int vsmmuv3_init_single(struct domain *d, paddr_t addr, paddr_t size)
 static int domain_vsmmuv3_init(struct domain *d)
 {
     int ret;
+    struct host_iommu *hw_iommu;
+    const struct arm_smmu_device *smmu;
+
+    if ( list_head_is_null(&host_iommu_list) )
+        return -ENODEV;
 
     INIT_LIST_HEAD(&d->arch.viommu_list);
 
     if ( domain_use_host_layout(d) )
     {
-        struct host_iommu *hw_iommu;
-
         list_for_each_entry(hw_iommu, &host_iommu_list, entry)
         {
-            ret = vsmmuv3_init_single(d, hw_iommu->addr, hw_iommu->size);
+            smmu = (const struct arm_smmu_device *) hw_iommu->iommu;
+            ret = vsmmuv3_init_single(d, hw_iommu->addr, hw_iommu->size,
+                                      smmu->features);
             if ( ret )
                 return ret;
         }
     }
     else
     {
-        ret = vsmmuv3_init_single(d, GUEST_VSMMUV3_BASE, GUEST_VSMMUV3_SIZE);
+        /*
+         * Require: For non-hardware domains, features must be uniform across
+         * physical SMMUs to avoid advertising features that are unsupported by
+         * certain units.
+         */
+        uint32_t features;
+        hw_iommu = list_first_entry(&host_iommu_list, struct host_iommu, entry);
+        smmu = (const struct arm_smmu_device *) hw_iommu->iommu;
+        features = smmu->features & VSMMU_FEATURES_MASK;
+        list_for_each_entry(hw_iommu, &host_iommu_list, entry)
+        {
+            smmu = (const struct arm_smmu_device *) hw_iommu->iommu;
+
+            if ( (smmu->features & VSMMU_FEATURES_MASK) != features )
+            {
+                printk(XENLOG_G_ERR
+                       "vSMMUv3: Unsupported HW layout: physical SMMUs must " \
+                       "have a uniform set of features\n");
+                return -EINVAL;
+            }
+        }
+
+        /*
+         * Reject vIOMMU exposure to non-hardware
+         * domains if the physical SMMU does not support stage-2
+         * (stage-1-only mode is supported for direct-mapped domains only)
+         */
+        if ( !(features & ARM_SMMU_FEAT_TRANS_S2) )
+        {
+            printk(XENLOG_G_ERR
+                   "vSMMUv3: Physical SMMU must support stage-2 translation "
+                   "for non-hardware domains.\n");
+            return -EINVAL;
+        }
+
+        ret = vsmmuv3_init_single(d, GUEST_VSMMUV3_BASE, GUEST_VSMMUV3_SIZE,
+                                  features);
         if ( ret )
             return ret;
     }
@@ -102,10 +172,34 @@ static const struct viommu_desc vsmmuv3_desc = {
     .viommu_type = XEN_DOMCTL_CONFIG_VIOMMU_SMMUV3,
 };
 
-void __init vsmmuv3_set_type(void)
+void __init vsmmuv3_set_type(const struct arm_smmu_device *smmu)
 {
     const struct viommu_desc *desc = &vsmmuv3_desc;
 
+    /*
+     * The vSMMU needs stage-1, and nesting when stage-2 is also present
+     * (nesting may be disabled by errata). If any physical SMMU lacks
+     * them, no domain gets a vIOMMU.
+     */
+    if ( !(smmu->features & ARM_SMMU_FEAT_TRANS_S1) )
+    {
+        printk(XENLOG_WARNING
+               "vSMMUv3: %s: no stage-1 translation, vIOMMU disabled\n",
+               dt_node_full_name(dev_to_dt(smmu->dev)));
+        viommu_set_unsupported();
+        return;
+    }
+
+    if ( (smmu->features & ARM_SMMU_FEAT_TRANS_S2) &&
+         !(smmu->features & ARM_SMMU_FEAT_NESTING) )
+    {
+        printk(XENLOG_WARNING
+               "vSMMUv3: %s: no nesting support, vIOMMU disabled\n",
+               dt_node_full_name(dev_to_dt(smmu->dev)));
+        viommu_set_unsupported();
+        return;
+    }
+
     set_cur_viommu(desc);
 }
 
diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.h b/xen/drivers/passthrough/arm/vsmmu-v3.h
index 9f4c86abd5bb..39b63365280c 100644
--- a/xen/drivers/passthrough/arm/vsmmu-v3.h
+++ b/xen/drivers/passthrough/arm/vsmmu-v3.h
@@ -4,13 +4,15 @@
 
 #include <asm/viommu.h>
 
+struct arm_smmu_device;
+
 #ifdef CONFIG_VIRTUAL_ARM_SMMU_V3
 
-void vsmmuv3_set_type(void);
+void vsmmuv3_set_type(const struct arm_smmu_device *smmu);
 
 #else
 
-static inline void __init vsmmuv3_set_type(void)
+static inline void __init vsmmuv3_set_type(const struct arm_smmu_device *smmu)
 {
     return;
 }
-- 
2.47.3


