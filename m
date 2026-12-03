Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A832606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LsX1tWaw
Received: from list by lists.xenproject.org with outflank-mailman.1511714.1704110 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1iT-0008Ix-QJ; Thu, 03 Dec 2026 07:58:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511714.1704110; Thu, 03 Dec 2026 07:58:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1iT-0008Iq-NN; Thu, 03 Dec 2026 07:58:57 +0000
Received: by outflank-mailman (input) for mailman id 1511714;
 Thu, 03 Dec 2026 07:58:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ1iR-0008Ik-Rm
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:58:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1iR-0035mm-7H
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:58:55 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11213f-2eae-0a2a0a5409dd-0a2a450aa7f2-0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:58:55 +0100
Received: from [209.85.221.46] (helo=mail-wr1-f46.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11213e-f2d2-0a2a450a0019-d155dd2eb906-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:58:55 +0100
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-491846221ffso12191891f8f.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 23:58:55 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fec7sm78256923f8f.26.2026.12.02.23.58.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 23:58:54 -0800 (PST)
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
        d=suse.com; s=google; t=1796284734; x=1796889534; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D9/482rwvFF33UYyw3zSrFyDtuyfMVjfG5b4yej8f7M=;
        b=LsX1tWawrEjVEAkVxPvjIyV805lEgJzce3F6r2ZcC32sMSieTteNa96WCue/KBWqyC
         xNwP/+FWH/glmdRutX020ii5ghSm964VAbWCWyWsyHkXkZ8hmB6xp0uI0iTUDgg1Q3ge
         XlSoz5PjonwTuZqWwgh2O69MRmmPOEOjTlCeEf26ro3XKqhHJaNbAhj4I/p2Q5ufX2BP
         XK0ak7PGwIQe9WUJ0LOYujK434dG/lnD6+hajg3CKonGfswMl33mfHIVHydjWo1jilSj
         h1h6EVrn7fhF0VuuQFkHMdUr32BcBwGkMSaX7wxrVbMQn7en0bW3l1lOBo6zO2RGOgnt
         acBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284734; x=1796889534;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D9/482rwvFF33UYyw3zSrFyDtuyfMVjfG5b4yej8f7M=;
        b=mhJZVcHFMUjGT74ZJGnDk//sdJZuud6c27FnElWoSAZ6ns9+/92JHY9jrzMPnEQyt2
         t3A2w6/3ucYaaWox48B2HWOd3sPpRil7c1y5mgMnuy465uhiNgcyrIFcZa2I3U37PkjL
         IlCwhYR2Rp9tSJ2U1xacNrpaAV7VDYJBNyP+2Rb7TiUTe+1URInvKpg0WeMOLtQbGoGB
         ECxfE4v6kAqAda8gYJQ6m2B/n5b0PZbSzeG+6+vUaEAh7Puzdgg8AMTveJEY7XUdutNg
         0r1RVGU3PFw2yomo+rM4ksEVXE9t1DVXARM/aiU9xdaIcGRNlifOjpRcSAwGYIQoEflY
         1kJw==
X-Forwarded-Encrypted: i=1; AL+hErEd7LRMyFjQ0kZwirLpJWvzEX7/0zIAxdsLaEPex6Ya2UZOj67TxvhX+LkMih4G+nRkd0EiyzjX5eY=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+lrpWyzQZ9AIoCKMblAtYlu1BfuINi/3b4VgIH1SkTEvSgS1/m
	O8bG2+h73iLfN99pnEERy03/mq0knh4WgbkDjAdL9DVU+TmX4NRibROzuq0N5tSAQw==
X-Gm-Gg: AZFdTZe5vDG/pyAUt4VRSP14rXjioEa6lB7hLwMyqkzJ5gb3Y07eJ0jMxWZ8ykVqkGG
	KEtOGIbBz0Dr+MbBQv5i+pD5nsI8oPehSj5MAVsYW/50o+asjGyLwsR6ESuY/BuRpB68TqSFChd
	Edy0Qh7Nb4wApvcNAhhBFKQEY4zfx/H+6VteK4EFrNttPSjWLIz6NfBpU3dqyg7rRdxsYoilGyX
	lUK2bD0o69Yg7UoYEAu1CR2i2xdPbhN6Lc50P2FojunuBXAxDRHasoLiNuOKZyFkmVuceEAM0ao
	o8dzcJFv4XvtYvvWEuNqpmDw+YB7Ma9jFwl9kMDm+T1sTLhtilX1VJrCAk9OSWnpiM9gKA2gzqO
	b04r/ZyFIoH1yPVGd+RuQNZGJBF4bdmYOYhtVvN6tXqZ5Rqa3D8jA7M6jlg5qim3oKyvoRgp2IV
	TeWiogWLLZmOSu6I4Hl6lsX515+7c89Q2au3wfCdAJ9OYtOHFTEAzcd73jF7Skj83pPA6dvzJiQ
	py2NbcCptZg6MC0eDAXKMViiTjwLkhYM0Q6sawJn02+VT0BjmyIEjF+0GWvwN/EuLT/ngpUk0oX
	mCyl9PdVnZZ6QCnfTssorNMsyP1ejCby2aNlDFtnuWIXO8+PGeaHBs74run14uI9tjY/47isxmp
	1TlGBqM8zeLrmYi9v
X-Received: by 2002:a05:6000:4617:b0:487:27f9:840 with SMTP id ffacd0b85a97d-4abb59e2898mr81312212f8f.53.1796284734471;
        Wed, 02 Dec 2026 23:58:54 -0800 (PST)
Message-ID: <8121bf61-bc57-43cf-aaa7-cfad9b0b0112@suse.com>
Date: Thu, 3 Dec 2026 08:58:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 1/4] x86: extend mod_l*_entry() to optionally return
 the old PTE value
To: Kevin Lampis <kevin.lampis@citrix.com>
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org
References: <20261202182536.2452477-1-kevin.lampis@citrix.com>
 <20261202182536.2452477-2-kevin.lampis@citrix.com>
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
In-Reply-To: <20261202182536.2452477-2-kevin.lampis@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796284735-530D9CFC-B75F0B82/0/0
X-purgate-type: clean
X-purgate-size: 1519
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 19:25, Kevin Lampis wrote:
> Calling mod_l*_entry() with a valid ol*e_out pointer will do atomic
> CMPXCHG to set the new pte value and return the old pte value through
> the ol*e_out pointer. If the ol*e_out pointer is NULL then old behavior
> is preserved.
> 
> Signed-off-by: Kevin Lampis <kevin.lampis@citrix.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Apart from the style comment below, I'm now okay with the patch. Yet as
indicated: Being listed (perhaps incorrectly) as the last one to have
touched the patch, I can't really put my R-b right below this S-o-b.
Imo as the last one to _actually_ have touched the patch, a tag of yours
ought to be last: Either another S-o-b (likely most correct from a
formal pov), or R-b.

To avoid further back-and-forth, I wonder how difficult it would be for
Andrew or Roger to offer an A-b (or better).

> @@ -105,14 +106,31 @@ static inline intpte_t update_intpte(intpte_t *p, intpte_t old, intpte_t new,
>      return old;
>  }
>  
> +#define UPDATE_ENTRY0(_t ,_p ,_o ,_n ,_m ,_v , fl)                  \
> +    ((void)update_intpte(&_t ## e_get_intpte(*(_p)),                \
> +                                  _t ## e_get_intpte(_o),           \
> +                                  _t ## e_get_intpte(_n),           \
> +                                  _m, _v, fl))

Indentation is now properly screwed here. Can be fixed while committing,
sure, but can you please pay attention to such formal things?

Jan

