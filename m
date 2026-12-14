Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C778F606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=I+ricPP9
Received: from list by lists.xenproject.org with outflank-mailman.1530063.1712813 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6cq-0003JC-UW; Mon, 14 Dec 2026 14:02:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530063.1712813; Mon, 14 Dec 2026 14:02:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6cq-0003J5-RK; Mon, 14 Dec 2026 14:02:00 +0000
Received: by outflank-mailman (input) for mailman id 1530063;
 Mon, 14 Dec 2026 14:01:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd6co-0003Iz-Tg
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:01:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd6co-00FJMM-AG
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:01:58 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1ff6ce-8faa-0a2a0a5109dd-0a2a450ab498-48
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:01:57 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1ff6d5-f2d2-0a2a450a0019-d155dd30a884-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:01:57 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so30048f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 06:01:57 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c20941asm10413350f8f.12.2026.12.14.06.01.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 06:01:56 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Subject:From:Cc:To:Content-Language:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797256917; x=1797861717; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yfoAN0FJeu0+nPcv3GBAk4sExdCk4pUFa2Td7bF9EWM=;
        b=I+ricPP9PAYxd67RAI1ec8w2V2rYj3Kukrw/RZTeIR6iYZ6G5bACcN/y1Yt7lRwzFb
         C9YlGIutJLVvFwljAsE1/+D/7qaxtOMD3jbp9UqmwrzccIqfZEw/7y+mvVDAqxFnCHmk
         ePZgdtXMNrxbuafJ96BWteL1gADgAlKGB8tGj5k2VkItkByjV83PBOnDh+31nUDfqiVC
         KubxeCTjZ+U1OyRCXksarNvp2eXlhGLWlzXISccPffM8BZ38RojdfdnxApuNM2ZsLmDn
         wYAsozoQbto+arOyGHfnQc1nU6dtQbHaZQyWPVFdbJVESQqSVQsABy7FpIblakQXL/FA
         fUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256917; x=1797861717;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yfoAN0FJeu0+nPcv3GBAk4sExdCk4pUFa2Td7bF9EWM=;
        b=fUlj30xeWNEDVYuI8s1pvoYz9FKx2LWcViwsiuwwgtl2TuU6C0fUbKrdspArgJtvDX
         W2Q8f0Jl5I65xaPXxdNxWV8DEPSOkthVCBKqi5swCiGq3DcaRPJDzt4llg6BItLExRhj
         3bnLk564fvymGpFVjHrI5WyXIqwl0/1atDK/o7/JYGnxpvS6yNSonPp4RxLgYLORja2Y
         pzfeQJ40dYxyzJA9YNUvuxXBH5cLDOccc6SflKJvU/Z5inn73uXTQw5V+k/1b8Rr/vbV
         iPQPn/2ThYPtlIv/1tsJ9+Tfgf3cZJfFp0dS9PGYQb3VbcIlrIjyMMju/NycqDYTY31q
         SbVw==
X-Gm-Message-State: AB4q+uEv7NvKJh8dHhTrC1ZQG230rXaJU63KKuTQnyfRZSXj+4/HzPvo
	3OmYlxdwnmW7q94h98/73mgqtY7pmgVDjg1qdzK4Jv4ELlWKIFCIvDGXRNwzHoATZMyr+oE9HzV
	YfNMgFQ==
X-Gm-Gg: AZFdTZdzn+wERtDBjjs3FG7Vf2YEb7kGZyax3mpU4oPqV/HAFM461Znh5h1YCz17xaN
	/BlZqQC1Mlf1RD8Jr4uaQjkQO9L2t/BaVA+h3k7OEn0DLh2tgbz12hXFACarNuFIAWJ6zrPP8MO
	31CZgcMz67+WF+SO8ShS3OjOq5j9VwlM8844Z8/HWIv2XkSZoIAlI+pR0PD5bkQE8Ih7zSIlOMN
	KebY6mc4+nZNy8/m6NZsefX1KIm6M0tNk6tv9pb1hJosXRJoYNxGXpt8tOx2dRMrgWSf5Qa1uqe
	K1lmvZBkeSrfoyKh68wtwmMf7Y34682ba7ayQD2+bwLgxgbEUIQRMelkuTdMA09mgxmQQcpNGkB
	k/bysAgcfohRnm3EtzJVHhy03IV38PQuqRYhG9OiC6AVvCmV283R+12Q1MnhGUHCWF/8gG0GZSW
	uhIsrVZwX1TUnaBQSGZDAZizAR6q6DRPiU8ldYzK+iSL2vj1Lzl1mJhH4m5K6sMW3N5i5Wkht4W
	ekm2aV3HFgPS+e0q9WDne6gHy54CGCVDZ3YgMr7z1IQoiugKzTIENrzPGSCsNGiV7GO3PEcV6AS
	6Fpl3TqJAvoWQlA0Jx/HQ6DsAkcg8bpHJJzuIYlCApOscZoTJbA7SbXKfPit1p4c0YBsP6tiGub
	7Uy0Pt7CF1ld2TErPiQ==
X-Received: by 2002:a5d:5d0b:0:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e8a4ee7e84mr226732f8f.1.1797256916683;
        Mon, 14 Dec 2026 06:01:56 -0800 (PST)
Message-ID: <7197c8e9-c06a-4ed9-abe6-8370f3da7306@suse.com>
Date: Mon, 14 Dec 2026 15:01:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: fix FPU stores raising unmasked #P
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1797256917-512C8CFC-1B03AEC3/0/0
X-purgate-type: clean
X-purgate-size: 2105
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unlike other exceptions, these store their results normally, i.e. our
write suppression must not be engaged for such cases. To distinguish ES
having been set before the insn vs the insn having caused it to become
set, we need to check the bit (and raise #MF if it's set) first thing.
Only then we can be sure that observing unmasked exception bits (other
than PE) is a result of the insn we have re-executed.

Fixes: 48965ec2c624 ("x86emul: suppress memory writes after faulting FPU insns")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
In fpu_check_write() we could of course avoid the control word dependent
calculation if we first checked ES to be clear. I'm not convinced that's
worth it, though.

The new #MF raising really is correct only when CR0.NE is set. Do we need
to deal with the case of it being clear? We have no virtual FERR# and
IGNNE# after all.

--- a/xen/arch/x86/x86_emulate/fpu.c
+++ b/xen/arch/x86/x86_emulate/fpu.c
@@ -19,14 +19,30 @@
 
 /* Floating point status word definitions. */
 #define FSW_ES    (1U << 7)
+/* These share bit positions with their mask bits in FCW. */
+#define FSW_PE    (1U << 5)
+#define FSW_OE    (1U << 4)
+#define FSW_UE    (1U << 3)
+#define FSW_ZE    (1U << 2)
+#define FSW_DE    (1U << 1)
+#define FSW_IE    (1U << 0)
 
-static inline bool fpu_check_write(void)
+static inline unsigned int fnstsw(void)
 {
     uint16_t fsw;
 
     asm ( "fnstsw %0" : "=am" (fsw) );
 
-    return !(fsw & FSW_ES);
+    return fsw;
+}
+
+static inline bool fpu_check_write(void)
+{
+    uint16_t fcw;
+
+    asm ( "fnstcw %0" : "=m" (fcw) );
+
+    return !(fnstsw() & ~fcw & (FSW_IE | FSW_DE | FSW_ZE | FSW_OE | FSW_UE));
 }
 
 #define emulate_fpu_insn_memdst(opc, ext, arg)                          \
@@ -90,6 +106,8 @@ int x86emul_fpu(struct x86_emulate_state
     int rc;
     struct x86_emulate_stub stub = {};
 
+    generate_exception_if(fnstsw() & FSW_ES, X86_EXC_MF);
+
     switch ( b = ctxt->opcode )
     {
         unsigned long dummy;

