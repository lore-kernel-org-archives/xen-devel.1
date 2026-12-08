Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290A0606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Fza2KN3H
Received: from list by lists.xenproject.org with outflank-mailman.1518524.1707261 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaws0-00007Z-3u; Tue, 08 Dec 2026 15:12:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518524.1707261; Tue, 08 Dec 2026 15:12:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaws0-00007S-18; Tue, 08 Dec 2026 15:12:44 +0000
Received: by outflank-mailman (input) for mailman id 1518524;
 Tue, 08 Dec 2026 15:12:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xawry-00007I-Bq
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:12:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xawrx-00H2om-Hp
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:12:41 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b181e60-2eae-0a2a0a5409dd-0a2a4503b6aa-30
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:12:41 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b181e69-fae8-0a2a45030019-d155dd29dcd3-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:12:41 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso4743685f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 07:12:41 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ac3sm30130842f8f.13.2026.12.08.07.12.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 07:12:40 -0800 (PST)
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
        d=suse.com; s=google; t=1796742761; x=1797347561; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xxRIkhYlFkyjhKsxpGEffn+uqkoIJAi2q58+xx9B+1I=;
        b=Fza2KN3HglKll+MzwOkuKNDZEHByZp4JRQHlFhnjEe62+mqZAts6eimr+qj+gQG4H1
         kv12N6YOXl+NdJ0OMwyfX+sNWV5Ll9y4vzVeAZdHcmwdN8Bx2vgt0WjTdwhDlHwGQYQI
         gN2v5AZX7KaotSJbnpCR94IaMj6RiEZUOvPivI9XyQzJ/3YeRnl1Qptzn7ofa7AMYcRa
         lu6bacfKv2GrqS2LVTn6+PrPm3F5gQcqKT7Fmngs4NtV/Xd5e61wt9PaW1QQRnWIkkgE
         lCkZuCqtUXb6oqHzKQ036Fx/TfuQHI3s/RDtMpO98ihIhtpoMiP+BjalLZDMTr5uCkAW
         H+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742761; x=1797347561;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xxRIkhYlFkyjhKsxpGEffn+uqkoIJAi2q58+xx9B+1I=;
        b=cZjPA4PI2ifCFcZj8++JQwSgEBemPI2tHIqe+LZoRCaKQYv2c8OFMU6DfaTlyWt4dG
         RDEctOdXFGnbuQ1EvMrP1/UG/gWAwHXmfUKR6YRC+Md2+KS0tswhaq8QjnBpbY/6Cqhd
         KsNXZWwHVY6SrMEoO3pyzaN4tbUUKliTAvJDJu44eRpesDbC6sRASq/2NVFt5sj9824e
         7EP9htDV38bLJ5uVnD3pUFkkNE2V2DoQH1G09Tk8ATKgA+be/HxW/t2cMpgSjkPXNEjg
         luqyMEUjYOh9A45Zmf6DZ6VRHm5PZd7NceSAvhRVVxMR/laJ+5ZCL/kyyMElajvMmMHv
         dhgw==
X-Gm-Message-State: AB4q+uGDtirckmvzPq2E87aEAilLt1b/WIvQ+iDwb5pC6Y17AqjFQXw9
	vSupRkpAfXOcimW9x5Bp6wVHbbQB1786thg+4tJR1qVYv0zefWJzidS+h/1ykwOnKr9m0Ir/CpL
	0ItTq+w==
X-Gm-Gg: AZFdTZcglpjYm7RoPxv1PbxnYQ6oWaCNlRW6HU9Gt10yQBtO64jb/qAZJXny9rVhIsF
	5LMnAEtt+bL7Dtunev3/MbdV7VewFPQLn1j5JLglrUeUR4JQfffRU0aJ2XNthNuI7H7230N1Y6T
	A95bRgebP2SFpbcUf90yABstXlUEiu/ecgdDRmE4FtTHGp0NDNhVcfyTZD7fT3STeEfoz/ggvdk
	byqoqs7nKIzme5Zrh0vpBCSP0B182DB2LWGAfOdHfyP5PVENsfi3jG7bISgPuIIxwRHVSqgQr2r
	td80YUQnfInh8/x7y0WKNMCsChJjUGOC1tRlFLJ4LAseIJIjJYhda5cP9ftZCLMnwW40Rq0BSGk
	VSVcK8D6GkpPBIYzVuTk5ZePKeeXlh3CBaoAUYYj8pzy+Zl/WfIEt1E5ppeITvl60iLTjyknKnQ
	MVi4G8kwgKDXSv569ML5Rpv7anYSjfTNd4Qz6ruW/Yi9jP+FlANVPB5hduh5/49UyeBTHusrndE
	dwfTk21NJn9O5q2CQJlWG+0WOS+Z65FKomiVgOVvOFHMOwWpaljxjlG7adL1eBeSQJkEsEgW870
	eN1CaUWuTWyAP0CYNRzCqm6u8OVJeZdV5jokiaPGGBorQA0nx+k68S//Azf3OXjpz/EjPzDTpI+
	3LozVUabPF1YG4lMdGFMFr8PSB9A/2rcqq0RJ
X-Received: by 2002:a5d:6f07:0:b0:4ce:d427:e217 with SMTP id ffacd0b85a97d-4d1ecde3322mr29524467f8f.54.1796742760464;
        Tue, 08 Dec 2026 07:12:40 -0800 (PST)
Message-ID: <8092a9de-55ea-4494-99f2-509476ba7698@suse.com>
Date: Tue, 8 Dec 2026 16:12:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: MOVNTI / MOVD in 16-bit mode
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
X-purgate-ID: tlsNG-33051d/1796742761-766FB4E9-26CC5C1F/0/0
X-purgate-type: clean
X-purgate-size: 2852
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While MOVNTI being NP and MOVD using prefixes as opcode extension is
seemingly done right (by folding 66/F3/F2 prefixes into the computed
opcode), their operand size is still 16 bits when doing emulation for
16-bit mode and when no 66 prefix was present.

Fixes: 372da9b41e0f ("x86: add movnti emulation")
Fixes: 6ce8724d4da3 ("x86emul: support MMX/SSE{,2,3} moves")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
Following 66fa78f3773b ("x86emul: ADCX/ADOX/MOVDIRI don't permit 16-bit
operand size") I went through binutils' opcode map, fishing out any legacy
encoded insns permitting Reg32 but not Reg16 (and not otherwise being
special, like e.g. CR/DR moves). Beyond the ones touched there and here,
that's
- CVTSI2S{S,D}: custom handling,
- CVT{,T}S{S,D}2SI: custom handling (decode_gpr() result used for source),
- EXTRACTPS: dst.bytes set explicitly,
- PEXTRB: dst.bytes set explicitly,
- PEXTRD: dst.bytes set explicitly,
- PEXTRW (two-byte): dst.bytes forced to 4 (at simd_0f_to_gpr),
- PEXTRW (three-byte): dst.bytes set explicitly,
- PINSRB: using ByteOp to constrain memory source to a single byte,
- PINSRD: covered by simd_none handling at the bottom of x86emul_decode(),
- PINSRW: uses SrcMem16,
- MOVMSKP{S,D}: dst.bytes forced to 4 (at simd_0f_to_gpr),
- PMOVMSKB: dst.bytes forced to 4 (at simd_0f_to_gpr).

--- a/xen/arch/x86/x86_emulate/decode.c
+++ b/xen/arch/x86/x86_emulate/decode.c
@@ -781,7 +781,8 @@ decode_twobyte(struct x86_emulate_state
         /* fall through */
     case 0x10 ... 0x18:
     case 0x28 ... 0x2f:
-    case 0x50 ... 0x77:
+    case 0x50 ... 0x6d:
+    case 0x6f ... 0x77:
     case 0x7a ... 0x7d:
     case 0x7f:
     case 0xc2 ... 0xc3:
@@ -810,6 +811,7 @@ decode_twobyte(struct x86_emulate_state
         ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
         break;
 
+    case 0x6e:
     case 0x7e:
         ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
         if ( s->vex.pfx == vex_f3 ) /* movq xmm/m64,xmm */
@@ -821,6 +823,8 @@ decode_twobyte(struct x86_emulate_state
             /* Avoid the s->desc clobbering of TwoOp below. */
             return X86EMUL_OKAY;
         }
+        if ( s->op_bytes == 2 )
+            s->op_bytes = 4;
         break;
 
     case X86EMUL_OPC_VEX(0, 0x90):    /* kmov{w,q} */
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -5374,7 +5374,9 @@ x86_emulate(
         /* Ignore the non-temporal hint for now. */
         generate_exception_if(ea.type != OP_MEM, X86_EXC_UD);
         vcpu_must_have(sse2);
-        dst.val = src.val;
+        if ( op_bytes == 2 )
+            op_bytes = 4;
+        dst.val = *src.reg;
         sfence = true;
         break;
 

