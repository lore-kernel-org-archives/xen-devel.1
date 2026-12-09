Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FAA606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U6kWCC7j
Received: from list by lists.xenproject.org with outflank-mailman.1519244.1707680 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFMM-0003LS-22; Wed, 09 Dec 2026 10:57:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519244.1707680; Wed, 09 Dec 2026 10:57:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFML-0003LL-Tw; Wed, 09 Dec 2026 10:57:17 +0000
Received: by outflank-mailman (input) for mailman id 1519244;
 Wed, 09 Dec 2026 10:57:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbFMK-0003LD-Cs
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 10:57:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbFMJ-00Ga3J-PZ
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:57:15 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b193402-bab6-0a2a0a5309dd-0a2a4503e28a-40
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:57:15 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b19340b-fae8-0a2a45030019-d1558031a582-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:57:15 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so7510115e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 02:57:15 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm5856283f8f.37.2026.12.09.02.57.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:57:14 -0800 (PST)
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
        d=suse.com; s=google; t=1796813835; x=1797418635; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qM/uDEN7bVZ7GmoCX8KKDFp8LLy4r995Qd5zuDyQmVk=;
        b=U6kWCC7j5nJLxpsVeLYAsA6V1pkyE1tKEbAUM79dxLIHdJwlmMyb0iyKW5t4GDmyVL
         K2dTyduTFOGHLQL0XtLjAzr2uqdXWzfbjvWwEjvYR/5J03T7Pf1rTeWO9n7oi2pjKQ6G
         whxSVoRPx14bWPbjz0In5rcLHKWpZ8GDafxFy7DcwWJ+X1+xD8sOcDwblIbPV0Sa6cZ0
         4XpNBI2PqOiAE9B5LRgJey67CJkf9HXyLRYIFoHLbtB+T9DFqi+J8XHaZTb0j0V5vnfM
         UcRO68JwryBPPLHGGKpryl/BegRxq0cct31hLomNlzM2lzdirMjEIxDUYSUnNUQDwSow
         Uf5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813835; x=1797418635;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qM/uDEN7bVZ7GmoCX8KKDFp8LLy4r995Qd5zuDyQmVk=;
        b=Hjbm3BCwTN0hM8s9CmS56LH/FU6egWRcIQ9YqKwzODmwGP7d3Kk6lyQR7LoQAn7Ypi
         KFON7Q4llJmaljTuvRxrFUaj1w3wrFIWtFn2GTFQTOU6M50xg9IJNWJOYuphMsafeDXZ
         vf8mhQzswSPLrd6gxbdBhlgGfFob3dQsvHtYqqnxc9UN3PDqclHPn3GVeYXU6p20FJQZ
         GtU7E18gUTNZeUQbDKQ0NLz22aMn1eSobYudoY20484SaxGXYqHG7hJjy6cGFxkwz37z
         O1YXqoF17HFEWbjc0RxQM5hBuMJRc/mV3CooKelx6qpN0e0faOJnTQphqU5j8XJmRTbv
         NDLQ==
X-Gm-Message-State: APuU4Z9Upl03++52J/A4i2nEccRqexVjBL50V275H1vaMulXZXYc9RUg
	JuaXmDNyZFg5YCydcIENJ2dVw1rN0OUQNtVGTIw/5OzNCa3GUISpg6QjLIytXzKXLlUHjN8bRGV
	S3peWsA==
X-Gm-Gg: AZFdTZebB26MtXO9lmNkyIJ6AxdYThJe9rNCP47IuYoNqNxXGRaHEc3O1BqA61evL2e
	Rb7+tPOPeifuOvZnUagc8jrJM/7k6dXeGN+a36VewKBZ9wHzJJ1KEtwxHDnnzy0vV0lk2k5JOmb
	dr/Xo+9U3usXgrXdfYbaSMyp2hHQngrLfjorjDGpb+m0cAWuBS8CdqXWBXWY5c3CJJDOr6NfzDo
	ZhpQVKuC72Q5s4hpnrtrj6dX2cKc9ktZSS/iOm+wGM2G1nv0aCFm2iOjMvVXYHYHHSPX1yubsxz
	ueKHYmVD5CbQYU1voqg4MaZ37yfQcj7/gWIy5V2SVcYYmpYcisnq4+sovy0O9Jquy9bQyN1ricn
	grEdHDbjz8LummVNr84eHqQ76vOh/ZMZK+BrXDQmWBwK5v01iUPPTc10MUfXz4Y4yRylCHUah+S
	IzCsRvFgzh6RudFfNjIjHaiBiN783izxqUBFVO7qhTotpgESWVfwt0Y64QZFdLtCAeUCoRcX2S1
	pFlBpZVAgu8HDFxPn/DxqxkkjGo5b38gYDAMIqLMhAhtP0hk/Sn/YG7P/ptc5CTJJ4QgKT+3ayh
	rsvLfjtgvaMsBV2RnkzY/oYUsHG97b2j/9/FoHCz24FHFmli6N95d9zIHKHrOV0K1VqpG20cmbR
	zPPWgTpf3C/GCtlc=
X-Received: by 2002:a05:600c:5253:b0:4bb:5e8a:7c9c with SMTP id 5b1f17b1804b1-4bc06c688d3mr128282915e9.7.1796813835124;
        Wed, 09 Dec 2026 02:57:15 -0800 (PST)
Message-ID: <507bde1d-bd68-43d0-bd08-dc0c987ef9f6@suse.com>
Date: Wed, 9 Dec 2026 11:57:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: correct CRC32 with byte/word source operand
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
X-purgate-ID: tlsNG-33051d/1796813835-6F6C64E9-45E90901/0/0
X-purgate-type: clean
X-purgate-size: 6269
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Irrespective of the (nominal in the encoding) source operand being
byte/word, the other operand - acting as both source and destination - is
a 32- or 64-bit one (depending on REX.W).

Like VEX/XOP/EVEX-encoded insns, legacy encoded ones using 66/F3/F2
prefixes to distinguish different insns never have 8-bit destination
registers (nor 16-bit ones, but that doesn't matter here). Therefore
adjust common DstReg handling rather than adding a custom further
invocation of decode_gpr().

Then re-read the register value, as too narrow a value would have been
read by common DstReg handling for byte/word forms.

Further op_bytes cannot be used in the switch() there, as it never
reflects ByteOp.

Also correct decode_0f38(): ORing in Mov is pointless for MOVBE, as its
ext0f38_table[] entries have .two_byte set, and TwoByte aliases Mov. It is
also wrong (or at least misleading) to leave Mov set for CRC32. With that
done, code handling major opcodes F0 and F1 there can then be folded.

Fixes: b45a4f1ed6 ("x86emul: support MOVBE and CRC32")
OSS-Scanner-ID: ANT-2026-LUI4EHDC
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
The test harness addition is taken (slightly adjusted) from Anthropic's
report. I have no idea how to indicate such by whatever tag.

--- a/tools/tests/x86_emulator/test_x86_emulator.c
+++ b/tools/tests/x86_emulator/test_x86_emulator.c
@@ -1847,6 +1847,78 @@ int main(int argc, char **argv)
     else
         printf("skipped\n");
 
+    printf("%-40s", "Testing crc32w (%ecx),%esi...");
+    if ( cpu_has_sse4_2 )
+    {
+        instr[0] = 0x66; instr[1] = 0xf2; instr[2] = 0x0f;
+        instr[3] = 0x38; instr[4] = 0xf1; instr[5] = 0x31;
+
+        res[0]      = 0xfedcba98;
+        res[1]      = 0x12345678;
+        regs.ecx    = (unsigned long)res;
+        regs.esi    = 0x12345678;
+        regs.eflags = EFLAGS_MASK;
+        regs.eip    = (unsigned long)&instr[0];
+        rc = x86_emulate(&ctxt, &emulops);
+        if ( (rc != X86EMUL_OKAY) || regs.esi != 0xd52caa01 ||
+             res[0] != 0xfedcba98 || regs.eflags != EFLAGS_MASK ||
+             (regs.eip != (unsigned long)&instr[6]) )
+            goto fail;
+        printf("okay\n");
+
+        printf("%-40s", "Testing crc32l (%ecx),%esi...");
+        regs.esi    = 0x12345678;
+        regs.eip    = (unsigned long)&instr[1];
+        rc = x86_emulate(&ctxt, &emulops);
+        if ( (rc != X86EMUL_OKAY) || regs.esi != 0x6d926f8f ||
+             res[0] != 0xfedcba98 || regs.eflags != EFLAGS_MASK ||
+             (regs.eip != (unsigned long)&instr[6]) )
+            goto fail;
+        printf("okay\n");
+
+        printf("%-40s", "Testing crc32b (%ecx),%esi...");
+        instr[4]    = 0xf0;
+        /* Without REX, ModRM.reg == 6 must not be taken to mean %dh. */
+        regs.edx    = 0x11111111;
+        regs.esi    = 0x12345678;
+        regs.eip    = (unsigned long)&instr[1];
+        rc = x86_emulate(&ctxt, &emulops);
+        if ( (rc != X86EMUL_OKAY) || regs.esi != 0xe3229c4c ||
+             regs.edx != 0x11111111 ||
+             res[0] != 0xfedcba98 || regs.eflags != EFLAGS_MASK ||
+             (regs.eip != (unsigned long)&instr[6]) )
+            goto fail;
+        printf("okay\n");
+
+#ifdef __x86_64__
+        printf("%-40s", "Testing crc32b (%rcx),%rsi...");
+        instr[0]    = 0xf2;
+        instr[1]    = 0x48;
+        regs.rsi    = 0x8888777712345678UL;
+        regs.eip    = (unsigned long)&instr[0];
+        rc = x86_emulate(&ctxt, &emulops);
+        if ( (rc != X86EMUL_OKAY) || regs.rsi != 0xe3229c4c ||
+             res[0] != 0xfedcba98 || regs.eflags != EFLAGS_MASK ||
+             (regs.eip != (unsigned long)&instr[6]) )
+            goto fail;
+        printf("okay\n");
+
+        printf("%-40s", "Testing crc32q (%rcx),%rsi...");
+        instr[4]    = 0xf1;
+        regs.rsi    = 0x8888777712345678UL;
+        regs.eip    = (unsigned long)&instr[0];
+        rc = x86_emulate(&ctxt, &emulops);
+        if ( (rc != X86EMUL_OKAY) || regs.rsi != 0x10bd8161 ||
+             res[0] != 0xfedcba98 || res[1] != 0x12345678 ||
+             regs.eflags != EFLAGS_MASK ||
+             (regs.eip != (unsigned long)&instr[6]) )
+            goto fail;
+        printf("okay\n");
+#endif
+    }
+    else
+        printf("skipped\n");
+
     printf("%-40s", "Testing lar (null selector)...");
     instr[0] = 0x0f; instr[1] = 0x02; instr[2] = 0xc1;
     regs.eflags = 0x240;
--- a/xen/arch/x86/x86_emulate/decode.c
+++ b/xen/arch/x86/x86_emulate/decode.c
@@ -946,14 +946,12 @@ decode_0f38(struct x86_emulate_state *s,
         break;
 
     case 0xf0: /* movbe / crc32 */
-        s->desc |= s->vex.pfx == vex_f2 ? ByteOp : Mov;
-        if ( s->vex.pfx >= vex_f3 )
-            ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
-        break;
-
+        if ( s->vex.pfx == vex_f2 )
+            s->desc = ByteOp;
+        fallthrough;
     case 0xf1: /* movbe / crc32 */
         if ( s->vex.pfx == vex_f2 )
-            s->desc = DstReg | SrcMem;
+            s->desc = (s->desc & ByteOp) | DstReg | SrcMem;
         if ( s->vex.pfx >= vex_f3 )
             ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
         break;
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -1443,7 +1443,9 @@ x86_emulate(
         dst.type = OP_REG;
         if ( d & ByteOp )
         {
-            dst.reg = _decode_gpr(&_regs, modrm_reg, !rex_prefix && !vex.opcx);
+            dst.reg = _decode_gpr(&_regs, modrm_reg,
+                                  (!rex_prefix && !vex.opcx &&
+                                   !(ctxt->opcode & X86EMUL_OPC_PFX_MASK)));
             dst.val = *(uint8_t *)dst.reg;
             dst.bytes = 1;
         }
@@ -6880,7 +6882,8 @@ x86_emulate(
     case X86EMUL_OPC_F2(0x0f38, 0xf1): /* crc32 r/m{16,32,64}, r{32,64} */
         vcpu_must_have(sse4_2);
         dst.bytes = rex_prefix & REX_W ? 8 : 4;
-        switch ( op_bytes )
+        dst.val = *dst.reg;
+        switch ( src.bytes )
         {
         case 1:
             asm ( "crc32b %1,%k0" : "+r" (dst.val)

