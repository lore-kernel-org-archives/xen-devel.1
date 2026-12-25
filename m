Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16348606A33C
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 06:55:39 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1549363.1722862 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgzCq-0004Dn-Gq; Fri, 25 Dec 2026 06:55:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549363.1722862; Fri, 25 Dec 2026 06:55:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgzCq-0004DI-AC; Fri, 25 Dec 2026 06:55:12 +0000
Received: by outflank-mailman (input) for mailman id 1549363;
 Fri, 25 Dec 2026 06:55:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xgzCo-0004AY-Fo
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 06:55:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgzCn-0075di-6a
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 07:55:09 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e1345-8faa-0a2a0a5109dd-0a2a450c8536-16
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 07:55:07 +0100
Received: from [159.226.251.25] (helo=cstnet.cn)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e1348-f479-0a2a450c0019-9fe2fb19a0a6-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 07:55:06 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-05 (Coremail) with SMTP id zQCowACH6kNHEy5rfyXNAA--.7383S4;
 Fri, 25 Dec 2026 14:55:03 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>
Date: Fri, 25 Dec 2026 06:55:03 -0000
Message-ID: <179818170345.483489.14463512214059737833@otcaix.iscas.ac.cn>
In-Reply-To: <179818170345.483489.16704613739660927601@otcaix.iscas.ac.cn>
References: <179818170345.483489.16704613739660927601@otcaix.iscas.ac.cn>
Subject:
 [PATCH v2 1/2] xen/riscv: mask sub-word values in emulated xchg/cmpxchg
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:zQCowACH6kNHEy5rfyXNAA--.7383S4
X-Coremail-Antispam: 1UD129KBjvJXoWxJw47CF4kArW5Kw15trWxXrb_yoW5Zw1rpF
	WIgw17KrWDJ34qkry2v3ZxWry5J3sFk3yIqrsFkryUXa1YyFy5ZFWDC39xZr4UAFZavF1U
	A3y3Ar93urs8Xa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCY02Avz4vE14v_GF1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUkEdyDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-d25034/1798181707-026DEA5B-43AD9D93/0/0
X-purgate-type: clean
X-purgate-size: 3375
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In xchg() and cmpxchg(), signed 8-bit and 16-bit values are converted to
unsigned long before __xchg() and __cmpxchg() are called, sign-extending
negative inputs (e.g. (int8_t)-1) across the upper bits.

emulate_xchg_1_2() and emulate_cmpxchg_1_2() shift `new` and `old` left
by `new_val_bit` without masking them with `mask`:

- In emulate_xchg_1_2() and emulate_cmpxchg_1_2(), unmasked upper 1-bits
  in `new_` corrupt adjacent bytes in the containing 32-bit word via
  `or %[scratch], %[scratch], %z[new_]`.
- In emulate_cmpxchg_1_2(), `old_val` is masked with `mask` while `old_`
  retains the upper sign-extension bits, so `bne %[old_val], %z[old_], 1f`
  is taken and nothing is stored. Because emulate_cmpxchg_1_2() still
  returns `old_val` (which equals `old` after casting back to the type
  of `*ptr`), the caller observes an apparent success while memory is
  left unchanged.

Mask `new_` and `old_` with `mask` and use `unsigned long` for the
shifted/masked temporaries (`new_`, `old_`, `old`, `old_val`, `scratch`)
so that both operands of `bne` remain zero-extended on RV64 (avoiding
32-bit `sllw` sign-extension when bit 31 is set, such as uint8_t >=3D 0x80
at offset 3 or uint16_t >=3D 0x8000 at offset 2).

Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Use `unsigned long` instead of `unsigned int` for shifted/masked
  temporaries to avoid RV64 `sllw` sign-extension on bit-31-set unsigned
  sub-word values (caught by Oleksii Kurochko).
- Drop file line numbers from commit message; clarify where
  sign-extension occurs and the silent lost-update failure mode.
- Move _generic_cmpxchg() fix to patch 2/2.
- Build-tested `XEN_TARGET_ARCH=3Driscv64` (`tiny64_defconfig`) and
  runtime-tested signed/unsigned 1- and 2-byte cases across all offsets
  at -O1/-O2/-Os/-O3 under qemu-riscv64.

diff --git a/xen/arch/riscv/include/asm/cmpxchg.h b/xen/arch/riscv/include/as=
m/cmpxchg.h
index 12268d0..59a0ed9 100644
--- a/xen/arch/riscv/include/asm/cmpxchg.h
+++ b/xen/arch/riscv/include/asm/cmpxchg.h
@@ -41,9 +41,9 @@
         ((unsigned long)(ptr) & alignment_mask) * BITS_PER_BYTE; \
     unsigned long mask =3D \
         GENMASK(((sizeof(*(ptr))) * BITS_PER_BYTE) - 1, 0) << new_val_bit; \
-    unsigned int new_ =3D (new) << new_val_bit; \
-    unsigned int old; \
-    unsigned int scratch; \
+    unsigned long new_ =3D ((new) << new_val_bit) & mask; \
+    unsigned long old; \
+    unsigned long scratch; \
     \
     aligned_ptr =3D (uint32_t *)((unsigned long)(ptr) & ~alignment_mask); \
     \
@@ -145,10 +145,10 @@ static always_inline unsigned long __xchg(volatile void=
 *ptr,
         ((unsigned long)(ptr) & alignment_mask) * BITS_PER_BYTE; \
     unsigned long mask =3D \
         GENMASK(((sizeof(*(ptr))) * BITS_PER_BYTE) - 1, 0) << new_val_bit; \
-    unsigned int old_ =3D (old) << new_val_bit; \
-    unsigned int new_ =3D (new) << new_val_bit; \
-    unsigned int old_val; \
-    unsigned int scratch; \
+    unsigned long old_ =3D ((old) << new_val_bit) & mask; \
+    unsigned long new_ =3D ((new) << new_val_bit) & mask; \
+    unsigned long old_val; \
+    unsigned long scratch; \
     \
     aligned_ptr =3D (uint32_t *)((unsigned long)ptr & ~alignment_mask); \
     \


