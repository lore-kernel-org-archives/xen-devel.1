Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FC3606A682
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=KuSLxYBC
Received: from list by lists.xenproject.org with outflank-mailman.1551647.1723368 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AB-00086q-GR; Mon, 28 Dec 2026 10:41:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551647.1723368; Mon, 28 Dec 2026 10:41:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AB-00086j-Da; Mon, 28 Dec 2026 10:41:11 +0000
Received: by outflank-mailman (input) for mailman id 1551647;
 Mon, 28 Dec 2026 10:41:09 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4b740005ffa@swg.vates.tech>)
 id 1xi8A9-00086W-R8
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:41:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8A8-001pry-Nq
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:41:08 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4b740005ffa@swg.vates.tech>)
 id 6b323cb2-8faa-0a2a0a5109dd-0a2a4508c592-26
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:08 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d4b740005ffa@swg.vates.tech>)
 id 6b323cc4-f659-0a2a45080019-b9ff1c228a05-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:08 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3d4b740005ffa.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:41:03 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 5D81C920043;
 Mon, 28 Dec 2026 10:41:02 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=HoOMq1xbzh9M9jzRGHlhIWy9jDursz6y1/BKP7cz/n0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=KuSLxYBCUQXufPuGppduQ6RQQxKruZaf1ifMU3+PRvjtXGFxWkQoVqpQmZb/PXop8Y1PFOg63
 hvcJ9FOC9SVJfWk8zmcDsEsQMuP1hOlD/I9YByPr8peC8oAN1AuSgcxRXkyP7ua69+XionfA+06
 mEWBxyaCutXZoqhoWtnd/Fj8Q+FrP5XZZPUOm5fhbmhwr8RiTvkhiV/MiBf0Z0HZL9qUs7b01Io
 bedZVDvligSUAknxWryVZGLEkZTJbPfXLvJwqVdYhjWtTKFawKP+qxrlTWLgE7YayAt84BzASaz
 ZJeiv9hgw3fgiLqAXKZYd16NL5b+hzL0LipO4/VC+hYQ==
X-Zone-Loop: 321232cb358a94dbe505b35457282f005dec78668ed0
x-campaign-type: default
x-transaction-id: 42b34eb5-5f04-4e12-8761-0fe225528ef3
x-swg-uid: 01-ff8aceeb-9708-40a7-b3fe-f7e2978c62ec
X-Mailer: Sweego
Message-ID:
 <1798454463.8631fc262581453bbf619ec5b2062170.1a2bc3d4b740005ffa@vates.tech>
x-swg-bid: 1798454463.8631fc262581453bbf619ec5b2062170.1a2bc3d4b740005ffa
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Hiago De Franco <hfranco@baylibre.com>
Subject: [XTF][PATCH v2 1/8] build: pass -fno-pic to the assembler too
Date: Mon, 28 Dec 2026 11:40:47 +0100
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=2033; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=+6r2o6DjKKyTDTVU/t5Li5Rqj4oaT2ku2CId9FE4n2s=; b=Lo8osT2Yag5mTxg+p87SHBby+NLdwdtX/cHxUnhheJwr4g5pGcJthB1zsQNftIr5Mqv6OV/8J 877Wxn9QvWbDsv2xQOZC8ts9Fp2x/JaxltBBqCtAcJ886K09Ytc22tt
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454462614
X-purgate-ID: tlsNG-c1860d/1798454468-CD94A87B-C934E0C2/0/0
X-purgate-type: clean
X-purgate-size: 2035
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

COMMON_CFLAGS carries -fno-pic, but nothing passes it when assembling .S
files. On toolchains configured with --enable-default-pie, the default on
Debian, Ubuntu and Arch, the RISC-V compiler driver then hands -fpic to the
assembler.

This makes no difference to the code generated on x86. On RISC-V it changes
how pseudo-instructions expand: in PIC mode, la loads the address from the
GOT instead of computing it PC-relatively. XTF tests are linked at a fixed
address and have no loader, so they never need PIC.

Move -fno-pic from COMMON_CFLAGS to COMMON_FLAGS so it applies to C and
assembly alike.

No functional change on x86.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v2:
- Say in the commit message that only the RISC-V compiler driver passes
  -fpic to the assembler.
---
 build/common.mk | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/build/common.mk b/build/common.mk
index 0aa1860..c4125d9 100644
--- a/build/common.mk
+++ b/build/common.mk
@@ -17,7 +17,7 @@ $(foreach env,$(64BIT_ENVIRONMENTS),$(eval $(env)_arch := x86_64))
 
 comma := ,
 
-COMMON_FLAGS := -pipe -nostdinc -I$(ROOT)/include -I$(ROOT)/arch/x86/include -MMD -MP
+COMMON_FLAGS := -pipe -nostdinc -fno-pic -I$(ROOT)/include -I$(ROOT)/arch/x86/include -MMD -MP
 
 cc-option = $(shell if [ -z "`echo 'int p=1;' | $(CC) $(1) -c -o /dev/null -x c - 2>&1`" ]; \
 			then echo y; else echo n; fi)
@@ -36,7 +36,7 @@ COMMON_AFLAGS := $(COMMON_FLAGS) $(COMMON_AFLAGS-y)
 COMMON_CFLAGS := $(COMMON_FLAGS) $(COMMON_CFLAGS-y)
 COMMON_CFLAGS += -Wall -Wextra -Werror -std=gnu99 -Wstrict-prototypes -O3 -g
 COMMON_CFLAGS += -fno-common -fno-asynchronous-unwind-tables -fno-strict-aliasing
-COMMON_CFLAGS += -fno-stack-protector -fno-pic -ffreestanding
+COMMON_CFLAGS += -fno-stack-protector -ffreestanding
 COMMON_CFLAGS += -mno-red-zone -mno-sse
 COMMON_CFLAGS += -Wno-unused-parameter -Winline
 

-- 
2.56.1


