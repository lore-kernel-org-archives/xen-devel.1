Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45828606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 11:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3/+zjSy
Received: from list by lists.xenproject.org with outflank-mailman.1553513.1724841 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjDwU-0003gF-3J; Thu, 31 Dec 2026 11:03:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553513.1724841; Thu, 31 Dec 2026 11:03:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjDwT-0003g4-Um; Thu, 31 Dec 2026 11:03:33 +0000
Received: by outflank-mailman (input) for mailman id 1553513;
 Thu, 31 Dec 2026 11:03:32 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xjDwS-0003fy-9o
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 11:03:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjDwR-00Elh3-My
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 12:03:31 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b36367d-e002-0a2a0a5209dd-0a2a45028c28-14
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 12:03:31 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b363683-4900-0a2a45020019-d155da2aa82a-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 12:03:31 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c5588e01920so1223227466b.0
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 03:03:31 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5a62b8a92bsm362760166b.85.2026.12.31.03.03.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 03:03:30 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798715011; x=1799319811; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vwkl3ceuzE7Dc1mDwmx9IYax7RKw/9Qb5LS8x7rYyYY=;
        b=E3/+zjSyJSGm2wkqoPiSQT+J/newxRKEt5UW3MMDaQXstwQEV7ynbxo7EPfll4asvs
         FQmUOYVMI5wF1ZtLL4Hmi0zYR7waGvHH1A5vKZ3xpl64Jwlnhtew7432KfvwV9ArIFGm
         1I2Lgr1aF3NNDzzK7XpaLjMVWlEuCS7ItVNYFfeJRB3oqFDQx+M+iwftcFGVGISHMCtl
         156Dk9B2Onbccp9NJoh2bY1O2ZFS5g9JEB5bLpLvxuHWckS2ZvNi0yalC4sxzNINkW3V
         1WlA3Z/jQNz/PUivZIfOH66lIlTjmUWOITdmyD0gzsSE2WkCnhnsdtszu57JnmmRv38e
         GOIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798715011; x=1799319811;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vwkl3ceuzE7Dc1mDwmx9IYax7RKw/9Qb5LS8x7rYyYY=;
        b=cWSIcGC8veUa+fK+S2ZtDRMxxJznga9LgFp/mRUoOJhwwzFSlim9Y7bVX6qWpCAbqV
         14uFKE3u87VTYpPVi8pgZo8IiC0j6sVHDzdlCosG5lApdrfIa6UUP+zowIupTbQTXUSb
         VKTmHDxpSQAAPMOF3vMyWqfCV/Vvg2OyZW37tTNurLeOJo96ptNp8BxUj3kFjmuS1gGE
         wWkASF5C9cYsVhjGhRuwg+m13Cm9WpNmznvwKVgSPOdfTA8xAyVeIxAznZE5mQ++FXQW
         WdYaHxICY+o5J0ta46wUFduLCvojV5+hhqN7+MRmG2UHUqhznwKaxt3g1m8S3tOUz+GK
         nmyA==
X-Forwarded-Encrypted: i=1; AL+hErFEXKl1yxt+Um05Ydm4IvQAEuXcbpykXo/U6Lz1SezOAyyQVFkBDBBQRa/WL4xF/T8MB97LtZwTWPs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG9uGzL5wS6vuWWkr7U3WslFDUZI+8kD81hRGoOSymHElOYOpV6
	4J3NQy6dz/Di04TbGxf/VKUguVf6VXoSN+Kl/hVcV0Qn+EHJRE0JKz8Y
X-Gm-Gg: AZFdTZexAPGxZkBDa1XzZy6ztmiEvcblBICZ6DNcupckstZP7MPI0kks7deMCQzYjNN
	72Bs7htuoBiQ73dgQA4GtP0UBNg8mP4yAppo52ciJNb+sP9KQr7/3GWHLIR1faenrAC0xwq7QNE
	IXGIW1kq15xDdn7A6Nq9e1xzgIgVcyDGDgKHhHzbmwLtWRxVb0Sv/AhjpsiKWxVKgdvXYDD1qsO
	aEMgz6Vzk0ULZ2R2Zy3DiZn4/EpLQHGxP3rqLOyAq27kvRKeWM7JQpkcPhKZV1dtuNINoRqQk4q
	63hzWF6Ht57j4i3FtRCI6X/eXwsTY+iH2HsD8Rbs1ksijmeqfM4nd8gX7iZ0G87534ABv9Pw9iR
	EEEn8QurBMsrgp2sBQCV83UAt/Ra0SvofgqQYYd1W+26MQqLNNb7FdftEl6TlZ+383ncFz0RtbS
	eZi/ANuCgi+0yBMc/jJSmAXKzPt6glnRyC7tvZYdK6gZvOlQ1CiUuP5xXtN9kjxS1nfgm2/ubPg
	eV9D0G5/jGsdDUbbyHx9QoqnfNNAbbWEiThpjXw3IyyFZny5mVKqBERvidW1hJwawurzgf1gHC/
	FDuWdqpWm97LScVIYu4N8kZOO1UHG516M5uYHaJufoIctvxYOSTv1Teaxs6gqfi2F4lG+lLXzRy
	XDRZNvL5ERu38se90JHfJhTMpNMAU54GYb9Dl9q1J0Uao
X-Received: by 2002:a17:907:b41a:b0:c59:f610:994 with SMTP id a640c23a62f3a-c59f61010aamr1541672866b.0.1798715010848;
        Thu, 31 Dec 2026 03:03:30 -0800 (PST)
Message-ID: <7018c6ba-f400-45d6-9393-098bc69c634c@gmail.com>
Date: Thu, 31 Dec 2026 12:03:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 11/39] xen/riscv: extend exception tables with type and
 data fields
To: Jan Beulich <jbeulich@aol.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <011ef2953423844965b8d83b36ce95c3370e3bff.1798106449.git.oleksii.kurochko@gmail.com>
 <caedab70-0169-4084-838b-ea5426ebffb8@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <caedab70-0169-4084-838b-ea5426ebffb8@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1798715011-325946C6-30A56CF5/0/0
X-purgate-type: clean
X-purgate-size: 6804
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/31/26 9:44 AM, Jan Beulich wrote:
> On 24.12.2026 17:12, Oleksii Kurochko wrote:
>> --- /dev/null
>> +++ b/xen/arch/riscv/include/asm/gpr-num.h
>> @@ -0,0 +1,50 @@
>> +/* SPDX-License-Identifier: GPL-2.0-only */
>> +/*
>> + * Based on Linux 6.16 arch/riscv/include/asm/gpr-num.h, with the
>> + * register list turned into GPR_LIST() instead of being open-coded
>> + * with .irp, so that it can also be used outside of assembly.
>> + */
>> +#ifndef RISCV_GPR_NUM_H
>> +#define RISCV_GPR_NUM_H
>> +
>> +/*
>> + * GPRs by ABI name, together with their register number (x0 .. x31).
>> + *
>> + * This is the single source of truth for the mapping; users expand it with
>> + * their own per-register macro @x, and @sep as the separator to put between
>> + * the entries. Among them, the layout of struct cpu_user_regs is checked
>> + * against this list at build time (see regs_gpr_ptr()), so neither list can
>> + * be changed without the other.
>> + */
>> +#define GPR_LIST(x, sep)                                            \
>> +    x(0,  zero) sep x(1,  ra)  sep x(2,  sp)  sep x(3,  gp)  sep    \
>> +    x(4,  tp)   sep x(5,  t0)  sep x(6,  t1)  sep x(7,  t2)  sep    \
>> +    x(8,  s0)   sep x(9,  s1)  sep x(10, a0)  sep x(11, a1)  sep    \
>> +    x(12, a2)   sep x(13, a3)  sep x(14, a4)  sep x(15, a5)  sep    \
>> +    x(16, a6)   sep x(17, a7)  sep x(18, s2)  sep x(19, s3)  sep    \
>> +    x(20, s4)   sep x(21, s5)  sep x(22, s6)  sep x(23, s7)  sep    \
>> +    x(24, s8)   sep x(25, s9)  sep x(26, s10) sep x(27, s11) sep    \
>> +    x(28, t3)   sep x(29, t4)  sep x(30, t5)  sep x(31, t6)
>> +
>> +/* Number of GPRs described by GPR_LIST(). */
>> +#define NR_GPRS 32
> 
> Is the comment really appropriate for an identifier of this name? NR_GPRS
> ought to describe the number of GPRs the architecture has. And GPR_LIST()
> ought to match that, not the other way around. IOW I think you want to
> alter (or drop) the comment and then add a BUILD_BUG_ON() (which then may
> have a comment saying that GPR_LIST() has to cover all architectural GPRs).
> 

Agreed. I'll change the comment to describe NR_GPRS as the number of 
architectural GPRs, and add to regs_gpr_ptr():

   #define GPR_BIT(num, name) BIT(num, ULL)

       /* GPR_LIST() has to cover all architectural GPRs. */
       BUILD_BUG_ON((GPR_LIST(GPR_BIT, |)) != BIT(NR_GPRS, ULL) - 1);

   #undef GPR_BIT

I thought also about the option:

   #define GPR_ONE(num, name) 1

       /* GPR_LIST() has to cover all architectural GPRs. */
       BUILD_BUG_ON((GPR_LIST(GPR_ONE, +)) != NR_GPRS);

   #undef GPR_ONE

but setting one bit per entry, rather than counting the entries, also 
catches a GPR that is missing while another one is listed twice so I 
will use the first option.

>> +#ifdef __ASSEMBLER__
>> +
>> +/*
>> + * Generate the .L_gpr_num_<name> assembler symbols, used to turn a register
>> + * name emitted by the compiler into a register number.
>> + */
>> +#define GPR_NUM_EQU(num, name)  .equ .L_gpr_num_##name, num
>> +GPR_LIST(GPR_NUM_EQU, ;)
>> +#undef GPR_NUM_EQU
>> +
>> +#else /* __ASSEMBLER__ */
>> +
>> +/* The same symbols, defined from within an asm() statement. */
>> +#define GPR_NUM_EQU(num, name)  ".equ .L_gpr_num_" #name ", " #num
>> +#define DEFINE_ASM_GPR_NUMS     "\n" GPR_LIST(GPR_NUM_EQU, "\n")
> 
> Why the leading "\n"?

It's a leftover from v4, where each entry put its "\n" ahead of itself. 
It isn't needed: the asm text in front of it is expected to end with 
"\n", as the lines ASM_EXTABLE_RAW() emits do, and in its only user, 
read_guest_insn_parcel(), it follows "2:\n". I'll drop it.

> 
>> --- a/xen/arch/riscv/include/asm/processor.h
>> +++ b/xen/arch/riscv/include/asm/processor.h 
>> @@ -12,7 +12,19 @@
>>   
>>   #ifndef __ASSEMBLER__
>>   
>> -/* On stack VCPU state */
>> +/*
>> + * On stack VCPU state.
>> + *
>> + * The x0..x31 fields must remain contiguous and in architectural
>> + * register-number order: code which resolves a register number to its saved
>> + * value indexes them as an array anchored at ->zero. Where that block sits
>> + * within the structure is of no interest, but nothing may be inserted in
>> + * between its fields. The layout is checked against GPR_LIST() at build
>> + * time; see regs_gpr_ptr().
>> + *
>> + * ->zero additionally has to always read as 0, since it supplies the value
>> + * of x0 when x0 is used as a source operand.
>> + */
> 
> I think this comment (except for the very first line) wants to move ...
> 
>>   struct cpu_user_regs
>>   {
> 
> ... here, i.e. immediately adjacent to what is describes:
> 
>>       unsigned long zero;
> 
> This and what follows.

I will do in suggested way.

> 
>> --- a/xen/arch/riscv/include/asm/regs.h
>> +++ b/xen/arch/riscv/include/asm/regs.h
>> @@ -4,8 +4,11 @@
>>   
>>   #ifndef __ASSEMBLER__
>>   
>> +#include <xen/bug.h>
>> +#include <xen/nospec.h>
>>   #include <xen/types.h>
>>   
>> +#include <asm/gpr-num.h>
>>   #include <asm/processor.h>
>>   #include <asm/riscv_encoding.h>
>>   
>> @@ -16,6 +19,33 @@ static inline bool guest_mode(const struct cpu_user_regs *r)
>>       return r->hstatus & HSTATUS_SPV;
>>   }
>>   
>> +/*
>> + * Resolve an architectural register number to where its value is saved in
>> + * @regs. Relies on x0..x31 being laid out as an array anchored at ->zero; see
>> + * the comment above struct cpu_user_regs.
>> + */
>> +static inline unsigned long *regs_gpr_ptr(struct cpu_user_regs *regs,
>> +                                          unsigned int num)
>> +{
>> +#define CHECK_GPR_INDEX(num, name)                          \
>> +    BUILD_BUG_ON(offsetof(struct cpu_user_regs, name) !=    \
>> +                 offsetof(struct cpu_user_regs, zero) +     \
>> +                 (num) * sizeof(unsigned long))
>> +
>> +    /* Enforce the layout documented in struct cpu_user_regs. */
>> +    GPR_LIST(CHECK_GPR_INDEX, ;);
>> +
>> +#undef CHECK_GPR_INDEX
>> +
>> +    ASSERT(num < NR_GPRS);
> 
> I think the two distinct "num" here are confusing. Please rename one to
> disambiguate.

Agreed, I'll rename the function's parameter to reg.

> 
>> +    /*
>> +     * Not a speculation concern, but a convenient way to keep the access in
>> +     * bounds in release builds, where the assertion above is compiled out.
>> +     */
>> +    return &(&regs->zero)[array_index_nospec(num, NR_GPRS)];
> 
> Personally I think the two &-s read a little odd / confusingly. I'd
> suggest
> 
>      return &regs->zero + array_index_nospec(num, NR_GPRS);
> 
> yet I won't insist.
> 

Lets follow your suggestion, it looks fine to me.

Thanks for review.

~ Oleksii


