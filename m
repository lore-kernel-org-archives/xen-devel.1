Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2823D606A32E
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i5TRI4lX
Received: from list by lists.xenproject.org with outflank-mailman.1521070.1708599 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbatJ-0000NC-Kx; Thu, 10 Dec 2026 09:56:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521070.1708599; Thu, 10 Dec 2026 09:56:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbatJ-0000N5-HR; Thu, 10 Dec 2026 09:56:45 +0000
Received: by outflank-mailman (input) for mailman id 1521070;
 Thu, 10 Dec 2026 09:56:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbatI-0000MX-DV
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:56:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbatH-002ZWz-BS
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:56:43 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1a775a-bab6-0a2a0a5309dd-0a2a4504dc9c-2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:56:43 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1a775a-b57f-0a2a45040019-d1558035bc1e-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:56:42 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so15755735e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:56:42 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1be4dd2esm43305725e9.10.2026.12.10.01.56.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:56:41 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796896602; x=1797501402; darn=lists.xenproject.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fjnvtQVFDTtY5/WSqtblQoC6dr5SZZrpv4mX8XqbupU=;
        b=i5TRI4lXEpiwEUg1OLpHtTeN2o0wU5ye8EIuuNhESxEB51i+mAu6tqWOFZyCzUTCMG
         U/Hw/wYyD2ITXe06ahQ1dwGww7zXrDvklj+Xxc/4gQ7dclJnw6/YLIgdmRPOP99Rsy9L
         qO996iDW+uEHdkFUCWW1pw5g2/xvAsLEnMTqVHVHi22ZWJeMXCoxb22NB6XzFCo0pbBh
         gTO6w2nTxSTf6raEvcnpZeel6AGyUyZ76fES7Zh4elKWdUOXq+df7aeO3hvuHyZYGoQ8
         G+YN3UXxAR3988zN51RroUdy7hNtgzMv8WMQVTj8q0NnGACkGg4gFPt3BTif2Ods8/Q1
         Eo6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896602; x=1797501402;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fjnvtQVFDTtY5/WSqtblQoC6dr5SZZrpv4mX8XqbupU=;
        b=fHsFnLrdAFPQExtkjr6kMSNGSeEaSlyOFpSpd1LUU9wSaE4pfcQRz8jSsVvrZB4w0j
         WD42VbwFLRIY3VvqQYT1o1bY+mlg8JOEOWfD2LIMK4th5P/AqetjMRN8f0jvoWXS/qk6
         Hlc2E05p0cidPqTjwDLVJVyKXqEFfih64mjfwsv177QRK8c+P7AnlbwYwceqoSMwMBUV
         QfKvRhJxTpQxWSwcHy36vWlmX93BNALXExPIFaohxXgMd9QoL/AzMUudlKdpW5imm6NY
         2fjZnSCLwaAnRqHIROkExynadmGudpuookvhH2YKAEk0fMsFR6RyQSm8+lT/7OorzDmF
         Pxbg==
X-Gm-Message-State: APuU4Z+hbjAvhh5IAPLdJQ4jGawIZaAsWt7hRy1U5QCy45y0i4z8mdqz
	j5FBRAfRM4ifPW4pDYsuaTp8ieQG544rP3opQc4vt4NpnGoyZUp1G3ltiTMx3YVGrNs=
X-Gm-Gg: AZFdTZfA6LHMHYaPfXcDtLyFg7rczNNsjZJ2fVDqGZMNoCiokIsNTHe4DOnnMb8ycqR
	ovw7SVrhvPKHo8/EuC0QMVJQMUIfXQZkBve9jMMExRJz2xDOxLeJIO6oIv0+5WmbrkguHqgqwWA
	Hc5SCAISgi8olAMoCkcZR4ilKgqum3eWyLW4ujs7vxP+irbmlFeRoPyvM7d+jKn0T04DK4Bn3IQ
	ZBwQqWAIKSYGTeqgqY6GnE8RB7JQiMmdiSah/2w5MsJ3RLWhOzvVYo0xipM1X2y3XNbbmR4k5VO
	c5NSseT3vJ+4+6J+B+Tb0LN03nShgi+8IMzqCqiO7fiAbPzRgEe4ihXTgz8ow6fVBC5m3Z+Dt9U
	+82cMqGQ/h32fFoqc/95OAfghJqP+zLp0fWGDYmUEKQtYTY/RVpmWXwEMp1F6OA4lZJxNtoRlxK
	8UqOtgwN0yYhIlfXB9BzaqmRlch347WXq49mVY/kSbp578uX++qLtxphLBgniZfynYScmRwfIsI
	PizyXJ/datdMp7H0b2F0CsxHrkEk+AfrdRoWqkcfFitoPLSJA3U8sJvPYBHMNNYrSZmAT0Flq0b
	RtuEcstwHsl9RvELnePgplRX7T4zYGiZbQi4Nx6kWv6Ue6e+qhEAoLMRXYZiDvc0h/Ht7PG5iFz
	gRQ==
X-Received: by 2002:a05:600c:a4e:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bc0ed59410mr99816685e9.25.1796896602093;
        Thu, 10 Dec 2026 01:56:42 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/2] xen/riscv: fix Smstateen handling for Xen and guests
Date: Thu, 10 Dec 2026 10:56:38 +0100
Message-Id: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFZ3GmsC/x3MQQ5AMBBG4avIrE2iJYiriAX6YzYlnRKJuLvG8
 lu895AiCJS67KGAS1R2n2DyjOZt9CtYXDLZwtbGmoKD6HzxekIjaxwj4NkZlG1TTW3jSkrlEbD
 I/V/74X0/92ZqqWUAAAA=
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
X-purgate-ID: tlsNG-ebf023/1796896603-50EDEB50-F3CE90B7/0/0
X-purgate-type: clean
X-purgate-size: 1129
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two problems with Smstateen, both visible on QEMU virt with
-cpu rv64,smstateen=on:

- Xen trusts "riscv,isa" for Smstateen, but the hstateen CSRs are usable
  from HS-mode only if M-mode has set bit 63 of the matching mstateen
  CSR. With firmware that doesn't, Xen crashes during boot on its first
  access to hstateen0.

- Guests are told about Smstateen, yet any access to sstateen0-3 traps,
  because bit 63 of the hstateen CSRs is never set.

Patch 1 fixes the first, patch 2 the second.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
Carlo Caione (2):
      xen/riscv: ignore Smstateen if hstateen0 isn't accessible
      xen/riscv: let guests access the sstateen CSRs

 xen/arch/riscv/cpufeature.c        | 10 ++++++++++
 xen/arch/riscv/domain.c            | 28 ++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/setup.h |  1 +
 xen/arch/riscv/setup.c             |  2 ++
 4 files changed, 41 insertions(+)
---
base-commit: 0bb2cc5cde1d0d037e7a22d6a0f860b46fddd2de
change-id: 20261210-riscv-guest-stateen-d1e3874b87d3

Best regards,
-- 
Carlo Caione <ccaione@baylibre.com>


