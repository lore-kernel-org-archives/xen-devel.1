Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDD9606A32C
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=VzHoQf1Q
Received: from list by lists.xenproject.org with outflank-mailman.1508786.1701668 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPZ-0001V1-9R; Tue, 01 Dec 2026 16:08:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508786.1701668; Tue, 01 Dec 2026 16:08:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPZ-0001Us-5E; Tue, 01 Dec 2026 16:08:57 +0000
Received: by outflank-mailman (input) for mailman id 1508786;
 Tue, 01 Dec 2026 16:08:56 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <luca@edera.dev>) id 1xYQPY-0001Tw-Ao
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:08:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQPX-00ErMf-NJ
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:08:55 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef10f-bab6-0a2a0a5309dd-0a2a450cca7e-28
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:55 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef117-f479-0a2a450c0019-d155dd32c17a-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:55 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so8064716f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:08:55 -0800 (PST)
Received: from framework13.home ([2a01:e11:3:1ff0:831:b00b:e409:f875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm60426533f8f.46.2026.12.01.08.08.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:08:54 -0800 (PST)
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
        d=edera.dev; s=google; t=1796141335; x=1796746135; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJcdIHhdSiNNXiU33fth5GqRv/vVAuLtfjrSSizbOTk=;
        b=VzHoQf1QXUZcjeWIAc4BkkkS6UVoepb+vQ9Ib2rFBsrAmjKeRErhiLmKJp4l1JEq0d
         krpk2YdtEuf7FnPzrpdCxJRoYoiRaFwsJjxOR3kBwdJndHt3NuvODOTRQbE4suMX3HNU
         Q1VTNAzaddOvnh56nvGzGTVCuyBdN6MQtgVgdIBeUQNRXQkOtj/a3UhDP0uv0cPaiiKb
         ZRJDuWy5aFpXuTwDAze0QdQ8BMGDXb+ckDZyEurOkA/Ty+YFsLKqptCh66kVgZW8v23t
         K7gSsY7oHGPFoAauziwa/PCxA+UcmTmv6G8Msf7a+a5WBq7cLgvr+l6fggB4quFAoGTO
         N2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141335; x=1796746135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJcdIHhdSiNNXiU33fth5GqRv/vVAuLtfjrSSizbOTk=;
        b=MahZxXm0EWdPV0tfPaobEBPKz3a9W6+m/yK03lgs7lINjREYW+AA3m8QUb0773y9Uk
         w6dk2TPSt5unoJpvZX2UeVmWxtmF8PHrHOk2Org8fia8PZnsl3z8qdLPjXwG/B9MGZqn
         qS8q/GarX4UK+0aZcK6RePkwoaj4v9zod+Zv92WWoatJfvVHt+OcabDAFNo2OOMvihY7
         b5tNXZ6L19cUKi7jxPb79CeIZe5hwISxEQ1nIAJ4tstsJZU0YRp4Rk5Nr4jZSSRy6moE
         Q9vnEB1EJggq9DtsY/NMjxCfrObi3OQa5K07THwqZVLp9QdaW87r5CRioPeKejoWVukf
         mJvQ==
X-Gm-Message-State: APuU4Z/NuZlfNVShyn3+XaijwgTmP96phl42uhM+oKVaK+1El4QeC5DI
	yXUbaqwV8hl/ERRMzYaGPt0EOWeEaWcV76gVYMIaOhW7NqKH7m6Gotzs7W7pTeNoZ925HkgwAKc
	0mHfEEqU=
X-Gm-Gg: AZFdTZfj4CBnTB9sIHpJJ+CBbTtY2KfXoASDw7nhr1iQaE9ZT9sT2bMInNj8ya4Q8RI
	ZG0i48/aXP09nXvAjfhqUK3TC+oAz2EYR8STZTuMzXlJkd4HNwyY8Pam6NsMZB1E+BrqO1cYoBZ
	BiRaT/sqDquAeuOMbuPZJ+ZOruol9JM47589CdY+PTXP4KMHrTJu6b0XRqx1mlZVQE29Ct9pljl
	7MWrvydlDNi2120YuOYjWvujfEW3MGsCevG2z5AlfwbvIH1K39GfdWLMxKVgs341YugXIZuVfKt
	DjuoEXOsOsyYqBk7B3UU94Ag4rFUQzJQNM6qxifayumqaOn0WVlhzCl2Oa3p6cCw2dVUs+t8O6X
	YaqTVRhrvPMffXdQeHBuM0Wr+SlevN59tpi2SYkyi+v+/tORLI5+LckYzzpjqRXt3l1PXCQjGpG
	BLEZLIV24VUcbj5hVJWzELfcZsC8SN+conJf2SV7UeZ/WSjVDRl+kVonZToqsNVHXBHUKVKjQhT
	WXFUctJYTu5L6/2ivw9akQIA4wLon8n8qLUeKs2p1eLl9wRyFbJ8lF4p0HUtPFIj0Qp2eBVu7xV
	Pc4RyXw4SCb7R/ub6V2HIES3/Q==
X-Received: by 2002:a05:6000:2403:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4abf0ca8557mr73251294f8f.10.1796141334973;
        Tue, 01 Dec 2026 08:08:54 -0800 (PST)
From: Luca Di Maio <luca@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Luca Di Maio <luca@edera.dev>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2 3/5] xen/arm64: use LSE in xchg() and cmpxchg()
Date: Tue,  1 Dec 2026 17:08:13 +0100
Message-ID: <20261201160817.466800-4-luca@edera.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160817.466800-1-luca@edera.dev>
References: <20261201160817.466800-1-luca@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1796141335-766DEA5B-9BC1ABC3/0/0
X-purgate-type: clean
X-purgate-size: 3029
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As for the atomic_t operations, use SWPAL and CAS when the CPU has LSE,
with the same barriers. A CAS cannot fail spuriously, so the _timeout
variants used by guest atomics succeed on their first try.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Luca Di Maio <luca@edera.dev>
---
 xen/arch/arm/include/asm/arm64/cmpxchg.h | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/xen/arch/arm/include/asm/arm64/cmpxchg.h b/xen/arch/arm/include/asm/arm64/cmpxchg.h
index f160e8e7bc..442b6e1698 100644
--- a/xen/arch/arm/include/asm/arm64/cmpxchg.h
+++ b/xen/arch/arm/include/asm/arm64/cmpxchg.h
@@ -2,6 +2,7 @@
 #define __ASM_ARM64_CMPXCHG_H
 
 #include <xen/bug.h>
+#include <asm/arm64/lse.h>
 
 extern void __bad_xchg(volatile void *ptr, int size);
 
@@ -11,6 +12,14 @@ static inline unsigned long __xchg(unsigned long x, volatile void *ptr, int size
 
 	switch (size) {
 	case 1:
+		if (system_uses_lse_atomics()) {
+			asm volatile(__LSE_PREAMBLE
+			"	swpalb	%w2, %w0, %1"
+				: "=&r" (ret), "+Q" (*(volatile u8 *)ptr)
+				: "r" (x)
+				: "memory");
+			break;
+		}
 		asm volatile("//	__xchg1\n"
 		"1:	ldxrb	%w0, %2\n"
 		"	stlxrb	%w1, %w3, %2\n"
@@ -20,6 +29,14 @@ static inline unsigned long __xchg(unsigned long x, volatile void *ptr, int size
 			: "memory");
 		break;
 	case 2:
+		if (system_uses_lse_atomics()) {
+			asm volatile(__LSE_PREAMBLE
+			"	swpalh	%w2, %w0, %1"
+				: "=&r" (ret), "+Q" (*(volatile u16 *)ptr)
+				: "r" (x)
+				: "memory");
+			break;
+		}
 		asm volatile("//	__xchg2\n"
 		"1:	ldxrh	%w0, %2\n"
 		"	stlxrh	%w1, %w3, %2\n"
@@ -29,6 +46,14 @@ static inline unsigned long __xchg(unsigned long x, volatile void *ptr, int size
 			: "memory");
 		break;
 	case 4:
+		if (system_uses_lse_atomics()) {
+			asm volatile(__LSE_PREAMBLE
+			"	swpal	%w2, %w0, %1"
+				: "=&r" (ret), "+Q" (*(volatile u32 *)ptr)
+				: "r" (x)
+				: "memory");
+			break;
+		}
 		asm volatile("//	__xchg4\n"
 		"1:	ldxr	%w0, %2\n"
 		"	stlxr	%w1, %w3, %2\n"
@@ -38,6 +63,14 @@ static inline unsigned long __xchg(unsigned long x, volatile void *ptr, int size
 			: "memory");
 		break;
 	case 8:
+		if (system_uses_lse_atomics()) {
+			asm volatile(__LSE_PREAMBLE
+			"	swpal	%2, %0, %1"
+				: "=&r" (ret), "+Q" (*(volatile u64 *)ptr)
+				: "r" (x)
+				: "memory");
+			break;
+		}
 		asm volatile("//	__xchg8\n"
 		"1:	ldxr	%0, %2\n"
 		"	stlxr	%w1, %3, %2\n"
@@ -75,6 +108,14 @@ static inline bool __cmpxchg_case_##name(volatile void *ptr,		\
 	unsigned long oldval;						\
 	unsigned long res;						\
 									\
+	if (system_uses_lse_atomics()) {				\
+		asm volatile(__LSE_PREAMBLE				\
+		"	cas" #sz "	%" #w "0, %" #w "2, %1"		\
+		: "+r" (*old), "+Q" (*(volatile unsigned long *)ptr)	\
+		: "r" (new));						\
+		return true;						\
+	}								\
+									\
 	do {								\
 		asm volatile("// __cmpxchg_case_" #name "\n"		\
 		"	ldxr" #sz "	%" #w "1, %2\n"			\
-- 
2.47.3


