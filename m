Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D240606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=CVlHlzKX
Received: from list by lists.xenproject.org with outflank-mailman.1508785.1701659 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPV-0001EV-19; Tue, 01 Dec 2026 16:08:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508785.1701659; Tue, 01 Dec 2026 16:08:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPU-0001EO-UP; Tue, 01 Dec 2026 16:08:52 +0000
Received: by outflank-mailman (input) for mailman id 1508785;
 Tue, 01 Dec 2026 16:08:52 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <luca@edera.dev>) id 1xYQPU-0001De-2a
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:08:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQPT-00ErIQ-FB
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:08:51 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef0f6-e002-0a2a0a5209dd-0a2a4503ab90-32
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:51 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef113-fae8-0a2a45030019-d155802be194-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:51 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso106635875e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:08:51 -0800 (PST)
Received: from framework13.home ([2a01:e11:3:1ff0:831:b00b:e409:f875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm60426533f8f.46.2026.12.01.08.08.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:08:50 -0800 (PST)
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
        d=edera.dev; s=google; t=1796141331; x=1796746131; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PQmam26Z0NxPqNcPquNGmkiZ0H6EmzLUijMNDdY8/Gw=;
        b=CVlHlzKXBbCub9NNkeWpWZEgnJ1s6/hF5a3W/8+4teWef7+dH0t5rP4c4u46gsHZ4f
         eWJe7iD6wJEmYqjwZ0qIL9pYgaJjceV7Zh1LQ+UEzCRIUIwqlJUNi1QJDntzD4AF+mDF
         xI9RrN3B2p2KBv/gJCDwd2+KNEfvB+c1Xb1ygiEEMqQwNIv92aXb+jwXgRsq49LSyrnh
         emxwjDHS+WyETQbresxVyNS/GLETIFIeQOtzSJQ80qTcv/3uRaR3rCNVqhZI+BIB9+s3
         TbnNlsRPuXmOgdfXAnCLvtH3yczu9fCPOUf239O+3tCaH2MUKejuDe4xZPa8QEtcn6GI
         2NOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141331; x=1796746131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PQmam26Z0NxPqNcPquNGmkiZ0H6EmzLUijMNDdY8/Gw=;
        b=sU/grnbgP7eKniF4qpDTiM+JDzrzYCRCSrR6O7/Bfl4Ry1tF3V5250hmXMygQ0hKUN
         rmV9BP16vjpC6tR7LF0HPsK9RsVJjYHoIUVBQXywsqec8MVnEKE9cGJ30Qpdd8pjKUIP
         sgXMyH75KtZB3yAMIqBg0yQBlVeBJvllzZkZKkDMx0O40dX6jqN4NxfCcP2zvJlz2zza
         sp7+QpakqKp7l0lLezWyWct7NOH8Njdn7OHKEOorMkDZ0x2L8pTrGaEJxY42K0o0O9a5
         sU3fDKejFN2WoxxaUCZWAo20xYUsXHlo4Qn5mjMjLqqS/Ex+5bCGRPwiMfekl15PMCmA
         ULuw==
X-Gm-Message-State: APuU4Z8ehEY0DTd6Noyj561s71hguSYYxsoxDQahdeuF2T56aH3Ymc14
	6xKlVM3SG13Rncp9Ik01vIRK9estbVxMoWUjTIdiIrDscvmHf+aAWyvQVFbaJ30kZWZD9x2tOtE
	cH/9mbeI=
X-Gm-Gg: AZFdTZcBU95MH3OYg/j4reIn3Kz/uPF57ImNNNuSVU77FoNPIkuPM0JqEk6rXhbLxkI
	k9lUe9iQjt2BucC9N5RkyAnU43xCrLochvE78/kP7chBdhCEiqt3fsLXTXfsS6Yv40ucJ1pcCOd
	qeXNNPc3SLHoVecVs+NWSQwmmcvkDJeDuD7coxAr93Lt6libKgM63PmkZ9lgKAYgAQPsi7GK5Gw
	NJbl8TgcAUX0M2ooqQuVCkUWHTp+pzP3s7brV3xUFwEGYgen3tDH6mnVO7B2ZXOHwjKI+m8DFbh
	F2tH9BOtMSZEzinNX8ZXyDlJVnaFNIBx5fjcddJ6FLocVbTH9anW22/Baw60aylh//Xss4s04I1
	g0gudyuD3QAfHfgeOxQOuQ1srdhv6feeZXEgKz/bEgL8z0dg5eSbLIcK73lRJr7d0bA1CG5tDUn
	1rJ0j8z4biVrfQ8BIplU2wwvvrTkaLcJZim4UgMgebzOnruenYWwb+2jG0YetwXzlHgPL8jPNZ0
	FDhdVF891askRAyDidHA1uGimMrk9Age93+XXXi9rPOjE1cdRYLZe+ogMkAp9eyJFdyp0wUzYk+
	akX5ylXYQv/JjM92G848UciiADQ8QkmYB7Vd9SUJI8CVIsE=
X-Received: by 2002:a05:600c:8b5c:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bb8880f621mr821930185e9.17.1796141330751;
        Tue, 01 Dec 2026 08:08:50 -0800 (PST)
From: Luca Di Maio <luca@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Luca Di Maio <luca@edera.dev>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2 2/5] xen/arm64: use LSE in the atomic_t operations
Date: Tue,  1 Dec 2026 17:08:12 +0100
Message-ID: <20261201160817.466800-3-luca@edera.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160817.466800-1-luca@edera.dev>
References: <20261201160817.466800-1-luca@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1796141331-76CF84E9-E8F45B4F/0/0
X-purgate-type: clean
X-purgate-size: 3267
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a two-socket Graviton4 every pCPU of a socket spun in the exclusive
loop of atomic_add_return() on dom0's p2m rwlock, and dom0 hung at boot.
Use the LSE instruction for each operation when the CPU has it, with the
same barriers; CPUs without LSE keep the exclusive loops.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Luca Di Maio <luca@edera.dev>
---
 xen/arch/arm/include/asm/arm64/atomic.h | 55 +++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/xen/arch/arm/include/asm/arm64/atomic.h b/xen/arch/arm/include/asm/arm64/atomic.h
index 4460165295..a113401db6 100644
--- a/xen/arch/arm/include/asm/arm64/atomic.h
+++ b/xen/arch/arm/include/asm/arm64/atomic.h
@@ -22,6 +22,8 @@
 #ifndef __ARCH_ARM_ARM64_ATOMIC
 #define __ARCH_ARM_ARM64_ATOMIC
 
+#include <asm/arm64/lse.h>
+
 /*
  * AArch64 UP and SMP safe atomic ops.  We use load exclusive and
  * store exclusive to ensure that these are atomic.  We may loop
@@ -32,6 +34,14 @@ static inline void atomic_add(int i, atomic_t *v)
 	unsigned long tmp;
 	int result;
 
+	if (system_uses_lse_atomics()) {
+		asm volatile(__LSE_PREAMBLE
+"	stadd	%w1, %0"
+		: "+Q" (v->counter)
+		: "r" (i));
+		return;
+	}
+
 	asm volatile("// atomic_add\n"
 "1:	ldxr	%w0, %2\n"
 "	add	%w0, %w0, %w3\n"
@@ -46,6 +56,16 @@ static inline int atomic_add_return(int i, atomic_t *v)
 	unsigned long tmp;
 	int result;
 
+	if (system_uses_lse_atomics()) {
+		asm volatile(__LSE_PREAMBLE
+"	ldaddal	%w2, %w0, %1"
+		: "=&r" (result), "+Q" (v->counter)
+		: "r" (i)
+		: "memory");
+		smp_mb();
+		return (int)((unsigned int)result + i);
+	}
+
 	asm volatile("// atomic_add_return\n"
 "1:	ldxr	%w0, %2\n"
 "	add	%w0, %w0, %w3\n"
@@ -64,6 +84,14 @@ static inline void atomic_sub(int i, atomic_t *v)
 	unsigned long tmp;
 	int result;
 
+	if (system_uses_lse_atomics()) {
+		asm volatile(__LSE_PREAMBLE
+"	stadd	%w1, %0"
+		: "+Q" (v->counter)
+		: "r" (-(unsigned int)i));
+		return;
+	}
+
 	asm volatile("// atomic_sub\n"
 "1:	ldxr	%w0, %2\n"
 "	sub	%w0, %w0, %w3\n"
@@ -78,6 +106,16 @@ static inline int atomic_sub_return(int i, atomic_t *v)
 	unsigned long tmp;
 	int result;
 
+	if (system_uses_lse_atomics()) {
+		asm volatile(__LSE_PREAMBLE
+"	ldaddal	%w2, %w0, %1"
+		: "=&r" (result), "+Q" (v->counter)
+		: "r" (-(unsigned int)i)
+		: "memory");
+		smp_mb();
+		return (int)((unsigned int)result - i);
+	}
+
 	asm volatile("// atomic_sub_return\n"
 "1:	ldxr	%w0, %2\n"
 "	sub	%w0, %w0, %w3\n"
@@ -96,6 +134,14 @@ static inline void atomic_and(int m, atomic_t *v)
 	unsigned long tmp;
 	int result;
 
+	if (system_uses_lse_atomics()) {
+		asm volatile(__LSE_PREAMBLE
+"	stclr	%w1, %0"
+		: "+Q" (v->counter)
+		: "r" (~m));
+		return;
+	}
+
 	asm volatile("// atomic_and\n"
 "1:	ldxr	%w0, %2\n"
 "	and	%w0, %w0, %w3\n"
@@ -112,6 +158,15 @@ static inline int atomic_cmpxchg(atomic_t *v, int old, int new)
 
 	smp_mb();
 
+	if (system_uses_lse_atomics()) {
+		asm volatile(__LSE_PREAMBLE
+"	cas	%w0, %w2, %1"
+		: "+r" (old), "+Q" (v->counter)
+		: "r" (new));
+		smp_mb();
+		return old;
+	}
+
 	asm volatile("// atomic_cmpxchg\n"
 "1:	ldxr	%w1, %2\n"
 "	cmp	%w1, %w3\n"
-- 
2.47.3


