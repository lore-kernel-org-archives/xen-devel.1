Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB72C606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XmD2Ttef
Received: from list by lists.xenproject.org with outflank-mailman.1520810.1708360 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbYQw-0007v0-Nh; Thu, 10 Dec 2026 07:19:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520810.1708360; Thu, 10 Dec 2026 07:19:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbYQw-0007ut-L9; Thu, 10 Dec 2026 07:19:18 +0000
Received: by outflank-mailman (input) for mailman id 1520810;
 Thu, 10 Dec 2026 07:19:17 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbYQv-0007un-KC
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 07:19:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbYQu-001yn6-Tc
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:19:16 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5266-bab6-0a2a0a5309dd-0a2a4501c86a-40
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:19:16 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5274-5bcc-0a2a45010019-d155802ba59e-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:19:16 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so5316025e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 23:19:16 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc20ff327fsm10972075e9.0.2026.12.09.23.19.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 23:19:15 -0800 (PST)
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
        d=suse.com; s=google; t=1796887156; x=1797491956; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7H4hPFZAn+Pt5xkCghm6DqsKXZqahmSPgryv3GAEPk=;
        b=XmD2TtefL7aGM2bC+riW+K20drmlOVdIg5WPkFZDxAK3exRoogq5keqHPM3cA8+bwK
         pCtyztqwFuke/F8foJI/y2llJf4oaMAZQYEGekhqXIpefdhXWXtB32wjWOEuFYpzmFL8
         mwYJkMHcEdOCMsYVPDrgReia7vXNbmYnOUwmslpnGpWh50PNf9onDZkaHpsV/2k+qLu9
         Oe8IWKOfoLh7lZLEK2wOce9LO4wbjdn3UjIbVUGNXippXw0r7HPqplDxsRCLgF80RISS
         0dVZDagygqB7TFZo/TXuu25V7mY81gwIOTM/d2dLt2Y6caYTa1gkRzmrm+e2OWDxMKOi
         /ILw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887156; x=1797491956;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7H4hPFZAn+Pt5xkCghm6DqsKXZqahmSPgryv3GAEPk=;
        b=eCr70gkqternpTUaHeb7GFspdipqvp/Bsi+IbqMaaz/UsUscKsFXdMjFVGJ3iDe5KE
         g9/OBa15EnZ19CXRB7pB6dwFQI35inNlzK7niDp7yTHC8nz5jgN6GuMs8xsDmT88zOvO
         BjmFvKCgfQZ9l79qB5h+/gtBIuUm0Ba3A043RRgfUm+SGM1I3tbSqXu3mmRZh+mT2yRJ
         SNoT6+PJJJMB1RP82xCTxoVQtd4NBdpUagqxe6McP0230QQxnpe+F+0fUDCBscH41Cho
         5Whot6BHLuP41LlAhpL2w7ggvpoN9CdKmSSu5TGAnzkwNXx+1oEYVtOckZxQBXto9FCA
         y0Hg==
X-Gm-Message-State: APuU4Z/1pr8hCFFcH5m9Ek6+cxG7cNoFfWp1pmg4Tho7Wp1WJlmLGcnN
	GoCYOcAMUhPYPDaIB1vxUzBwj5DbYnNE2X0g6fLUMRS5L85q3AQ5bsAlJ8kIKogKtg==
X-Gm-Gg: AZFdTZel95NXOxk6Sb1/CaNDLtGpqC3XLMqyTbQUeVdeQHXZFS1JAifuxGLCJB8tm+t
	iTYB/zGpwUdXNckKX1NZFlDKANPDhDT3ncYE9o9fkVPGf+We9Eh0G1srXDu8ELgiT3vbUyka4Jd
	QS7Hk5PH3tFaSiVA4AhtQOOkgfMKuTQmhUFNIT3Uxg5bZaLaDbVaDoVlU40yX/UecMrJVjZPVYz
	N0EmUgNIMzQseJFV3LwGSfBW3XB/La2leSiEoASkkv75u0w9uo/9awRreyLPhjtwzV6U9XjSDst
	fEMjAQU7Llpro7YS7qh1kKnmOwk04wxOMvwHaOvauHp0JEUNcoJUYgql3zC+Xdmpkj+P9QUOg3O
	VtkaXAd5QE45kLusc+xiQWHPaRBxiC/Er1DFjTzNjz7/73D4S6+bO/MNwLo2OI164rwVBzRauGf
	x8cqvgd+oGsaXpJUDkWPDE9Cfw7ajmDkp7O1vb1eaLZcbdl4m0TCTqgaefJQDfoQPx2pfrKUBGl
	ETnbZSL61Qd7wAnzO1Jj9W9ZAo/U8pFi3kXIhJsDYJxXGd8is7yUC5ALP51JTS0j2q+dIRhVIl5
	Xg2g3SgQBbysG+ADvoUvi8KJV5+lrMdvM6kEUYFS1dmBUqD2GYq5O0tn+dRaDrvTLDzxLO7cIlL
	BC2Jm6U03irkZcfEpEccRmerwrakprCXG9oXYNA==
X-Received: by 2002:a05:600c:c0d6:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc19d5a37emr25931285e9.3.1796887156085;
        Wed, 09 Dec 2026 23:19:16 -0800 (PST)
Message-ID: <1df20d91-2d9b-4e9a-bdc2-2e38ef4cf8e0@suse.com>
Date: Thu, 10 Dec 2026 08:19:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] MAINTAINERS: add myself as reviewer for Arm system
 suspend
To: Stefano Stabellini <sstabellini@kernel.org>,
 Mykola Kvach <Mykola_Kvach@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall
 <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
References: <cover.1796719824.git.mykola_kvach@epam.com>
 <a97bd99556695bda273f6b8d6d1ab516d896dd2e.1796719824.git.mykola_kvach@epam.com>
 <6c6fcb03-0337-e921-cd9a-4804cc527fba@kernel.org>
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
In-Reply-To: <6c6fcb03-0337-e921-cd9a-4804cc527fba@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796887156-4CB565FD-2FA0E894/0/0
X-purgate-type: clean
X-purgate-size: 872
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 01:43, Stefano Stabellini wrote:
> On Tue, 8 Dec 2026, Mykola Kvach wrote:
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -291,6 +291,16 @@ M:	Rahul Singh <rahul.singh@arm.com>
>>  S:	Supported
>>  F:	xen/drivers/passthrough/arm/smmu-v3.c
>>  
>> +ARM SYSTEM SUSPEND
>> +R:	Mykola Kvach <mykola_kvach@epam.com>
>> +F:	xen/arch/arm/include/asm/suspend.h
>> +F:	xen/arch/arm/suspend.c
>> +K:	(host|psci)_system_suspend|HAS_HWDOM_SYSTEM_SUSPEND
>> +K:	\b(prepare_resume_ctx|hyp_resume|mmu_resumed)\b
>> +K:	\b(resume_cpu_context|RESUME_CTX_\w+)\b
>> +K:	\b(gic(v[23](_its)?)?|arm_smmu|ipmmu|scif_uart)_(suspend|resume)
>> +K:	\b_?ns16550(_delayed)?_(suspend|resume)\b
> 
> 
> I don't mind but this is a bit overengineered :-)

Imo all the K: should really go away, especially if the plan / hope is to
eventually promote R: to M:.

Jan

