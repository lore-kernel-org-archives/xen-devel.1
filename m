Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5382E606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XcCdS+n1
Received: from list by lists.xenproject.org with outflank-mailman.1519490.1707854 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbI3w-000051-71; Wed, 09 Dec 2026 13:50:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519490.1707854; Wed, 09 Dec 2026 13:50:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbI3w-00004t-3g; Wed, 09 Dec 2026 13:50:28 +0000
Received: by outflank-mailman (input) for mailman id 1519490;
 Wed, 09 Dec 2026 13:50:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbI3v-0008WT-Ha
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:50:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbI3u-00Fgzx-Il
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:50:26 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195c9d-8faa-0a2a0a5109dd-0a2a45028eb6-12
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:50:26 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195ca2-4900-0a2a45020019-d155802ad839-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:50:26 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so6329565e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 05:50:26 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298aa84fsm6399444f8f.45.2026.12.09.05.50.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 05:50:25 -0800 (PST)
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
        d=suse.com; s=google; t=1796824226; x=1797429026; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zew6wP3QiM4sW/0o+0jH+yFHCh0ESMi8Sy2H9Ls4PU=;
        b=XcCdS+n1C3dRvmyfgbflioljRyCxYfqlWvwlmi42AqLaGutsRRMz9oyC0mD56YGVi/
         WzYKoTd/wOrN+A8Wa6/PB81DBuYZWDGDlx+mkr4t1ui2nCYW8Unx8xmXcQ9vhq2XvriL
         q25mU7p31XFscel/3ICp5uGY/LF33krD0SAjED5InyuzvLAJkPpiJiRo+fnBQ/659kLG
         MncMZwsoOVTK29jFF1fc8m21j68+Tqt5aqkfHS00NSkDniD/F4LaxuwL9n//bHCvqV3x
         iEzue75dmjPJcevMsFOBAPq5wYw8MfiU4jHOJEYBCOfj25i0ZfY7Gdb6hwkkGkrKS3Ym
         7umA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824226; x=1797429026;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zew6wP3QiM4sW/0o+0jH+yFHCh0ESMi8Sy2H9Ls4PU=;
        b=WMRNeoaujqo4074aSm7oT5qh9BlNLkbKfZtMyUoNYwNYeUHv4d4XeXgGzUiic78BHU
         89ol3XfPmmTRnIigjU/lw9tqkdEPcReqhw1BwVB257U38ZOkPyyc0EjprK1Ng8uDwTkt
         oLMp/r0da+KkQJqnMZraR00yNlFd2TBbln3sbhN8IGJayn0owb7M93JvMYyPrujirMto
         xtSaZf2NYhiO7rNhjYANgwQyFMcbFO7fvXNU7yAYH6wxQ6we9u7aw9HxdpQo57JqEWsX
         xbfWYcJL10PmdOxx2L1YcKLq/wfDsru+wzYMHAvHOrO6tCrOr2+dB2fbpqtDAyKmRaUC
         EfKw==
X-Forwarded-Encrypted: i=1; AL+hErEYhSuqgGLWauspibhMGNjbT1zGroCtedWsfCUKb3ZKgGx3eJQLK9XQO4GYZDX92xJHJLSQqMqqGzE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/DaTzE8CASbqHIUs3EgMgp8cAtq3h0Z9RPopYZOLXXXRwKDFsP
	jKJLpho32zsE5G46jHg2+DPRWNM5UUHFET2cSAHOdOZSJDy48mMmxCM2XcEH/a56Rg==
X-Gm-Gg: AZFdTZfotNs7SLQo8GU6k/mndIRVB2x4QvBqWAv5ZjNiNOKRDxDqclrUhnp1XS0fR9n
	VmfhVQjoPEavo1mFM/LPvBT72lqulg5aCExiPWNIZDVTNHhMAwYyuk2lFyuO9zivxVhnEuS/Drb
	hVcxFYw9NBrMos8fd/CVnBqrshYvg9bgNVOEHq/SU2ACtM8MB02nuI4VLOZ4AWyUkpjLYAm2Sqw
	7YlIcoIAilhuLTNiRTyW+obAcFg459Ymi9xYTmDxQBvY1sQXqYCDcdJknjXj4fq5BBnGEJEIHy7
	t6k6pBMyzVO49+CS4CtxnB9BoLRzYNA4kk91BICzj4sb4jW5JdsMy1yoiwjGR11C/KMdKGVcn/n
	9Uz3yJDAyotvBpTGwW8pEP/HMpbubY3KA2OPBGh/hgawepLKHDIAF29PxGxeHc/bvsymSUcx//g
	1HLHFjX5TVz1KvFEcmaViKShH8Iycj9eBAoqhFu+/VuWEgnjg8RIU4KQDvlaoMmBTHdHAMHBUOW
	ChNy30rOPy4qIZ/ewWydAalv+5SXWuuT6VroAng6nMcmth2c1jtVx1IoZYfSkVG0eOhjr0guJY7
	m1EhHVy4QtIDZ36yy0il/vRVORkaKJ0l2Ku9C7zgkWORvMaPmpUEYeCSQTK8X4bAgtbQsQCRL0x
	B/TWNQesHYD60n2pf
X-Received: by 2002:a05:600c:a46:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bc0ed2911amr54372035e9.21.1796824225738;
        Wed, 09 Dec 2026 05:50:25 -0800 (PST)
Message-ID: <01fdc31a-81ca-4746-9aa9-a82f3d19768c@suse.com>
Date: Wed, 9 Dec 2026 14:50:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] xen/domain: fix domain_pause() and
 domain_unpause()
To: Juergen Gross <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261204071523.369318-1-jgross@suse.com>
 <20261204071523.369318-2-jgross@suse.com>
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
In-Reply-To: <20261204071523.369318-2-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796824226-33B9F6C6-E256AE83/0/0
X-purgate-type: clean
X-purgate-size: 2754
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 08:15, Juergen Gross wrote:
> Calls of domain_pause() can be nested. So there should be no action
> other than handling the paused counter if a nested call is detected.
> 
> Especially calling arch_domain_unpause() unconditionally in
> domain_unpause() is wrong, but the arch_domain_pause() call in
> domain_pause() can be skipped, too, if the domain was paused already.
> 
> This requires to drop the scheme of the pause counter being modified
> just via atomic updates, as the calling of the arch_domain_[un]pause()
> functions needs to be guarded against races, too.
> 
> Introduce a pause_lock instead, which is being held across the update
> of the pause counter AND the potential call of arch_domain_[un]pause().
> While there might still be races with concurrent pause/unpause calls,
> the vcpu_sleep() and vcpu_wake() calls can happen outside the lock, as
> especially vcpu_wake() is looking at the pause count, too.

I'm struggling with this last sentence, not the least because I can't
spot any use of ->pause_count in vcpu_wake().

> @@ -1624,17 +1625,25 @@ int vcpu_unpause_by_systemcontroller(struct vcpu *v)
>  static void _domain_pause(struct domain *d, bool sync)
>  {
>      struct vcpu *v;
> +    bool pause;
>  
> +    spin_lock(&d->pause_lock);
> +
> +    pause = !atomic_read(&d->pause_count);
>      atomic_inc(&d->pause_count);
> +    if ( pause )
> +        arch_domain_pause(d);

Why / how is it safe to pull this call ahead of the pausing of the vCPU-s?
The freezing done in Viridian code needs to happen after vCPU-s were paused,
aiui.

> -    for_each_vcpu ( d, v )
> -        vcpu_sleep_nosync(v);
> +    spin_unlock(&d->pause_lock);
> +
> +    if ( pause )
> +        for_each_vcpu ( d, v )
> +            vcpu_sleep_nosync(v);
>  
> +    /* Wait might be needed even if already paused, could have been nosync. */
>      if ( sync )
>          for_each_vcpu ( d, v )
>              vcpu_wait_sleep(v);

A badly behaving toolstack can try to race an unpause with a pause it did
also issue. Since both _domain_pause_by_systemcontroller() and
domain_unpause_by_systemcontroller() handle ->controller_pause_count ahead
of their calls to _domain_pause() / domain_unpause(), that also isn't
prevented there. Hence I'm not quite sure if dropping the lock early is
actually correct.

> @@ -1651,10 +1660,19 @@ void domain_pause_nosync(struct domain *d)
>  void domain_unpause(struct domain *d)
>  {
>      struct vcpu *v;
> +    bool unpause;
> +
> +    spin_lock(&d->pause_lock);
> +
> +    ASSERT(atomic_read(&d->pause_count));
> +    atomic_dec(&d->pause_count);
> +    unpause = !atomic_read(&d->pause_count);

Use atomic_dec_return()?

Jan

