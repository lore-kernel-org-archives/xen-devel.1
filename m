Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFB6606A690
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aZroF9+h
Received: from list by lists.xenproject.org with outflank-mailman.1539766.1717869 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUj0-0005VO-5K; Fri, 18 Dec 2026 09:58:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539766.1717869; Fri, 18 Dec 2026 09:58:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUj0-0005VH-2S; Fri, 18 Dec 2026 09:58:06 +0000
Received: by outflank-mailman (input) for mailman id 1539766;
 Fri, 18 Dec 2026 09:58:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xeUiz-0005J8-44
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 09:58:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeUiy-009NAx-Gg
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 10:58:04 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b2503a7-e002-0a2a0a5209dd-0a2a4505a930-12
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 10:58:04 +0100
Received: from [209.85.221.52] (helo=mail-wr1-f52.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b2503ac-4cb1-0a2a45050019-d155dd34edf8-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 10:58:04 +0100
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1402254f8f.1
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 01:58:04 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327e6asm19300810f8f.35.2026.12.18.01.58.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:58:03 -0800 (PST)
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
        d=baylibre.com; s=google; t=1797587884; x=1798192684; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J78n82IwQgMFcdV7Vb0kBu9MsTAFJp/GiVkwf/Wv6fo=;
        b=aZroF9+hwn2d4cl3NQ4wVRLfY7YNfA2H1N2k8cWtGF9Cgoty1p+LxZqDpwan38Oc0v
         qbqtAje6ud1BWlhCfF2HIoLUkkQ96TlG8RlZ2PxMxhjZ1PSczYOEir4cviQPUP+21jYa
         K0i9PuaE3a/OLVDSs26iUvQ1Q69BS/+GxIeKIHcDThnw8PQqxC30cIovuk2kdrsfzMaE
         TMtfDHPxPkYLLA+BHwacn8VMQcx9PgCLcGpc6vS8B2iZJmU+TocWSGR2NeKhXZyXRUIO
         6q5LvmN82KcZdOSiHAUHYP0f/is5RH6oDIcWzyNJGb1tGjM8hwloUm+d71uR60/d26o3
         qz3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587884; x=1798192684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J78n82IwQgMFcdV7Vb0kBu9MsTAFJp/GiVkwf/Wv6fo=;
        b=XOa9bVBXQT9g55MqnEBHbJHEIUkWfgdj9+VXP4MfFC/mxqPU+tu3zpORI85+Xxyjut
         20doxbj9MUUe00k+jScrL6LO530s0frbXvH+fI+E7//WRYPMQQMjwv6DGaIKRsFpy4rm
         lUgfBN0cmjMtMftqjntseU55hIKaa2sjPqUW2qDrChgXNBbuJzBHRY9AlhbQVVWA8d7Q
         SldznJuD3y3XCH3MidWL6J2Q6VTkCzD73gSi/iHYLNQL/lkyV6jih/l41DKM2DytQwKg
         CBCcTTFtMYrAoeTiuvYayRvoPmpC4eKCTjNTCovLwNjad+kZ4g6UJcW6+5u8CjNTZ0/o
         m+rA==
X-Gm-Message-State: AB4q+uFj3u/7jsrSmtJdmeKaVbvdfTU4ebmU7b4Gbgg/+Xnm1pn9u5PB
	ji8soex8YJTcr2cmz9rUu3qGluT1oz+k8zOaZsdwgJ3hutZqaaw5lmiH1bn0Jr3OiZc=
X-Gm-Gg: AZFdTZeLppwri0V+P4hdXcN0GdZy0JJyDGusZm/VqXuh+C++A1hc1V19LxjU9v3MIGi
	8OV+KS5FJRduZXgRzK4EWIGdN0GjAqZdjcrjPomKUuysfGHJbCfN7YYrSmffquMXmRNogQFId6w
	zfLevpKG7ZnSxIZKwugy2tKVr9rRJR+E7cHv2yZolnMzRkiDPXJRxBa3nzmrFRTFGzM5v7NIu9z
	68UStsdgU2NHpz3rp7yBuaCWxFqAlbHAMd+flCNynGOic6T9WuNZ/SScYZBU8YerS7F0A5XweO/
	mS9AbNbwBmdR4nYd5PdlFwHpm0Ij6+2LYMeObxa3zPUHeNWBUy0LQeyr1Nb0zdT0QpeuNPmCN4S
	GGS18KS0sfccaskMns3X5njqnufmFcVnth0gyxQ0Q4s8VMMbruOx63NufyPVbSb3Nek9wouZekk
	54gZpbCEy7lcM3UuhrHINhOJxfLGVEAlj8FT+w51PbAAESJ6NmrZuxuSLi3+WqqXI333e/jD6ab
	NlUirelDgZry0nQWoVVmbjZu+GyYWkb2Yo5QCBjA30BsROpJ2lJUPxIFEShg3JKGhZoHSJ16dfm
	e0dZO+MYA4sRpnOxW7ng3pTlwWzIjPm1n9A7TZVhpH2xXGqUg8VPXk3a/XXuqaOLB9dofGaKYul
	op4lyUuFaWU71p9d4xkSa1dUs896BBEaxzn0OSqaLdfho
X-Received: by 2002:a05:6000:2b92:b0:4eb:e388:649b with SMTP id ffacd0b85a97d-4ec1fa54bbfmr6043924f8f.21.1797587883937;
        Fri, 18 Dec 2026 01:58:03 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 18 Dec 2026 10:57:59 +0100
Subject: [PATCH 2/2] xen/riscv: implement guest_mode()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-riscv-debug-key-v1-2-a2f5fceeb838@baylibre.com>
References: <20261218-riscv-debug-key-v1-0-a2f5fceeb838@baylibre.com>
In-Reply-To: <20261218-riscv-debug-key-v1-0-a2f5fceeb838@baylibre.com>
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
X-purgate-ID: tlsNG-c201ff/1797587884-F76BD2A1-3628BA96/0/0
X-purgate-type: clean
X-purgate-size: 950
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

guest_mode() is still a BUG_ON("unimplemented") stub. Its only caller is
dump_execstate(), so Xen crashes when the 'd' debug key is pressed.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/include/asm/regs.h | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/xen/arch/riscv/include/asm/regs.h b/xen/arch/riscv/include/asm/regs.h
index 24674d37cf..7f6a64786d 100644
--- a/xen/arch/riscv/include/asm/regs.h
+++ b/xen/arch/riscv/include/asm/regs.h
@@ -4,15 +4,16 @@
 
 #ifndef __ASSEMBLER__
 
-#include <xen/bug.h>
+#include <xen/types.h>
 
-#define hyp_mode(r)     (0)
+#include <asm/processor.h>
+#include <asm/riscv_encoding.h>
 
-struct cpu_user_regs;
+#define hyp_mode(r)     (0)
 
 static inline bool guest_mode(const struct cpu_user_regs *r)
 {
-    BUG_ON("unimplemented");
+    return r->hstatus & HSTATUS_SPV;
 }
 
 #endif /* __ASSEMBLER__ */

-- 
2.43.0


