Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6939F606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9I8tZv1
Received: from list by lists.xenproject.org with outflank-mailman.1525288.1711285 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcAKH-0000o3-5X; Fri, 11 Dec 2026 23:46:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525288.1711285; Fri, 11 Dec 2026 23:46:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcAKH-0000nw-2P; Fri, 11 Dec 2026 23:46:57 +0000
Received: by outflank-mailman (input) for mailman id 1525288;
 Fri, 11 Dec 2026 23:46:55 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcAKF-0000nq-LR
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 23:46:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcAKF-008HF1-2K
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:46:55 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c8b2d-8faa-0a2a0a5109dd-0a2a4506d45c-44
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 00:46:55 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c8b6d-195a-0a2a45060019-ac6904fec74e-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 00:46:54 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E2AC660114;
 Fri, 11 Dec 2026 23:46:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E087C1F01562;
 Fri, 11 Dec 2026 23:46:50 +0000 (UTC)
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
	s=k20260515; t=1797032812;
	bh=vVRgfA1d3DepGglvh6n5L0kxn+sHolww/itcgCzmhrQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=f9I8tZv1rgyXtuX6QWHx6X9EW44J4d0CcYEcZNUE6NbOj3vfSNYVlGcCE9YEkl8Ar
	 PQ9CvbiMHd/DMJDGJ1WiyITM/9aSkfV4ZD9JhsudSDIDongZ2m+QTxiIswkLU9qFWb
	 q9U4Uc2NP3jqEcEkjSi57KKEb0YQ3GKu18IzR1h9PjEwylbSENRvhL6QZ8ON+8fsXY
	 x/VnHTiqvGnD3XhrON/vQq9o4mnL9E0VmM7khBW0+A0qqrlP/V1DFZCwo9KUu13bD1
	 XscpV7Z6uEVE5bfnwoywB8i2sVh5mdNy8fgUCnMjuZ0+xa7epouqvXlOsMRU5RGhCk
	 o131rBRyN2ttA==
Date: Fri, 11 Dec 2026 15:46:50 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Jean-Philippe Brucker <jean-philippe@linaro.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Joerg Roedel <jroedel@suse.de>, Nicolin Chen <nicolinc@nvidia.com>, 
    Will Deacon <will@kernel.org>
Subject: Re: [PATCH v5 01/22] xen/arm: smmuv3: Maintain a SID->device
 structure
In-Reply-To: <9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com>
Message-ID: <ce70a196-0fa3-2d9b-59f1-d1abd784d440@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797032814-FE47377B-76C440CD/0/0
X-purgate-type: clean
X-purgate-size: 12200
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 3 Nov 2026, Milan Djokic wrote:
> From: Jean-Philippe Brucker <jean-philippe@linaro.org>
> 
> Backport Linux commits cdf315f907d4 and b00d24997a11, adapted to the Xen
> SMMUv3 implementation.
> 
> When handling faults from the event or PRI queue, we need to find the
> struct device associated with a SID. Add an rb_tree to keep track of
> SIDs.
> 
> Also handle duplicate SIDs, as bridged PCI devices may have multiple
> streams with the same SID.
> 
> The backport is adapted to Xen's SMMUv3 driver structure and types.
> Fixes are also included in the master insertion rollback
> and teardown paths to correctly handle partially
> inserted stream entries and avoid leaving stale rb_tree nodes.
> 
> Linux commits:
> 
>   cdf315f907d4 ("iommu/arm-smmu-v3: Maintain a SID->device structure")
>   b00d24997a11 ("iommu/arm-smmu-v3: Fix iommu_device_probe bug due to duplicated stream ids")
> 
> Link: https://lore.kernel.org/r/20210401154718.307519-8-jean-philippe@linaro.org
> Link: https://lore.kernel.org/r/20250415185620.504299-1-nicolinc@nvidia.com
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git cdf315f907d4
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git b00d24997a11
> 
> Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
> Signed-off-by: Joerg Roedel <jroedel@suse.de>
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> Signed-off-by: Will Deacon <will@kernel.org>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

with the a small change to call arm_smmu_remove_master() from
arm_smmu_remove_device(), so that a removed device does not leave its
streams in the SID tree


---
xen/arm: smmuv3: Maintain a SID->device structure

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Backport Linux commits cdf315f907d4 and b00d24997a11, adapted to the Xen
SMMUv3 implementation.

When handling faults from the event or PRI queue, we need to find the
struct device associated with a SID. Add an rb_tree to keep track of
SIDs.

Also handle duplicate SIDs, as bridged PCI devices may have multiple
streams with the same SID.

The backport is adapted to Xen's SMMUv3 driver structure and types.
Fixes are also included in the master insertion rollback
and teardown paths to correctly handle partially
inserted stream entries and avoid leaving stale rb_tree nodes.

Linux commits:

  cdf315f907d4 ("iommu/arm-smmu-v3: Maintain a SID->device structure")
  b00d24997a11 ("iommu/arm-smmu-v3: Fix iommu_device_probe bug due to duplicated stream ids")

Link: https://lore.kernel.org/r/20210401154718.307519-8-jean-philippe@linaro.org
Link: https://lore.kernel.org/r/20250415185620.504299-1-nicolinc@nvidia.com
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git cdf315f907d4
Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git b00d24997a11

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Joerg Roedel <jroedel@suse.de>
Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
Signed-off-by: Will Deacon <will@kernel.org>
Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: call arm_smmu_remove_master() from arm_smmu_remove_device(),
 so that a removed device does not leave its streams in the SID tree]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com
---
 xen/drivers/passthrough/arm/smmu-v3.c | 178 ++++++++++++++++++++++----
 xen/drivers/passthrough/arm/smmu-v3.h |  13 +-
 2 files changed, 164 insertions(+), 27 deletions(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index c5c8c90375d3..c7f9ed93940e 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -819,6 +819,27 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_device *smmu, u32 sid)
 	return 0;
 }
 
+__maybe_unused
+static struct arm_smmu_master *
+arm_smmu_find_master(struct arm_smmu_device *smmu, u32 sid)
+{
+	struct rb_node *node;
+	struct arm_smmu_stream *stream;
+
+	node = smmu->streams.rb_node;
+	while (node) {
+		stream = rb_entry(node, struct arm_smmu_stream, node);
+		if (stream->id < sid)
+			node = node->rb_right;
+		else if (stream->id > sid)
+			node = node->rb_left;
+		else
+			return stream->master;
+	}
+
+	return NULL;
+}
+
 /* IRQ and event handlers */
 static void arm_smmu_evtq_tasklet(void *dev)
 {
@@ -1060,8 +1081,8 @@ static int arm_smmu_atc_inv_master(struct arm_smmu_master *master,
 	if (!master->ats_enabled)
 		return 0;
 
-	for (i = 0; i < master->num_sids; i++) {
-		cmd->atc.sid = master->sids[i];
+	for (i = 0; i < master->num_streams; i++) {
+		cmd->atc.sid = master->streams[i].id;
 		arm_smmu_cmdq_issue_cmd(master->smmu, cmd);
 	}
 
@@ -1295,13 +1316,13 @@ static void arm_smmu_install_ste_for_dev(struct arm_smmu_master *master)
 	int i, j;
 	struct arm_smmu_device *smmu = master->smmu;
 
-	for (i = 0; i < master->num_sids; ++i) {
-		u32 sid = master->sids[i];
+	for (i = 0; i < master->num_streams; ++i) {
+		u32 sid = master->streams[i].id;
 		__le64 *step = arm_smmu_get_step_for_sid(smmu, sid);
 
 		/* Bridged PCI devices may end up with duplicated IDs */
 		for (j = 0; j < i; j++)
-			if (master->sids[j] == sid)
+			if (master->streams[j].id == sid)
 				break;
 		if (j < i)
 			continue;
@@ -1510,6 +1531,123 @@ static bool arm_smmu_sid_in_range(struct arm_smmu_device *smmu, u32 sid)
 
 	return sid < limit;
 }
+
+static int arm_smmu_insert_master(struct arm_smmu_device *smmu,
+				  struct arm_smmu_master *master)
+{
+	int i;
+	int ret = 0;
+	struct arm_smmu_stream *new_stream, *cur_stream;
+	struct rb_node **new_node, *parent_node = NULL;
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(master->dev);
+	bool *insert;
+
+	master->streams = _xzalloc_array(sizeof(*master->streams), sizeof(void *),
+					fwspec->num_ids);
+	if (!master->streams)
+		return -ENOMEM;
+
+	insert = _xzalloc_array(sizeof(bool), sizeof(bool *),
+					fwspec->num_ids);
+	if (!insert) {
+		xfree(master->streams);
+		master->streams = NULL;
+		return -ENOMEM;
+	}
+
+	master->num_streams = fwspec->num_ids;
+
+	mutex_lock(&smmu->streams_mutex);
+	for (i = 0; i < fwspec->num_ids; i++) {
+		u32 sid = fwspec->ids[i];
+		insert[i] = false;
+
+		new_stream = &master->streams[i];
+		new_stream->id = sid;
+		new_stream->master = master;
+		RB_CLEAR_NODE(&new_stream->node);
+
+		/*
+		 * Check the SIDs are in range of the SMMU and our stream table
+		 */
+		if (!arm_smmu_sid_in_range(smmu, sid)) {
+			ret = -ERANGE;
+			break;
+		}
+
+		/* Ensure l2 strtab is initialised */
+		if (smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB) {
+			ret = arm_smmu_init_l2_strtab(smmu, sid);
+			if (ret)
+				break;
+		}
+
+		/* Insert into SID tree */
+		insert[i] = true;
+		new_node = &(smmu->streams.rb_node);
+		while (*new_node) {
+			cur_stream = rb_entry(*new_node, struct arm_smmu_stream,
+					      node);
+			parent_node = *new_node;
+			if (cur_stream->id > new_stream->id) {
+				new_node = &((*new_node)->rb_left);
+			} else if (cur_stream->id < new_stream->id) {
+				new_node = &((*new_node)->rb_right);
+			} else if (cur_stream->master == master) {
+				/* Bridged PCI devices may end up with duplicated IDs */
+				insert[i] = false;
+				break;
+			}
+			else {
+				dev_warn(master->dev,
+					 "stream %u already in tree\n",
+					 cur_stream->id);
+				ret = -EINVAL;
+				insert[i] = false;
+				break;
+			}
+		}
+		if (ret)
+			break;
+
+		if(insert[i]) {
+			rb_link_node(&new_stream->node, parent_node, new_node);
+			rb_insert_color(&new_stream->node, &smmu->streams);
+		}
+	}
+
+	if (ret) {
+		for (i--; i >= 0; i--)
+			if (insert[i])
+				rb_erase(&master->streams[i].node, &smmu->streams);
+		xfree(master->streams);
+		master->streams = NULL;
+	}
+	mutex_unlock(&smmu->streams_mutex);
+
+	xfree(insert);
+
+	return ret;
+}
+
+static void arm_smmu_remove_master(struct arm_smmu_master *master)
+{
+	int i;
+	struct arm_smmu_device *smmu = master->smmu;
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(master->dev);
+
+	if (!smmu || !master->streams)
+		return;
+
+	mutex_lock(&smmu->streams_mutex);
+	for (i = 0; i < fwspec->num_ids; i++)
+		if(!RB_EMPTY_NODE(&master->streams[i].node))
+			rb_erase(&master->streams[i].node, &smmu->streams);
+	mutex_unlock(&smmu->streams_mutex);
+
+	xfree(master->streams);
+}
+
 /* Forward declaration */
 static struct arm_smmu_device *arm_smmu_get_by_dev(const struct device *dev);
 static int arm_smmu_assign_dev(struct domain *d, u8 devfn, struct device *dev,
@@ -1562,6 +1700,7 @@ static int arm_smmu_remove_device(uint8_t devfn, struct device *dev)
 	dev_info(dev, "Removed master device (SMMUv3 %s StreamIds %u)\n",
 		 dev_name(fwspec->iommu_dev), fwspec->num_ids);
 
+	arm_smmu_remove_master(master);
 	xfree(master);
 
 	/*
@@ -1576,7 +1715,7 @@ static int arm_smmu_remove_device(uint8_t devfn, struct device *dev)
 
 static int arm_smmu_add_device(u8 devfn, struct device *dev)
 {
-	int i, ret;
+	int ret;
 	struct arm_smmu_device *smmu;
 	struct arm_smmu_master *master;
 	struct iommu_fwspec *fwspec;
@@ -1585,7 +1724,6 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
 	if ( dev_is_pci(dev) )
 	{
 		struct pci_dev *pdev = dev_to_pci(dev);
-		int ret;
 				
 		/* Ignore calls for phantom functions */
 		if ( devfn != pdev->devfn )
@@ -1613,26 +1751,11 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
 
 	master->dev = dev;
 	master->smmu = smmu;
-	master->sids = fwspec->ids;
-	master->num_sids = fwspec->num_ids;
 	dev_iommu_priv_set(dev, master);
 
-	/* Check the SIDs are in range of the SMMU and our stream table */
-	for (i = 0; i < master->num_sids; i++) {
-		u32 sid = master->sids[i];
-
-		if (!arm_smmu_sid_in_range(smmu, sid)) {
-			ret = -ERANGE;
-			goto err_free_master;
-		}
-
-		/* Ensure l2 strtab is initialised */
-		if (smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB) {
-			ret = arm_smmu_init_l2_strtab(smmu, sid);
-			if (ret)
-				goto err_free_master;
-		}
-	}
+	ret = arm_smmu_insert_master(smmu, master);
+	if (ret)
+		goto err_free_master;
 
 	/*
 	 * Note that PASID must be enabled before, and disabled after ATS:
@@ -1679,6 +1802,8 @@ static int arm_smmu_add_device(u8 devfn, struct device *dev)
 	return 0;
 
 err_free_master:
+	arm_smmu_disable_pasid(master);
+	arm_smmu_remove_master(master);
 	xfree(master);
 	dev_iommu_priv_set(dev, NULL);
 	return ret;
@@ -1877,6 +2002,9 @@ static int __init arm_smmu_init_structures(struct arm_smmu_device *smmu)
 {
 	int ret;
 
+	mutex_init(&smmu->streams_mutex);
+	smmu->streams = RB_ROOT;
+
 	ret = arm_smmu_init_queues(smmu);
 	if (ret)
 		return ret;
diff --git a/xen/drivers/passthrough/arm/smmu-v3.h b/xen/drivers/passthrough/arm/smmu-v3.h
index 93986886f28d..484483322178 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.h
+++ b/xen/drivers/passthrough/arm/smmu-v3.h
@@ -640,6 +640,15 @@ struct arm_smmu_device {
 	struct tasklet		evtq_irq_tasklet;
 	struct tasklet		priq_irq_tasklet;
 	struct tasklet		combined_irq_tasklet;
+
+	struct rb_root		streams;
+	struct mutex		streams_mutex;
+};
+
+struct arm_smmu_stream {
+	u32							id;
+	struct arm_smmu_master		*master;
+	struct rb_node				node;
 };
 
 /* SMMU private data for each master */
@@ -648,8 +657,8 @@ struct arm_smmu_master {
 	struct device			*dev;
 	struct arm_smmu_domain		*domain;
 	struct list_head		domain_head;
-	u32				*sids;
-	unsigned int			num_sids;
+	struct arm_smmu_stream		*streams;
+	unsigned int				num_streams;
 	bool				ats_enabled;
 };
 
-- 
2.47.3


