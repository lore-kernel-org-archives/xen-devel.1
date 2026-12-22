Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A630B606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=F9t5QrRm
Received: from list by lists.xenproject.org with outflank-mailman.1545187.1720286 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0vr-0008GI-Jc; Tue, 22 Dec 2026 14:33:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545187.1720286; Tue, 22 Dec 2026 14:33:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0vr-0008GB-FS; Tue, 22 Dec 2026 14:33:39 +0000
Received: by outflank-mailman (input) for mailman id 1545187;
 Tue, 22 Dec 2026 14:33:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xg0vp-0008G5-N3
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:33:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg0vp-009LIw-0A
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:33:37 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b2a8a40-2eae-0a2a0a5409dd-0a2a45029f94-0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:33:36 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b2a8a40-4900-0a2a45020019-d155dd2bd14a-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:33:36 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso603398f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 06:33:36 -0800 (PST)
Received: from ?IPV6:2003:ca:b721:673d:6ce9:4493:c391:c693?
 (p200300cab721673d6ce94493c391c693.dip0.t-ipconnect.de.
 [2003:ca:b721:673d:6ce9:4493:c391:c693])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeddd150dasm19659651f8f.2.2026.12.22.06.33.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 06:33:35 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Content-Language:Cc:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797950016; x=1798554816; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=60PUKs4XWBI43FAFa0y4RXjYNapOEzWrD5mZW5MDw2Y=;
        b=F9t5QrRmy3MeFPnrVot6oSpFg7jvnFNuwD7mra9PgKep+D0ceUNFWVOuoZ0fd2ig3t
         RLiRqNkrBOcCTwry6Vep8r3ufB5/WGiMJbB9NeesyBdHd6FcHa5yegD41YqP/BpqMLEl
         v+tGNkoPYegmOKAvMO0oAvAHmGrKjO/0w0gjb6IvIzNPnc4Pa7TXRe3FuopfeQ+SZbrI
         M4xGeQ+lhJ0Fa8sVYk5oL1+O7Mp9n96mVpOn8w5vfx/jjx54MB0p4KztXVw41SYeErd5
         1eT4uSvU2XVPUo04zv7Evx8qZxA6HT+MDHH/8wGr+RFHIla7C4nATBtI5Zb55vVB4jwk
         mEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950016; x=1798554816;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60PUKs4XWBI43FAFa0y4RXjYNapOEzWrD5mZW5MDw2Y=;
        b=A8nEJnhtxYL7vO1FTuBEP5wn79Kk59eQmz05uvFp0Eusn+DVfr3JtYf27y/kjxWqig
         raIAR9iYX50fCJiGYJBXDA1DaIQZ3MkVU8Dp4T2FugCr1OtGEx6WYs+B++KlEj650v1C
         Bcjpojv8bB8Z0DjgXWZ/7YY4DY67cj7lMlcpf6g1x9h0B4eunEuXQZs6GifwBLBPVNx+
         ocSC66mJroyMD8QAwK2Ng9kkS2Z4YPtZ+Bvtud0BgLY+0jaKCh1GsEe/hlF9hRdsaPXR
         t/i0WfT6+b1p90bDpsuPMZUwyJszPWegs1JguJXwvoh+vHoTURtfVpdbDUVIitJyBnvK
         VIHA==
X-Gm-Message-State: AB4q+uECjqsNn8Ho8jeILC69qcrolKuefcI4eVnXUHhG093UQlzQ0hcF
	zVxGU/TrTNJm7Cnf1afAxkURyFea078av3jOXui4oAAlZccLBsJlOAKHvcfg2s/SeWsdDFF/o21
	9ZfU=
X-Gm-Gg: AZFdTZfs/AJiVjjQF4qL4bdxkdUEMtKmJQ0ib4qdgW/XhGFumdhP7qi4vLsq1fvZnOM
	qrTHy9HNT6r0vJsjIKjwRMvqzga2i9fnOjhuJ9KYnnVtGw/HI4cXhM/ftzb9gZYCw3mkEJXsXvS
	3ou7d1MfS7Q6+f9+fSDCYMYpV4jfaCyKVjP2hGmT5Tr4ylB4b+iMohQWt+YCv2FuMJKDXJnqnbN
	GE/fK4WL2L3PfUBTCDEkF5dzpEXqPeUEKShPTCczx5RZQsM+Y/MKKsUgv6Q8RWVH2esrcdf0dph
	PXgqfSUrQI2fm9hwnAkRM7Xtub8c5gbmuEWRujd1h/D8q9H72bdR4tUyur/lYurfN1JW7gmvjpx
	GxD1o/buYIa8FN5vnWEKqeMzFkjdhjczF4uyUAZcZ+pNKRGARtYBLiJ+f8vhb1to+Nx0wFa+lnX
	BCGC7RajI9rMlCc+hzEmIuUFbfd2mTIjsru25UZAN93ftyIbgMbS6Xd343fXYBFej5tFNlX17eg
	wYVVI2YSt0W5BOFESeURyLrPOTVdoTq3vkkfNQFwPhixE7pptcpVU3fQ+/YvUm6kuQSW7QK/lgS
	Q23ydH79/OI4rulT+5tBufCTU1nFvfhMG12+d8TmhRJf68ttnoe3M/4V1DRIjcTLnOnu2G4VbFG
	fD3b+LXwzlWX8wx6CUznd405NbxdV25mJdZ0yj+i6POm3HqwoOveZqLYPkYYkn+Z4OSD92Fof8H
	NvFywt0qI=
X-Received: by 2002:a5d:6f06:0:b0:4ed:8a48:62e2 with SMTP id ffacd0b85a97d-4f005e129cdmr4341756f8f.16.1797950016311;
        Tue, 22 Dec 2026 06:33:36 -0800 (PST)
Message-ID: <0cb17797-9900-43c2-b3c9-830a1893f214@suse.com>
Date: Tue, 22 Dec 2026 15:33:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v2] x86emul: add feature check to 3DNow! PREFETCH
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Content-Language: en-US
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
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797950016-F25946C6-1915856D/0/0
X-purgate-type: clean
X-purgate-size: 1892
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While we "emulate" them as NOPs, check availability nevertheless.

Fixes: 4c5eeec98349 ("Begin integrating new instruction decoder and emulator")
Signed-off-by: Jan Beulich <jbeulich@suse.com>
Signed-off-by: Jan Beulich <jan@xenproject.org>
---
v2: Use _amd_like().

--- a/xen/arch/x86/x86_emulate/private.h
+++ b/xen/arch/x86/x86_emulate/private.h
@@ -554,6 +554,7 @@ amd_like(const struct x86_emulate_ctxt *
 
 #define vcpu_has_mmxext()      (ctxt->cpuid->extd.mmxext || vcpu_has_sse())
 #define vcpu_has_rdtscp()      (ctxt->cpuid->extd.rdtscp)
+#define vcpu_has_lm()          (ctxt->cpuid->extd.lm)
 #define vcpu_has_3dnow_ext()   (ctxt->cpuid->extd._3dnowext)
 #define vcpu_has_3dnow()       (ctxt->cpuid->extd._3dnow)
 #define vcpu_has_lahf_lm()     (ctxt->cpuid->extd.lahf_lm)
@@ -561,6 +562,7 @@ amd_like(const struct x86_emulate_ctxt *
 #define vcpu_has_lzcnt()       (ctxt->cpuid->extd.abm)
 #define vcpu_has_sse4a()       (ctxt->cpuid->extd.sse4a)
 #define vcpu_has_misalignsse() (ctxt->cpuid->extd.misalignsse)
+#define vcpu_has_3dnow_prefetch() (ctxt->cpuid->extd._3dnowprefetch)
 #define vcpu_has_xop()         (ctxt->cpuid->extd.xop)
 #define vcpu_has_fma4()        (ctxt->cpuid->extd.fma4)
 #define vcpu_has_tbm()         (ctxt->cpuid->extd.tbm)
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -3212,6 +3212,9 @@ x86_emulate(
 
     case X86EMUL_OPC(0x0f, 0x0d): /* GrpP (prefetch) */
         generate_exception_if(ea.type != OP_MEM && _amd_like(cp), X86_EXC_UD);
+        if ( !_amd_like(cp) ||
+             (!mode_64bit() && !vcpu_has_lm() && !vcpu_has_3dnow()) )
+            vcpu_must_have(3dnow_prefetch); /* Intel: prefetchw */
         fallthrough;
     case X86EMUL_OPC(0x0f, 0x18): /* Grp16 (prefetch/nop) */
     case X86EMUL_OPC(0x0f, 0x19) ... X86EMUL_OPC(0x0f, 0x1f): /* nop */

