Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCDD606A682
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LmNzHbzs
Received: from list by lists.xenproject.org with outflank-mailman.1514153.1705450 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZRIb-0001jJ-LJ; Fri, 04 Dec 2026 11:17:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514153.1705450; Fri, 04 Dec 2026 11:17:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZRIb-0001jB-IO; Fri, 04 Dec 2026 11:17:57 +0000
Received: by outflank-mailman (input) for mailman id 1514153;
 Fri, 04 Dec 2026 11:17:56 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZRIa-0001iy-4i
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:17:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZRIZ-006iai-HY
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 12:17:55 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b12a161-8faa-0a2a0a5109dd-0a2a4508c47e-4
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:17:55 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b12a163-f659-0a2a45080019-d1558029d1c8-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:17:55 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so7561055e9.3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 03:17:55 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea25ce51sm48004665e9.5.2026.12.04.03.17.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 03:17:54 -0800 (PST)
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
        d=suse.com; s=google; t=1796383075; x=1796987875; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lL8ql3ER6NEV7gWRzptG1hSmIhsFks6s1zCj+bZuwEg=;
        b=LmNzHbzsKeq4j81SoG3nLH60oSWvNBHbvmxOYthnI7+kaA2JbRpI/5sg1n3r46NI8l
         5IK1l4n5JwX7VEDkRRGl+c/R1vqBJXXmQVZwRKO1prS3+MVKWT8Qc39cXeEwntLZt82H
         dBoZoZiVBNfTzgoIdR4c3YqtRZG5retXM2lRn5woEeZVKVG0DUy7Es/N++yog3bVh/xO
         IT7ztCnVKTjSh+8lO0xjcy9/QdmEArhxQQolyRujC6A9sOTU3zmRlgcfLEvrIIeu9xjo
         oIi5bIBdmjTjGQRRPeyVJ6X14NwMgLEQ//l73oFEnJVgJ2W52Ul7AtQOyaGk0+2qQmvr
         KxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383075; x=1796987875;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lL8ql3ER6NEV7gWRzptG1hSmIhsFks6s1zCj+bZuwEg=;
        b=A1l102LuYvBf6EsAEpN53E2fsMb/o2sce6JTCHlezDuKlaW2rtslKkEN13SVGY0NPq
         c2AmFtWrccSDqEmqiUlN4sTGZIF03n3rr8JeZb6gvEsf8x/HwJdWe3RbRtSjOp8qgraQ
         uJV59eH+WJ3Tr2EiauZyxdWw5wTt207Fpp7Mo1Zu7J9c+QDy1eYXuYvi9EazFHt5eUUe
         oKlcbDETqGoUxcVh3n3aY+R48zSlJDQxuRkeys4zqJ0seYqaXlXagKeDQZijc3wRQ73N
         8E6RLAsB7MdV8uQ1qcMjJgVIoOcccZIF7AHMWttNlncL9Vgvlt+mUQORd9ENZfQWLWhM
         de3w==
X-Gm-Message-State: APuU4Z+R054dGQvkl2CFiJ2x2PAgCyQjCptlpFr/R3u1oPB7L+//FWXR
	MeKs4pa0XfeLUV8NSA1cTmt5Y0ni+NS/JjoTBeWNsMhUPxOZ/yWBbZIsMRJvOJXtzg==
X-Gm-Gg: AZFdTZexOh3pwdD4Fd84dDAowzs2Q1w5C8rbqbbxC5N79osXheIkBiP1+itDszK3awt
	X0lZ6RDbT3he9fJT56IydPRYfHHm2WsUbWyjViVwGjdtLRrIbNkTHD611OnQJGWD3y4/GH2eG2N
	Vli7LNDnJMzfY3ND8Z5jHyYK13mHvCu7s7AWipDGRpVdl69PnIX2KGpInUN6FLQasrlQs87O20B
	Y6F1baUw+g2elpQaqXlGF1iAmqbdOZWgib2nCXOGxXOEbLifUhYnkmr4bOAIndspqozoUsGaflf
	cr6fZPnCRJkmE5qx1HThMI6Br/JI7Yd1r4XjaXngzInPlsbLl7OUTVidIb0v7gV2gXjOekaTea4
	YZPMmDdkbxqb8JJA4aAHeRD+TjsqGKF27gci76PpwtjfRvnOwldp2a7lWh3t2fivckzWff3ZQs+
	+jmORS5sv52k93aP/bPpGPPzvfRgASRkg5l2bfjOrI6scV2rRhPezl/B35pFLDU5BQfzuTnXSou
	HsINib1O9kTlKqJEwRO6YtoDwp18Z7/YaUbbtK16+unDFg96CJ6NFuPNW54653Ju7dtl5yNr1/W
	HTZo9oKBYiuiwKnDZQMi03NUSQroNI1ye9Ey1Rtur3jKKRppVZ9MIP+QQ9dTtHY0PHB30RC/mx2
	+2bYI3SoHzMkTIAU=
X-Received: by 2002:a05:600c:4689:b0:4bb:6861:657d with SMTP id 5b1f17b1804b1-4bbeb8dd83emr31008055e9.21.1796383074802;
        Fri, 04 Dec 2026 03:17:54 -0800 (PST)
Message-ID: <e99dc029-f116-434c-acf1-17acc5fe69b5@suse.com>
Date: Fri, 4 Dec 2026 12:17:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] misra: deviate MISRA C Rule 18.3 for is_kernel*()
 macros
To: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
Cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Nicola Vetrini <nicola.vetrini@bugseng.com>
References: <9a5e6e8a05ff6f0d5975ca71f25e6311cd092044.1796372428.git.dmytro_prokopchuk1@epam.com>
 <742eb6fe2f24abc084b97e163ffcc66e@bugseng.com>
 <6717bd19-ffb6-4cb8-802a-c90bed0089f3@epam.com>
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
In-Reply-To: <6717bd19-ffb6-4cb8-802a-c90bed0089f3@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796383075-CCF4F87B-E57E6D9B/0/0
X-purgate-type: clean
X-purgate-size: 2129
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 12:15, Dmytro Prokopchuk wrote:
> 
> 
> On 12/4/26 11:24, Nicola Vetrini wrote:
>> On 2026-12-04 09:44, Dmytro Prokopchuk1 wrote:
>>> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
>>> not be applied to objects of pointer type except where they point into
>>> the same object".
>>>
>>> The is_kernel(), is_kernel_text(), is_kernel_rodata() and
>>> is_kernel_inittext() macros check whether an arbitrary address lies
>>> within a section of the Xen image by comparing it against linker-defined
>>> section boundaries. A pointer outside the section is a legitimate input
>>> for them and simply yields false, hence such comparisons are safe.
>>>
>>
>> Why would this matter? The standard only guarantees defined behavior if 
>> you compare pointers inside the same array, no matter that the compiler 
>> doesn't take advantage of it (probably due to the cast on p). To me, it 
>> looks like a more reasonable approach would be to do the comparison in 
>> unsigned long and then rely on the assumption that no information is 
>> lost in the char* -> unsigned long conversion.
> 
> Looks like Xen has this deviation established already:
> 
> -doc_begin="Conversions from and to integral types are safe, in the 
> assumption that the target type has enough bits to store the value.
> See also Section \"4.7 Arrays and Pointers\" of \"GCC_MANUAL\""
> -config=MC3A2.R11.6,casts+={safe, ...
> 
>>
>> e.g.
>>
>> extern char _stext[], _etext[];
>> #define is_kernel_text(p) ({                    \
>>      unsigned long __p = (unsigned long)(p);     \
>>      (__p >= (unsigned long)_stext) && (__p < (unsigned long)_etext); 
>>       \
>> })
>>
>> in this way you avoid the violation at the root.
> 
> And we can update macros without new violations.
> And all four macros should be updated: is_kernel, is_kernel_text, 
> is_kernel_rodata, is_kernel_inittext, to be aligned.
> 
> Well, let's wait someone else review.

I certainly agree with Nicola: Why add a deviation when we can easily get
away without.

Jan

