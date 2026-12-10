Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A22660A2612
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oocgMX+y
Received: from list by lists.xenproject.org with outflank-mailman.1521091.1708625 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaym-00039x-OA; Thu, 10 Dec 2026 10:02:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521091.1708625; Thu, 10 Dec 2026 10:02:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaym-00039q-Kp; Thu, 10 Dec 2026 10:02:24 +0000
Received: by outflank-mailman (input) for mailman id 1521091;
 Thu, 10 Dec 2026 10:02:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbaym-00039i-9B
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:02:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbayl-001GsN-IR
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:02:23 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1a78a8-e002-0a2a0a5209dd-0a2a4502dbce-32
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:02:23 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1a78ae-4900-0a2a45020019-d155dd2ddc17-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:02:23 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso452958f8f.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 02:02:23 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e031b150adsm11687004f8f.21.2026.12.10.02.02.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:02:22 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796896942; x=1797501742; darn=lists.xenproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ljRFENWTT5gaXmBynAVJOcL0RLjTLUjfoxpSE/pD8Ho=;
        b=oocgMX+ymhoS9gPld/xTiDb2BQCrJ1hAspFpHqqyBpVwIc3beEv/nA80aE4z850RWe
         eipHXoQBKI4dIKZpx/fvXquJZtCvXHNaBVZi8Kk3wdx55HhHXIQw/QiDry1MQy8fGXrX
         +7RvCOOqkMwMkIo8rRu350lTsBlf45EdXpCM66Qs684Kf5DKxbiF0z8MDfXUN5/dbkqv
         0r2rew/EdPpA0jGjFHaa6qCNQw4vuj6eD0d7Zk7y1vEQIWHxjB2BRz8qaJWv4i8/1xmh
         TuAhOrBJa53iMFgLI6lpCCSiNA6mz1I1NT5Zl7HMnJhXAIi8bC6u/NxM0dFYEjANm4jZ
         sU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896942; x=1797501742;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ljRFENWTT5gaXmBynAVJOcL0RLjTLUjfoxpSE/pD8Ho=;
        b=IuBx60KoJ4vcl82r/sU1q1hzpdcMudGEN9T/g18agu3gOvXbMi901clKAv1x8z00OT
         ow2Lhh4yymVF2QoHe+Hb8jXTdZA+2wCivdqxD+KsZrm0mGUJ2pz/G0wmHyE73kYu9aUf
         BWXuv6v6rA5KbnIpkSVBZzn6p/je6WbSTrBe4Gl3ru4fqRLO6UF+3OQ3yWzYzJ7ONGg5
         cX60n45pkXQN8QGqRYrreW5mwQTS73JjiT4RN7F8hhKmHaV1KCcv5ksB3ztzDsf8EZCb
         6dzor4T0QFyLTaesoNXdBaQeFnzM8Dl92TpJLAOBGP52ckQdwFqizp08cIfyD0/Ezcfs
         lsXQ==
X-Gm-Message-State: AB4q+uFjKuEdSxtDDe1+YcedsB3pdlcw+aAx/uEJ7Ck3DKDyJFVGcGWj
	CD5McCcPxhp9ptFhCX+vYGhhNReJA6EaQFC9wJ0A7Fi9E/WxOnRa1zr2tyHAD+2HT8w=
X-Gm-Gg: AZFdTZf20619n0qzejSkWDhgUXO7d2HZCircUNIJ1EHNQdCKsCppjuLsIfqzeccKzLX
	EatTGQEGjvn7zvch5doeGM4N5dJy66uZEqMT4jgWbq4NlVo8nD7F+Tmu1RLiXGC3O6D0obwQUHH
	Qf3cCyT5CkQtgLpsRtGk/efYCNO4e6bKKtMFr1ziVyS9RufaKwFjCd1CdWG3Sl3vtxck9uJRBy/
	YREOumwA/UBOtj/K1BUJpDP3YgZvQSIZl0N9zk1EaH0z5ODaMuJq8rHnOmlhi7tvaOTkNI7aBhN
	J8zq+xYleZIF0Buy3R2uAe+V+hjTlY7IxEJxkJ6iPETT8OpwPwL4qJf0B6FDdSl60klwx96wnnf
	Lw0Vulj8uM6qMS5WTz0DENiubUYaaD5FkNhPm/RYokL7M1Jy8PT2sVpSussVgY8PQDAcirIAQdu
	9TTZk717SEljBeHqNduEdI1T6h6e2OkdLQPNhlfgRR3b+jsEF05fJ4sYPRaaUlvn3RtSMqDGCtT
	3x6cTiTTtv3W2gXf5/ijQ4yYbJlUMq0SABlfcyM9VyZ90b6NNWaRI2Lyrzk3/L81TX1WlufSWZi
	aWKkS10RTi068LBl+WXp5IIzNJYwyr33Ut/rcZE8EpsBLSGJMImk8S1PicQqyIzEd4nXzIXyKYr
	Ra+t6ZnLKb43wJP3Azp3bhgAA
X-Received: by 2002:a05:6000:460e:b0:4d1:8b3d:7b69 with SMTP id ffacd0b85a97d-4e049f8a638mr10520031f8f.41.1796896942534;
        Thu, 10 Dec 2026 02:02:22 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 11:02:21 +0100
Subject: [PATCH] xen/riscv: don't expose Smaia to guests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-riscv-guest-no-smaia-v1-1-cd53648b12e9@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAKx4GmsC/x3MQQ5AMBBA0avIrE3SlgquIhZNjZqFkg4iEXfXW
 L7F/w8IJSaBvngg0cXCW8zQZQF+cTEQ8pQNRplGG60wsfgLw0lyYNxQVscOrfVmVlXn2qqGnO6
 JZr7/7TC+7wfSwX2CZgAAAA==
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
X-purgate-ID: tlsNG-720697/1796896943-3238B6C6-C540A2D0/0/0
X-purgate-type: clean
X-purgate-size: 1302
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Smaia is the machine-level part of AIA: all it adds over Ssaia are
M-mode CSRs and interrupt files, none of which a guest, running in
VS/VU-mode, can access. Yet it is listed in the "riscv,isa" handed to
guests whenever the host implements it.

Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/cpufeature.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
index b1c614867c..7b8d048f62 100644
--- a/xen/arch/riscv/cpufeature.c
+++ b/xen/arch/riscv/cpufeature.c
@@ -196,7 +196,7 @@ static const struct riscv_isa_ext_entry __initconstrel riscv_isa_ext[] = {
     RISCV_ISA_EXT_ENTRY(zba,            ANY),
     RISCV_ISA_EXT_ENTRY(zbb,            ANY),
     RISCV_ISA_EXT_ENTRY(zbs,            ANY),
-    RISCV_ISA_EXT_ENTRY(smaia,          ANY),
+    RISCV_ISA_EXT_ENTRY(smaia,          NONE),
     RISCV_ISA_EXT_ENTRY(smstateen,      ANY),
     RISCV_ISA_EXT_ENTRY(ssaia,          ANY),
     RISCV_ISA_EXT_ENTRY(sstc,           NONE),

---
base-commit: 0bb2cc5cde1d0d037e7a22d6a0f860b46fddd2de
change-id: 20261210-riscv-guest-no-smaia-55c2f039a834

Best regards,
-- 
Carlo Caione <ccaione@baylibre.com>


