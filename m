Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCE0606A697
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UwGsAqcw
Received: from list by lists.xenproject.org with outflank-mailman.1511933.1704273 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2vi-0004cw-Eq; Thu, 03 Dec 2026 09:16:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511933.1704273; Thu, 03 Dec 2026 09:16:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2vi-0004cp-B7; Thu, 03 Dec 2026 09:16:42 +0000
Received: by outflank-mailman (input) for mailman id 1511933;
 Thu, 03 Dec 2026 09:16:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ2vh-0004cj-4Y
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:16:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ2vg-00DE5N-Gv
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:16:40 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b113370-8faa-0a2a0a5109dd-0a2a4508be42-42
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 10:16:40 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b113378-f659-0a2a45080019-d155dd2bc95d-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 10:16:40 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so8356100f8f.3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:16:40 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c4353d6sm79298711f8f.56.2026.12.03.01.16.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 01:16:39 -0800 (PST)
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
        d=suse.com; s=google; t=1796289400; x=1796894200; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnwEFTIY9U5wiyiegJkqCiTuIHnfavgL/FJuCZpDFrQ=;
        b=UwGsAqcwAjQzaVhKo10Hg1tS+S8b1ELSn1/J0Jn7Z18i25xtsYfPDAoQKHaN33yw0A
         8t9XNrwc7I8NpIVplGEjU/rAZmt/5bRDh6+nlZDVtURt3Hp/h/WfPhhjCJvd4YWLeMDJ
         HUji79KhIHrlhHVK8XyVlqfdxJsyGV2qKGPE2z5Z5TZEDOKCvW++HxTMxRkvY6q4SKu7
         aaR+5WbAVEFY2X5bsuc5tF7RSI/8cmrroGYbezAl+ZQlxG+TKX+IB6GjLfw9dZOD0trM
         s43WudtVOrMGJb13SgqmAtDf7dVXcdinZNRrRHk5GezM5hv8DXkjoS353OXNHhv4RSAt
         k1Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289400; x=1796894200;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DnwEFTIY9U5wiyiegJkqCiTuIHnfavgL/FJuCZpDFrQ=;
        b=lUCClAGZS9LHlcT041di2nCyILTbygBdI7+Z2VoEd/zfq+unPXyDXq8ITEzokhbJb8
         GUdLlxvY4xYuTM4tt5QjWjR/tr7CBnicO0HgbdQhi+BuL27rTA+Ydy5WLvq8j49iWKme
         RJLzRfAukhDl2K4yBsEiL7rsVmBatqVefoKkx0i55HAQsJbASvRgA66XyZe8+UOSDFoO
         4B9hVGTPkRpDbm+3/76njDjCtsLMp78n5tSvtp9kW8Z9OVuBNo5wA1rv1iI285Fd1DhN
         R2um9cGa2Oj5HqcAVsCdm7KVCwtQu9/+KrCt7Ly5hJp6FdU9gYej3M07/eELA6kAgd1l
         ouIQ==
X-Forwarded-Encrypted: i=1; AL+hErG4efX+VMC7Dl1qLf24yP1G756E/V59mJbmZPSXHGCxGRL6bBAUayCjrEB3pERKRYNA4nLKBB/c/Bw=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+3pgjFnYYEHrM67t+Ejc4AAGwBS/7hLR6jLwat7M/q+1vxC5a+
	IO2ocobHl/mNFqrTHIxh61WK3Uzd+8+86ob9zcs7NS6/g4jY8WKwZeM1E3to5NpAhw==
X-Gm-Gg: AZFdTZfopLHHck+kxzdG9WoHoBKurL/54CMGHucr+WohLA0/56PXSpXI2aUDKh7XlYi
	TGzkkhWr+1GfAWgYxsCvVd0exVGUQ2gulTE9/it6RD55wzI3HThlpN5KW54yO0hA/DbVN6NjXmv
	EOoKY9MOg+NWSNT6Yp17XV1O5guehvewWcmedG9GLNO+bh//rqc7w7RBv0rvzF5mf1aatb24gDW
	ShxMDaJJd2Gh+yXMQ1LI4JXAykMPbpxLsxyDb1N8JPMsH+2C3Fv7FmmoYE6fbiKT58IltBg04at
	7silyGcjYtMQTY2x8/alaNSbc6uRcEQf6CsbVSGXvF3bYdVnFPDTcsRI5Fl8iCZQoRN7X8mmnGC
	fNMdfiDBuslwA4oCjrDqAK9WRpQHH9kofq81BDm22uSpi7ibZc3b7ZtN/52pclZqXKHWD6u5FlD
	6wouxeJizqyBTwTbzzTGw08f9fBr9QGBvsn5vgSmXWtB6ElnqCr30oX+Rp3XYX2aeH5Zje4elzR
	5k9psTfwoPwyXrNk0LbtxmwJ0ILfhsraCfWI5d75HZpqltuoHf9y3zvtWgGFq7QRtUGI3vZ0QpA
	GErH6VLMQ+feZfHrZ2zQR8PJAubuiCIDaA9XXO8GcHs7pDzMhepXGa9ztRCPqjWIBXC8cQm8PeR
	B6CcLU3b4lWck8E8j
X-Received: by 2002:adf:e186:0:b0:48e:20ed:d5e7 with SMTP id ffacd0b85a97d-4abb3a4d37dmr85463692f8f.34.1796289399811;
        Thu, 03 Dec 2026 01:16:39 -0800 (PST)
Message-ID: <5193953b-802c-4746-bf1e-0d89a226138d@suse.com>
Date: Thu, 3 Dec 2026 10:16:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/shim: Make PV_SHIM depend on CPU_ONLINE_OFFLINE
To: "Orzel, Michal" <michal.orzel@amd.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
References: <20261203073632.84097-1-michal.orzel@amd.com>
 <0cd6f49c-3c26-4043-9596-006b4bc0a2c3@suse.com>
 <25f9f15d-a006-49a0-b35e-3fcbbdd208ed@amd.com> <axEqCHtvmUkA8lLw@Mac.lan>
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
In-Reply-To: <axEqCHtvmUkA8lLw@Mac.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796289400-D477387B-4E3282E8/0/0
X-purgate-type: clean
X-purgate-size: 1584
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 09:36, Roger Pau Monné wrote:
> On Thu, Dec 03, 2026 at 09:28:07AM +0100, Orzel, Michal wrote:
>> On 03-Dec-26 09:09, Jan Beulich wrote:
>>> On 03.12.2026 08:36, Michal Orzel wrote:
>>>> PV shim calls cpu_up_helper() and cpu_down_helper() from
>>>> pv_shim_cpu_{up,down}(). Since commit e8b34da6a098 ("Kconfig: Make cpu
>>>> hotplug configurable"), these helpers are only built with
>>>> CONFIG_CPU_ONLINE_OFFLINE. With this option disabled and PV_SHIM enabled
>>>> the build fails at link time:
>>>>
>>>>   shim.c:866: undefined reference to `cpu_up_helper'
>>>>   shim.c:899: undefined reference to `cpu_down_helper'
>>>>
>>>> Make PV_SHIM depend on CPU_ONLINE_OFFLINE.
>>>>
>>>> Fixes: e8b34da6a098 ("Kconfig: Make cpu hotplug configurable")
>>>> Signed-off-by: Michal Orzel <michal.orzel@amd.com>
>>>
>>> I was tempted to give this an ack right away, but then I wondered:
>>>
>>>> --- a/xen/arch/x86/Kconfig
>>>> +++ b/xen/arch/x86/Kconfig
>>>> @@ -291,7 +291,7 @@ config PVH_GUEST
>>>>  config PV_SHIM
>>>>  	def_bool y
>>>>  	prompt "PV Shim"
>>>> -	depends on PV && XEN_GUEST
>>>> +	depends on PV && XEN_GUEST && CPU_ONLINE_OFFLINE
>>>
>>> Might this not better be a select in this particular case?
>> It's up to you. I can do either way because I don't have any preference here.
> 
> I would go with select, so that a user doesn't have to enable
> CPU_ONLINE_OFFLINE to see PV_SHIM.  It's a non-trivial connection to
> make.

And with the adjustment (no need to re-submit):
Acked-by: Jan Beulich <jbeulich@suse.com>

Jan

