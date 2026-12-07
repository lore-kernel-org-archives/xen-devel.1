Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF8A606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KZz91Yzf
Received: from list by lists.xenproject.org with outflank-mailman.1517395.1706215 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXOC-0006L5-K5; Mon, 07 Dec 2026 12:00:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517395.1706215; Mon, 07 Dec 2026 12:00:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXOC-0006Ky-Go; Mon, 07 Dec 2026 12:00:16 +0000
Received: by outflank-mailman (input) for mailman id 1517395;
 Mon, 07 Dec 2026 12:00:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaXOB-0006Kq-MN
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:00:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaXOA-008nQX-Ew
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 13:00:14 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b169fc8-bab6-0a2a0a5309dd-0a2a4504e88c-36
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 13:00:14 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b169fce-b57f-0a2a45040019-d155802abd81-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 13:00:14 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so21883755e9.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 04:00:14 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeeef5176sm270472345e9.0.2026.12.07.04.00.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 04:00:13 -0800 (PST)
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
        d=suse.com; s=google; t=1796644814; x=1797249614; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1l2tqCtcQRCMXo1EQdKXgbdLfHe9vWlJVwGl0Hx/HQI=;
        b=KZz91YzfDwRDPLdueIkyN6UPsT1G6gCpTzK6MES9k7d85T8k7wOrOvqhzVe2pPxfLw
         CNVpxhZ/W5BGYJz+2MRJ51QkZePMinzzsdHk7P7R4tPkJlAW9uDmcyyrO+NRC/y2n0N0
         s2m6taqIsirK87IP+LlgGvGDIOK9dEDlzWnJTdRKtiOPj8JwZNX9VxoffO0W21Q6tKJa
         daG4sAIHThOfsU0ESx74Mc4h3KgMtw25XMmamYNdpyvwfrF7UPwMk8zAAsosBcbvCoWw
         v0SgIC9nHEgdShiRndVaRIctkRBt6+UBl7FbjVnwXl4mPuqgWhxN4KMf5WeBebFzDuxA
         vaHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644814; x=1797249614;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1l2tqCtcQRCMXo1EQdKXgbdLfHe9vWlJVwGl0Hx/HQI=;
        b=QT6j7XIZCGEAOrMQNavHcCvInASCfAr7xJ4/nsoiOFIGjDBXKx374vGvxZ1PYMB+ft
         saaj9xFY0ZshSr1i4PWNgjoxQKD79h/MMV/J276NuaiJxd0XW/wvzFPyRXDIYB4OUWnb
         fdJ1FIaaerg3I9LIqhnO9HvRyWCyJsXywggP25KpglZkY8XXJLKuNd+nyriGxLOrsEvg
         L59XI3+Y7cJKr+YzWlFGWpcZqnjxdy3pR66tXO+6VvVotkdTZoxkGR7magt5E8DnPfti
         LH5MFDtYy6S+r5801+TAO7KVDVTPo/3Z6igxeaYTTmpswsp6YPmaaRbF1LiAAnhQ+tBz
         DcLw==
X-Forwarded-Encrypted: i=1; AL+hErFQ/KaNz3kujcVTBkU+Efzqs/GXUc0IHlfS1TJXzkHbsQNpVR1SRe8cmLC8IPTYHAxS4vM4CFdMPLM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/8uv7B+/akuTrqA6dj4l/a2f7sefQ7pW1F9Ae8ThtL9/+9szdP
	js32JznIO+kjHYon9vGLkxdb9TfuAQEj6HzWX4jDAeldBmtkLevgCRqxHZXxZAiFJA==
X-Gm-Gg: AZFdTZf8Az3OREzopwEesyd0gPhpp+1iSatqH4dixD23MNn5jbdWHR+vRN4d5AR/7z1
	cPOurhxhen9Bu/N3J8jb53+aKqwq4jZ5bjB8QDugJMRbuJLQa3GhJn5xFhLtpVqEOFLzAtpUdg8
	K8ExSueqMNUEvG/LJvgAlofhpTZzUkg7Rbl/VxqPdorc12z1oUoJH1NdYVzPaxcmxbSzhMQg/2u
	EBw2FCx0Ls1csQpSAZiWmSnwFGPtcQ0C2c5a0D/VdSl/Ph7iE8t1qYWcD3b0e9V0eoxKZAstcL9
	5xVrEA1Q6550h3Gaj8n55S5BUxikeVqThhbRpPw+IlBiGEuzUZgEMobqvdqvXKfErlH6F7fbTNw
	WS8NnQkthwkcpJhu+q6+dMnteOrBVoeeo3q+DCBCAzbWGywpYu4CWJZVNWI/uycad0LhaoUNDzz
	4YTV9Ara6BuESjdwoM2+cVbaZnBGzftYndGcHRQrJXGkYScV/KS6MPjiaqahN1pI8cL2GuIe0+2
	QJwguZr86qnxTFwGz1MrVTGLBw39RYNdPdFvvJBeAK+R+LkXwPcnI42ENkdfGjTaoWiBGTuxyaw
	AGNNO4u1E84OCqr/3FeDFI+s+9FfP4PzsHVRL6ZurmVz1P5ttsbocRLNETjejJIxq3dbx7c0lcN
	Q9kKyLLqwhCWqUpuKcQ==
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bbeb8bd834mr209412515e9.5.1796644813378;
        Mon, 07 Dec 2026 04:00:13 -0800 (PST)
Message-ID: <01671974-912e-42f9-a9e3-39ec22fa7a2d@suse.com>
Date: Mon, 7 Dec 2026 13:00:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] xen: compare addresses as integers in is_kernel*()
 macros
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall
 <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <b272dd923ebcad6576bc92ba5dd08cfcc1c24eea.1796643354.git.dmytro_prokopchuk1@epam.com>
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
In-Reply-To: <b272dd923ebcad6576bc92ba5dd08cfcc1c24eea.1796643354.git.dmytro_prokopchuk1@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1796644814-583C0B50-9B37BDB2/0/0
X-purgate-type: clean
X-purgate-size: 3244
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07.12.2026 12:39, Dmytro Prokopchuk1 wrote:
> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
> not be applied to objects of pointer type except where they point into
> the same object".
> 
> The is_kernel(), is_kernel_text(), is_kernel_rodata() and
> is_kernel_inittext() macros check whether an arbitrary address lies
> within a section of the Xen image by comparing it against linker-defined
> section boundaries. As the address doesn't necessarily point into the
> same object as these symbols, the comparison of pointers isn't
> guaranteed to have defined behaviour.
> 
> Do the comparisons on unsigned long instead, relying on the conversion
> of a pointer to unsigned long not losing information. This addresses
> the violation of the rule at its root, rather than deviating it.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

Reviewed-by: Jan Beulich <jbeulich@suse.com>

I wonder though:

> --- a/xen/include/xen/kernel.h
> +++ b/xen/include/xen/kernel.h
> @@ -42,30 +42,30 @@
>  
>  /* SAF-0-safe */
>  extern char _start[], _end[];
> -#define is_kernel(p) ({                         \
> -    char *__p = (char *)(unsigned long)(p);     \
> -    (__p >= _start) && (__p < _end);            \
> +#define is_kernel(p) ({                                            \
> +    unsigned long __p = (unsigned long)(p);                        \
> +    (__p >= (unsigned long)_start) && (__p < (unsigned long)_end); \
>  })
>  
>  /* SAF-0-safe */
>  extern char _stext[], _etext[];
> -#define is_kernel_text(p) ({                    \
> -    char *__p = (char *)(unsigned long)(p);     \
> -    (__p >= _stext) && (__p < _etext);          \
> +#define is_kernel_text(p) ({                                         \
> +    unsigned long __p = (unsigned long)(p);                          \
> +    (__p >= (unsigned long)_stext) && (__p < (unsigned long)_etext); \
>  })
>  
>  /* SAF-0-safe */
>  extern const char _srodata[], _erodata[];
> -#define is_kernel_rodata(p) ({                  \
> -    const char *__p = (const char *)(unsigned long)(p);     \
> -    (__p >= _srodata) && (__p < _erodata);      \
> +#define is_kernel_rodata(p) ({                                           \
> +    unsigned long __p = (unsigned long)(p);                              \
> +    (__p >= (unsigned long)_srodata) && (__p < (unsigned long)_erodata); \
>  })
>  
>  /* SAF-0-safe */
>  extern char _sinittext[], _einittext[];
> -#define is_kernel_inittext(p) ({                \
> -    char *__p = (char *)(unsigned long)(p);     \
> -    (__p >= _sinittext) && (__p < _einittext);  \
> +#define is_kernel_inittext(p) ({                                             \
> +    unsigned long __p = (unsigned long)(p);                                  \
> +    (__p >= (unsigned long)_sinittext) && (__p < (unsigned long)_einittext); \
>  })
>  
>  extern enum system_state {

Since the macros need touching in full anyway, wouldn't this be a good
opportunity to also do away with the leading underscores, which are in
conflict with rule 21.2? (If there was agreement, I could certainly
s/__p/p_/ or some such while committing.)

Jan

