Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FD1606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=exwc5SfT
Received: from list by lists.xenproject.org with outflank-mailman.1529926.1712706 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4nn-0006GF-Hh; Mon, 14 Dec 2026 12:05:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529926.1712706; Mon, 14 Dec 2026 12:05:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4nn-0006G6-E9; Mon, 14 Dec 2026 12:05:11 +0000
Received: by outflank-mailman (input) for mailman id 1529926;
 Mon, 14 Dec 2026 12:05:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd4nm-0006G0-Hv
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:05:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4nl-006l3v-Qb
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:05:09 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fdb6c-e002-0a2a0a5209dd-0a2a4505bc74-26
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:05:09 +0100
Received: from [209.85.218.47] (helo=mail-ej1-f47.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fdb75-4cb1-0a2a45050019-d155da2fe9c5-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:05:09 +0100
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c55e81a5ecbso367346566b.3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:05:09 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2fdf75sm10234082f8f.15.2026.12.14.04.05.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 04:05:08 -0800 (PST)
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
        d=suse.com; s=google; t=1797249909; x=1797854709; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hOGOrVmidznDqO5h+pFRHd31z1naucodnqlKusD3ovQ=;
        b=exwc5SfTUpwUvA9wvJLS5PHXHlzGkh3AQcIE3EooHMsm7P/PqWGUvEwqE8MbA77dfI
         054h8zBZsy13fKVhKjLy5EJIMfSrDbLsIN3DqB3zLBKGiHyfV139zyrsoqbo/w3Hrj4X
         Dgjo0eXjjkoco4JL12fMOYoVT/zhiPjuJqmJ0JHrhPv87+ODHMD8O3r23Tn81WXc/P5j
         Q0gj96UJ+ExAeBCrt6AL0WnZJi+jriyhvqQvf4wBOvCvrA0XkRZpS62rinJUIlF/Hk0S
         aLJ6XeiiWiuSM4obXr8YCBZg1k8ImAvpSiG3ghxhoWax3JvYF4CvtPYGbpa1crrBx88F
         RNvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249909; x=1797854709;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hOGOrVmidznDqO5h+pFRHd31z1naucodnqlKusD3ovQ=;
        b=nXQ/0cjqmEEa7v3PCgOcKr0dKRoyOGgNgbSzqaAKP8U46fXIari7MGgE3kFUkqaEak
         ygCHCVXNvyvLNf8Qbjm9E/CyZWTeDs4fAoY7gbRY8bcL03TbD3XHkEdv7N+07ZaDL9LN
         1kb7VcFewoUsj1e2LzzQ5E23BJCejzwDIZdaYZVtBMya9SYMX4MiW7v3yzFtZsTB6DbM
         +TmitQXHkJV4ThcRunRDu4MpZK7jfyRwx1d2ADksGEj5m4QakXXaV4PxBM3baK1ejKjU
         4OFcavj+ncc6rDRGpyWRKMF37dMrr8h9B+90DjYfwWwF7L/EJNdYLqqBBmSi18L0+5/S
         tvEQ==
X-Gm-Message-State: AB4q+uHZXPAPA/ReSJGuaaj1xifyOtZKYPqi5ia+Pb9mrxv3qNexPCqM
	jPBc6HOUyqamHCb8Fb+OD8IC8Q1d8t2/oHac9roV8gwYzojNsoHaPPCSR5x+jhbEMy/q2MyxnhD
	1/U4fsQ==
X-Gm-Gg: AZFdTZcRkiUS8lPrOtWUWesGAv5ObT2xqGnqNsXk2IocApeybfIkfFWERkLgW1tiNeY
	MamNUfB13DYaAUSxOXmwqeHUTI0YabF/0zLtD2Hyd/1mkYMDO27DPggv6q06bw0pVRqVkYNBh9G
	XVeDTfQ+SJhU+cXGnVda27OqjNNvm9TUPfjGpEmLr2YKBnc/FBazGWpJxIsuJJsNcgJQLbUXvB2
	kuuqkpSJQhroq23F3pgb2PUmg3BBNH3BApBLvV6vEB6jBYhrpC6LQrGVyjHn4eabgsbDEl21jN/
	MYuixZuutuqXkKAtsAE1W3P5nTmSRQbELNOeA2msYP/28rVrGzRrbN6IUW4ipBKpm/CfcN7Q1Ix
	RB44hNE+bPOvnuGv+ttMvD4HoUL0+SX+FwM7Sb05QwdGmsPIzr3UK4wuv8rSFcWstzOahPbe8Ie
	DxuJTvALRPPBYA5DBOW5sbHMnEvJdkjJQNgtB6n/mOQGOjy9G4qloRfSJUWQKNoLvGhTVsUHtL0
	O3ktbI9N2TIbbvXYc/pKq5KJzU1LTuN82QJ3RRsYmG15Q6K04+2RMbtaawj35DY5fNC1/mTRKZk
	n4oN2YgCXH61Y1pyMI32mf6DDRvzkNfx1OvlMA3yrShoIaIex/AZVICFYAbdOWbs+4f7JCr9X+I
	1EZw3MR9SyOCjpezkQw==
X-Received: by 2002:a17:907:6096:b0:c55:a1b5:7782 with SMTP id a640c23a62f3a-c55f397ddadmr349886166b.19.1797249908780;
        Mon, 14 Dec 2026 04:05:08 -0800 (PST)
Message-ID: <d4b7826c-bcb3-48e2-85dc-0dd8d5742f48@suse.com>
Date: Mon, 14 Dec 2026 13:05:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: VPSH{L,R}D{,V}W don't permit broadcast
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
X-purgate-ID: tlsNG-c201ff/1797249909-F6CB02A1-FA19A7B0/0/0
X-purgate-type: clean
X-purgate-size: 1338
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unlike VPSH{L,R}D{,V}{D,Q}, with which they otherwise share a path.

Fixes: b31b92314cb5 ("x86emul: support remaining AVX512_VBMI2 insns")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -6204,7 +6204,7 @@ x86_emulate(
 
     case X86EMUL_OPC_EVEX_66(0x0f38, 0x70): /* vpshldvw [xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
     case X86EMUL_OPC_EVEX_66(0x0f38, 0x72): /* vpshrdvw [xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
-        generate_exception_if(!evex.w, X86_EXC_UD);
+        generate_exception_if(!evex.w || evex.brs, X86_EXC_UD);
         elem_bytes = 2;
         /* fall through */
     case X86EMUL_OPC_EVEX_66(0x0f38, 0x71): /* vpshldv{d,q} [xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
@@ -7670,7 +7670,7 @@ x86_emulate(
 
     case X86EMUL_OPC_EVEX_66(0x0f3a, 0x70): /* vpshldw $imm8,[xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
     case X86EMUL_OPC_EVEX_66(0x0f3a, 0x72): /* vpshrdw $imm8,[xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
-        generate_exception_if(!evex.w, X86_EXC_UD);
+        generate_exception_if(!evex.w || evex.brs, X86_EXC_UD);
         elem_bytes = 2;
         /* fall through */
     case X86EMUL_OPC_EVEX_66(0x0f3a, 0x71): /* vpshld{d,q} $imm8,[xyz]mm/mem,[xyz]mm,[xyz]mm{k} */

