Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFA2606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Aa6/9a1S
Received: from list by lists.xenproject.org with outflank-mailman.1519400.1707792 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHDy-0005iL-57; Wed, 09 Dec 2026 12:56:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519400.1707792; Wed, 09 Dec 2026 12:56:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHDy-0005iE-2P; Wed, 09 Dec 2026 12:56:46 +0000
Received: by outflank-mailman (input) for mailman id 1519400;
 Wed, 09 Dec 2026 12:56:44 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbHDw-0005i8-9h
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 12:56:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbHDv-00Ft9B-JA
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:56:43 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195004-bab6-0a2a0a5309dd-0a2a4506c328-36
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 13:56:43 +0100
Received: from [209.85.221.54] (helo=mail-wr1-f54.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b19500b-195a-0a2a45060019-d155dd36e007-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 13:56:43 +0100
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so812430f8f.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 04:56:43 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm6553223f8f.37.2026.12.09.04.56.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 04:56:41 -0800 (PST)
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
        d=suse.com; s=google; t=1796821003; x=1797425803; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+ygBSgKK/HaUhsLBfXuamRdvJwNotrtdD2KrvhNS7VA=;
        b=Aa6/9a1SCfTQdrsvghVeJxrvq6MuozU2yM/YqZGUJssVY0v4+gBav4N4D0RoMzxk4l
         rkwX838Q5mc6IRifXJc+khcSHDaZwluI6cKEaUy5VpgrAPmd2auugMyGy++lbR1SyfDB
         zoAWkXr+Phch01qGhWxxhWiZ9M44EqEVav3Ney9l7Rm9UzGm82vICOpE8PR+HHdCRNQt
         p00n8/MouYAEyKTctmXW/rzH6fZbx5U+ogJmGl/ZBBxVDs2CFAKbYZ3O5aHJr0dS3gUE
         BIRyH5xiU8eLavpVCvnY3h5YFB17v9z3bER+fDawkr1v/at/7RdXKojS+Azsla6UeB/X
         pX8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821003; x=1797425803;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ygBSgKK/HaUhsLBfXuamRdvJwNotrtdD2KrvhNS7VA=;
        b=Hc46P7Ki7gz2piq0BL9h5KnLPPGXCRXn5OiRNBQvszurm7a73x5VubOm5PgUGa/Fvt
         jf1CaqF9rmEno4XP2OqLm1JGpwhFfuoazihOiJCXeAmOFxbg0JNbNZM1E/SwYVfxsJ9L
         gH490FwU3FvoS5z71x0HAIU6AW2cwMOwb/ckuYd4YNNxYMZm9legeIETTZYTFeAO+b/i
         2Hp1JWCc+Eg9CDkkyjlaca8e4ugL0V9tnl0BuPD+LRKEwLRTy+rw/tl23ESkiD3fuX3z
         x2Ne5/8/8DQBV+uMuzxfUv9CrI94lnC0IYvZAfhMDwmmw8uTJrQHl2Ql7rJH+oxNmo5H
         Fryg==
X-Gm-Message-State: AB4q+uHsnMlbjWi/ovoxcbdvWmiG7wa665mIoJ6nC2CjamQMO4Ahb3ET
	yWiBHeB+6VGov41eBGIDsKff4bziSb+XYo+xtPFXywvJRsGIh+NN8jKDerDacBpJx6gDhuM9SCh
	3F1L1PA==
X-Gm-Gg: AZFdTZevf/bUvMSemM6KZ4o3f5y2vVUsl81zBs2t/+BVmpdgnnfU7HogLuZquxrOyXs
	Sbo45SustjvLsspX3DxwRSGTanHt/o3bsOkPmQ2usauR9ZasFOW82G4CiSVetstZykoYVnA4s97
	TsnTIiJLjqV7TNSe7TDdcpX5tt1FfixGyntlQCScGdd1guiLYrbH3qYxhsg8i/LnLStKO0ncjIh
	6HVQDki6poKHjwtAgqN3+8qk61n1x2BPruey0XZnlq+7f7hn+lNaYTfF45YvTN9Z8bsydoFS203
	pBS04g5Hvj09CvSQLgA8I0Jx02Z+gu9qmAtBpl7zdzTsVf3jnsoHoIf22ZkoGso1XDwcPqdgFc/
	rMOzYv7cWt6lrpcdWLuU5APmPjlzAHjHyPEV392iE9smTrxZHgbTja3GEjsB7BGDv9QUF9WvUyv
	4/BgsGZtl3/ClO2btd6B/Ib0i3iEKDlXicLwuXeZlY+1bRNDqp7g/NQuomqkqFw974lDu0QdlNb
	SrfQ1Kp/+RnOTaugvsvjq9dLfX7shEtaP8GUdZ30GSz2FD8o8BOurYNk5zM4AwDidPdE3ecXpSY
	covJwMdOaRNzpzb4433hCU9D5bRXRgQ67lgf5EGYozhZaZzLAlOvjaU7/QatNv8l+hrhjefB+kA
	x
X-Received: by 2002:a05:6000:1868:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4e047fecbbbmr5957591f8f.17.1796821001973;
        Wed, 09 Dec 2026 04:56:41 -0800 (PST)
Message-ID: <99289f50-6b8f-4230-a971-547e5abafff9@suse.com>
Date: Wed, 9 Dec 2026 13:56:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: EVEX embedded broadcast + masking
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
X-purgate-ID: tlsNG-16d1c6/1796821003-FEC7777B-352977FA/0/0
X-purgate-type: clean
X-purgate-size: 2851
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The shrinking of op_bytes to elem_bytes comes too early: The op_mask
adjustment (and calculation of full) need to be done with the unaltered
value. 

Fixes: ae9bfa9bc1 ("x86emul: support basic AVX512 moves")
OSS-Scanner-ID: ANT-2026-0O1X9STY
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
The test harness addition is taken (slightly altered) from Anthropic's
report. I have no idea how to indicate such by whatever tag.

The Fixes: tag names where the broken code was introduced. It was latent
only at that point, as basic moves don't support embedded broadcast.

--- a/tools/tests/x86_emulator/test_x86_emulator.c
+++ b/tools/tests/x86_emulator/test_x86_emulator.c
@@ -4893,6 +4893,35 @@ int main(int argc, char **argv)
     else
         printf("skipped\n");
 
+    printf("%-40s", "Testing vpaddd (%edx){1to16},%zmm3,%zmm4{%k1}...");
+    if ( stack_exec && cpu_has_avx512f )
+    {
+        decl_insn(vpaddd_bcst);
+
+        /* With just element 0 masked the source still needs reading. */
+        asm volatile ( "vpternlogd $0xff, %%zmm3, %%zmm3, %%zmm3\n\t"
+                       "vmovdqa32 %%zmm3, %%zmm4\n\t"
+                       "kmovw %1, %%k1\n"
+                       put_insn(vpaddd_bcst,
+                                "vpaddd (%0)%{1to16%}, %%zmm3, %%zmm4%{%%k1%}%{z%}")
+                       :: "d" (NULL), "r" (~1) );
+
+        set_insn(vpaddd_bcst);
+        res[0] = 1;
+        regs.edx = (unsigned long)res;
+        bytes_read = 0;
+        rc = x86_emulate(&ctxt, &emulops);
+        if ( rc != X86EMUL_OKAY || !check_eip(vpaddd_bcst) || bytes_read != 4 )
+            goto fail;
+        asm ( "vptestmd %%zmm4, %%zmm4, %%k0\n\t"
+              "kmovw %%k0, %0" : "=r" (rc) );
+        if ( rc )
+            goto fail;
+        printf("okay\n");
+    }
+    else
+        printf("skipped\n");
+
     printf("%-40s", "Testing vfixupimmpd $0,8(%edx){1to8},%zmm3,%zmm4...");
     if ( stack_exec && cpu_has_avx512f )
     {
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -8228,17 +8228,17 @@ x86_emulate(
                                   X86_EXC_GP, 0);
 
             EXPECT(elem_bytes > 0);
-            if ( evex.brs )
-            {
-                ASSERT((d & DstMask) != DstMem);
-                op_bytes = elem_bytes;
-            }
             if ( evex.opmsk )
             {
                 ASSERT(!(op_bytes % elem_bytes));
                 full = ~0ULL >> (64 - op_bytes / elem_bytes);
                 op_mask &= full;
             }
+            if ( evex.brs )
+            {
+                ASSERT((d & DstMask) != DstMem);
+                op_bytes = elem_bytes;
+            }
             if ( fault_suppression )
             {
                 if ( !op_mask )

