Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3309606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slsfA+kl
Received: from list by lists.xenproject.org with outflank-mailman.1553754.1724999 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjJCQ-00067T-UT; Thu, 31 Dec 2026 16:40:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553754.1724999; Thu, 31 Dec 2026 16:40:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjJCQ-00067M-Rp; Thu, 31 Dec 2026 16:40:22 +0000
Received: by outflank-mailman (input) for mailman id 1553754;
 Thu, 31 Dec 2026 16:40:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xjJCP-00066z-Nv
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:40:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjJCO-002LRL-Kp
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 17:40:20 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b36850a-2eae-0a2a0a5409dd-0a2a4508ecb4-42
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 17:40:20 +0100
Received: from [209.85.218.52] (helo=mail-ej1-f52.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b368574-f659-0a2a45080019-d155da34b92a-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 17:40:20 +0100
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so1083948666b.3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 08:40:20 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65ddf3sm1094081666b.72.2026.12.31.08.40.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 08:40:19 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798735220; x=1799340020; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X0Nt1tqn2M5rzk7TOTzQ40jmUl7wkDXtREmd2bw06Cc=;
        b=slsfA+klHEwpY5r/MuyWQVbNfXIgZFpqQvN8NA8eWKoYb5mQS/Z0a1yrPovMQSUXDy
         qPELRem2VaVVcg6wvKJUYnAfeVxbTYCC1SCas9wdqNCewcFrXu4bihphumIyj1HXnJm9
         J6KuG1/7m0/vYi/RlrT7EzZgoSj3kaxjcODsNDxu+CQzTIlSu7Wlnymnh19vp8bQWrN2
         n0WR43kCNTefMC8BCVngxGMqDqCxKy47HUThpvAc/HgoixXw6ATKVb8P5Jg/7jBRyzQP
         1waKYVfGopPBPCTomUlm3QspMuZ4Br8ZottByhvgaroB09dMg0Y4x3eBvu//V5TlpPAE
         p75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735220; x=1799340020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X0Nt1tqn2M5rzk7TOTzQ40jmUl7wkDXtREmd2bw06Cc=;
        b=UmmDBeYsCxytmTCdXGgf8A3a8/Q6Pe55YgeGuussZbOg2D0uc0OxOYNjAr1l1FXf5c
         CWkpL8DftUm2qLk7CLgcc25Avr2cqv6h6I5eGtrz16TLy7qGK/PaQtL8um2eE8Zsu6PT
         WOZqv/M8grPudPESSa/6/NX7IgK/TaRKWyuvVL87k+wecs/eVX2FoddVZmY8FYFObDDX
         grsqsWnXeoifAXDT18GtOFMgngJxqpzFG21fj1lmGHFEU80QevLu7q9KP6gBDQmJWFxR
         cTEiqd3FYXqZeUncI1iEx5QilaL4Z63xV2X8C2yfJhD0gLmC9XNT7kPrXI5M6kFy8H+r
         Yv1g==
X-Forwarded-Encrypted: i=1; AL+hErHlYcG3+nD8eprRkcTev5/RiFeZ4DP2zeR+IA5kYELXoDsQjXu+w03GfGMRvCKrINW0it5s6tPpSrA=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFlFlm6wz4LhZFZG5Zej8Uh5fv+LPZ7C38/Gg5TP3ffn/2Rf0FJ
	fUZp+UcncYAPaY4y/SJKgWo0vy5+SrgaD2SJJ9+OvymI7dWEwGkkYUMG2SYTBg==
X-Gm-Gg: AZFdTZfValFNCSHaIwtsk39UilndkupmqVcYVhD0YRGS6KpsNz8pAogogiRsUH9yZLm
	bMXtSrjAi4mBIhl/hh9+0BV+JNvxC3729XsKf5ETvxqdke/vOtx+NtkBPKA8YHTGPFGj3ip2W9j
	hnVUd/jkf0f1Fe32NJ7VEE09dO8ENeL6x9a0xBwMgcu/v2m8OWyJfTNS3AGQYM85aonmMcMM+BX
	BsikhJbvqCCAlPtSsCn3jl8e21Gum2EG4wYaqlQDXlgSgRdNBEm+d3QhGQXIn3t4hknDKXU6UKr
	uqGB9EuG+0hlC0N1/nirTNGyIePAV7gu9xHhtvt/hfb1PyT+uWvNHP6t/k9BuLRgqX9xcA+CxaY
	zXhbe3nXq1DnDntQkOdGo+YwRax4KOVJwUXhzZQfPLgDvOnEiLM6sLiCHJDwWiGAEs+d2trx/gN
	5aBw4NRUp172c9E74NUOvU6J2Gi80sG9gfeKxKGgbWcriWSeCKcWjBH6XAKaEloYL7MBTvyyQ86
	aXvWtlMyyCocjnq1/zoW8gP14MSaAuogzqR+QdVsV1DNB9pVLPaxPAMYRPovZL/HwDzSMMHozBb
	WhbDpXd0ceHoNAwCL971sjOnllLBhpiPM4xdDEvSnlHSq+i4BguwRFIipSUfTfkpIjk8l8zR9UV
	uzd3F1CWxBe+1VXaON8sVwCA=
X-Received: by 2002:a17:907:3e83:b0:c56:8917:e372 with SMTP id a640c23a62f3a-c59ea5fd551mr1729405166b.3.1798735219951;
        Thu, 31 Dec 2026 08:40:19 -0800 (PST)
Message-ID: <cb666625-67ea-4ead-862a-012f10ad8cc8@gmail.com>
Date: Thu, 31 Dec 2026 17:40:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 16/39] xen/riscv: add guest instruction read helper
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <1891821f70292cad88882bab4d4dbe1cef4d06c6.1798106449.git.oleksii.kurochko@gmail.com>
 <1798731804.8631fc262581453bbf619ec5b2062170.1a2ccc52e560005f1c@vates.tech>
 <1798733452.8631fc262581453bbf619ec5b2062170.1a2ccde56440005f1c@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798733452.8631fc262581453bbf619ec5b2062170.1a2ccde56440005f1c@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798735220-CD34D87B-B9923C8A/0/0
X-purgate-type: clean
X-purgate-size: 3169
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/31/26 5:10 PM, Baptiste Le Duc wrote:
> 
> 
> On 12/31/26 4:45 PM, Baptiste Le Duc wrote:
>>> [ ... 28 lines skipped ... ]
>>> Changes in v5:
>>>   - Report an access fault taken while reading an instruction as an
>>>     instruction access fault, as is already done for a page fault.
>>>   - Leave only the hlvx.hu accesses in asm(), each done by the new
>>>     read_guest_insn_parcel(), and check for a compressed encoding with
>>>     INSN_IS_16BIT() and combine the two parcels in C.
>> Great.
>>> [ ... 137 lines skipped ... ]
>>> diff --git a/xen/arch/riscv/include/asm/guest_access.h b/xen/arch/ 
>>> riscv/include/asm/guest_access.h
>>> index e94aa838a3..ea9c7906e8 100644
>>> --- a/xen/arch/riscv/include/asm/guest_access.h
>>> +++ b/xen/arch/riscv/include/asm/guest_access.h
>>> @@ -5,6 +5,7 @@
>>>   #include <xen/types.h>
>>>   struct domain;
>>> +struct trap_info;
>>>   unsigned long raw_copy_to_guest(void *to, const void *from, 
>>> unsigned len);
>>>   unsigned long raw_copy_from_guest(void *to, const void *from, 
>>> unsigned len);
>>> @@ -25,6 +26,34 @@ unsigned long raw_clear_guest(void *to, unsigned 
>>> int len);
>>>   unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, 
>>> void *buf,
>>>                                    unsigned long len);
>>> +/*
>>> + * Read an instruction from guest memory
>>> + *
>>> + * @guest_addr: Guest address to read
>>> + * @xlen: Effective XLEN of the guest, 32 or 64. The addresses read 
>>> are taken
>>> + *        modulo 2^XLEN, as by the guest's own fetch.
>>> + * @trap: Output pointer to trap details if something went wrong 
>>> during read.
>>> + *        It must be zero-initialised by the caller: it is written 
>>> only when
>>> + *        an access faults, so trap->scause == 0 on return is what 
>>> tells the
>>> + *        caller that the read succeeded.
>>
>> That seems a bit odd: as mentionned previously caller forgetting to zero
>> @trap would get a bogus failure, and the second parcel wouldn't be read.
>> I'd prefer to have read_guest_insn() take an unsigned long *insn and
>> return 0 in case of success and 1 otherwise, with @trap only being
>> meaningful on failure.

There is a single caller, insn_fetch(), and it zero-initialises the 
structure, so I'd rather keep the interface and keep the requirement 
documented. To catch a future caller which forgets to, I can add
   ASSERT(!trap->scause);
at the top of read_guest_insn(). Would that work for you?

Of course, I will update the comment too as ->scause is zero it is 
effectively we care about here.

Alternative, is just each time set trap->scause = 0 inside 
read_guest_insn() at the start.

> Btw we shouldn't we use unsigned int *insn?

If you mean the insn out-parameter in your suggestion: yes, it would be 
unsigned int, as an instruction read here is at most 32 bits wide (and 
di->insn is already unsigned int). The same goes for the current return 
type, so I can make read_guest_insn() return unsigned int instead.

Thanks.

~ Oleksii


