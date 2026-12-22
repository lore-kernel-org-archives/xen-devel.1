Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDFD606A336
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gIFmHNM8
Received: from list by lists.xenproject.org with outflank-mailman.1544901.1720026 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfws8-0001Me-5v; Tue, 22 Dec 2026 10:13:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544901.1720026; Tue, 22 Dec 2026 10:13:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfws8-0001MX-1u; Tue, 22 Dec 2026 10:13:32 +0000
Received: by outflank-mailman (input) for mailman id 1544901;
 Tue, 22 Dec 2026 10:13:30 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xfws5-0001MR-V7
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 10:13:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfws4-006AU2-TR
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:13:28 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a4d3e-bab6-0a2a0a5309dd-0a2a4505cea0-30
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 11:13:28 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a4d48-4cb1-0a2a45050019-d155dd2bd546-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 11:13:28 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso364510f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 02:13:28 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee141a31dsm23223200f8f.29.2026.12.22.02.13.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 02:13:27 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797934408; x=1798539208; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVufw5Me4goi7E2Ex63CZy7gcaqz+ojRsWhz0Vrqezk=;
        b=gIFmHNM8oIfTtDUqUj/9/FdE0oMOLXekBekAuqpPKKbn/8s7MEL7wqstystUytvJtQ
         oQA+PvhWCbufWIlpQc8ERXx4XT9QCjcO5ZfRVZrlJVteCzdCxLr4ftj0XzwUnqXiIeTE
         1zc24zJ5khpyfyhAvDwC60vGIKqbjthOxfkNeasZV/3yczhQczNHqdFC1xhZAuv1SrNv
         BRcj9Z348gnAScdScOjg9rXVgM2t9l8qhun63tDsytPZ+ivsyxdY0KDahTNzjkpH+KkY
         UT/YYEjUh2qnjnuna5JH06aWCs38NjLtENHvNCH3gCr3RA5HpvnhFGz0d1zCcr5AEBfC
         CbYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934408; x=1798539208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVufw5Me4goi7E2Ex63CZy7gcaqz+ojRsWhz0Vrqezk=;
        b=CzxlSKluKGKGNIC5UYL8TvMa+ixK69CrvZZZdBe+LxsJsXE0CykkHMJDvXpuIrEb6o
         k5VvWaRWsc/i+IOFzGChwZhgtm1fgacRuuf43rEPXTZQXQlT5WtqBnGdeGMisgBCq/kO
         nT7tm5yCbDWwYfCDsuG9TE/ojtHzT9mA2EAyliw2lV0Ot7FQoQBagLLdkXUZmkhEf59V
         7om4cBBHKNF1eKb7AxRq/gf9RhycNK3opUZf2kc+tayLGtzj9yBvIui3NzOLwUbuWJfs
         xvDYfZM5o4PMn9AzMI6Ys4NA0XTnkIP5e5zc4SSDDnhmZmxLjlr9LOyicaDYSYa93DWm
         sd2g==
X-Forwarded-Encrypted: i=1; AL+hErH/h0uSpSTyzqKGBMIbZRsg3PnD5aqdsEewSwZ3j+3ohehLZSXo9mOeUPl4ow4sdB+tdnD2YMugyOg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFVyw6lYHzgE3Be256KMpfhNaJibVn0jG92KkQFC17w4Fe3ATE+
	QZtD3IMJnZZi0f86Q+rofFFQ+zeBmmjubGNF88AXFfDXTFfvji3CBAv7
X-Gm-Gg: AZFdTZde095L+a6CQ+baajI0+ROOkKyKZ2NjGRi7LpA383lK/TAaKQET9udQkBtjVj9
	gQ18uk4901+V1q/Fpg53OVYhJl9Nkk8gh4F9kWF3NCg9YMFdwYEHsc5Cphkn134YlX/FXwEZgfn
	uFvrjxWmAeHWuKemKHHYGd2eQR0Cadq5CVHQ3f+kcD/yQmjNVoeUnDlLhdMMeDdYPEi4bwSUL0W
	4sTw4hC4zc0cwO9YCDwfAua9gXeYhhpy20F6uH6qwiB1r1M2IJgtRBezWTsL8CVtSw3TbkuKNma
	3Cexj800RbanUoyPFDD0yHN9jjg8RHBJpF4tX4WZgCPmCzuWKGtxHhNl5FHiy0yQqDn4gMCR9RS
	YtMOOl8XBhp6QewEGQammoYfWuCVh9o8RB45PalwsOWt5JZ/9pRVBCATc9judmQdNnH6Ev4+Nbv
	hlh/oPMltglWBu2SmDnudEO7qDWYxKbqvKjdJd6H0Uh9xKxyNmq0AdkMM+8ksx5roAnqbMlpgvy
	OKPy107wkb5cdpsb2E0l3Jlynpr/LF2HH4B7vtgPN8OCKwjQiWAh8+oTNpRbVea9/e5TtzBSNUw
	d+bpIpfB+ZciBQlnhQh610IVGrj4HMYa4W9ZjfpiKDu7/cNf5VBzA2jcG+xKwUjj0PkEgSN/kPO
	HByk4WX+hTtV/hguJPtWdRyA=
X-Received: by 2002:a05:6000:2f89:b0:4ef:e174:88e2 with SMTP id ffacd0b85a97d-4f00dee9eb6mr2762062f8f.23.1797934407929;
        Tue, 22 Dec 2026 02:13:27 -0800 (PST)
Message-ID: <b8653b55-a553-4555-81a9-386cf0b666ac@gmail.com>
Date: Tue, 22 Dec 2026 11:13:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 14/42] xen/riscv: extend exception tables with type and
 data fields
To: Jan Beulich <jbeulich@aol.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <bd00ba03c1a8a0ba750c6e8402557c4fc5919161.1794562488.git.oleksii.kurochko@gmail.com>
 <e261ad74-e7bd-4fe8-a065-346aef356f6a@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <e261ad74-e7bd-4fe8-a065-346aef356f6a@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1797934408-F58AE2A1-866B5DA3/0/0
X-purgate-type: clean
X-purgate-size: 2812
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 11:12 AM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> @@ -478,9 +479,30 @@ void context_switch(struct vcpu *prev, struct vcpu *next)
>>   
>>   static void __init __maybe_unused build_assertions(void)
>>   {
>> +/*
>> + * GPR_LIST() puts nothing between its entries, so the separator has to come
>> + * from here. It is emitted ahead of each entry rather than after it, so that
>> + * the expansion doesn't end with one and its use below can be terminated like
>> + * an ordinary statement.
>> + */
>> +#define CHECK_GPR_INDEX(num, name)                          \
>> +    ; BUILD_BUG_ON(offsetof(struct cpu_user_regs, name) !=  \
>> +                   offsetof(struct cpu_user_regs, zero) +   \
>> +                   (num) * sizeof(unsigned long))
> 
> At least for C I consider this a no-go, including GPR_LIST() not putting in
> separators. If you insist on being able to use different ones, have them
> passed in. For the purpose here I'm pretty sure you could arrange for commas
> to be used unilaterally (in GPR_LIST()) - BUILD_BUG_ON() is an expression,
> after all, not a statement.

Commas would work for the BUILD_BUG_ON()s here, but GPR_LIST() has two
more users, the .equ directives generated in assembly and the same as
a string for asm(), where a comma can't separate the entries. So I'll
have the separator passed in: GPR_LIST(x, sep), used with ";" in
assembly and for the BUILD_BUG_ON()s, and with "\n" for the asm()
string, so that none of the per-entry macros has to carry a separator.

> 
>>       /*
>>        * Enforce the requirement documented in struct cpu_info that
>>        * guest_cpu_user_regs must be the first field.
>>        */
>>       BUILD_BUG_ON(offsetof(struct cpu_info, guest_cpu_user_regs));
>> +
>> +    /*
>> +     * Enforce the requirement documented in struct cpu_user_regs that the
>> +     * x0..x31 fields are contiguous and in architectural register-number
>> +     * order, which is what lets a register number be resolved to its saved
>> +     * value by indexing them as an array anchored at ->zero.
>> +     */
>> +    GPR_LIST(CHECK_GPR_INDEX);
>> +
>> +#undef CHECK_GPR_INDEX
>>   }
> 
> More general remark: Such build checks are imo better placed next to what
> relies on the check(s), i.e. here in regs_gpr_ptr(). Then again I realize
> REG_PTR() now also depends on that. Do you really need both constructs?
> 

REG_PTR() is gone in v5: it was dropped, together with the accessors
built on it, by commit 4fe1edc26238 ("xen/riscv: drop unused GPR
accessor macros from riscv_encoding.h"), which is in staging already.
regs_gpr_ptr() is thus the only thing relying on the layout, so I'll
move the checks into it, as you suggest.

Thanks!

~ Oleksii


