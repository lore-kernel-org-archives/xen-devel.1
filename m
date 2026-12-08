Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5004B606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LNkdxrz4
Received: from list by lists.xenproject.org with outflank-mailman.1518345.1707122 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauXu-0008Jr-Vt; Tue, 08 Dec 2026 12:43:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518345.1707122; Tue, 08 Dec 2026 12:43:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauXu-0008Jk-T7; Tue, 08 Dec 2026 12:43:50 +0000
Received: by outflank-mailman (input) for mailman id 1518345;
 Tue, 08 Dec 2026 12:43:50 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xauXu-0008Jc-BI
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 12:43:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xauXt-00DjgK-KL
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 13:43:49 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17fb7a-bab6-0a2a0a5309dd-0a2a4503d0ee-22
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 13:43:49 +0100
Received: from [209.85.128.54] (helo=mail-wm1-f54.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b17fb85-fae8-0a2a45030019-d1558036f116-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 13:43:49 +0100
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so46222145e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:43:49 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bb884fsm65015365e9.6.2026.12.08.04.43.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 04:43:48 -0800 (PST)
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
        d=suse.com; s=google; t=1796733829; x=1797338629; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qWmnBu5+hfHZgM2OJmXMam7SP6dJflqVQUibkaol8U=;
        b=LNkdxrz4oIs9fGpIqsjieuccNm6IMfSfOVzukPGLrBUpAiPFfumm0D6/hj5gYdPEtz
         PWJMgAfJFOjUTdyCT5B9+xHWOOrrQZ6/ohTUCR+507bycY7q2FnxQ6y6edDjvBnSaCUj
         6QXEAEwryYbPu6DOeG/KZJYy116yG205byTK+2BOcKFrziED2WgvzsjgIuWM9EIbVsZd
         4eZ4zWFHnHPW6vo/DgRg06TqgzJUGEDhcvRFamzOwYknWgROOgUESjPp1fNDH9+NmAUz
         jrM3oCnesn/4/5d09d4s6F//rmyCLtrksIORq0WY/TzzAbQC7y7SM97O4Z4f4HAjaonC
         RU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733829; x=1797338629;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qWmnBu5+hfHZgM2OJmXMam7SP6dJflqVQUibkaol8U=;
        b=nodwhqYfeh2Q2CH7jmIMqFX2mPH2Jsx3O+kH9TNMN3+qVS3F3yrGAzpE6+aiEOvUj4
         6YM/ymoQpPKbY+pk1zPWa+VUZWBHWqceZfD39QEBm/8wIx8RVskkZX/pTn9iLIN0bhRE
         kgwEy1Liy5VQpvQZRQ/t8GOshaD20aqLP/kQHtY5HyYNg0kOoUFxODTeJs3LR74uvbK3
         3TjHyJ76/5hQ2vJAxBce2R9rWbq3gR4KxlMspV67FwjbSU8zcnAVnRFt30v4bKty+5Dm
         as7CS3vB8LPRSwEnN3QMkhiSBklqtGFVKZ2HA/z5b6vL7urqUrGUi507PyrTVE6KdXPB
         mqgw==
X-Forwarded-Encrypted: i=1; AL+hErGH8hF97KBJlkkTVt3p8gihmNv7el0G7tGa5rvEhgYZkfM1yik59g9/jOpjAkepjOVbgFNyU3wqZUM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8TE0QiiT3nuXC5y1ezUD7umJzEGvJZ+I0sQ6jr+mB+qfjCFp9r
	I3jon9IIHplF2vsKiaaGOp6Kt92mgyjNf0PZJ19l/Xr6g4S4vvXgAxm2uQLvTGabwg==
X-Gm-Gg: AZFdTZcqnIGap9JfZIvc/2KwACHrvL0nCCJ21wpBt9diy9EQYqcfEld52+hQ1KunCtb
	0ZkzHmIYCRmSL+XOycGY3mKF9FdSP1zGO19mL0zap7/hnzTf68tzICMJoS8+czZ93j1mCswzN8Z
	hH5rYSa8JWzHgxyycOOcUstfB/n6znnDPgBExTLFpR8AauGX9Kf24+0hkyCwpMchQ/ErogLQa+M
	2W2E4st7NeLw0Mu3SQJZ5u3m+CaZdITv6OHYjYnSKcOqpi9zOqRWil4JhYZqVF+WDCQUImxrCDI
	OvYlOxD5uY46YBhsLLJHGnmeCiky/ft3Qr59ik3SOEgCR3rBNsFrk5mvP6TPsRSQtdzc8Mfld9d
	QBURtTCsV+eUBhxdVKAt7LG30xxpfqewKGtCSbXI7kEAJiW0DlfgjMJfpjD4Up1xuTz+U8P4+DY
	bm+AdeTaM1ZuVBl8qHOOtDCcD6KQ1WWC7/bj0kbvieHK+jpJlvXMmz9fRCCczul9bIx7B/wWmZA
	JxzWlpRKKdwUSQQ5IJuhtonIZgKAm8fETuH6Y6qYDr6fgu3ncrnvuQIkPlxpID3DFbDWxuf/NVF
	sjG4+9iQlOshhQAIAIpB+rAe9CUnODsVOwVH811wQyENzCzX3d5Nw7MeLbBGUtkx5BLE0BuJFKl
	i6/It382xBV1/p/VE
X-Received: by 2002:a05:600c:4f8c:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bbeb84cc4amr309084665e9.5.1796733828955;
        Tue, 08 Dec 2026 04:43:48 -0800 (PST)
Message-ID: <99f33c8c-7da5-4192-8825-c46d023a7a44@suse.com>
Date: Tue, 8 Dec 2026 13:43:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/shutdown: Move out of FRED mode for triple-fault
 reboot
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261208104958.1250888-1-andrew.cooper3@citrix.com>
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
In-Reply-To: <20261208104958.1250888-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1796733829-6E8CD4E9-44205FA3/0/0
X-purgate-type: clean
X-purgate-size: 738
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 11:49, Andrew Cooper wrote:
> This is ineffective when FRED is active.  In fact, FRED removes almost all
> source of faults other than bad pagetables.

Hmm, indeed, but ...

> @@ -603,6 +604,8 @@ void machine_restart(unsigned int delay_millisecs)
>              *((unsigned short *)__va(0x472)) = reboot_mode;
>              break;
>          case BOOT_TRIPLE:
> +            if ( opt_fred )
> +                wrmsrns(MSR_FRED_CONFIG, 0);
>              asm volatile ("lidt %0; int3" : : "m" (no_idt));
>              reboot_type = BOOT_KBD;
>              break;

... can you rely on opt_fred (alone) here? We may get here before its final
value was established; it may in particular still be -1.

Jan

