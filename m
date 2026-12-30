Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4F8606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=YtCpG8nY
Received: from list by lists.xenproject.org with outflank-mailman.1552592.1724080 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisdo-0007iu-F8; Wed, 30 Dec 2026 12:18:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552592.1724080; Wed, 30 Dec 2026 12:18:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisdo-0007ij-Al; Wed, 30 Dec 2026 12:18:52 +0000
Received: by outflank-mailman (input) for mailman id 1552592;
 Wed, 30 Dec 2026 12:18:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff@swg.vates.tech>)
 id 1xisdm-0007id-Mq
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 12:18:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xisdl-00BHDJ-Sc
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 13:18:49 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff@swg.vates.tech>)
 id 6b34f6a5-02d0-0a2a0a5309dd-0a2a4507b36c-8
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:18:49 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff@swg.vates.tech>)
 id 6b34f6a9-b4ea-0a2a45070019-b9ff1c23b419-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:18:49 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c6e37ecb0008dff.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 12:18:47 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 6D10092003E;
 Wed, 30 Dec 2026 12:18:46 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=JLHFPEnIt8AlelM7LN65RtTsdND+4RoWTAHCqNhq1j4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=YtCpG8nYv42YXw8DojNa/zT7zTa2Dj7uB3qCUVQycuyfGpJOazMPxNLqo/TbhA1J+Qfkcbt6Q
 qfRNV+tBlDtji1bn5gEPjCHdnay7DrAJX+tWDEGpuHntUf/roRmy0tGNDk233i8AZC+ruzRhQVE
 QVkP1xv9spQTQHgH/0KSFgOEpAJ13whkVEiTl/u7FYrNvu0mL9ijdPffvPPjcLPBdbW559A3aYb
 43HaZHe8wGnaPzMus2TFxAPo6S0XGph2XOyePHwxSi8mWo/O3cmPn+aRfggKCjXXGYhJZDDR40r
 vM2LKURFWzh82wis+rDZgewAq4zXgjsJ9wWlwaFDVmAA==
X-Zone-Loop: 375daf8d66efafb372fa3de586935e50960d27fe7ddc
x-campaign-type: default
x-transaction-id: dfc2b05d-c84d-4c45-98e7-8731316a0436
x-swg-uid: 01-2c58569b-72f3-43e2-a6cd-df7b459b49df
X-Mailer: Sweego
Message-ID:
 <1798633127.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff@vates.tech>
x-swg-bid: 1798633127.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] xen/riscv: fix IMSIC identity counts taken from
 the DT
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <cover.1798539673.git.oleksii.kurochko@gmail.com>
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
Date: Wed, 30 Dec 2026 13:18:38 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798633121; l=6819;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=FR+LX92WANiH0hXrc8p0ojO+7P1BTVUuEk4vo6tYRzI=;
 b=HSsqPZpm8N73hrDSmQxCUw/CYBQH+PPHtKRf2DKv4EhPqUIrEdzC0myhrRpxqZGcNH48eYC4x
 hSYuP6Gqm8HCF4wwlTVfKxk1gQUp01veygfjca6+pJ8gqrmYSZaQO0m
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798633126651
X-purgate-ID: tlsNG-ef75cf/1798633129-376D2AE4-36D4DC49/0/0
X-purgate-type: clean
X-purgate-size: 6819
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oleksii,

Thanks for the series!

I'm okay with the fixes, but patch 2 rewrites the check that patch 1 has
just introduced. I think it would read better the other way around:

- Patch 1 introduces imsic_nr_ids_valid(), including the 64 * n - 1 check, and
  uses it for riscv,num-ids.
- Patch 2 fixes the number reported to guests, and directly uses
  imsic_nr_ids_valid() for riscv,num-guest-ids.

Here is the patch series reworked, feel free to take it:

From bc05a7ecc3e89ec6c2ab324e01c262a10d4ffa63 Mon Sep 17 00:00:00 2001
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Date: Wed, 30 Dec 2026 11:44:34 +0100
Subject: [PATCH 1/2] xen/riscv: check that riscv,num-ids is 64 * n - 1

According to the AIA spec, the number of identities an interrupt file
implements is one less than a multiple of 64, from 63 to 2047. Only the
range of riscv,num-ids is checked though, so a host IMSIC node with e.g.
100 there is accepted, although no such interrupt file can exist.

Introduce imsic_nr_ids_valid(), which checks both the range and the form of
the number, and use it to reject such a node. While at it, move the check
right after the property is read, ahead of parsing riscv,num-guest-ids.

Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
[Baptiste: leave the riscv,num-guest-ids check to a separate patch, move
the riscv,num-ids check right after the property is read]
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 xen/arch/riscv/imsic.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index 6cac912858..bd9308aaba 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -204,6 +204,16 @@ static int __init imsic_get_parent_hartid(const struct dt_device_node *node,
     return res;
 }
 
+/*
+ * According to the AIA spec, the number of identities an interrupt file
+ * implements is one less than a multiple of 64, from 63 to 2047.
+ */
+static bool __init imsic_nr_ids_valid(unsigned int nr_ids)
+{
+    return (nr_ids >= IMSIC_MIN_ID) && (nr_ids <= IMSIC_MAX_ID) &&
+           !((nr_ids + 1) % 64);
+}
+
 /*
  * Parses IMSIC DT node.
  *
@@ -332,19 +342,18 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         return -ENOENT;
     }
 
-    if ( dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
-        guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
-    else
-        guest_num_msis = GUEST_IMSIC_MAX_MSIS;
-
-    if ( (imsic_cfg.nr_ids < IMSIC_MIN_ID) ||
-         (imsic_cfg.nr_ids > IMSIC_MAX_ID) )
+    if ( !imsic_nr_ids_valid(imsic_cfg.nr_ids) )
     {
         printk(XENLOG_ERR "%s: invalid number of interrupt identities\n",
                node->name);
         return -ENOENT;
     }
 
+    if ( dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
+        guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
+    else
+        guest_num_msis = GUEST_IMSIC_MAX_MSIS;
+
     /* Compute base address */
     *nr_mmios = 0;
     rc = dt_device_get_address(node, *nr_mmios, &base_addr, NULL);
-- 
2.56.1


From b9e5125bdbbbb665b45dca69ccc251e26871c271 Mon Sep 17 00:00:00 2001
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Date: Wed, 30 Dec 2026 11:46:26 +0100
Subject: [PATCH 2/2] xen/riscv: fix the number of IMSIC identities reported to
 guests

A guest is told how many identities its interrupt file implements based on
riscv,num-guest-ids of the host's IMSIC node, which goes wrong in these
cases:

- The property is absent. The guest is then told GUEST_IMSIC_MAX_MSIS,
while according to the DT binding the guest interrupt files implement as
many identities as riscv,num-ids says, which may be fewer. An identity
the file doesn't implement is ignored when an MSI is written to it, so
the guest would never receive the interrupts it uses such an identity
for.

- The property is invalid, i.e. not one less than a multiple of 64, or out
of the range from 63 to 2047. It is only limited from above, by
GUEST_IMSIC_MAX_MSIS, so the guest may get a node which violates the
binding, and may refuse to use its IMSIC, while Xen reports nothing.

Take the number from riscv,num-ids in the former case. Reject the host's
node in the latter one, using imsic_nr_ids_valid() as is already done for
riscv,num-ids.

Keep limiting the number to GUEST_IMSIC_MAX_MSIS, even though any valid
number could be reported as is: a guest keeps using the number it was given
at boot, so reporting all the identities the host implements would prevent
migrating the guest to a host implementing fewer of them. Say so in the
comment, which only mentioned QEMU.

Fixes: 3559e1258532 ("xen/riscv: generate IMSIC DT node for guest domains")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
[Baptiste: validate riscv,num-guest-ids with imsic_nr_ids_valid(), explain
why GUEST_IMSIC_MAX_MSIS is needed]
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
 xen/arch/riscv/imsic.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
index bd9308aaba..ed6b314d74 100644
--- a/xen/arch/riscv/imsic.c
+++ b/xen/arch/riscv/imsic.c
@@ -58,8 +58,9 @@ static unsigned int __ro_after_init guest_num_msis;
 #define GUEST_IMSIC_COMPATIBLE "riscv,imsics"
 
 /*
- * Value is inspired by what QEMU is using for riscv,num-ids property for IMSIC
- * node.
+ * Upper limit on the number of identities reported to a guest. Hosts may
+ * implement more, but a guest using them couldn't be migrated to a host which
+ * doesn't. The value is the one QEMU uses for riscv,num-ids.
  */
 #define GUEST_IMSIC_MAX_MSIS 255U
 
@@ -349,10 +350,22 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
         return -ENOENT;
     }
 
-    if ( dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
-        guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
-    else
-        guest_num_msis = GUEST_IMSIC_MAX_MSIS;
+    /*
+     * A guest interrupt file implements as many identities as
+     * riscv,num-guest-ids says, or as many as the S-file does if it is
+     * absent.
+     */
+    if ( !dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
+        tmp = imsic_cfg.nr_ids;
+
+    if ( !imsic_nr_ids_valid(tmp) )
+    {
+        printk(XENLOG_ERR "%s: invalid number of guest interrupt identities\n",
+               node->name);
+        return -ENOENT;
+    }
+
+    guest_num_msis = min(GUEST_IMSIC_MAX_MSIS, tmp);
 
     /* Compute base address */
     *nr_mmios = 0;
-- 
2.56.1

