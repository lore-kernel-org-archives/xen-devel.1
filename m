Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22027606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvLH5Efy
Received: from list by lists.xenproject.org with outflank-mailman.1540014.1717950 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWBu-0003YR-9q; Fri, 18 Dec 2026 11:32:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540014.1717950; Fri, 18 Dec 2026 11:32:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeWBu-0003YK-6Y; Fri, 18 Dec 2026 11:32:02 +0000
Received: by outflank-mailman (input) for mailman id 1540014;
 Fri, 18 Dec 2026 11:32:01 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xeWBt-0003YE-Ir
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:32:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeWBs-0003H7-Vn
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 12:32:00 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2519b0-2eae-0a2a0a5409dd-0a2a4504981c-4
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:32:00 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2519b0-b57f-0a2a45040019-d155dd35d921-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:32:00 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so1075191f8f.3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 03:32:00 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eca70db00bsm8797337f8f.1.2026.12.18.03.31.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:31:59 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797593520; x=1798198320; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jOOFATh+/7pG2CZ7w34gA89vUu0V5bVoUa2iESQP508=;
        b=YvLH5EfyMSpGTVq4WefzIg6SKeLBzzJOuHvuHTeC5jIDAzN8SroLHIY8kmMMIrYYcM
         JzKGhym9ftE3PHUCvQyTk7f77cOjqM/w533xht6SJiIPgdga8tGg1rsaurPyTDBcUURc
         vT8wNCixnM1yiVnwNTDWLRuGzJ8vJNLAr91Z9MGZznwRKR1W7sKZ0pqXFtJRkc7kndvE
         ZXGr3piJSPzyqTBnmo3D399ktqEODYP/PI8PqjvhXMqbQDIAow0OyqsdjVMoYDaZUIr1
         8a6v2Q/+wUcxmR8YdPuDRf0ic46MmWeHhb6pG1GTBfF0nGPPEzSWfco7CGOcJFCs6Fie
         c6jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593520; x=1798198320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOOFATh+/7pG2CZ7w34gA89vUu0V5bVoUa2iESQP508=;
        b=Ue8G7wO77YusRvriApcmpr3ZLLDvSCLiGuujUN886ui8Mn66iBHxJ9LGVb+l5jpP74
         sSHdhFt8uyhzoDF5Kdwa6gtcKsKBxPAGdXdytK18ctAaevw59SqmmF2C9Kldy72RO2R/
         G3jaqU+8o6unJsgV55t+oC2HDQzckrH4w0ZJYih1yVp2H2mCunJS7JTyruc/ggCGy9ha
         j7TUkoH2szCuAzYDMKEhlwcqKTuy8i0ekbqniQIYl/jYh+qfgcavroITeODILryhwZbL
         1A38eADEeHKpl0/OC235OMBrXeTjbXPbyi9TujqAL0sLyeARm0mAaKd0Gu3oQ25f1Gqo
         Fwsg==
X-Gm-Message-State: AB4q+uHR7hj0JhzIUBl387RnAPfSVOI8pPr5g4bCSovPkaQcpyiGSc7w
	8k6xbep9wyXq7NXY/sJ6hDyNOHVI3z6F9yGrehEg8k5Y6g+AEfXmLRwGxxiycg==
X-Gm-Gg: AZFdTZfDVdf/igi56waxbloxHlw+BkxNoIUtCtanrFJmpldlX7+CycR42RW6d+57Uvb
	ldRxyIvZhhQpS2uQl0MlgZrrmvMWrhhWbo2KZ+w0inkCHgBW+eb7YmTpcmA5JrU1DbLvi53p1U2
	IIw9E0+6YgnJN3QuAI1lrWv4LQkgR6KPX42iPPdY6towb/CcJnqV+nfR0Xv27HiVGFISp2f3L13
	K5C6iLQ1G5hFmZHRELD5Tr3RHG3ssSp3NpChFF5vF5buEFwzsMGnapACRbo1RLgm9vxHuy5viIo
	71r01NcHWr5zwU5JmX/HGfxvzS4+WIzYLqBdqb0/YBUkPxvRNZztcP46oG9Webm5lqOsZ7f2LqT
	teEsYm4Rs1yJWwwOMp0n7NWcGKZ08RYmLnFWkC814gvY95TsX3xZD8UrpIoZsXqsgrFH0MpEvZm
	EUjQjz7EjZ+wiqor17+x0E2vnjgbErqWvrF3VV/KE++ZU+yDBu+esVGZrMap58c0YSnL2X63Erc
	N+8bYMs4cp0QhSj+2enpVQbWnzjNz1sAYvFi+TdYfAAQSIbX+mdJQ/ioXGOV4erwpicsH2jZjHb
	T1i+02RADv+b6706IbBx2BtAS1a+01+Vw563nQAy54lt3k2t69g6EEo8fd49MLNqgp+Mj3N+3JV
	ZYNACrqntJXKwZk6Mem+9LLM=
X-Received: by 2002:a05:6000:40cc:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4ec1c92bb30mr9428485f8f.17.1797593520171;
        Fri, 18 Dec 2026 03:32:00 -0800 (PST)
Message-ID: <cb3165da-4c64-439e-9fec-18fc8cac337d@gmail.com>
Date: Fri, 18 Dec 2026 12:31:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 33/42] xen/riscv: save and clear the old IMSIC VS-file
 on vCPU migration
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <11f506187b5771d2a498c3ed5bc97a9221f5259e.1794562488.git.oleksii.kurochko@gmail.com>
 <1797590666.8631fc262581453bbf619ec5b2062170.1a288c0ccc5000ddb7@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797590666.8631fc262581453bbf619ec5b2062170.1a288c0ccc5000ddb7@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797593520-C3EC6B50-BAAA3622/0/0
X-purgate-type: clean
X-purgate-size: 3692
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 11:44 AM, Baptiste Le Duc wrote:
>> When a vCPU migrates to another pCPU, its guest interrupt file has to
>> move as well: the eidelivery, eithreshold and eip/eie state of the old
>> IMSIC VS-file has to be carried over to the newly acquired one.
> 
> Reading the name of the previous patch, "xen/riscv: remap interrupts to
> new IMSIC VS-file", I would expect this to belong to it, no?

There’s a very fine line between what qualifies for a remap and what 
doesn’t. From migration procedure point of view it is separate steps. If 
it will be clearer from your point of view I would be happy just to 
rename the prev. patch to suggested way ...

> 
> IMO, if you want to keep the patches organized that way, I would rename
> the previous patch to "xen/riscv: retarget interrupt producers to new
> IMSIC VS-file".

... here.

> 
>> [ ... 104 lines skipped ... ]
>> diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
>> index 690a83fd68..c705b287c7 100644
>> --- a/xen/arch/riscv/imsic.c
>> +++ b/xen/arch/riscv/imsic.c
>> @@ -58,6 +58,28 @@ static unsigned int __ro_after_init guest_num_msis;
>>    */
>>   #define GUEST_IMSIC_MAX_MSIS 255U
>>   
>> +/*
>> + * The interrupt identities an IMSIC interrupt file provides are 0 (which is
>> + * never valid, but still occupies a bit) up to IMSIC_MAX_ID inclusive, so
>> + * IMSIC_MAX_ID + 1 bits have to be covered.
>> + *
>> + * Each EIx group covers 64 identities, matching the memory-resident interrupt
>> + * file (MRIF) layout from the AIA spec, where pending and enable bits are
>> + * stored as pairs of 64-bit doublewords.
>> + */
>> +#define IMSIC_MAX_EIX DIV_ROUND_UP(IMSIC_MAX_ID + 1, 64)
> 
> This could use the new macro instead of hardcoding 64, as I suggested
> in the previous patch.

Will use in v5.

> 
>> [ ... 32 lines skipped ... ]
>> +/* Swap a whole 64-bit EIx group (see imsic_eix_check()). */
> 
> Nit: I don't think mentioning imsic_eix_check() adds any value here.

Will drop it in v5, from the similar comments above
imsic_eix_write64() and imsic_eix_set64() too.

> 
>> +static uint64_t imsic_eix_swap64(unsigned int ireg, uint64_t val)
> 
> Btw, do we really need to specify 64 for each of these helpers? I don't
> think the EIx group length could change, and I don't see any use of a
> different group length in the current code.

I'd rather keep the 64. These helpers take and return a uint64_t, and
unlike imsic_vs_csr_*(), which access a single XLEN-wide register, they
access a whole EIx group, i.e. two registers on RV32. The suffix tells
that at the call site, and explains why the body deals with two 32-bit
halves on RV32 without having to go back to the AIA spec to check the
group length.

If you don't insist, I'd like to keep the names as they are.

> 
>> [ ... 36 lines skipped ... ]
>> +static void
>> +imsic_vsfile_local_read_clear(const struct imsic_vsfile_data *idata)
> 
> Nit(style): keep return type and name on one line, break after ( instead.
> 

Will do. Just for my understanding, did you find this requirement in 
CODING_STYLE, or is it simply because that's how it's implemented in 
other parts of the code?

>> [ ... 9 lines skipped ... ]
>> +    /*
>> +     * No atomic accessors are needed to store the values into the MRIF here,
>> +     * as imsic_vsfile_move() always passes it a pointer to a temporary MRIF
>> +     * on the stack.
>> +     */
>> +
> 
> As agreed on v3, please drop the blank line.
> 

Sorry, I missed it. Will drop it in v5, and do the same for the similar
comment in imsic_vsfile_local_update().

Thanks for the comments!

~ Oleksii

