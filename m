Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41DF606A326
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=gunAgs2L
Received: from list by lists.xenproject.org with outflank-mailman.1517440.1706299 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXpV-0002rr-RZ; Mon, 07 Dec 2026 12:28:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517440.1706299; Mon, 07 Dec 2026 12:28:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXpV-0002rj-NX; Mon, 07 Dec 2026 12:28:29 +0000
Received: by outflank-mailman (input) for mailman id 1517440;
 Mon, 07 Dec 2026 12:28:28 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2507a0d460009f0f@swg.vates.tech>)
 id 1xaXpU-0002rd-KM
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:28:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaXpT-00FdSC-IO
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 13:28:27 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2507a0d460009f0f@swg.vates.tech>)
 id 6b16a65f-8faa-0a2a0a5109dd-0a2a4506b3aa-34
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 13:28:27 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2507a0d460009f0f@swg.vates.tech>)
 id 6b16a66b-195a-0a2a45060019-b9ff1c128429-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 13:28:27 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2507a0d460009f0f.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 07 Dec 2026 12:28:25 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 9D74782247;
 Mon,  7 Dec 2026 13:28:24 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=4dHXbMxtLc9Gc1v3AaOZ2XrgCClpCQBeKm6lDx5aDfg=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=gunAgs2L4sP4okBg6UGiqSOWHnmdDHePd9wJBXs6V0jVdzuVTnYdtnLoo+mBjkZ9P6T4L9NDn
 BLXqn6koG0kJqBr7qq/sz8sFeIVE/Mu61xU++eJKwiOqLpDhxq7U77M0qzctymhEaNhyfIcoHGv
 ODULlDUk4ltT4bYt8UZg6zn4RvB76fwTZDPTdb422PIW8g9N9GuJBzInSwP1mw4eUrFw/p58V5b
 KDEUwTh+tA6EuvruDTfkyLM8BmNNQ6TaHeinOQRKVDWnjlSIWwy0UHdXPabvz0eIQChLYemGU+l
 xykBfhZbvKxTOF+y5z16R4o6EDreoRSxXywrwloUo9Pg==
X-Zone-Loop: d673d38eac47e891520ed85785a5619204b4e98652be
x-campaign-type: default
x-transaction-id: 732d870d-e4c6-4caa-8fc6-06a7eb3597b2
x-swg-uid: 01-23bc5517-89f6-4dfb-a66e-8042adcc55f0
X-Mailer: Sweego
Message-ID:
 <1796646505.8631fc262581453bbf619ec5b2062170.1a2507a0d460009f0f@vates.tech>
x-swg-bid: 1796646505.8631fc262581453bbf619ec5b2062170.1a2507a0d460009f0f
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Date: Mon, 07 Dec 2026 13:28:18 +0100
Subject: [PATCH] xen/riscv: reject IMSIC DT nodes with out-of-range index
 bits and shift
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNwQrDIBBEfyXsuQtqGw/9ldKDmo3ZQlVcEwoh/
 17THt8w82YHocokcB92qLSxcE4d9GWAsLgUCXnqDEYZq4264cwfzGvDPKPPa5qQ38IBp4al5oL
 X0Spn1Dhar6FLSqW++B08nn+W1b8otNN6NrwTQl9dCssZSXORU4Tj+AKHNYg1nAAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646499; l=6313;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=+/IE6HVsFCCVejflZlHbGfEX4DGXCUYJXKJYvhRpfz0=;
 b=j2Gnu+MjB09TRZXT2LkWwnpWt4uuzRlD4Gxo0MgMIMTbhyVs60OvkS+39C1rUTDb5oDujM6pv
 FyMQrr367+/Az0N3pTmi9v2Lb1QHvYD7GoByN/8ltzreq4F8bJG0HIl
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796646504825
X-purgate-ID: tlsNG-16d1c6/1796646507-F72C677B-A0EC7C9C/0/0
X-purgate-type: clean
X-purgate-size: 6315
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imsic_parse_node() accepts index-bit and shift values that lead to
undefined or wrapping shifts later on:

1. riscv,guest-index-bits up to 52 is accepted, but IMSIC_HART_SIZE()
   shifts a 32-bit constant by it. Even as an unsigned long, 52 guest bits
   make the hart size 2^64, which wraps to 0 and is then used as a divisor.
2. guest + hart index bits of 52 are accepted, making the group size
   BIT(64, UL), which is UB.
3. group-index-bits + group-index-shift - 1 is computed in 32 bits, so a
   group-index-shift close to UINT32_MAX wraps and passes the check.
4. group-index-shift is only checked against the minimum of 24. The AIA
   spec also recommends the group shift E to be >= k + D, i.e. hart index
   bits + guest index bits + 12, so that the group field does not overlap
   the hart field. OpenSBI's imsic_data_check() already enforces this, even
   without groups, but its IMSIC driver only probes M-level nodes and its
   APLIC parsing ignores the failure on the S-level node, so that node
   reaches Xen unchanged.

Issues 1-3 rely on device tree nodes that do not conform to the
riscv,imsics binding, while issue 4 can also occur in a conforming one, as
the binding does not enforce the AIA spec layout recommendation.

Therefore, use an unsigned long constant in IMSIC_HART_SIZE() and require
guest-index-bits (1) and guest + hart index bits (2) to be below
BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT, i.e. 52. Check group-index-shift on
its own before adding group-index-bits to it (3), and reject a group shift
that overlaps the hart field when groups are in use (4).

While at it, compute the group size once before the MMIO regset loop
instead of on every iteration.

Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 xen/arch/riscv/imsic.c | 37 ++++++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 13fd438bac..db4f886fff 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -27,7 +27,7 @@
 
 #include <asm/imsic.h>
 
-#define IMSIC_HART_SIZE(guest_bits) (BIT(guest_bits, U) * IMSIC_MMIO_PAGE_SZ)
+#define IMSIC_HART_SIZE(guest_bits) (BIT(guest_bits, UL) * IMSIC_MMIO_PAGE_SZ)
 
 struct imsic_mmios {
     paddr_t base_addr;
@@ -245,7 +245,7 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
                                &imsic_cfg.guest_index_bits) )
         imsic_cfg.guest_index_bits = 0;
     tmp = BITS_PER_LONG - IMSIC_MMIO_PAGE_SHIFT;
-    if ( tmp < imsic_cfg.guest_index_bits )
+    if ( tmp <= imsic_cfg.guest_index_bits )
     {
         printk(XENLOG_ERR "%s: guest index bits too big\n",
                dt_node_name(node));
@@ -258,7 +258,7 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         /* Assume default value */
         imsic_cfg.hart_index_bits = fls(*nr_parent_irqs - 1);
     tmp -= imsic_cfg.guest_index_bits;
-    if ( tmp < imsic_cfg.hart_index_bits )
+    if ( tmp <= imsic_cfg.hart_index_bits )
     {
         printk(XENLOG_ERR "%s: HART index bits too big\n",
                dt_node_name(node));
@@ -282,14 +282,25 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
     if ( !dt_property_read_u32(node, "riscv,group-index-shift",
                                &imsic_cfg.group_index_shift) )
         imsic_cfg.group_index_shift = tmp;
-    if ( imsic_cfg.group_index_shift < tmp )
+    /*
+     * According to AIA spec, APLIC encodes the group shift as HHXS = E - 24,
+     * so E >= 24. With groups, E must also be >= k + D (hart index bits +
+     * guest index bits + 12), so the group field does not overlap the hart
+     * field.
+     */
+    if ( imsic_cfg.group_index_shift < tmp ||
+         (imsic_cfg.group_index_bits &&
+          imsic_cfg.group_index_shift < imsic_cfg.guest_index_bits +
+                                        imsic_cfg.hart_index_bits +
+                                        IMSIC_MMIO_PAGE_SHIFT) )
     {
         printk(XENLOG_ERR "%s: group index shift too small\n",
                dt_node_name(node));
         return -ENOENT;
     }
-    tmp = imsic_cfg.group_index_bits + imsic_cfg.group_index_shift - 1;
-    if ( tmp >= BITS_PER_LONG )
+    if ( imsic_cfg.group_index_shift >= BITS_PER_LONG ||
+         BITS_PER_LONG < imsic_cfg.group_index_bits +
+                         imsic_cfg.group_index_shift )
     {
         printk(XENLOG_ERR "%s: group index shift too big\n",
                dt_node_name(node));
@@ -381,7 +392,7 @@ void cf_check vcpu_imsic_deinit(struct vcpu *v)
 int __init imsic_init(const struct dt_device_node *node)
 {
     int rc;
-    unsigned long reloff, hartid, nr_slots = 0;
+    unsigned long reloff, hartid, group_size, nr_slots = 0;
     unsigned int nr_parent_irqs, index, nr_handlers = 0;
     paddr_t base_addr;
     unsigned int nr_mmios;
@@ -412,13 +423,17 @@ int __init imsic_init(const struct dt_device_node *node)
         goto imsic_init_err;
     }
 
+    ASSERT(imsic_cfg.guest_index_bits + imsic_cfg.hart_index_bits +
+           IMSIC_MMIO_PAGE_SHIFT < BITS_PER_LONG);
+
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


