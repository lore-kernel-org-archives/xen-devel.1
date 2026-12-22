Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7D3606A334
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CqaTFxzJ
Received: from list by lists.xenproject.org with outflank-mailman.1545082.1720204 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfz9F-0005OW-U4; Tue, 22 Dec 2026 12:39:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545082.1720204; Tue, 22 Dec 2026 12:39:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfz9F-0005OP-RE; Tue, 22 Dec 2026 12:39:21 +0000
Received: by outflank-mailman (input) for mailman id 1545082;
 Tue, 22 Dec 2026 12:39:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xfz9E-0005OJ-FJ
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:39:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfz9D-007K6b-Kq
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:39:19 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a6f68-e002-0a2a0a5209dd-0a2a4504e252-40
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:39:19 +0100
Received: from [209.85.221.43] (helo=mail-wr1-f43.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a6f77-b57f-0a2a45040019-d155dd2bb868-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:39:19 +0100
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so514475f8f.2
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:39:19 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm13642950f8f.6.2026.12.22.04.39.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 04:39:18 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797943159; x=1798547959; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGQ7s6w6nzo/pqP0X2qZbdHl8W/U4rWJxHqyIuFGYnI=;
        b=CqaTFxzJuVTdWO76j/OjF/CxrJ0PCpfdnlIZQ6v6hUhUfjD/lwOQllOyFOxCl4TIv/
         SJsmtKWL7zh7iV+4iOLEoA74DwJLVs8S2tgd4bRsAwqiBnOla3H2w2aK/S/s4CzI0PTS
         t91rnGNFXLdf1YG2iS1iUzuP6KR3KyFcHxwDssIOkxnJKpNJTolpke0NvQ2f+GebyxaL
         ArR7GG0EYqAKtfg/VqXKD/irXw6SXig7I5/VOgtBQEXyMp6EghvlXdpnG38Jlkgw53dl
         bSV0ONeSUgmRHqEDbE+9NY19/LKrrRXtbtTqM7Ld6ZFyHcydDiMYMpLGGhv1xh9Ww2ZD
         SqfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943159; x=1798547959;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGQ7s6w6nzo/pqP0X2qZbdHl8W/U4rWJxHqyIuFGYnI=;
        b=eW9Nt7On48+xQPIRuxVbTxS+IZ0eqTU9h0Ob3E/h3eNIpoCd+g+h6vaS3BHH5Fbp8w
         31ABeqfr0qltIAEB8Az4BOvv+eLKLhdWr2luXWDkpvN+bmV8NmkrhdtAjUaQ8UrBHZci
         pVCWETg6YExrNnL/r5zVQz/i906sCkX+sBUSWbf7/AkwYUq+gG0PbveK0YDYO3bVL5wy
         0wAfYSMgqCl9rLInZq1ypJ7H+DREkjKtS+A9oKxlLW85d+IIJXXgRNdsvXmwRRXvWsWa
         km1ApidSpt/p0r20enxmyuk4wpKb7vjyJQim6keQUTvFY6qyup8Jy7lqjLqN9K5kvnTu
         BCIg==
X-Forwarded-Encrypted: i=1; AL+hErEcRob92pMp7yAAHi/ljxdETmnUkCIfGxHJuJshCJxxgo67C5DUmYuuBBYCVJQ9OFXyxUOkbeQGRis=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEEPGzxNj4rC3+nD9tW1KykwscujPbAdInS68qxJq/EbJjXHUK5
	FZJlHt2GUIgwRqLzSUc6neUgh5pKWL9Hwoe/oUSchU1t/q461q9XWaFg
X-Gm-Gg: AZFdTZcS4JOTDpGNNxBtxtC+WTtj4m9JkTTdjEaNYAFaPuwyFy9IbSgjci4EFdoChmn
	YiGBO825UCGrCY46wdckvRSwI7ksRYMrPNHpvQCwu2rqLOw1KA8+XOL+BaJ6eLRoFY/BoI9nyRS
	Tfb4bOGwiWusA/rqOjbOysfT4DHbtxxBNCxIVVW0jBPe3KzE4emMteXXzkDWwO49+N2a9/2xNCC
	iXjDpbMaVdEJI8ySVmVaylRkAopt23xd/ISjqsbPadH24yRSsVVJrtgYcQxGlHFZ4C7eHqGuM41
	/mI2IE43CPGf2gbz3CLY1j9NyUN5iNNq7pAnbA3OH1ZCflSd+JP8OqM8Syqx3AbyY04I006g9O2
	BOWtonkWN0YAHlHe7Qs7oFr6OF0aCusBCk54QJjpxr3MQSxGatdaBQeUQuxSmG3rrLb4CVqfO3h
	LWjT/kGgeJYi1t/1Sav95pTCBWdtP0Jeh87Ok3OfyieHkVcZcsm4Yqt4kNo7LXIxj/s0DNp5QV+
	LbWhZsIkLhTo1zQMlUaH8z2ygUgMPO304/iKZCTAoWF6EuQ2Gmn6vrDjTDiwaiEMnFmHeFALV/e
	fM/tSD2NuD/scz1ZO7NFo0n8nd2bD/Y7zo8VyICYzabu6Qf8h4P4+sxQoEm+enTmCHMmGkhDtCA
	goPMOEYtF8eQ/Hb2FV66RB1w=
X-Received: by 2002:a5d:5d81:0:b0:4ef:b21f:b245 with SMTP id ffacd0b85a97d-4effe8c376cmr4108573f8f.19.1797943158816;
        Tue, 22 Dec 2026 04:39:18 -0800 (PST)
Message-ID: <bfdb4966-5e0d-4043-ba63-4438f1d6a9a6@gmail.com>
Date: Tue, 22 Dec 2026 13:39:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 19/42] xen/riscv: add guest memory read helper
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
 <3fceebfe7b50e267c57d8c2af9fe75e9e9ef3146.1794562488.git.oleksii.kurochko@gmail.com>
 <35e50354-3e2c-482e-9e46-4cc81b462e20@aol.com>
 <6a0fca8b-652a-4756-aae1-a8835eef5a6e@gmail.com>
 <1ea11fd2-b7bf-4f6d-a353-16619ec4b4c8@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1ea11fd2-b7bf-4f6d-a353-16619ec4b4c8@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797943159-C3EC6B50-5B814040/0/0
X-purgate-type: clean
X-purgate-size: 6472
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 1:12 PM, Jan Beulich wrote:
> On 22.12.2026 12:31, Oleksii Kurochko wrote:
>> On 12/21/26 11:19 AM, Jan Beulich wrote:
>>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>>> @@ -114,3 +115,70 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>>>>        return copy_guest(buf, gpa, len, GPA_INFO(d),
>>>>                          COPY_to_guest | COPY_gpa);
>>>>    }
>>>> +
>>>> +unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>> +                         struct trap_info *trap)
>>>> +{
>>>> +    /*
>>>> +     * Poison the result: if the very first access faults, the fixup skips
>>>> +     * over the loads without writing it. Callers must check trap->scause.
>>>> +     */
>>>> +    unsigned long val = ~0UL, tmp;
>>>> +
>>>> +    /*
>>>> +     * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
>>>> +     * live vsatp/hgatp for the translation. Xen never installs a value of
>>>> +     * its own in hstatus (it is only saved on trap entry and restored
>>>> +     * before sret) and it doesn't reschedule before returning to the
>>>> +     * guest, so all three still belong to the vCPU which trapped.
>>>> +     */
>>>> +    if ( read_insn )
>>>> +    {
>>>> +        asm volatile ( "\n"
>>>> +            "1: hlvx.hu %[val], (%[addr])\n"
>>>> +            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
>>>> +            /*
>>>> +             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
>>>> +             * more to read.
>>>> +             */
>>>> +            "   andi %[tmp], %[val], 3\n"
>>>> +            "   addi %[tmp], %[tmp], -3\n"
>>>> +            "   bnez %[tmp], 3f\n"
>>>> +            "   addi %[addr], %[addr], 2\n"
>>>> +            "\n"
>>>
>>> Might this logic not better be left to the compiler, avoiding open-coding of
>>> some macros you have (I think)?
>>>
>>>> +            "2: hlvx.hu %[tmp], (%[addr])\n"
>>>> +            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
>>>> +            "   slli %[tmp], %[tmp], 16\n"
>>>> +            "   or %[val], %[val], %[tmp]\n"
>>>
>>> Same for this part perhaps.
>>
>> Indeed, only the loads themselves need to be in asm(), for their
>> exception table entries. I'll split out read_guest_insn_parcel(),
>> doing a single hlvx.hu, and check for a compressed encoding with
>> INSN_IS_16BIT() and combine the two parcels in C. Something like:
>>
>> --- a/xen/arch/riscv/guestcopy.c
>> +++ b/xen/arch/riscv/guestcopy.c
>> @@ -116,6 +116,25 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>>                         COPY_to_guest | COPY_gpa);
>>   }
>>
>> +/*
>> + * Read the 16-bit instruction parcel at @addr with hlvx.hu. On a fault,
>> + * @trap is filled in and ~0 is returned.
>> + */
>> +static unsigned long read_guest_insn_parcel(unsigned long addr,
>> +                                            struct trap_info *trap)
>> +{
>> +    unsigned long val = ~0UL;
>> +
>> +    asm volatile ( "\n"
>> +        "1: hlvx.hu %[val], (%[addr])\n"
>> +        "2:\n"
>> +        ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
>> +        : [val] "+&r" (val), "+m" (*trap)
>> +        : [addr] "r" (addr), [ti] "r" (trap) );
>> +
>> +    return val;
>> +}
>> +
>>   unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>                            struct trap_info *trap)
>>   {
>> @@ -123,7 +142,7 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>        * Poison the result: if the very first access faults, the fixup skips
>>        * over the loads without writing it. Callers must check trap->scause.
>>        */
>> -    unsigned long val = ~0UL, tmp;
>> +    unsigned long val = ~0UL;
>>
>>       /*
>>        * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
>> @@ -134,26 +153,10 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>        */
>>       if ( read_insn )
>>       {
>> -        asm volatile ( "\n"
>> -            "1: hlvx.hu %[val], (%[addr])\n"
>> -            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
>> -            /*
>> -             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
>> -             * more to read.
>> -             */
>> -            "   andi %[tmp], %[val], 3\n"
>> -            "   addi %[tmp], %[tmp], -3\n"
>> -            "   bnez %[tmp], 3f\n"
>> -            "   addi %[addr], %[addr], 2\n"
>> -            "\n"
>> -            "2: hlvx.hu %[tmp], (%[addr])\n"
>> -            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
>> -            "   slli %[tmp], %[tmp], 16\n"
>> -            "   or %[val], %[val], %[tmp]\n"
>> -            "3:\n"
>> -        : [val] "+&r" (val), [tmp] "=&r" (tmp), [addr] "+&r" (guest_addr),
>> -          "+m" (*trap)
>> -        : [ti] "r" (trap) );
>> +        val = read_guest_insn_parcel(guest_addr, trap);
>> +
>> +        if ( !trap->scause && !INSN_IS_16BIT(val) )
>> +            val |= read_guest_insn_parcel(guest_addr + 2, trap) << 16;
> Looks quite a bit nicer to me, thanks. Tangential question: Is the address
> wrapping in the middle of an insn well-defined?

If I correctly understand your question then yes.

The unprivileged spec makes the address space circular: "The memory 
address space is circular, so that the byte at address 2^XLEN-1 is 
adjacent to the byte at address zero. Accordingly, memory address 
computations done by the hardware ignore overflow and instead wrap 
around modulo 2^XLEN." So the guest's own fetch of a 32-bit instruction 
at 2^XLEN-2 takes its upper parcel from address 0, and guest_addr + 2, 
being unsigned, yields just that.

~ Oleksii

