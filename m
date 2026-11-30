Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D56606A33C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=gDH/t3Dp
Received: from list by lists.xenproject.org with outflank-mailman.1508067.1701083 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY4oJ-0004UM-Jg; Mon, 30 Nov 2026 17:05:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508067.1701083; Mon, 30 Nov 2026 17:05:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY4oJ-0004UF-H9; Mon, 30 Nov 2026 17:05:03 +0000
Received: by outflank-mailman (input) for mailman id 1508067;
 Mon, 30 Nov 2026 17:05:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xY4oH-0004U9-OK
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 17:05:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY4oH-00B9S2-1G
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 18:05:01 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b0dacac-8faa-0a2a0a5109dd-0a2a4502c6ac-10
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 18:05:00 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b0dacbc-4900-0a2a45020019-d1558030e890-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 18:05:00 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so74131935e9.2
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:05:00 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba6a0d65fsm462282455e9.3.2026.11.30.09.04.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:04:57 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1796058300; x=1796663100; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YC25SnDH6yt+agUAk63hU8TPX3GRE/4ry9IIoCTukKo=;
        b=gDH/t3Dp2It24w9Z3sCxfqIQrnGFiKBzifMds/yEGL0X0y8tLQunBwzVDcdbh8E9vJ
         n/FYCsrxXx8bIV4gXXKCdGWbixmLGLlVR+D+Q6UOzold6n/07/W1AmklXz3zLcCg0HDZ
         QgCgAawJyO43MwCHRNfUoiQVUdL87ivZnRk3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058300; x=1796663100;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YC25SnDH6yt+agUAk63hU8TPX3GRE/4ry9IIoCTukKo=;
        b=HfsMgfICfTyqcGH6te0FV4BICXp/lDrEutYFjEbxJfRG8asExIkesqdd7A41A+ker2
         t1rI5ccprANOkzsfyapmqDbGb0bUybcGBRixUPzdBuIkYOa3jjonR4832wTRl3AGCt5P
         EoIaMqTkEpOjQe+rELZbsRtgkppDOBjb/Q7A7upUuGQoTB5UMfTLMkKOkoNEuPfTQzoj
         sZ05Orsx/fjjXiTMCQhbJv3JtZuWe5yZm5HO8uwarZ2COiRon7i3kbHhnuaiKUoazDEs
         QCIROWQFSrjVbSWw1SOwVQQBNS4dXveKNeWnx4q4Sg+P1KxgY72K/68KlWXLxbUwB1qg
         DSGQ==
X-Gm-Message-State: APuU4Z+FCIe5YvmTq2k8h6GvT5VKvy2tGEA+rSIiMNtoOI5ZOV+Mmj9H
	aCsZjrIzWD/3iKEIIqy1KxujINAW2pllIPHA05zslxjkgWeEP9ZbXfswxrqeCOFduUIYetady//
	h8SbdA5s=
X-Gm-Gg: AZFdTZdskVczTQ5gK0oCaDdFPX0Hsw+lqzB81xrB2tusm1kvAGVRkl304ITmts+dc1Y
	KJhFNgyHU3jR3iHIqdyWmhWihV9Atrp45iWH+8sfh9TI5jGINEe1ialAOGjdUsqQvBSMaNX419t
	0mWndj8TuycfzcCqb+z00pIXhU6zg1/LnGsQmiUBoH1RuFwRBstb1oYucV0LIBNSgGi53xgHgRk
	MyOAF45mpPCY9p02MbbYaserjMmEK56Be5QFZBsdNFYZH583FxjuOde0ii9/aMLIs5TQa6SrCJ6
	r5H87KQqGiVE8h6Eki0RDQIhY4340FntwLzOL8dQmMmtaaYJekEuegkh5LIKQuKh8H6tm+mi00+
	WZ1aSfDpEyWa2jKwAY+Kp7L3S0sWyZvXY4OfCST/dEy6DIac59N4CXg7VX4oHpJB/3nGEBVPoUi
	R0HUMiQkzRThoSvEsAhRgW2aQFTiBl7TsFhOGxy4H/uwh90bGa4x4T7h94L/lAYitO/gAM7Reml
	581ck1kKQ6Lf/t59Ehr4nRMvoUW615r3awmxA6x2y/fmYY+g1H3v0Ic7ZsgD7ik4bZvlnEQBMqd
	iNtuXQhsPc8C0OZ4k+KB3Db8oDl9WiN0D/j9n6Ss+mxb3i9eqk4k8sDW8B9d7mF34PTAbsOp5IS
	cIRKQ
X-Received: by 2002:a05:600c:6748:b0:4bb:6a2d:b42d with SMTP id 5b1f17b1804b1-4bb88824e64mr667562205e9.31.1796058298562;
        Mon, 30 Nov 2026 09:04:58 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Michal Orzel <michal.orzel@amd.com>,
	Doug Goldstein <cardoe@cardoe.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Jan Beulich <jbeulich@suse.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	"Daniel P . Smith" <dpsmith@apertussolutions.com>,
	Frediano Ziglio <freddy77@gmail.com>
Subject: [PATCH v2 2/4] x86/efi: Move the trampoline into .init.data for EFI builds
Date: Mon, 30 Nov 2026 17:04:56 +0000
Message-Id: <20261130170456.879579-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261126210337.746228-3-andrew.cooper3@citrix.com>
References: <20261126210337.746228-3-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796058300-F9D296C6-F699D0E4/0/0
X-purgate-type: clean
X-purgate-size: 3301
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

... but keep it in .init.text for xen.gz

In an ideal world, we'd remove all xen.efi writes into the trampoline while
it's part of the Xen image.  Two (trampoline_efer, trampoline_xen_phys_start)
are easy to fix.  Applying relocations later is doable (requires coordinated
effort with the MB2 path), but EDID/EDD are problematic.  Both needs to be
written before EBS, but the trampoline cannot be placed prior to EBS in all
cases.

Several of these have plans to be addressed, but require other cleanup first.
Leave a TODO to indicate our intent to move this all back into .init.text
eventually.

Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Anthony PERARD <anthony.perard@vates.tech>
CC: Stefano Stabellini <sstabellini@kernel.org>
CC: Michal Orzel <michal.orzel@amd.com>
CC: Doug Goldstein <cardoe@cardoe.com>
CC: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
CC: Jan Beulich <jbeulich@suse.com>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
CC: Daniel P. Smith <dpsmith@apertussolutions.com>
CC: Frediano Ziglio <freddy77@gmail.com>

v2:
 * Adjust commit message and comment per discussion on the x86 maintainers
   call.
---
 xen/arch/x86/boot/head.S | 17 ++++++++++++++++-
 xen/arch/x86/xen.lds.S   |  6 ++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/boot/head.S b/xen/arch/x86/boot/head.S
index 981f262b5ec4..655ab6932def 100644
--- a/xen/arch/x86/boot/head.S
+++ b/xen/arch/x86/boot/head.S
@@ -711,7 +711,22 @@ trampoline_setup:
         /* Jump into the relocated trampoline. */
         lret
 
-        .section .init.text, "ax", @progbits
+        /*
+         * In an ideal world, the trampoline would live in .init.text, as it
+         * is necessary to disassemble during development.
+         *
+         * However, xen.efi writes into the trampoline while it's part of the
+         * main Xen image.  Xen.efi needs to be StrictNX compatible
+         * (i.e. writable sections must not be executable), so must have the
+         * trampoline in a data section.
+         *
+         * Put the trampoline in a dedicated section so the final link can
+         * place it appropriately.
+         *
+         * TODO: Rework xen.efi to not write into the trampoline while it is
+         * part of the main Xen image.
+         */
+        .section .init.trampoline, "a", @progbits
 ENTRY(trampoline_start)
 #include "trampoline.S"
 ENTRY(trampoline_end)
diff --git a/xen/arch/x86/xen.lds.S b/xen/arch/x86/xen.lds.S
index 888d5293f3d6..cef3d404a1a8 100644
--- a/xen/arch/x86/xen.lds.S
+++ b/xen/arch/x86/xen.lds.S
@@ -200,6 +200,9 @@ SECTIONS
        _sinittext = .;
        *(.init.multiboot)
        *(.init.text)
+#ifndef EFI /* Non-EFI wants the trampoline in .init.text for disassembly. */
+       *(.init.trampoline)
+#endif
        *(.text.startup)
        _einittext = .;
        /*
@@ -232,6 +235,9 @@ SECTIONS
 
        *(.init.data.multiboot)
        *(.init.data)
+#ifdef EFI /* EFI needs the trampoline in .init.data for StrictNX compatibility. */
+       *(.init.trampoline)
+#endif
        *(.init.data.rel)
        *(.init.data.rel.*)
        . = ALIGN(4);
-- 
2.39.5


