Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F5C606A327
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TvBz6QCS
Received: from list by lists.xenproject.org with outflank-mailman.1523798.1710386 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbzQA-0005H6-CH; Fri, 11 Dec 2026 12:08:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523798.1710386; Fri, 11 Dec 2026 12:08:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbzQA-0005Gu-8w; Fri, 11 Dec 2026 12:08:18 +0000
Received: by outflank-mailman (input) for mailman id 1523798;
 Fri, 11 Dec 2026 12:08:17 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbzQ9-0005EZ-BL
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 12:08:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbzQ8-006Xrz-Nh
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:08:16 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1be7a0-8faa-0a2a0a5109dd-0a2a4502c260-28
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:08:16 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1be7b0-4900-0a2a45020019-d155802eb96c-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:08:16 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bc20334795so7202125e9.3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 04:08:16 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27a0e290sm37742745e9.0.2026.12.11.04.08.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:08:15 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796990896; x=1797595696; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Wa2P/1JRRhvvdCN3m2IYmYRjuMHlSS0aKyq0rUmxn0=;
        b=TvBz6QCSal1d1wO8oTeqKMZ7Gt4/k0lLRd2l0bep6VUX1yuwoN3kFeUgy5izFxELKn
         H8+hNY3S/nN8UYIsyCYhf8FLhUHLxM+4ADDZ6QGkvQAkXjXHdT0avnhs/bqPvZwl9Qx2
         JZHpfeh5pAenY9iPJKyEjyt6YL8w1wdW6rTPo2dtSVXCdvlX38MtKG0esFYVB/VrZNpw
         5yWj1VU3B/NF1kHkwW/BvrLQ+nZLZmX5r7ufR9DxsnxgVeniZwwV8rEmKrG85dHJp0TF
         di/U87jmT1YXJojVr6fcZW+CJRJiibTKoXqupIvu9+7CA3xu+tFUG0mfhEcBug+V8InM
         4vwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990896; x=1797595696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Wa2P/1JRRhvvdCN3m2IYmYRjuMHlSS0aKyq0rUmxn0=;
        b=xvz62NWnI3YKPCrr3VyYL2bE/iRbyHCT+Dgp5NR9MD1A6CC3sLcj0TgNrH/oB0xqQv
         QV60JexgADSA8OlCYZn5dB7ahMWbKqBBGkc7QY9vPAgFrtt0UXmK7X0i1Vxw9wcsoA5g
         7du3m4zGIMa1ao5qFRsIgS1m+2DqYilOez5WhwnkpS+FXIeJzWI/oEOqb+fVEy8GQYvj
         FsA07/VL18PxYCUpk8Pw0HZMpExS439BRUguRHWoWWNbMdisbeT2No4/sVyTOiHZQW4n
         w9fBkGd8s3ScbTquScEk7ANsTEyXj865ijZW7KRonFGG2mfDiEYAbUJdv/jCy++/YiX4
         HTIA==
X-Gm-Message-State: APuU4Z+byWUZjeh+SJ2ninYGWWwiuawXUMRGqLWnEVSTKf6QX+u6VMFb
	Sy6iKNcoTdaPOYvl1X/6TFtJ+ysUukyGHafhE63lfE2GuI97R10pWMw8KkDRDQMUQWw=
X-Gm-Gg: AZFdTZf92RyogTYJ6yACosUzzWv8CzJCbMWLiCYkX7w0pjQ8QlX3v3KPIlCrzVsvCw8
	tjGd3PBZIFKocRjjeUSGps2691Ldh4dgD5a4Ym4SG7A5/Y/uIBiRbCvR6sU/iJHmsKhlcv736fY
	bVzLsosFyaQoBReGsm39izV4YTiycIWEbZ8lNXUXYHScCgLhjJYYruFzLT7/Sc4Ol6R/oaAzhys
	Ci6O7MoNcXZGIbUd4fD5qN+A1WpSJQjVXGq47bBBZfuEnIale5kcqGxDb3JSeNLUxJTPq4isv74
	KH3suaomyaSazBXAXwGt35TssNnWWayVU74Iu+SIoaKFWWm3e134DOTHjZxoqENvaPZMVPpXTME
	37IIOw6Hm1EzJNybOYt8bY3RzW/+AZ0on+5uHK5qUd4AhTZYwXbXKELzFAsK3U/OqqWpdsiF/iw
	mqI4FoZkkR1yqNtC469AovQNnnh5fqddYHxTM0yNpi69O3ph6x+dkyp0v3k40FIlEAAurhLxQt3
	Z5bwnHS6LBW9l5+cZcFvcz+n9/YNtPOqR2eXfR0kf9dSaXQap04WijL5X2Fqc0J091AbToS3HqV
	g8yOX64FTCc9cLBAAxhJmWKvu63xzKcXet4XIWRUqEKVvBo130rmrVBZ4oU3RakKu1NwKSEF4v8
	YHw==
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr45567805e9.32.1796990895812;
        Fri, 11 Dec 2026 04:08:15 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 13:07:55 +0100
Subject: [PATCH v3 1/2] xen/riscv: panic if hstateen0 isn't accessible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-riscv-guest-stateen-v3-1-d75649d5b54d@baylibre.com>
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
X-purgate-ID: tlsNG-720697/1796990896-F91236C6-1017B3F9/0/0
X-purgate-type: clean
X-purgate-size: 1606
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"riscv,isa" describes the hardware, not what M-mode has delegated. If
firmware leaves mstateen0.SE0 clear, any access to hstateen0 from
HS-mode raises an illegal instruction exception, and Xen crashes during
boot in init_csr_masks(), the first place to touch the register, with
no hint at the cause.

Xen can't work around it either: the other hstateen0 bits keep applying
to guests, with a value Xen can neither read nor set.

Fixes: 8149f72c0cbf ("xen/riscv: detect and store supported hypervisor CSR bits at boot")
Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/cpufeature.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
index b1c614867c..855f69d9c3 100644
--- a/xen/arch/riscv/cpufeature.c
+++ b/xen/arch/riscv/cpufeature.c
@@ -716,6 +716,13 @@ void __init riscv_fill_hwcap(void)
         __set_bit(RISCV_ISA_EXT_sstc, riscv_isa);
     }
 
+    /* hstateen0 is accessible only if M-mode has set mstateen0.SE0 */
+    if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) &&
+         !csr_read_safe(CSR_HSTATEEN0, &tmp) )
+        panic("Smstateen: hstateen0 is not accessible from HS-mode\n"
+              "Firmware (M-mode) left mstateen0.SE0 (bit 63) clear\n"
+              "Please update OpenSBI / M-mode firmware\n");
+
     /*
      * Zihintpause isn't mandatory: the encoding used by cpu_relax() is a
      * HINT which executes as a no-op on hardware without the extension.

-- 
2.43.0


