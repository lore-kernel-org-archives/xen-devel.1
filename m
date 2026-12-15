Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878F5606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=czXI+ow5
Received: from list by lists.xenproject.org with outflank-mailman.1532906.1715064 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdWLM-0007NM-Fu; Tue, 15 Dec 2026 17:29:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532906.1715064; Tue, 15 Dec 2026 17:29:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdWLM-0007ND-C8; Tue, 15 Dec 2026 17:29:40 +0000
Received: by outflank-mailman (input) for mailman id 1532906;
 Tue, 15 Dec 2026 17:29:39 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27ac0a064000ea6e@swg.vates.tech>)
 id 1xdWLL-0007Lm-2o
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 17:29:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdWLK-007Bc4-85
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 18:29:38 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27ac0a064000ea6e@swg.vates.tech>)
 id 6b217901-e002-0a2a0a5209dd-0a2a4508c9e0-4
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 18:29:37 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27ac0a064000ea6e@swg.vates.tech>)
 id 6b217900-f659-0a2a45080019-b9ff1c23ac6b-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 18:29:37 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27ac0a064000ea6e.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 15 Dec 2026 17:29:34 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 22E4E9208ED;
 Tue, 15 Dec 2026 17:29:33 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=z3gSQdE+WECk4k/dnyVNxA6fA+RZpRQzY1LkKPoYDNY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=czXI+ow5IzZTfNtl9zlqF0PgPQz8YUVwV0QB28I0RAUznusFDxKOoHO3vHT2K7tAHrn0H0qF0
 7JYsYfIO0uhxCEki0d14pbttaPimaOw/ZUw+jegkRCkf3voaILX01Y2NPbwgSupIO+Qe4S7xpWp
 1+66iVUJzwiWO2MvzSHwztXioVVkoi3WywGrZnnip6rPFvz2FsTNd6HZL2TcvDu1YhDlLiobyB3
 enbOOEABTej9vfP1bN5Rwy6HTESr1l5TeeK5ERH7OB+V9I+asvwOMnS5cC1JNqYT4P/aG1hACLd
 9I2m0+4nCsjdZ111APt0//apUryHk1SkiCp4XT9D6p5w==
X-Zone-Loop: 7c837a4d9e3e1933b58820da1fb6058727621de270d7
x-campaign-type: default
x-transaction-id: 89bc0d99-3a58-42d2-bd99-4c999ee6c9bb
x-swg-uid: 01-247cd989-83dd-4ee5-a29d-c64753d5773d
X-Mailer: Sweego
Message-ID:
 <1797355774.8631fc262581453bbf619ec5b2062170.1a27ac0a064000ea6e@vates.tech>
x-swg-bid: 1797355774.8631fc262581453bbf619ec5b2062170.1a27ac0a064000ea6e
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Date: Tue, 15 Dec 2026 18:29:23 +0100
Subject: [PATCH v2] xen/riscv: check IMSIC DT properties against the
 binding limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOyw6CMBBFf8V07RhaBIwr/8OwaMsAY2JLOoVoC
 P9ui3Ht8szj3rMKxkDI4npYRcCFmLxLoI4HYUftBgTqEgtVqFqq4gw9vcDPEXwPxs+uA3oyWeg
 iTMFPUFZ1oVVRVbWRIoVMAdPHXnBvv8yzeaCNOTVfGM0IJmhnxzziqAdyQ96MxNGH9+62yJzw0
 2j+aSwSJJTSSnupmrK35W3REfkUMbW027Z9ALqMFS35AAAA
X-Change-ID: 20261204-fix-out-of-bound-imsic-dt-prop-3560a20556b1
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355767; l=8928;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=gzbdmYgQbAFUnoV25vKmLuC3BN9mL/9WdzSzAS2nlSU=;
 b=89bEvUhPyLpFZ5GR5yRWBpkbvSv9bamloGjXsnCvkJoKvEvkjQVVK9qXYA/KKutKOw9pVWbT0
 4SDQry1lVe5Ak1epQmD0CskwmJACYKEXsQL29sz4CQ5/4+gD3pdnQID
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797355773335
X-purgate-ID: tlsNG-c1860d/1797355777-CDB4987B-FFF1E0A0/0/0
X-purgate-type: clean
X-purgate-size: 8930
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imsic_parse_node() checks the index-bit and shift properties against a
budget of BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT bits rather than against
the limits of the riscv,imsics binding. This lets invalid values through
and leads to undefined or wrapping shifts:

1. riscv,guest-index-bits up to 52 is accepted, so IMSIC_HART_SIZE()
   computes 1U << guest_index_bits, which is UB for 32 or more.
2. guest + hart index bits of 52 are accepted, so with the addition of
   IMSIC_MMIO_PAGE_SHIFT, the group size becomes BIT(64, UL), which is UB.
3. group-index-bits + group-index-shift - 1 is computed in 32 bits, so a
   group-index-shift close to UINT32_MAX wraps and passes the check.
4. group-index-shift is only checked against the minimum of 24. The AIA
   spec also recommends that the group shift E be >= k + D, i.e. hart index
   bits + guest index bits + 12, so that the group field does not overlap
   the hart field. OpenSBI's imsic_data_check() already enforces this, even
   without groups, but its IMSIC driver only probes M-level nodes and its
   APLIC parsing ignores the failure on the S-level node, so that node
   reaches Xen unchanged.

Issues 1-3 rely on device tree nodes that do not conform to the
riscv,imsics binding, while issue 4 can also occur in a conforming one, if
the firmware does not reject it, which is the case with OpenSBI.

Therefore, check each property against the binding limits, which are also
the largest values encodable in the LHXS, LHXW, HHXW and HHXS fields of the
APLIC {m,s}msiaddrcfgh registers. With these limits, the group size is at
most BIT(34, UL) and group-index-bits + group-index-shift at most 62, so
issues 1-3 can no longer happen. Also reject a group shift that overlaps
the hart field when groups are in use (4), with its own error message.

While at it, compute the group size once before the MMIO regset loop
instead of on every iteration.

Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v2:
- Check each property against the riscv,imsics binding limits instead of
  a BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT budget.
- Keep the 32-bit constant in IMSIC_HART_SIZE(), as guest-index-bits is
  now at most 7.
- Split the group-index-shift check into a range check and an overlap
  check, each with its own error message.
- Print the allowed limits in the error messages.
- Drop the ASSERT() on the group size in imsic_init(), now implied by the
  limits.
- Reword the commit message accordingly.
- Retitle, was "xen/riscv: reject IMSIC DT nodes with out-of-range index
  bits and shift".
---
 xen/arch/riscv/imsic.c | 73 +++++++++++++++++++++++++++++++++-----------------
 1 file changed, 48 insertions(+), 25 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 13fd438bac..1f5c268c27 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -27,6 +27,16 @@
 
 #include <asm/imsic.h>
 
+/*
+ * Limits of the riscv,imsics DT properties, bounded by the width of the
+ * matching field of the APLIC {s,m}msiaddrcfgh register as defined in AIA spec.
+ */
+#define IMSIC_MAX_GUEST_INDEX_BITS  7
+#define IMSIC_MAX_GROUP_INDEX_BITS  7
+#define IMSIC_MAX_GROUP_INDEX_SHIFT 55
+#define IMSIC_MIN_GROUP_INDEX_SHIFT (IMSIC_MMIO_PAGE_SHIFT * 2)
+#define IMSIC_MAX_HART_INDEX_BITS   15
+
 #define IMSIC_HART_SIZE(guest_bits) (BIT(guest_bits, U) * IMSIC_MMIO_PAGE_SZ)
 
 struct imsic_mmios {
@@ -241,14 +251,15 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
 
     xvfree(irq_range);
 
+    /* Find number of guest index bits */
     if ( !dt_property_read_u32(node, "riscv,guest-index-bits",
                                &imsic_cfg.guest_index_bits) )
         imsic_cfg.guest_index_bits = 0;
-    tmp = BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT;
-    if ( tmp < imsic_cfg.guest_index_bits )
+
+    if ( imsic_cfg.guest_index_bits > IMSIC_MAX_GUEST_INDEX_BITS )
     {
-        printk(XENLOG_ERR "%s: guest index bits too big\n",
-               dt_node_name(node));
+        printk(XENLOG_ERR "%s: guest index bits too big; max %d\n",
+               dt_node_name(node), IMSIC_MAX_GUEST_INDEX_BITS);
         return -ENOENT;
     }
 
@@ -257,11 +268,11 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
                                &imsic_cfg.hart_index_bits) )
         /* Assume default value */
         imsic_cfg.hart_index_bits = fls(*nr_parent_irqs - 1);
-    tmp -= imsic_cfg.guest_index_bits;
-    if ( tmp < imsic_cfg.hart_index_bits )
+
+    if ( imsic_cfg.hart_index_bits > IMSIC_MAX_HART_INDEX_BITS )
     {
-        printk(XENLOG_ERR "%s: HART index bits too big\n",
-               dt_node_name(node));
+        printk(XENLOG_ERR "%s: HART index bits too big; max %d\n",
+               dt_node_name(node), IMSIC_MAX_HART_INDEX_BITS);
         return -ENOENT;
     }
 
@@ -269,29 +280,40 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
     if ( !dt_property_read_u32(node, "riscv,group-index-bits",
                                &imsic_cfg.group_index_bits) )
         imsic_cfg.group_index_bits = 0;
-    tmp -= imsic_cfg.hart_index_bits;
-    if ( tmp < imsic_cfg.group_index_bits )
+
+    if ( imsic_cfg.group_index_bits > IMSIC_MAX_GROUP_INDEX_BITS )
     {
-        printk(XENLOG_ERR "%s: group index bits too big\n",
-               dt_node_name(node));
+        printk(XENLOG_ERR "%s: group index bits too big; max %d\n",
+               dt_node_name(node), IMSIC_MAX_GROUP_INDEX_BITS);
         return -ENOENT;
     }
 
     /* Find first bit position of group index */
-    tmp = IMSIC_MMIO_PAGE_SHIFT * 2;
     if ( !dt_property_read_u32(node, "riscv,group-index-shift",
                                &imsic_cfg.group_index_shift) )
-        imsic_cfg.group_index_shift = tmp;
-    if ( imsic_cfg.group_index_shift < tmp )
+        imsic_cfg.group_index_shift = IMSIC_MIN_GROUP_INDEX_SHIFT;
+
+    /* APLIC encodes the group shift as HHXS = E - 24, hence the minimum. */
+    if ( imsic_cfg.group_index_shift < IMSIC_MIN_GROUP_INDEX_SHIFT ||
+         imsic_cfg.group_index_shift > IMSIC_MAX_GROUP_INDEX_SHIFT )
     {
-        printk(XENLOG_ERR "%s: group index shift too small\n",
-               dt_node_name(node));
+        printk(XENLOG_ERR
+               "%s: group index shift out of range; should be in [%d, %d]\n",
+               dt_node_name(node), IMSIC_MIN_GROUP_INDEX_SHIFT,
+               IMSIC_MAX_GROUP_INDEX_SHIFT);
         return -ENOENT;
     }
-    tmp = imsic_cfg.group_index_bits + imsic_cfg.group_index_shift - 1;
-    if ( tmp >= BITS_PER_LONG )
+
+    /*
+     * With groups, the group index has to sit above the HART index: E >= k + D
+     * in the terms of the AIA spec.
+     */
+    if ( imsic_cfg.group_index_bits &&
+         imsic_cfg.group_index_shift < imsic_cfg.guest_index_bits +
+                                       imsic_cfg.hart_index_bits +
+                                       IMSIC_MMIO_PAGE_SHIFT )
     {
-        printk(XENLOG_ERR "%s: group index shift too big\n",
+        printk(XENLOG_ERR "%s: group index shift overlaps HART index\n",
                dt_node_name(node));
         return -ENOENT;
     }
@@ -381,7 +403,7 @@ void cf_check vcpu_imsic_deinit(struct vcpu *v)
 int __init imsic_init(const struct dt_device_node *node)
 {
     int rc;
-    unsigned long reloff, hartid, nr_slots = 0;
+    unsigned long reloff, hartid, group_size, nr_slots = 0;
     unsigned int nr_parent_irqs, index, nr_handlers = 0;
     paddr_t base_addr;
     unsigned int nr_mmios;
@@ -412,13 +434,14 @@ int __init imsic_init(const struct dt_device_node *node)
         goto imsic_init_err;
     }
 
+    /* Address space of one group: BIT(hart_index_bits) hart slots. */
+    group_size = BIT(imsic_cfg.guest_index_bits +
+                     imsic_cfg.hart_index_bits +
+                     IMSIC_MMIO_PAGE_SHIFT, UL);
+
     /* Check MMIO register sets */
     for ( unsigned int i = 0; i < nr_mmios; i++ )
     {
-        /* Address space of one group: BIT(hart_index_bits) hart slots. */
-        unsigned long group_size = BIT(imsic_cfg.guest_index_bits +
-                                       imsic_cfg.hart_index_bits +
-                                       IMSIC_MMIO_PAGE_SHIFT, UL);
         unsigned long offset;
 
         rc = dt_device_get_address(node, i, &mmios[i].base_addr,

---
base-commit: d1c9dda4eb59f41c5a3fed4c26a6bcd9a43ecd0c
change-id: 20261204-fix-out-of-bound-imsic-dt-prop-3560a20556b1

Best regards,
--  
Baptiste Le Duc <baptiste.le-duc@vates.tech>


