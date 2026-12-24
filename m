Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC24606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:54:16 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1547972.1722316 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgiKU-0004e7-4G; Thu, 24 Dec 2026 12:53:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547972.1722316; Thu, 24 Dec 2026 12:53:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgiKU-0004e0-1d; Thu, 24 Dec 2026 12:53:58 +0000
Received: by outflank-mailman (input) for mailman id 1547972;
 Thu, 24 Dec 2026 12:53:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xgiKS-0004dp-SU
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 12:53:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgiKS-00A0MB-9a
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 13:53:56 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2d15d6-e002-0a2a0a5209dd-0a2a4507b1e8-4
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:53:54 +0100
Received: from [159.226.251.21] (helo=cstnet.cn)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2d15df-b4ea-0a2a45070019-9fe2fb15ced2-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:53:53 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-01 (Coremail) with SMTP id qwCowABHDe3dFS1rhtW2AA--.22855S2;
 Thu, 24 Dec 2026 20:53:49 +0800 (CST)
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
To:
 xen-devel@lists.xenproject.org, Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>
Subject: [PATCH v2 1/2] xen/riscv: mask sub-word values and use unsigned long
 in emulated xchg/cmpxchg
Date: Thu, 24 Dec 2026 20:53:49 +0800
Message-ID: <179811682939.3178053.13623813341259266559@otcaix.iscas.ac.cn>
In-Reply-To: <44c60576-aa5e-4c82-87eb-39629b059257@gmail.com>
References: <44c60576-aa5e-4c82-87eb-39629b059257@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:qwCowABHDe3dFS1rhtW2AA--.22855S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCr13AF1UWw4DAF4kCryxGrg_yoW5uF4Dpr
	Z2gw1DKrWDA3409FW2vwnxXryrJ3sxK3sayFW2kryFva1YyF15WF9rC3s0yr4UJFZ2vF4U
	AFWfArn5urs8Ja7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Xr1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJr
	UvcSsGvfC2KfnxnUUI43ZEXa7IUYebkUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-ef75cf/1798116834-342F4AE4-E24DCBEB/0/0
X-purgate-type: clean
X-purgate-size: 3470
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When xchg() or cmpxchg() is called on a signed 8-bit or 16-bit object
with a negative value (e.g. (int8_t)-1), converting the value to
unsigned long before calling __xchg() or __cmpxchg() sign-extends it.

In emulate_xchg_1_2() and emulate_cmpxchg_1_2(), shifting new or old
left by new_val_bit without masking to mask leaves 1-bits outside the
target byte or halfword:
- emulate_xchg_1_2() ORs those bits into adjacent bytes of the
  containing 32-bit word.
- emulate_cmpxchg_1_2() compares the masked old_val against the unmasked
  old_, so bne is taken and nothing is stored; however, the returned
  old_val cast back to the type of *ptr still equals old, causing the
  caller to believe the exchange succeeded while memory is unchanged.

Mask shifted new and old operands with mask, and use unsigned long for
new_, old_, old_val, and scratch in emulate_cmpxchg_1_2() (and new_ in
emulate_xchg_1_2()) so that the 64-bit bne comparison does not mismatch
when bit 31 is set (such as uint8_t >=3D 0x80 at byte offset 3 or
uint16_t >=3D 0x8000 at offset 2) due to RV64 32-bit sign extension.

Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Dropped source line numbers from the commit message, explained where
  sign extension occurs and the silent false-success failure mode, and
  added the Fixes tag.
- Split the _generic_cmpxchg() fix into patch 2/2.
- Dropped the (unsigned int) cast and switched new_, old_, old_val, and
  scratch in emulate_cmpxchg_1_2() (and new_ in emulate_xchg_1_2()) to
  unsigned long to avoid the RV64 bit-31 sign-extension regression.
- Build-tested xen/ tiny64_defconfig with riscv64-linux-gnu-gcc 13.3.0
  (XEN_TARGET_ARCH=3Driscv64) and verified a standalone harness including
  cmpxchg.h across -O1/-O2/-Os/-O3 under qemu-riscv64 (all 8-bit and
  16-bit signed/unsigned offsets including uint8_t 0x80/0xff at offset 3
  and uint16_t 0x8000/0xffff at offset 2 pass; 17 subword failures -> 0).

 xen/arch/riscv/include/asm/cmpxchg.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/xen/arch/riscv/include/asm/cmpxchg.h b/xen/arch/riscv/include/as=
m/cmpxchg.h
index 12268d0..e4b4cad 100644
--- a/xen/arch/riscv/include/asm/cmpxchg.h
+++ b/xen/arch/riscv/include/asm/cmpxchg.h
@@ -41,7 +41,7 @@
         ((unsigned long)(ptr) & alignment_mask) * BITS_PER_BYTE; \
     unsigned long mask =3D \
         GENMASK(((sizeof(*(ptr))) * BITS_PER_BYTE) - 1, 0) << new_val_bit; \
-    unsigned int new_ =3D (new) << new_val_bit; \
+    unsigned long new_ =3D ((new) << new_val_bit) & mask; \
     unsigned int old; \
     unsigned int scratch; \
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
--=20
2.43.0


