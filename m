Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A807606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RO0NpbkT
Received: from list by lists.xenproject.org with outflank-mailman.1510683.1703369 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYmBa-0005Ss-MK; Wed, 02 Dec 2026 15:23:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510683.1703369; Wed, 02 Dec 2026 15:23:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYmBa-0005Sl-Jn; Wed, 02 Dec 2026 15:23:58 +0000
Received: by outflank-mailman (input) for mailman id 1510683;
 Wed, 02 Dec 2026 15:23:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYmBY-0005Sf-Lc
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:23:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYmBX-0095nM-EE
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 16:23:55 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b103802-e002-0a2a0a5209dd-0a2a45028310-32
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:23:55 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b10380b-4900-0a2a45020019-d155802be5b5-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 16:23:55 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso94875305e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:23:55 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865a2sm1158059295e9.3.2026.12.02.07.23.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 07:23:54 -0800 (PST)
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
        d=suse.com; s=google; t=1796225035; x=1796829835; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dj5tDTVwQrfi4H8jFP3FjGLkxD6pts/C2wygmmtcV2M=;
        b=RO0NpbkTzzeKbuUlOpoIbCEIIKePQt77aOOFGF3UvCUW8klMjq/G3UX4ee80ZN6n3P
         AQZXjV0l64/aBSojUQ+B+Mywo43cXGMOrGxgAe5Rl80tPFILav028BrIpuXtPzgRq2c+
         cSJhrfVux5CIqg1XGAXJrexMdIR5H+C8AxRApwGzF7mQJR5bvzfF4TYxz99wAfNhLE87
         gVGBu9QKWsrvliBE/VPxiORN4lxiPKKg2AcapHJcu/Ie9LU928f41xcBKhAJWLrBY2Oe
         qhnrFbGHzifAxdNGZXnwamkQDu5g/TWevyaLYsRI+R6Dee+LzcZoBp0vY7LxCspB9C2e
         ehVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225035; x=1796829835;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj5tDTVwQrfi4H8jFP3FjGLkxD6pts/C2wygmmtcV2M=;
        b=SnCWpH4UzP7qrWmxKJyFaAtGU03qAG6oN+oUNsptKYPMtX9mBB6wXSr0HT6UFSPfBN
         9eKsLP0MRedTSHo6CkBAl6uWDAt/pjLd39nRi85KNWynRAzAxzxyx7WA9F4wuJzub/8N
         EG6e7LYpvtXbJResykayqz1ISj1vvFilL7s0OmB0xnsS8zxEjrsk000KTSrE15GU6pzz
         jyG4mSXDopyPLB1x+OIJsKYv21RZPkIBS44t6kirhCxGJsFUvHpqiltSyQ/0BX3I+In7
         NByiuoQu57EEzFrknRPeSbI189ReAT79LE+KpGGzmXfCIypXrw2YQ1CNxaiGGOaVyT3X
         ThDA==
X-Forwarded-Encrypted: i=1; AL+hErFjllM/cLWYoC6i43hboHj1SprRy7M1WTGNaEONxCPN9753bSOyo211dpB9NhYmgwH+QZ9unBwGMJU=@lists.xenproject.org
X-Gm-Message-State: APuU4Z95RX0UObBu/FOqF0Bor6rEUy3OPjJh9bhwpsn90xgjOWDdCR+R
	GPpHky2i/h7OnPVGKTqzobm5ause6MiZiVWW9DFq4VEJzptrngs4LTUjK4+db1NmMA==
X-Gm-Gg: AZFdTZewgi9v3IvXEAi5mHM8v6RDW3Ap6pRbK58c8AzJ44Dr9lJXvzF0SdGs7JHFMuP
	Kv6KWTUab9VWCo+sf6cdVDpVwnL6bvja9+119w+G/EW+EJZEhPyiTkzdLV+g+XCCSXSfkHPxdF2
	oac30oZSUMF337waXkzYsrVqQHMplz6d6vt7BY3bmjQNgXgRhVV2BTA6giF5SG4kSkmZQ5jcbR9
	ud2fTMQa6pNe2Pj6WBW6rSTTj2QYPSncZpdr7QgeKf+pf3kLQpS2lzv2C5/Ts9cQUpKNzwB9OjD
	7LzdglgR6oYNfYJ1jH5Dan+LpGWHeroglt0uY8b3/J0hHR+eAwPCQyvb6KNQ79PxhoTkO2gDpTJ
	nHgQzmoEFnyMVcD0i3OrRVCbGQlLySbn5Nm0c7MmsOSl657n8gSwkHJ7IgYsXLxAev1PK0NRCH3
	TGziEjpXTTuwiwANaYW7VsyORp79qvEO9bW0Dn+f6ECUnvq+t0iyHFvTZikDGRGrIvgx0UjxObr
	QY+fYpQggSdNc5sLwfjf4TqYuuu97r2iC7PfEtuPSRxpMbXI+1AtdvhuTsf4e9T3l6N4xUjLOtF
	Ls/Q8bEw0lv6AkU6YrYc57oDEIcmeuVyM5uq6F+KSALjOSz5Ul/A+eprHtZauU6kOvyT78695mt
	+WLFmm+6uHqiVhTY=
X-Received: by 2002:a05:600c:c09b:b0:4bb:665f:7e52 with SMTP id 5b1f17b1804b1-4bb8880995dmr613614585e9.10.1796225034747;
        Wed, 02 Dec 2026 07:23:54 -0800 (PST)
Message-ID: <605a6497-b276-4381-9d0c-1c896a509ef7@suse.com>
Date: Wed, 2 Dec 2026 16:23:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/4] x86: extend mod_l*_entry() to optionally return
 the old PTE value
To: Kevin Lampis <kevin.lampis@citrix.com>
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org
References: <20261125185120.1766552-1-kevin.lampis@citrix.com>
 <20261125185120.1766552-2-kevin.lampis@citrix.com>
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
In-Reply-To: <20261125185120.1766552-2-kevin.lampis@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796225035-3218A6C6-34A6405F/0/0
X-purgate-type: clean
X-purgate-size: 1142
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25.11.2026 19:51, Kevin Lampis wrote:
> Calling mod_l*_entry() with a valid ol*e_out pointer will do atomic
> CMPXCHG to set the new pte value and return the old pte value through
> the ol*e_out pointer. If the ol*e_out pointer is NULL then old behavior
> is preserved.
> 
> Signed-off-by: Kevin Lampis <kevin.lampis@citrix.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

This looks largely okay to me now, but I can't put A-b or R-b right below my
own S-o-b. Just one small issue (can likely be taken care of while committing):

> @@ -105,14 +106,31 @@ static inline intpte_t update_intpte(intpte_t *p, intpte_t old, intpte_t new,
>      return old;
>  }
>  
> +#define UPDATE_ENTRY0(_t ,_p ,_o ,_n ,_m ,_v , fl)                  \
> +    (void)update_intpte(&_t ## e_get_intpte(*(_p)),                 \
> +                                  _t ## e_get_intpte(_o),           \
> +                                  _t ## e_get_intpte(_n),           \
> +                                  _m, _v, fl);

There should not be a semicolon here. Instead the whole expression wants
wrapping in parentheses.

Jan

