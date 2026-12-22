Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC4E606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0zSuOuj
Received: from list by lists.xenproject.org with outflank-mailman.1545597.1720593 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8me-0005ju-Gm; Tue, 22 Dec 2026 22:56:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545597.1720593; Tue, 22 Dec 2026 22:56:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8me-0005jn-Dc; Tue, 22 Dec 2026 22:56:40 +0000
Received: by outflank-mailman (input) for mailman id 1545597;
 Tue, 22 Dec 2026 22:56:39 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg8md-0005je-8U
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:56:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg8ma-008fPl-Ru
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:56:36 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2affdd-e002-0a2a0a5209dd-0a2a45049c2a-22
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:56:36 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0023-b57f-0a2a45040019-ac6904fe93e0-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:56:36 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E31CC601E3;
 Tue, 22 Dec 2026 22:56:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBB91F000D9;
 Tue, 22 Dec 2026 22:56:33 +0000 (UTC)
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
	s=k20260515; t=1797980194;
	bh=fFhrSobVotjjarSwHebM8fzRV8U+Cu1TwdPFXD/UInw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=I0zSuOujxqmls25EH+Y8RvY2gymxt3LoL2JgYAtYuXa8mB+FK3aR9wmCoNULffdRb
	 8K9/H+i6hwbJJ88eBsN0/DpAllM9s357ILpzlg/mXH8oqXslfP18XhSy/jbaCuJH0N
	 8F4ekDo/3pDfPdH9QJyLxkNeGRu9lscwd/dPB47xh800z0mf0jtofpdx9h+ErsS3CR
	 2O84JEcAOkSIj4G5mWVxTexpzfoUPZb+pWp1VlGwKNSf1hv1H/9p/rVNsGJkKRL73R
	 cY5hKKCrNsAhv+/4aGmZdkdYYvq4CEwe1Yrli0XTsGO2D3swpGBXgVRaRvk2BlKhjS
	 gSO1+LbvWykpA==
Date: Tue, 22 Dec 2026 14:56:31 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/2] xen/arm: new VGIC: avoid reading GICH_HCR when
 clearing UIE
In-Reply-To: <20261221165155.57204-3-gabi.qs.mail@gmail.com>
Message-ID: <844f4f06-739d-b575-3610-0cdbfd9c0f44@kernel.org>
References: <20261221165155.57204-1-gabi.qs.mail@gmail.com> <20261221165155.57204-3-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1935261193-1797980194=:287239"
X-purgate-ID: tlsNG-ebf023/1797980196-C36C2B50-B08BD4B5/0/0
X-purgate-type: clean
X-purgate-size: 9896
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1935261193-1797980194=:287239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Mon, 21 Dec 2026, Gabriel Quintáns Souto wrote:
> vgic_v2_fold_lr_state() clears GICH_HCR.UIE on every guest exit with
> LRs in use with a read-modify-write of GICH_HCR. UIE is only set by
> vgic_flush_lr_state() when there are more pending interrupts than LRs,
> so most of the time it is already clear and the access is wasted.
> 
> Track in struct vgic_cpu whether the last flush set UIE, and only clear
> it in that case. To avoid the read-modify-write, add a write_hcr() hook
> that writes GICH_HCR directly. The new VGIC only uses the EN and UIE
> bits, and EN is always set when the fold runs, so clearing UIE means
> writing GICH_HCR_EN.
> 
> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
> ---
>  xen/arch/arm/gic-v2.c               | 6 ++++++
>  xen/arch/arm/include/asm/gic.h      | 2 ++
>  xen/arch/arm/include/asm/new_vgic.h | 2 ++
>  xen/arch/arm/vgic/vgic-v2.c         | 3 ++-
>  xen/arch/arm/vgic/vgic.c            | 5 +++++
>  5 files changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/gic-v2.c b/xen/arch/arm/gic-v2.c
> index 5b2bd00..3070de9 100644
> --- a/xen/arch/arm/gic-v2.c
> +++ b/xen/arch/arm/gic-v2.c
> @@ -586,6 +586,11 @@ static uint64_t gicv2_read_elrsr(void)
>      return elrsr;
>  }
>  
> +static void gicv2_write_hcr(uint32_t hcr)
> +{
> +    writel_gich(hcr, GICH_HCR);
> +}
> +
>  static void gicv2_hcr_status(uint32_t flag, bool status)
>  {
>      uint32_t hcr = readl_gich(GICH_HCR);
> @@ -1582,6 +1587,7 @@ static const struct gic_hw_operations gicv2_ops = {
>      .read_lr             = gicv2_read_lr,
>      .write_lr            = gicv2_write_lr,
>      .read_elrsr          = gicv2_read_elrsr,
> +    .write_hcr           = gicv2_write_hcr,
>      .read_vmcr_priority  = gicv2_read_vmcr_priority,
>      .read_apr            = gicv2_read_apr,
>      .read_pending_state  = gicv2_read_pending_state,
> diff --git a/xen/arch/arm/include/asm/gic.h b/xen/arch/arm/include/asm/gic.h
> index 258155d..d2b98e9 100644
> --- a/xen/arch/arm/include/asm/gic.h
> +++ b/xen/arch/arm/include/asm/gic.h
> @@ -447,6 +447,8 @@ struct gic_hw_operations {
>      void (*write_lr)(int lr, const struct gic_lr *lr_reg);
>      /* Read ELRSR registers */
>      uint64_t (*read_elrsr)(void);
> +    /* Write directly to the HCR register */
> +    void (*write_hcr)(uint32_t hcr);
>      /* Read VMCR priority */
>      unsigned int (*read_vmcr_priority)(void);
>      /* Read APRn register */
> diff --git a/xen/arch/arm/include/asm/new_vgic.h b/xen/arch/arm/include/asm/new_vgic.h
> index ef72707..d41c7b2 100644
> --- a/xen/arch/arm/include/asm/new_vgic.h
> +++ b/xen/arch/arm/include/asm/new_vgic.h
> @@ -164,6 +164,8 @@ struct vgic_cpu {
>  
>      uint16_t lr_intid[VGIC_V2_MAX_LRS];
>  
> +    bool underflow;

Please add a comment, e.g.:

    /* Set when the last vgic_flush_lr_state() set GICH_HCR.UIE. */


>      /*
>       * List of IRQs that this VCPU should consider because they are either
>       * Active or Pending (hence the name; AP list), or because they recently
> diff --git a/xen/arch/arm/vgic/vgic-v2.c b/xen/arch/arm/vgic/vgic-v2.c
> index 7582293..706c7a0 100644
> --- a/xen/arch/arm/vgic/vgic-v2.c
> +++ b/xen/arch/arm/vgic/vgic-v2.c
> @@ -70,7 +70,8 @@ void vgic_v2_fold_lr_state(struct vcpu *vcpu)
>      if ( !used_lrs )    /* No LRs used, so nothing to sync back here. */
>          return;
>  
> -    gic_hw_ops->update_hcr_status(GICH_HCR_UIE, false);
> +    if ( vgic_cpu->underflow )
> +        gic_hw_ops->write_hcr(GICH_HCR_EN);

The end of vgic_v2_fold_lr_state(), which this patch does not touch,
still does a read-modify-write of GICH_HCR:

  gic_hw_ops->update_hcr_status(GICH_HCR_EN, false);
  
I think that also needs fix that too:

@@ -174,7 +175,8 @@ void vgic_v2_fold_lr_state(struct vcpu *vcpu)
         vgic_put_irq(vcpu->domain, irq);
     }
 
-    gic_hw_ops->update_hcr_status(GICH_HCR_EN, false);
+    /* UIE is clear at this point, so this only clears EN. */
+    gic_hw_ops->write_hcr(0);
     vgic_cpu->used_lrs = 0;
 }
 

Here is the full patch below.

---
xen/arm: new VGIC: avoid reading GICH_HCR when folding LRs

From: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>

vgic_v2_fold_lr_state() does two read-modify-writes of GICH_HCR on
every guest exit with LRs in use: one at the start to clear UIE and
one at the end to clear EN. UIE is only set by vgic_flush_lr_state()
when there are more pending interrupts than LRs, so most of the time
it is already clear and the first access is wasted.

Track in struct vgic_cpu whether the last flush set UIE, and only clear
it in that case. To avoid the read-modify-writes, add a write_hcr() hook
that writes GICH_HCR directly. The new VGIC only uses the EN and UIE
bits. EN is always set when the fold runs, so clearing UIE means
writing GICH_HCR_EN. UIE is clear by the end of the fold, so clearing
EN there means writing 0. The two writes are not merged into one at
the end, as the fold can run with interrupts unmasked and the
maintenance interrupt would keep firing while UIE is set.

Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
[stefano: clear EN with write_hcr(0) at the end of vgic_v2_fold_lr_state,
 add in-code comment, update the commit message]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/20261221165155.57204-3-gabi.qs.mail@gmail.com
---
 xen/arch/arm/gic-v2.c               | 6 ++++++
 xen/arch/arm/include/asm/gic.h      | 2 ++
 xen/arch/arm/include/asm/new_vgic.h | 3 +++
 xen/arch/arm/vgic/vgic-v2.c         | 6 ++++--
 xen/arch/arm/vgic/vgic.c            | 5 +++++
 5 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/xen/arch/arm/gic-v2.c b/xen/arch/arm/gic-v2.c
index 3729b5638c41..015d2b0a3467 100644
--- a/xen/arch/arm/gic-v2.c
+++ b/xen/arch/arm/gic-v2.c
@@ -586,6 +586,11 @@ static uint64_t gicv2_read_elrsr(void)
     return elrsr;
 }
 
+static void gicv2_write_hcr(uint32_t hcr)
+{
+    writel_gich(hcr, GICH_HCR);
+}
+
 static void gicv2_hcr_status(uint32_t flag, bool status)
 {
     uint32_t hcr = readl_gich(GICH_HCR);
@@ -1584,6 +1589,7 @@ static const struct gic_hw_operations gicv2_ops = {
     .read_lr             = gicv2_read_lr,
     .write_lr            = gicv2_write_lr,
     .read_elrsr          = gicv2_read_elrsr,
+    .write_hcr           = gicv2_write_hcr,
     .read_vmcr_priority  = gicv2_read_vmcr_priority,
     .read_apr            = gicv2_read_apr,
     .read_pending_state  = gicv2_read_pending_state,
diff --git a/xen/arch/arm/include/asm/gic.h b/xen/arch/arm/include/asm/gic.h
index 258155d12336..d2b98e993d75 100644
--- a/xen/arch/arm/include/asm/gic.h
+++ b/xen/arch/arm/include/asm/gic.h
@@ -447,6 +447,8 @@ struct gic_hw_operations {
     void (*write_lr)(int lr, const struct gic_lr *lr_reg);
     /* Read ELRSR registers */
     uint64_t (*read_elrsr)(void);
+    /* Write directly to the HCR register */
+    void (*write_hcr)(uint32_t hcr);
     /* Read VMCR priority */
     unsigned int (*read_vmcr_priority)(void);
     /* Read APRn register */
diff --git a/xen/arch/arm/include/asm/new_vgic.h b/xen/arch/arm/include/asm/new_vgic.h
index ef7270718cac..72e9e7eb16a1 100644
--- a/xen/arch/arm/include/asm/new_vgic.h
+++ b/xen/arch/arm/include/asm/new_vgic.h
@@ -164,6 +164,9 @@ struct vgic_cpu {
 
     uint16_t lr_intid[VGIC_V2_MAX_LRS];
 
+    /* Set when the last vgic_flush_lr_state() set GICH_HCR.UIE. */
+    bool underflow;
+
     /*
      * List of IRQs that this VCPU should consider because they are either
      * Active or Pending (hence the name; AP list), or because they recently
diff --git a/xen/arch/arm/vgic/vgic-v2.c b/xen/arch/arm/vgic/vgic-v2.c
index cf2163dc3add..47b265e49eec 100644
--- a/xen/arch/arm/vgic/vgic-v2.c
+++ b/xen/arch/arm/vgic/vgic-v2.c
@@ -70,7 +70,8 @@ void vgic_v2_fold_lr_state(struct vcpu *vcpu)
     if ( !used_lrs )    /* No LRs used, so nothing to sync back here. */
         return;
 
-    gic_hw_ops->update_hcr_status(GICH_HCR_UIE, false);
+    if ( vgic_cpu->underflow )
+        gic_hw_ops->write_hcr(GICH_HCR_EN);
 
     /* For one LR, ELRSR saves an access if it is empty, costs one if not. */
     if ( used_lrs >= 2 )
@@ -174,7 +175,8 @@ void vgic_v2_fold_lr_state(struct vcpu *vcpu)
         vgic_put_irq(vcpu->domain, irq);
     }
 
-    gic_hw_ops->update_hcr_status(GICH_HCR_EN, false);
+    /* UIE is clear at this point, so this only clears EN. */
+    gic_hw_ops->write_hcr(0);
     vgic_cpu->used_lrs = 0;
 }
 
diff --git a/xen/arch/arm/vgic/vgic.c b/xen/arch/arm/vgic/vgic.c
index 4b68588b68dd..49280f2c34a0 100644
--- a/xen/arch/arm/vgic/vgic.c
+++ b/xen/arch/arm/vgic/vgic.c
@@ -563,6 +563,8 @@ static void vgic_flush_lr_state(struct vcpu *vcpu)
 
     ASSERT(spin_is_locked(&vgic_cpu->ap_list_lock));
 
+    vgic_cpu->underflow = false;
+
     if ( compute_ap_list_depth(vcpu) > gic_get_nr_lrs() )
         vgic_sort_ap_list(vcpu);
 
@@ -578,7 +580,10 @@ static void vgic_flush_lr_state(struct vcpu *vcpu)
         if ( count == gic_get_nr_lrs() )
         {
             if ( !list_is_last(&irq->ap_list, &vgic_cpu->ap_list_head) )
+            {
+                vgic_cpu->underflow = true;
                 vgic_set_underflow(vcpu);
+            }
             break;
         }
     }
-- 
2.47.3

--8323329-1935261193-1797980194=:287239--

