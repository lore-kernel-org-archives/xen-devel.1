Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2634606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eDRDoO2d
Received: from list by lists.xenproject.org with outflank-mailman.1508344.1701255 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJqj-0003MO-EZ; Tue, 01 Dec 2026 09:08:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508344.1701255; Tue, 01 Dec 2026 09:08:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJqj-0003MH-Bv; Tue, 01 Dec 2026 09:08:33 +0000
Received: by outflank-mailman (input) for mailman id 1508344;
 Tue, 01 Dec 2026 09:08:32 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYJqi-0003MA-Qg
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:08:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYJqi-008Pv9-2e
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:08:32 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e8e8f-bab6-0a2a0a5309dd-0a2a450ba1aa-2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:08:31 +0100
Received: from [209.85.128.50] (helo=mail-wm1-f50.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e8e8f-b7e8-0a2a450b0019-d1558032c5b2-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:08:31 +0100
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so94946075e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 01:08:31 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90655f5asm701884445e9.1.2026.12.01.01.08.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:08:31 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:Content-Language:References:Cc:To:From:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796116111; x=1796720911; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hnZgsmvJYcgf126aL3UMPip/GWZHHK6FNvqjyFY4+To=;
        b=eDRDoO2dkI4lqDa8zdvCnWkogj8M/SVyJBWEyaFt7DOfRtWWennYiEHqPRg3HIgfPn
         AUKE8nsOT5Sb+j2WOujhVwiLvzNONsxKEo2Tg5Hg9i1TsEJEC1pmHZbXKZroXIVzORBZ
         5c0EozpCxHsyxn1Y4b93zgDvNvJBW95/I37xbgQfP5ppGaZMYZ2ACkIN6aNoQ6jjim8O
         RLbJXXccJOvDGtTFGoA8w57OHS/z+/VlTMsplddkC/X6zQRkthVB7okrpkvFn7LnucH7
         tXnYyOaSvv8kIC9+u4Q+LHlkUNCMx8B8MyykdmjIiW9PNZzfgj0tjLVyNu7ystZWDLyx
         dFiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116111; x=1796720911;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hnZgsmvJYcgf126aL3UMPip/GWZHHK6FNvqjyFY4+To=;
        b=oO/xrivpcvf53Lmk5abY4g2HM3lLnV8sJzBDg/ijTZ0SkNzxmGbAglR+5IKUmZH9xH
         FgWhg4tntacgMbZ7WlJw4J/OSrf9jYKPfa75GkOwKUIroWXQy68ccNrcxBzcmRVOzMKk
         lNX0IsCin8vkvm4wVpWAsA0g2g0PzzLzvuhdBLyjrWtA3h+Hz+MEHjCFU4UtRClR6map
         XYtXfcPnMQGI2lBe6a1sQNOLa1AeiHjQH1EClxyDTYlTZIuJ8OGgpjWu5kJ1rGpIeCDx
         4xZ2SIt0rZDIn39xHcrVuJ/cDF1lQOG5DXM5Cif6NaoXgnV1kU4lqD/+qphNIuWZg/Fg
         UrWA==
X-Gm-Message-State: APuU4Z8/k+DdnUuoYIw4rOAvlNqL5Nwa87RKxDnJ+vBxsXfiLNskOsDb
	PPWhKL0MRXj7MZbj9B6xY8waToet4JpewaGdXP+fAQ+DP4Fx/Cgzx6Tln7vW4O+K2bzMED35XBK
	InIsrMA==
X-Gm-Gg: AZFdTZdvL4bYlT9lFJ8N9ppNuJTgk6fGVbCHxGEwtjRIGT7s8OS4cRBVVh72IaQ9Bm9
	4k+4kO4omwOqLSQef/HmtW0bqWgTLfH9g6VDEbOzMVyR+ZxIOyFVvXtDugawEm/O3XSswZ72eVF
	Z7AIA4HCW16+FcpSpOGP9NxqHC5r9rY1xGQY/hJnLNsCvV4nbxarigjhmX7W/XQAGBaquwCN/Dh
	E9Lz0shzahO+TzrzgReE/ENkuagx2xyA5o9sIQ5ysRViInT57sVJ6mJyKmnKQ1PaZGi9j/huQwC
	L8kcBi0rN08HIIQXRv23KkKnRYBKfQW8CN+GmALIwjuJVTI0jm4k4cGqDKQOPOQC6+r95rh+3Mv
	3ZKzUZVHuOQW7op1RZazL2tpLHW+8rRFHoOkyNbTmXHNDTpdpyvoSAMfJTfdgzqldRa3cAhiZqM
	IRffHHeCwwc2o/YN+nzJkOR1O2v0AvCnG2wdgiYfzElpNqauFhn/iUjZCGDdnDFtHq4WK7diqjq
	KtxKQZduLLUCuiyXxa8w2gA0rRY1jQIPLgxQPKekSYNNAJa3T5bwyRWbNasHla0IpDXdkO7n9d5
	bfUzRn1W/zFjgNwlal4aSu22nDF7nc7gqhlZYQiYqCl/ZcHbX6+OskkcrP6VjQT0k+RaXud1/E5
	PuRV2sdjv+4f6j74=
X-Received: by 2002:a05:600c:4fc1:b0:4bb:53e4:a7cc with SMTP id 5b1f17b1804b1-4bb88820741mr778669265e9.30.1796116111422;
        Tue, 01 Dec 2026 01:08:31 -0800 (PST)
Message-ID: <1d20644d-c898-418d-a72c-e983dcde5d31@suse.com>
Date: Tue, 1 Dec 2026 10:08:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xmalloc: correct _xrealloc() for large or changing
 alignment
From: Jan Beulich <jbeulich@suse.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <98b59682-fb65-4403-9f67-45404d898550@suse.com>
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
In-Reply-To: <98b59682-fb65-4403-9f67-45404d898550@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796116111-A98C19EA-56AE0AC0/0/0
X-purgate-type: clean
X-purgate-size: 479
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25.11.2026 09:35, Jan Beulich wrote:
> @@ -730,3 +737,73 @@ void xfree(void *p)
>  
>      xmem_pool_free(p, xenpool);
>  }
> +
> +#ifdef CONFIG_SELF_TESTS
> +
> +#include <xen/init.h>

PPC also needs xen/errno.h here, to allow ...

> +static int cf_check __init selftest(void)
> +{
> +    unsigned char *ptr = _xmalloc(1, 1), *new;
> +    unsigned long align;
> +
> +    if ( !ptr )
> +        return -ENOMEM;

... this to compile. Fixed locally.

Jan

