Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D115606A32D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WC+CEP9d
Received: from list by lists.xenproject.org with outflank-mailman.1521071.1708602 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbatJ-0000PS-RU; Thu, 10 Dec 2026 09:56:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521071.1708602; Thu, 10 Dec 2026 09:56:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbatJ-0000PH-NN; Thu, 10 Dec 2026 09:56:45 +0000
Received: by outflank-mailman (input) for mailman id 1521071;
 Thu, 10 Dec 2026 09:56:44 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbatI-0000MY-G5
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:56:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbatH-00HCON-Pb
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:56:43 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1a774e-2eae-0a2a0a5409dd-0a2a4503d5f2-32
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:56:43 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1a775b-fae8-0a2a45030019-d1558029e5b5-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:56:43 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso4052175e9.1
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:56:43 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1be4dd2esm43305725e9.10.2026.12.10.01.56.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:56:42 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796896603; x=1797501403; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bm1AaU9IqE8cRA3T75INQBVvl4tmhmxlZzeUIAak4HU=;
        b=WC+CEP9dbpSKIRv3LP/7jCe840mq1yeR7L0TqdQncVD2GSFWxAInIlOz4JaF/lGCHQ
         d/xwGZtfuohaiCmc9+rvHK/OhipOVUlOIxhNgo3fU13f1oI68c6Fi/BUPb9Pjw+ZfQUE
         BiFgLxftGo/HDxS+NWWPoASxKoqAFvgfoFUTxwNtY3iHPeEm0SCph50Va2iFuJKfQv5y
         CyBtItEjswblqrWbxa6vS+sf6JmShvk/ISMQLZ02e8jVRs4hF0pedPqTqnvORKe8NVeb
         S3NZDN/9fXnRWDkihrHuMDswldK+XNIbFSU4gAp6jXYGJSqyQVuhR8MJEESBnxaF49n1
         OWnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896603; x=1797501403;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bm1AaU9IqE8cRA3T75INQBVvl4tmhmxlZzeUIAak4HU=;
        b=ZnN07OqY87hQNWmkTKDSUS+q8XByG9rr7roNTfEzqNw5lkS1y8/LZsAH2Oy6Yf99Is
         cg5EdpcmBLv9GZHat2vBOttYVNhhQLlXOgx+W7Rk7nQU++N/MngmBgItG4cumu5RSz0C
         n+eBowLYOV/10U+6GOpi/1YUwgkwgUTu+qUPm+aFK5KHb9NfRj2Lv0avUUR3+Op0jDsB
         n3QhX5JxVRKb2B1dQn/Nl0GLVtGWKKhnBi/rg2ccsnzg6MXxdPdBv1lejOoBLAOPClFq
         9jMvoaFetmCN4OIlHaG6UhZmEXZbpZ7bDzOHmo+zLnaPkuoh78rLdYVOiTGyqifhCVNt
         4vPQ==
X-Gm-Message-State: APuU4Z/xiWglVsrhdTlW8NHOFXqth1DFX/p1ux6vBGUCHMf3OUTvz5Uh
	RzR/Cl7CKiTDgC5fe2tUqudd4bI+6MpKJbX8g5g7Y08d2IwUxLpG5F4Yt97qFbMuqkQ=
X-Gm-Gg: AZFdTZckJIoFAsLTqtOhE+aamfW0l3YaAXdQqEMn/nhOdnkIZ29JEAnzCqjKTN3RRWk
	m7UVd47D2ll4F5O+29eTM6jDkCuzohwCfjDqTzLR8LXvRtjpPoB96xO6C8WTcAkwgOkWq5J6Vcz
	NF8Lc5NGDobcMcIg9TZcgmgnGn/N0utDUP6i/HnG/HMo3nem0caknhrFLwZnhh8SvKCM7wtphnf
	q2MSI6bJ7l+Syn+LKk4xOGGiy6gJkXdLFzJPGrdGn8oF7isakYM8i1rNnsF50HzitxI7h0KSsth
	+jVqQuc67MIgSLYnIejpwdGg3SM0QG5qrKU23ygkO5iB5HNsu9kBYFOynROQlb0fVlP6OwoWEjE
	VlHzS+6KLtYVy2i3ls/ykl4P3322tePVEO9mqsX4gGYPUhp30loSnJUiwDVjd0IbRFGwjoIT3QS
	qUI8d0V7V2c+eCl7aDxhzJdLD7Lqt/gDD6nq53/LBePzVwzNL9z9QvL3XDS9VWDP7F+9c6P3Bv2
	EWzoGBro47AOMAl/TO3wQ3vsbOtcqzYoVfwm03u8EwK5jMJeLoj+6kb0UFRUO/J+C3uUCPUvKbA
	KZc44Og0yMwXi5IeFQ0GvdH/fj08JRd+Lrfz1XEiysE7Vc2lGVrkeDY5L3LxB3ahbgcKodREFlW
	uZg==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bc0ed14a7emr108492665e9.9.1796896603067;
        Thu, 10 Dec 2026 01:56:43 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 10:56:39 +0100
Subject: [PATCH 1/2] xen/riscv: ignore Smstateen if hstateen0 isn't
 accessible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-riscv-guest-stateen-v1-1-dba5e7374985@baylibre.com>
References: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
In-Reply-To: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-33051d/1796896603-6D2D84E9-6130CCAB/0/0
X-purgate-type: clean
X-purgate-size: 1393
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"riscv,isa" describes the hardware, not what M-mode has delegated. If
firmware leaves bit 63 of mstateen0 clear, any access to hstateen0 from
HS-mode raises an illegal instruction exception, and Xen crashes during
boot in init_csr_masks(), the first place to touch the register.

Fixes: 8149f72c0cbf ("xen/riscv: detect and store supported hypervisor CSR bits at boot")
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/cpufeature.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
index b1c614867c..e7791e108d 100644
--- a/xen/arch/riscv/cpufeature.c
+++ b/xen/arch/riscv/cpufeature.c
@@ -716,6 +716,16 @@ void __init riscv_fill_hwcap(void)
         __set_bit(RISCV_ISA_EXT_sstc, riscv_isa);
     }
 
+    /* hstateen0 is accessible only if M-mode has set bit 63 of mstateen0 */
+    if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) &&
+         !csr_read_safe(CSR_HSTATEEN0, &tmp) )
+    {
+        printk(XENLOG_WARNING
+               "Smstateen: hstateen0 isn't accessible; ignoring the extension\n");
+
+        __clear_bit(RISCV_ISA_EXT_smstateen, riscv_isa);
+    }
+
     /*
      * Zihintpause isn't mandatory: the encoding used by cpu_relax() is a
      * HINT which executes as a no-op on hardware without the extension.

-- 
2.43.0


