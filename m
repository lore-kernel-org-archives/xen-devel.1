Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4AC606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cagpnog5
Received: from list by lists.xenproject.org with outflank-mailman.1547927.1722308 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xghtE-00004v-3J; Thu, 24 Dec 2026 12:25:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547927.1722308; Thu, 24 Dec 2026 12:25:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xghtD-0008WU-Vh; Thu, 24 Dec 2026 12:25:47 +0000
Received: by outflank-mailman (input) for mailman id 1547927;
 Thu, 24 Dec 2026 12:25:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xghtC-0008WO-9d
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 12:25:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xghtB-001aQm-6Z
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 13:25:45 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d0efb-bab6-0a2a0a5309dd-0a2a4502e340-38
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:25:45 +0100
Received: from [209.85.208.44] (helo=mail-ed1-f44.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d0f49-4900-0a2a45020019-d155d02cd487-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:25:45 +0100
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6c930481f2cso3766458a12.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 04:25:45 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3168sm428958166b.35.2026.12.24.04.25.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:25:44 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115145; x=1798719945; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JpBPMgq5JRWntvmECpRsVV48BmYj9yLyT/ZWI/eQNZo=;
        b=Cagpnog5JKIX2bXuh1UtnW9U61JnfcVLEnojexbXps4hEVLVclbmA4uiU4xyPkgxjh
         102aqkKfBhoT290NUWHiHdBRlutMEtbZ6XjAoEOY1JYMFG/dHmF5cI7HXMehWxmSj3hV
         km7v0Ze/weokZIiZxDhJzRsXneu/30OV29mu8EuQZECT+p6yDABLNs9VS+46zg3iwtDH
         UaRFP7Ah4OakVVKP/nDMgxEsz/3ZGymjJidjjXd9wDu8ZJ2L69d8FEWYm5A1F5z5CGyM
         o+cZX8qYKD8UNH44AuSq5lggsolQMuijOOrp2zT24uMFma28ZtBjFoOjLdQoPO4kEuVd
         /q5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115145; x=1798719945;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpBPMgq5JRWntvmECpRsVV48BmYj9yLyT/ZWI/eQNZo=;
        b=EPEkWFs4EIRvPcfzK/iOXyfCUlkFlK8NWLfd+/GFDaVsKCryLAESA8Un5Z1LUq9sl1
         AlMF4fVi9yQywsnH0RUdCXEIuOMupgSMBCGGWNSSoRf2wYnEMPa1Lv4CqzrtfUGzbAvi
         fagvuNVrpqIBECKQba0G6+bzMdUbRCZZWf7DcpD8TM2LtKmDN6OBBICnSFl0W8UhB5Rv
         DV11ENXj92NGR1FNSmk6EgSzhIMowr4wdeaCn2cyeGRH1M9Ofk7uKD9X04Zn79964McO
         ahVv4k2uMUUAiOJUtCxiPLZdIVfS7eFhuDHJoGgBJ8rIda59OScTr1XoBGt33NwhKo4Y
         UDbg==
X-Gm-Message-State: AB4q+uHDqXsxWW6PsmJfYpf+D9WRbP2GA4nFB+pccft5gjTqar3K9rag
	fePB/mwyQ1+n5Wklzxdw4kTRcutk/Yu+kekzX7erU0znsQq4cBVJny9bskUT5Q==
X-Gm-Gg: AZFdTZdVHbaA5Y24amMxwbcWplok02eqi4cCjn7GIFVlvi0zsjj8u7uPn/neuD4VBA1
	lI+X988MPkigcQ9yqMT70ABdL9k7G+i9udO6h6cxhs19aYixqO3V8h39wTxtKiensH3PdCUHOrl
	WC6IzvIxJQB5vcBLHq3/nvJ6MtWDEqQRhMM5SIGw57oysx+UtBBHvPwnFY04SzaDkN0Br2P90Ca
	msXIDcRtDhWLMHQ8J6w464dvQI9cQ9u0OAxt2kAB52hr82WbVGLPhZK6h9IoSu/RMMw/zkdxo5q
	2TFItMxbeRqf7p7TDQ8b3FBVgem5u1wJzqeZ3r8gHh81mZzKB19TJC3RbXD/NC8Udp1X+nkB7ru
	4l4/Y8/wZrjV/2LKfVkUSQH72hTsnMUCmrC+cI9Z1c5IJBs0jSooU3mZv8+RQ/Ie768xfF/z6Rg
	DVfZe3783Cv8daUcdb2hrOcXOJyCR32LE61icvFijeue+SEWSH2T4Y1k27Gd/lC99cILZkupWWv
	87feEbNZ1bdAY7PzlKBFjCYEaGweGn/OkDuTNuwdlmjykt2Hdkpf1LRk5FsUyUYpMZjIA2iKWif
	RoeDgYjAiUwNJjeN8t3bw/iU+rht220uqDTBkQu4ubJqqC55ggL1T/Y5dTOcDFModfu5J12mcbs
	g5ZHGe/tW6WM77Q==
X-Received: by 2002:a17:907:1a98:b0:c1c:4a80:30c4 with SMTP id a640c23a62f3a-c59ea7f882fmr561284566b.11.1798115144445;
        Thu, 24 Dec 2026 04:25:44 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/riscv: use guest_mode() in do_trap()
Date: Thu, 24 Dec 2026 13:25:41 +0100
Message-ID: <20261224122541.61687-1-oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798115145-F178D6C6-38C5F4E6/0/0
X-purgate-type: clean
X-purgate-size: 1232
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use guest_mode() to find out whether a trap was taken from the guest,
instead of open-coding the check of hstatus.SPV: since commit
2fe07c88cda9 ("xen/riscv: implement guest_mode()") it does exactly that
check.

Include asm/regs.h, which provides guest_mode(), rather than relying on
getting it indirectly.

No functional change.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
 xen/arch/riscv/traps.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
index dd53454f23f4..309bdbefea51 100644
--- a/xen/arch/riscv/traps.c
+++ b/xen/arch/riscv/traps.c
@@ -16,6 +16,7 @@
 #include <asm/cpufeature.h>
 #include <asm/intc.h>
 #include <asm/processor.h>
+#include <asm/regs.h>
 #include <asm/riscv_encoding.h>
 #include <asm/traps.h>
 #include <asm/vsbi.h>
@@ -195,7 +196,7 @@ void do_trap(struct cpu_user_regs *cpu_regs)
 {
     register_t pc = cpu_regs->sepc;
     unsigned long cause = csr_read(CSR_SCAUSE);
-    bool from_guest = cpu_regs->hstatus & HSTATUS_SPV;
+    bool from_guest = guest_mode(cpu_regs);
 
     /*
      * A synchronous trap taken in Xen context may come from a probing access
-- 
2.56.1


