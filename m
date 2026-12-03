Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA448606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Cw9RmCvC
Received: from list by lists.xenproject.org with outflank-mailman.1512105.1704410 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4co-0003JO-VM; Thu, 03 Dec 2026 11:05:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512105.1704410; Thu, 03 Dec 2026 11:05:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4co-0003JH-SZ; Thu, 03 Dec 2026 11:05:18 +0000
Received: by outflank-mailman (input) for mailman id 1512105;
 Thu, 03 Dec 2026 11:05:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ4cn-0003JB-Jp
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:05:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ4cm-00C1Iy-0U
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 12:05:16 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b114cc9-e002-0a2a0a5209dd-0a2a450ce1aa-46
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 12:05:15 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b114ceb-f479-0a2a450c0019-d155802ed591-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 12:05:15 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so84323375e9.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:05:15 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe21895edsm49943635e9.15.2026.12.03.03.05.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:05:14 -0800 (PST)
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
        d=suse.com; s=google; t=1796295915; x=1796900715; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8eA+7foEk+3sS4kSjVpvq8UV7ETcrebu9PHkFv2G8A=;
        b=Cw9RmCvCQeEJ6Zrsi3jCTlKUzlMzuARudTe5F5WXv52C+2Qo9NqR9TkW4G5VRhBLxJ
         MGWlilzbL3btzjpDXSDyj3fM1zG8PdNmjBfRQ9yFlDrA9F7SZd7vkK83eYf46TPRuPey
         xNdj3JiXFCjIThLB7AMA2/WKsqEh0f03hW2fDid7aGmqzT0NMH/V4Ed/OZnfa2sb7K6o
         dXElsrpEYTxWQvS3iSzW1saRT3KfoHx+9NoGJOZi4m7jtaaZKbSIKJ0tVoyKDR+yMI0q
         NEytDzD5gKlcaYEGXqwrtj5q4RAahoE//Tf4KjaL0VmET1Er8p/qxyxhJ6RaI62/O6ii
         d4bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295915; x=1796900715;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8eA+7foEk+3sS4kSjVpvq8UV7ETcrebu9PHkFv2G8A=;
        b=ckQSAIK5cSN/7yi62+m6e5hS9tCr7N+1GBx0RJTMhRKX8Z/DU8xapdN9WRg8vFxIw3
         qscOHOvv7MB9cv+HJE6CEZy7QWUH/h2Q8HoOr31Jhu7t9iG/9BtX/WhUIOsPrVphbVuN
         c6U/pPh6GYHRXnH82Pc+g7q6qg6/0KH+o6cP109VMP4biIP8GixGYIPWDH8/o1qUpSNF
         9WZJAEaPnLAtumFPW2jJiutnEdTMWqCkSAN+wU0ZJlZ7yvvCje4TcOSXxKX1qMUisGg0
         I9fh5v829DW+MOs4Ob9M03AYcrnMGX2qWM00wjycgMsrqqdZQdv7DWyyWhsBOWV9WeG8
         zOdQ==
X-Forwarded-Encrypted: i=1; AL+hErE1ggqJ0uQKQU2I3XxxF5Evtbej/+kIiNWbbhkNgDIf08QUwnbaZD7RuwfpfsCkCrqEZWuOKGy4g4U=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/Mpd/JkxI8gJi2qwlkasQvZ/y67/DSmrmOjYx1BQPlo+bok++a
	9o5eOpxIo4TJPLjWrpWWDNi6YyUffqph109OLiYd5Sp5IQHw1Vp4N3nfk6mSxh8NBw==
X-Gm-Gg: AZFdTZc2BtMTl8kHBCABKBrVphzxuhWY4ix4sBcANTNElqnWIfTqxzbkGk7VoCbAeKE
	Z5Ec0EO0t1gzrzIv54kx+elbB4p/RdJouoHMKVMuJ60rRIoEzj+4vkdsbRw5y1BX31wWo7k87xy
	aQHSM7IfxtN8QhPbkgTZq0rKR7k6YZfSG3V2cmyMiLrnH0XHjU5AS4uEHge3oJjncg+tg+a35+U
	I7ODShOzdM/d6NHdxP+AGiOs74u/H6/n3VcGGM0VKGIjFHSdUhnFM2xHYW2Fb7lfGotcgcIQLdR
	V/y+r+t33xh2RKZxNq6u1NZYpEwpMjjlQTKvhGqIF2b3M+XghWjTtOgwMN8Uo2l/2hux3p4lZnV
	YOpLYjNO+f4rK3KLk8gNNfJ1jk6uO5fLNoOLe9leiSz83tOyOQAjjdWfrYtpV+Vw0ZZQmtk46zn
	BTgwkZ+eqSej0Xf4/YCBlx9RAnf0iY0TAss0hqp1g0UFpjU9sA9Zfkp/yKFO7cY19n8DgUhNQ7H
	pviN1GZb1p4qtpZJ5ZK7LUl8xdsvtvB0XIkIDDENwp2i/P+SGMf9pvmyeRoAXXEYnDNveb3mhPL
	LU+YxxIEmgcHcFRaatqTRpf0nC/XphVr5WEEmy1IF+3akIf+74JG+4HVSspHym3Xy6Mt7qIIV/a
	AokwnKoc0/DPHbv9M
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bb88944bf5mr838653845e9.35.1796295915247;
        Thu, 03 Dec 2026 03:05:15 -0800 (PST)
Message-ID: <e0402b7a-53bc-4524-90a7-7a811c13ba2a@suse.com>
Date: Thu, 3 Dec 2026 12:05:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpu-policy: Remove cpu_policy.x86_vendor
To: ODIN Thomas <thomas.odin@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>,
 xen-devel@lists.xenproject.org
References: <1796204563.8631fc262581453bbf619ec5b2062170.1a236228a77000637a@vates.tech>
 <5c31d401-d2f2-487c-bdbf-d7784a1e903c@suse.com>
 <1796294356.8631fc262581453bbf619ec5b2062170.1a23b7cac120005c1a@vates.tech>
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
In-Reply-To: <1796294356.8631fc262581453bbf619ec5b2062170.1a23b7cac120005c1a@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796295915-5073FA5B-110F427F/0/0
X-purgate-type: clean
X-purgate-size: 3155
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 11:39, ODIN Thomas wrote:
> On 12/2/26 16:07, Jan Beulich wrote:
>> On 02.12.2026 10:42, ODIN Thomas wrote:
>>> c520286a53 ("x86: Reject CPU policies with vendors other than the
>>> host's") made x86_cpu_policies_are_compatible() reject any guest CPU
>>> policy whose vendor doesn't match the host's, and that check runs
>>> before a policy is ever installed.  Every cpu_policy visible to a
>>> running domain, or to any other in-hypervisor consumer (the
>>> raw/host/pv_max/hvm_max policies, all derived from the host's own
>>> CPUID), therefore now necessarily has the same vendor as
>>> boot_cpu_data.x86_vendor.
>>>
>>> The cached x86_vendor field is thus redundant, so we drop it, and
>>> x86_cpu_policy_recalc_synth() along with it, since that function's
>>> only job was to compute it.
>>>
>>> The lib/x86 code shared with the toolstack and the emulator's
>>> standalone test suite has no boot_cpu_data to fall back on (and isn't
>>> covered by the same guarantee), so those few spots compute the vendor
>>> from basic.vendor_ebx/ecx/edx via x86_cpuid_lookup_vendor() instead of
>>> caching it.
>>
>> I wonder whether this somewhat ugly aspect was taken into account when ...
>>
>>> No functional change.
>>>
>>> Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>
>>
>> ... Andrew suggested this.
> 
> To be fair, in our discussion Andrew only suggested removing 
> cpu_policy.x86_vendor as a small, isolated cleanup task (since c520286a53
> made it redundant with the host vendor in Xen) to get familiar with the
> patch workflow before tackling the larger x86_cpu_policies_are_compatible() work.
> 
> The x86_cpuid_lookup_vendor() fallback in the shared lib/x86 paths was 
> something I ran into when implementing the removal, since those consumers 
> don't have boot_cpu_data. There are five call sites that each spell out 
> x86_cpuid_lookup_vendor(p->basic.vendor_ebx, p->basic.vendor_ecx,
> p->basic.vendor_edx) instead of going through one accessor. Would a
> small helper wrapping that call be better here, or would you rather I keep
> the cached field around instead of working around its absence in lib/x86?

Well, first and foremost you will need Andrew's input.

Then: Yes, a helper would remove the fragility at call sites. It wouldn't
remove the extra overhead. Take _amd_like() for example. That's a simple
logical-and expression right now, and you switch it to a function call.
That's okay-ish for the test/fuzzing harnesses, but less so for code Xen.
(Yes, emulation is slow anyway, but we shouldn't make it yet slower when
we can avoid doing so.) I'm therefore inclined to suggest that this gain
__XEN__-dependent logic, e.g.:

static inline bool
_amd_like(const struct cpu_policy *cp)
{
#ifdef __XEN__
    return boot_cpu_data.vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON);
#else
    unsigned int vendor = x86_cpu_policy_lookup_vendor(cp);

    return vendor & (X86_VENDOR_AMD | X86_VENDOR_HYGON);
#endif
}

Of course the vendor retrieval itself may want further breaking out into
a function, thus limiting the #ifdef-ary to just there.

Jan

