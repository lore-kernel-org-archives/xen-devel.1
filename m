Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CCF606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=X82Zb/6M
Received: from list by lists.xenproject.org with outflank-mailman.1511766.1704156 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1sG-0004Xx-5E; Thu, 03 Dec 2026 08:09:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511766.1704156; Thu, 03 Dec 2026 08:09:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1sG-0004Xq-1W; Thu, 03 Dec 2026 08:09:04 +0000
Received: by outflank-mailman (input) for mailman id 1511766;
 Thu, 03 Dec 2026 08:09:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ1sF-0004Xi-Ed
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:09:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1sE-00BAWP-RD
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:09:02 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b112399-8faa-0a2a0a5109dd-0a2a4507dff2-12
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:09:02 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11239e-b4ea-0a2a45070019-d155802ec107-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:09:02 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso71396365e9.3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 00:09:02 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88f148aasm470497555e9.0.2026.12.03.00.09.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:09:01 -0800 (PST)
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
        d=suse.com; s=google; t=1796285342; x=1796890142; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBpy/WSeOVjwWed1an0WWRCGKA4XWoz7T4gsVYLjHH8=;
        b=X82Zb/6MPtNJhBWydHa18X/XOAT34kVNfOuYhD3TE9Sjl6fX7jh/4oYjuW5XaC99DA
         vhREO9vF5KA0NXE2WttSCxGCw6rg7sa1p508O/C2BL+ponoqbsOMzHENa6nXwrmFcWob
         +J7gUiUodjUGPgLy4KgWiH1wkgpYilDa+ehW5Ydx+3hzgy/h63D9q1y4HdINeCDW1SVJ
         +y4rSan2QoBvAKdMPrR/2tfkIxF3n1iEBvA2hBwg4FYliztAcyITBQFPQpfpfZihemhO
         l6J6iBlTVC4g/Ii0/LqKH2oXKUCLvzUhGscHT6iAfeyu4vUfNQmBtacTygOEquyRUUvw
         xPTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285342; x=1796890142;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBpy/WSeOVjwWed1an0WWRCGKA4XWoz7T4gsVYLjHH8=;
        b=VhrEsfcFMPD2XsAo26quyF28O4/oq8yajYWYZ5C70NiE0tBriRJXf/iWs0vOOPcazp
         8QwO7RBsWaZlWGgnYRqKIZ5DjBNy2zz2jqUwXB3jxdh8c/sGU4X2FjBkLRic16R28bdv
         kt7UJwql3zZDJbB2PFo9konmTWk5qv0SsJnxUHRpvEejJpsmJzm25Oz+2hoavePFgLbT
         pYEIyJqWEZ9VTGSm4ohJJWxQULrBFj26B+Vied8ubDQ8yF3eiGejLPDWW0VKXKPKbHcD
         s7mAFh5fFwba5ja4QZNRYeQiP2GizTVNTXYCCtSEDa4AQuKcM27LUCYegNG+4SY5AO/0
         sKNw==
X-Forwarded-Encrypted: i=1; AL+hErGXPYnNInOTfPfNfNo/zIN9LWWzIeGTzuz7dZrSqih6eY+WsoRTMaYm3qLWphO43RTPK6OdyjVGpB8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z//zxjyu+y/EgOklEZqHRw3DTw7wGG+z2Vn2M8zDFXWY0jAaatn
	hVvtaG+eJU50v7OAHzRgRX9Y9nSTdPTV1MGZvFn/NBJxJ9n8WC0jYOYZosQOZK5LuA==
X-Gm-Gg: AZFdTZfgl8jhVQvc+i4bRLOKOFwH9VyLUMM+nvQub2nyBr3lDUeMmbv7FGfww+Rkmi5
	GD/v2TzTyfIWV1ePV6aSKy9Iu43zwNK7+I5y+XXZ9Jg6otjUGgaA8heP8ChrhrJxwsc1RPJkHUp
	8bkjhXoSB0LWANIPAiJw4V23f2QrAERVniOihmJgGPMYcBeE5/2mEebAMVzKmDGjTQ4UwxWicO4
	jZE4jhQUh1qvqfsBeQ4IqWavPtiPwwYT3Y8JY7dDJ+j2YLNptIBurdyhceYjgPwvsIQbO63vTnE
	i7QsAHmnqs/XgENPQzyoACMHx8xcifl6Edd+eynx81IJySBeNeWPweDGJnPOJl4cum8k+dxwqY3
	aebmKDhWxhbfRi6Lj7TcJJ/0QB5qj2/9LsRs18oNsKUKltZcl+LgMdmMMABSOJVgPiqF0a4C4b3
	Zgw3QbRHkbwb5B9BsYVp2Fm4+w+D3ykUbWAuIJpso1oAQmioKOfvY0FwjuyGYHTmOMY69VZdZBv
	fMb/BKKE6oJsFe2/Dqifvzr5oI81fDgBJnK1jfAdBHm9he1FBiXSzwFPIkfEdJ0ATisvtMezl2e
	9MXhNqJnBppHxKWFGJg2RU8K6ZRLFClon0j82B+oBLfQFbhESfwMmUhxgR4y9IYNyZNFKs+sKDR
	G9UyZ19KdTLXV03A=
X-Received: by 2002:a05:600c:8b85:b0:4bb:d8f0:2090 with SMTP id 5b1f17b1804b1-4bbd8f021demr72432625e9.16.1796285342158;
        Thu, 03 Dec 2026 00:09:02 -0800 (PST)
Message-ID: <0cd6f49c-3c26-4043-9596-006b4bc0a2c3@suse.com>
Date: Thu, 3 Dec 2026 09:09:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/shim: Make PV_SHIM depend on CPU_ONLINE_OFFLINE
To: Michal Orzel <michal.orzel@amd.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <20261203073632.84097-1-michal.orzel@amd.com>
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
In-Reply-To: <20261203073632.84097-1-michal.orzel@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796285342-344CBAE4-FA7403CB/0/0
X-purgate-type: clean
X-purgate-size: 1022
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 08:36, Michal Orzel wrote:
> PV shim calls cpu_up_helper() and cpu_down_helper() from
> pv_shim_cpu_{up,down}(). Since commit e8b34da6a098 ("Kconfig: Make cpu
> hotplug configurable"), these helpers are only built with
> CONFIG_CPU_ONLINE_OFFLINE. With this option disabled and PV_SHIM enabled
> the build fails at link time:
> 
>   shim.c:866: undefined reference to `cpu_up_helper'
>   shim.c:899: undefined reference to `cpu_down_helper'
> 
> Make PV_SHIM depend on CPU_ONLINE_OFFLINE.
> 
> Fixes: e8b34da6a098 ("Kconfig: Make cpu hotplug configurable")
> Signed-off-by: Michal Orzel <michal.orzel@amd.com>

I was tempted to give this an ack right away, but then I wondered:

> --- a/xen/arch/x86/Kconfig
> +++ b/xen/arch/x86/Kconfig
> @@ -291,7 +291,7 @@ config PVH_GUEST
>  config PV_SHIM
>  	def_bool y
>  	prompt "PV Shim"
> -	depends on PV && XEN_GUEST
> +	depends on PV && XEN_GUEST && CPU_ONLINE_OFFLINE

Might this not better be a select in this particular case?

Jan

