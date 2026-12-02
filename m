Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A90D606A32C
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GkLeVs3K
Received: from list by lists.xenproject.org with outflank-mailman.1509421.1702038 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYegy-0004eR-Nu; Wed, 02 Dec 2026 07:23:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509421.1702038; Wed, 02 Dec 2026 07:23:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYegy-0004eJ-J4; Wed, 02 Dec 2026 07:23:52 +0000
Received: by outflank-mailman (input) for mailman id 1509421;
 Wed, 02 Dec 2026 07:23:51 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYegx-0004eD-AT
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:23:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYegw-007Neo-N0
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:23:50 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fc778-2eae-0a2a0a5409dd-0a2a4501ac1c-28
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:23:50 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fc786-5bcc-0a2a45010019-d155dd29dd44-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:23:50 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso9791999f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 23:23:50 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853368d3sm1034008755e9.1.2026.12.01.23.23.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 23:23:49 -0800 (PST)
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
        d=suse.com; s=google; t=1796196230; x=1796801030; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqBINUnWR/Fose5FzW31hDQl9T6ysTjmVucV3ThMzbg=;
        b=GkLeVs3KIhALoBtlOq3H7mbwcPRoIJnEoY7PtbNX1vU4nMhryVxCxBDL9O/+TGAZGL
         B2wE88xSDw8ip5RL8Zs7P4ZmthKpXxFoFi5dJWGQ9oy6rGZYqegkT8J3YFfn2AcTxB3k
         xn4jfYkLBltTXdMnZJmx3BrSeELgt9p1YGTRcoNMTA3U8bTf5ft3Yv1lG5bgBIwoK5F1
         F9XBR/ABUWIWrkdJFIW/ZOkIduJeR6TDC+u439GFXQCqXD2dP8qDQy+Fuv5T7Wb7JG0o
         odXYGXJJCNEk84k0K2Z69egZ3GqI2AAr9jZ+qwMBiQOmcgoGu4Fkigk5FE8Ch9f42vFc
         GUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196230; x=1796801030;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqBINUnWR/Fose5FzW31hDQl9T6ysTjmVucV3ThMzbg=;
        b=Z8ZdBXn3czqqSC+t/N8k9FRfTV4rCVTDUFdblnF71URlDZvLGD6hTzPzJ5iyvW71jo
         n4ul25cs94tJ7yLbTvqLzYvHil3z61EEw3jylgZXXwPMcImM7wZq4KI/oB8oYXo6wq0F
         LPtbuaSVd+luuzMAxKCfkczIczX5QP9SinEGm6+6hfLvKPiHBeGdma0REosNKhWtZh+9
         1D7cCPv5bBEFddSXDRGk2cEqywWGiY0DLYj6wjJ8M7bS5SOJMuVcBkithjtQJfxLOnUE
         O+LWy0+1K4HXFnvHRcEhhB+fi3iv95f0ZG2Z7LmL1ao1xsuHsBjIBtRQW5LTpHT/8o49
         EDVw==
X-Forwarded-Encrypted: i=1; AL+hErEETAnoAQ8k7ouXo+51XWfUgmxlfX1C51YiaDw74ykuQ+bVPh+YmOlg93xsoBGL4jz3vo260DMVB3U=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/7MBCMY6YotN1+Wz4GblqTpgwWJKsm10qh21HOpSjfS/Ox7AT7
	yCHsz9XeJ5tyRUPs72q8nH6un4QTHmwwNvuKSyK3GrePJKB1BZZYJbX+8k+APo7Skg==
X-Gm-Gg: AZFdTZdMheTdkqStm988L1Q4ywQeAGBgrFzprXZKYSyqr6/r3wBhRCRVDfNFzFyWkY2
	RQ77QU8jzUPzWM7BNGT6mYJf3ySp8tHRl22XZsd0yvRQJaI8rs/BWxJKk8ATuzC/E2vP9CHRzsj
	AYC984bpQodzJ0MO3HomX+ttxMH3c7Pqh+Ggi4d4GtR6mTWefjAg+C4q6AVDRg5Ue+1f33Zk81R
	Ae9DAm/sKfgDV2YiEkH4sW85v3EyKpQRZTazwuzkO7Z46/YmY5Fz3IaBMrfl0kxoKJ/4RIjGh7f
	W1vEJHpJuoAnX01HYFQmmkcdLwO/gxOT9qGCxgcwHAs11dquDTNw0nPi7Jj79MYBfK8FRKGFcSB
	z2fgFcE9NTxKZmL2XKKhPGnHrScPIbdvnSy4vyYiaM7/XX84jvE3BOTlSJjFviuZLJueYoud//d
	TlKgsuNp7Pu6Q7LBVU4RUkWKm+mHUQX8sWfKrnFEdfCE8+kxc0BS6oxrJwsTQjgr/jD+ubbfKXd
	7dMOvXvcEsvGaySlhkRFu0RxNwe6ZUn7CIlYlCjBj7vXHQyoHNBRGQ+eqnP5l47XEEV3QoPM3Ih
	yqnTv2zQlZm8zaC++rA0/dYXFEqTQ9ZBvXFcD6SAToKcrp9QF50Z74jK4J6FbqBmw7mA1MYIbBF
	L9k2txQ93jm381S8=
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr856369595e9.18.1796196230150;
        Tue, 01 Dec 2026 23:23:50 -0800 (PST)
Message-ID: <912c74aa-27bf-4160-8645-f5d57c0ad57b@suse.com>
Date: Wed, 2 Dec 2026 08:23:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/AMD: check divisor in amd_parse_freq()
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org
References: <b63a5688-6bd2-4857-9ceb-7b799e67475e@suse.com>
 <20261202054957.165824-1-stephen.cheng@citrix.com>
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
In-Reply-To: <20261202054957.165824-1-stephen.cheng@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796196230-BE4D75FD-D92E7897/0/0
X-purgate-type: clean
X-purgate-size: 1050
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 06:49, Stephen Cheng wrote:
> On 25/11/2026 07:37, Jan Beulich wrote:
>> --- a/xen/arch/x86/cpu/amd.c
>> +++ b/xen/arch/x86/cpu/amd.c
>> @@ -497,6 +497,8 @@ static unsigned int attr_const amd_parse
>>  		break;
>>
>>  	case 0x17 ... 0x19:
>> +		if (!(value & 0x3fff))
>> +			break;
>>  		freq = ((value & 0xff) * 25 * 8) / ((value >> 8) & 0x3f);
>>  		break;
> 
> The divisor is bits 13:8, but the 0x3fff mask also covers bits 7:0. So
> the check is only true when both fields are 0. With bits 13:8 == 0 and
> bits 7:0 != 0, e.g. value = 0x78, we still divide by zero.
> 
> Should this be !(value & 0x3f00), or !((value >> 8) & 0x3f) to match
> the divisor expression?

Yes, that's how I had it first. And then came the thinko: If the low 8
bits are clear, the calculation is pointless to do as well. Just that
the check would have needed to be !(value & 0x3f00) || !(value & 0xff).
Yet having an || there isn't going to be helpful, so I'll just adjust
the mask back to what it was.

Thanks for noticing, Jan

