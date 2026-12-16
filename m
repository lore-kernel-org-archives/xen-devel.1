Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7B2606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VVF6h+FD
Received: from list by lists.xenproject.org with outflank-mailman.1534116.1715652 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdmZS-0006Bm-0U; Wed, 16 Dec 2026 10:49:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534116.1715652; Wed, 16 Dec 2026 10:49:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdmZR-0006Bf-Tc; Wed, 16 Dec 2026 10:49:17 +0000
Received: by outflank-mailman (input) for mailman id 1534116;
 Wed, 16 Dec 2026 10:49:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xdmZP-0006BZ-Mj
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:49:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdmZO-0042sS-Jb
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 11:49:14 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b226ca5-e002-0a2a0a5209dd-0a2a4506a29e-6
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:49:10 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b226ca5-195a-0a2a45060019-d1558029d144-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:49:10 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so17062705e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:49:09 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8c775a68sm125333695e9.9.2026.12.16.02.49.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:49:09 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797418149; x=1798022949; darn=lists.xenproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v8Rhfn1e02mSp9Aji90v5V7SCYNcczrA6q92/pZzvjY=;
        b=VVF6h+FDQlDAqtbmMmOsrgCBxD4fgO8jMj3eNhcx9KJPHg0vx9ivc4f3hNoXGJJHqz
         J1dQnMSrJ7i/vvSO+VD3Aa7pbQrmv9ep+MvtjdIr6+KLgJszHQJHgIenuDFktYwUFynP
         OUcnJqTy5dRN2lsmcKIv3CW5/o1xg6XFP+HPraFXkuWDh047U70pPnl2KzG1AGwbpJjH
         V9HVhDnTnyuzDfXFwQPOCRu1rMTv+wUDBk3uoDH2y5GijNR7Kye4RrJcBMAG87q06uh3
         dcIyaIXELF3v5erxEfdKJq/x1urXLmplQ0fTYToyLf6ngCwLbbDa/jDd2MSxxoK3rY8M
         z5Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418149; x=1798022949;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v8Rhfn1e02mSp9Aji90v5V7SCYNcczrA6q92/pZzvjY=;
        b=IPS+jEn/dFC6KOSbsXPAX+XQjjiP3iN/EoRgyG4E9YYCjk/zx0S+HCGdDRcVJ5ELEP
         I7u0TM71LOGXir1afcZ2ctQZWyZuBUHVUluI7DAsS897/mQYCvZYGo969MF5dn/vc7wu
         BYa4rK8QZHW8S3H/6ngeMjSI/ue4LcBE902ZkUYvGdZ0ZVho8TGe0cba1JKxRfLzKD4o
         F7brsXASErF99+/PcVi62Nzk4eX6GvQeBq2LuH8oRb0uCN+6coM7GCXvZy935Nrr2ELZ
         M7b3Y4HwM9bJYN46COo8UEx7cKlgR8sgpBz8OYbNmqmiv3sG9VMedMsbPauHdhY+OqGn
         tFFg==
X-Gm-Message-State: AB4q+uEfYYlPI99ddaHUNp3s/ymLmwNMbxiUFrIUAEd9bBbthYNKNPVZ
	e57bUdatYAwoBp+a99n0XNzZaHcLTQK2em6l/gw4Dcqw0eFt9hzUwB0jYEJTw0OUt9c=
X-Gm-Gg: AZFdTZfoJ5aRlNNXCYtC3KA4lAmphfpC1cS8vBkqNx/MxH0WRyZWp21vCHnur2KFWR/
	wjqwddnMGyCrJpqDZEpIHIN+/vSkNBtaF1XlFAGoX40XqpfDeUnSaFBQdJm+spRl9VlSvsnIe8y
	pCL7U9QB+hF1+MoBUiRl6Pdy+B79ciI0sI39noWRsWQ+3yTMGK4S61+6tV03tqcer/oOkubxCmq
	p+6/Fl2Yb71YaBdIncqcB+MnBWQB4TySDAre4fTKuMwd58ih+JcSeU4RoLWw38g/9+Pb2Qnwl1u
	oS5rFtDZNO249yXusslW84oVEgq4Y4jrUVYMDJkTnNKBCXCFnhfF9QORfDf6FSAHEDu8MFaBDas
	r6O7NEHtaYOhHtnxalkAzZnkQ8zPCZBP4O2U/tNM8XuHpQ4gkSsyizbx6smyyR94LZH/XcsyVDx
	BEG+ZVNDsK1IA6Oi2z/1lAWiBSWoyCVVkuuHy3Z49eyXtGqvkV0UM+64mz8kxZUBiCy5EqsMkSy
	USriV7awhHcPRwqEeeycGmne8zWOTkLtDKonVSQ/gEZNFF6l6EXspwaRMeuUFSLwvqy/HCr3ag3
	m8cps8hcgbGMDf06M3Zlnn7LBveEraOiXoECQnkTwOgGCq40yYXrE16pjI1Dg+7vbDqQf1WhaFK
	FeqPU6BnUTA3WRJcGVQmzRkI=
X-Received: by 2002:a05:600c:3f16:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bd936b2565mr36362125e9.13.1797418149481;
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Wed, 16 Dec 2026 11:49:02 +0100
Subject: [PATCH] xen/riscv: don't crash on a dom0= command line option
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-riscv-dom0-param-v1-1-9fa0f74c86d4@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAJ1sImsC/x3MPQqAMAxA4atIZgO2YEWvIg61TTVDf0hBBPHuF
 sdveO+BSsJUYekeELq4ck4Nqu/AnTYdhOybQQ/aKK0MCld3oc9xwGLFRpxGP+9mouCDg5YVocD
 3v1y39/0A2j5/pmIAAAA=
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
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-16d1c6/1797418150-F4A0477B-D487AEE3/0/0
X-purgate-type: clean
X-purgate-size: 1695
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

parse_arch_dom0_param() is still a BUG_ON("unimplemented") stub, so Xen
crashes while parsing the command line as soon as it has a "dom0="
option.

Align with x86 and Arm, which return -EINVAL for a dom0= option they
don't know: RISC-V has none.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/domain-build.c | 7 +++++++
 xen/arch/riscv/stubs.c        | 5 -----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/xen/arch/riscv/domain-build.c b/xen/arch/riscv/domain-build.c
index 4c8e505df0..ce713bad35 100644
--- a/xen/arch/riscv/domain-build.c
+++ b/xen/arch/riscv/domain-build.c
@@ -167,6 +167,13 @@ int __init construct_hwdom(struct kernel_info *kinfo,
     return -EOPNOTSUPP;
 }
 
+int __init parse_arch_dom0_param(const char *s, const char *e)
+{
+    /* There are no dom0= options for RISC-V. */
+
+    return -EINVAL;
+}
+
 int __init make_timer_node(const struct kernel_info *kinfo)
 {
     /* There is no need for timer node for RISC-V. */
diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c
index 98231e39cc..b5e19767bb 100644
--- a/xen/arch/riscv/stubs.c
+++ b/xen/arch/riscv/stubs.c
@@ -177,11 +177,6 @@ hypercall_create_continuation(unsigned int op, const char *format, ...)
     BUG_ON("unimplemented");
 }
 
-int __init parse_arch_dom0_param(const char *s, const char *e)
-{
-    BUG_ON("unimplemented");
-}
-
 /* guestcopy.c */
 
 unsigned long raw_copy_to_guest(void *to, const void *from, unsigned int len)

---
base-commit: c80dd26f481fa3658920015b7eb436c642153fc5
change-id: 20261216-riscv-dom0-param-75d9b67efdfc

Best regards,
-- 
Carlo Caione <ccaione@baylibre.com>


