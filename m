Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31239606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VSJ/1J3B
Received: from list by lists.xenproject.org with outflank-mailman.1538022.1717217 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGif-0008JF-3n; Thu, 17 Dec 2026 19:00:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538022.1717217; Thu, 17 Dec 2026 19:00:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGie-0008J2-Vk; Thu, 17 Dec 2026 19:00:48 +0000
Received: by outflank-mailman (input) for mailman id 1538022;
 Thu, 17 Dec 2026 19:00:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <hfranco@baylibre.com>) id 1xeGie-0008Ia-17
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:00:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeGid-007NhV-E8
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:00:47 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b243156-2eae-0a2a0a5409dd-0a2a4504cea8-36
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:00:47 +0100
Received: from [74.125.82.169] (helo=mail-dy1-f169.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b24315d-b57f-0a2a45040019-4a7d52a9ec0a-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:00:47 +0100
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-3874cf7625cso1510564eec.0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:00:46 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:29a:c8bd:6ad3:2053])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm19965356eec.15.2026.12.17.11.00.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 11:00:44 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797534045; x=1798138845; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13xTKtAQ6I2Qta6WRH9uS5ZkSJh9kUw19THR2/T4z2c=;
        b=VSJ/1J3BmPixr6Zs16HqjfU5ybZD0Dqn94KRaVDixbVi8+zOlmRL40kxROEFLflAad
         cBPmZVqDNulf2XuZqLKZcvGY68UAX5Yv9hVgcVXLNOzA5NeAMW6yJ12kkar2RnGwXW++
         YO3yqUZ77fp3MLo4bvTmwU5tall5Hu02Lq/rBMOECpqNhhg1q2Wd01k24krJ9MNieOYc
         9C9m83e5Mhq6URlKqhROHCWWWqIygp2dZczteYQju1syM1hKkETAloWRykRcOI1keov5
         kQusfkjowItMzcH9ISF/3XxfPYLw6+71j6Q2cYLBzhtmlbt62W19XOqMmFGosdIiLQ3V
         cy/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534045; x=1798138845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=13xTKtAQ6I2Qta6WRH9uS5ZkSJh9kUw19THR2/T4z2c=;
        b=UeCInao1bvoJTMmnv3iyeyrCvsFiDk4zRNNveT1KS0vLZfeI+TrwklPJFq7B2j13A4
         iQxeu4rliBhWSyHePlkoX99OrwNvCMFxyfyo7KIKIi6656ITecHR+n9Sl52Iz74P88e4
         FAMsL9m2HjzqbVIBT3LdwzOE1exHnPXujpHEZZc/reRcxNJCRRAoqaUF3JCrDyFHnOcx
         h2NATxb7im1c13BVgSJUbzylwZPZVWvWJG8BCcTzQHK+anNYw7ho9Dz8e5ZCAljooE7M
         T5stj0XQeE5aQsliMZ+na1ds531GnAvxUCuqOyGcEHAeNhp5KIEmleN3gmRqEJDSQBJx
         hWEQ==
X-Gm-Message-State: AB4q+uEv6fYRss6tIWFVOAlLPS0jwZXKWaBu5V0qRc4Xtre6ydLY39M9
	sR+Bwt888VCcDbrzT5y1mAhDsRqzoZsU+1DI6ZQ3Qe17w2G/m1WTQaTBWIfy6SEpSNY=
X-Gm-Gg: AZFdTZePJiMBcM4T+sTIILeNHEZ77NiXKtHg+0BdFedf1MoVN4tAUg/xhxgtIQRYKxg
	YuIxFGpafFw9u8O8r2HRH7cPRJAmYolLTSSFAScZoxBZNaRb7yb+e4EXJ2Nvr1rOJgyqsWTPOjL
	Cho+lsFThWGxpbWeevN0o09cUwxAyhWhEOh2B0ZjJ0QBGJxSKXDCmqJpW/gSHPZlO9EmJOO9Eed
	r8kZqX8zHYiDgwzs4hsA7t3O1ySFWxNlU6naX7FzJ5/jD/e17JfLDKBBsV/Q4U/s2HY1h31Wbq/
	gBf+lOs6yhYlc9mOgsjL4LPRDxs98rAOSkZDo4rAkXRsMHCYeBzeHLcHsn9XfqNiJ3e9yPAELT0
	CLXgMQg3h24NeDZhgZvBO5NJeaVOZAu+zcfpX/NCcGs8uau3X7ZBFQS+NF8i1OUBUwNm3fwrTTn
	9t0La32qA9IK/jvsj60BAMXsZRw/On5tbqCSEc/Ysj3UUUmKL4puoWyazaUBdjTj55kve1KIXZF
	xDVr6sjKEVQZ3VPOEAjo1o3KhbYa3aj6kQBIL/aERBroeEmMK66E7WppPvZ3DBiw0KLb8o2DkS3
	WHhLIoU6UpHdzw+56FcsXVkp0G2jjbH/G+q8eSYBS+5oJIUI55nMk3NADqG1gMUqT/1Ezu912ej
	BrOe1pEoOqVPU/pzvjz3FDcRf1v65yXQzr9e0ICh4dn9oQ6o+naVj
X-Received: by 2002:a05:693c:a7d9:20b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-38a7261a62emr2312067eec.23.1797534044933;
        Thu, 17 Dec 2026 11:00:44 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Thu, 17 Dec 2026 16:00:14 -0300
Subject: [PATCH 1/2] xen/riscv: implement SBI TIME extension for guests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-riscv-vsbi-v02-exts-v1-1-ddaedaee14dc@baylibre.com>
References: <20261217-riscv-vsbi-v02-exts-v1-0-ddaedaee14dc@baylibre.com>
In-Reply-To: <20261217-riscv-vsbi-v02-exts-v1-0-ddaedaee14dc@baylibre.com>
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Ronaldo Nunez <rnunez@baylibre.com>
X-Mailer: b4 0.14.2
X-purgate-ID: tlsNG-ebf023/1797534047-512DCB50-B100D2A0/0/0
X-purgate-type: clean
X-purgate-size: 2238
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xen reports SBI v0.2 but does not implement the TIME extension, so
SBI_EXT_BASE_PROBE_EXT reports TIME as unavailable and Linux falls back
to the legacy SBI v0.1 SET_TIMER call.

The fallback is deprecated and only available when the guest is built
with CONFIG_RISCV_SBI_V01, so a guest built without it never arms the
timer.

Implement the TIME extension and handle SET_TIMER() by programming the
vCPU virtual timer through vtimer_set_timer(). With the extension
registered, SBI_EXT_BASE_PROBE_EXT reports TIME as available and Linux
selects the v0.2 path.

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Assisted-by: DeepSeek:v4.1-flash
Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 xen/arch/riscv/vsbi/Makefile         |  1 +
 xen/arch/riscv/vsbi/time-extension.c | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/xen/arch/riscv/vsbi/Makefile b/xen/arch/riscv/vsbi/Makefile
index 8ce470f787c5b04f985dfb76d076025b49ddef19..31ff8e86d1a20500b9321c826c1e48c0f84cde84 100644
--- a/xen/arch/riscv/vsbi/Makefile
+++ b/xen/arch/riscv/vsbi/Makefile
@@ -1,3 +1,4 @@
 obj-y += base-extension.o
 obj-y += core.o
 obj-y += legacy-extension.o
+obj-y += time-extension.o
diff --git a/xen/arch/riscv/vsbi/time-extension.c b/xen/arch/riscv/vsbi/time-extension.c
new file mode 100644
index 0000000000000000000000000000000000000000..76855d068235af60e0d72874425ff80b807d32c5
--- /dev/null
+++ b/xen/arch/riscv/vsbi/time-extension.c
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <xen/sched.h>
+
+#include <asm/current.h>
+#include <asm/processor.h>
+#include <asm/sbi.h>
+#include <asm/vsbi.h>
+#include <asm/vtimer.h>
+
+static int vsbi_time_ecall_handler(unsigned long eid, unsigned long fid,
+                                   struct cpu_user_regs *regs)
+{
+    ASSERT(eid == SBI_EXT_TIME);
+
+    if ( fid != SBI_EXT_TIME_SET_TIMER )
+        return SBI_ERR_NOT_SUPPORTED;
+
+    vtimer_set_timer(&current->arch.vtimer, regs->a0);
+
+    return SBI_SUCCESS;
+}
+
+VSBI_EXT(time, SBI_EXT_TIME, SBI_EXT_TIME, vsbi_time_ecall_handler)

-- 
2.53.0


