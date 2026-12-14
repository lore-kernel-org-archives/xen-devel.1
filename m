Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F23606A327
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpAA58AU
Received: from list by lists.xenproject.org with outflank-mailman.1529218.1712169 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcw3y-000299-7S; Mon, 14 Dec 2026 02:45:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529218.1712169; Mon, 14 Dec 2026 02:45:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcw3y-000292-4L; Mon, 14 Dec 2026 02:45:18 +0000
Received: by outflank-mailman (input) for mailman id 1529218;
 Mon, 14 Dec 2026 02:45:17 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcw3w-00028v-Rk
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 02:45:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcw3w-00DFuh-4v
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 03:45:16 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f57ba-bab6-0a2a0a5309dd-0a2a4502ac88-32
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:45:16 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1f583a-4900-0a2a45020019-ac6904fed90e-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:45:15 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D922760F75;
 Mon, 14 Dec 2026 02:45:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E2F1F00936;
 Mon, 14 Dec 2026 02:45:12 +0000 (UTC)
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
	s=k20260515; t=1797216313;
	bh=nEJb0Z5M7zd2m3BpI/Wy1U/mCYRVpgYfUMAwYMixjCs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=DpAA58AU8VeDIMU6fU+Udreftpe5jTULjaCYf67o5S0ddTaW49fIkEjGxC+2dVI1y
	 fub1S3lfP0ft0QHxtH8fOEq04FM/mX5B4ezVyQnYSAujKKa0fYw3XlwLQqBscJrfmV
	 2Jpfx7qyzcGkCfi3tCjes+8AYHfr9ynQ/x0cQbTIgB/yUM3jNnn+/XzUUBrcJRL16Q
	 DANzDN9EK+CRfehVu96Zzu0IFGtVYWK6a4M1MGZ3Ro0Lq1B+qQ1qsmiVYxivURiIsp
	 6SPSLClX665xMP5Lwx1ac3KGZwn8K3SzCmyxaBw00CJlkySfM3Y1S+9QAud0UKhn/x
	 b0kz8trI3YaKA==
Date: Sun, 13 Dec 2026 18:45:11 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Milan Djokic <milan_djokic@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v5 17/22] xen/arm: vsmmuv3: Add support to send stage-1
 event to guest
In-Reply-To: <d2bef93f0883984523de1d7811b764e65a78c7de.1793726692.git.milan_djokic@epam.com>
Message-ID: <aaca2856-e349-a390-4600-7d180d0662c2@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com> <d2bef93f0883984523de1d7811b764e65a78c7de.1793726692.git.milan_djokic@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797216316-F29966C6-2896A6E2/0/0
X-purgate-type: clean
X-purgate-size: 13297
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
> Stage-1 translation is handled by guest, therefore stage-1 fault has to
> be forwarded to guest.
> 
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/drivers/passthrough/arm/smmu-v3.c  | 45 ++++++++++++++++++++++++--
>  xen/drivers/passthrough/arm/vsmmu-v3.c | 44 +++++++++++++++++++++++++
>  xen/drivers/passthrough/arm/vsmmu-v3.h |  8 +++++
>  3 files changed, 95 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
> index 4f95b5206e..f213b3de12 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.c
> +++ b/xen/drivers/passthrough/arm/smmu-v3.c
> @@ -871,7 +871,6 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_device *smmu, u32 sid)
>  	return 0;
>  }
>  
> -__maybe_unused
>  static struct arm_smmu_master *
>  arm_smmu_find_master(struct arm_smmu_device *smmu, u32 sid)
>  {
> @@ -892,10 +891,48 @@ arm_smmu_find_master(struct arm_smmu_device *smmu, u32 sid)
>  	return NULL;
>  }
>  
> +static int arm_smmu_handle_evt(struct arm_smmu_device *smmu, u64 *evt)
> +{
> +	int ret = 0;
> +	struct arm_smmu_master *master;
> +	u32 sid = FIELD_GET(EVTQ_0_SID, evt[0]);
> +
> +	switch (FIELD_GET(EVTQ_0_ID, evt[0])) {
> +	case EVT_ID_TRANSLATION_FAULT:
> +		break;
> +	case EVT_ID_ADDR_SIZE_FAULT:
> +		break;
> +	case EVT_ID_ACCESS_FAULT:
> +		break;
> +	case EVT_ID_PERMISSION_FAULT:
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	/* Stage-2 event */
> +	if (evt[1] & EVTQ_1_S2)
> +		return -EFAULT;
> +
> +	mutex_lock(&smmu->streams_mutex);
> +	master = arm_smmu_find_master(smmu, sid);
> +	if (!master) {
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +
> +	if (master->domain)
> +		ret = arm_vsmmu_handle_evt(master->domain->d, smmu->dev, evt);
> +

streams_mutex doesn't protect master->domain. arm_smmu_detach_dev()
clears it holding only xen_domain->lock.

Also, taking streams_mutex inside arm_smmu_detach_dev() would
deadlock. The event path takes the p2m lock under streams_mutex (to
write the guest's event queue), p2m updates take xen_domain->lock to
flush the IOTLB, and detach runs under xen_domain->lock.

I think the fix is for arm_smmu_assign_dev() and arm_smmu_deassign_dev()
to take streams_mutex before xen_domain->lock. arm_smmu_detach_dev()
could ASSERT that it is held.

Also, when master->domain is NULL this returns 0, so the event is
dropped instead of logged as before. An error should be returned.


> +out_unlock:
> +	mutex_unlock(&smmu->streams_mutex);
> +	return ret;
> +}
> +
>  /* IRQ and event handlers */
>  static void arm_smmu_evtq_tasklet(void *dev)
>  {
> -	int i;
> +	int i, ret;
>  	struct arm_smmu_device *smmu = dev;
>  	struct arm_smmu_queue *q = &smmu->evtq.q;
>  	struct arm_smmu_ll_queue *llq = &q->llq;
> @@ -905,6 +942,10 @@ static void arm_smmu_evtq_tasklet(void *dev)
>  		while (!queue_remove_raw(q, evt)) {
>  			u8 id = FIELD_GET(EVTQ_0_ID, evt[0]);
>  
> +			ret = arm_smmu_handle_evt(smmu, evt);
> +			if (!ret)
> +				continue;
> +
>  			dev_info(smmu->dev, "event 0x%02x received:\n", id);
>  			for (i = 0; i < ARRAY_SIZE(evt); ++i)
>  				dev_info(smmu->dev, "\t0x%016llx\n",
> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
> index 17e83dcb1a..24588affe9 100644
> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
> @@ -347,6 +347,49 @@ static void arm_vsmmu_send_event(struct virt_smmu *smmu,
>      return;
>  }
>  
> +static struct virt_smmu *vsmmuv3_find_by_addr(struct domain *d, paddr_t paddr)
> +{
> +    struct virt_smmu *smmu;
> +
> +    list_for_each_entry( smmu, &d->arch.viommu_list, viommu_list )
> +    {
> +        if ( smmu->addr == paddr )
> +            return smmu;
> +    }
> +
> +    return NULL;
> +}
> +
> +int arm_vsmmu_handle_evt(struct domain *d, struct device *dev, uint64_t *evt)
> +{
> +    int ret;
> +    struct virt_smmu *smmu;
> +
> +    if ( domain_use_host_layout(d) )
> +    {
> +        paddr_t paddr;
> +        /* Base address */
> +        ret = dt_device_get_address(dev_to_dt(dev), 0, &paddr, NULL);
> +        if ( ret )
> +            return -EINVAL;
> +
> +        smmu = vsmmuv3_find_by_addr(d, paddr);
> +        if ( !smmu )
> +            return -ENODEV;
> +    }
> +    else
> +    {
> +        smmu = list_entry(d->arch.viommu_list.next,
> +                          struct virt_smmu, viommu_list);
> +    }

This assumes the domain has a vIOMMU, but the S2 check in the caller
doesn't guarantee it. So any guest with a passethrough device and no
vIOMMU can make Xen walk an uninitialised viommu_list and crash.



> +    ret = arm_vsmmu_write_evtq(smmu, evt);
> +    if ( ret )
> +        arm_vsmmu_set_gerror(smmu, GERROR_EVTQ_ABT_ERR);
> +
> +    return 0;
> +}
> +
>  static int arm_vsmmu_find_ste(struct virt_smmu *smmu, uint32_t sid,
>                                uint64_t *ste)
>  {
> @@ -1142,6 +1185,7 @@ static int vsmmuv3_init_single(struct domain *d, paddr_t addr,
>      smmu->d = d;
>      smmu->features = features;
>      smmu->virq = virq;
> +    smmu->addr = addr;

this is now not necessary if we do it earlier in the series


>      smmu->cmdq.ent_size = CMDQ_ENT_DWORDS * DWORDS_BYTES;
>      smmu->evtq.ent_size = EVTQ_ENT_DWORDS * DWORDS_BYTES;
>  

I made the changes I suggested here.

---

xen/arm: vsmmuv3: Add support to send stage-1 event to guest

From: Rahul Singh <rahul.singh@arm.com>

Stage-1 translation is handled by guest, therefore stage-1 fault has to
be forwarded to guest.

Signed-off-by: Rahul Singh <rahul.singh@arm.com>
Signed-off-by: Milan Djokic <milan_djokic@epam.com>
[stefano: take streams_mutex in arm_smmu_assign_dev() and
 arm_smmu_deassign_dev(), before xen_domain->lock, so the event handler
 can't use a domain that is being detached or destroyed. Don't forward
 events to a domain without a vIOMMU. Keep logging events for a device
 that has no domain]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/d2bef93f0883984523de1d7811b764e65a78c7de.1793726692.git.milan_djokic@epam.com
---
 xen/drivers/passthrough/arm/smmu-v3.c  | 67 +++++++++++++++++++++++++-
 xen/drivers/passthrough/arm/vsmmu-v3.c | 52 ++++++++++++++++++++
 xen/drivers/passthrough/arm/vsmmu-v3.h |  8 +++
 3 files changed, 125 insertions(+), 2 deletions(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index ffa3a4ca2646..c36951324fc5 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -881,7 +881,6 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_device *smmu, u32 sid)
 	return 0;
 }
 
-__maybe_unused
 static struct arm_smmu_master *
 arm_smmu_find_master(struct arm_smmu_device *smmu, u32 sid)
 {
@@ -902,10 +901,50 @@ arm_smmu_find_master(struct arm_smmu_device *smmu, u32 sid)
 	return NULL;
 }
 
+static int arm_smmu_handle_evt(struct arm_smmu_device *smmu, u64 *evt)
+{
+	int ret = 0;
+	struct arm_smmu_master *master;
+	u32 sid = FIELD_GET(EVTQ_0_SID, evt[0]);
+
+	switch (FIELD_GET(EVTQ_0_ID, evt[0])) {
+	case EVT_ID_TRANSLATION_FAULT:
+		break;
+	case EVT_ID_ADDR_SIZE_FAULT:
+		break;
+	case EVT_ID_ACCESS_FAULT:
+		break;
+	case EVT_ID_PERMISSION_FAULT:
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	/* Stage-2 event */
+	if (evt[1] & EVTQ_1_S2)
+		return -EFAULT;
+
+	mutex_lock(&smmu->streams_mutex);
+	master = arm_smmu_find_master(smmu, sid);
+	if (!master) {
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+
+	if (master->domain)
+		ret = arm_vsmmu_handle_evt(master->domain->d, smmu->dev, evt);
+	else
+		ret = -ENODEV;
+
+out_unlock:
+	mutex_unlock(&smmu->streams_mutex);
+	return ret;
+}
+
 /* IRQ and event handlers */
 static void arm_smmu_evtq_tasklet(void *dev)
 {
-	int i;
+	int i, ret;
 	struct arm_smmu_device *smmu = dev;
 	struct arm_smmu_queue *q = &smmu->evtq.q;
 	struct arm_smmu_ll_queue *llq = &q->llq;
@@ -915,6 +954,10 @@ static void arm_smmu_evtq_tasklet(void *dev)
 		while (!queue_remove_raw(q, evt)) {
 			u8 id = FIELD_GET(EVTQ_0_ID, evt[0]);
 
+			ret = arm_smmu_handle_evt(smmu, evt);
+			if (!ret)
+				continue;
+
 			dev_info(smmu->dev, "event 0x%02x received:\n", id);
 			for (i = 0; i < ARRAY_SIZE(evt); ++i)
 				dev_info(smmu->dev, "\t0x%016llx\n",
@@ -1587,11 +1630,18 @@ static inline void __maybe_unused
 arm_smmu_disable_pasid(struct arm_smmu_master *master) { }
 #endif /* CONFIG_PCI_ATS */
 
+/*
+ * The caller holds master->smmu->streams_mutex: arm_smmu_handle_evt() uses
+ * master->domain under it, so once it is released no event handler still
+ * uses the old domain or its vIOMMU.
+ */
 static void arm_smmu_detach_dev(struct arm_smmu_master *master)
 {
 	unsigned long flags;
 	struct arm_smmu_domain *smmu_domain = master->domain;
 
+	ASSERT(spin_is_locked(&master->smmu->streams_mutex));
+
 	if (!smmu_domain)
 		return;
 
@@ -3281,6 +3331,15 @@ static int arm_smmu_assign_dev(struct domain *d, u8 devfn,
 			return ret;
 	}
 
+	if (!master)
+		return -ENODEV;
+
+	/*
+	 * streams_mutex before xen_domain->lock: the event handler holds
+	 * streams_mutex while it takes the p2m lock, and p2m updates take
+	 * xen_domain->lock to flush the IOTLB.
+	 */
+	mutex_lock(&master->smmu->streams_mutex);
 	spin_lock(&xen_domain->lock);
 
 	/*
@@ -3311,6 +3370,7 @@ static int arm_smmu_assign_dev(struct domain *d, u8 devfn,
 
 out:
 	spin_unlock(&xen_domain->lock);
+	mutex_unlock(&master->smmu->streams_mutex);
 	return ret;
 }
 
@@ -3341,6 +3401,8 @@ static int arm_smmu_deassign_dev(struct domain *d, uint8_t devfn, struct device
 		return -ESRCH;
 	}
 
+	/* Same lock order as arm_smmu_assign_dev(). */
+	mutex_lock(&master->smmu->streams_mutex);
 	spin_lock(&xen_domain->lock);
 
 	arm_smmu_detach_dev(master);
@@ -3350,6 +3412,7 @@ static int arm_smmu_deassign_dev(struct domain *d, uint8_t devfn, struct device
 		arm_smmu_destroy_iommu_domain(io_domain);
 
 	spin_unlock(&xen_domain->lock);
+	mutex_unlock(&master->smmu->streams_mutex);
 
 	return 0;
 }
diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
index 3ee0300bae78..861980b8c6c6 100644
--- a/xen/drivers/passthrough/arm/vsmmu-v3.c
+++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
@@ -375,6 +375,58 @@ static void arm_vsmmu_send_event(struct virt_smmu *smmu,
     return;
 }
 
+static struct virt_smmu *vsmmuv3_find_by_addr(struct domain *d, paddr_t paddr)
+{
+    struct virt_smmu *smmu;
+
+    list_for_each_entry( smmu, &d->arch.viommu_list, viommu_list )
+    {
+        if ( smmu->addr == paddr )
+            return smmu;
+    }
+
+    return NULL;
+}
+
+int arm_vsmmu_handle_evt(struct domain *d, struct device *dev, uint64_t *evt)
+{
+    int ret;
+    struct virt_smmu *smmu;
+
+    /*
+     * A stage-1 event can come from a domain without a vIOMMU: with stage 1
+     * bypassed, an input address above the IAS raises F_ADDR_SIZE marked as
+     * stage 1. Let the caller log it.
+     */
+    if ( list_head_is_null(&d->arch.viommu_list) ||
+         list_empty(&d->arch.viommu_list) )
+        return -ENODEV;
+
+    if ( domain_use_host_layout(d) )
+    {
+        paddr_t paddr;
+        /* Base address */
+        ret = dt_device_get_address(dev_to_dt(dev), 0, &paddr, NULL);
+        if ( ret )
+            return -EINVAL;
+
+        smmu = vsmmuv3_find_by_addr(d, paddr);
+        if ( !smmu )
+            return -ENODEV;
+    }
+    else
+    {
+        smmu = list_entry(d->arch.viommu_list.next,
+                          struct virt_smmu, viommu_list);
+    }
+
+    ret = arm_vsmmu_write_evtq(smmu, evt);
+    if ( ret )
+        arm_vsmmu_set_gerror(smmu, GERROR_EVTQ_ABT_ERR);
+
+    return 0;
+}
+
 static int arm_vsmmu_find_ste(struct virt_smmu *smmu, uint32_t sid,
                               uint64_t *ste)
 {
diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.h b/xen/drivers/passthrough/arm/vsmmu-v3.h
index 39b63365280c..3a64e5915314 100644
--- a/xen/drivers/passthrough/arm/vsmmu-v3.h
+++ b/xen/drivers/passthrough/arm/vsmmu-v3.h
@@ -10,6 +10,8 @@ struct arm_smmu_device;
 
 void vsmmuv3_set_type(const struct arm_smmu_device *smmu);
 
+int arm_vsmmu_handle_evt(struct domain *d, struct device *dev, uint64_t *evt);
+
 #else
 
 static inline void __init vsmmuv3_set_type(const struct arm_smmu_device *smmu)
@@ -17,6 +19,12 @@ static inline void __init vsmmuv3_set_type(const struct arm_smmu_device *smmu)
     return;
 }
 
+static inline int arm_vsmmu_handle_evt(struct domain *d,
+                                       struct device *dev, uint64_t *evt)
+{
+    return -EINVAL;
+}
+
 #endif /* CONFIG_VIRTUAL_ARM_SMMU_V3 */
 
 #endif /* __ARCH_ARM_VSMMU_V3_H__ */
-- 
2.47.3


