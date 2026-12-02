Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA08606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VPn1gJQq
Received: from list by lists.xenproject.org with outflank-mailman.1509479.1702101 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYexn-0002fZ-US; Wed, 02 Dec 2026 07:41:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509479.1702101; Wed, 02 Dec 2026 07:41:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYexn-0002fR-Oj; Wed, 02 Dec 2026 07:41:15 +0000
Received: by outflank-mailman (input) for mailman id 1509479;
 Wed, 02 Dec 2026 07:41:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYexm-0002fK-Of
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:41:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYexl-0097pr-Sh
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:41:13 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fcb96-e002-0a2a0a5209dd-0a2a45029e4a-6
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:41:13 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fcb99-4900-0a2a45020019-d155802bc135-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:41:13 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso65176125e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 23:41:13 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90660cb4sm1075870755e9.2.2026.12.01.23.41.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 23:41:13 -0800 (PST)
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
        d=suse.com; s=google; t=1796197273; x=1796802073; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkP0Il4EE2lORDgt+sealqW6ci+a7gVFXJPoqgSj01M=;
        b=VPn1gJQqiSyfq8bxN3bEUjj5BJiI831vHvB6+f4cDpEvsPqXNN2/smPYcz5OkW5aBp
         Ix8MZXnhDmixp2TleV8kbr1XKgPyVxhnacPqYlfFLP9pQDUtpUVLD/YzdQBYl7PIkbSX
         EBzXQvS5dazIvBJGDDNew3lfxp+fc0DIorvqbv6Hq6yDsd874Tvxp03NH/HE+2vbhCJ/
         42MkcuWYHeygWuzAokq2w3j83JuPF7Ebv0vpg+fnvkxyxz59DdiPUaeCXU5R5f1rtbxo
         582w5tUrFgi0+TdOJHC1NxvM/o2dzhkOlSvfW3RaPZLz6B8+bPCutAALZ08rYooMMiy2
         x8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197273; x=1796802073;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkP0Il4EE2lORDgt+sealqW6ci+a7gVFXJPoqgSj01M=;
        b=H0u0RDjlPE0l73v4Yl0OMHOmUVzxiFOtjLuPP7fmHNxbaR4MwgJvtwSXVZUgUlVrAT
         NFB0y/m/beXHpIbpyB4x0oclkqv+VstEHW6/4gfrVjkl5/nIhuQuGvt/NW/mts4hT/eK
         eg0y6mEDPZsbP2BfOinKxJaeEYWcPpboY5R27+Yv3TSITucgEcSNwQkSqDbw6MewfbJs
         xJKvQZiwhYdmFFvt/mCnhrszmUX+mjII8jgsWIZQhGuPwvC1ojLkv9TZc/E6V/nxt+44
         65mIh7v8P3cdB/aIuZukHGVpIHpShVu5f+Ee9d6GPDpMy8iIH9x8FyUmgWD+H0xK3L0F
         Xumg==
X-Gm-Message-State: APuU4Z/pUIUAUYls0GZRrD4hinzZ+CvMHjeGfdRQplY/K+b1hwu+2NxU
	qoeplu53nKkTlN7rl1LH5MWXWbgDniUyZThhtqq2H1xj3K9VsAjOTEFnfyYM+DrkVg==
X-Gm-Gg: AZFdTZc/TFtR1o+Xr/ITMDCLyVfz7EBYhmtEl4p6diZk8vLCUx2BUs5K1RpzqxIzrZ5
	UPaR3fXFVwOz7D49N4EQ7PQxB/dnNs6VSLwqh6Z/QF+UUoq5PrFX9vNswZHc+zYlaZdB5/tpdXj
	wL3rs8VsX1qVThU2Szs4L1ntRCQEWeQzF0faqXMLQFhRpLoQkm/Lh4Mog3jdedVTzAC6I/Y+Yr7
	6vndxKQ9m/GcYAyoKcv2aTC7ywpft7GO++E3iuMOv4T8T3asE4A/TsxRmWTmk6897TvtYdmR5X5
	R8ZLmxeU9FpwS8pfOphx14AEeduPn2FpLPJ4c8yHvYNBbmeiYF6pJqRbqQ+X4ttNtVKi/UPv13y
	qNxO5zYDMc1xbvi5UU9renEpAJ5icQDnzYVA9Iks/g0KD2WmemIzOaKPeZ6tUClPftj7kFcE9+Y
	zV6JfxPy5XmepTX45twH3NJdQ7MVvqNpeCmgBIINTJlTtT7PAhY5PGiS2DIhZOsYTULQmHXb3EE
	9uCeTnP17bAqnpLuISccs+MwPgWxrhFVeB5bXjdLv3hpKHNaTyWoytW4FPcZVoromBCwDqgLzI0
	8rSLetDoJxmwl3CeVYYiwC1o4cpBLsELcQaDtDDvHYg8Wki5N2KKKngGxwzBTfSe7OqbY869DCe
	J/MXEgKywsB6bDKaB
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr789550335e9.14.1796197273237;
        Tue, 01 Dec 2026 23:41:13 -0800 (PST)
Message-ID: <16f2d950-40d3-4f33-9265-53f04c09f109@suse.com>
Date: Wed, 2 Dec 2026 08:41:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/13] x86/altp2m: don't blindly assume vCPU-s exist
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: xen-devel@lists.xenproject.org, Andrew Cooper
 <andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
 <ffc99af3-01e9-478e-af05-a1fe7b45fd91@suse.com>
 <20261202063844.177751-1-stephen.cheng@citrix.com>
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
In-Reply-To: <20261202063844.177751-1-stephen.cheng@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796197273-327956C6-DA14C9DA/0/0
X-purgate-type: clean
X-purgate-size: 1073
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 07:38, Stephen Cheng wrote:
> On 26/11/2026 13:37, Jan Beulich wrote:
>> [...]
>>      case HVMOP_altp2m_vcpu_disable_notify:
>>      {
>> -        struct vcpu *v;
>> +        struct vcpu *v = domain_vcpu(d, a.u.enable_notify.vcpu_id);
>>
>> -        if ( a.u.disable_notify.vcpu_id >= d->max_vcpus )
>> +        if ( !v )
> 
> I think this should be a.u.disable_notify.vcpu_id, probably a copy and
> paste accident.

Not quite. You zapped the other hunk following this one:

@@ -4749,8 +4746,6 @@ static int do_altp2m_op(
             break;
         }
 
-        v = d->vcpu[a.u.enable_notify.vcpu_id];
-
         altp2m_vcpu_disable_ve(v);
         break;
     }

I did actually _move_ its array index to the function invocation. And while
doing so I did notice it's "enable" there, but (not looking at the other
field use) implied that "enable" and "disable" use the same struct.

> With that changed:
> Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>

Thanks. I've also amended the description accordingly.

Jan

