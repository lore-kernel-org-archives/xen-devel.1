Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5319606A32D
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DklCjliP
Received: from list by lists.xenproject.org with outflank-mailman.1511703.1704100 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1bi-0007Et-0r; Thu, 03 Dec 2026 07:51:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511703.1704100; Thu, 03 Dec 2026 07:51:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1bh-0007Em-UQ; Thu, 03 Dec 2026 07:51:57 +0000
Received: by outflank-mailman (input) for mailman id 1511703;
 Thu, 03 Dec 2026 07:51:56 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ1bg-0007Eg-Ny
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:51:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1bg-002YsJ-0D
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:51:56 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b111f98-e002-0a2a0a5209dd-0a2a4507e0fe-8
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:51:55 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b111f9b-b4ea-0a2a45070019-d155802cd847-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:51:55 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so72922045e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 23:51:55 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0032c77sm57278245e9.2.2026.12.02.23.51.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 23:51:55 -0800 (PST)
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
        d=suse.com; s=google; t=1796284315; x=1796889115; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9pTCcxY/9uE+5qPq2r9fyDd1YFu7iNyB/zq0wWxqUM=;
        b=DklCjliPa79uPRdT9G7xz3RJuhiGc8SqUsRgfcDjJb1TAw+b3XmmV+jHHYtyOgI1Bl
         /iuQXDiXv3xB98raLqYPE8HymMYrig8Nrz8injWxSdYoDrAHvV4of91FII0Km16VE0vE
         GPR+QgjVOKVzmUSFwiwk5+D0L4JocoyyYaE0SIQ46o5XOO2/MPJk9rB8hrwZEj4lTn5v
         PVXuu5swPIzNcpqMR5PEDJyqkWdU03RS9UKC1alsh3f2b5HxJcsDyCeXrnJhC+4tNUVY
         vsQmYz7Tpyh/ivV4C+9fAFF/VXChKZRvq9G58lZzJLtfe5ekvmOyupdmlslB5WI+T+gA
         n/7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284315; x=1796889115;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9pTCcxY/9uE+5qPq2r9fyDd1YFu7iNyB/zq0wWxqUM=;
        b=MtjbhwvUiSczlbEyRDtsXUjcPtTrJXZ1PqE3CjRi1jxbKlP01vWuB+hg3VWTLISo1f
         HJiqRaQ4D3H4bQM1dD+cfKg2+vVSDioO9RW4/BxroXaCABO20+LQYi7y7x533G+W/wJB
         FxXuATb/REvwod4jfo5u6IrhnLW/3NQxcFzoR0vWplsXNwycI/6UBo49kGU4JJxce8Fw
         hSetvwhpefQz9IKapO7LQgxe0mN3nPUg+3HjwVtQNYOQkXTKGCeLINcCbpqEUxJud1DZ
         YDU70wSsiIybknxLf4PxAx4IB7QATItUcID2AArTM5KZ+Cknz8JJSdWcMA2nKMwau0eH
         MpNQ==
X-Forwarded-Encrypted: i=1; AL+hErEHh7uo3Sb5cJ0ENbY00UxdQWG5Y4eVIxSyOXeBHlQqWvCGj+H7uRXDegj0RDqm0C+yVJ/AfkqARmU=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/XNuOH741OKJ0+lcuUAuqQxu5LroA8kHSTimKudcNFE6pG583O
	PVF+Zs5xr8kS7exhKAMUPL78l0voW/AWP5ix/lbBawmzk/pl/n4RJ3KoSqTWIrj48Q==
X-Gm-Gg: AZFdTZc/HOJEHpXbQFdf3eIF3HySZAKGhx0bwnzajYtgkGtMspcOL9aJSmuPlxZzgiK
	kmjhqDysVkFdTxAW5L/MlOMWbOPuZFY3BMoRR+JRDuYX6s/ojwAZkzo+ChtOaLO4SyP6xa0c+S0
	GgDrzQMZqhLYqbOwPYQWNs3gPf8OGnuTxgMtyAQ+x3Mr+YxlkmZY/+afIQCOIddozghMBhIbh+d
	uP/3R3lsuzw2acsX5aVhd3SXqCKg9ssjkgCxBFWwfv6xPSY9DW1h2I9IuGgLul2kLQ6sgboeUWc
	mdqZF2qwP/RRmKulKgerA04CqA4AMTJylNN+/2LQjTof2vyhSPHHKeIKDrmfVv71riNI05rk56l
	JiaWKQPo6IAFHUNKhQt9YofkxKZVISSS4K3BacNnO7qHvPpNhidqCSdHysvRWNxWtmoBDA60xrd
	W1rY1NbdbBAc5YVDu8HuWPziN6CYAg91Q3QH+PkNJyq8gJ+LnYqGJOKWCpp5C7uRVIU0XgsPTVV
	0CYCO5NxQqxpl5vPBK2OcSETSnbLzEhf1HGfqEpczK/Gb9nXH53J0agDegcqGZ/Offc6EM7Iex2
	KQrrPoTp6KSMUFhrXNFDe2wc1oCogeH7XDB58o9TvksEzxSV10lfk98h3IZNIYLJ+d9EzpoxXmw
	pdjqC1GxX2olP8IO/
X-Received: by 2002:a05:600c:4e8e:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bb8893014dmr848619235e9.23.1796284315500;
        Wed, 02 Dec 2026 23:51:55 -0800 (PST)
Message-ID: <bf47279a-947b-4c03-92b1-febe70bf9b04@suse.com>
Date: Thu, 3 Dec 2026 08:51:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misra: deviate MISRA C Rule 18.3 for linker symbols
To: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
Cc: Nicola Vetrini <nicola.vetrini@bugseng.com>,
 Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <828b7d1a3e7f8095a3a9c22687bc430452cbfeb7.1796156489.git.dmytro_prokopchuk1@epam.com>
 <5fb81d1b-6d1d-4825-8b9b-43d2f178f25d@suse.com>
 <2fbe975b-9046-465f-a643-7b3511997dd6@epam.com>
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
In-Reply-To: <2fbe975b-9046-465f-a643-7b3511997dd6@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796284315-376D2AE4-6F632457/0/0
X-purgate-type: clean
X-purgate-size: 1374
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 19:08, Dmytro Prokopchuk wrote:
> On 12/2/26 09:46, Jan Beulich wrote:
>> On 01.12.2026 21:24, Dmytro Prokopchuk1 wrote:
>>> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
>>> not be applied to objects of pointer type except where they point into
>>> the same object".
>>>
>>> Comparisons against symbols defined by the linker (e.g. _stext/_etext
>>> in is_kernel_text()) are used to check whether an address lies within
>>> a given section. Such comparisons are safe, as section boundaries are
>>> laid out by the linker.
>>>
>>> Deviate the rule for relational operators where at least one operand
>>> refers to a linker symbol, in the same way as already done for
>>> Rule 18.2.
>>
>> Imo covering all linker symbols goes too far. We have a number of cases
>> where linker symbols denote array boundaries. I think those would better
>> not be deviated.
> 
> Agreed.
> 
> Deviating all linker symbols was too broad. For array boundaries (e.g. 
> __setup_start/__setup_end, __initcall_*, etc.) the pointer being 
> compared is expected to point into the same array, so Eclair must show 
> such violations (if would be).
> 
> For v2 I'd like to restrict the deviation to these is_kernel*() macros 
> only. Would that be acceptable?

I think so. Question is what, if any, violations then remain.

Jan

