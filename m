Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F11606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O4J/v7Nx
Received: from list by lists.xenproject.org with outflank-mailman.1508880.1701723 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRCG-0003jZ-62; Tue, 01 Dec 2026 16:59:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508880.1701723; Tue, 01 Dec 2026 16:59:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRCG-0003jR-0u; Tue, 01 Dec 2026 16:59:16 +0000
Received: by outflank-mailman (input) for mailman id 1508880;
 Tue, 01 Dec 2026 16:59:14 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYRCE-0003jL-Ks
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:59:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRCD-008YNL-Ty
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:59:13 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0efce0-e002-0a2a0a5209dd-0a2a450b9acc-4
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:59:13 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0efce1-b7e8-0a2a450b0019-d155dd2dd0ff-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:59:13 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso10750706f8f.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:59:13 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b5f6sm67458621f8f.34.2026.12.01.08.59.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 08:59:12 -0800 (PST)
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
        d=suse.com; s=google; t=1796144353; x=1796749153; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IDM83bDYfdpfsBrHCitzh+HXS6YHKkCNqL9WbNjl5pE=;
        b=O4J/v7Nx4mRDaaVHg4LrfO2+67nWfVm8tqj2w3vn8L/GpsdgGYjdqzFxJpPTj3kGLk
         H04pFHW98Eby6AZ5XRosNSZwiNhPWZ7xb13EKclj7OvGQ1WMpso+dj+3kpBUYgk+2jvn
         JdydTPHy4pwGIotNFsexWw65YUrn/UcQ3WqbFhbzb98CcHrrluYrCHA6MO6y9Y3Vb5Ja
         PZklNWdNTMfLSgyCR0Pvvvnp+dQv9ulqKNQHBmyXUehXtJMWsz9NbNLmAlUuMyrISrNG
         2etgFcHt4Fi4+Ls5QSlJm1SVdRBrtjl+9xi3pOYWrNgBfRmU/lw3n+TbOeHGIKmu7Onn
         D4tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144353; x=1796749153;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDM83bDYfdpfsBrHCitzh+HXS6YHKkCNqL9WbNjl5pE=;
        b=G6/nPlE4vhYAECrEQemuCwHzXdkwMe+yE7yzOlXqZTvmb7L+WoYXmvuvDFwJ3CJxzQ
         Xi+vqNfjQKZx2SRJbjljXxsB4URcfd3q9UVyjDw0t3ETl3w6Ql4VatQ0kPxT+dDZIEjo
         m36tz/G+1BBXobgrxUuDASiAEa2t8l3uwX3jjKkSSZsumB1PDOUWY2xve0J55KlRTdGV
         aK0JqGX0gyz8MJmskY6BnAQwtDNXcZBro+1iIEn1ltQQ7DJa5lyKC2tpVZ3Jae52dZ91
         sckFyMHYynRzf7h+ZN/qkkGopAYMdrpw9EECQasvANyzt12/rtQ7sWGgiRDfkKSP6Sti
         /S+g==
X-Forwarded-Encrypted: i=1; AL+hErEj6HnV4KJMuDGYHAVlYHDC+fq2Tm7Pv5E3TrfYqAWHG0njz+6I54PKem8YPZvu6ZdwNrwVWB1mSug=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+dMBtBw3AywuftmwGFqP4Gsd2q/FCN0EMKF1Ol47f6ZG/UqBO0
	K1iuxdtOSJDa/lR7whDGNQISHev0Qd5NCL5X0RkOGnqfgMApjlapkAkRqooscKh91Q==
X-Gm-Gg: AZFdTZcABsojckTDrEO3id+IBUWH5lu/lkhQTJfbCIZXcL6dEwdfhbyj52xDdBEZovj
	4TuyoxqMGTf11B4xxY9obhh0PC5HaZV0LKtD1D3T3dAwXC0hx6R+MGgGrGpFma8SY1tDma1fHpi
	qeBob4UkL5MP4fZiGqEm2z6X6FtuPukHfXJ4+XVrZcRNighZIA9VMDmYvnV8FMyVBKO0UJovkdU
	Q6iSbE8Svk46VWQ+vz5CCKlKHNxYKxcDrA1oPr+y/mued9sg+S8Q7F4Osc69bgkhOGne71QmWtH
	GsbHKL/MEEtJVm0vPGG39/iEtVfnfxV5RTh18fF/2xToosC1AoFMvOpw9nuE9wAkuW+ljekZU1c
	FUTwENDi08rly2XGgE8Shqq4Xy7ZIHM4T4JYc1Norb0fPqsH+6lFnWYurMWydgzu8O423AAf/56
	Wm11y2hfwtYZcT1LancaQw/Ma12qV0oMQGOleKYzXuuCFYHHX8QAeXCSw8hfgyl7ZQFKRAWHDfo
	0P+HAVAHz9Ag1RJavQXCLTD6WwlcXTNjA/3Y+FJDqQmEcTNhotfH8mOhhYy/QesJANFJkX0KSB9
	v6avQe8ojy6fYhurK6NxbDQOBt8nZGuzGz49Cg1UYWx+dwgEeIkfre7+JhmAyfiHu5KYnz3qkjv
	qKoZToGuWu/vr0kysJQldtdDQMNXZ4uIJgUw7PIx6Oz49M+gtIASPYe/LiZOs
X-Received: by 2002:a05:6000:22c5:b0:4a6:5a2a:f4c4 with SMTP id ffacd0b85a97d-4b9aa3c6189mr47378057f8f.37.1796144353110;
        Tue, 01 Dec 2026 08:59:13 -0800 (PST)
Message-ID: <f2dfc6fd-fdf3-478f-88f7-4bd2ca04fd34@suse.com>
Date: Tue, 1 Dec 2026 17:59:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/domain: fix domain_pause() and domain_unpause()
To: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261201084146.3180387-1-jgross@suse.com>
 <20261201084146.3180387-3-jgross@suse.com>
 <e069f32c-cf81-4733-b026-325ceb21f77f@suse.com>
 <635b2cb6-f074-4d6f-8487-d4fca611a8bc@suse.com>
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
In-Reply-To: <635b2cb6-f074-4d6f-8487-d4fca611a8bc@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1796144353-A9EC69EA-F2050EAE/0/0
X-purgate-type: clean
X-purgate-size: 1891
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 16:44, Jürgen Groß wrote:
> On 01.12.26 16:30, Jan Beulich wrote:
>> On 01.12.2026 09:41, Juergen Gross wrote:
>>> --- a/xen/common/domain.c
>>> +++ b/xen/common/domain.c
>>> @@ -1624,17 +1624,19 @@ int vcpu_unpause_by_systemcontroller(struct vcpu *v)
>>>   static void _domain_pause(struct domain *d, bool sync)
>>>   {
>>>       struct vcpu *v;
>>> +    int pausing = atomic_inc_and_test(&d->pause_count);
>>
>> While atomic_inc_and_test()'s return type is indeed "int", it returns a
>> boolean. To avoid the impression that a count is stored in "pausing", I
>> would prefer if we could use bool here right away. But see also below.
> 
> I'm fine with using bool.
> 
>>
>>> -    atomic_inc(&d->pause_count);
>>> -
>>> -    for_each_vcpu ( d, v )
>>> -        vcpu_sleep_nosync(v);
>>> +    if ( pausing )
>>> +        for_each_vcpu ( d, v )
>>> +            vcpu_sleep_nosync(v);
>>>   +    /* Wait might be needed even if already paused, could have been nosync. */
>>>       if ( sync )
>>>           for_each_vcpu ( d, v )
>>>               vcpu_wait_sleep(v);
>>>   -    arch_domain_pause(d);
>>> +    if ( pausing )
>>> +        arch_domain_pause(d);
>>
>> I don't think this is correct: Two racing "nosync" calls could have the
>> "wrong" one skip this call. (IOW the one with "pausing" set to false
>> would need to wait for the other one to have had arch_domain_pause()
>> returning.)
> 
> Hmm, right.
> 
> Would you prefer to do the call of arch_domain_pause() unconditionally,
> or should the condition be:
> 
> +    if ( pausing || !sync )
I think keeping it unconditional may be best. arch_domain_pause() need
to cope with being called redundantly, and it doing so is better proven
if we make the call in all cases.

Jan

