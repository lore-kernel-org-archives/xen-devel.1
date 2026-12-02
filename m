Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFEA606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:49:23 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1510494.1703243 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYipg-0002jh-A3; Wed, 02 Dec 2026 11:49:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510494.1703243; Wed, 02 Dec 2026 11:49:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYipg-0002ja-7V; Wed, 02 Dec 2026 11:49:08 +0000
Received: by outflank-mailman (input) for mailman id 1510494;
 Wed, 02 Dec 2026 11:49:07 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien.grall.oss@gmail.com>) id 1xYipf-0002jU-LN
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:49:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYipf-00B6th-1p
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 12:49:07 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <julien.grall.oss@gmail.com>)
 id 6b1005ac-2eae-0a2a0a5409dd-0a2a450ac426-12
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 12:49:07 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <julien.grall.oss@gmail.com>)
 id 6b1005b2-f2d2-0a2a450a0019-d155dd2be872-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 12:49:06 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so7500253f8f.2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 03:49:06 -0800 (PST)
Received: from ?IPV6:2a02:8012:3a1:0:992f:cc37:b753:e118?
 ([2a02:8012:3a1:0:992f:cc37:b753:e118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm78984709f8f.16.2026.12.02.03.49.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 03:49:05 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212146; x=1796816946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+4OyLc4XkSLEiuERuYPV4Bi+7v/g6JHCgUq2letInI=;
        b=la8Lz1ZUTvIRQvCPeJykpSa7hytCiQOHdLFvlbpSdHU7pgr72kTEBt4+e9TTIRfy5e
         d5fe+j8v5ZhbLFlkSAi2+2KT/2Htu6JYyRjpWGFS210/UKcLVdnWY+aT6PqxZUcibl37
         tidRtPXJgw7OMweJzHsYb+35kEDij6gML0wjhaGx//I4u0TNg4I0PcLIk97vepEyoK5b
         Dj0fkcU1wkHtfXPDag3RgH8Dfsqy5oRIyYLcC3U9QQUMsvZ/b9lw7fVfSKreRVZz1DbB
         lWlYsFs63gaHwN8S4V0p0KEWEiJimU5iFnIFP766LBUSwmG5okl/kFNCuQW8c14+M1tf
         0YKA==
X-Forwarded-Encrypted: i=1; AL+hErGUtN+beeIZ9dXGe/sA4wSHXihT/jYPXKsI2BHXhA9yepFiBI4KVO6xFtRjPwIaaqBqxE6rBb9G1Oo=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+9srrRaEHFJC+IoA8Bty71sz+9qJv/kvemauoZ5REvYD8kqBMt
	9RD8mlzji3y5LJ+5E2XKxdFqNMyQG7UymMWNsCSmVZbRvHub3/dl1+QS
X-Gm-Gg: AZFdTZf7IJjZUWHh/rDWUcDPxYTNWIn0gRGQM2i02igpE1EUHuZZN955IbGyTwIRPrZ
	inY0e2wlcCeab0DTxWEcn+q0cHtHk1xel/H4vlJmNxKMvGQc1NjED1AZpSmBu0llGxE7ZkXsKiA
	uPdfPgrxCybG++CbGazypnpav+Wk/eCEYRQBFukkKktDYpQKGeulkSijbQGOGjAtkahGyq6CUNr
	Qs0RgGkoIvFn/15SB9GbJDmSyA41lKDL4b3bdCP+QHoXyZf1MFV+bF899NUkMonvwM0MVNa/b+n
	hniftqmZcUeqqye7gTIiyi+g2iwK1J20xkmcRjGrJRmOVrC/AnGj5R8PzvQOdnij08AWKrCukPC
	EO4K+xEHJ80R7Z1m6e+A+MP+g5dQrySekz0gV2SqBPqpCxk6dPg+5JCvijUAhopUnxaFg7pPvzA
	6oUOQkss6pmdfEzCbeh3ruKs3+ConDeswHyvz2gQrSV3HvlYijUD87sWPcGmsQLh4Glj8Jt3LJP
	jy7XzLTwqbbQNWPg9xhHoaLGSduO6KX139dEIc0neTv4bvdI+oxI5l9iCb9TT8GLN/W1z+HS7FH
	rCdXsPKlHz1xzoXWWXzTXhcncqg1VhNJ1qjePRjx5cYmPimbqD12Nj2la7zMwYBfKaVa+PgOJa3
	LAThcmQ==
X-Received: by 2002:adf:e010:0:10b0:4a7:518f:bea6 with SMTP id ffacd0b85a97d-4abb3a4d2b1mr56652696f8f.28.1796212146217;
        Wed, 02 Dec 2026 03:49:06 -0800 (PST)
Message-ID: <20978813-bfb9-4645-b5a3-08ad10d5f12a@xen.org>
Date: Wed, 2 Dec 2026 11:49:05 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] xen/arm: p2m: split level 1 foreign superpages for
 preemption
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>,
 xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261130164324.47726-1-gabi.qs.mail@gmail.com>
 <20261130164324.47726-3-gabi.qs.mail@gmail.com>
 <4f2643a0-4f1e-430e-8a95-384d540eec84@xen.org>
 <DNA776LLIKOK.11AV9825YHM44@gmail.com>
Content-Language: en-GB
From: "Grall, Julien" <julien@xen.org>
In-Reply-To: <DNA776LLIKOK.11AV9825YHM44@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1796212146-58FC6CFC-DE0E63DC/0/0
X-purgate-type: clean
X-purgate-size: 4272
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 02/12/2026 11:08, Gabriel Quintáns Souto wrote:
> On Wed Dec 2, 2026 at 11:06 AM CET, Julien Grall wrote:
>> Hi Gabriel,
>>
>> Thank you for the series.
>>
>> On 30/11/2026 16:43, Gabriel Quintáns Souto wrote:
>>> Static shared memory can create 1GB foreign mappings, as
>>> p2m_set_entry() picks the mapping size based only on alignment.
>>> p2m_put_page() doesn't have a put for level 1, so the references of
>>> such a mapping are never dropped, the pages are never freed and
>>> destroying the owner never completes.
>>>
>>> Putting the references of a 1GB block at once would take too long
>>> without being able to preempt, since relinquish_p2m_mapping() can only
>>> be preempted between entries. By changing the order to 2MB,
>>> __p2m_set_entry() can split the superpage and therefore put 2MB
>>> blocks, allowing the preemption check in relinquish_p2m_mapping() to
>>> work properly. For that, the check also needs ">=" instead of ">".
>>>
>>> Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
>>> ---
>>>    xen/arch/arm/mmu/p2m.c | 19 ++++++++++++++++++-
>>>    1 file changed, 18 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
>>> index bc6d196..e7a27db 100644
>>> --- a/xen/arch/arm/mmu/p2m.c
>>> +++ b/xen/arch/arm/mmu/p2m.c
>>> @@ -1595,6 +1595,13 @@ int relinquish_p2m_mapping(struct domain *d)
>>>              start = gfn_next_boundary(start, order) )
>>>        {
>>>            mfn_t mfn = p2m_get_entry(p2m, start, &t, NULL, &order, NULL);
>>> +        bool split = false;
>>> +
>>> +        if ( p2m_is_foreign(t) && order == XEN_PT_LEVEL_ORDER(1) )
>>> +        {
>>> +            order = XEN_PT_LEVEL_ORDER(2);
>>> +            split = true;
>>> +        }
>>>    
>>>            count++;
>>>            /*
>>> @@ -1602,7 +1609,7 @@ int relinquish_p2m_mapping(struct domain *d)
>>>             * foreign mapping.
>>>             */
>>>            if ( (!(count % 512) ||
>>> -              (p2m_is_foreign(t) && (order > XEN_PT_LEVEL_ORDER(2)))) &&
>>> +              (p2m_is_foreign(t) && (order >= XEN_PT_LEVEL_ORDER(2)))) &&
>>>                 hypercall_preempt_check() )
>>>            {
>>>                rc = -ERESTART;
>>> @@ -1621,6 +1628,16 @@ int relinquish_p2m_mapping(struct domain *d)
>>>                 */
>>>                rc = __p2m_set_entry(p2m, start, order, INVALID_MFN,
>>>                                     p2m_invalid, p2m_access_rwx);
>>> +            if ( unlikely(rc == -ENOMEM && split) )
>>> +            {
>>> +                /*
>>> +                 * Shattering the foreign superpage needs a page from the P2M
>>> +                 * pool. If none is left, remove the whole superpage at once.
>>> +                 */
>>
>> Wouldn't this re-introduce the long running operation you were trying to
>> prevent?
>>
> 
> With the whole series applied, relinquish_p2m_mapping() shatters the
> 1GB mapping into 2MB mappings, and then calls __p2m_set_entry() on
> each of them with preemption. It only falls back to the level 1 put
> handler if the P2M pool is exhausted, which should be rare.

My concern is a guest could trigger the P2M pool exhaustion if the pool 
was not properly sized. This would be a DoS and therefore a security 
issue. I don't think it is acceptable even if this is rare.

> 
>> But I think it is not great to require memory when tearing down the
>> domain. I would prefer if we consider dropping support for 1GiB foreign
>> and always force mapping with 2MiB.
>>
>> Cheers,
> 
> IMO it's better to keep 1GB foreign mappings, since forcing 2MB
> changes how any 1GB aligned static shm region is mapped and loses
> the benefit of 1GB blocks. The memory needed at teardown is one page
> from the P2M pool per 1GB foreign mapping, and if it isn't available
> the fallback still puts the pages.

I agree that 1GiB mapping is better. However if I have to choose between
security and performance, I will always choose the former.

> 
> That said, if you still prefer forcing 2MB, I'll do that in v2.

Unless you can make 1GiB removal safe in all the cases, we should force 
2MiB mapping.

Cheers,

-- 
Julien Grall


