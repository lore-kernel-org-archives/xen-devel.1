Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997C6606A332
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XYSqS4UG
Received: from list by lists.xenproject.org with outflank-mailman.1508408.1701319 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKME-0003xw-As; Tue, 01 Dec 2026 09:41:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508408.1701319; Tue, 01 Dec 2026 09:41:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKME-0003xp-6A; Tue, 01 Dec 2026 09:41:06 +0000
Received: by outflank-mailman (input) for mailman id 1508408;
 Tue, 01 Dec 2026 09:41:04 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYKMC-0003xf-J6
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:41:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYKMB-007DDC-FJ
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:41:03 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e9624-bab6-0a2a0a5309dd-0a2a45078d16-40
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:41:03 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e962f-b4ea-0a2a45070019-d155dd29d085-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:41:03 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso10275036f8f.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 01:41:03 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm76703291f8f.59.2026.12.01.01.41.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:41:02 -0800 (PST)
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
        d=suse.com; s=google; t=1796118063; x=1796722863; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GHfaXX5Sk7LqStqMHPhzGsyAZxBRxj0ZC5hYDPIX6Ko=;
        b=XYSqS4UGBjcWuIAPdbr1MIRRezhutHnWwiCg1L1bTnEVH9AIDszlmE7MtqcchsG8AN
         eF5BsJAogBN5B73MXzeIst8l6aoKJXXmwuStzKkOZt+cC0o8Rm7BuAmDOiGCM69qzwXd
         RbLrxBbHniNfhDhXhDjLt3pOz8gpntkYC7f/iC/Zv10WNaBAQ/Nr7IfWgQziRGSptZyS
         mmkTixTuMpAqjr6xTtG8lN7qTnb+XyyGlgOFNHWRDwvRdDEB7tiyFQuGgxhV9T9ReAyY
         7Q/0hiuG8XI2PwyvvmN1nrKq7HFLhiVFZZcDBEzQSyK18J6l4KTPzN9cWh9pVsgHdiqA
         5N9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118063; x=1796722863;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHfaXX5Sk7LqStqMHPhzGsyAZxBRxj0ZC5hYDPIX6Ko=;
        b=JuoZjc+gv5Qy/2I+xJK2NBo1JqHQOQedmXtRJefIVBwWDlFECVPpfNek+29tuuWbLJ
         I6l3CLFtxl52rtG3O0ZN//adEGK7PjVmezGz8WvlvaGXmwisqMDWP3rQkjoAIcvA9MwZ
         uHNm2CD/NqCtdW9HTxYhsSp1JUu7eUCuueW3/XeATTP3bbU5CZjJsNlSuIuGqvPuDuI5
         BHA6PoQtvq3gwWP+fhuyDGkcQm6dW5KIf3kN/yf+XluIgcFe4jFFqQrrmSIYE+84UT3E
         j8LHIgQmpJzRT95k/pYfZn1qEMN0LL7wFQTdb9sH0D6GbqCUkXNm2D1ztuR3vWmUeg8b
         lDZw==
X-Forwarded-Encrypted: i=1; AL+hErGI9GKfMopIdyn5gGqEUghjljqr8sGu0qGxmlYwG8QyUT7fBj9MtGA+41fH+a8j+xLg67XPtY4nozs=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/+eo/i/pJUuatMuhCKJKsh7IxxBtUiar8F0nUTBy3F3AwD0mAY
	y+0qoSVlX+XuaF57VscLcKkHgZm8Twm0hZZwR3c9mi9pOwxItdlHAKieCitclt7l+FkaKB0K6KI
	xusar8A==
X-Gm-Gg: AZFdTZdy+fScqcB45AVDfthXTkofaIRBvaZjX5eYFzSeVzVdB/rvKa4b2rNZkdx4F0g
	7LCsif7FOOKYjkZzDR2mr8UGqc7VWDqhqzR8qs95lKz7e5EKpz+trEiLGnmf/S/bL6fndoKdoCe
	Hh0TbQIxCBntFwDwLKFYZCCr7MAOT3b2n7wxZNXQ6j/bpq+Qd2XLHdBNKqUkiAr3IGTg6atSpOo
	BEdQbLxpOvG+cFTOA5J1yM/l1Irsa3XrV55bREE1PrVUVRCzX3+Z1WyImdarxhB90Yfdy6rmcaB
	HHLBH5ebPLsH799Co9v6GcAgk4URG1C6HbjxJJO1M/XgZjcHOri+Ajwjih8ODtpzxFoo+JFaRH+
	WBEVuekXjF/ARTmApBxHcaFLQ6pWTlvy0r/zXc3kxMMuc+JyTJJfA4xwtlD3Vx70bCVo+oy3tUl
	0iTGYFF//it5z6fc9pwXSomxrYk+FFiUPZBSdQ79J4L6zQNh3O5bFjAoHPGriaIFlHjk6uNPCwp
	ed7Q1/JTqPNoEIxKAB5ELMd0NmICWW9xj3OkMtaLTKWfqthQCZkE/SvjXH1i6YM3R862itLP9pB
	SdrGbLi8tfGv53gnw9YpPcEaxNLiYYPivBjVz33ArY6kBoq8cNDdZldlR468NluvL9C7THvcQMJ
	Oc/+gCuDm8R3KeTw=
X-Received: by 2002:a05:6000:26ca:b0:4aa:8fc3:2909 with SMTP id ffacd0b85a97d-4abad5ac730mr64596345f8f.2.1796118062686;
        Tue, 01 Dec 2026 01:41:02 -0800 (PST)
Message-ID: <3cbfee99-e2f8-4717-82e6-d86a758454e3@suse.com>
Date: Tue, 1 Dec 2026 10:41:01 +0100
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
In-Reply-To: <b2e61558-ba8e-4f19-b6c6-61d7250bc5bd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1796118063-372DCAE4-22F4C2AB/0/0
X-purgate-type: clean
X-purgate-size: 4258
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 10:25, Oleksii Kurochko wrote:
> On 12/1/26 8:32 AM, Jan Beulich wrote:
>> --- a/CHANGELOG.md
>> +++ b/CHANGELOG.md
>> @@ -10,6 +10,9 @@ The format is based on [Keep a Changelog
>>    - XEN_DOMCTL_DEV_DT's, FLASK_[GS]ETBOOL's, FLASK_CONTEXT_TO_SID's, and
>>      FLASK_DEVICETREE_LABEL's input string sizes need to include the nul
>>      terminator.
>> + - XENMEM_populate_physmap, XENMEM_decrease_reservation, and XENMEM_exchange
>> +   now check input frame numbers more strictly (the former two in particular
>> +   for alignment according to the indicated order).
> 
> XENMEM_exchange now also checks alignment (input GMFNs always, output
> GPFNs for translated domains), so "the former two" reads a little
> inaccurate to me. Maybe something like:
> 
>   - XENMEM_populate_physmap, XENMEM_decrease_reservation, and 
> XENMEM_exchange now check input frame numbers more strictly, in 
> particular for alignment according to the indicated order (for 
> XENMEM_exchange's output frames only when the target domain is translated).

This is getting too detailed for my taste. I already wasn't quite happy
with the verbosity of the v3 change that George talked me into.

>> --- a/xen/common/memory.c
>> +++ b/xen/common/memory.c
>> @@ -41,6 +41,18 @@
>>   #include <asm/guest.h>
>>   #endif
>>   
>> +/*
>> + * Note: Only evaluated for non-translated domains, i.e. the fallback only
>> + * needs to compile okay - except for x86 all ports only support translated
>> + * domains.
>> + */
>> +#ifdef VALID_M2P
>> +# define VALID_M2P_RANGE(gpfn, order) \
>> +         (VALID_M2P(gpfn) && VALID_M2P((gpfn) + (1UL << order) - 1))
> 
> Nit: (1UL << (order)).

Not strictly needed here afaict, but indeed better to add to avoid
giving bad examples.

>> @@ -853,6 +880,8 @@ static long memory_exchange(XEN_GUEST_HA
>>           /* Assign each output page to the domain. */
>>           for ( j = 0; (page = page_list_remove_head(&out_chunk_list)); ++j )
>>           {
>> +            xen_pfn_t gpfn;
>> +
>>               if ( assign_page(page, exch.out.extent_order, d,
>>                                MEMF_no_refcount) )
>>               {
>> @@ -889,6 +918,18 @@ static long memory_exchange(XEN_GUEST_HA
>>                   continue;
>>               }
>>   
>> +            /*
>> +             * PV domains are known to pass arbitrary PFNs into this hypercall.
>> +             * Therefore we cannot apply the alignment check there.
>> +             */
>> +            if ( paging_mode_translate(d)
>> +                 ? !IS_ALIGNED(gpfn, 1UL << exch.out.extent_order)
>> +                 : !VALID_M2P_RANGE(gpfn, exch.out.extent_order) )
>> +            {
>> +                rc = -EDOM;
>> +                continue;
>> +            }
>> +
> 
> I'm a little concerned about where this check is placed. By the time we
> get here, the input pages of the chunk have already been freed and the
> output page has already been assign_page()-d to the domain. Taking the
> "continue" path then leaves that page owned by the domain but neither
> entered in its P2M nor (for PV) reported back to the guest, while the
> chunk as a whole is reported as not exchanged even though its input
> GFNs are gone already.
> 
> I realize this only hurts the misbehaving guest itself, and that the
> existing -EFAULT / guest_physmap_add_page() failure paths end up in the
> same state. Still, for a plain invalid argument it would seem nicer to
> fail cleanly. Would it be an option to also validate the chunk's output
> GPFNs before the point of no return (i.e. read them once there purely
> for checking; by 'the point of no return' I meant "* Success! Beyond 
> this point we cannot fail for this chunk." in this function), keeping 
> the check here only to cope with the guest changing the values in between?

What I'm missing here is an alternative placement suggestion. Right now
the validation happens at the earliest possible point (i.e. right after
reading from guest memory). Moving the check earlier would mean we need
to read the value earlier and then store it somewhere. Which in turn
would mean another memory allocation, which we'd like to avoid.

Jan

