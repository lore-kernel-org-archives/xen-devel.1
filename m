Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5E3606A69F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=a8U27mZl
Received: from list by lists.xenproject.org with outflank-mailman.1517163.1705933 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWIn-00086H-9h; Mon, 07 Dec 2026 10:50:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517163.1705933; Mon, 07 Dec 2026 10:50:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWIn-00086A-59; Mon, 07 Dec 2026 10:50:37 +0000
Received: by outflank-mailman (input) for mailman id 1517163;
 Mon, 07 Dec 2026 10:50:36 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaWIm-00084a-AP
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:50:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWIl-00D8sZ-NF
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:50:35 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b168f73-8faa-0a2a0a5109dd-0a2a4505e630-20
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:50:35 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b168f7b-4cb1-0a2a45050019-d155802fc43d-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:50:35 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so24431735e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 02:50:35 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a604csm18605022f8f.4.2026.12.07.02.50.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 02:50:34 -0800 (PST)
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
        d=suse.com; s=google; t=1796640635; x=1797245435; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZGVIfeslxiT8QsQjHRETotfoGqEh183OymDjRmLKxc=;
        b=a8U27mZlDE/RxCkU4WZCPMC9HhORjD+NowwYjh3M2bWrFn4D4+la/Q6fzVk6lDEANL
         vx/kWDWV7mvYVie++xA4iN56t4biReQi/9FKtFsOzOFQIkziFzg02xopltU2sRBnly1U
         ZDUrqpY/cZI5ebtX9tIlqk5Jd2hnCBDbITn0IonPOkV6fARfucMI2TaskJmOvz+nrmNf
         4NYCGIWdecd4vNiWlmJBuMhA6BLS+CCVRKJFNC1z2TIFOmcnIUmmIdt2o0d22C4EBdGd
         g/LdGJVZoiAGC/BgMVL8Z5FQKawQFynF5ahwdPUb8YEEiuVQ7Ww/yTNO46i3Sur//E0W
         ZY+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640635; x=1797245435;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ZGVIfeslxiT8QsQjHRETotfoGqEh183OymDjRmLKxc=;
        b=m/zCAbNMn8UauLu9UsmZLCCK7XAt/d2xwTdCMcw1JaXZT7Vi/qF7u8f8ti7kqjUFzy
         RquKpmnhxSP8eMD/xyPEtvm6EvlJnWyi7cpnVjVZEP87noeooa4FtiMO+LtRmUwJFCJS
         7PCaAgGE47iBYkIQl1z7grAqwwdH0CUbdbvQvoMh4l6hZ5Io6GjjR11RWyyLzEr0mrr1
         86UHEJqSZ9wTaHGkXKI7FO7ClcqJzYam7yw5at5QcxXZ6PIrkfxpJDUQt6SsJISayD/K
         2IlIsWO8qzRX/xNDV/pNpuEGB35oxbWMcS7RZYrknA581aSaLp0midcRkozJZwpTEik3
         i29A==
X-Forwarded-Encrypted: i=1; AL+hErELGsnS6zhzofj7184+Fy99CTyqio5Qlm64208nbo+3bGnDlJUQlF8Lk5UGRoefZF9RnzVyzRqpPp0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9OS9B1IGtoKRKVg9bD4RS/VzhqlF2hsn1KEGfWPgCU4TMPPSP8
	asJc0wp+GT+SipNDuEg3M38qjiJ15XxixWFG654dNSNdswQTKrmPERi8ircFBy7ylA==
X-Gm-Gg: AZFdTZfqDwHHi/JQDhhNbRVkw+22+8ZEktmBmCHD7STSZ/JkFOT414NW1Q5veekXtV/
	4SUc9Cu+2N9r5Y4kq9Gjg2wgN1BgcjU1kGP1ngqSJb/zOlu4ZMxuv+akWdKtfwUTpcBNbwW34xf
	qo19LkjrA1vrBNNZREs/aok6Lgsn0qDvmpJDo+yPtgCiduKsbzD8/Q2fpq52tZeWS2hXhGgIVtJ
	c0nBH389+Pvafk7NsyfMoF9yiNsOWhqdA8USxiSohDcapul8y8IjNCeHBxJLDczPOvPnC2gBcyu
	7DIAOWq5VVcF0FAXeyVB1290ATHqMgziQwcp3fEO5QSM06kip7+FzGlqmXfYjlmtlvfX4VMiAeZ
	GHScNKHOu8EBvU+FhYTQZSYswMc6hEgjbra0NvbmauSvYSML3ZkL45uDzvdHXdP6LR/AinH3ivk
	qQDiCa+FQC/8aJh6yCo8XqEM4DgoVqk4IGNgSi6KCWzQeCoaWhvfO/HjCF2MQ0znq8X1jI/BhuK
	A+rNCwq8SW5hMJZuPDJMj8IOawHJld8t90SoDYqNmXtT0bHA0BbtmmY+zc21p85y6t8cZqqQbcE
	UTE4qC7hYKZzY7mqkeVA3pLY1W0WsYSXEYXH0xkpytRyFRquTFY5Iu+AhrBuMtkiXzAaGUSVWTg
	cC929piZW86exo3rIWhpiTXD20dv+KnQYUFdUfA==
X-Received: by 2002:a05:600c:e551:b0:4bb:fb24:c507 with SMTP id 5b1f17b1804b1-4bbfb24c68cmr53684045e9.30.1796640635102;
        Mon, 07 Dec 2026 02:50:35 -0800 (PST)
Message-ID: <f98d43e9-905d-486a-9b69-b32a0f725da8@suse.com>
Date: Mon, 7 Dec 2026 11:50:36 +0100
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
In-Reply-To: <CAHt6W4fBe1UKFN3m74AKmEDr1tW-r_ELhdBt-RyAHm1Ht+Uhqw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1796640635-722AB2A1-4F3C21E0/0/0
X-purgate-type: clean
X-purgate-size: 2925
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07.12.2026 11:39, Frediano Ziglio wrote:
> On Mon, 7 Dec 2026 at 10:32, Jan Beulich <jbeulich@suse.com> wrote:
>>
>> On 07.12.2026 11:21, Frediano Ziglio wrote:
>>> From: Frediano Ziglio <frediano.ziglio@cloud.com>
>>>
>>> Older binutils versions do not handle correctly PE files.
>>> It looks like they could work if they don't produce debug information
>>> but they mess the PE file in other way like putting invalid
>>> flags in sections.
>>> For instance they set IMAGE_SCN_LNK_NRELOC_OVFL flag which should be
>>> set only if the number of relocations are more than 64K and not on
>>> executable (while xen.efi is an executable).
>>
>> I think this is a misleading description. Yes, that flag may end up
>> being set by older ld. But that wasn't intentional, it was the
>> alignment field spilling into the next bit(s). I think it also wants
>> describing this way then.
> 
> It looks like you understand the underlying reason better than me.
> Can you suggest a better description?

"For instance they may end up setting the IMAGE_SCN_LNK_NRELOC_OVFL flag
 inadvertently for sections with big alignment. That flag as well as
 the alignment field should never be set on executables in the first
 place (while xen.efi is an executable)."

>> And then - how is that bug fix tied to the one addressing the relocs
>> issue? Did that happen to be in the same binutils release? If not,
>> you're now kind of inferring one from the other?
>>
> 
> This is addressing another issue, not related to the other series.
> Yes, the IMAGE_SCN_LNK_NRELOC_OVFL is related to relocations, but
> that's quite different.

Yet your change mixes both, without even properly separating the two
aspects in the description.

>>> --- a/xen/arch/x86/arch.mk
>>> +++ b/xen/arch/x86/arch.mk
>>> @@ -95,13 +95,6 @@ EFI_LDFLAGS := $(patsubst -m%,-mi386pep,$(LDFLAGS)) --subsystem=10 --enable-long
>>>  LD_PE_check_cmd = $(call ld-option,$(EFI_LDFLAGS) --image-base=0x100000000 -o $(efi-check).efi $(efi-check).o)
>>>  XEN_BUILD_PE := $(LD_PE_check_cmd)
>>>
>>> -# If the above failed, it may be merely because of the linker not dealing well
>>> -# with debug info. Try again with stripping it.
>>> -ifeq ($(CONFIG_DEBUG_INFO)-$(XEN_BUILD_PE),y-n)
>>> -EFI_LDFLAGS += --strip-debug
>>> -XEN_BUILD_PE := $(LD_PE_check_cmd)
>>> -endif
>>
>> Shouldn't this change be accompanied by an update to
>> docs/misc/efi.pandoc, to put down what the minimum binutils version
>> now is? And how would people using a version in [2.25, 2.xy) deal
>> with the resulting build problem? Are you meaning to have them turn
>> debug info off globally, i.e. also affecting xen-syms?
> 
> It's in the commit 2/2 which seems to be blocked as marked a SPAM.

Patch 2 edits that file, but the binutils version number named there
remains unadjusted.

You also didn't answer my last question above at all.

Jan

