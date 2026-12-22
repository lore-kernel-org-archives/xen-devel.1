Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B473C606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8EtFwab
Received: from list by lists.xenproject.org with outflank-mailman.1545253.1720367 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1i1-0002l5-VO; Tue, 22 Dec 2026 15:23:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545253.1720367; Tue, 22 Dec 2026 15:23:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1i1-0002ky-St; Tue, 22 Dec 2026 15:23:25 +0000
Received: by outflank-mailman (input) for mailman id 1545253;
 Tue, 22 Dec 2026 15:23:24 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xg1i0-0002ks-2M
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:23:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg1hz-009W4Q-6f
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:23:23 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a95dc-bab6-0a2a0a5309dd-0a2a4503da32-36
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:23:23 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a95ea-fae8-0a2a45030019-d155dd2ac99b-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:23:23 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso545172f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 07:23:23 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efbba2373fsm17414667f8f.27.2026.12.22.07.23.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 07:23:22 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797953002; x=1798557802; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ga45yniHhCdyCGAFM5ubXi5i16poGnMy4ymOltjYwo=;
        b=W8EtFwabTQpPOhRxaTRRQypt9ds9hRlMtLZzExTU1DOd/MOaNksycBTODhEBugHxdz
         sg2V97Dm6Yv75OGSYBYdacDStnUX8UDXVuexTk/7ofAdURKW3Mrg4iWDZzuE9Jnpuw+x
         PagEZSdB1zdmvHtLcUrvQpT7sBLwT7NYcx2jm3uK5juzaKuWEENfz1dTSCaWToD8TS2r
         DDKJdwMmyfj7buf3ISUy/jkG0Ckh9hqq6LyDczYlDX5H75+2EJqoEteb5dt4uRG9/0TI
         Ir73K6k8SHfv3EO43tcJarpIeHkd7wIYKvERCDhUhZGx7a4SNyW2Klbeq4etG2qhrWwV
         8QxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953002; x=1798557802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ga45yniHhCdyCGAFM5ubXi5i16poGnMy4ymOltjYwo=;
        b=YLsQQTREJTPXDhuejQ5oHoIn30CwYqctt1L16keayNSRgKHVL5RU+se80QQGKLve67
         H+HecJsugGMA2+X8rP/PgUNzYhqjuL/jr7sSeGmUFOwooIVvKFug+coWEjjEM02fAMGc
         /ttbmHM+DaYbOKiyueP/q5LE2/UuMr+Fh4qwiJsQjKxT0fLGg7msAip7NBzC/3Wd/oYv
         WCeVBNjd2Z8BCTUEqTi02qfl+k6UftMIT9Ob1i8FGAjzWEzPewmF8EqylL9dfDTP1uqA
         HEejLFtILKqkO4SvxpBH68mUdkLvWXL0aOxcmEOHvO/94VIy0Splw7CMDi1fv2e1Ori5
         BqbA==
X-Forwarded-Encrypted: i=1; AL+hErHymoruisaQjEbcu2c1dkVy31u7tuiijZslX0mW0FeUYUxe58hQ5VKabANXmcqQ68rK0e8O6dqG3yA=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHloyR6sJIr+PMDRDJIFbuF9saF/7pM7myMcq0SvndIRjIzaHXX
	fyCBIOun/cdV9XVWoCSCr6C1FoHYrwsq4GFXDhJDpVBn7+HRHQCwLDNv
X-Gm-Gg: AZFdTZfEN69vYwj7pknK36DanF8aIL4CZvgLyveIDPr9tjid5pV7RvYTHREzRcutMrb
	2ou/J1RUdGp8OgqrUlig5njF87e5RwalgFd0qs6+LuGVNM2SDQferOJatfcGEBbzCXM3cBTbjjg
	flkBeSKNd9SmwV9Di1jXfnfd83PIe0IqmzBpSoeKqQbn0+pXA7jE8Wc/FsKXlJClfkQnaJa82/i
	jHbGlwHpzc4mjaptP5qn14v6JY5NUtTuC+s7/Tz6sKpEv2BuvIfZEYNfrqBFuVQuWlobTu9pCC0
	c+KlDXOi6iCyuvRLo+8pYYJRhodQsVmm7WDip6cbaa4awt3GnB3VFcYu0OwbW7n3UJBx0Tf2vcg
	2rl24Y5Y+9RybKvJSU/VslPQ7MQfq2xPQEfzGjwBEoYchOMWPcF6Vbb+fi337kuC6hrEbduOP9J
	4pbbVeg63Icl4X3GqHYV5KW/Wjs3rIKXHBrhRgGIlc5Jdlio0A0JTkAP2w/BK/BMtZczgHoT+vi
	E6qcbmZFRJxAdmux5xhjUn9c8R/BEUCFkq8VSJX7Dtwvh3retSLqqSTGbS+k4mDXsEtVtG6KmPs
	TEwrm1Ah5tQ5hWUoGpvV3/qCvEUBYSQFUDGlKXV2XR75OdYLlrMXfIqSn5acISjclbSuimaYir5
	bBex3eY58qpNoSAXwO1XL7Dw=
X-Received: by 2002:a05:6000:2485:b0:4e9:36a7:f96a with SMTP id ffacd0b85a97d-4effb7712f8mr4957215f8f.4.1797953002345;
        Tue, 22 Dec 2026 07:23:22 -0800 (PST)
Message-ID: <11c88f6b-4a5a-417f-9520-00e230b8fde1@gmail.com>
Date: Tue, 22 Dec 2026 16:23:20 +0100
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
 <bfdb4966-5e0d-4043-ba63-4438f1d6a9a6@gmail.com>
 <51f93e58-b7ae-4d35-b234-a78768db58e3@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <51f93e58-b7ae-4d35-b234-a78768db58e3@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1797953003-762FD4E9-824B3BAF/0/0
X-purgate-type: clean
X-purgate-size: 4346
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 3:00 PM, Jan Beulich wrote:
> On 22.12.2026 13:39, Oleksii Kurochko wrote:
>> On 12/22/26 1:12 PM, Jan Beulich wrote:
>>> On 22.12.2026 12:31, Oleksii Kurochko wrote:
>>>> --- a/xen/arch/riscv/guestcopy.c
>>>> +++ b/xen/arch/riscv/guestcopy.c
>>>> @@ -116,6 +116,25 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>>>>                          COPY_to_guest | COPY_gpa);
>>>>    }
>>>>
>>>> +/*
>>>> + * Read the 16-bit instruction parcel at @addr with hlvx.hu. On a fault,
>>>> + * @trap is filled in and ~0 is returned.
>>>> + */
>>>> +static unsigned long read_guest_insn_parcel(unsigned long addr,
>>>> +                                            struct trap_info *trap)
>>>> +{
>>>> +    unsigned long val = ~0UL;
>>>> +
>>>> +    asm volatile ( "\n"
>>>> +        "1: hlvx.hu %[val], (%[addr])\n"
>>>> +        "2:\n"
>>>> +        ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
>>>> +        : [val] "+&r" (val), "+m" (*trap)
>>>> +        : [addr] "r" (addr), [ti] "r" (trap) );
>>>> +
>>>> +    return val;
>>>> +}
>>>> +
>>>>    unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>>                             struct trap_info *trap)
>>>>    {
>>>> @@ -123,7 +142,7 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>>         * Poison the result: if the very first access faults, the fixup skips
>>>>         * over the loads without writing it. Callers must check trap->scause.
>>>>         */
>>>> -    unsigned long val = ~0UL, tmp;
>>>> +    unsigned long val = ~0UL;
>>>>
>>>>        /*
>>>>         * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
>>>> @@ -134,26 +153,10 @@ unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>>>>         */
>>>>        if ( read_insn )
>>>>        {
>>>> -        asm volatile ( "\n"
>>>> -            "1: hlvx.hu %[val], (%[addr])\n"
>>>> -            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
>>>> -            /*
>>>> -             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
>>>> -             * more to read.
>>>> -             */
>>>> -            "   andi %[tmp], %[val], 3\n"
>>>> -            "   addi %[tmp], %[tmp], -3\n"
>>>> -            "   bnez %[tmp], 3f\n"
>>>> -            "   addi %[addr], %[addr], 2\n"
>>>> -            "\n"
>>>> -            "2: hlvx.hu %[tmp], (%[addr])\n"
>>>> -            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
>>>> -            "   slli %[tmp], %[tmp], 16\n"
>>>> -            "   or %[val], %[val], %[tmp]\n"
>>>> -            "3:\n"
>>>> -        : [val] "+&r" (val), [tmp] "=&r" (tmp), [addr] "+&r" (guest_addr),
>>>> -          "+m" (*trap)
>>>> -        : [ti] "r" (trap) );
>>>> +        val = read_guest_insn_parcel(guest_addr, trap);
>>>> +
>>>> +        if ( !trap->scause && !INSN_IS_16BIT(val) )
>>>> +            val |= read_guest_insn_parcel(guest_addr + 2, trap) << 16;
>>> Looks quite a bit nicer to me, thanks. Tangential question: Is the address
>>> wrapping in the middle of an insn well-defined?
>>
>> If I correctly understand your question then yes.
> 
> Good, as it makes things easier.
> 
>> The unprivileged spec makes the address space circular: "The memory address space is circular, so that the byte at address 2^XLEN-1 is adjacent to the byte at address zero. Accordingly, memory address computations done by the hardware ignore overflow and instead wrap around modulo 2^XLEN." So the guest's own fetch of a 32-bit instruction at 2^XLEN-2 takes its upper parcel from address 0, and guest_addr + 2, being unsigned, yields just that.
> Only for XLEN == BITS_PER_LONG.
> 

So we have to calculate a mask from the guest's XLEN:
   unsigned long mask = GENMASK(xlen - 1, 0);
and then apply it to both addresses, i.e. guest_addr & mask and 
(guest_addr + 2) & mask.

~ Oleksii

