Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C84606A69A
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LRfe+cUY
Received: from list by lists.xenproject.org with outflank-mailman.1531561.1714034 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdON2-0006gq-FU; Tue, 15 Dec 2026 08:58:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531561.1714034; Tue, 15 Dec 2026 08:58:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdON2-0006gh-C4; Tue, 15 Dec 2026 08:58:52 +0000
Received: by outflank-mailman (input) for mailman id 1531561;
 Tue, 15 Dec 2026 08:58:51 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xdON1-0006gV-H3
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:58:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdON0-00HNpT-PL
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:58:50 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b210144-bab6-0a2a0a5309dd-0a2a450bd35e-34
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:58:50 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b21014a-b7e8-0a2a450b0019-d155dd32ed00-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:58:50 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so408138f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:58:50 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f2957e8sm2797754f8f.55.2026.12.15.00.58.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 00:58:49 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797325130; x=1797929930; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o48aW34T9sILr8XUXceiXC+5T0MNqrLYpwl4RPC+22w=;
        b=LRfe+cUYLyCy6dCPfYGAg0b6B53NqqiyY/Xjw8s7EoRwX+JD40NqMd4HX16HoCw4Jf
         IiZOkXitMEU+1qVmgGnxEJzYNLwuFZI8+Zqs5E/SH66SuG0GsixBlLDuDJcE3vX4XXWh
         qdV2za0hP4TpnlW+NPy/JTRLYBscXF4u85Z9Les6oFCVOG9i2YRofl3TKkkZTjSYV1CK
         sgpJTkvgjtGSK56p8FaZp/r/Y8yRlACp4FKlfpJikR6ZnzRY0jAgLf6x60K5sCCpHtRw
         ddp1qDlxN/wCPASsiCRmW9GXyEnvtp/GmD5SrHrVfL0AYjYHCwwdjJcvR40HrUq+wQh4
         JW6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325130; x=1797929930;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o48aW34T9sILr8XUXceiXC+5T0MNqrLYpwl4RPC+22w=;
        b=yu8+4pOg823KNSNGdq/8XPN6I56Gh3c4Abfm0Baw8fUnRXxZOrtGB1z1glC8xvT/Zr
         QOtjWOOxJUGOPpgd+cgsRlVxW6dar0TGpmU7qoP/uFf54DYE572isKkq4BQMrjLuWQf7
         qilW9/3tYlSeAihZss77zYdeKZjW3lK0vSsjqiKZpuq3RjlkJBxo4aeiDvDI0ENQ02TD
         rC+LRfBEcq4vFaM/wLlUMyDZuwxPUfyK/iWQOl6DV9ZEFg5D+dppc+jtrGfpUfPDimeY
         Qs+RESRWxzdLW1/HOMXlgkLqzOcOu5UWINhzswZuR9Da70R+t74WUCe1eIP2+4T9h48N
         QdWw==
X-Forwarded-Encrypted: i=1; AL+hErFQsM4Sy55ehQIYSAkCCjxDtY6v59BQmQuLFMwSKzwsNpwkp2ykhnDIs2xfoiELAJ82E6JffAvmwEs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHFS7RLS9UKiY/7nQ9q6TnB7DZZ/rIHNRpUP9eH5q4RNUiwAoWi
	ekc4TfAerVmodt9xbChox8NLxo5UuzHJjtKF/f9ztKKJO/d4e6BbmeuJ4gDeNN2zGg==
X-Gm-Gg: AZFdTZfsCPRnrTdht2Xt94aYHsep0xwnvA/Hf6nWWPDIG/R+SfsPsNeo2Tv0caiYMtZ
	5JkDZF5ZYd71f4vNY8unZT4WTv3ecXIRmb0d0dMPTJNU06nyri5J8FPFmQ2fb1Js/5Q+kOcqsrK
	d6qKj1uJsIkrKUDMmxbofHTylASjwK26wd1txcNDvfmjsfCFYea5kkhSL6OaXVHK3jvrJgl0sCG
	Cd7Yi/jxy3QRIQsjQ1+m7/IjPu5yEte6V3HWukKwXlYChRKz4tMbAo3fio/SvV5qESX7/5LQuSt
	u5u+9XL5n05urQQ41SGKCwOMRjkXo6cgPSg5OcbF60fm3A/v4KPbxfX4lcgx/bbV3lkRHr06bZN
	LDBxncMPKBP0d1VawKk9R+0/1AWwSPFOsFxafK2xoyE0zc47qd1Fvq+Sjlec2XSLDJAuiCIffHj
	XLsKJ1HBtpQ17UxXySdU7AuUrRqdMyfb80Z5Sv+mYa2HGcV2ksv/vAPJtRBxxZNeooJ267oqqFR
	+p077+//eViaFh9uMUEJfTvC2XBukwGg6X7xHRwS5UFHFI3ZZhnKYB+l0VH5Tl93n1vqaE5hlno
	+Snuq0mltkUnznxFJp6+/41AntbLm6N25P7W6/MqmZYiy4ERQ7EYDmk+D0ezYOoFJd2gwabWjk7
	WdP3m9PqSXqUrp0k2
X-Received: by 2002:adf:e006:0:20b0:4e4:203:5ab2 with SMTP id ffacd0b85a97d-4e55aca4e03mr11163278f8f.51.1797325130064;
        Tue, 15 Dec 2026 00:58:50 -0800 (PST)
Message-ID: <ebfdf715-89e9-443b-90f5-792f8481f4bc@suse.com>
Date: Tue, 15 Dec 2026 09:58:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: Teddy Astie <teddy.astie@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>, xen-devel@lists.xenproject.org
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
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
In-Reply-To: <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1797325130-A98C19EA-4598A15D/0/0
X-purgate-type: clean
X-purgate-size: 1367
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 16:51, Teddy Astie wrote:
> --- a/xen/arch/x86/i387.c
> +++ b/xen/arch/x86/i387.c
> @@ -27,11 +27,13 @@ static inline void fpu_xrstor(struct vcpu *v, uint64_t mask)
>      /*
>       * XCR0 normally represents what guest OS set. In case of Xen itself,
>       * we set the accumulated feature mask before doing save/restore.
> +     * x87 and SSE state are always handled: the guest can use them
> +     * whatever its own XCR0 says.
>       */
>      ok = set_xcr0(v->arch.xcr0_accum | XSTATE_FP_SSE);
>      ASSERT(ok);
>      xrstor(v, mask);
> -    ok = set_xcr0(v->arch.xcr0 ?: XSTATE_FP_SSE);
> +    ok = set_xcr0(vcpu_xcr0(v));
>      ASSERT(ok);
>  }
>  
> @@ -116,11 +118,13 @@ static inline void fpu_xsave(struct vcpu *v)
>      /*
>       * XCR0 normally represents what guest OS set. In case of Xen itself,
>       * we set the accumulated feature mask before doing save/restore.
> +     * x87 and SSE state are always handled: the guest can use them
> +     * whatever its own XCR0 says.
>       */
>      ok = set_xcr0(v->arch.xcr0_accum | XSTATE_FP_SSE);
>      ASSERT(ok);
>      xsave(v, XSTATE_ALL);
> -    ok = set_xcr0(v->arch.xcr0 ?: XSTATE_FP_SSE);
> +    ok = set_xcr0(vcpu_xcr0(v));
>      ASSERT(ok);
>  }

Aren't you ending up running an XSAVE-unaware guest with SSE disabled this way?

Jan

