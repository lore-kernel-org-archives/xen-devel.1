Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340B5606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOVP8Yos
Received: from list by lists.xenproject.org with outflank-mailman.1525327.1711365 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcAvI-0002IT-0U; Sat, 12 Dec 2026 00:25:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525327.1711365; Sat, 12 Dec 2026 00:25:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcAvH-0002IL-U6; Sat, 12 Dec 2026 00:25:11 +0000
Received: by outflank-mailman (input) for mailman id 1525327;
 Sat, 12 Dec 2026 00:25:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcAvG-0002I7-TP
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:25:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcAvF-004pn2-R3
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:25:09 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9402-2eae-0a2a0a5409dd-0a2a4504cce6-48
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:25:09 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9464-b57f-0a2a45040019-aceafc1fd110-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:25:09 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 594804134E;
 Sat, 12 Dec 2026 00:25:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F541F00936;
 Sat, 12 Dec 2026 00:25:06 +0000 (UTC)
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
	s=k20260515; t=1797035107;
	bh=QiYYNmQCKLyubz5Eal2GKCHn9G9y/+MpTPabmF9sAaY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=TOVP8YosNSc7ub4lMpMAUSFVOZ0/WAzFRGenXdIlXDaXbXoV6+Q1p/1Zdz2mo4lgJ
	 akhWiUzajGpb8NEiChYHvJGTmdR4kNGftb35RAm940L856crS0NTAnrvlFReUSi1NQ
	 UsV+gQIBpN6PP0NFxdmgTyIQHrSbtjupN1Y8QAoKrSs0iW8c7OkycIpEoDuPL6fUrf
	 UoQsRIw8eV1y5aHIyNX5sWBHy/0ab5eKIiKy2GXkWWOIB6ugBlEm2PEIlWF57PiRqI
	 QOiLbCPh2M3z5wCd1f0k9tMl2QnJlbEexNnMJj1zxG0/7YgVpblXfBM82qHD0ZUukj
	 1Zt1bs3TpnGCQ==
Date: Fri, 11 Dec 2026 16:25:05 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v5 03/22] xen/arm: smmuv3: Alloc io_domain for each
 device
In-Reply-To: <6340fb19c3067df38d9d5e82fe60ea8deba27700.1793726692.git.milan_djokic@epam.com>
Message-ID: <5614baa0-eec1-d2ab-699f-5b4a904d40fb@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <6340fb19c3067df38d9d5e82fe60ea8deba27700.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797035109-C0CDFB50-E5B60A56/0/0
X-purgate-type: clean
X-purgate-size: 9635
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
> In current implementation io_domain is allocated once for each xen
> domain as Stage2 translation is common for all devices in same xen
> domain.
> 
> Nested stage supports S1 and S2 configuration at the same time. Stage1
> translation will be different for each device as linux kernel will
> allocate page-table for each device.
> 
> Alloc io_domain for each device so that each device can have different
> Stage-1 and Stage-2 configuration structure.
> 
> The stage-2 configuration is now shared between devices belonging to
> the same domain. Update io_domain initialization to create a new stage-2
> configuration only if a VMID has not already been allocated for the
> target Xen domain. Similarly, update io_domain teardown to free the
> VMID only when no other devices are assigned to the target domain.
> Also optimize the IOTLB flush procedure to invalidate each VMID only
> once.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>


Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

with one change: arm_smmu_assign_dev() should deassign the device from
its previous owner before attaching it to the new domain. Without this,
the previous owner's context keep its reference, and with per-device
lookup it could no longer be found or freed. With iommu=no-quarantine,
dom0 could leak one context per assign cycle.


---
xen/arm: smmuv3: Alloc io_domain for each device

From: Rahul Singh <rahul.singh@arm.com>

In current implementation io_domain is allocated once for each xen
domain as Stage2 translation is common for all devices in same xen
domain.

Nested stage supports S1 and S2 configuration at the same time. Stage1
translation will be different for each device as linux kernel will
allocate page-table for each device.

Alloc io_domain for each device so that each device can have different
Stage-1 and Stage-2 configuration structure.

The stage-2 configuration is now shared between devices belonging to
the same domain. Update io_domain initialization to create a new stage-2
configuration only if a VMID has not already been allocated for the
target Xen domain. Similarly, update io_domain teardown to free the
VMID only when no other devices are assigned to the target domain.
Also optimize the IOTLB flush procedure to invalidate each VMID only
once.

Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: in arm_smmu_assign_dev(), deassign the device from its
 previous owner first, so that its old context is not leaked]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/6340fb19c3067df38d9d5e82fe60ea8deba27700.1793726692.git.milan_djokic@epam.com
---
 xen/drivers/passthrough/arm/smmu-v3.c | 119 +++++++++++++++++++++++---
 1 file changed, 108 insertions(+), 11 deletions(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index 189abbac248a..3e9a5844736f 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -1255,19 +1255,54 @@ static void arm_smmu_bitmap_free(unsigned long *map, int idx)
 	clear_bit(idx, map);
 }
 
+static struct arm_smmu_domain *arm_smmu_get_domain_s2(struct domain *d,
+				struct arm_smmu_device *smmu)
+{
+	struct iommu_domain *io_domain;
+	struct arm_smmu_domain *smmu_domain;
+	struct arm_smmu_xen_domain *xen_domain = dom_iommu(d)->arch.priv;
+
+	if (!smmu)
+		return NULL;
+
+	/*
+	 * Loop through the &xen_domain->contexts to locate a context
+	 * assigned to this SMMU
+	 */
+	list_for_each_entry(io_domain, &xen_domain->contexts, list) {
+		smmu_domain = to_smmu_domain(io_domain);
+		if (smmu_domain->smmu == smmu &&
+			smmu_domain->s2_cfg.vmid != INVALID_VMID)
+				return smmu_domain;
+	}
+
+	return NULL;
+}
+
 static void arm_smmu_domain_free(struct iommu_domain *domain)
 {
 	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
 	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	struct arm_smmu_s2_cfg *cfg = &smmu_domain->s2_cfg;
+	struct arm_smmu_domain *existing;
 
 	if (cfg->vmid) {
 		/*
-		 * Invalidate all entries tagged with this VMID
-		 * before it can be handed to another domain.
+		 * VMIDs are shared across contexts belonging to the same
+		 * Xen domain and SMMU. The current domain has already been
+		 * removed from the domain list, so this lookup only finds
+		 * remaining users of the VMID.
 		 */
-		arm_smmu_tlb_inv_context(smmu_domain);
-		arm_smmu_bitmap_free(smmu->vmid_map, cfg->vmid);
+		existing = arm_smmu_get_domain_s2(smmu_domain->d, smmu);
+
+		if (!existing) {
+			/*
+			 * Invalidate all entries tagged with this VMID
+			 * before it can be handed to another domain.
+			 */
+			arm_smmu_tlb_inv_context(smmu_domain);
+			arm_smmu_bitmap_free(smmu->vmid_map, cfg->vmid);
+		}
 	}
 
 	xfree(smmu_domain);
@@ -1348,6 +1383,7 @@ static int arm_smmu_domain_finalise(struct iommu_domain *domain,
 	int ret;
 	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
 	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct arm_smmu_domain *existing;
 
 	if (!(smmu->features & ARM_SMMU_FEAT_TRANS_S2)) {
 		smmu_domain->stage = ARM_SMMU_DOMAIN_ABORT;
@@ -1362,6 +1398,26 @@ static int arm_smmu_domain_finalise(struct iommu_domain *domain,
 	 */
 	smmu_domain->stage = ARM_SMMU_DOMAIN_S2;
 
+	/*
+	 * Look for an already initialized stage-2 configuration for this
+	 * Xen domain and SMMU.
+	 */
+	existing = arm_smmu_get_domain_s2(smmu_domain->d, smmu);
+
+	if (existing) {
+		/*
+		 * Reuse the stage-2 configuration.
+		 */
+		smmu_domain->s2_cfg.vmid = existing->s2_cfg.vmid;
+		smmu_domain->s2_cfg.vttbr = existing->s2_cfg.vttbr;
+		smmu_domain->s2_cfg.vtcr = existing->s2_cfg.vtcr;
+		return 0;
+	}
+
+	/*
+	 * If no existing stage-2 configuration for this
+	 * (Xen domain, SMMU), create it
+	 */
 	ret = arm_smmu_domain_finalise_s2(smmu_domain, master);
 	if (ret < 0)
 		return ret;
@@ -2959,20 +3015,40 @@ static uint32_t __ro_after_init platform_features = ARM_SMMU_FEAT_COHERENCY;
 static int __must_check arm_smmu_iotlb_flush_all(struct domain *d)
 {
 	struct arm_smmu_xen_domain *xen_domain = dom_iommu(d)->arch.priv;
-	struct iommu_domain *io_domain;
+	struct iommu_domain *io_domain, *prev;
 
 	spin_lock(&xen_domain->lock);
 
 	list_for_each_entry(io_domain, &xen_domain->contexts, list) {
+		struct arm_smmu_domain *smmu_domain = to_smmu_domain(io_domain);
+
 		/*
 		 * Only invalidate the context when SMMU is present.
 		 * This is because the context initialization is delayed
 		 * until a master has been added.
 		 */
-		if (unlikely(!ACCESS_ONCE(to_smmu_domain(io_domain)->smmu)))
+		if (unlikely(!ACCESS_ONCE(smmu_domain->smmu)))
+			continue;
+
+		/*
+		 * Skip contexts that share the same SMMU and VMID with an
+		 * earlier context.
+		 */
+		list_for_each_entry(prev, &xen_domain->contexts, list) {
+			struct arm_smmu_domain *prev_domain = to_smmu_domain(prev);
+
+			if (prev == io_domain)
+				break;
+
+			if (prev_domain->smmu == smmu_domain->smmu &&
+				prev_domain->s2_cfg.vmid == smmu_domain->s2_cfg.vmid)
+				break;
+		}
+
+		if (prev != io_domain)
 			continue;
 
-		arm_smmu_tlb_inv_context(to_smmu_domain(io_domain));
+		arm_smmu_tlb_inv_context(smmu_domain);
 	}
 
 	spin_unlock(&xen_domain->lock);
@@ -3018,12 +3094,22 @@ static struct iommu_domain *arm_smmu_get_domain(struct domain *d,
 
 	/*
 	 * Loop through the &xen_domain->contexts to locate a context
-	 * assigned to this SMMU
+	 * assigned to this device
 	 */
 	list_for_each_entry(io_domain, &xen_domain->contexts, list) {
+		unsigned long flags;
+		const struct arm_smmu_master *master;
+
 		smmu_domain = to_smmu_domain(io_domain);
-		if (smmu_domain->smmu == smmu)
-			return io_domain;
+
+		spin_lock_irqsave(&smmu_domain->devices_lock, flags);
+		list_for_each_entry(master, &smmu_domain->devices, domain_head) {
+			if (master->dev == dev) {
+				spin_unlock_irqrestore(&smmu_domain->devices_lock, flags);
+				return io_domain;
+			}
+		}
+		spin_unlock_irqrestore(&smmu_domain->devices_lock, flags);
 	}
 	return NULL;
 }
@@ -3041,6 +3127,7 @@ static int arm_smmu_assign_dev(struct domain *d, u8 devfn,
 	struct iommu_domain *io_domain;
 	struct arm_smmu_domain *smmu_domain;
 	struct arm_smmu_xen_domain *xen_domain = dom_iommu(d)->arch.priv;
+	struct arm_smmu_master *master = dev_iommu_priv_get(dev);
 
 #ifdef CONFIG_HAS_PCI
 	if ( dev_is_pci(dev) )
@@ -3066,7 +3153,6 @@ static int arm_smmu_assign_dev(struct domain *d, u8 devfn,
 		/* dom_io is used as a sentinel for quarantined devices */
 		if ( d == dom_io )
 		{
-			struct arm_smmu_master *master = dev_iommu_priv_get(dev);
 			if ( !iommu_quarantine )
 				return 0;
 
@@ -3078,6 +3164,17 @@ static int arm_smmu_assign_dev(struct domain *d, u8 devfn,
 	}
 #endif
 
+	/*
+	 * Take the device out of its previous owner's context first.
+	 * Contexts are looked up per device, so a context left behind
+	 * would never be found or freed again.
+	 */
+	if (master && master->domain && master->domain->d != d) {
+		ret = arm_smmu_deassign_dev(master->domain->d, devfn, dev);
+		if (ret)
+			return ret;
+	}
+
 	spin_lock(&xen_domain->lock);
 
 	/*
-- 
2.47.3


