Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFF3606A33F
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lWKmRb2c
Received: from list by lists.xenproject.org with outflank-mailman.1523799.1710399 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbzQB-0005dN-Iw; Fri, 11 Dec 2026 12:08:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523799.1710399; Fri, 11 Dec 2026 12:08:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbzQB-0005dF-Fe; Fri, 11 Dec 2026 12:08:19 +0000
Received: by outflank-mailman (input) for mailman id 1523799;
 Fri, 11 Dec 2026 12:08:18 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbzQA-0005Ef-4B
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 12:08:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbzQ9-00952B-Gr
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:08:17 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1be7a1-2eae-0a2a0a5409dd-0a2a4509acf4-40
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:08:17 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1be7b1-be1a-0a2a45090019-d155802fed63-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:08:17 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so6977245e9.1
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 04:08:17 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27a0e290sm37742745e9.0.2026.12.11.04.08.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:08:16 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796990897; x=1797595697; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5SX5cSIHmCpP5IxLl8XnwQ763V7ELG/lE/pW+lPKeQo=;
        b=lWKmRb2cLRV1s2MAUUfcybQ++RyAxs4RrxvNkHokDzuA3I2qiSevsSNjF0LIEYd1Q1
         EHcRzs1STtoUV2UL5iFrZa7oo2bb/2+5tSCkw7q0j+GR9nhwxA/zqiekfnc0BjsyiA7V
         QwJglOmb0xMjUI3jkwGSh1YLLH3n8c2esdfnx3nkXrjnl9aO/YMCDKkkEnsK20NwQZGD
         xiDNbkq9VI7qPZ1Ojd5f9tPu3O3kPG+GPnttqtEyNpY7PRPo9Wd8l6afKoUL31DynNmo
         jxicrXOXZyEISd5U+w7cIZRy+CzOB4cJC75bBprr4y0Yqi4ss7d4Vbmfg2pzL1WCV1dl
         9Rew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990897; x=1797595697;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SX5cSIHmCpP5IxLl8XnwQ763V7ELG/lE/pW+lPKeQo=;
        b=zQyzPKM4V/UfnaJZ0+9R/Q2YkGcT7I+2YizvPWIhUC1YjqYIaEQ0aNUFkDlQinheoW
         umfXKoTBvz+BBXjWZHvH7LDSxQfBS/7ZPJ5yMYOyn4b8BAtIiBLR8XIP554UV8pwIjJj
         aMnbo5yoYzmifw2Sr30ohWZMyY2e1ibkLOsOrp8kk9QOkmDe5ZDjBDUlIPQUtNtKszU8
         3GTyaLpBS2m8x22H3JxwUC75zKRoAFo5Jczv5G44IeETFE44+Kcr8Gcr9jiYXS7GySBO
         XJe33R5909G67OOx8wCjVlX73BtMG822Ua3cuLZIV2oVmA6SMFvQ1zxS5Nd0OkQdT/d2
         ZPNw==
X-Gm-Message-State: APuU4Z8jXfEBD78asvzU9OqmB4nBv+32XafTHMqM2hoI+d4xi9SKkecN
	UJabsYiodqvwb12hjNeqS5FZ5etXXtA6MY5CVj9GkdPzQGCb204l3at9t5svlJdMyds=
X-Gm-Gg: AZFdTZc5zVBTLZj627GyjZIsHYr9lBv8cVh1yRPm+Rvpy0jJp1IEAXfOrc9NVM2P8UG
	EAg1PekPMsRO6dliRPw3gcloK/AEdbJMgIjkZ72ilAchJqhK+GCqVyiOk6T+pNJg0WK8fqY/vLc
	EiJTZ5TteigdpYeS4PJFPtV2UtgnhOu5QXtJVDLj+OV/6k2jx0Pz30Shd3XRL+OBOPp1qPLxSHw
	y/oh0P0M5vipWgNvMNzfKmMUpuWMqwvdLqeJaSJ6+dJakg1jhdTmBtZQWwNa4yO4w/ItxSMI0/K
	6xFchw+JIS+PRcfKSxQ2n+4j/3/Dt9BQ7Yfe8PjFC5IcM4DwWrRpCXaiR4rtjBbzqfEqCQUas1X
	nhA67+/NGVnaQgY4v/StGeNmsxP0dmUDQahhQMCmFAjY+c4nMGR5jdPJZKN/c/9XDYzb42Dj8B6
	v2ODkcEAkNW2QRGBh3YvkTT/XIK2Wln8vy/hJ4PbqBcCLXU9T5w9UA+XIx0Wp767hFilkxQN8zK
	8koA3Gbq0jE1bt5Qyb8tjIi9xSvTcfmPXeuw0F8RSHaTypq7Y61xZ+gaT0YRrz7ezcWtmYMFWOk
	1BLqAkM+szFfF8gNrryG5OAEAmABT91ZD4OLC/nNMzA+ViR3C0gTBx2zut6YLHRSlDZ1cUs43z5
	HRQ==
X-Received: by 2002:a05:600c:6995:b0:4bc:268c:ba9b with SMTP id 5b1f17b1804b1-4bc27a46af9mr46072595e9.30.1796990896896;
        Fri, 11 Dec 2026 04:08:16 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 13:07:56 +0100
Subject: [PATCH v3 2/2] xen/riscv: don't expose Smstateen to guests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-riscv-guest-stateen-v3-2-d75649d5b54d@baylibre.com>
References: <20261211-riscv-guest-stateen-v3-0-d75649d5b54d@baylibre.com>
In-Reply-To: <20261211-riscv-guest-stateen-v3-0-d75649d5b54d@baylibre.com>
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
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-bad1c0/1796990897-3A2C4034-182FD89B/0/0
X-purgate-type: clean
X-purgate-size: 1313
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Guests are told about Smstateen in "riscv,isa" whenever the host has it,
yet Xen never sets hstateen0-3.SE, so any guest access to sstateen0-3
raises a virtual instruction exception, delivered to the guest as an
illegal instruction one. Nothing these CSRs could enable for a guest's
user mode (Zfinx, Zcmt, custom state) is supported for guests either.

Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/cpufeature.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
index 855f69d9c3..228fe58f4a 100644
--- a/xen/arch/riscv/cpufeature.c
+++ b/xen/arch/riscv/cpufeature.c
@@ -197,7 +197,7 @@ static const struct riscv_isa_ext_entry __initconstrel riscv_isa_ext[] = {
     RISCV_ISA_EXT_ENTRY(zbb,            ANY),
     RISCV_ISA_EXT_ENTRY(zbs,            ANY),
     RISCV_ISA_EXT_ENTRY(smaia,          ANY),
-    RISCV_ISA_EXT_ENTRY(smstateen,      ANY),
+    RISCV_ISA_EXT_ENTRY(smstateen,      NONE),
     RISCV_ISA_EXT_ENTRY(ssaia,          ANY),
     RISCV_ISA_EXT_ENTRY(sstc,           NONE),
     RISCV_ISA_EXT_ENTRY(svade,          NONE),

-- 
2.43.0


