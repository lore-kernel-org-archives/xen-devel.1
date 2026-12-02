Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0705606A323
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f3RlhjG1
Received: from list by lists.xenproject.org with outflank-mailman.1510574.1703281 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYkXj-0002qm-I5; Wed, 02 Dec 2026 13:38:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510574.1703281; Wed, 02 Dec 2026 13:38:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYkXj-0002qf-EW; Wed, 02 Dec 2026 13:38:43 +0000
Received: by outflank-mailman (input) for mailman id 1510574;
 Wed, 02 Dec 2026 13:38:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYkXi-0002qZ-0q
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 13:38:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYkXh-008sc9-DK
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 14:38:41 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b101f51-bab6-0a2a0a5309dd-0a2a4508b532-38
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 14:38:41 +0100
Received: from [209.85.128.45] (helo=mail-wm1-f45.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b101f61-f659-0a2a45080019-d155802dc5b8-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 14:38:41 +0100
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so108060115e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 05:38:41 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b2c5sm1065457575e9.5.2026.12.02.05.38.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 05:38:40 -0800 (PST)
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
        d=suse.com; s=google; t=1796218721; x=1796823521; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LofRE2TgVRdVP5hQlvFDlcSj74WKHhk3y2XYlfDtSOI=;
        b=f3RlhjG1fU92U1I5vEUsz40MKfWhKTILTvYmEZORvlarbuovSzwNiHqnS/GcmotPzB
         chk51PDZbzsOECxRlab8a6vvvPurB9kLrx5KtCBOK97Dpqpxv5aPK6T8CRwNb9YeNsb1
         HI3iVR+hifGjp2TCmJccLuoZ0RvJE8FAffbqe/VtiuWj/o4LY0bYQ7AjokBltHx2q0S4
         Ir0KElynhMllDtaaOCA5h/Ij9NFqp4wnu3z7TXD1RYKBY3nKAtEdU0fEQ2aHi8m73LDF
         w2Ti4IXmvyUtRanqbS2XuC/tGWQ7qxNQdVgQlao/z4ZAIj52jSIohARs+YRpDEsG5Nfe
         aa1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218721; x=1796823521;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LofRE2TgVRdVP5hQlvFDlcSj74WKHhk3y2XYlfDtSOI=;
        b=dZo4gHx9GqPNVCtVhFl61U0npOJ/zyYPVf/TigOGYnd00nVgdwr5lBRsgcHZIa3kgM
         xvN61lBgj+Chq8KroV5BeKOPiqHSU57UP6j2w7lDC4AbXO6aBgp4tlpjScdxpajm2nGb
         OvGuoZnYs/z8u3t9ck2VlThLglnX9HKMsWpg3E4bCuYeekyNHesWmwTKcRrPRvH0ZYuB
         x8yjvxMjPmgBXsseitQR8TOib5+yJJvcgsMb1pc0JwJ0tFFkMrQdRsigrtv8M55RDhCM
         xkH1W4XDdu8D8coxfUjAAKoIYOS1HLzh596s6c7IUGJ+nfI2MMC+3CH/ylHA89J7ThOu
         iDDg==
X-Forwarded-Encrypted: i=1; AL+hErHmbdgogmsqk9tW7nT7b7fB+Mj/uxvF+x7Y4Sp8c7H1HZhU7uGnPU3DxMS9tz5Gbl64lHpDo57NC60=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8++9BNG8XNn1whQVLql2l1Vn8KJze45gM8FBo6EhXYQeZABGUJ
	M5/HojUtY3+DCb2tC+wbRGNZZQAV1rIm2dH0VlZHjvsioM3TPJE2tBFr8k+iwcURug==
X-Gm-Gg: AZFdTZfrfUiGtVxP6lkgLSgP+heXK+Tcji/f/Cne+ymiBp0czVjg8e/+ikc1230EKgw
	BEtKUta0nBxi1jhWD1bSJUKJwjD9GZXBMlpRCpWGwFqK2t2PZojdrV25WmBwPfeDiEDazvZzhuZ
	V+2omoNVXoa6M/ULZDH8vRaOINuv05IJ3HSlO6y0rOmIAqOVLuV6SsIIR1Hq3wjkiZOqFbO8J+7
	m5XnBirKC/3yBCnlt995plsvIKF5q76+RfBztOXWQcviHCeFM1qFfdF4i8YfHrJQjQ0KVQV3RiW
	pAIv7YIm6k1TxjIdZYFUWk6CJEOt6V9EL29UYwwLemhlZC0+JDLn3mozmECiDtRTPEFb6wipRXO
	iJrM1fuW4MB/qABNhaOPR0RkGvZdQt20HxEnSg0sfUoGWjWZDCIIEz//U8a7UM5R2eo2RNUt05U
	y6JPT8SKAG+ZmkYsaqF5+u64FvgNfWz4stLE9Dm7w0EZKye/D7JLUEGQL6RPEstIKx0sA4Cbv0k
	H9johmvPcrIWpIFmwt3dxQJJfWjSZJo1IRJcQ1DPeNYF74qMk7H4zabMhVU5WGQZZgZekIBrBuw
	e+NG47SFg/zJd/0/pmnu4nR66qXYg73kRCM3/cC1pBN7SwiwvTIPjUUaTnwTndf8tMxoacgIwxj
	GE1RuenBYUUqOPU+zFsrz4E+G6mPfazV1Rjks
X-Received: by 2002:a05:600c:a11:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bb88812c92mr835264575e9.18.1796218720683;
        Wed, 02 Dec 2026 05:38:40 -0800 (PST)
Message-ID: <0975a182-3073-400e-84a0-f60f17296965@suse.com>
Date: Wed, 2 Dec 2026 14:38:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/domain: fix domain_pause() and domain_unpause()
To: Juergen Gross <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261202102220.164146-1-jgross@suse.com>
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
In-Reply-To: <20261202102220.164146-1-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1796218721-D457487B-7BC317F6/0/0
X-purgate-type: clean
X-purgate-size: 1816
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 11:22, Juergen Gross wrote:
> Calls of domain_pause() can be nested. So there should be no action
> other than handling the paused counter if a nested call is detected.
> 
> Especially calling arch_domain_unpause() unconditionally in
> domain_unpause() is wrong, but the actions in domain_pause() can be
> skipped, too, if the domain was paused already.

The description feels somewhat stale with the v2 change. As does the
title - domain_pause() is only being improved, but not really fixed in
any way.

> Fixes: f6a07643e1cc ("x86/viridian: freeze time reference counter when domain is paused")

As to the particular issue there: Isn't there then also a race between
domain_pause() and domain_unpause()? Viridian's thaw may run while its
freeze hasn't finished (possibly not even started) yet.

> --- a/xen/common/domain.c
> +++ b/xen/common/domain.c
> @@ -1625,15 +1625,16 @@ static void _domain_pause(struct domain *d, bool sync)
>  {
>      struct vcpu *v;
>  
> -    atomic_inc(&d->pause_count);
> -
> -    for_each_vcpu ( d, v )
> -        vcpu_sleep_nosync(v);
> +    if ( atomic_inc_and_test(&d->pause_count) )

Doesn't this need to be "if ( atomic_inc_return(&d->pause_count) == 1 )"?
Right now you're checking whether ->pause_count is zero _after_ the
increment, just like ...

> @@ -1652,11 +1653,13 @@ void domain_unpause(struct domain *d)
>  {
>      struct vcpu *v;
>  
> -    arch_domain_unpause(d);
> -
>      if ( atomic_dec_and_test(&d->pause_count) )

... it's an "after decrement" check here.

As to the comment you add ahead of the arch_domain_pause() call: It
doesn't need to be two nosync calls. Two sync calls can equally race, as
in one of the two callers regaining control before the arch function has
finished running.

Jan

