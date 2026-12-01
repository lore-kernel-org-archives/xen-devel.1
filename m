Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB458606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qN5/7dH6
Received: from list by lists.xenproject.org with outflank-mailman.1508426.1701336 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKg6-0007dv-2D; Tue, 01 Dec 2026 10:01:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508426.1701336; Tue, 01 Dec 2026 10:01:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKg5-0007do-VL; Tue, 01 Dec 2026 10:01:37 +0000
Received: by outflank-mailman (input) for mailman id 1508426;
 Tue, 01 Dec 2026 10:01:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xYKg4-0007cc-HA
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:01:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYKg3-00DcZD-Tc
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 11:01:35 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0e9af5-bab6-0a2a0a5309dd-0a2a450cb636-42
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 11:01:35 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0e9aff-f479-0a2a450c0019-d1558029d0ab-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 11:01:35 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so108481635e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 02:01:35 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b39b6sm931840605e9.12.2026.12.01.02.01.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 02:01:34 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796119295; x=1796724095; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wByzaI6MHLeVWyRahwxhMAp531koUzuUqCdIMlr5KGM=;
        b=qN5/7dH6dKnVyYz9CEcPof0mgi5YlQovvT/4b83xKFbGDVROXV2uEDCfSC7BvR/KE+
         tod98XpxdxK7qFgqbRe5RbPwLV7RiRE82MsO/7r65ET33RlT9YJM9DT6Tf+k65PLObnq
         c6KO687aqOKrkMWrPV/ymwPzksqJ/uOEcPSggKhFAMUN5To048isdY1wthUU5ifHoWME
         GPJvel7YyUpEsANnajCFYJEeEPYCueHW6ds4iO2KZbCWsTVwxXwgZCAxaxabiTezbhCT
         QjeJ6Lob+V2bPxDq0vuzL+907SZU72MT+eNzwa59FBHu3uMPNvl83xiHqp5U0luJyyee
         y2kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119295; x=1796724095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wByzaI6MHLeVWyRahwxhMAp531koUzuUqCdIMlr5KGM=;
        b=p6wyQUQqvmTU0LIY+fTTQcV06/CcFZPbcJiII0t70zVTm6kOhLhrp1F21lH7Q8DBkC
         vkWDcaDgSK5sZw8UmeyG7/rS1uinxxKwM4ULpU1SV1a1RDIwbJ4m/YYxZXItjQcVBKIo
         UoBmVQg/GSAl1Mlb99VMOhdxgCloDe8DsmIHXSb6uZ6sAUnFsA8q69PYh8OGws3pitWm
         OmFdFen/Xfm1tdaYWdiE+Zq48CPDheTr2bB/b/PZ78ZDTh6C3+Y5GAYvGyz0+tjHN6RN
         049Fiuynxx/JU8IuHmeK5k96/smWB6f+pf7CXocG/5kVxTy1Ndbh4+N632v7NFCROEcc
         2cZA==
X-Forwarded-Encrypted: i=1; AL+hErEiuab9BgeP3FFZDELTrtGxmsdplR6Z+KrYXaHtU1V+EgAOWX3qozmP8hxIjXnWriLbQGWSkqvxl4I=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9MlSnzyJuL3jK3n2jUeQdsUrAhlIUxsOZS6Bfh/e4Ht+3JUKNv
	fLBSq/SF8yeD3e7DMZatApgwzoVP5Khcq4FKN1jevEFBpnChZjq7Im56jZYf4Q==
X-Gm-Gg: AZFdTZdn6qXo7azwdP27LTJW20dL4CfOAfqD3YUxIqrVST1nM7UoA7q3Pq6mMa3leNB
	il7MH35CfneWC8g4F56/X8GXwOGTfc6TDL1A2MBnZoqj8iK7QAsxJvbzWgj/DgAnfnHPc/dp/a2
	c709QYFrib1ww9rDQBjDgn26i4bfl652uETD4zaXR3VQUGDtxbKCvW292zdtJ3Eqtn73ZwZZPyL
	vrnvCdJZVd5omnpq09BD6TdPiK3A7QUTTzHeShXQ/94hIV2yv7NTax6E86zOVktDzGNXvIxMY7b
	PABXW7+xz7e8thKUPDtp+uvVO4FHcddHG9vjACowaStAxSbZhFgIVxII5D1ZGpGharnCZj6mB30
	pG1pcSQ53spXuPxnvgVYvJ4aMCn+OL9EQ7Ma/01UpWKM9DEmo9vuO0L2LRcq9b6w9xzj/tuG9fI
	W4X1a1EYi3rpaVh6gq3iF7yHyLJoJKROkoPzR5oSVCWWkEn4sd+kfqFPVaFbTOfLMmewwLeX8FW
	SncYgIs1fizv1qJ5ac801RgpSsX0mR34UWCDutbcQngthi1YXfLZTFX/xppOY/RHuGRgKRDOuar
	w9CMvxALCJCe4MRqxn4TxyPFzJvX87tEpLhWLd3x1AUF2NoDq94e+zrPh+D8kJxIs4JIXuXQC6y
	p
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr726341965e9.24.1796119294866;
        Tue, 01 Dec 2026 02:01:34 -0800 (PST)
Message-ID: <41c0d0e9-c0ed-4960-9ada-794c0476a39f@gmail.com>
Date: Tue, 1 Dec 2026 11:01:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] memory: check incoming GFNs
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Community Manager
 <community.manager@xenproject.org>, George Dunlap <gwd@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <b159ce46-34a0-4d92-a629-1f35572cfb19@suse.com>
 <b2e61558-ba8e-4f19-b6c6-61d7250bc5bd@gmail.com>
 <3cbfee99-e2f8-4717-82e6-d86a758454e3@suse.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <3cbfee99-e2f8-4717-82e6-d86a758454e3@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796119295-50520A5B-EE811979/10/73395122804
X-purgate-type: spam
X-purgate-size: 5827
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 10:41 AM, Jan Beulich wrote:
> On 01.12.2026 10:25, Oleksii Kurochko wrote:
>> On 12/1/26 8:32 AM, Jan Beulich wrote:
>>> --- a/CHANGELOG.md
>>> +++ b/CHANGELOG.md
>>> @@ -10,6 +10,9 @@ The format is based on [Keep a Changelog
>>>     - XEN_DOMCTL_DEV_DT's, FLASK_[GS]ETBOOL's, FLASK_CONTEXT_TO_SID's, and
>>>       FLASK_DEVICETREE_LABEL's input string sizes need to include the nul
>>>       terminator.
>>> + - XENMEM_populate_physmap, XENMEM_decrease_reservation, and XENMEM_exchange
>>> +   now check input frame numbers more strictly (the former two in particular
>>> +   for alignment according to the indicated order).
>>
>> XENMEM_exchange now also checks alignment (input GMFNs always, output
>> GPFNs for translated domains), so "the former two" reads a little
>> inaccurate to me. Maybe something like:
>>
>>    - XENMEM_populate_physmap, XENMEM_decrease_reservation, and
>> XENMEM_exchange now check input frame numbers more strictly, in
>> particular for alignment according to the indicated order (for
>> XENMEM_exchange's output frames only when the target domain is translated).
> 
> This is getting too detailed for my taste. I already wasn't quite happy
> with the verbosity of the v3 change that George talked me into.

Fair enough. My point was only about "the former two", not about adding
detail. How about simply dropping it, which also makes the entry
shorter:

  - XENMEM_populate_physmap, XENMEM_decrease_reservation, and 
XENMEM_exchange now check input frame numbers more strictly, including 
for alignment according to the indicated order.

But I won't insist if you prefer to keep it as is.

> 
>>> --- a/xen/common/memory.c
>>> +++ b/xen/common/memory.c
>>> @@ -41,6 +41,18 @@

[...]
>>> @@ -853,6 +880,8 @@ static long memory_exchange(XEN_GUEST_HA
>>>            /* Assign each output page to the domain. */
>>>            for ( j = 0; (page = page_list_remove_head(&out_chunk_list)); ++j )
>>>            {
>>> +            xen_pfn_t gpfn;
>>> +
>>>                if ( assign_page(page, exch.out.extent_order, d,
>>>                                 MEMF_no_refcount) )
>>>                {
>>> @@ -889,6 +918,18 @@ static long memory_exchange(XEN_GUEST_HA
>>>                    continue;
>>>                }
>>>    
>>> +            /*
>>> +             * PV domains are known to pass arbitrary PFNs into this hypercall.
>>> +             * Therefore we cannot apply the alignment check there.
>>> +             */
>>> +            if ( paging_mode_translate(d)
>>> +                 ? !IS_ALIGNED(gpfn, 1UL << exch.out.extent_order)
>>> +                 : !VALID_M2P_RANGE(gpfn, exch.out.extent_order) )
>>> +            {
>>> +                rc = -EDOM;
>>> +                continue;
>>> +            }
>>> +
>>
>> I'm a little concerned about where this check is placed. By the time we
>> get here, the input pages of the chunk have already been freed and the
>> output page has already been assign_page()-d to the domain. Taking the
>> "continue" path then leaves that page owned by the domain but neither
>> entered in its P2M nor (for PV) reported back to the guest, while the
>> chunk as a whole is reported as not exchanged even though its input
>> GFNs are gone already.
>>
>> I realize this only hurts the misbehaving guest itself, and that the
>> existing -EFAULT / guest_physmap_add_page() failure paths end up in the
>> same state. Still, for a plain invalid argument it would seem nicer to
>> fail cleanly. Would it be an option to also validate the chunk's output
>> GPFNs before the point of no return (i.e. read them once there purely
>> for checking; by 'the point of no return' I meant "* Success! Beyond
>> this point we cannot fail for this chunk." in this function), keeping
>> the check here only to cope with the guest changing the values in between?
> 
> What I'm missing here is an alternative placement suggestion. Right now
> the validation happens at the earliest possible point (i.e. right after
> reading from guest memory). Moving the check earlier would mean we need
> to read the value earlier and then store it somewhere. Which in turn
> would mean another memory allocation, which we'd like to avoid.

What I had in mind is reading the output GPFNs of the chunk twice: once 
up front purely for validation (discarding the values), and then again 
where it's done now, with the check you add retained there only to cope 
with the guest changing the values in between. Something along the lines 
of (at the top of the per-chunk loop, ahead of "Steal a chunk's worth of 
input pages"):

         /* Validate the chunk's output GPFNs before doing anything. */
         for ( j = 0; j < (1UL << out_chunk_order); j++ )
         {
             xen_pfn_t gpfn;

             if ( unlikely(__copy_from_guest_offset(
                      &gpfn, exch.out.extent_start,
                      (i << out_chunk_order) + j, 1)) )
             {
                 rc = -EFAULT;
                 goto fail;
             }

             if ( paging_mode_translate(d)
                  ? !IS_ALIGNED(gpfn, 1UL << exch.out.extent_order)
                  : !VALID_M2P_RANGE(gpfn, exch.out.extent_order) )
             {
                 rc = -EDOM;
                 goto fail;
             }
         }

At that point nothing has been stolen or allocated yet, so "goto fail"
leaves the guest in exactly the state it was in before the chunk, and
nr_exchanged correctly reflects that.

The cost is one extra copy_from_guest per output extent. If you think
that's not worth it for something that only hurts a misbehaving guest,
I won't insist. In that case:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

~ Oleksii

