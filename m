Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5C6606A682
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ljNDdkpt
Received: from list by lists.xenproject.org with outflank-mailman.1551651.1723404 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AF-0000XH-U4; Mon, 28 Dec 2026 10:41:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551651.1723404; Mon, 28 Dec 2026 10:41:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AF-0000X9-Qm; Mon, 28 Dec 2026 10:41:15 +0000
Received: by outflank-mailman (input) for mailman id 1551651;
 Mon, 28 Dec 2026 10:41:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d53710005ffa@swg.vates.tech>)
 id 1xi8AE-0000BQ-Du
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:41:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8AD-00746G-Gh
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:41:13 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d53710005ffa@swg.vates.tech>)
 id 6b323cba-2eae-0a2a0a5409dd-0a2a4504d6a0-30
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:13 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d53710005ffa@swg.vates.tech>)
 id 6b323cc9-b57f-0a2a45040019-b9ff1c12b499-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:13 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3d53710005ffa.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:41:05 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id C135C920043;
 Mon, 28 Dec 2026 10:41:04 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=wWk0GU81I9LDNVSYbSR45Vmu5dx8Z+J+sEkDP9ZovK0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=ljNDdkptKzUO2pmCXoLaYvwUKYF1s9VlM5yg7GMTgClckPg/cwqxoGtytXbW4z5ytyllQEn9T
 m0/aUyyTtldoq+dwSyzGirxI8BynaNiini/WHXP+ULDMqRcGx2zWhpdswaGDKn968xT48r+rm5H
 HTxXJ+0zFjr4BTIXklOo3ApdmEbujI0lpmmudQIVKLy4LyJMsc/U7Z2skVcn9CIxGf0CLHB7R2O
 vtX/pwotMF5vVy1n6yxb481ItfhMZ3VVK8lby4bC75nYXLtX344nOERkUHvd7OfxBXjh49mu5EZ
 A/XCcxVorlT259+OpRIlA3QokCSiYTmL9+qZaj4y2GiA==
X-Zone-Loop: 2aea01a01aea131465d66dd40301455af6760b88560e
x-campaign-type: default
x-transaction-id: 9c4f2857-b9ed-4571-b7f3-67a889b15e35
x-swg-uid: 01-ef9122c9-7a6c-41d2-8b46-00674302e265
X-Mailer: Sweego
Message-ID:
 <1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d53710005ffa@vates.tech>
x-swg-bid: 1798454465.8631fc262581453bbf619ec5b2062170.1a2bc3d53710005ffa
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Hiago De Franco <hfranco@baylibre.com>
Subject: [XTF][PATCH v2 5/8] riscv: make the test image loadable by Xen
Date: Mon, 28 Dec 2026 11:40:51 +0100
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=4290; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=8G7R8CgpQhEwHLMuAfeXsDkLK+VufXlXGIKDvDYTzBM=; b=Dq7B4myqhamG+WdGNq/KRW1Pc7VnVBuWwEUF/yYmLdWEtXvUtHT/AhKFMebmR0lVLRMRWK9L+ y02ssaLc6OCA4Gld8/OUNWI33+JArTZ1k6E17Pu6lX/weh8kTdNLgvk
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454465001
X-purgate-ID: tlsNG-ebf023/1798454473-508D9B50-4D3E5F7E/0/0
X-purgate-type: clean
X-purgate-size: 4292
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xen loads a RISC-V domain kernel only if it carries the Linux RISC-V Image
header (magic2 "RSC\x05"), and always places it at the base of guest RAM
(0x80000000), treating it as position independent. Currently, the raw
binary XTF produces has no header, so Xen rejects it.

Start the image with the RISC-V Image header described in Linux's
Documentation/arch/riscv/boot-image-header.rst, which Xen requires to load
a domain kernel.

Use header version 0.2, with code0 jumping over the header to the entry
point. Wrap that jump in ".option norvc": with the C extension enabled, the
assembler would otherwise emit a 2-byte c.j and shift code1 to offset 2.
Xen doesn't read code0/code1, but this keeps the layout exactly as the spec
describes it.

Compute its image_size field as __image_size in the linker script, rather
than as "_end - _start" in head.S. Both symbols are undefined when head.S
is assembled, so the difference needs an R_RISCV_ADD64/R_RISCV_SUB64
relocation pair. LLVM before 13 only emits such pairs with linker
relaxation, which XTF builds without, and fails with "symbol '_start' can
not be undefined in a subtraction expression". Defined in the linker
script, __image_size is a plain absolute symbol, so head.S only needs an
R_RISCV_64 relocation for it.

Define the header magics and version in a dedicated arch/image.h, only
included by head.S.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v2:
- Move the header magics and version from arch/config.h, which is included
  everywhere, to a new arch/image.h.
- Reword the explanation of __image_size in the commit message.
- Only mention Xen in the commit message about code0/code1, as kexec reads
  more fields than it said.
---
 arch/riscv/head.S                  | 22 ++++++++++++++++++++++
 arch/riscv/include/arch/image.h    | 13 +++++++++++++
 arch/riscv/include/arch/link.lds.h |  6 ++++++
 3 files changed, 41 insertions(+)

diff --git a/arch/riscv/head.S b/arch/riscv/head.S
index b62ebf3..a3632b4 100644
--- a/arch/riscv/head.S
+++ b/arch/riscv/head.S
@@ -1,10 +1,32 @@
 #include <xtf/asm_macros.h>
 
+#include <arch/image.h>
 #include <arch/page.h>
 
         .section ".text.head", "ax", %progbits
 
+/*
+ * Linux RISC-V Image header (Documentation/arch/riscv/boot-image-header.rst),
+ * which Xen requires to load a domain kernel.
+ */
 GLOBAL(_image_start)
+        .option push
+        .option norvc                   /* code0 must be a 4-byte insn */
+        j       entry                   /* code0 */
+        .option pop
+        .word   0                       /* code1 */
+        .balign 8
+        .dword  0                       /* text_offset */
+        .dword  __image_size            /* image_size */
+        .dword  0                       /* flags */
+        .word   RISCV_HEADER_VERSION
+        .word   0                       /* reserved 1 */
+        .dword  0                       /* reserved 2 */
+        .ascii RISCV_IMAGE_MAGIC
+        .ascii RISCV_IMAGE_MAGIC2
+        .word   0                       /* reserved 3 */
+
+entry:
         /* Zeroing .bss section */
         lla t0, __start_bss
         lla t1, __end_user_bss
diff --git a/arch/riscv/include/arch/image.h b/arch/riscv/include/arch/image.h
new file mode 100644
index 0000000..f69809b
--- /dev/null
+++ b/arch/riscv/include/arch/image.h
@@ -0,0 +1,13 @@
+#ifndef XTF_RISCV_IMAGE_H
+#define XTF_RISCV_IMAGE_H
+
+#define RISCV_IMAGE_MAGIC  "RISCV\0\0\0"
+#define RISCV_IMAGE_MAGIC2 "RSC\x05"
+
+#define RISCV_HEADER_VERSION_MINOR 2
+#define RISCV_HEADER_VERSION_MAJOR 0
+
+#define RISCV_HEADER_VERSION (RISCV_HEADER_VERSION_MAJOR << 16 | \
+                              RISCV_HEADER_VERSION_MINOR)
+
+#endif /* XTF_RISCV_IMAGE_H */
diff --git a/arch/riscv/include/arch/link.lds.h b/arch/riscv/include/arch/link.lds.h
index 10868d8..2af365b 100644
--- a/arch/riscv/include/arch/link.lds.h
+++ b/arch/riscv/include/arch/link.lds.h
@@ -16,3 +16,9 @@ OUTPUT_ARCH(riscv)
 ENTRY(_image_start)
 
 #endif /* LINKER_HEADER */
+
+#ifdef LINKER_FOOTER
+
+__image_size = _end - _start;
+
+#endif /* LINKER_FOOTER */

-- 
2.56.1


