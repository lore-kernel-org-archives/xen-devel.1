Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9CD606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=P8lOQIyL
Received: from list by lists.xenproject.org with outflank-mailman.1508438.1701346 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKkV-0008GY-OB; Tue, 01 Dec 2026 10:06:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508438.1701346; Tue, 01 Dec 2026 10:06:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKkV-0008GR-K7; Tue, 01 Dec 2026 10:06:11 +0000
Received: by outflank-mailman (input) for mailman id 1508438;
 Tue, 01 Dec 2026 10:06:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xYKkU-0008GL-Cp
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:06:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYKkT-007D7C-I1
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 11:06:09 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e9c0f-e002-0a2a0a5209dd-0a2a450ab6ce-16
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 11:06:09 +0100
Received: from [209.85.221.47] (helo=mail-wr1-f47.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e9c11-f2d2-0a2a450a0019-d155dd2fb470-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 11:06:09 +0100
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so8320116f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 02:06:09 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b205443sm73989519f8f.39.2026.12.01.02.06.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 02:06:08 -0800 (PST)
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
        d=suse.com; s=google; t=1796119569; x=1796724369; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFPzBjtnyZmCrDtxs9Qkv9pegCAyzUXWsXwhYqtfsb4=;
        b=P8lOQIyLSILWbhYJhXTHOm2itxDgmj4UAyTq1gbdRlQYeplmEqMxFdlYPvu4GYuZOz
         m+xdBRmCiO4ViHJJ8lc5NfJ/eaJyeccDwqPyAaN74RCdLKTf3Ei4Yuvg3MmWJ6nLE0pp
         GVDhL618ai8BIXkAlyAX26Sr3k8e+8yTP7u/EKv7gg6AhKvB23dt8UdS9dgsLQn1bb7+
         qxd8USpHjJ4pGMbS1uEXewAohTNgxfNyFw4PTBNRby/MAwkylceGVKfhRytwNG8nq15s
         6sh/NFp7gGR8NiP+tXNJGaQ/Ax+RBwdfTtNI4ix3/8u9+DQ+Jm6JIiTWapoMjPTap9vh
         cUFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119569; x=1796724369;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFPzBjtnyZmCrDtxs9Qkv9pegCAyzUXWsXwhYqtfsb4=;
        b=cBkrYPkS3jcKIE1KEs6/5Dbn26IkDubkDIiJj3F2k6EQTm1rLhyL7/PUs48fC1xwrw
         RbuAnKHzdnCIvQsxeywnH+U7P7Ct9DBZ4ODjylTGWBXTFdD6T9aK9mdLuULUa+9vcJBA
         /jhaZ/noZTwmjzF1F1gl0btvMh4g0UCY0jvXvTfCTbFfonkgr/2qPV4Q8TLQGL08ksRQ
         MRM1VFQYs+0fGymreQdgzZjhJoJvW0X6dJEGXweo1SC/wovkZ/ozegwkbvyeBJXRSICF
         uLUKK5z6Wnav0DY1BcJPssrfuniQzwqxt0ghwy5sFNSy+5cG8CAm0b+w0BqUnh4VbPtT
         nqnA==
X-Forwarded-Encrypted: i=1; AL+hErH2UIZw6/cjZSQVq2Mk3E1Hb8rnfa3JzZdKiKQgh5Bp1FasN6arzS11w0H5iJBIlB7sRcsfbsDqsfM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+kMHgiw2dZKPeuTR6MTIZqQjUN7tMcgEuGAx86ZBuUB2nRzh9B
	sCDq4gUISPPSusrnDHc3FMBn+3G10K0GPq0jEsxwH+BZIpPp6Ek+ZWmIfwBx528jUQ==
X-Gm-Gg: AZFdTZcn987LGc8HxoefogKwOMcZwY5IAPbTS/DovPHwdqu4JT2bHRSawi6Kcfc0cgY
	j/XOggTYHTt6WycR9r8oLfbfcOwfFDDA8EtuRa2wOmHspfLrmMyV7i4YwVatiRSxrfjiflwJT9+
	PN/6uAz2WwVT4aq0RidCExIlX1KGT5eUITHreqhybm4GAFIrUcLsJ6Olqi03tHysvIZEIZnEWVW
	cvXQxgaZZhrGHwKUJu6f5ePTdcGZo/duApYOx4klGACBtJhdNIPM77CXAAybi17J7IPHoDwCXvO
	kRQhl8Y9lL3Iox55du1wGwmpTB+ePc42jvMNu9/f6VSVCXZKZxCdkr0YJ2XUd449q8Rg9s9xCtk
	aH0dcmlQlhH5XynPq6TFUUbR8BeiwvlKBx1099sih4LhGfNxf5WTJdVySU+4toKY+ISaMLeLG1s
	+9dofgAQ0q/8tSIR40wK0R1Nzm26WQ9AOeAGsatobb7wRVLLSnRM0SrrtxrEhyyBLoXgnwE9eJd
	3/9CBSOvY+EV0RXX2UrPA9xg8/q6vNUJiGDTUkHYN4OCruEvVjerUWhI6qDDOrSab1aIs6YnFNl
	DlSWX4J1qluP/5OaZw1iwWKuIPFi/Y3xIiU/qdO524jIXFtue00/eOe276bM5b8ZpaIuJ655iN3
	HbaU5St60rDmspGrr
X-Received: by 2002:a05:6000:290b:b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4b7836306d3mr48666157f8f.16.1796119568814;
        Tue, 01 Dec 2026 02:06:08 -0800 (PST)
Message-ID: <422cb4de-2a81-4428-8c43-5b67c92e953d@suse.com>
Date: Tue, 1 Dec 2026 11:06:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] memory: check incoming GFNs
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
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
 <41c0d0e9-c0ed-4960-9ada-794c0476a39f@gmail.com>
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
In-Reply-To: <41c0d0e9-c0ed-4960-9ada-794c0476a39f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796119569-504CFCFC-804B0642/10/73395122804
X-purgate-type: spam
X-purgate-size: 3479
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 11:01, Oleksii Kurochko wrote:
> On 12/1/26 10:41 AM, Jan Beulich wrote:
>> On 01.12.2026 10:25, Oleksii Kurochko wrote:
>>> On 12/1/26 8:32 AM, Jan Beulich wrote:
>>>> @@ -853,6 +880,8 @@ static long memory_exchange(XEN_GUEST_HA
>>>>            /* Assign each output page to the domain. */
>>>>            for ( j = 0; (page = page_list_remove_head(&out_chunk_list)); ++j )
>>>>            {
>>>> +            xen_pfn_t gpfn;
>>>> +
>>>>                if ( assign_page(page, exch.out.extent_order, d,
>>>>                                 MEMF_no_refcount) )
>>>>                {
>>>> @@ -889,6 +918,18 @@ static long memory_exchange(XEN_GUEST_HA
>>>>                    continue;
>>>>                }
>>>>    
>>>> +            /*
>>>> +             * PV domains are known to pass arbitrary PFNs into this hypercall.
>>>> +             * Therefore we cannot apply the alignment check there.
>>>> +             */
>>>> +            if ( paging_mode_translate(d)
>>>> +                 ? !IS_ALIGNED(gpfn, 1UL << exch.out.extent_order)
>>>> +                 : !VALID_M2P_RANGE(gpfn, exch.out.extent_order) )
>>>> +            {
>>>> +                rc = -EDOM;
>>>> +                continue;
>>>> +            }
>>>> +
>>>
>>> I'm a little concerned about where this check is placed. By the time we
>>> get here, the input pages of the chunk have already been freed and the
>>> output page has already been assign_page()-d to the domain. Taking the
>>> "continue" path then leaves that page owned by the domain but neither
>>> entered in its P2M nor (for PV) reported back to the guest, while the
>>> chunk as a whole is reported as not exchanged even though its input
>>> GFNs are gone already.
>>>
>>> I realize this only hurts the misbehaving guest itself, and that the
>>> existing -EFAULT / guest_physmap_add_page() failure paths end up in the
>>> same state. Still, for a plain invalid argument it would seem nicer to
>>> fail cleanly. Would it be an option to also validate the chunk's output
>>> GPFNs before the point of no return (i.e. read them once there purely
>>> for checking; by 'the point of no return' I meant "* Success! Beyond
>>> this point we cannot fail for this chunk." in this function), keeping
>>> the check here only to cope with the guest changing the values in between?
>>
>> What I'm missing here is an alternative placement suggestion. Right now
>> the validation happens at the earliest possible point (i.e. right after
>> reading from guest memory). Moving the check earlier would mean we need
>> to read the value earlier and then store it somewhere. Which in turn
>> would mean another memory allocation, which we'd like to avoid.
> 
> What I had in mind is reading the output GPFNs of the chunk twice: once 
> up front purely for validation (discarding the values), and then again 
> where it's done now, with the check you add retained there only to cope 
> with the guest changing the values in between.

Even with the checking duplicated I think it is a bad idea to read twice.
The 2nd read could also fail (when the 1st didn't), resulting in the same
(pre-existing) issue that you described.

> The cost is one extra copy_from_guest per output extent. If you think
> that's not worth it for something that only hurts a misbehaving guest,
> I won't insist. In that case:
> 
> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks.

Jan

