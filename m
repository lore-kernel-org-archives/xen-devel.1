Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51ADA606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:54:12 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1547973.1722322 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgiKU-0004gC-DC; Thu, 24 Dec 2026 12:53:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547973.1722322; Thu, 24 Dec 2026 12:53:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgiKU-0004g4-80; Thu, 24 Dec 2026 12:53:58 +0000
Received: by outflank-mailman (input) for mailman id 1547973;
 Thu, 24 Dec 2026 12:53:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xgiKT-0004do-2r
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 12:53:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgiKS-00FYD1-03
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 13:53:56 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2d15c3-bab6-0a2a0a5309dd-0a2a450ae5b6-8
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:53:54 +0100
Received: from [159.226.251.21] (helo=cstnet.cn)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2d15df-f2d2-0a2a450a0019-9fe2fb15a00a-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:53:53 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-01 (Coremail) with SMTP id qwCowABHDe3dFS1rhtW2AA--.22855S3;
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
Subject: [PATCH v2 2/2] xen/riscv: mask old operand in _generic_cmpxchg()
Date: Thu, 24 Dec 2026 20:53:49 +0800
Message-ID: <179811682945.3178053.12648363667145181585@otcaix.iscas.ac.cn>
In-Reply-To: <44c60576-aa5e-4c82-87eb-39629b059257@gmail.com>
References: <44c60576-aa5e-4c82-87eb-39629b059257@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:qwCowABHDe3dFS1rhtW2AA--.22855S3
X-Coremail-Antispam: 1UD129KBjvJXoW7uFWxZryxKw43Cr48tw1kKrg_yoW8ZrWDpa
	ykGw1UtrW8Ar1Ika9xK3W2gw1UWasxCryavry8ury8ZFyDXFWUXas0934jvr1UAFZ2vF1j
	yFW5ur13uF4DJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2
	z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4
	kS14v26r126r1DMxkIecxEwVAFwVW5JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
	bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
	AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
	42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
	IF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUIzVbUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-4011c0/1798116834-52CDBCFC-5155B035/0/0
X-purgate-type: clean
X-purgate-size: 2036
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

_generic_cmpxchg() zero-masks the loaded value ret with GENMASK(...)
before comparing it with old using bne. On RV64, when cmpxchg() is
called on a signed 32-bit object (including via atomic_cmpxchg()) with a
negative expected value such as -1, cmpxchg() sign-extends old when
converting it to unsigned long before calling __cmpxchg().

As a result, the masked 32-bit ret has upper 32 bits cleared while old
has upper 32 bits set, so bne always branches to the exit without
storing new. Because ret cast back to int32_t still equals old, the
caller sees an apparent success while memory remains unchanged.

Mask the [old_] operand with mask so both operands of bne are
zero-extended to the width of *ptr. For 64-bit operands mask is all ones
and folds away; for zero expected values the "rJ" constraint continues
to apply.

Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Build-tested xen/ tiny64_defconfig with riscv64-linux-gnu-gcc 13.3.0
(XEN_TARGET_ARCH=3Driscv64). Verified with the standalone cmpxchg.h
harness under qemu-riscv64 across -O1/-O2/-Os/-O3: int32_t -1 and
INT32_MIN cases change from failing (silent no-store) to passing, and
all 8/16/32/64-bit signed and unsigned tests pass (0 failures).

 xen/arch/riscv/include/asm/cmpxchg.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/riscv/include/asm/cmpxchg.h b/xen/arch/riscv/include/as=
m/cmpxchg.h
index e4b4cad..bd277af 100644
--- a/xen/arch/riscv/include/asm/cmpxchg.h
+++ b/xen/arch/riscv/include/asm/cmpxchg.h
@@ -116,7 +116,7 @@ static always_inline unsigned long __xchg(volatile void *=
ptr,
         "   bnez %[rc], 0b\n" \
         "1:\n" \
         : [ret] "=3D&r" (ret), [rc] "=3D&r" (rc), [ptr_] "+A" (*ptr) \
-        : [old_] "rJ" (old), [new_] "rJ" (new), [mask] "r" (mask)  \
+        : [old_] "rJ" ((old) & mask), [new_] "rJ" (new), [mask] "r" (mask)  \
         : "memory" ); \
     ret; \
  })
--=20
2.43.0


