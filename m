Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85543606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=UZ+Kr4uG
Received: from list by lists.xenproject.org with outflank-mailman.1545561.1720547 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8MI-00089D-QZ; Tue, 22 Dec 2026 22:29:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545561.1720547; Tue, 22 Dec 2026 22:29:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8MI-000884-Kz; Tue, 22 Dec 2026 22:29:26 +0000
Received: by outflank-mailman (input) for mailman id 1545561;
 Tue, 22 Dec 2026 22:29:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xg8MH-00081e-Eq
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:29:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg8MG-000EUN-SE
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:29:24 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2af9ba-bab6-0a2a0a5309dd-0a2a4506e808-8
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:29:24 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2af9c4-195a-0a2a45060019-d155802cbca9-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:29:24 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so9616595e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 14:29:24 -0800 (PST)
Received: from localhost.localdomain ([84.64.189.253])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm72383455e9.10.2026.12.22.14.29.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:29:23 -0800 (PST)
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
        d=citrix.com; s=google; t=1797978564; x=1798583364; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxMpKmVeoT8W9Z7MxkUKKPxTdhQJNSfBnWDqPkv1yk0=;
        b=UZ+Kr4uGmJIT7jg6zRqFCaer1BPLnjegK2rKKNKcnmLBWLKSglEbkYww6D1I08K9+N
         nbn05vY7Yd5dSRTrPaieFl6NLqur7epgElhx5bOlkOLJK1nnKRAk/e4T9PGpYqhSJ4fl
         ED837qoyF3Uxs2h9OcLxdOftUg8zLbhqSddS8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978564; x=1798583364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxMpKmVeoT8W9Z7MxkUKKPxTdhQJNSfBnWDqPkv1yk0=;
        b=UcZy6gJlqW4V2NEq8EBXF9w/HbKt4IhDX6u/5KERCM7YXyT4OZkQettoQzkvb2GeXf
         QyBBX2OhLLOiS4QW4hWnJhGKAk1IQRqelwL4kcTy/OJ2iGZEESuPBG6hb+SesKc59XV2
         im3o21gyBWGrSK1e4EFboKTG9y4rDEmd+m+rCB0x3BJMJ2YPRNoYLiCqzchUVM01Trl6
         uw8DMLPxY0m60gAMzJoxfSDPWx13Xs+SvH8zjnUr0raJAsJDiqc7UsSo8+BdQsOt9453
         KgKyPZMyI+GgD+VI6QLOL+BLFN1WpNlWLwVRKYzzuX6y03IhRNKl84Hj8VvbrU+Ty5re
         pOvg==
X-Gm-Message-State: AB4q+uEQcvO7jCUX4fJVjiyaOXkBm7uDHvYGcIinRr9ePiEDldfnlVbX
	PAGS7r1AejrxJCmSXz1/aeHcPOvjKknRXsYPu1+z0PICla0IJoXdeNlVCQUCktxu8Xsy0h9IM+g
	w9CQvi48=
X-Gm-Gg: AZFdTZeG0VgSVsZHa+NgERr9j7/XTYd6UyFB4cqy6SeOz2RizRkZ9ZHxyDqtPk7qvxr
	iLGStLNvM2Mi2TT2KRM5u2zB/ou0jknQuDeNo6drUVOFzaG6Lxp/CXlA711Ng0yFr/VjB4MLEMm
	SpZPUBNF0b9HIfkkZsm2r4IBJK6m7qkBBiG4/JR+rjNvrCKsJQKRXqKt3XqSl0/bhVOyUZS/eCL
	0+VGyB1gic0jeNNhVEWuBtjx6IVQTbginE+/acSZBY5xJKQg3o6VWa6YtAXI45OSxdlgqwVg22o
	qIAPo5mkptHFwvV6WRkGZe12KeKJO3AxQEKukwtL81CGPzcsGI0zoUXcSilurfHsOTVLmbO9ua6
	Bn+9DpMn7HOaAA4/8uvWB7JxOPSgq+IRPhUJelaG5XxvEJVkZrEqWg3V1sIOdyCaCmkWkbHI3NV
	LPPOJ2r2PkhfNJU/pyoDKt+U+1h0ybSYwEhYKVUXbhE6cK0YEORikdl4gFqykcu4Eh8OHe86BlL
	xhbZWVV5zPB8WqTqkJYfZErR4YD7RDafmS5UWgytuyGprP2Hf1JGT1dV8cuti5agpm+yRQwtzbE
	9QJCmdmWTAddnnPVk/10doKdtwZtHoyyuHH04UKnNbQ5oCzFYJuVbGNWDbxUc2jC4XGFwQ==
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdcf8d7c60mr58846845e9.25.1797978564122;
        Tue, 22 Dec 2026 14:29:24 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v2 3/3] x86/i387: Rework fpu_fxrstor() given a newer toolchain baseline
Date: Tue, 22 Dec 2026 22:29:13 +0000
Message-Id: <20261222222913.99730-4-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222222913.99730-1-andrew.cooper3@citrix.com>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797978564-F7ACA77B-D184BCD1/0/0
X-purgate-type: clean
X-purgate-size: 4026
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use asm goto rather than hiding a memset() in the fixup section.  With the
compiler now able to see the write into fpu_ctxt (as opposed to the asm
constraint erroneously stating it as input-only), it validly objects to the
pointer being const.

While FXRSTOR oughtn't to fault on an all-zeros input, avoid a risk of an
infinite loop entirely by using a fixup scheme similar to xrstor(), and
crashing the domain if we run out of options.

No functional change.

Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
Acked-by: Jan Beulich <jbeulich@suse.com>
---
CC: Jan Beulich <jan@xenproject.org>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
---
 xen/arch/x86/i387.c | 67 ++++++++++++++++++++-------------------------
 1 file changed, 30 insertions(+), 37 deletions(-)

diff --git a/xen/arch/x86/i387.c b/xen/arch/x86/i387.c
index c6796bc97b70..fb6944a46919 100644
--- a/xen/arch/x86/i387.c
+++ b/xen/arch/x86/i387.c
@@ -38,7 +38,8 @@ static inline void fpu_xrstor(struct vcpu *v, uint64_t mask)
 /* Restore x87 FPU, MMX, SSE and SSE2 state */
 static inline void fpu_fxrstor(struct vcpu *v)
 {
-    const fpusse_t *fpu_ctxt = &v->arch.xsave_area->fpu_sse;
+    fpusse_t *fpu_ctxt = &v->arch.xsave_area->fpu_sse;
+    unsigned int faults = 0;
 
     /*
      * Some CPUs don't save/restore FDP/FIP/FOP unless an exception
@@ -59,49 +60,41 @@ static inline void fpu_fxrstor(struct vcpu *v)
      * possibility, which may occur if the block was passed to us by control
      * tools or through VCPUOP_initialise, by silently clearing the block.
      */
+ retry:
     switch ( __builtin_expect(fpu_ctxt->x[FPU_WORD_SIZE_OFFSET], 8) )
     {
     default:
-        asm_inline volatile (
-            "1: fxrstorq %0\n"
-            ".section .fixup,\"ax\"   \n"
-            "2: push %%"__OP"ax       \n"
-            "   push %%"__OP"cx       \n"
-            "   push %%"__OP"di       \n"
-            "   lea  %0,%%"__OP"di    \n"
-            "   mov  %1,%%ecx         \n"
-            "   xor  %%eax,%%eax      \n"
-            "   rep ; stosl           \n"
-            "   pop  %%"__OP"di       \n"
-            "   pop  %%"__OP"cx       \n"
-            "   pop  %%"__OP"ax       \n"
-            "   jmp  1b               \n"
-            ".previous                \n"
-            _ASM_EXTABLE(1b, 2b)
-            :
-            : "m" (*fpu_ctxt), "i" (sizeof(*fpu_ctxt) / 4) );
+        asm_inline volatile goto (
+            "1: fxrstor64 %0\n"
+            _ASM_EXTABLE(1b, %l[fault])
+            :: "m" (*fpu_ctxt)
+            :: fault );
         break;
+
     case 4: case 2:
-        asm_inline volatile (
-            "1: fxrstor %0         \n"
-            ".section .fixup,\"ax\"\n"
-            "2: push %%"__OP"ax    \n"
-            "   push %%"__OP"cx    \n"
-            "   push %%"__OP"di    \n"
-            "   lea  %0,%%"__OP"di \n"
-            "   mov  %1,%%ecx      \n"
-            "   xor  %%eax,%%eax   \n"
-            "   rep ; stosl        \n"
-            "   pop  %%"__OP"di    \n"
-            "   pop  %%"__OP"cx    \n"
-            "   pop  %%"__OP"ax    \n"
-            "   jmp  1b            \n"
-            ".previous             \n"
-            _ASM_EXTABLE(1b, 2b)
-            :
-            : "m" (*fpu_ctxt), "i" (sizeof(*fpu_ctxt) / 4) );
+        asm_inline volatile goto (
+            "1: fxrstor %0\n"
+            _ASM_EXTABLE(1b, %l[fault])
+            :: "m" (*fpu_ctxt)
+            :: fault );
         break;
     }
+
+    return;
+
+ fault:
+    faults++;
+
+    switch ( faults )
+    {
+    case 1: /* Stage 1: Reset all state. */
+        memset(fpu_ctxt, 0, sizeof(*fpu_ctxt));
+        goto retry;
+
+    default: /* Stage 2: Nothing else to do. */
+        domain_crash(v->domain, "Uncorrectable FXRSTOR fault\n");
+        return;
+    }
 }
 
 /*******************************/
-- 
2.39.5


