Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC24606A333
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=vzcw9WaO
Received: from list by lists.xenproject.org with outflank-mailman.1545562.1720551 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8MJ-0008EB-3F; Tue, 22 Dec 2026 22:29:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545562.1720551; Tue, 22 Dec 2026 22:29:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8MI-0008CY-UM; Tue, 22 Dec 2026 22:29:26 +0000
Received: by outflank-mailman (input) for mailman id 1545562;
 Tue, 22 Dec 2026 22:29:25 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xg8MH-00081Y-GX
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:29:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg8MG-00AT6C-E4
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:29:24 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2af97e-e002-0a2a0a5209dd-0a2a45098c6c-34
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:29:24 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b2af9c4-be1a-0a2a45090019-d1558035d803-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:29:24 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so9645175e9.2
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
        bh=0Y1mOJrSkfpJY1GNg3i9IejYxcBrbAR2L9NRmyCp+BA=;
        b=vzcw9WaO/dBc9KXtTnTfBZg6dvf2zuP3O444am9/pwgHdlPFaBjo3WZeUo+zXBjZH0
         yUTQjI2MoPEuOu1Qazl3k+WaeB891Bq+kObkBZXeUtBkDMWKHpy6RDpEqlR3lgngDb/Q
         BtJXoMbjmPTFdlD/GSldnEMowve6tSjdElFV8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978564; x=1798583364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Y1mOJrSkfpJY1GNg3i9IejYxcBrbAR2L9NRmyCp+BA=;
        b=PGiiGu6q4DPTshfeAvaEaBa5/nil8Po8YxbiJeB5522kldJleaV860isNujIrBE6GQ
         Poq1Aaz7+gsbOjYZXKbh2VBmNKh5DEl5zrfU5QWzdFjrqEsdUpm9mMHEklaSH39KqS5O
         sN5unHTYdVQK1yg/3KOPwW955FHun4JxxJXSk8WqVqvVwrOTiBtLmCHSONydOkk9BaT7
         PpnfbafMAtTFd9Fv0dazhYla6QaVKMQmqDcGePy2swI4KqIPNyNkeWTQBZ28ubbEIyZp
         s+1gGB+aVHhjE8lcFE/h0deYTEKAzizFaiymEm0EI//E4KuYbL9b1oktgxpa8ML0eIGg
         Y85w==
X-Gm-Message-State: AB4q+uEPE1nerxW9Bl5V7PX4ztIDbpQHrHnekpmsW883peGjgjdrlnLU
	kSoi4DTj+8mtsIOi75+fKC0XGk81u88l34pEhnAFo5POiuMS/TDyYTJF4KF4hhuALLeDzPPzYis
	W6nUX
X-Gm-Gg: AZFdTZesxqaLds9kuG78IxTIBoL4B11E0Arb5Any4re9P53SkDzXSkyXiRaW10GOVMw
	q76irsCI5fFayhlw+B3qU5ctMDc9CB2cV3CuLa+/47bmoBz6d3B4UgtYHeVVa2XIppGbr0nbssi
	HCtfMOxQYdPk8RTIOgE6RhVnsq4lzwaFQDNEgr84rP+6KBLalRQ7cyB5l3qnuTdpyUZ4+UId/QT
	j7rgTPZGDRbb5Qlg6p88QTN9fckqhdQB6EX4nXIeTvGwPC6iL43xDo729wAeTjUhHXN2voa/0Pe
	sGZIlpg2ZM3D+zypjUL3zKnad7cqzq64R4n0ePO0ZoLca5j9eBGymVNtxmFtD0H35jtSUFYp9rm
	9+BFv7ebP5meP79zH9cNkXWBrssSn7bRMKz9ncrIq0y3f/pMuSsk/T5W+BpopAKiVBhnQazV8yR
	BvK74q0+fehfNeoXVPArwDKqf+YzaExSP9KKkni/vv2q6wob7TrL2NyMy6C9s2iNj/gK2C6oQ/C
	e0Kb8ptHArR4ISzW9RxjIBLxkguksCgGXfvozh1Midef7GTrMKFeyz2JC5At5AjyIxWNa0MBYmy
	73uRBAVKWNsS0CNfAgH0gODbG0gauWEQsx+lm3+kqyRdJvoAZli5nm3HK/q4PgpiNLnR
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr62966035e9.5.1797978563523;
        Tue, 22 Dec 2026 14:29:23 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v2 2/3] x86/xstate: Rework XSAVE/XRSTOR given a newer toolchain baseline
Date: Tue, 22 Dec 2026 22:29:12 +0000
Message-Id: <20261222222913.99730-3-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222222913.99730-1-andrew.cooper3@citrix.com>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797978564-3A0C5034-AEEB68ED/0/0
X-purgate-type: clean
X-purgate-size: 7033
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The new toolchain baseline knows all the mnemonics, so a plain memory operand
can be used, rather than needing to hard-code the ModRM byte as (%rdi).

The existing "0x48" cannot be swapped for "rex64", as Clang-IAS/LLVM produces
a corrupt instruction stream if any part of the memory operand is encoded
using %r8-15.  Swap to using a suffix instead, which does get assembled
correctly.

For xrstor(), use asm goto rather than hiding the increment of the faults
variable inside the .fixup section.  Remove the loop and replace it with a
goto retry pattern.  Put the domain_crash() into the default case for fault
handling, and provide a concrete error message rather than leaving it as an
exercise for extra code diving.

No functional change.

Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jan@xenproject.org>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>

v2:
 * Switch to using suffixes.

https://github.com/llvm/llvm-project/issues/255449 for the IAS bug.
---
 xen/arch/x86/xstate.c | 73 ++++++++++++++++++++-----------------------
 1 file changed, 34 insertions(+), 39 deletions(-)

diff --git a/xen/arch/x86/xstate.c b/xen/arch/x86/xstate.c
index 5219f12940e3..eb535cba5e14 100644
--- a/xen/arch/x86/xstate.c
+++ b/xen/arch/x86/xstate.c
@@ -310,21 +310,21 @@ void xsave(struct vcpu *v, uint64_t mask)
     uint32_t hmask = mask >> 32;
     uint32_t lmask = mask;
     unsigned int fip_width = v->domain->arch.x87_fip_width;
-#define XSAVE(pfx) \
-        if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY ) \
-            asm volatile ( ".byte " pfx "0x0f,0xc7,0x2f\n" /* xsaves */ \
-                           : "=m" (*ptr) \
-                           : "a" (lmask), "d" (hmask), "D" (ptr) ); \
-        else \
-            alternative_io(".byte " pfx "0x0f,0xae,0x27\n", /* xsave */ \
-                           ".byte " pfx "0x0f,0xae,0x37\n", /* xsaveopt */ \
-                           X86_FEATURE_XSAVEOPT, \
-                           "=m" (*ptr), \
-                           "a" (lmask), "d" (hmask), "D" (ptr))
+
+#define XSAVE(suf)                                                      \
+    if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY )                      \
+        asm volatile ( "xsaves" suf " %0"                               \
+                       : "=m" (*ptr)                                    \
+                       : "a" (lmask), "d" (hmask) );                    \
+    else                                                                \
+        alternative_io("xsave" suf " %0",                               \
+                       "xsaveopt" suf " %0", X86_FEATURE_XSAVEOPT,      \
+                       "=m" (*ptr),                                     \
+                       "a" (lmask), "d" (hmask) )
 
     if ( fip_width == 8 || !(mask & X86_XCR0_X87) )
     {
-        XSAVE("0x48,");
+        XSAVE("64");
     }
     else if ( fip_width == 4 )
     {
@@ -349,7 +349,7 @@ void xsave(struct vcpu *v, uint64_t mask)
 
         ptr->fpu_sse.fip.addr = bad_fip;
 
-        XSAVE("0x48,");
+        XSAVE("64");
 
         /* FIP/FDP not updated? Restore the old FIP value. */
         if ( ptr->fpu_sse.fip.addr == bad_fip )
@@ -384,7 +384,7 @@ void xrstor(struct vcpu *v, uint64_t mask)
     uint32_t hmask = mask >> 32;
     uint32_t lmask = mask;
     struct xsave_struct *ptr = v->arch.xsave_area;
-    unsigned int faults, prev_faults;
+    unsigned int faults = 0;
 
     /*
      * Some CPUs don't save/restore FDP/FIP/FOP unless an exception
@@ -405,24 +405,17 @@ void xrstor(struct vcpu *v, uint64_t mask)
      * possibility, which may occur if the block was passed to us by control
      * tools or through VCPUOP_initialise, by silently adjusting state.
      */
-    for ( prev_faults = faults = 0; ; prev_faults = faults )
-    {
+ retry:
     switch ( __builtin_expect(ptr->fpu_sse.x[FPU_WORD_SIZE_OFFSET], 8) )
     {
-        BUILD_BUG_ON(sizeof(faults) != 4); /* Clang doesn't support %z in asm. */
-#define _xrstor(insn)                                               \
-        asm volatile ( "1: .byte " insn "\n"                        \
-                       "3:\n"                                       \
-                       "   .section .fixup,\"ax\"\n"                \
-                       "2: incl %[faults]\n"                        \
-                       "   jmp 3b\n"                                \
-                       "   .previous\n"                             \
-                       _ASM_EXTABLE(1b, 2b)                         \
-                       : [mem] "+m" (*ptr), [faults] "+g" (faults)  \
-                       : [lmask] "a" (lmask), [hmask] "d" (hmask),  \
-                         [ptr] "D" (ptr) )
-
-#define XRSTOR(pfx) \
+#define _xrstor(insn)                                       \
+        asm_inline volatile goto (                          \
+            "1: " insn " %0\n"                              \
+            _ASM_EXTABLE(1b, %l[fault])                     \
+            :: "m" (*ptr), "a" (lmask), "d" (hmask)         \
+            :: fault )
+
+#define XRSTOR(suf) \
         if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY ) \
         { \
             if ( unlikely(!(ptr->xsave_hdr.xcomp_bv & \
@@ -432,13 +425,13 @@ void xrstor(struct vcpu *v, uint64_t mask)
                 ptr->xsave_hdr.xcomp_bv = ptr->xsave_hdr.xstate_bv | \
                                           XSTATE_COMPACTION_ENABLED; \
             } \
-            _xrstor(pfx "0x0f,0xc7,0x1f"); /* xrstors */ \
+            _xrstor("xrstors" suf); \
         } \
         else \
-            _xrstor(pfx "0x0f,0xae,0x2f") /* xrstor */
+            _xrstor("xrstor" suf)
 
     default:
-        XRSTOR("0x48,");
+        XRSTOR("64");
         break;
 
     case 4: case 2:
@@ -449,8 +442,10 @@ void xrstor(struct vcpu *v, uint64_t mask)
 #undef _xrstor
     }
 
-    if ( likely(faults == prev_faults) )
-        break;
+    return;
+
+ fault:
+    faults++;
 
 #ifdef CONFIG_DEBUG
     gprintk(XENLOG_WARNING, "fault#%u: mxcsr=%08x\n",
@@ -489,17 +484,17 @@ void xrstor(struct vcpu *v, uint64_t mask)
             ptr->xsave_hdr.xcomp_bv = 0;
         }
         memset(ptr->xsave_hdr.reserved, 0, sizeof(ptr->xsave_hdr.reserved));
-        continue;
+        goto retry;
 
     case 2: /* Stage 2: Reset all state. */
         ptr->fpu_sse.mxcsr = MXCSR_DEFAULT;
         ptr->xsave_hdr.xstate_bv = 0;
         ptr->xsave_hdr.xcomp_bv = v->arch.xcr0_accum & XSTATE_XSAVES_ONLY
             ? XSTATE_COMPACTION_ENABLED : 0;
-        continue;
-    }
+        goto retry;
 
-        domain_crash(current->domain);
+    default: /* Stage 3: Nothing else to do. */
+        domain_crash(v->domain, "Uncorrectable XRSTOR fault\n");
         return;
     }
 }
-- 
2.39.5


