Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CCD606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dBIetY5P
Received: from list by lists.xenproject.org with outflank-mailman.1552016.1723712 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSid-0002iZ-KF; Tue, 29 Dec 2026 08:38:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552016.1723712; Tue, 29 Dec 2026 08:38:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSid-0002i5-Eg; Tue, 29 Dec 2026 08:38:07 +0000
Received: by outflank-mailman (input) for mailman id 1552016;
 Tue, 29 Dec 2026 08:38:06 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xiSic-0002ak-1v
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 08:38:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiSib-009EN1-F2
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 09:38:05 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b33716d-e002-0a2a0a5209dd-0a2a450c9476-0
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:38:05 +0100
Received: from [209.85.128.51] (helo=mail-wm1-f51.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b33716d-f479-0a2a450c0019-d1558033d003-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:38:05 +0100
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so50991675e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 00:38:05 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm47038905f8f.33.2026.12.29.00.38.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:38:04 -0800 (PST)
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
        d=baylibre.com; s=google; t=1798533485; x=1799138285; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Beqx+tf89PTc7vjjes+EiDQeZ5x2Y1GUQdelA0sx3cA=;
        b=dBIetY5PbO5U9gQoADfikT+H5QgpGzR9ilJpQLoRJZUxhtPAshmqDvVjdY8PRplaMQ
         5JbgPv/SH+vO1ZoXgFsMlaUfwJKanFoL9lFVVz3+Y9AMmqo/a+GG5aMGlev4YY7BlZPc
         01Qus2XYTsRnUycQZ0Jg/3uI/APZ6mHPhK5dW6YOYLUY1qBlOvV0xxr3IvYfxNOgxpm1
         ic8l/LTRbNl6SZNC8UEq1QPB0swIJBxicL6iijEcDeONg6yJGQYCOcBMByOSiWMoGt1u
         WrdKGgFrBVXFsxRFBenUjgMzd7HtbpFPGEKY6w0qyVdfDQx/5rf5i9VWyZx7sNQASVRy
         d2yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533485; x=1799138285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Beqx+tf89PTc7vjjes+EiDQeZ5x2Y1GUQdelA0sx3cA=;
        b=mCw04WQllMPjfsX8QzFXchBKApN5fwtiDKmNJJPQAkmQpXr0I2gR1R9J/6tloyJ/al
         phDEwuhVqfg9auXcxueGMIGlu3qUAO6EQw1szN65trdAPq18WYlHL5eKx/N4+z6qCQF7
         AXoppTaWFk0LHGQXZLWtM8SiufGDynrFxzjwUUQ+msbREIx0fi1bnGsxdFF1fXAJ3ksC
         rR8wsgmylEqm06xXUripZhUPCBtpKcQn2SOeOBmbs6d92DhoO6/lb2tpgIUmS1M4qzB/
         Qb/v5OZx23OOsfPXiW8h6bZcn5CrXPmJ6/JFHprnH4kfFr/DNjWPGfs1XH5nJuctIm/P
         fbFQ==
X-Gm-Message-State: AB4q+uGvVyhgFbarOeHMN+kYOmQEECAcgLbt0800r/THVL2Of4u7oSJN
	hKDel6FKzCxM1Z1DqjcBGCDzSWTnhHOszS0Rc7aFduU9+Seq1pJnA97RrOhPzmZKgjhGJZBX9ot
	uI7U/EV0=
X-Gm-Gg: AZFdTZflHH/h1VVeHUoAZBDJOUxO+XnzBOU3HomJ42LN0tHecFfr/v32nvVSu+R4/iH
	blXDt+xpEE//L+MDzNHBw7bHi9ve1Gfp0/ws3zCDZ7wwYAyO9LLqF7bfAjPV3eO0S0geWcYn5p4
	1Ue5qrdldO6H+kG96E4o7UU/VmkcPAzBRPbxzzap91w5p173y7/KQcGJOquBxD37BA/wTwckDTO
	/u23pA3bwFjvQRDEfELNtcHxXUPpb97LuSvs4xvxJn2Si9Ag1HPcnz6KHa0JguoB+m9Aojh7m03
	y1eloyDFLxdyRFZFoTAEYeY4FwelUcceOKKF91y0lL8CyYoraRT37v6Y5sHY9NdM4dM7tayaPN6
	dtHuW8QcnFoStq12283dEHIfi8ovO+QzRfDQdp5hHYUad+9KZbG9xcZUljxlNdJlwWp4ZuTS6me
	p7AnaAMbfU/Rvyo2Re19K8L1y7Vt5tF2VlqYLaz9QKtZpyHWmLdqMZzlNCQBgY+6VK78DtgMhJ/
	stZESiBkOJ8ZSnR4Ut0TAiGXwTLnw/634zOvP+2Abv2C4TwaXL4WkOYe5kV9lsT3Rly3cChBxgD
	LQm294L/xCl1H5MmCmXIy+yH834Qvnsqbw7/P2BrJJbRnCPlFBQUQTxNoAayNqFUDfrU8rXNmK8
	OsvEgolz1j4OxCrGGZrrhNNg=
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr319835565e9.35.1798533484824;
        Tue, 29 Dec 2026 00:38:04 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 09:38:02 +0100
Subject: [PATCH 2/2] xen/riscv: drop CONFIG_QEMU_PLATFORM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-riscv-dcache-zicbom-v1-2-cefa0632d2bf@baylibre.com>
References: <20261229-riscv-dcache-zicbom-v1-0-cefa0632d2bf@baylibre.com>
In-Reply-To: <20261229-riscv-dcache-zicbom-v1-0-cefa0632d2bf@baylibre.com>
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
 Doug Goldstein <cardoe@cardoe.com>, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-d25034/1798533485-770D9A5B-00DC5DE8/0/0
X-purgate-type: clean
X-purgate-size: 1925
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It was introduced to allow the d-cache maintenance functions to be no-ops
on QEMU only, and CI had to set it for Xen to build. Now that they are
implemented nothing depends on it, on QEMU either.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 automation/gitlab-ci/build.yaml         | 1 -
 xen/arch/riscv/Kconfig                  | 2 --
 xen/arch/riscv/configs/tiny64_defconfig | 1 -
 xen/arch/riscv/platforms/Kconfig        | 5 -----
 4 files changed, 9 deletions(-)

diff --git a/automation/gitlab-ci/build.yaml b/automation/gitlab-ci/build.yaml
index 6760090454..7dbf8bd181 100644
--- a/automation/gitlab-ci/build.yaml
+++ b/automation/gitlab-ci/build.yaml
@@ -799,7 +799,6 @@ debian-13-riscv64-gcc:
       CONFIG_EXPERT=y
       CONFIG_GRANT_TABLE=n
       CONFIG_LIVEPATCH=n
-      CONFIG_QEMU_PLATFORM=y
       CONFIG_VM_EVENT=n
       CONFIG_XSM=n
 
diff --git a/xen/arch/riscv/Kconfig b/xen/arch/riscv/Kconfig
index d8a348c0cf..455b80d32a 100644
--- a/xen/arch/riscv/Kconfig
+++ b/xen/arch/riscv/Kconfig
@@ -45,8 +45,6 @@ config RISCV_ISA_C
 
 endmenu
 
-source "arch/riscv/platforms/Kconfig"
-
 source "common/Kconfig"
 
 source "drivers/Kconfig"
diff --git a/xen/arch/riscv/configs/tiny64_defconfig b/xen/arch/riscv/configs/tiny64_defconfig
index 2399f7b918..c5a8fd0687 100644
--- a/xen/arch/riscv/configs/tiny64_defconfig
+++ b/xen/arch/riscv/configs/tiny64_defconfig
@@ -9,4 +9,3 @@ CONFIG_RISCV_64=y
 CONFIG_DEBUG=y
 CONFIG_DEBUG_INFO=y
 CONFIG_EXPERT=y
-CONFIG_QEMU_PLATFORM=y
diff --git a/xen/arch/riscv/platforms/Kconfig b/xen/arch/riscv/platforms/Kconfig
deleted file mode 100644
index 710423a59a..0000000000
--- a/xen/arch/riscv/platforms/Kconfig
+++ /dev/null
@@ -1,5 +0,0 @@
-config QEMU_PLATFORM
-	bool "QEMU based platform support"
-	help
-	  Enable all the required drivers for QEMU riscv64
-	  virt emulated machine.

-- 
2.43.0


