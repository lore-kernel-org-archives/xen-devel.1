Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF800606A33A
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bcXDMVE5
Received: from list by lists.xenproject.org with outflank-mailman.1529896.1712678 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4HJ-0000kl-FG; Mon, 14 Dec 2026 11:31:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529896.1712678; Mon, 14 Dec 2026 11:31:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4HJ-0000kd-Bn; Mon, 14 Dec 2026 11:31:37 +0000
Received: by outflank-mailman (input) for mailman id 1529896;
 Mon, 14 Dec 2026 11:31:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd4HI-0000kX-64
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:31:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4HH-00D9yx-Is
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:31:35 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fd392-e002-0a2a0a5209dd-0a2a4501b352-18
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:31:35 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fd397-5bcc-0a2a45010019-d155dd33c5f9-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:31:35 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1829460f8f.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:31:35 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2093d2sm10995093f8f.14.2026.12.14.03.31.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:31:34 -0800 (PST)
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
        d=suse.com; s=google; t=1797247895; x=1797852695; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mMv/07PPS9dvSE/cHaMpQqXin9Tpe2oCbfbDDN+vDa8=;
        b=bcXDMVE5Pn7FJTzUDIw+gNGRloyJjqZ5YW0uUieHG03AhMp/a3yP0+iMh5++Pbg7mH
         69P6spLizTo8x9nuT0GUpUtNWxbyZQWKD6s1nlc2jnMGWzpgWtcgunNxVTDh6ZgGSGBi
         4678OpCyFFVNKEiL7atmVItQaUantPkDROUwP6KFCB6QfwnA9fTo9BBVmge0ITdegfeq
         s75JnmYzU8UkOslJAHHBA2vOdb9mU9Kc5MealDgU8WtEaf5yxdWVvlYOUP/h6Xhw2/oF
         A1/xgC4DcWjrPZi4Sk+lhTLArim6uaWkX5yTrHmeIYvB8eyguotsfY6BKBDUeOwSCEJH
         V7WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247895; x=1797852695;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMv/07PPS9dvSE/cHaMpQqXin9Tpe2oCbfbDDN+vDa8=;
        b=bykSmKOFM974Oa+E8xOjxtXRHXtfTIAkZkOYnH6WCZPJ14KBRGA7O2gO4L/kTEt+pj
         b55asHSo+gSYM5SOAc0BLefDXmcqHP0m5MDBhYKj4+Z+0XW2c0sGlk9ba5nz8cVvJTpx
         6TCqSizOHXp/JbQTcDZipfVq+uIfV2D9GHzbOpakwFLTUihTYgMujtEWsuL8yW8r+158
         1kz23FC4+8eEdI1/4XGiRxmajU2yEiMr3H18kD5dhs/vESpgpU8ys0I3/rlSKVmS5gAb
         MaQBK1mYI95/ovQqZq9lGdH/TaCJFxpdZ74n+kYyvt/NQtF6yofnm9cQpZoxaNxCGgZZ
         TI8A==
X-Gm-Message-State: AB4q+uGgvZdMy0xQxdhgBB/AJlBzt+GqFZpCTinrqMa5aIkPPX/uAPmj
	skf6kwC1dC7RLPggG9U+JB/LUpIaTt9ZRgunCeL6CGJFIudbF7mwPYZBMLOpeyHkzULywDbYL5+
	zw+VhZQ==
X-Gm-Gg: AZFdTZdYt0+0cSIpHuI5RymU3J/+xlhGKq48Pq0LoF4GFcqKJHumGLXg2gQz1phUHMq
	6ge7YyTuOBL0Nsn7QHLXxT2nhssVEmjJIo39+MHU+ryHx/xQPJ8V29elXtikm8givoAiEwPOy1y
	iM5E+4os0Rcs+yuKFwDVBojqW2O/h9ZMfewz5n7GMllsGfsYhew6Y8XFCL4Y3HXiOAfIdYYzHyj
	WTieuLgBTbo12muIodaqPJDJOUTTQfQgLALzPhrnboK3gx8O6TtGrHGJfLdHm6HuZl34mXMCqxN
	e5zCs3Wh9tbtJkCaISw82odGwTCCSHet8b5AdP4zbmO6KeRFOFlkACYodAdvQkw6l+vYvityE2X
	b/p5CtYABwamzNZ4tTKVqI+mC8BEfcDvUkSm0059/Yxwdw6uycYaNiFc/1jM0kmkmaET5k2u8uw
	UatH17BeUd4+AkwApF5PHFaBdlvAqy7PCR9SChPO8Y+zwL/HUdqBhjxHwT5LSUAbgzAQQBgujnm
	UhZ31jvU2VGUiOiKZS4T2hb0Xvjd2PUG9DF166wurbq8O+4g0kCzFpKK6uMIHHPoyAAK8JVwpcu
	fmrQQ8jB66SQEMAABJDwdVdEuODGtvFOI9TYSM9hBQR6U9qJb/EggNCa6RSCObNXpZryUsNCJ/R
	jtWTPaSES7gbqqOyJ
X-Received: by 2002:a05:6000:4713:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4e4e6e6a9c1mr11457427f8f.25.1797247894860;
        Mon, 14 Dec 2026 03:31:34 -0800 (PST)
Message-ID: <53c782e8-f480-4877-980c-b5ca1a6b56d8@suse.com>
Date: Mon, 14 Dec 2026 12:31:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: don't treat reg forms of 3DNow! PREFETCH as NOP on
 AMD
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
X-purgate-ID: tlsNG-d62444/1797247895-CB3425FD-059A8995/0/0
X-purgate-type: clean
X-purgate-size: 1285
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are documented (and observable) to raise #UD instead.

As cp is now reliably used, drop __maybe_unused from its declaration.

Fixes: 4c5eeec98349 ("bitkeeper revision 1.1236.18.1 (422f27c9EveZXnXhkLBg8iYwaAffoQ)")
Reported-by: Teddy Astie <teddy.astie@vates.tech>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
Should we further check CPU features? Those checks would also be vendor-
dependent then.

--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -1263,7 +1263,7 @@ x86_emulate(
 {
     /* Shadow copy of register state. Committed on successful emulation. */
     struct cpu_user_regs _regs = *ctxt->regs;
-    const struct cpu_policy *__maybe_unused cp = ctxt->cpu_policy;
+    const struct cpu_policy *cp = ctxt->cpu_policy;
     struct x86_emulate_state state;
     int rc;
     uint8_t b, d, *opc = NULL;
@@ -3211,6 +3211,8 @@ x86_emulate(
         generate_exception(X86_EXC_UD);
 
     case X86EMUL_OPC(0x0f, 0x0d): /* GrpP (prefetch) */
+        generate_exception_if(ea.type != OP_MEM && _amd_like(cp), X86_EXC_UD);
+        fallthrough;
     case X86EMUL_OPC(0x0f, 0x18): /* Grp16 (prefetch/nop) */
     case X86EMUL_OPC(0x0f, 0x19) ... X86EMUL_OPC(0x0f, 0x1f): /* nop */
         break;

