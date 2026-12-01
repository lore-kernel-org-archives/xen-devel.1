Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CD9606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=LjXyB5ZW
Received: from list by lists.xenproject.org with outflank-mailman.1508790.1701685 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPd-00020I-NN; Tue, 01 Dec 2026 16:09:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508790.1701685; Tue, 01 Dec 2026 16:09:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPd-000207-KO; Tue, 01 Dec 2026 16:09:01 +0000
Received: by outflank-mailman (input) for mailman id 1508790;
 Tue, 01 Dec 2026 16:08:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <luca@edera.dev>) id 1xYQPb-0001nB-Sa
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:08:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQPb-00ErMf-8q
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:08:59 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef10f-bab6-0a2a0a5309dd-0a2a450cca7e-32
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:59 +0100
Received: from [209.85.221.52] (helo=mail-wr1-f52.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef11b-f479-0a2a450c0019-d155dd34cccf-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:59 +0100
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so10935268f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:08:59 -0800 (PST)
Received: from framework13.home ([2a01:e11:3:1ff0:831:b00b:e409:f875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm60426533f8f.46.2026.12.01.08.08.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:08:58 -0800 (PST)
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
        d=edera.dev; s=google; t=1796141339; x=1796746139; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ6q5JFAKLwzgyyTbU3ej2UaVQIUZXaw93a3yaE4iPY=;
        b=LjXyB5ZWaGNJZgEOLfk46tm1iGvQEEk1CdXTv+pf5NQUICkRPtS+oa/RQOS9DwrlSs
         Ad4gze1rkB36degXZKXJlKtcMcyxJKMUSs5QqckZ4af1mOPivFJKh+C8kuFk7M7ozucb
         fpC6vKteYKhA523643edoBuso7prSZ2v6v4VQv9WMaFdytN4v/UpbKvvdrH4Q5MgX2y2
         AIpfWb/Hfjd25D1oeKDIe99TKAth854/K+IRxicDKhtWrf+fTkUADClSgvlr7QjDrEZx
         VIxmiPmjGqiPwPwlLoMSWgBFAqQAxfcb2XW8teQzXM/eu7iqhMbOQ+J/Up+BcIjPL18f
         TGew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141339; x=1796746139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ6q5JFAKLwzgyyTbU3ej2UaVQIUZXaw93a3yaE4iPY=;
        b=fB+8brKNzD/zkN//Efa3/kTWgOiu5T+UgvZKBRqOHP4mvUZwv7vx9bTVY3RtCMkQ5U
         vdSpzecQAvv8DGAoVDqtVvZ6LZiLUe1qDZHxU2SNSdiekUInADrWDVQp6+ZPe/B9/Dcg
         n/6IHttSubbDiPKyYXQM3fcBNeDVX5ns9sY0NdJldvp0a5goE/hrzrl4C1G8jgK0dcFs
         0lyOVICtnm6ievqZkBx5G7745SSKOYXqXfOd5iTFTTyk1h86SAk/ZeI513BFDL5sD3Iz
         79iGvzmIskisWeAZXJ5HuW9r2n6S8aaOwKRCSIfPS91t4FSk3Qjb7vxUT8KC4pU0k7Nb
         LPgQ==
X-Gm-Message-State: APuU4Z+sUojqkWTuob7ppZC3gREC9oVdiBG2M6b8D2Wmv/AIx0soQkkr
	WWjyc7v7h9gmFaIco0YAzsGSqUUzKjdVmXTaPwHoxaRQikDJEsGu+4VJAMgTCeihny7HvLeuYhy
	SSktF0YM=
X-Gm-Gg: AZFdTZddGNNeA9+Yt2KtQTgjruH0z3o/yCYlRIyTMaTxPcMJWD96FNLZ5Ts6piuE1Ap
	qSs4yNvnjzWfy0uwbCsBHitt4oYiH5b1gWRYCz5ALQEE6W8r/yxuuDr/zRzXzfOgrAnetBUURTB
	Zk1gk6GUssSJj/n0VDV5lr4rkQxBKjukYWT7wOF6RJ+ZEQyGZIrbZUT7ivVro5XJsJfzeIK72uc
	h7/T01DZaOhJRojyl/cP/sD/2nPkzY19pE3UYdQTTKSGB0qRuIYDkWWOyut4TbqV/nQ2eGy6qbH
	ZsS/5He/4zF0KOvF3eHwSEqkNsDjd0kwE8OwYA2g9oe+5R6bHhf4mpwN4yLY2hx7fkcwvZeTi+C
	AJF+KL7LjIyQX4JC/nhnSV/fEzcrQ/rA7+7mIVFBfzcw+ITWVmTRjPBNbO12q6iFwSlpR6lkaqv
	llNFDnm+phOofcsNi/WJ8fYnBpXVl+bY9J8fVKwHbqWIu5gdRVFfucgkcEXXcQIZOmZb9fchc9m
	dNRDXkDPx8WhhpocvHFE0Bf/WSutgtl273xe7qciajMnV24EovyC9iy0J8Jb8NK5LNn84W8kKCL
	aj3/ZHNds+gNcWWMmYaAnQubJGQ=
X-Received: by 2002:a5d:64eb:0:b0:4ae:e824:1fa8 with SMTP id ffacd0b85a97d-4aee8241fc9mr59850741f8f.9.1796141338515;
        Tue, 01 Dec 2026 08:08:58 -0800 (PST)
From: Luca Di Maio <luca@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Luca Di Maio <luca@edera.dev>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2 5/5] xen/arm64: use LSE for arch_fetch_and_add()
Date: Tue,  1 Dec 2026 17:08:15 +0100
Message-ID: <20261201160817.466800-6-luca@edera.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160817.466800-1-luca@edera.dev>
References: <20261201160817.466800-1-luca@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1796141339-51936A5B-D32699C6/0/0
X-purgate-type: clean
X-purgate-size: 2200
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The spinlock tickets come from __sync_fetch_and_add(), which the
compiler builds from an exclusive loop for Armv8.0. On arm64, use
LDADDAL when the CPU has LSE and the builtin otherwise; the builtin
macro is now arm32 only, as it would replace the arm64 function.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Luca Di Maio <luca@edera.dev>
---
 xen/arch/arm/include/asm/arm64/system.h | 20 ++++++++++++++++++++
 xen/arch/arm/include/asm/system.h       |  2 ++
 2 files changed, 22 insertions(+)

diff --git a/xen/arch/arm/include/asm/arm64/system.h b/xen/arch/arm/include/asm/arm64/system.h
index 2e2ee212a1..4cf3295b16 100644
--- a/xen/arch/arm/include/asm/arm64/system.h
+++ b/xen/arch/arm/include/asm/arm64/system.h
@@ -3,6 +3,7 @@
 #define __ASM_ARM64_SYSTEM_H
 
 #include <asm/arm64/cmpxchg.h>
+#include <asm/arm64/lse.h>
 
 /* Uses uimm4 as a bitmask to select the clearing of one or more of
  * the DAIF exception mask bits:
@@ -58,6 +59,25 @@ static inline int local_fiq_is_enabled(void)
     return !(flags & PSR_FIQ_MASK);
 }
 
+/* For Armv8.0 the compiler builds the builtin from an LL/SC loop. */
+static always_inline uint32_t arch_fetch_and_add(volatile uint32_t *ptr,
+                                                 uint32_t v)
+{
+    if ( system_uses_lse_atomics() )
+    {
+        uint32_t old;
+
+        asm volatile ( __LSE_PREAMBLE
+                       "ldaddal %w2, %w0, %1"
+                       : "=&r" (old), "+Q" (*ptr)
+                       : "r" (v)
+                       : "memory" );
+        return old;
+    }
+
+    return __sync_fetch_and_add(ptr, v);
+}
+
 #endif
 /*
  * Local variables:
diff --git a/xen/arch/arm/include/asm/system.h b/xen/arch/arm/include/asm/system.h
index 65d5c8e423..b988f79102 100644
--- a/xen/arch/arm/include/asm/system.h
+++ b/xen/arch/arm/include/asm/system.h
@@ -58,7 +58,9 @@ static inline int local_abort_is_enabled(void)
     return !(flags & PSR_ABT_MASK);
 }
 
+#ifdef CONFIG_ARM_32
 #define arch_fetch_and_add(x, v) __sync_fetch_and_add(x, v)
+#endif
 
 extern struct vcpu *__context_switch(struct vcpu *prev, struct vcpu *next);
 
-- 
2.47.3


