Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD47606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=nin9bmbb
Received: from list by lists.xenproject.org with outflank-mailman.1508787.1701678 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPb-0001kW-Gq; Tue, 01 Dec 2026 16:08:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508787.1701678; Tue, 01 Dec 2026 16:08:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPb-0001kH-Cl; Tue, 01 Dec 2026 16:08:59 +0000
Received: by outflank-mailman (input) for mailman id 1508787;
 Tue, 01 Dec 2026 16:08:58 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <luca@edera.dev>) id 1xYQPa-0001f0-5J
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:08:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQPZ-00ErNT-Ht
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:08:57 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef110-e002-0a2a0a5209dd-0a2a4504b4de-22
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:57 +0100
Received: from [209.85.128.54] (helo=mail-wm1-f54.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef119-b57f-0a2a45040019-d1558036a526-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:57 +0100
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so152503655e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:08:57 -0800 (PST)
Received: from framework13.home ([2a01:e11:3:1ff0:831:b00b:e409:f875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm60426533f8f.46.2026.12.01.08.08.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:08:56 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1796141337; x=1796746137; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vLhUIRBt4y5uDDya8KhqZTo/KHVhlEiHBpLxjgCzjJI=;
        b=nin9bmbbIfswG4pk4Shd0KZAZRuWDOf9IkzZobaKyrTU05IHjjmQ+myZS8WGVEL2hr
         Zb6IHT9Qc9svtXUAdGcDoYEEIfo/WcXCGzgIVd9HenNXvmFu4MREr0yrvo/wCrgfc5e2
         j+j19ye7GFykXY4p7uafiFkiq3wkIeVd47n+MuWbnRPoiRTjDKOlCPITZILZ2oTwIsKg
         fFTwwSOwqJ/07TUIwlaZOEKelv9OIswBYxJP36jYknjmUXi9g/yBaQDC1nB73Cu79OZ+
         CA+Hqz7bsIZ8kLrrvrJl5ov+gU6oMdieMarNIgJZp1YRcehy9Hfy06XRG/GSzXyg9InS
         e7eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141337; x=1796746137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vLhUIRBt4y5uDDya8KhqZTo/KHVhlEiHBpLxjgCzjJI=;
        b=E8nSZVUPSFo4e4PrSX55HkWIvsUseBQK5jQPrypop/h9pWhUUXhYOmttXAfRP6LQ30
         U49U3kKnY+IosCuu1n6Wxe+9rQhltByfZ363EbpqXe+sdMmhenpRNPYu6/cyWXrfT4W9
         9Y/kvqc1xFkk18OaVU6BS4rywoDJYRybx20cwQRe0uKzho91aKeLJ+iHFFcyZe93o5a7
         gHbYiVM7Vue2LNo/TiSoOH04N0zcTsQ/B+X66u1kFgStsPbZGnDTYoKmpLJuyx6KomgL
         4n1fgBiUSDrA5/VeACV1ecAkiiveDnm1hezv8Q5boG7Nt8cw4MAGpI3EgTRL+jJdnpwZ
         fN9w==
X-Gm-Message-State: APuU4Z9KXL8ePOdl0RLn/ARSo4YD1y/+PvnQW+Bk1wt20jTfwj/LDePD
	e0jYLOzvWmzKdfYBGV4p9ZU0m6IrSgR/s1FZX6qRG83q2mMDKf+FNqqNVwnUKVbIrNrUIxySbN+
	t8xi+ezM=
X-Gm-Gg: AZFdTZdLna0gqzqlMKlGBoaT9qXw0KtsNSCUDDYbjCYWIJi7mwhl6ijeTo4vgxIitGo
	kG3WildR+0AN6pR6O91au3mpuGg7i4o+nYpyurUEyhi6ZMoVqks7xFbBKeabQi20wBCQuX2dMiu
	8KsucI9cly+Dmr0DJqKZGOHtgmOqr/j3HojBAQ4Y2p+hIT6j7d0OARgEOLi8ozZA5jTwazJ3+Tw
	GtXHTGc6FKKFsYBwRuJPkw+sZw9U0LuEPywLQijqjAS+B2qcmYYDN0US6AR7WTRCdb+gEaliFsA
	seKavOv8yZltcD99yCjVfQYfLKy7ItOscvPgrwANx7mwbKR3naL2ZOH5TxydHLChhSYZxte7hv7
	QBLQGYZgZ2YBkkuUq+Ic0w3Wy9oEd7mgvetPixvJj/SJbjezA6RDyj4XDfZ876miMqYhh003AD0
	mScdUtf95Wud0L9/dihe8Ll0FEb/kvIdl1+Urn/xzBgs5O5n/dzN2xnsT3P8mrAbYkz34ZYrqrE
	rxBwhogvKPIInfBjrquL2isfUbfw2QklS+KtM96Y144kWq9Z18GI6mNPkdXTC4nX7kf2Waai27P
	50fl3nIhqWgsKuG6IZCLjtOExGQWUNWkVqZAvYsyKz16ORg=
X-Received: by 2002:a05:600c:16c9:b0:4bb:7ad9:311d with SMTP id 5b1f17b1804b1-4bb861692a1mr558372375e9.19.1796141336845;
        Tue, 01 Dec 2026 08:08:56 -0800 (PST)
From: Luca Di Maio <luca@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Luca Di Maio <luca@edera.dev>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2 4/5] xen/arm64: use LSE in the bitops
Date: Tue,  1 Dec 2026 17:08:14 +0100
Message-ID: <20261201160817.466800-5-luca@edera.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160817.466800-1-luca@edera.dev>
References: <20261201160817.466800-1-luca@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796141337-C28C9B50-668FDA97/0/0
X-purgate-type: clean
X-purgate-size: 5755
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As for the atomic_t operations, use ST{SET,CLR,EOR} and
LD{SET,CLR,EOR}AL when the CPU has LSE, with the same barriers; the
macros take the LSE operation as a new argument. The _timeout variants
now succeed on their first try.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Luca Di Maio <luca@edera.dev>
---
 xen/arch/arm/arm64/lib/bitops.c | 47 +++++++++++++++++++++++++++------
 1 file changed, 39 insertions(+), 8 deletions(-)

diff --git a/xen/arch/arm/arm64/lib/bitops.c b/xen/arch/arm/arm64/lib/bitops.c
index 275a780329..0153e4f68b 100644
--- a/xen/arch/arm/arm64/lib/bitops.c
+++ b/xen/arch/arm/arm64/lib/bitops.c
@@ -15,6 +15,7 @@
  */
 
 #include <xen/bitops.h>
+#include <asm/arm64/lse.h>
 #include <asm/system.h>
 
 /*
@@ -28,7 +29,7 @@
  * XXX: Rework the interface to use unsigned int.
  */
 
-#define bitop(name, instr)                                                  \
+#define bitop(name, instr, lse_op)                                          \
 static always_inline bool int_##name(int nr, volatile void *p, bool timeout,\
                                      unsigned int max_try)                  \
 {                                                                           \
@@ -37,6 +38,15 @@ static always_inline bool int_##name(int nr, volatile void *p, bool timeout,\
     const uint32_t mask = BITOP_MASK((unsigned int)nr);                     \
     unsigned long res, tmp;                                                 \
                                                                             \
+    if ( system_uses_lse_atomics() )                                        \
+    {                                                                       \
+        asm volatile ( __LSE_PREAMBLE                                       \
+                       "   st" #lse_op "   %w1, %0\n"                       \
+                       : "+Q" (*ptr)                                        \
+                       : "r" (mask) );                                      \
+        return true;                                                        \
+    }                                                                       \
+                                                                            \
     do                                                                      \
     {                                                                       \
         asm volatile ("// " __stringify(name) "\n"                          \
@@ -64,7 +74,7 @@ bool name##_timeout(int nr, volatile void *p, unsigned int max_try)         \
     return int_##name(nr, p, true, max_try);                                \
 }
 
-#define testop(name, instr)                                                 \
+#define testop(name, instr, lse_op)                                         \
 static always_inline bool int_##name(int nr, volatile void *p, int *oldbit, \
                                      bool timeout, unsigned int max_try)    \
 {                                                                           \
@@ -74,6 +84,18 @@ static always_inline bool int_##name(int nr, volatile void *p, int *oldbit, \
     const uint32_t mask = BITOP_MASK(bit);                                  \
     unsigned long res, tmp;                                                 \
                                                                             \
+    if ( system_uses_lse_atomics() )                                        \
+    {                                                                       \
+        asm volatile ( __LSE_PREAMBLE                                       \
+                       "   ld" #lse_op "al %w2, %w0, %1\n"                  \
+                       : "=&r" (tmp), "+Q" (*ptr)                           \
+                       : "r" (mask)                                         \
+                       : "memory" );                                        \
+        dmb(ish);                                                           \
+        *oldbit = (tmp >> bit) & 1;                                         \
+        return true;                                                        \
+    }                                                                       \
+                                                                            \
     do                                                                      \
     {                                                                       \
         asm volatile ("// " __stringify(name) "\n"                          \
@@ -112,19 +134,28 @@ bool name##_timeout(int nr, volatile void *p,                               \
     return int_##name(nr, p, oldbit, true, max_try);                        \
 }
 
-bitop(change_bit, eor)
-bitop(clear_bit, bic)
-bitop(set_bit, orr)
+bitop(change_bit, eor, eor)
+bitop(clear_bit, bic, clr)
+bitop(set_bit, orr, set)
 
-testop(test_and_change_bit, eor)
-testop(test_and_clear_bit, bic)
-testop(test_and_set_bit, orr)
+testop(test_and_change_bit, eor, eor)
+testop(test_and_clear_bit, bic, clr)
+testop(test_and_set_bit, orr, set)
 
 static always_inline bool int_clear_mask16(uint16_t mask, volatile uint16_t *p,
                                            bool timeout, unsigned int max_try)
 {
     unsigned long res, tmp;
 
+    if ( system_uses_lse_atomics() )
+    {
+        asm volatile ( __LSE_PREAMBLE
+                       "   stclrh  %w1, %0\n"
+                       : "+Q" (*p)
+                       : "r" (mask) );
+        return true;
+    }
+
     do
     {
         asm volatile ("//  int_clear_mask16\n"
-- 
2.47.3


