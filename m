Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFCA606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TiviL9VL
Received: from list by lists.xenproject.org with outflank-mailman.1520834.1708386 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbYwn-0005h8-ON; Thu, 10 Dec 2026 07:52:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520834.1708386; Thu, 10 Dec 2026 07:52:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbYwn-0005h1-Li; Thu, 10 Dec 2026 07:52:13 +0000
Received: by outflank-mailman (input) for mailman id 1520834;
 Thu, 10 Dec 2026 07:52:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbYwm-0005gv-2v
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 07:52:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbYwl-00260I-8Q
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:52:11 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5a23-2eae-0a2a0a5409dd-0a2a4508d0dc-8
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:52:11 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a5a2a-f659-0a2a45080019-d1558031c111-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:52:11 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc0b273d2dso13319415e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 23:52:10 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ab0f803sm17151125e9.3.2026.12.09.23.52.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 23:52:10 -0800 (PST)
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
        d=suse.com; s=google; t=1796889130; x=1797493930; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEkY5OPbu4/h9iK6MUb6wXaQtWDWWc24icobTyVifCM=;
        b=TiviL9VL5MAOQg6PU1zO9EBcVF8NHBNb+qB5JWvRc9m2CkWWUZuYbw5pw4kU/UvibN
         bAO3fK7HG1tYVG2o5Ih7mdesRXK37SQv97EGrqrlvT+jHBhgn6R9M+NVQziRXLpd5hZZ
         DMCIUlHk+ZtUvji9v14daBMAqD4NSuH8p3PXuDW9fl9qvMwYbZhSoMddR/EK5TaTYfNj
         c9bHEbS1/l3FAsPdpgc/8Gvdk4ZphbkOwqnnEflaTv4JgpLqRzCaK6B7CyKvMbHcHh/h
         ZmucHWSeueSLJ5kP+3ScrvHNwwdBu6oWjpdoFPstn9h8mQcgCPF8Xf674TGErWojripL
         AGHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889130; x=1797493930;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEkY5OPbu4/h9iK6MUb6wXaQtWDWWc24icobTyVifCM=;
        b=G+VWKHnZ9YKmRgEl6qi/l8sRQeJWTpt6lzawRCGwO2wh6JDaDr78EkWqTEoCxEd3Va
         Dkv00dAt+gZ75Wjv+kb5bxQG8uosEKh2bAvq4anah0LrQfEAg3HvZDnemu7kLdBqBi77
         HKGUXtKD1RgXylOsuUZwlTxzeC78GgbC1ZOh12BoYzAvbCE9QrJhSrJ/RgW3L+QTdjTw
         LCae80HvA26rdu8KkTipM7DoaFKWEg9F07TVIRj0WhQN3EnQgYhHG2pKKM107F9eayzp
         ztY7gdruBOqVl2UlFZTO+6zcyL4pll0/Xos5cfIa0n5OOX3TAwzR+egP99lAM+ths76g
         3BVQ==
X-Forwarded-Encrypted: i=1; AL+hErHG7qP79s+90kHzjUHMxgWGl9u3jcCROW6cf6iBNC1xxjtm9pt7ocqi3u/vBDwg7mUdHKOpHsJgpP8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/lA26aOzXST0mK+ciDVTGXDO+37HXEBC2YWCtEEGrMShoxKSqE
	zITnlFq1/u9BR5rexh8wevQiU9B3dK61mxjQ7eFKQ0sxH+r83qE0/WaQOvmMTOWoJA==
X-Gm-Gg: AZFdTZfg+bxeGSTzI9xlQjPjITvbJM/qbdWg7ZgRzUgDz0GL9nZ7yTRBs7hHC+jyBw1
	KJyZchBkmBCsFm11A2IBavewTdI/TGWhX+SqNA+lfUBih4vcBxAiT1xh6Xmo6GRXn6y11sotZRP
	El5WtGJizc77WocvCkvIT2FEFINpvll06/1vmaGLICblH4Gqr7EJ9y9uMP+1ltXMfoTq5nsJutC
	nvsIbQlYx/4z6RgH4fGD7GjAxusfsZItaRtsAjUvovpMNq0Uyp0NyMFAWD4EIirEj7ce5gQ/OIT
	eNywUbmDrffMr/FCtcOAydAfDnFkUFJasnZas5f+svoVOWK91H/CAn3WQm9almufjM7K+mA+pKp
	Y3mXpxazLn/icR48b8EGMWepeBuVENx1hq4ftDa9INlQ4bJxNl7+pLc6jbCTLWb8z3Z6mb52Qth
	HhMA/JlJQ3mD/jR9+j2kOX69cOFFIHOt+6PKwFNMdOJ7q+vBrkGBXfQ5q5d7kI5PXqs261vwF4f
	WY9qfyKqfUdM57lfkV+Vd2JaTm18paA+BTLbdiscWHVkqdpjGZnZQDjePC9psKU3rJWvhs73OAc
	OSAakfPJ0NbfxnS36hm3WgvONi9nXu/V2f2HJ5i3tEKlRePFdPvwBfc+UEN/qZ2B1Is3uNlbyRF
	MuRB3NoiKezLfJ0oXn6MeWgnFCV3iAGzQWfSE0ak=
X-Received: by 2002:a05:600d:82e2:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc1b81f05amr25894365e9.31.1796889130576;
        Wed, 09 Dec 2026 23:52:10 -0800 (PST)
Message-ID: <b5b9203d-e1cb-4fec-886f-da0fac194aad@suse.com>
Date: Thu, 10 Dec 2026 08:52:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] xen/domain: fix domain_pause() and
 domain_unpause()
To: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261204071523.369318-1-jgross@suse.com>
 <20261204071523.369318-2-jgross@suse.com>
 <01fdc31a-81ca-4746-9aa9-a82f3d19768c@suse.com>
 <4df77025-33df-4dfa-bc1a-90d28b4525dd@suse.com>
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
In-Reply-To: <4df77025-33df-4dfa-bc1a-90d28b4525dd@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796889131-D6D4087B-A75DE5CD/0/0
X-purgate-type: clean
X-purgate-size: 3057
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.2026 16:01, Jürgen Groß wrote:
> On 09.12.26 14:50, Jan Beulich wrote:
>> On 04.12.2026 08:15, Juergen Gross wrote:
>>> @@ -1624,17 +1625,25 @@ int vcpu_unpause_by_systemcontroller(struct vcpu *v)
>>>   static void _domain_pause(struct domain *d, bool sync)
>>>   {
>>>       struct vcpu *v;
>>> +    bool pause;
>>>   
>>> +    spin_lock(&d->pause_lock);
>>> +
>>> +    pause = !atomic_read(&d->pause_count);
>>>       atomic_inc(&d->pause_count);
>>> +    if ( pause )
>>> +        arch_domain_pause(d);
>>
>> Why / how is it safe to pull this call ahead of the pausing of the vCPU-s?
>> The freezing done in Viridian code needs to happen after vCPU-s were paused,
>> aiui.
> 
> This would mean that today's use cases of domain_pause_nosync are wrong.

I'm inclined to think that the freeze/thaw is bogus for the nosync variants.
See also the other related thread [1] ("guest clock drift with viridian and
hap=1"). So perhaps you and Tu want to sync on the overall changes being
done here.

>>> -    for_each_vcpu ( d, v )
>>> -        vcpu_sleep_nosync(v);
>>> +    spin_unlock(&d->pause_lock);
>>> +
>>> +    if ( pause )
>>> +        for_each_vcpu ( d, v )
>>> +            vcpu_sleep_nosync(v);
>>>   
>>> +    /* Wait might be needed even if already paused, could have been nosync. */
>>>       if ( sync )
>>>           for_each_vcpu ( d, v )
>>>               vcpu_wait_sleep(v);
>>
>> A badly behaving toolstack can try to race an unpause with a pause it did
>> also issue. Since both _domain_pause_by_systemcontroller() and
>> domain_unpause_by_systemcontroller() handle ->controller_pause_count ahead
>> of their calls to _domain_pause() / domain_unpause(), that also isn't
>> prevented there. Hence I'm not quite sure if dropping the lock early is
>> actually correct.
> 
> Do we really need to expect a bad toolstack?

Imo we should not knowingly allow bad toolstack behavior to go through /
affect the hypervisor.

> Anyway I fail to see what bad could happen here. An unpause waking up the
> vcpus and a successive concurrent pause are not destructive here, as the
> vcpu_wake() from the unpause will NOT wakeup the vcpu if the pause has
> incremented to unpause already (see above).

Hmm, yes, both vcpu_wake() and vcpu_sleep_nosync_locked() holding the
scheduler lock (the former around the vcpu_runnable() check) should be
sufficient to prevent problems here.

>>> @@ -1651,10 +1660,19 @@ void domain_pause_nosync(struct domain *d)
>>>   void domain_unpause(struct domain *d)
>>>   {
>>>       struct vcpu *v;
>>> +    bool unpause;
>>> +
>>> +    spin_lock(&d->pause_lock);
>>> +
>>> +    ASSERT(atomic_read(&d->pause_count));
>>> +    atomic_dec(&d->pause_count);
>>> +    unpause = !atomic_read(&d->pause_count);
>>
>> Use atomic_dec_return()?
> Regarding the next patch I didn't bother. :-)

I see; I hadn't looked at the other patch yet when writing the comment.

Jan

[1] https://lists.xen.org/archives/html/xen-devel/2026-12/msg00551.html

