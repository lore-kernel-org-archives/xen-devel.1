Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E773606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HF5j0IEx
Received: from list by lists.xenproject.org with outflank-mailman.1512688.1704647 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ9DA-0007fV-QJ; Thu, 03 Dec 2026 15:59:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512688.1704647; Thu, 03 Dec 2026 15:59:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ9DA-0007fO-NY; Thu, 03 Dec 2026 15:59:08 +0000
Received: by outflank-mailman (input) for mailman id 1512688;
 Thu, 03 Dec 2026 15:59:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ9D9-0007fI-5B
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 15:59:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ9D8-002RP8-1R
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:59:06 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1191c2-bab6-0a2a0a5309dd-0a2a45069e32-18
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 16:59:05 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1191c9-195a-0a2a45060019-d1558031c84b-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 16:59:05 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso25846655e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 07:59:05 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067846esm902322965e9.4.2026.12.03.07.59.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 07:59:04 -0800 (PST)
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
        d=suse.com; s=google; t=1796313545; x=1796918345; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KRixVS4EBl53lVy1ekEUcW4tBnU77ev+ZmejlTuVVt0=;
        b=HF5j0IExK62CsmWOorAWEnV/M++glNBBpy7SJJ/cnqq7iiSDSraK4qUpCAqhOxHC9n
         BbazWYHx9MlR1CgfxdC5UKOZgrWgkKnL7nQTgH2ge5aq8kgPJhxwdcITI2RgjAGydfHF
         VCr4vJh63LSwt25ocTszn3CDbKJdGZ+1TMsdrPKEipNQ0aaA5cKaSVekYHCVylrHDtuF
         4nQ1QodD8/0RnD4EAHq92EvZj1LaM75/VxjxlHKhIoPv76uGWzScuOOC+yjSyGBVhgDP
         PYiYwTaNNQELIY9HI8aHjcPf/unIMc+7vvoIZXvm2QSMl3d5W2iBDZp0k4bnvAGaU79c
         o5zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313545; x=1796918345;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KRixVS4EBl53lVy1ekEUcW4tBnU77ev+ZmejlTuVVt0=;
        b=Cysa2oQg+tvVZuIINRLaPqBKO9dz0f9B0KucR+qHCiHH3o9Dbma4upq41UUlH7Phiu
         T5VTH4XFvRPYVUvrs0n4aDPViZH5ho2UujmVG5hAvmGv6jwt02DYusu8CE+Z/knLvxsi
         qqvy+T26BklI3C/kVk173ucRoSIHd7JSNiNvKsGSiRQRNZ1Zo5cTk76uUJlRp4CyolAc
         fqcn8hmHmTkDnyykdGwr95VgKhp8h03YD+b+D8THfcCKT/iCNywA+2fcVWZuHvDjWCB1
         AxhAilpDKklSDpC0bV6S0PTXdDMQ1aLjAthJjOcfV9VOIdxvNXLtplSV/YewQbagqvb6
         LgfA==
X-Forwarded-Encrypted: i=1; AL+hErG+BC42B+VOkzQet3sQUxT5q9byD/1V123RK8o6AlIIwmH8FR649n6fVrl6JXErbWRoCYk0597HUrw=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/tpI7x2abvsivuWqWRG+nlBrlokt+usYhPfOVGKAKpDcKPSfs2
	57Mb8jbm22M//m7xBsvgPRftt+Q/gZTalaDcWL718GOj8ZIOi/OAozTXbMkT+CuXcg==
X-Gm-Gg: AZFdTZdwexUY0GAXjQYfXtJxmGSAssz7hy8kZpaULekVSG2Yuwl2bKsNML9KuEvkoVw
	HobSZ+NLg+PYoGQTtWzkW+/A3NW8tP1k/LQUMOynnSj9VCmgw6fGDoLrPPd4i/4aXD9ANle2c4E
	VBNE0w0FoA2f2i7UHpWhmiZS8TKaoktYiryCMrUzBtnWsrsW+x5BAwnS8DOjRum9iykPyrB7OTy
	MGS3W8FD0WFavPZiWYPpkKY6689bPcrPdLFDaffYhxuU0LehDGRS6W19jnszbyuly9cQYDxq4//
	yBEamBCkzhvo13nWXT2OrAWzMpHHJJWlr6R1xKK7DQwXMLEY2MsVEs6KCyF9SQkdOGBdt3wp9QV
	ISZmZ0KsvBg3tIs5szkqZdVAZcBwMEL3iI3n798vUrdaFTu7hgr88I/BvLJOeAqniwIgOj4E4K9
	lNET1vpX95BTNyb6btabjuLkdbwVNqvK1+XiXH+/4ZbETdj9hj+cjDmwPQCfDZgQ/N79Bog9Gov
	MnUIT1b5X2LSattZgaeL2yAsT83V/BPKMXlobkRuA1CVXbf1NbqeG4lyWg6KOy8D6AHhZWEhgG8
	EGuyunyIXmbmj8G9DsJmuH6hY4ZmNeMaDFSJz0WQRa2x4Kod7vlb7Z4f7M42eu7zkSDMwl6wLP5
	gGnak6GksSTL4aoCePyTxwmEUTWIOO84HqW9E+A==
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr944407805e9.17.1796313545301;
        Thu, 03 Dec 2026 07:59:05 -0800 (PST)
Message-ID: <cf3a9d95-5f70-4fb4-be9e-e043e9398ce0@suse.com>
Date: Thu, 3 Dec 2026 16:59:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/14] XSM: pass just SBDF to xsm_{,un}map_domain_irq()
To: "Daniel P. Smith" <dpsmith@apertussolutions.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <f72a1f61-b258-4f7d-b61a-6ba04cb11207@suse.com>
 <0fd69dde-2e96-4710-ad1b-374cd9806b24@apertussolutions.com>
 <2e749ae2-6044-498f-944c-9f40760d26f1@suse.com>
 <933ca8e0-0ed1-45c7-b769-cde287498e7f@apertussolutions.com>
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
In-Reply-To: <933ca8e0-0ed1-45c7-b769-cde287498e7f@apertussolutions.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796313545-F647377B-6F8C0EE6/0/0
X-purgate-type: clean
X-purgate-size: 2268
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 16:32, Daniel P. Smith wrote:
> 
> On 12/3/26 2:43 AM, Jan Beulich wrote:
>> On 02.12.2026 20:46, Daniel P. Smith wrote:
>>> On 8/17/26 4:54 AM, Jan Beulich wrote:
>>>> That's what Flask needs, and by unifying the hooks flask_map_domain_msi()
>>>> can then also serve both flask_{,un}map_domain_irq().
>>>>
>>>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>>>> Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>
>>>> ---
>>>> How come Arm doesn't use xsm_unmap_domain_irq()?
>>>>
>>>> --- a/xen/arch/x86/irq.c
>>>> +++ b/xen/arch/x86/irq.c
>>>> @@ -2214,7 +2214,7 @@ int map_domain_pirq(
>>>>            return 0;
>>>>        }
>>>>    
>>>> -    ret = xsm_map_domain_irq(XSM_HOOK, d, irq, msi);
>>>> +    ret = xsm_map_domain_irq(XSM_HOOK, d, irq, msi ? &msi->sbdf : NULL);
>>>>        if ( ret )
>>>>        {
>>>>            dprintk(XENLOG_G_ERR, "dom%d: could not permit access to irq %d mapping to pirq %d\n",
>>>> @@ -2442,7 +2442,7 @@ int unmap_domain_pirq(struct domain *d,
>>>>         */
>>>>        if ( !d->is_dying )
>>>>            ret = xsm_unmap_domain_irq(XSM_HOOK, d, irq,
>>>> -                                   msi_desc ? msi_desc->dev : NULL);
>>>> +                                   msi_desc ? &msi_desc->dev->sbdf : NULL);
>>>
>>> I know I acked this, and confirmed that action this morning, but I was
>>> thinking about it further would it hurt to make this:
>>>
>>>
>>> msi_desc && msi_desc->dev ? &msi_desc->dev->sbdf : NULL);
>>
>> "hurt" as in what exactly? Yes, we could extend it, but doing so would
>> effectively add dead code (in [at least] Misra's terms).
> I am uncertain how the addition of a likely true condition to a test 
> would create dead code.

"dead" as in "no change in behavior if removed". Nevertheless, ...

> But in terms of MISRA, would accessing a pointer 
> that could potentially be NULL not be a violation of Directive 4.1, 
> minimize run-time failures which explicitly calls out checks for pointer 
> dereferencing? Currently, only the top level pointer is checked with the 
> assumption that any future code, as current code paths have been 
> validated, will not result in dev being NULL.

... such hardening may make sense.

Jan

