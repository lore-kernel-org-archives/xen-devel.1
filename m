Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B9D606A329
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KPIxr1Hg
Received: from list by lists.xenproject.org with outflank-mailman.1529985.1712758 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd50E-0002BG-KI; Mon, 14 Dec 2026 12:18:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529985.1712758; Mon, 14 Dec 2026 12:18:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd50E-0002B9-HM; Mon, 14 Dec 2026 12:18:02 +0000
Received: by outflank-mailman (input) for mailman id 1529985;
 Mon, 14 Dec 2026 12:18:01 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd50D-0002B3-Dy
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:18:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd50C-00HF9y-R3
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:18:00 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fde74-bab6-0a2a0a5309dd-0a2a450283ae-18
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:18:00 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fde78-4900-0a2a45020019-d155802ecc5d-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:18:00 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so25984555e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:18:00 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd7ee59b77sm104789195e9.11.2026.12.14.04.17.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 04:18:00 -0800 (PST)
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
        d=suse.com; s=google; t=1797250680; x=1797855480; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DaOl0GKvGvdeA4wWx5/diDQ0oqFORruwqeJiiM4d9dI=;
        b=KPIxr1HgSwG5udArHV7Vwv54+ZVOEtUqSsloQIva9DmXWypvw3RsMVd7F+tqUs37Ao
         ZMGqYmAuuOIoJgllElGcsG9mh4lIh54hsxiEqGEy5LgK/HaaKC1pXHs9aiGs9ifLHtm6
         qXqbgqlrzAHEeib9iJ9SrFlNYTaR/6lI0cSWKewEG4pFl5DVJw+oHF+syHPouWP7SU9y
         N7nJJGPspZZ479lwLTYLj5TXCzCgj850G600sduipU5xc2l/UV8CAw0oqzEQXW5EthKX
         PbWj5DwbmS6EulaMBXwThFtn7Be7bUh+fiT0Vo6ryFrw0yMSvoASwDdDl3UyboCFX6th
         7mmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250680; x=1797855480;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DaOl0GKvGvdeA4wWx5/diDQ0oqFORruwqeJiiM4d9dI=;
        b=xyvTZqj3AO7ewFfBK7WoMOSV43v4FOb1cTkUYqIWhhjykXy+0bFtbZfDkICV0UQ5ZT
         Xy5glZ9PBMnfvbRTv203rhrsdha4hI2kZf/fi54SCKZ2XC0xdxmjtk96URHvIUaD91mM
         eVWh6v734AWvozAUi0zUBNejeZxA47DDzpexE5iwGNoGDnJ/ZXZJPHsVOvjTHJBoti6i
         t0HCmNqLww3iAY+BiaYCQs9Bbm68i01ga44qLihf6pGl7YELDQX31cITxkzzEZljS6rs
         ZJp63Bsz+7cQVBZhY8/9uONLvsQZ6iTYsNwdY0GETieP3+u43VEqOz/2iU8l0MLPBQSA
         4ISw==
X-Gm-Message-State: APuU4Z9M33W39xTMbv/iw0oLH7zjNiH0BCQ693YwRv6rX4M8Wsqi6gH7
	7WqArlqgGcBjvApSOOjQUuL+WV4AoryZu9h4/iLgv9JdMT4/Mrflnj+U1YFan1DsJsgKcqh9C+x
	OZeGIHw==
X-Gm-Gg: AZFdTZe5dUuHOYUDi2R7W8WioK+D0XKDZfV7T4cpoLOcI+epVcg32DO6WLJTmdgO0B1
	T+NwSm2xlvoRXzi+W6mlj8qxuOPilw+Jety+m/MZogBZFaJLxDfV2x2m/oVvc/fDnp2tpM84tiT
	SM7KnMDv5HatSkjOL0VzO4cie9WLYA2q/KC2uJchmygQiGhXttShEzMaCb4BoXNBabA2rTKbvQ/
	r5E1mSupL3WAfXDfP5NO0BJq0jMgzNZqA3GS/V262Y2L0+eN7kk3zvSIp1uJUsB0SvE2p516wFt
	7ZHNm+c2Sn6bHcjNXa5+kCaS2oqk04STex/AmqCSTzluoYRx7ocnYeNo3EEbfP0kgiVSBmXFQa+
	70CM5+Cq5bCZD4U/s9BhTTs1oxc5NL4ditJu9uh6fXDo8lZplvTQLeykUiTugJwY7ghgo/HvR3m
	DO1Qwon5wAraBSg806sfCZnldDETQgd5fLSZhi4D9nWo2nHNR4/xn6YGUYRBru9ubkTTdz+3pRd
	nYHp2iPfcWOQz7bh1Gki8KrrgO3rlNd22zwH7at+BQ7lbdBO5cV0D/xqIzKKvofiTrnQKlZH1OB
	jLcaizbqL7nXmV4Ywot7VA9sZVVhUNjluHrEKAvNrbh7KrvbClhzdkK35Ti7+7nUQw14z2oJ6ml
	mnjYjzYzOzmZhY1/7
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr119417525e9.1.1797250680302;
        Mon, 14 Dec 2026 04:18:00 -0800 (PST)
Message-ID: <b0a304d0-d75a-4674-8170-72c9ac4d49bb@suse.com>
Date: Mon, 14 Dec 2026 13:17:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v2] x86emul: VPACK{S,U}SDW permit broadcast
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
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797250680-F8F226C6-FB5A7FD8/0/0
X-purgate-type: clean
X-purgate-size: 1614
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unlike VPACK{S,U}SWB, which don't. All are part of AVX512BW, yet the
respective check was missing here, too.

Fixes: 7520e6fc2f06 ("x86emul: support AVX512BW pack insns")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
v2: Also check AVX512BW.

--- a/tools/tests/x86_emulator/evex-disp8.c
+++ b/tools/tests/x86_emulator/evex-disp8.c
@@ -377,9 +377,9 @@ static const struct test avx512bw_all[]
     INSN(movdqu16,    f2,   0f, 7f,    vl,    w, vl),
     INSN(pabsb,       66, 0f38, 1c,    vl,    b, vl),
     INSN(pabsw,       66, 0f38, 1d,    vl,    w, vl),
-    INSN(packssdw,    66,   0f, 6b,    vl, d_nb, vl),
+    INSN(packssdw,    66,   0f, 6b,    vl,    d, vl),
     INSN(packsswb,    66,   0f, 63,    vl,    w, vl),
-    INSN(packusdw,    66, 0f38, 2b,    vl, d_nb, vl),
+    INSN(packusdw,    66, 0f38, 2b,    vl,    d, vl),
     INSN(packuswb,    66,   0f, 67,    vl,    w, vl),
     INSN(paddb,       66,   0f, fc,    vl,    b, vl),
     INSN(paddsb,      66,   0f, ec,    vl,    b, vl),
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -4389,7 +4389,8 @@ x86_emulate(
 
     case X86EMUL_OPC_EVEX_66(0x0f, 0x6b): /* vpackssdw [xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
     case X86EMUL_OPC_EVEX_66(0x0f38, 0x2b): /* vpackusdw [xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
-        generate_exception_if(evex.w || evex.brs, X86_EXC_UD);
+        vcpu_must_have(avx512bw);
+        generate_exception_if(evex.w, X86_EXC_UD);
         fault_suppression = false;
         goto avx512f_no_sae;
 

