Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4A0606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8TFeLwE
Received: from list by lists.xenproject.org with outflank-mailman.1544326.1719612 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgcS-0005WD-VM; Mon, 21 Dec 2026 16:52:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544326.1719612; Mon, 21 Dec 2026 16:52:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgcS-0005W4-Sg; Mon, 21 Dec 2026 16:52:16 +0000
Received: by outflank-mailman (input) for mailman id 1544326;
 Mon, 21 Dec 2026 16:52:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfgcR-0005JO-In
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:52:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgcQ-0017dL-Vc
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:52:14 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b29592d-bab6-0a2a0a5309dd-0a2a4506a728-30
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:52:14 +0100
Received: from [209.85.128.54] (helo=mail-wm1-f54.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b29593e-195a-0a2a45060019-d1558036d06d-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:52:14 +0100
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so40810945e9.2
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 08:52:14 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm198103255e9.2.2026.12.21.08.52.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:52:13 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871934; x=1798476734; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tbg3whNKVFhPEjrD2Fsk2HB6XhyuVWwSyggkDnOMAf8=;
        b=Z8TFeLwEC+QLqHcQeACVqsV13U2/Z3yClKYZahlpM7VDSI3LzMdSs9Jy2fdINprVAs
         VV+Fef3u2csnZhsLuU2dt8Bh+7VBF8XDBuA9KsCvWWftqKTROoNbwOqMh/Ak9i2B3a+P
         lE98Bm2ynlAWdafc/k2phUHZe0Uc36F1mQ8FFYqAayS0efb2pwzFOImSwEHxSIVeXRYy
         nn92QLgrwHne7AdIzoND0DkYKGhN8jWWNqVm0SOoTv1UMV578tQjfbrkgpdQq+gMQP/j
         eyX2bTY3XH58kzvQAnIW4M2cLfgIzh/kTUdUqrNi0JK+MZyXa/KD+3HZNKehR9LhYE7y
         oSiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871934; x=1798476734;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbg3whNKVFhPEjrD2Fsk2HB6XhyuVWwSyggkDnOMAf8=;
        b=mO36P7RNKpuH/+p3HEdn4G22grzj6THjunpAUghU8Yiiy+ScBjfuOgfM7U6/180Wir
         EY240ZDvkF0SvQ2/2m8+swpkaeOWW7aDYCfW9wUE7uYVEF1VSNfzKSLTMHPHMHodvfqf
         ZkUEhluA1rU7gGTgIqUwvjZp2zVNs74/1NoYzWljpDHYW3kqICqQPYR/YkZCsG6+NN0A
         0W4j2jlzEnRptsyG5v6I7aKv68MFkOdC38HZXuBEssVHXRTwqj5/G9W9IiEyXgIQWxL3
         D3HaIVBZq1gNBvW8EU9C3UtHb6vyxCOFLRLjvUSLWq2FHuMLs4cmCCLRjC9dEei1Gui4
         oSfg==
X-Gm-Message-State: AB4q+uGdjpEEi0IYSO0l3xME27GwxDVmS7yMjrF2FHSjW6WWEOIzhTJA
	j7OIeLFMM4YrpgILSB34euGdLFJF9uC93XHDe9yu0QfYBQ4/R/uhgxesJfogXjbB
X-Gm-Gg: AZFdTZcLnbaKNfwOD3J2pcUovWAsBqpmFHn1dEgRJLgdLR91BZk16RTFG/hyw1hJCih
	lsCzyWBvi7AKYu8hnOXkWNVu0fyAEMdBHbHFFwXwbiiPgFlh2YfCYNq9oJn5Qk0b2e6i14QCm9K
	sYNfIwPTMd575E4JdCKKukwytTLU0uWZrqYnYHXbmVUviw56+oxDlIpwDoV0s/mvaGZ4vUbI3h8
	H5W9v1sqgxi//HlayBVuVL+tE8sUy/RyYlyY82RYjvH8lPJnka+cAaA/CExypR2EUzNuUnhQa1j
	+7eEPyJpR8LWG5mcCdfYJkEHs5R1GHCev/AwKMoAXI4gcxCt3YyGnQYECTkTZywpIeoqpzb5fzM
	LTM2hhUVlj1C3Tl1k8RIjNjspPF99jlsFqqaPiXUW7Yir+f3V1d4xZcUADnU6xllbeQcOjYP4OS
	1hlsPQa9en2fJat2Rx5BzHcaVnJ1dfQW4Q5PcT1xfWdX7ISALwtO34Z4TafOLfUy23saUAir+Yu
	OdaoZEO9FdWOOF7ij/IWoFcw4v2Ml2KLIf/Oyv7u9nsJWccZsnDN60L6LtdLKzwxN8q5dNbz1Ii
	XjJDvge5G/jJ5sFHnGxTFvs7jETSPvGCfWKWm3+cg4qouYurZmg0aObUa8E+gbG3YCXKlA0YRg=
	=
X-Received: by 2002:a05:600c:3b0e:b0:4bd:c003:33b8 with SMTP id 5b1f17b1804b1-4bdc00336damr68435805e9.15.1797871934402;
        Mon, 21 Dec 2026 08:52:14 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 2/2] xen/arm: new VGIC: avoid reading GICH_HCR when clearing UIE
Date: Mon, 21 Dec 2026 17:51:55 +0100
Message-ID: <20261221165155.57204-3-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221165155.57204-1-gabi.qs.mail@gmail.com>
References: <20261221165155.57204-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797871934-F440377B-3A689D14/0/0
X-purgate-type: clean
X-purgate-size: 4186
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vgic_v2_fold_lr_state() clears GICH_HCR.UIE on every guest exit with
LRs in use with a read-modify-write of GICH_HCR. UIE is only set by
vgic_flush_lr_state() when there are more pending interrupts than LRs,
so most of the time it is already clear and the access is wasted.

Track in struct vgic_cpu whether the last flush set UIE, and only clear
it in that case. To avoid the read-modify-write, add a write_hcr() hook
that writes GICH_HCR directly. The new VGIC only uses the EN and UIE
bits, and EN is always set when the fold runs, so clearing UIE means
writing GICH_HCR_EN.

Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/gic-v2.c               | 6 ++++++
 xen/arch/arm/include/asm/gic.h      | 2 ++
 xen/arch/arm/include/asm/new_vgic.h | 2 ++
 xen/arch/arm/vgic/vgic-v2.c         | 3 ++-
 xen/arch/arm/vgic/vgic.c            | 5 +++++
 5 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/xen/arch/arm/gic-v2.c b/xen/arch/arm/gic-v2.c
index 5b2bd00..3070de9 100644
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
@@ -1582,6 +1587,7 @@ static const struct gic_hw_operations gicv2_ops = {
     .read_lr             = gicv2_read_lr,
     .write_lr            = gicv2_write_lr,
     .read_elrsr          = gicv2_read_elrsr,
+    .write_hcr           = gicv2_write_hcr,
     .read_vmcr_priority  = gicv2_read_vmcr_priority,
     .read_apr            = gicv2_read_apr,
     .read_pending_state  = gicv2_read_pending_state,
diff --git a/xen/arch/arm/include/asm/gic.h b/xen/arch/arm/include/asm/gic.h
index 258155d..d2b98e9 100644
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
index ef72707..d41c7b2 100644
--- a/xen/arch/arm/include/asm/new_vgic.h
+++ b/xen/arch/arm/include/asm/new_vgic.h
@@ -164,6 +164,8 @@ struct vgic_cpu {
 
     uint16_t lr_intid[VGIC_V2_MAX_LRS];
 
+    bool underflow;
+
     /*
      * List of IRQs that this VCPU should consider because they are either
      * Active or Pending (hence the name; AP list), or because they recently
diff --git a/xen/arch/arm/vgic/vgic-v2.c b/xen/arch/arm/vgic/vgic-v2.c
index 7582293..706c7a0 100644
--- a/xen/arch/arm/vgic/vgic-v2.c
+++ b/xen/arch/arm/vgic/vgic-v2.c
@@ -70,7 +70,8 @@ void vgic_v2_fold_lr_state(struct vcpu *vcpu)
     if ( !used_lrs )    /* No LRs used, so nothing to sync back here. */
         return;
 
-    gic_hw_ops->update_hcr_status(GICH_HCR_UIE, false);
+    if ( vgic_cpu->underflow )
+        gic_hw_ops->write_hcr(GICH_HCR_EN);
 
     if ( used_lrs >= 2 )
         elsr = gic_hw_ops->read_elrsr();
diff --git a/xen/arch/arm/vgic/vgic.c b/xen/arch/arm/vgic/vgic.c
index 663fa16..90347f8 100644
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
2.56.1


