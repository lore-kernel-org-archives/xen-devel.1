Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6923F606A6B5
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FiIcRNHr
Received: from list by lists.xenproject.org with outflank-mailman.1517587.1706391 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaaEl-0001lA-7f; Mon, 07 Dec 2026 15:02:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517587.1706391; Mon, 07 Dec 2026 15:02:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaaEl-0001l3-42; Mon, 07 Dec 2026 15:02:43 +0000
Received: by outflank-mailman (input) for mailman id 1517587;
 Mon, 07 Dec 2026 15:02:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaaEj-0001kx-TW
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:02:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaaEj-009Z2P-AM
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 16:02:41 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b16ca88-8faa-0a2a0a5109dd-0a2a45058d86-48
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:02:41 +0100
Received: from [209.85.218.41] (helo=mail-ej1-f41.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b16ca91-4cb1-0a2a45050019-d155da29e86d-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:02:41 +0100
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c554de631e7so214081366b.2
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 07:02:41 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426825csm23323830f8f.46.2026.12.07.07.02.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 07:02:39 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Cc:Content-Language:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796655761; x=1797260561; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:cc
         :content-language:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WqWZXSPUcTY4mu2/UwPfLm3f5Lm7nCAsJTMeq4KuS2Y=;
        b=FiIcRNHrPSpsRQ+PFE4gYCNNVG9H9ber0QdvkzpMxv3og10BIuDfO/i3Zu7v5v5s6j
         kFkeRLTQzsRa2zS4y7+22Wzg/Msrvhe56NSK9M/jZZ7EmdprKl6iljESwyk+6M5uP8c1
         jDgPaYYaG/hykql4WFbCjSUqTN/tab1nW/MJXRxIsnMw3Rorvg+OgqO8sGHceUONDmnn
         d9A0+Hoo83Rnt7RopBSq65E4vI7ZC3M+V3MoamwjTWx6t+Gd8tjvgGifLCMWseo3Lmcr
         6TV1CM4SXG1o55cmPPWLyCjugCWYPCGbefQM86/2wOUU7AuO5Z1/0UZ98DUJoCeLZVeq
         ytwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655761; x=1797260561;
        h=content-transfer-encoding:content-type:autocrypt:cc
         :content-language:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WqWZXSPUcTY4mu2/UwPfLm3f5Lm7nCAsJTMeq4KuS2Y=;
        b=GGW+Np/J2i1JC3ViG3iAn5oqXzp/+rBdJOdRRuDUEmprd+cmjynhUkF51qAx8qoJ/B
         LJr6n7K/JRnHZdH3qhYymKUPB0URfKp5eKcSyi2VI4PD9qMuuIotjzfb91QNzrWcDhF0
         Hnqte9rWWyIwIqeZpw9v42lYfna0GWMNpRlTk8tJJi98m7g9hVfSJBKwEay6kv1i7gN9
         YsodtAD9e2FUqqiRvmn2PV+LUTLSQ9oaENVXb0beKOoYGamVc8SbjjFJlaDOO+2mut2z
         FbkDtzR+QTnnkTn4ejoag5NKyDpbCc+WBD8ZXrAEVd9fKtqcQMKtSEAp4nrkxwboYdoX
         kqtQ==
X-Gm-Message-State: AB4q+uE0j4oI+qs4sfHit4HJYNBUm1pDN/NLnJvloBOqp8SOvgbo48aI
	mFEFkWWb6WejqyQDPtXDKKaihor0Szv1rRIKsbqxNHjnYbHebRRJw8WM4xkSdcRRwGLd06z+1uC
	pzT1wsQ==
X-Gm-Gg: AZFdTZcOBcqk8H80mpOb36t0Q81n6E/Grkuxx/v3Xm1VrOx2POG0XPRqpEOOmQZBwXN
	uzi/xP1EPWy4nc6sadgIGrdlN49Bgu6L5sqi9i8VS7rRszVBYfrVXkqVzmKEua8Z8Wkas0LdkBU
	pQONLb6zHCAFSxA53Mq0rgbvKw0jWGxWT/0g3Prxn6V940TUuezrFMaFaTd+TBr+T0zYityVQqe
	Vgo3Z2B88IjbTgUKPq3lkFMGpoNqGjdL5O20JcC3pLe3UfYI/GH9TTYktZ2yPB9nXojdTiGvaxA
	zebRo0crTY/TzkUkx3IL77FkZlTGnmQTFMe1ajc/X7dQ39EJyKelYJ2xtsa1tQN1LlD/IKE7zYx
	yGXEcyU7HgUe8aSOrM3OaLHJZjPDyGbLn34GYleMeBgfwL69YE9EqEwCRgGncadHY0Uk9VG0DQF
	c7emlIoQEurp5/BoRt5D7zkZZ8KCMULxvHEJd4rOAgwxaW52uCw6UzvfcS+fE/e3sjPTtnr/Ml9
	kZk8YgF3KZlPuS3BhGARMdB7E8khll7bJHdlWb+mPdF7sCXKorOAsTzReRvkAo6vJvEb4dCj9/w
	TJR2mcmYIO5t4cYQ95qp6pO5PFFU3NF4AlgKo+0vsGXHRsG7xk2aEqk3+t/cnebSo+4e8AfmW4e
	mFIR4HF6ilfXXN1I=
X-Received: by 2002:a17:907:7b81:b0:c50:f0fe:438a with SMTP id a640c23a62f3a-c526218c8fcmr729547766b.8.1796655760058;
        Mon, 07 Dec 2026 07:02:40 -0800 (PST)
Message-ID: <5346e67a-b38c-49c2-8ae5-6e6790e30a0f@suse.com>
Date: Mon, 7 Dec 2026 16:02:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: add get_fpu() to FEMMS handling
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Content-Language: en-US
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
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
X-purgate-ID: tlsNG-c201ff/1796655761-F5CA82A1-DD5A9585/0/0
X-purgate-type: clean
X-purgate-size: 727
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Like all other SIMD insns being emulated, we of course need to invoke
get_fpu() in accordance with the extended states in use.

Fixes: 0ebd84d58860 ("x86emul: support 3DNow! insns")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
Sadly my get_fpu() related audit (when doing the VCVTPS2PH change) missed
this, as I looked only at all invoke_stub() use sites.

--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -3216,6 +3216,7 @@ x86_emulate(
 
     case X86EMUL_OPC(0x0f, 0x0e): /* femms */
         vcpu_must_have(3dnow);
+        get_fpu(X86EMUL_FPU_mmx);
         asm volatile ( "femms" );
         break;
 

