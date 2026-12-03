Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19419606A32C
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mz0xSD8z
Received: from list by lists.xenproject.org with outflank-mailman.1511895.1704244 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2jY-0001lQ-1m; Thu, 03 Dec 2026 09:04:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511895.1704244; Thu, 03 Dec 2026 09:04:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2jX-0001lJ-V9; Thu, 03 Dec 2026 09:04:07 +0000
Received: by outflank-mailman (input) for mailman id 1511895;
 Thu, 03 Dec 2026 09:04:06 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xZ2jW-0001lD-8d
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:04:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ2jV-002ouz-4I
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:04:05 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b113076-8faa-0a2a0a5109dd-0a2a450bb7f0-34
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 10:04:05 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b113084-b7e8-0a2a450b0019-d1558035dc48-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 10:04:05 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso131114355e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:04:05 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm86938105e9.11.2026.12.03.01.04.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 01:04:03 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796288644; x=1796893444; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FX/SGNSf8x+/Ua4p5YYs32ouEsjU2oJ9ZE9NoS8J8XI=;
        b=mz0xSD8zXcvwVKO7bCQcnfjVkcBFf0e2d6xs36eGY3/wXa/1290bitmgZYEK/nRmz1
         JlWOtqb43F0emHSatARL7BHcrc3PRHyOVvgDL3XNI9It/IPVJr//DUPsXOBquVOzSDmU
         LsrwRPNixAlpLTrKtRP3S/fL0f758O7hRnAA2/tWkYj0nq5RnUyUtZq+05S62tGk0wwe
         rr1uhdN3xLDKw8JdQn8bOPOb+GGBrow9oLWzfGdYusrRNk03nTL+FG+bIp4pxiDzYrAQ
         J9fw/6cA7MyS1aXGehtegDdjlk+YItibiCrje8PMrk6Tbi+xwEZVnYKVTFstxvMycqjQ
         wO6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288644; x=1796893444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FX/SGNSf8x+/Ua4p5YYs32ouEsjU2oJ9ZE9NoS8J8XI=;
        b=Mbw+86BKtAhZewQvNLZ7XvNaXWgeY/1m7W58NJDTLZMJdqD8eX55CTB+i0gTKvKMe8
         hIQUhqNUVQ+fCcV7/DkE1Oz9iaxyfj0T2Z1aWE16IqopcijY+t/rUn5Z4tqNQ+6xo8y/
         rQ+hRTJTjnqOhn5mKDkCcxHixMk0bYu6fbrbtYauump+Jht29Ecke8X2ApRGKjb90iB/
         OE0nV807EAWuqG30vtsaaEN43XF3EbgZ/W0n/EEwUefLVtzEHkSC3Si/BPbvHaltBjZt
         0tvqtOI8izJnKO+JQoutf7aCNc3Q3lm1xwkEO2co3Zwmj8HNN04+MhFPqhXh75tNjIPy
         4yDw==
X-Gm-Message-State: APuU4Z+W7taH/N1hfTT3/NKbp7Xhs07FSVVhYZzhyHN4WJttmlOcuMa4
	ANgJhDbiNElvPcijO9t+Vlbky1eiXLqQ3CMlZRUt75ROeu0eP1//pXxas31uaw==
X-Gm-Gg: AZFdTZcrNvhy1p31JmPu4kFolK0Q+NNDwrLWyHRyxFVo18wAlSrb+jMwLPUB3P8WCXO
	45GZDon7bS9Hg2HaBG7KBG8Mi72fMqCKVh26ZcLiLwGkeGdn+PeKr66M/JxW4woC/pspw7Z8DtI
	/nEYpQ2DRm1pXBROLf/Lo+B9YCJ12szIIpL4xGHN2X7UASDG+IPnxFeYP4KzyNrdG2wVkCaw8ob
	8+uAiN7Kqoq09PRHFZ4DA9SQpBcrBMu+sSOW3EK45MZ8k+7G2h9H4oD1efhlLhECdGsDa3D7Olf
	dsgcxsljpS40I0XXF6vv0qle56BmfPgt5INP0fCEHyNG9QyE2noeUeUL4/xGxVooBt/zKeUAhMk
	9QRCORq94zl6Kb7IkECXPr2igE5j5rAmopgVXg/IlOqBJIiH4Igc/eptjQB1BmOexFu0Mt0NDqG
	7PARMwBkbVdfVrsMqI5KPxhadIKdbs3izry6BFPrY5c6LyHFKL2yWH3wG2L2dYN097Yr8JkiIU+
	c2xGuUz03UdOT+hKxARx19uiSNp7qPinS/2DfW9Hy3JvRAE24FXciesr6oOGfTKzkHISfvhP5Q5
	c1ZA9hgXtRWB+DQQRqXN8rqmAmlpakAXtw/TuvlllkTMZvk5UHSME7KYNblvwGtQ4tqL
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bb8881e969mr821366195e9.28.1796288643698;
        Thu, 03 Dec 2026 01:04:03 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Bruno Verachten <gounthar@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/riscv: print the actual FID for unsupported vSBI extensions
Date: Thu,  3 Dec 2026 10:04:00 +0100
Message-ID: <20261203090400.38509-1-oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1796288645-19EC69EA-3C4B15C1/10/73395122804
X-purgate-type: spam
X-purgate-size: 1531
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bruno Verachten <gounthar@gmail.com>

vsbi_handle_ecall() reports an unsupported extension with
"FID #%lu" and regs->a1, but the SBI calling convention puts the
function ID in a6, already read into fid a few lines up; a1 is the
second argument.  Print fid instead.

The decimal format is kept as the SBI spec refers to function IDs
in decimal (e.g. "FID #3"), which makes the log easy to match
against the spec.

Tested on QEMU with a guest module calling EID 0x0a000000, FID 5,
a1=0x1234: the log read "FID #4660" before and reads "FID #5" now.

Fixes: e717a5a4 ("xen/riscv: introduce vSBI extension framework")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bruno Verachten <gounthar@gmail.com>
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
I put my Signed-off-by as I applied some comments mentioned here [1]
before sending it to ML.

[1] https://gitlab.com/xen-project/people/olkur/xen/-/merge_requests/47
---
---
 xen/arch/riscv/vsbi/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/riscv/vsbi/core.c b/xen/arch/riscv/vsbi/core.c
index f5ded8f6765c..943f73a776f2 100644
--- a/xen/arch/riscv/vsbi/core.c
+++ b/xen/arch/riscv/vsbi/core.c
@@ -42,7 +42,7 @@ void vsbi_handle_ecall(struct cpu_user_regs *regs)
     else
     {
         gprintk(XENLOG_ERR, "Unsupported Guest SBI EID #%#lx, FID #%lu\n",
-                eid, regs->a1);
+                eid, fid);
         ret = SBI_ERR_NOT_SUPPORTED;
     }
 
-- 
2.56.1


