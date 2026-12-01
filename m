Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCE7606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=aIiJfFgj
Received: from list by lists.xenproject.org with outflank-mailman.1508784.1701650 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPR-0000zf-L7; Tue, 01 Dec 2026 16:08:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508784.1701650; Tue, 01 Dec 2026 16:08:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQPR-0000zU-Hm; Tue, 01 Dec 2026 16:08:49 +0000
Received: by outflank-mailman (input) for mailman id 1508784;
 Tue, 01 Dec 2026 16:08:48 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <luca@edera.dev>) id 1xYQPQ-0000z4-6I
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:08:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQPP-00ErGx-Iq
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:08:47 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef104-bab6-0a2a0a5309dd-0a2a4506e0ce-30
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:47 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef10f-195a-0a2a45060019-d1558031b8b0-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:08:47 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so123479885e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:08:47 -0800 (PST)
Received: from framework13.home ([2a01:e11:3:1ff0:831:b00b:e409:f875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm60426533f8f.46.2026.12.01.08.08.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:08:46 -0800 (PST)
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
        d=edera.dev; s=google; t=1796141327; x=1796746127; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8FQh79bVrEY9ADVxYO8bsFMA1cI5A8tmqZ51bkoS83k=;
        b=aIiJfFgjSKCbpXAb5tmzjXZafRoPNnVa1ksb4M+Qe007cIUS32llNtyEDQ2/5NlLwV
         gSern0O+cwnagjfwdsSn9IuH2YhEose42sHytG0UNC0XdY3eFb5cFkkxy1Y94tIVH3V1
         RIGCniH8Hfu2RXHJZwCdp9ZsHTjUjirecPwovqPn7E/v5kKJIqWKK92UrTSeiJQnQLPC
         Q0LiELB/LITT6odlEEjbBAV1hEm2a92C0mFjZTZ52Y+0NPs37oLA818iohncoFdPy1ja
         RfrzrCcn07UVj4VfGYM7KeBchBRbMgv47BPj4q4HMHvqvK72jGzvTd4c+W0kIo5r8CKo
         NlqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141327; x=1796746127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8FQh79bVrEY9ADVxYO8bsFMA1cI5A8tmqZ51bkoS83k=;
        b=X195GibZz6OiQMFbh3YgRT460KDfeuzY1j7ihnO6n/YGo72ZZ8mfOotwqAMam+fxgC
         bXJzwOLGP8Nxl292mEFeqqWLH1GVPSjBkIr3raH3tCuCh+7xsCJG+Efj0wq75/rNWziW
         DZRX5cSZuIbe/ILfDB0HFX4yg9aQLhXRhoYqV5arn4WHD65PhJ6Nuq8Yxn62ZGM/qthD
         40JFCIccFU8AEEQBUKOUqvCjKCgmSVdQOdUWiqjqztX3vwBZkxCuWiWM9hHaheyHsebH
         jb4d6gdFAgn6VZIVvF0MNOfC1pyYyvqOPVAmNu8eKBqbbHkSuuoSOFYq0z2iHH4Nsalr
         RA4Q==
X-Gm-Message-State: APuU4Z/g+W76FPopStzdUPux/Y5dAy37xnCRO4afeQ22JtDMfFhBSScl
	95R3GF6jYhJ9XjpuFkSSIfRQezTBhHrBclrjdSZ4lulCDNKOIPuR0HjTMOawQPDwRsj6fqdQWN9
	ku5DpT/I=
X-Gm-Gg: AZFdTZc/TqJLSK93PJ2NRSMzYoRRU/7rAws8Jhb7EPJh/Uqyr8UyWLTUbMtZ+6tDMe4
	KpvKWpsT4JNaAgc5ZaXkQh/w1f3inkSJt78ce9J0x+AowGEGy7aYtbIu8F5WUFB0VCwqIEouJhm
	wqMPfmTr2oUE6MB7B9BWORUobgD2vKkGL5vP3Nx8WfBQdR0ppxVR8dFQ1Lo5eKbZzbicQSfTatI
	ntjTlMD3Aya6I97A+/I01kY8rKQ/8C8wLrUyaOzWwdoD2lYY6OsI+DDNUJEBcCyRBoqcOdTlGq7
	W4OGw0M/KdAYOt3BPowEDpAMrhjxCbtT/QZezQ9cZVcWiWJYoecGoQoJzr1vYLMbtnVjBhsBLp3
	J0+ktS73NtivFpi454WtHkzPui+QsYrzHtFw+wNxT5EIzABvZbpYxqajNrJ29uuGVCsO2oDwfff
	zT1wXo8HFyrZ1f/f69iLn4dR375aEdb0tJuCCORkihp/Nr8Dzo6OFo/mDRAOgJFOrgm3JmrZd0Y
	I2V5z8ibEG1IEtZ8LEv3yLZSjp3sbylDIAXOIK1bIMmqX0Giktw69lYbnZjte4ZFC3DLdpuRAXU
	1qwUsT1PPiXkcdzzrCEwKrJM+g==
X-Received: by 2002:a05:600c:4f84:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bb88809950mr760447385e9.17.1796141326797;
        Tue, 01 Dec 2026 08:08:46 -0800 (PST)
From: Luca Di Maio <luca@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Luca Di Maio <luca@edera.dev>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2 1/5] xen/arm64: detect the LSE atomic instructions
Date: Tue,  1 Dec 2026 17:08:11 +0100
Message-ID: <20261201160817.466800-2-luca@edera.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160817.466800-1-luca@edera.dev>
References: <20261201160817.466800-1-luca@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1796141327-F5E0E77B-DE1E3610/0/0
X-purgate-type: clean
X-purgate-size: 3780
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Load/store exclusive loops give no forward-progress guarantee, so many
CPUs contending on one cache line can livelock. Add the
ARM64_HAS_LSE_ATOMICS capability and system_uses_lse_atomics(), patched
at boot like Linux's alternative_has_cap_likely(), for the next patches.
Assemblers older than binutils 2.26 lack .arch_extension, so Xen built
with one keeps the exclusive loops.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Luca Di Maio <luca@edera.dev>
---
v2: move the assembler check to Kconfig (Jan)
---
 xen/arch/arm/Kconfig                  |  4 ++++
 xen/arch/arm/cpufeature.c             | 10 +++++++++
 xen/arch/arm/include/asm/arm64/lse.h  | 31 +++++++++++++++++++++++++++
 xen/arch/arm/include/asm/cpufeature.h |  3 ++-
 4 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 xen/arch/arm/include/asm/arm64/lse.h

diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
index b9c5c40678..b07c15e1cf 100644
--- a/xen/arch/arm/Kconfig
+++ b/xen/arch/arm/Kconfig
@@ -11,6 +11,10 @@ config ARM_64
 	select HAS_FAST_MULTIPLY
 	select HAS_VPCI_GUEST_SUPPORT if PCI_PASSTHROUGH
 
+config HAS_AS_LSE
+	def_bool $(as-instr,.arch_extension lse)
+	depends on ARM_64
+
 config ARM
 	def_bool y
 	select DOMAIN_BUILD_HELPERS
diff --git a/xen/arch/arm/cpufeature.c b/xen/arch/arm/cpufeature.c
index 8d8cd19a96..144c3789a3 100644
--- a/xen/arch/arm/cpufeature.c
+++ b/xen/arch/arm/cpufeature.c
@@ -22,6 +22,11 @@ static bool has_sb_instruction(const struct arm_cpu_capabilities *entry)
 {
     return system_cpuinfo.isa64.sb;
 }
+
+static bool has_lse_atomics(const struct arm_cpu_capabilities *entry)
+{
+    return system_cpuinfo.isa64.atomic >= 2;
+}
 #endif
 
 static const struct arm_cpu_capabilities arm_features[] = {
@@ -31,6 +36,11 @@ static const struct arm_cpu_capabilities arm_features[] = {
         .capability = ARM_HAS_SB,
         .matches = has_sb_instruction,
     },
+    {
+        .desc = "LSE atomic instructions",
+        .capability = ARM64_HAS_LSE_ATOMICS,
+        .matches = has_lse_atomics,
+    },
 #endif
     {},
 };
diff --git a/xen/arch/arm/include/asm/arm64/lse.h b/xen/arch/arm/include/asm/arm64/lse.h
new file mode 100644
index 0000000000..3db2df3dfc
--- /dev/null
+++ b/xen/arch/arm/include/asm/arm64/lse.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * As Linux's asm/lse.h: LSE atomics always complete, where load/store
+ * exclusive loops can livelock under contention. Each atomic keeps the
+ * barriers of its load/store exclusive version.
+ */
+#ifndef __ASM_ARM64_LSE_H
+#define __ASM_ARM64_LSE_H
+
+#include <asm/alternative.h>
+
+#define __LSE_PREAMBLE ".arch_extension lse\n"
+
+/* Patched at boot, like Linux's alternative_has_cap_likely(). */
+static always_inline bool system_uses_lse_atomics(void)
+{
+#ifdef CONFIG_HAS_AS_LSE
+    register_t ret;
+
+    asm_inline volatile ( ALTERNATIVE("mov %0, #0", "mov %0, #1",
+                                      ARM64_HAS_LSE_ATOMICS)
+                          : "=r" (ret) );
+
+    return likely(ret);
+#else
+    /* The compiler drops the LSE blocks, which this assembler can't take. */
+    return false;
+#endif
+}
+
+#endif /* __ASM_ARM64_LSE_H */
diff --git a/xen/arch/arm/include/asm/cpufeature.h b/xen/arch/arm/include/asm/cpufeature.h
index c554686415..4d097a77ce 100644
--- a/xen/arch/arm/include/asm/cpufeature.h
+++ b/xen/arch/arm/include/asm/cpufeature.h
@@ -76,8 +76,9 @@
 #define ARM_WORKAROUND_BHB_SMCC_3 15
 #define ARM_HAS_SB 16
 #define ARM64_WORKAROUND_1508412 17
+#define ARM64_HAS_LSE_ATOMICS 18
 
-#define ARM_NCAPS           18
+#define ARM_NCAPS           19
 
 #ifndef __ASSEMBLER__
 
-- 
2.47.3


