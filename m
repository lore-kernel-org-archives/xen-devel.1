Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF601606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AGmz3AIt
Received: from list by lists.xenproject.org with outflank-mailman.1510631.1703326 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlcq-00069L-3O; Wed, 02 Dec 2026 14:48:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510631.1703326; Wed, 02 Dec 2026 14:48:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlcp-00069D-Vo; Wed, 02 Dec 2026 14:48:03 +0000
Received: by outflank-mailman (input) for mailman id 1510631;
 Wed, 02 Dec 2026 14:48:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <hfranco@baylibre.com>) id 1xYlcn-000682-QM
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 14:48:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYlcm-000pof-2Y
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:48:00 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b102f9a-bab6-0a2a0a5309dd-0a2a4502bb0c-18
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:47:59 +0100
Received: from [209.85.222.46] (helo=mail-ua1-f46.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b102f9e-4900-0a2a45020019-d155de2eadb2-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:47:59 +0100
Received: by mail-ua1-f46.google.com with SMTP id
 a1e0cc1a2514c-98301b325c4so3950867241.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 06:47:59 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:eca1:7da0:8d3e:ef20])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7d6e7f3d819sm42549925137.3.2026.12.02.06.47.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 06:47:57 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796222878; x=1796827678; darn=lists.xenproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CnQz1vXmN2w5NkHLSwT0NB3pelYXw8qzUrxbkwvbV+4=;
        b=AGmz3AItO3xnrSg7YPAo2QYCIMQZT4gX0yGUsYC1kbpxITv1CaL3EOXoMozECcntYU
         gO82vYKLqtdbh907zcO5RAktxvyrVVOSmfCL9UGfd5YhwrBjlhwgUdNwAFiYK+dKE2Xk
         dBla+T7CZAWfyGklo5CPNGNpb4kubXTPIe8u09aWfTq4bl2w6Cms0StTd9thIT3x8u3v
         bdpMpUHWC+tomGG4vcDENYsw+kLxFVpTpNcUNwsfSQeYXGC7l4QQTP8BjcsL9gypht0v
         2HWwcWpBhCDN8yyEZ+9eruOXMrxj0HxFsm95Hmck/uUIlr3zeWV6rKT7+RZC2FOkcXfq
         oK+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222878; x=1796827678;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CnQz1vXmN2w5NkHLSwT0NB3pelYXw8qzUrxbkwvbV+4=;
        b=AaFJGbF+dhxk02ZxOa7YXGr/fCo89tb/GrFm1G65UdIVzP72TnyotUCBYmAykmezQW
         Mg81XfmPFPnhXvG4nyKlczHxg1t5i4xR04cGr94nST/rb9hKCKvC5vzASrJW//HGR1Im
         dxbmTy/xNbensJ/FbRl8JqX7HjLbSn8nZwmPArsdOjm+UUrQnWtlJ99scDUNwNTfWsmo
         WkbPTlQqC51amHqD1BSXB5Hcj8HVkvbJj0Z+NrsJ8h6ryegVwmxhI4gdZUnEkEfUmvp+
         gjUV5lquxx+IqiYO9kRU82aswP40K9pJaobyxSQDZfWr5bSDtJy3nbW64XLTKRUBUKHz
         7jgQ==
X-Gm-Message-State: APuU4Z8S8Szj+N9ztDCsLAiewRLRbTIvVoqph8SSojOuCD9Iq2RXR3oh
	YxVLPYFpRBPpKkj2OBI9epQjlRspBJ+QZmxFQF4VfJctE8w0G5jM5+eLaP17A+fynGw=
X-Gm-Gg: AZFdTZf0yKKrDLXNO23O7ld65je6uCFHKzULlaMCY1/9QsLhoJsA3+E0x+jixsAXjsg
	twy9qlbe8Cn2bzyGYBk2DuA7RYsRsmo6AbfAkRz1h8x18FJLwQ4Uuja9rZwnpy6zElyx4uTjjxb
	gvdd2acPkdlMvbjXIj7v73vmDki9hZK0u8L0ucHbo/9UB3Y8pBr9Gjs92AN8yJgNfnTl1GHK8Uv
	Va0pSNjnyWW7AIGQw5EpJVxIE++PeAv2DiN3B2J86zozUgJFztxEm9lvGNq12hMVjitVvQmXr6E
	ppzpYTlTchZZCDHcV6RidGbl1gM/HwG6iI51GxOEGLWSFxXpYXHmXYKxFTtEOFBsyMPWVDnW6t1
	oYA4rFxs0keP5CQRLbLEq1Hf3gVgejnLniNJXaFozj9UuIbYfjl/QzYjshK5fVGjm5hF9CQyJrW
	i8P6xWdIeR/us9Sc54OkBtYEhspVHUypRiseYSxhEZ3qiY3NigYg1etMnQYtg5gtipTCKgxbo9I
	7NeG/ICUazc+21EzszI8Ce10dWTBfXeEHDeThxyjkUP1dmlwqWux+VoZF7K8nPYSAI3ZgeTntAU
	K0tRxuD0d4SBBOAIlGwHnabqPA6kmNuqShMEs5UfJv1OEpsuGcCoYYf2Xctej3BgYALIAzxE4mo
	jq18y07YGFeQ=
X-Received: by 2002:a05:6102:6889:b0:7c1:6de4:9f67 with SMTP id ada2fe7eead31-7d72b36b937mr28515335137.2.1796222878060;
        Wed, 02 Dec 2026 06:47:58 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Wed, 02 Dec 2026 11:47:27 -0300
Subject: [PATCH] xen/riscv: remove duplicate fdt-kernel.h include
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-riscv-drop-dup-include-v1-1-1f422aa178a7@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAH4vEGsC/x2MMQqAQAwEvyKpDeiJFn5FLDSJGpDzyKEI4t8NN
 rNMsfNAFlPJ0BcPmFya9YgudVkAbVNcBZXdIVShqx1omulCtiMhnwk10n6yIHHbzLwEHwI/J5N
 F7z88jO/7Ad2MFwBoAAAA
X-Change-ID: 20261202-riscv-drop-dup-include-cd53bdf2d53c
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>
X-Mailer: b4 0.14.2
X-purgate-ID: tlsNG-720697/1796222879-F218A6C6-61A85A66/0/0
X-purgate-type: clean
X-purgate-size: 987
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

domain-build.c includes <xen/fdt-kernel.h> twice. Drop the second one.

No functional change.

Fixes: 913cf380cf ("xen/riscv: implement make_timer_node()")
Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
Drop the redundant include of <xen/fdt-kernel.h> from domain-build.c. No
functional change.
---
 xen/arch/riscv/domain-build.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/xen/arch/riscv/domain-build.c b/xen/arch/riscv/domain-build.c
index 1e3abe259ccdd7dfc2485cb231864249f568a207..4c8e505df0a0fe89c6073951d9833d81a102a367 100644
--- a/xen/arch/riscv/domain-build.c
+++ b/xen/arch/riscv/domain-build.c
@@ -3,7 +3,6 @@
 #include <xen/fdt-domain-build.h>
 #include <xen/fdt-kernel.h>
 #include <xen/init.h>
-#include <xen/fdt-kernel.h>
 #include <xen/libfdt/libfdt.h>
 #include <xen/sched.h>
 

---
base-commit: 0f5037b465b647428b66ba2d413f44315d5b97d0
change-id: 20261202-riscv-drop-dup-include-cd53bdf2d53c

Best regards,
-- 
Hiago


