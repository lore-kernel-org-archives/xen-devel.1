Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1AB606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 17:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=pGKDLqnQ
Received: from list by lists.xenproject.org with outflank-mailman.1548558.1722736 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgmuQ-0006Gk-WD; Thu, 24 Dec 2026 17:47:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548558.1722736; Thu, 24 Dec 2026 17:47:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgmuQ-0006Gd-T0; Thu, 24 Dec 2026 17:47:22 +0000
Received: by outflank-mailman (input) for mailman id 1548558;
 Thu, 24 Dec 2026 17:47:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xgmuO-0006GX-Ra
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:47:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgmuN-005ifu-RS
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 18:47:19 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2d5a1f-bab6-0a2a0a5309dd-0a2a450ca7be-32
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 18:47:19 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2d5aa7-f479-0a2a450c0019-d1558035e0a1-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 18:47:19 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so29038475e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 09:47:19 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm460697755e9.7.2026.12.24.09.47.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 09:47:18 -0800 (PST)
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
        d=citrix.com; s=google; t=1798134439; x=1798739239; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RDHz2BbRyLcyqi1kImZGTflYLwhefg8bf/DqvTcWsEw=;
        b=pGKDLqnQomVMZPwydZXYfeMdxJZVHfnAKQopnivtnMU8q/GWWS8aQ7ia6i9MdLY8OR
         GIc/H4GRJhnHGAsp5j6PhBWopcscsso9p/cPMt3iuMfN6PZ0UUD6b79XH2x5Ti2tK1M+
         H8RhBtjP+T6SAGaq/6H1yltkka4utkWf3Vw2g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798134439; x=1798739239;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDHz2BbRyLcyqi1kImZGTflYLwhefg8bf/DqvTcWsEw=;
        b=S7unSDxBwGBHFoCjnOLEYCy8ac375Cx8QAtwdhA6fT9QjsBtisp+HKG3HVdmVUXt7l
         W9LkCoQv4y2/M0UOOSuCE4rh/SHo7tg+ivgCZfMveJ84vyyu/nZSpFWrCfuHmf2I1jG6
         3Tb+Q/X9xaFyftD4LFfx71qHcWy+XRpW0/5+ASAqJFd1yfMPXv6XbRFl/V0pbzKZxlZV
         c+UKfTq3u0E1moOCeHM5oSCZBk29vSQavZ1l82O5bFo48UP3cwq/GIiFB5tky5Augn9W
         KJ2OBJ6oK/+QeW6CVyh5+kz2co4sYoAgFldxP4HFof5OzQX4kRzgjMMS6twoYluOXTsG
         OLCw==
X-Gm-Message-State: AB4q+uGvoRoJXZGzKzBE7+3kOld4gvrSU0u4GCKvHG1JwjSsXjN4iyFi
	5reY6A5eD0dAxVPj5KwUaJZvIIWxhEOq9JemGPbF37kQgnhU6xZVKhEaQDzsLVpUR2z0cJjstjC
	PoNkE
X-Gm-Gg: AZFdTZf1qXWcyb1aPhZ/3B1ZLO+5zWeVuFeUBy/rip8xF35rrlQEUGo7HwjeTriQXyN
	2X1hMGGsKYBMhA3LfNCGqXG+Riqs1+mYHklxEk593Retynp9PK09mHcDe9YX9qjnmpH3MapE2YL
	co+4Rd7JFg7hdHVLqopbSL392gIr8kvK+jBDbWqlIDj0GABM3/DhUo0G981kwqEV9s0gsmzLRKg
	se02CCltJUifFyd1Ua7135vNe/f48lnzWo5rG8EsbdNrdx3fVHYFptngg5qFryEUYcrjf0MGDFA
	DOb96b8SuJZciDzlnbO4gXBmL7FWCZhsny3WMWLPItQkL49IiwucjjueqowgCj1SCeAs2matQlB
	fTIhMgG4JKI0FXcZmSoQ1oK7cNQNcLeUwTewk+JFP9+bImggWTUpCLV76bl+MbdgWAonpygkya7
	vVgcyIzt5apVnc7DnfZzxDnWiUBm88VYn/z0sA2KExwQGnAp1bCyNIY8tNdJdS9HzSXsHeSgz0x
	k348tZYZa4GFvY8HsWgXN/jo7qFee4lrOIuAGAZ47PyKa+OBWjgxfP6TfdB9B1EFBihdmFFedi0
	fbQFWHUtjzy6pDM42YNPe0ONDsbpTBRJfRkkWtwoIULRTTdlu7IC+KnkinmUNyrXfxaxNHC1qQu
	Egf4piGIBRaC6qA==
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr170996515e9.28.1798134438744;
        Thu, 24 Dec 2026 09:47:18 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>
Subject: [PATCH v2] x86/fpu: Correct FTW initial state
Date: Thu, 24 Dec 2026 17:47:16 +0000
Message-Id: <20261224174716.296830-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
References: <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798134439-006CEA5B-B0C04568/0/0
X-purgate-type: clean
X-purgate-size: 4565
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Architecturally FTW's reset value is 0xffff (all empty), but this is
represented as 0x00 in the FXSAVE abridged format.  i.e. the FXSAVE_FTW_RESET
constant is wrong.

Therefore, while the intent behind commit 639de2aafa43 ("x86/fpu: Initialise
FTW in xstate_alloc_save_area()") was good, it actually created the difference
in behaviour that it sought to remove.

Delete FXSAVE_FTW_RESET.  Xen should not be putting a nonzero (i.e. FTW not
fully empty) value into fpu_sse.ftw.

vcpu_reset_fpu() is called in most cases and clobbers the optimisation which
xstate_alloc_save_area() attempts to arrange, but the reasoning applies to it
too.  Make it match xstate_alloc_save_area(), which also removes the final
user of FCW_RESET.

In xstate_alloc_save_area(), adjust the comment to clarify the INIT
optimisation.  FCW and MXCSR are only written because Xen might be using
FXSAVE rather than XSAVE for context switching.  Fix a typo in the adjacent
paragraph while here.

Fixes: 49a068471d77 ("x86/fpu: Rework fpu_setup_fpu() uses to split it in two")
Fixes: 639de2aafa43 ("x86/fpu: Initialise FTW in xstate_alloc_save_area()")
Reported-by: Teddy Astie <teddy.astie@vates.tech>
Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jan@xenproject.org>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/arch/x86/i387.c               | 11 +++++------
 xen/arch/x86/include/asm/xstate.h |  7 +++++--
 xen/arch/x86/xstate.c             | 10 +++++-----
 3 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/xen/arch/x86/i387.c b/xen/arch/x86/i387.c
index c6796bc97b70..c12c52ef8cb3 100644
--- a/xen/arch/x86/i387.c
+++ b/xen/arch/x86/i387.c
@@ -213,15 +213,14 @@ void vcpu_reset_fpu(struct vcpu *v)
 {
     struct xsave_struct *xsave_area = VCPU_MAP_XSAVE_AREA(v);
 
+    /* See xstate_alloc_save_area() for choice of "reset" values. */
     *xsave_area = (struct xsave_struct) {
-        .xsave_hdr.xstate_bv = X86_XCR0_X87,
+        .fpu_sse = {
+            .fcw = FCW_DEFAULT,
+            .mxcsr = MXCSR_DEFAULT,
+        },
     };
 
-    /* Old gcc doesn't permit these to be part of the initializer. */
-    xsave_area->fpu_sse.mxcsr = MXCSR_DEFAULT;
-    xsave_area->fpu_sse.fcw = FCW_RESET;
-    xsave_area->fpu_sse.ftw = FXSAVE_FTW_RESET;
-
     VCPU_UNMAP_XSAVE_AREA(v, xsave_area);
 }
 
diff --git a/xen/arch/x86/include/asm/xstate.h b/xen/arch/x86/include/asm/xstate.h
index dc0cd46f92dd..2282576f558e 100644
--- a/xen/arch/x86/include/asm/xstate.h
+++ b/xen/arch/x86/include/asm/xstate.h
@@ -13,8 +13,6 @@
 #include <asm/x86-defns.h>
 
 #define FCW_DEFAULT               0x037f
-#define FCW_RESET                 0x0040
-#define FXSAVE_FTW_RESET          0xFF /* Abridged Tag Word format */
 #define MXCSR_DEFAULT             0x1f80
 
 extern uint32_t mxcsr_mask;
@@ -55,6 +53,11 @@ struct __attribute__((aligned (64))) xsave_struct
         struct {
             uint16_t fcw;
             uint16_t fsw;
+
+            /*
+             * The FXSAVE format differs from earlier formats and stores the
+             * Tag Word as a single byte, known as the abridged format.
+             */
             uint8_t ftw;
             uint8_t rsvd1;
             uint16_t fop;
diff --git a/xen/arch/x86/xstate.c b/xen/arch/x86/xstate.c
index 2a34fbd2e880..c35a4cb0455b 100644
--- a/xen/arch/x86/xstate.c
+++ b/xen/arch/x86/xstate.c
@@ -544,15 +544,15 @@ int xstate_alloc_save_area(struct vcpu *v)
      * co-processor, FCW's #RESET state is different to what F(N)INIT and
      * XSTATE consider the "initial configuration".
      *
-     * Guests won't care about the difference; all software tends to executes
+     * Guests won't care about the difference; all software tends to execute
      * FNINIT very early during setup.
      *
-     * Use XSTATE's idea of initial configuration.  This allows XSTATE_BV to
-     * remain clear and for CPUs to use the INIT optimisation where
-     * applicable.
+     * Use XSTATE's idea of initial configuration.  I.e. all zeroes except for
+     * FCW and MXCSR.  On systems using XSAVE rather than FXSAVE for context
+     * switching, XSTATE_BV being zero allows the INIT optimisation to be used
+     * for x87 and SSE state.
      */
     save_area->fpu_sse.fcw = FCW_DEFAULT;
-    save_area->fpu_sse.ftw = FXSAVE_FTW_RESET;
     save_area->fpu_sse.mxcsr = MXCSR_DEFAULT;
 
     v->arch.xsave_area = save_area;
-- 
2.39.5


