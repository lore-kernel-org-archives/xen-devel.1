Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ABB606A321
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 15:45:02 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1549922.1722995 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh7TF-0007Ul-NG; Fri, 25 Dec 2026 15:44:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549922.1722995; Fri, 25 Dec 2026 15:44:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh7TF-0007Ue-K3; Fri, 25 Dec 2026 15:44:41 +0000
Received: by outflank-mailman (input) for mailman id 1549922;
 Fri, 25 Dec 2026 15:44:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>) id 1xh7TE-0007UM-BM
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 15:44:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh7TD-0085tX-10
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 16:44:39 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e8f64-bab6-0a2a0a5309dd-0a2a45099c7e-0
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 16:44:36 +0100
Received: from [159.226.251.21] (helo=cstnet.cn)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 6b2e8f62-be1a-0a2a45090019-9fe2fb15af3c-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 16:44:36 +0100
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-01 (Coremail) with SMTP id qwCowADnru5hjy5rEHbJAA--.53773S5;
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
Subject: [PATCH v3 2/2] xen/riscv: mask old value in _generic_cmpxchg()
Date: Fri, 25 Dec 2026 15:44:33 -0000
Message-ID: <179821347326.1054975.16049353955935652997@otcaix.iscas.ac.cn>
In-Reply-To: <179821347317.1054975.10772183927964453912@otcaix.iscas.ac.cn>
References: <179821347317.1054975.10772183927964453912@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID:qwCowADnru5hjy5rEHbJAA--.53773S5
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWkWr13Jr4fGrW7XryrWFg_yoW8XrWkpa
	9rCw1UKFWkCr1SkF9a9a47Z3y8WasxC3ySvryvvryjvayDtayUXF98Z3yUWr4UJa92vF1S
	ya98Zrn3uwn8XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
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
	xhVjvjDU0xZFpf9x07bVxhLUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-purgate-ID: tlsNG-bad1c0/1798213476-BC6CA034-DEF1ADF4/0/0
X-purgate-type: clean
X-purgate-size: 1549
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
cast to `*ptr`'s type, silently losing the update.

Mask `old` with `mask` when passing it to the inline assembly.

Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v3:
- Add Reviewed-by from Oleksii Kurochko.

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


