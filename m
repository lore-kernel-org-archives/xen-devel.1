Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6804606A339
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 06:55:32 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1549362.1722857 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgzCq-0004Cb-9d; Fri, 25 Dec 2026 06:55:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549362.1722857; Fri, 25 Dec 2026 06:55:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgzCq-0004BY-2M; Fri, 25 Dec 2026 06:55:12 +0000
Received: by outflank-mailman (input) for mailman id 1549362;
 Fri, 25 Dec 2026 06:55:10 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xgzCo-0004Aa-F0
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 06:55:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgzCn-00F9YR-Fr
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 07:55:09 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e1310-e002-0a2a0a5209dd-0a2a4504dec2-36
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 07:55:07 +0100
Received: from [159.226.251.25] (helo=cstnet.cn)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e1348-b57f-0a2a45040019-9fe2fb1985a4-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 07:55:06 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-05 (Coremail) with SMTP id zQCowACH6kNHEy5rfyXNAA--.7383S5;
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
Message-ID: <179818170345.483489.16038455864914506336@otcaix.iscas.ac.cn>
In-Reply-To: <179818170345.483489.16704613739660927601@otcaix.iscas.ac.cn>
References: <179818170345.483489.16704613739660927601@otcaix.iscas.ac.cn>
Subject: [PATCH v2 2/2] xen/riscv: mask old value in _generic_cmpxchg()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:zQCowACH6kNHEy5rfyXNAA--.7383S5
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWkWr13Jr4fGrW7XryrWFg_yoW8AFy5pa
	98uw1UtrWkCr1Ska9aka47Xw45WasxCrWayry0yryjva98tayUXF98Z3429w4UJa92vFyS
	yFZ5Zryfuw1DXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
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
	Ja73UjIFyTuYvjxUvK0mUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-ebf023/1798181707-C0AD8B50-DB7DD9BF/0/0
X-purgate-type: clean
X-purgate-size: 1814
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In cmpxchg(), a negative signed 32-bit `old` value (e.g. (int32_t)-1,
also reachable through atomic_cmpxchg() which operates on `int`) is
sign-extended when converted to unsigned long before __cmpxchg() is
called.

On RV64, _generic_cmpxchg() zero-masks `ret` with `mask`
(`GENMASK(31, 0)`) inside the LR/SC loop, but passes the unmasked `old`
directly to `bne %[ret], %z[old_], 1f`. Because the upper 32 bits of
`ret` are zero while those of `old_` are all ones, the comparison always
fails, nothing is stored, and the returned `ret` equals `old` after the
cast to `*ptr`'s type, silently fooling the caller into thinking the
exchange succeeded.

Mask `old` with `mask` when passing `[old_]` to the inline assembly so
both operands of `bne` are consistently zero-extended.

Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Split out from v1 into its own patch per Oleksii Kurochko's review.
- Build-tested `XEN_TARGET_ARCH=3Driscv64` (`tiny64_defconfig`) and
  runtime-tested cmpxchg() on (int32_t)-1, (uint32_t)0x80000000, and
  (int64_t)-1 at -O1/-O2/-Os/-O3 under qemu-riscv64.

diff --git a/xen/arch/riscv/include/asm/cmpxchg.h b/xen/arch/riscv/include/as=
m/cmpxchg.h
index 59a0ed9..971e486 100644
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


