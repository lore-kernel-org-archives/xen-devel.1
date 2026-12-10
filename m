Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C6A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5WZimJ8
Received: from list by lists.xenproject.org with outflank-mailman.1522862.1709855 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblo7-0006JS-TD; Thu, 10 Dec 2026 21:36:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522862.1709855; Thu, 10 Dec 2026 21:36:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xblo7-0006JL-Q1; Thu, 10 Dec 2026 21:36:07 +0000
Received: by outflank-mailman (input) for mailman id 1522862;
 Thu, 10 Dec 2026 21:36:07 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xblo7-0006JF-Bs
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 21:36:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xblo6-002ggm-Ob
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:36:06 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1b1b05-2eae-0a2a0a5409dd-0a2a45029c12-26
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:36:06 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1b1b46-4900-0a2a45020019-d155da33b9a8-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:36:06 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so6297766b.3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:36:06 -0800 (PST)
Received: from [192.168.50.2] ([176.104.242.158])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0985528sm15166766b.44.2026.12.10.13.36.05
 for <xen-devel@lists.xenproject.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 13:36:05 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796938566; x=1797543366; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bFuWevUg+IRKUwA72C0zl8nXXJtTev0h5aXb+obxRsk=;
        b=l5WZimJ8lWasv64CyKHpiEwXpunNDI09Ong0BVIjQkRE5sDglyf6pHwfeK7uQ37oP3
         VwCfYq12/J1Dw/XDZLrLKf/eCr5XGRWaEYKmZhKj9WnJemAdKWa5IAj9jXwF+qV0YEfS
         aG9K5nfnHCORBtsnHBL0IfYfIygcjAq0KurysXykF7dSbhktGDw3NFIiz2CgZi7AifEX
         ktn86AK5eDReY8O68r7eZLrckt1b3r0mLhuXq8oUel/S37kTWpBs2C3viVUSd3jr/kFu
         mxpgAS59WwgN1ckvHLEdI9ehzLWg5qmdC4FiVw0/C4y2Zh5VLldFh4e8mX96MI7B8HEF
         1tHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938566; x=1797543366;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFuWevUg+IRKUwA72C0zl8nXXJtTev0h5aXb+obxRsk=;
        b=tqeB61/J9kVRK2OKoNk40KQolRWMg0WFX/8Z9AZhFEOt5uF/AwNJhXXDA/vM//IIID
         BO0HdROdh/uIIs3AMN4YbrbPEFSgdTkHmiuuRI44855TiiEp2LIiLCeoQfGDeOq1Ljz/
         gXlIsVGVmGZWR+29H/TESOLj29Xm9mjvqwfKSJSK1OvvabC3jB1P7DzRcy9OD5Z38pMU
         mm4OUYdjvJsrfM9e5g0EJ4q9EVOrPjZSRWMc04QlyULpNQ8nwL/5KZuR1pN443qMBHBq
         m+mPaycOdL+zPOkfqUsKWmTT6aUyIJKlrsA2DkiE8JaalsCJo2LpRqP08Z+bPNYh+yVc
         Rihg==
X-Gm-Message-State: AB4q+uHhndHicxsFCFntQfSc8i+TMmACSga9yEiz/cVqWfY44aWnTnTr
	OzXm8o7ez0bkJUolQlMfEzjnYdZ0MiRzgfHlEWw9LVmM7/LSkjgGpQUQbpYkSA==
X-Gm-Gg: AZFdTZd3NM/dB1jxbFnTcYPcosFlzPdHcYuROkS1S9suUDVu5gzH0+OZdqzpe9lIRUX
	syvDGNMhZ0bji6AyyldsPQ68f1EK3jL5hvVZ0ECaZXZHiZ3t8mHyLKxBy7UAbVAE8tf1ccYRtdJ
	DcCB2eIKoBZxHJOoSK9Nlt5B7s2OxKZlrvThEYCvkFfZkzdCSuj9bUezfarKgw5OqXt3IITFo9G
	2d6tVazm3YLxBOS4ko/IX8Tlr4U7y9cIhd7I6StXi7YhHmrNWCHokwV9fUNl3ee+1qW/rfVNjcI
	HEizeVwFaKT49p07Wo8onGqSDXAs4K42CB3Maf7co+plfyLh9Y/1QIIMdXibv1sNRjfuYy9vyym
	M1xPAR+TRkV3JLr/hqNmmutlYuct4GXTz2vLKZiFzp05wIUa//bTwZ+OvBGh0AooFv3uVr8PDDt
	7+4RXpGlNHCrN9eVQKFiKkPmEWpLmO+JlN1rttfuFEkbGVRjoKHSnsFkkSzcdeGFw3Iei6ZDa9y
	nR8UNVFvfzlcK0xnb2kzeMcm9H4k/NEDM7hYpWIEEwKYS+CfJIwZqivDVsEjxqbolqyfo3fKU7q
	AWHQ1sLp7B7z92UXyyLmB4Q4o3ttKduZZnKQrp4=
X-Received: by 2002:a17:906:478e:b0:c55:8f4d:238a with SMTP id a640c23a62f3a-c55d113a1c7mr29863266b.20.1796938566155;
        Thu, 10 Dec 2026 13:36:06 -0800 (PST)
Message-ID: <68b1d69a-e63c-4aa9-8032-1db269ddb361@gmail.com>
Date: Thu, 10 Dec 2026 23:36:05 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: its: avoid truncating BASER table sizes
To: xen-devel@lists.xenproject.org
References: <20261210193613.410986-1-mykola_kvach@epam.com>
 <e90c25a9-1f24-487c-93fd-6ea80b1d67d0@citrix.com>
Content-Language: en-US
From: Mykola Kvach <xakep.amatop@gmail.com>
In-Reply-To: <e90c25a9-1f24-487c-93fd-6ea80b1d67d0@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796938566-F9F2A6C6-1B53E9F7/0/0
X-purgate-type: clean
X-purgate-size: 3094
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Thank you for the review.

On 10/12/2026 23:20, Andrew Cooper wrote:
> On 10/12/2026 7:36 pm, Mykola Kvach wrote:
>> An ITS can advertise up to 32 DeviceID bits and entry sizes up to 32
>> bytes. Storing the entry count and byte size in unsigned int can
>> overflow before the 256-page GITS_BASER<n> cap is applied.
>>
>> When the truncated table_size wraps to 0, only one page is allocated,
>> but (table_size >> BASER_PAGE_BITS(pagesz)) - 1 evaluates to 0xffffffffU
>> and sets bits [31:0] of GITS_BASER<n>, corrupting Size, Page_Size,
>> Shareability, and Physical_Address[31:12].
>>
>> Use unsigned long for nr_items and table_size (and matching UL constants
>> in min/max). The Arm64-only ITS driver can then represent up to 2^32
>> entries of 32 bytes and round the size up to an ITS page before capping
>> it at 256 pages.
>>
>> Fixes: 05238012b86d ("ARM: GICv3 ITS: allocate device and collection table")
>> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
>> ---
>>   xen/arch/arm/gic-v3-its.c | 9 +++++----
>>   1 file changed, 5 insertions(+), 4 deletions(-)
>>
>> diff --git a/xen/arch/arm/gic-v3-its.c b/xen/arch/arm/gic-v3-its.c
>> index 963647509e..6f1ba2eb74 100644
>> --- a/xen/arch/arm/gic-v3-its.c
>> +++ b/xen/arch/arm/gic-v3-its.c
>> @@ -494,8 +494,8 @@ static int its_map_baser(const struct host_its *its, void __iomem *basereg,
>>       uint64_t attr, reg;
>>       unsigned int entry_size = GITS_BASER_ENTRY_SIZE(regc);
>>       unsigned int pagesz = 2;    /* try 64K pages first, then go down. */
>> -    unsigned int nr_items;
>> -    unsigned int table_size;
>> +    unsigned long nr_items;
>> +    unsigned long table_size;
>>       unsigned int order;
>>       void *buffer;
>>       uint64_t cacheability = gicv3_mem_get_cacheability(its->quirk_flags);
>> @@ -533,9 +533,10 @@ retry:
>>       table_size = ROUNDUP(nr_items * entry_size,
>>                            BIT(BASER_PAGE_BITS(pagesz), UL));
>>       /* The BASE registers support at most 256 pages. */
>> -    table_size = min(table_size, 256U << BASER_PAGE_BITS(pagesz));
>> +    table_size = min(table_size, 256UL << BASER_PAGE_BITS(pagesz));
>>   
>> -    order = get_order_from_bytes(max(table_size, BIT(BASER_PAGE_BITS(pagesz), U)));
>> +    order = get_order_from_bytes(max(table_size,
>> +                                     BIT(BASER_PAGE_BITS(pagesz), UL)));
> 
> Not strictly related to your overflow case, but this logic looks wonky.
> 
> The min() in the middle is capping table_size at 256 pages, but what is
> the max() doing?  table_size was already rounded up to
> BIT(BASER_PAGE_BITS(pagesz), UL) in the first place.
> 
> So shouldn't this just be
> 
>      order = get_order_from_bytes(table_size);
> 
> with the max() dropped?

Yes, you're right.
I'll drop the redundant max() in v2.

Best regards,
Mykola

> 
> 
> I recently rewrote the get_order_*() functions to be more efficient
> (commit 9d7c9d171bc8), and there are a number of dubious expressions
> being passed in.
> 
> ~Andrew


