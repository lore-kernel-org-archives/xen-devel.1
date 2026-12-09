Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5473606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=V4atiYmt
Received: from list by lists.xenproject.org with outflank-mailman.1519083.1707558 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbDUe-0001OV-Ho; Wed, 09 Dec 2026 08:57:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519083.1707558; Wed, 09 Dec 2026 08:57:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbDUe-0001OO-F7; Wed, 09 Dec 2026 08:57:44 +0000
Received: by outflank-mailman (input) for mailman id 1519083;
 Wed, 09 Dec 2026 08:57:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbDUd-0001OG-Cc
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 08:57:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbDUc-008D9O-PZ
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 09:57:42 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b191806-8faa-0a2a0a5109dd-0a2a4504c37e-0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 09:57:42 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b191806-b57f-0a2a45040019-d155dd2bb182-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 09:57:42 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so403572f8f.3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 00:57:42 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6c20sm5265201f8f.6.2026.12.09.00.57.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 00:57:41 -0800 (PST)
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
        d=suse.com; s=google; t=1796806662; x=1797411462; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jk/pWPqusE3yXkVaVN+glFx8TdFcTNBBeuTJ4l9W5es=;
        b=V4atiYmt9lv4vdtenaqawEqq9GLwDT9ODMuJdD9cHwlpSU+i6s+ItEz6/l8LHDUeY9
         B/nfJ8V3rYIfWl/++MZlL/Ov8rNWw1SPwPMLsu9ETedawT4oVu2VkuKvQnmz8srL2R//
         jkYXt2vyvjtQDVEqqmH0v5Ugk5zdneZF0cwNpMysoJlAjSWFhMas86wpXbeWaNjLrAmT
         ot8WaDQnrWgreLeLZzG6Q/koULnTax64IbejDW44DsowOi30DzlxbPJutKAQhuPliyFn
         v4XF7FqnJeuazpQAHArZ9FAJgEISAKJWmowcrwij6fP3U6inNJzxPp2tchb/mNeSiZPZ
         r3Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806662; x=1797411462;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jk/pWPqusE3yXkVaVN+glFx8TdFcTNBBeuTJ4l9W5es=;
        b=WGOD1TtS1H+3irwcVhLNIvordlUbJzqyl1VdN4aSKp5upI1xsIIWbHTO6dJDz9j/RQ
         l0VNQwS29KnWkq29jJGiZ2xMfulaQSJzVO+bM+ndsNkPzob70q2nigYm9i/kVoBJMudg
         hWvR7aCq9FCsMkigSXVv3LMyOuexH2cGsomY70UyqAtt4BJa1oIawtfQJEVYxIX2i3LS
         i/r1gr7ox74fwqELjH3k7lmVEby3c25Bser/cuWyUeN/QzaZSAG0nmtspEz4/8BfIaJt
         4YHGXtwZ0rV33Q7jnpJr2FwGL3cbgj/MhrlfQ9AK9LJ+69BeEn1yF7o/XJoSDdpiM8ka
         ab1g==
X-Gm-Message-State: AB4q+uF3Wle+b3udYkHeN4kOOLcUX1ovvpgrJeIxBiny2Qm0521j3g22
	nQNfNSP/YlXehW5DD9HxBq3L2pYDx9rlM4RpLvi9Cu61U5U0eDZ4pLky6DT1mjFGQvmq9nnopKu
	0BFriCw==
X-Gm-Gg: AZFdTZcqDpC5XTXepkv2baEOacFSgd6NP2hd+G1srJgsKqjTNgqQP6+ZVvrJ5H1/lbH
	93b95/7C+or/Bd6XV738xh7o9QY2RG18sQSsYWYMMfLjJRnMQfQUwmXnvN+6+mJVPshC2gXVcj0
	puPfUhlu/vqbU0Hj7jRq1HNNTypjt0gSOGqMPJ3Cf+Md4tgr+aQ6iJsjm2PhBRi5xgIQGdVk1lV
	HeV5o1a+6Ka+tTaDCZcf+U4xTv4wFhWQIsMYANo7UfXExtn3JNWa6FgvD0pOAEeJzlAQS9imy5G
	lyHL5rBAUcQW+EoFqBUr6lhL1iX3A79n4fEGypIAkUeEAp13JAF1a9fb8fIKkXtbBPFkBUafoL7
	MJpsrvPRvvHMGvr54mAfnfnSs241YyOYTsTXvfebv5ZwcTHcKLvKboFePkhCqKAQjDREj6rF6OH
	7F9IQJHWRKpC3oYYl9GZkyCXAXCkfFY6yJ+pO3Yspux1cQU72Lqt4cCmV7U4eluvAqGEheFwqCr
	kmY1ZbT+IIMjCzpa/BSG0dkf8QmZC5hrhKhvnBW86prCD1OW028hkxNBiI3G7GtPfv2jwBuYD0s
	7awTi5GvIefgrvx4jjfUglx/IQmwjvD+BZEsQAW2mxj+FYippytp12dSBFPG1QB1ugz4y+vazIy
	kKGT/pX7BQ/NzYW8=
X-Received: by 2002:a05:6000:2b89:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4e0453c731emr2289566f8f.19.1796806662081;
        Wed, 09 Dec 2026 00:57:42 -0800 (PST)
Message-ID: <86d84e99-fd5d-4210-b2e1-832ff63da612@suse.com>
Date: Wed, 9 Dec 2026 09:57:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: correct FNSTSW %ax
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
X-purgate-ID: tlsNG-ebf023/1796806662-50EDEB50-2EE540A8/0/0
X-purgate-type: clean
X-purgate-size: 2031
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Its memory form, which we use here, has both a different major opcode and
a different ModR/M.reg.

Fixes: 3f9b01d651 ("x86emul: make all FPU emulation use the stub")
OSS-Scanner-ID: ANT-2026-U4I16IFD
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
The test harness addition is taken (slightly simplified) from Anthropic's
report. I have no idea how to indicate such by whatever tag.

--- a/tools/tests/x86_emulator/test_x86_emulator.c
+++ b/tools/tests/x86_emulator/test_x86_emulator.c
@@ -2716,6 +2716,30 @@ int main(int argc, char **argv)
     else
         printf("skipped\n");
 
+    printf("%-40s", "Testing fnstsw %ax...");
+    if ( stack_exec && cpu_has_fpu )
+    {
+        uint16_t fsw[2];
+
+        asm volatile ( "fninit\n\t"
+                       "fldz\n\t"
+                       "fnstsw %0"
+                       : "=m" (fsw[0]) );
+        instr[0] = 0xdf; instr[1] = 0xe0;
+        regs.eip = (unsigned long)&instr[0];
+        regs.eax = 0x12345678;
+        rc = x86_emulate(&ctxt, &emulops);
+        asm volatile ( "fnstsw %0" : "=m" (fsw[1]) );
+        if ( rc != X86EMUL_OKAY ||
+             fsw[1] != fsw[0] ||
+             regs.eax != (0x12340000 | fsw[0]) ||
+             regs.eip != (unsigned long)&instr[2] )
+            goto fail;
+        printf("okay\n");
+    }
+    else
+        printf("skipped\n");
+
     printf("%-40s", "Testing fnstenv 4(%ecx)...");
     if ( stack_exec && cpu_has_fpu )
     {
--- a/xen/arch/x86/x86_emulate/fpu.c
+++ b/xen/arch/x86/x86_emulate/fpu.c
@@ -430,7 +430,8 @@ int x86emul_fpu(struct x86_emulate_state
             dst->bytes = 2;
             dst->type = OP_REG;
             dst->reg = (void *)&regs->ax;
-            emulate_fpu_insn_memdst(b, s->modrm_reg & 7, dst->val);
+            /* Memory form is opcode DD/7. */
+            emulate_fpu_insn_memdst(0xdd, 7, dst->val);
             break;
         case 0xe8 ... 0xef: /* fucomip %stN */
         case 0xf0 ... 0xf7: /* fcomip %stN */

