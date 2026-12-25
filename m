Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5528D606A320
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 15:45:02 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1549924.1723008 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh7TG-0007ch-8Q; Fri, 25 Dec 2026 15:44:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549924.1723008; Fri, 25 Dec 2026 15:44:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh7TG-0007ag-1p; Fri, 25 Dec 2026 15:44:42 +0000
Received: by outflank-mailman (input) for mailman id 1549924;
 Fri, 25 Dec 2026 15:44:40 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xh7TE-0007UN-KX
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 15:44:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh7TD-00CBYr-3J
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 16:44:39 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e8ec7-e002-0a2a0a5209dd-0a2a45048e36-32
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 16:44:37 +0100
Received: from [159.226.251.21] (helo=cstnet.cn)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e8f62-b57f-0a2a45040019-9fe2fb15b144-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 16:44:36 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-01 (Coremail) with SMTP id qwCowADnru5hjy5rEHbJAA--.53773S4;
 Fri, 25 Dec 2026 23:44:33 +0800 (CST)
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
Subject:
 [PATCH v3 1/2] xen/riscv: mask sub-word values in emulated xchg/cmpxchg
Date: Fri, 25 Dec 2026 15:44:33 -0000
Message-ID: <179821347322.1054975.18331203415837795903@otcaix.iscas.ac.cn>
In-Reply-To: <179821347317.1054975.10772183927964453912@otcaix.iscas.ac.cn>
References: <179821347317.1054975.10772183927964453912@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:qwCowADnru5hjy5rEHbJAA--.53773S4
X-Coremail-Antispam: 1UD129KBjvJXoWxJw47CF4kArW5Kw15trWxXrb_yoW5AFWrpF
	y7Kw17KrWDX34jyry2v3ZxurW5G3srG3yIvFW2kryrXa1qyFy5XFWDC3sxZr4UAFZavF1U
	A3y3AF95urs0qa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2
	z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4
	kS14v26r126r1DMxkIecxEwVAFwVW5WwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07b40PhUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-ebf023/1798213477-508D9B50-7E4BDFB3/0/0
X-purgate-type: clean
X-purgate-size: 3131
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

Mask `new_` and `old_` with `mask`, and use unsigned long for them and
for the other locals of the two macros (`old`, `old_val`, `scratch`):
bne compares full 64-bit registers and `old_val` is zero-extended by
`mask`, whereas a 32-bit `old_` may be held sign-extended on RV64 (e.g.
when computed with sllw), which would make the comparison fail whenever
bit 31 is set, i.e. for a uint8_t >=3D 0x80 at offset 3 or a uint16_t >=3D
0x8000 at offset 2.

Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v3:
- Reword commit message paragraph regarding unsigned long locals per review n=
it.
- Add Reviewed-by from Oleksii Kurochko.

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


