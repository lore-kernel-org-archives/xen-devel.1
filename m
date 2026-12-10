Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40B8606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZRRg2S/K
Received: from list by lists.xenproject.org with outflank-mailman.1521227.1708760 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbc9k-0000MH-1b; Thu, 10 Dec 2026 11:17:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521227.1708760; Thu, 10 Dec 2026 11:17:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbc9j-0000M9-Tn; Thu, 10 Dec 2026 11:17:47 +0000
Received: by outflank-mailman (input) for mailman id 1521227;
 Thu, 10 Dec 2026 11:17:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbc9i-0000M1-Hg
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:17:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbc9h-002thP-N1
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 12:17:45 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a8a59-bab6-0a2a0a5309dd-0a2a450bc6f2-2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 12:17:45 +0100
Received: from [209.85.128.45] (helo=mail-wm1-f45.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a8a59-b7e8-0a2a450b0019-d155802de14d-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 12:17:45 +0100
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso5840525e9.3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 03:17:45 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc22d52ecbsm16157255e9.3.2026.12.10.03.17.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 03:17:44 -0800 (PST)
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
        d=suse.com; s=google; t=1796901465; x=1797506265; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rbUXH4ExCSyCnE7K3sVbPMjVmcxBMq+DFMDlCJfoFE8=;
        b=ZRRg2S/KpxkCGcIJYxECoue9W/MyL05MIc3lDpkrXcseE97IKB99VzYVq8Tl3dkx2C
         alk4/o5R0pk5AHcjVPvmv69z8w5kLOtNPs+WtykwMhwFJMXZaYEqGjTqJEKO/8iEKmG1
         iFO+n7WYFMeuRM3FaMhoWA0aFVjgZLGLBhQ3W92HCqsPZIKVCXKMPDLQCPBJoSN2dJ6R
         B14LX5ASAdRbht7qX9VhsWKxMzEFb5aW5IaHjrsRPjLkcdvHxDo75so+tbjpEukLQes4
         kDcASHgucE1i2U/BqICvbPOP0ZiM1zgYwsWS/RD9JhSmgadz7tcCALIT22k393frKy31
         TlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901465; x=1797506265;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rbUXH4ExCSyCnE7K3sVbPMjVmcxBMq+DFMDlCJfoFE8=;
        b=VPZvXGciZioUU2nJggDL+WL+eiyRjdX9DzbAszDFNu46x++xp9KyGSu7FtpnyRwF73
         ZXZorZECGIJJt/hk73ytxgfjOAIXw46ICNdC7U9JxmMbXK5XFuXsaET1R6COgJ3EmDqy
         8Mwgf7jFnVJRaPykVmKRnufQUfJVkCWyrRn+UKtgybiyA0tFKCd29fcmWjRFzrhhJto7
         Fi1UqwoMIOLe7NfLSxuZEnvBRmMOgJIhTLEaM90LTmzbYFb3s4Sc51pSm2P4GoNfU62r
         8I+MCz3hcxPSwC+/eQiGbOIbHFH889vVjF/2Pyz7D1p7NozK3O3OFq8byaES7PmhVcwf
         qXXA==
X-Gm-Message-State: APuU4Z+tR3Ah0qxEkWv5nZwyO5UekaCYHWrURmQ1/rioaZUyCsWIjwlM
	XkXVsTBRLEHaU1+bNKEmbAXzXJcoRpCc8LjNnhTj4aiGPiyW0okcXUqpud5tTIr6XH02j6LRp9C
	4rWS3aA==
X-Gm-Gg: AZFdTZf6YEixZZpXscB+986QUOVsciQdR5a13ZV8XsQqG1TlFUZUK4EGJ7vLwKBf2iN
	zT0XQpNEaRCJPwOu9olbvIeXY5Xf+xXHW1QLAsD3Mv4brPjYqLknUTby27W3hDc1K0oHZE7TyTb
	Blsm4XZchfSpyvSlPvFxaPMBtaZpGmrlUlzCYGcni9SUhAIyxw/YwnuNB9NGvJHWNnXdxi1LRni
	/lije8IGAHNOFUMbbPYaESPSZnbuJJjJjk8Mo/3IGK6+zTZmEfDL3I9rLkzDlorbQFQ781NnL1h
	dGnwL2vlAEOybIIsWUSimB+gRQshD8njHAOLwqepXieEywZj7l+5TZJXcnpOcsLsrT91EI0NO3f
	G7VkequeIe64vL0EwkAQ2V+YKVdP6hqLUmoZOdfoFW9mDv15veRJZ4T+a2YxUELs3q+Jb2Y/IaN
	cjjXesHMyrTCPiOZiqdEyUHoP7hPFjjm+8QChhQ/VGUXZKotnWq83d/0Tqn1aSk/rNufwTykIbX
	GzZpBRTREebE0tRjfpQDog7xk+fUb7wUlrGw6aKOusr3zsM1qfMLVCJy7IY2SDJTKU2T3HN2wYt
	kxbYcuyaOy1oguAg7vslC5VQj+gWc+UD6aTR8yRwPnrRrooV4ZcoL7pnynPXtEuP98KD1EHx7bx
	ohmgTtaPnNx35jyND
X-Received: by 2002:a05:600c:502b:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc0ed4bdc7mr98032405e9.33.1796901465045;
        Thu, 10 Dec 2026 03:17:45 -0800 (PST)
Message-ID: <d3aea449-1ed5-4709-a021-722b28028900@suse.com>
Date: Thu, 10 Dec 2026 12:17:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: MOVNTI in 16-bit mode (take 2)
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
X-purgate-ID: tlsNG-42698a/1796901465-A9EC69EA-D8CDD2A3/0/0
X-purgate-type: clean
X-purgate-size: 930
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode") failed to
address the MOVNTI issue: Adjusting op_bytes has no (useful) effect (for
non-SIMD insns). It's dst.bytes which needs adjusting here.

Fixes: 372da9b41e0f ("x86: add movnti emulation")
Fixes: 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
OSS-Scanner-ID: ANT-2026-ZTAD0WWT
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -5378,8 +5378,8 @@ x86_emulate(
         /* Ignore the non-temporal hint for now. */
         generate_exception_if(ea.type != OP_MEM, X86_EXC_UD);
         vcpu_must_have(sse2);
-        if ( op_bytes == 2 )
-            op_bytes = 4;
+        if ( dst.bytes == 2 )
+            dst.bytes = 4;
         dst.val = *src.reg;
         sfence = true;
         break;

