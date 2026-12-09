Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F3B606A33E
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ko1MWtM5
Received: from list by lists.xenproject.org with outflank-mailman.1519228.1707661 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFEz-0001M6-3J; Wed, 09 Dec 2026 10:49:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519228.1707661; Wed, 09 Dec 2026 10:49:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFEz-0001Lz-0C; Wed, 09 Dec 2026 10:49:41 +0000
Received: by outflank-mailman (input) for mailman id 1519228;
 Wed, 09 Dec 2026 10:49:40 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbFEy-0001Lr-4q
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 10:49:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbFEx-004Vqq-Dy
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:49:39 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b193242-e002-0a2a0a5209dd-0a2a4509bb20-4
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:49:39 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b193242-be1a-0a2a45090019-d155dd2ae42b-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:49:38 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so527027f8f.0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 02:49:38 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1993sm5361361f8f.41.2026.12.09.02.49.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:49:37 -0800 (PST)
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
        d=suse.com; s=google; t=1796813378; x=1797418178; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwEoTNFCBr9a5Mc/Doh8O07fZpTS0XM2o+OGtyG2VQ0=;
        b=Ko1MWtM5EE+bFZlrFQhkJiNf+OLqpYw4xmjeBFS27SYt/q0lb1Cu6N4KSNfH+ZqOq0
         8U+ZMbxrm4s4an0Ce/T06WxzR2k7ko3vFzZG1USU8uMx+ZhBKfAv36pi78JkI2+MPBZn
         0xP/w+vAOrWdFXgrRJYq6rE9P+BBVAqLX7RvYnU64SVtwG5zmCJvo98D2WSHJ0fquIPX
         XpegT59PcX+EYqN3gLfdWNxXgNcv1V3dK1Axcl4lS7AZnHIIV3HqVn1lwS2KwepOd53H
         nB2CI3/zR7UK0NSjo5u0j7AqEkkdNCJe/VhZsc9CvONoDAyz+oOE4vjptDgtABD5aPp8
         mcnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813378; x=1797418178;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwEoTNFCBr9a5Mc/Doh8O07fZpTS0XM2o+OGtyG2VQ0=;
        b=JXwSQxFjGXi/ZWxCglSXLUSEzBsh0M644PRHcnZTzW3B0yvE7Hpcldc3IBhBHVj8DS
         bdKxk+Hn3lljMUYhcrAI8DRJ60z0VU7L7vnsbGq8fraCpJKO597bT80XWPBtGe/mI9kf
         lNO3stV9T1CtbvebvsZ9aVjVis9ZoauA3a63cTnK5oaFa3u0XD9AdMr1txX1m9ryVeJd
         v7dmLOodIxIQ0xBpxvGbGQaw24VOwR5R427NvLrykKgLt4QtKhJiVs9NZysNfIjOM9w3
         w9Bk/WDWimvPE7BrKFTas05Ql6SPAMojOwqjp13/YSLty2LgBZ4RskJhcl+//hTXUHMY
         b4Fw==
X-Forwarded-Encrypted: i=1; AL+hErFZ/GqWa0PEhkW1dBoGyxt+xvPmk0KwoQZwfJPcvM1f1OGwbfhky/LSZI4fjpZpKVzWbzfbiA03swM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEG6YwZJoZ3nqHH8KEC6nrHGY6fhmS3403IgDOOLjzRuvunCMUR
	bbTIlY04vFqvUVF0gaaWnaq9CGFNEVuI7cwmCtCmBUBMW2nV5rDjrqb4DsZ6G50HqQ==
X-Gm-Gg: AZFdTZck7jYcP0ZNdt6/Cr6BYpGyvcisr2QVsHAxN+6WnIS0uGs45hNhaOBQRd3RDT3
	FUZBupPR/yRlb09yt2KHYxF/bkXCZR8ICm9gbUhdmA708EV2BwtkaWowch8cl1MTnfqEOF1oKvp
	serRuIUfbMzVQWR5DL03UNI7/VydiGR5MnlFbPAl3CeJ8S5lL8FghFpsAWDO0HA30c7wP2YklOW
	3ghj83QCwMVireoUxxH1G/PKK7lfQJm4ZUI6DbzDyRuv+PfbKLli2bYcidXE2EY5ZOwNRb+TnFG
	89mlWdoquruuUmPwI34qofLd8VcACJlUw2tIXkcNvtk1lqOw13aoxvGsHytUlQ11E3B4iy5RnAv
	p4omFeDmCboXttjZ5Zo0gyDGGX8RBn75S2RrMVLm1eMEm70yf1667HUqDXYy3pcByzNRmm3ga8o
	YaFy+6JFGf96u2zxNFVEVIQbOk5UODeaYXUVeaIB1hG8uhkZgcQiukl8CIC4PGv4TTAaJuTKY2s
	aCJvpaHHpKSnbbyo+ruzN2wtC9m27gcBuJH5+N9cnEJLO7b2XB3FEuSjECHTKU7NzCjk1tUzDtn
	TRdbXfLptYIyGI+by0TQ1yLgukL7ggAZ+zjy+0udBsRnJd6QdZmpi9omBemGVAqj14jQiIgfSdL
	VW9sZg8aoZW1bcss=
X-Received: by 2002:a05:6000:2483:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4e03aa12641mr4829870f8f.0.1796813378269;
        Wed, 09 Dec 2026 02:49:38 -0800 (PST)
Message-ID: <30980cdb-5056-496e-ac46-020ae9c891dd@suse.com>
Date: Wed, 9 Dec 2026 11:49:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 1/2] Do not attempt to workaround older binutils
To: Frediano Ziglio <frediano.ziglio@gmail.com>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Demi Marie Obenour <demiobenour@gmail.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>,
 Stewart Hildebrand <stewart.hildebrand@amd.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, xen-devel@lists.xenproject.org
References: <20261207102135.30148-1-freddy77@gmail.com>
 <20261207102135.30148-2-freddy77@gmail.com>
 <7b9449bd-6ff8-4fab-81f1-4fd9fc33ffe9@suse.com>
 <CAHt6W4fBe1UKFN3m74AKmEDr1tW-r_ELhdBt-RyAHm1Ht+Uhqw@mail.gmail.com>
 <f98d43e9-905d-486a-9b69-b32a0f725da8@suse.com>
 <CAHt6W4c+E3aNWi6afZXiQsZYZ2SWDRy=3r_zp2R0QNPmKvvKbQ@mail.gmail.com>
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
In-Reply-To: <CAHt6W4c+E3aNWi6afZXiQsZYZ2SWDRy=3r_zp2R0QNPmKvvKbQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796813378-BECDF034-03FCD8E3/0/0
X-purgate-type: clean
X-purgate-size: 4824
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.2026 11:15, Frediano Ziglio wrote:
> On Mon, 7 Dec 2026 at 10:50, Jan Beulich <jbeulich@suse.com> wrote:
>> On 07.12.2026 11:39, Frediano Ziglio wrote:
>>> On Mon, 7 Dec 2026 at 10:32, Jan Beulich <jbeulich@suse.com> wrote:
>>>> On 07.12.2026 11:21, Frediano Ziglio wrote:
>>>>> From: Frediano Ziglio <frediano.ziglio@cloud.com>
>>>>>
>>>>> Older binutils versions do not handle correctly PE files.
>>>>> It looks like they could work if they don't produce debug information
>>>>> but they mess the PE file in other way like putting invalid
>>>>> flags in sections.
>>>>> For instance they set IMAGE_SCN_LNK_NRELOC_OVFL flag which should be
>>>>> set only if the number of relocations are more than 64K and not on
>>>>> executable (while xen.efi is an executable).
>>>>
>>>> I think this is a misleading description. Yes, that flag may end up
>>>> being set by older ld. But that wasn't intentional, it was the
>>>> alignment field spilling into the next bit(s). I think it also wants
>>>> describing this way then.
>>>
>>> It looks like you understand the underlying reason better than me.
>>> Can you suggest a better description?
>>
>> "For instance they may end up setting the IMAGE_SCN_LNK_NRELOC_OVFL flag
>>  inadvertently for sections with big alignment. That flag as well as
>>  the alignment field should never be set on executables in the first
>>  place (while xen.efi is an executable)."
>>
>>>> And then - how is that bug fix tied to the one addressing the relocs
>>>> issue? Did that happen to be in the same binutils release? If not,
>>>> you're now kind of inferring one from the other?
>>>
>>> This is addressing another issue, not related to the other series.
>>> Yes, the IMAGE_SCN_LNK_NRELOC_OVFL is related to relocations, but
>>> that's quite different.

Maybe I was confused by this: What other series?

>> Yet your change mixes both, without even properly separating the two
>> aspects in the description.
> 
> It's not clear what you mean. The descriptions look fine to me. If you
> have suggestions on how to improve them, propose a change.

The check you remove is related to the linker improperly dealing with
relocations in debug info. Your description, otoh, focuses on the
issue of the alignment field in the flags spilling into the next flag.
Without it being clarified by the description how the two are related
(as said, possibly - but then coincidentally - by having got addressed
in the same release), I simply view the description provided as
inadequate for the change being made.

>>>>> --- a/xen/arch/x86/arch.mk
>>>>> +++ b/xen/arch/x86/arch.mk
>>>>> @@ -95,13 +95,6 @@ EFI_LDFLAGS := $(patsubst -m%,-mi386pep,$(LDFLAGS)) --subsystem=10 --enable-long
>>>>>  LD_PE_check_cmd = $(call ld-option,$(EFI_LDFLAGS) --image-base=0x100000000 -o $(efi-check).efi $(efi-check).o)
>>>>>  XEN_BUILD_PE := $(LD_PE_check_cmd)
>>>>>
>>>>> -# If the above failed, it may be merely because of the linker not dealing well
>>>>> -# with debug info. Try again with stripping it.
>>>>> -ifeq ($(CONFIG_DEBUG_INFO)-$(XEN_BUILD_PE),y-n)
>>>>> -EFI_LDFLAGS += --strip-debug
>>>>> -XEN_BUILD_PE := $(LD_PE_check_cmd)
>>>>> -endif
>>>>
>>>> Shouldn't this change be accompanied by an update to
>>>> docs/misc/efi.pandoc, to put down what the minimum binutils version
>>>> now is? And how would people using a version in [2.25, 2.xy) deal
>>>> with the resulting build problem? Are you meaning to have them turn
>>>> debug info off globally, i.e. also affecting xen-syms?
>>>
>>> It's in the commit 2/2 which seems to be blocked as marked a SPAM.
>>
>> Patch 2 edits that file, but the binutils version number named there
>> remains unadjusted.
> 
> Do you mean bump the version in the file:
> 
>   For x86, building xen.efi requires gcc 4.5.x or above (4.6.x or newer
>   recommended, as 4.5.x was probably never really tested for this purpose) and
>   binutils 2.22 or newer.  Additionally, the binutils build must be
> configured to
> 
> that is replacing the 2.22 with something higher ?

Yes.

> People using broken versions should update.

Right, hence why we need to tell them to which version. Yet at the same
time people using older versions (but of course not older than 2.25)
should never observe a failed build. All that's (imo) tolerable is a
degraded build artifact (e.g., as in the case here, xen.efi without
debug info despite DEBUG_INFO=y).

>> You also didn't answer my last question above at all.
> 
> Which one? I think the 2/2 patch (which keeps being rejected) contains
> the answer.

"And how would people using a version in [2.25, 2.xy) deal with the
 resulting build problem? Are you meaning to have them turn debug info
 off globally, i.e. also affecting xen-syms?"

Jan

