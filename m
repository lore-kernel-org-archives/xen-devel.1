Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36B6606A32E
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQbX0mDf
Received: from list by lists.xenproject.org with outflank-mailman.1521810.1709346 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgHi-00069E-2Z; Thu, 10 Dec 2026 15:42:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521810.1709346; Thu, 10 Dec 2026 15:42:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgHh-000697-WC; Thu, 10 Dec 2026 15:42:18 +0000
Received: by outflank-mailman (input) for mailman id 1521810;
 Thu, 10 Dec 2026 15:42:16 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbgHg-00068v-7M
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:42:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgHf-006KsE-Gc
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:42:15 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1ac844-8faa-0a2a0a5109dd-0a2a450293a2-34
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:42:15 +0100
Received: from [209.85.218.47] (helo=mail-ej1-f47.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1ac857-4900-0a2a45020019-d155da2fd92e-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:42:15 +0100
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c516a574bffso355353166b.3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 07:42:15 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c52d36sm201774266b.61.2026.12.10.07.42.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 07:42:14 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796917335; x=1797522135; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bh/TCoHW4GljbD89MxZl54OCZP5Kq1ou0EGQVTppIM=;
        b=TQbX0mDfo8JfgXHVoGwS7s+96r/TiPobsRbtN4toLr8A1nYQZ7qQSPMA8OgIaXs8yu
         mxgubeKkFEEwtGpjQZfijNoad65J/WbCKvCZTXBaZxEiZdLRVwl33wGK+eaPVMQaIQzp
         eup2QJDbgQjkWyOqyEQhtuEjsWonWUIz8AR4GNf4YAdpZhI67BuJ3AV/oTNwT9uadYRM
         cxSqMAFigYtr6ILQBCwouFuAB5UwA3Dl28zFS3dPguNTHLmNYS8PaqQh45ApIZSHQFXu
         JT96DHec10MdJkpc14OYYrzxyEYicjiVO9oxHAG/pg4Nt94GI+CaqUm+J8sZDlAFejqV
         bYmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917335; x=1797522135;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bh/TCoHW4GljbD89MxZl54OCZP5Kq1ou0EGQVTppIM=;
        b=KCXgYXivGnEAbRTC4sogKvLN8zuLkPPyE7STiaGJmYmo65wL6TvTash3c3JbNQBnWf
         Zl4bNH7VrjGa7f4ERe9CkPaW2EhQQxYbgbgbD43aGQVsIrrMsy3VsbaqlMF8eKgcG5RZ
         pKLIh15qAGooyKcpBK3UC/WoJMQtXMBLI7I7AJIEscv2MOwdjAO9VMM23oiUqer0vlw/
         HTyObWlHEm11U0CZxtWLkYCM74QxH1Wu8kLcdDdGPpUgMzLMbANecoD6J+h3ensVoWvG
         CfVV1oGxH4oZ2yL8aKTB2eksZEl2mD9qko2wHXE31/gE7HLXQSYDiFXXBeBeFVA2vaFx
         LqhA==
X-Gm-Message-State: APuU4Z9GfJAj8gwR/C35kQfnQFtBhliidy9mBndl5JCSnVjp0ZAo8spz
	9VpuFaSb+wBIiuE7n7pE1mnYQEYDZzV7cBhscEhMoD46Q2LwY/enDp17FttVXg==
X-Gm-Gg: AZFdTZfbuzfWuxSoHzOUsB8Y3ZIDl0kJ4fsRRrYQmn4B99/U5jcrTuMoPQOoSgfms1j
	bXA8z0T5BySfxiC+zWJC3GUEEgv5qjZG/fAM9M3tPckj5n/nPmZQKbg4W552AfvfC7wGj4xVlK4
	FPQW9hOTL1T+zab/QyOaffLxc+9AORiYVs2lZWikJD3j54TlS4R70I/bMhaaPiEjX/zexT1F6mh
	zsZIX5PBwgDrKZmQF8UK1kowLsP768YWDKdUhSGYlNNxIchXPqpSD4pX9Uo0cPB0eHuvWq9KlOZ
	tV8GSQjE56ResmLiGn584g7EBh2q7dY83/B6Ctikng/lh19Bl9gtG9voYHN2bkqrOEPJq6ur1HV
	Pl+oI97/0YUE/7tLK1+N3vODdtEPeqFqrz0rkoLeE2JrqGtA7nFT1qNy3darWOIbvYk9w25q8t9
	3yQawWGLoDapt8rWXe78qCCEP/5fY++3Ce92Cx+xBX0esk5G2Afa46OssYfkLJGA56TnGr1aRzE
	prhefHbTDOmY/uFNX2/8tjidBPr/PxKdO/y+9+CcOuQH8Cd/Hx72Qpn6uBH7VMzhkyn74Wlc1xx
	vYb7NzqlKydBzk1VUHbCZG5iCkaWBN5QB9JP86wxAzVOa62D7cxzr4QGP6q6mSVqvD6rhlsNCz7
	agA==
X-Received: by 2002:a17:907:3f9a:b0:c55:44b5:8cac with SMTP id a640c23a62f3a-c55965d4862mr521549766b.15.1796917334741;
        Thu, 10 Dec 2026 07:42:14 -0800 (PST)
Message-ID: <2ac20b87-a7b2-4ab8-9509-6003f9bf3c9b@gmail.com>
Date: Thu, 10 Dec 2026 16:42:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: drop the assembler flavour of ASM_EXTABLE()
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>
References: <20261209114847.95344-1-oleksii.kurochko@gmail.com>
 <5d7ef959-3c96-4960-9a84-97fe05bca003@citrix.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <5d7ef959-3c96-4960-9a84-97fe05bca003@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796917335-F13836C6-32E5E10B/10/73395122804
X-purgate-type: spam
X-purgate-size: 2075
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 1:02 PM, Andrew Cooper wrote:
> On 09/12/2026 11:48 am, Oleksii Kurochko wrote:
>> <asm/extable.h> provides ASM_EXTABLE() and the asm_extable assembler
>> macro for use from assembly files, but no assembly file includes the
>> header, neither directly nor through another header, and neither has
>> had a user since its introduction in commit a651dabf873d ("xen/riscv:
>> add exception table support").
>>
>> Drop the __ASSEMBLER__ part of the header, leaving the C one only.
>>
>> No functional change.
>>
>> Reported-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>> ---
>>   xen/arch/riscv/include/asm/extable.h | 17 -----------------
>>   1 file changed, 17 deletions(-)
>>
>> diff --git a/xen/arch/riscv/include/asm/extable.h b/xen/arch/riscv/include/asm/extable.h
>> index 0209b2f3bfa5..2a77a6330f83 100644
>> --- a/xen/arch/riscv/include/asm/extable.h
>> +++ b/xen/arch/riscv/include/asm/extable.h
>> @@ -3,21 +3,6 @@
>>   #ifndef RISCV_EXTABLE_H
>>   #define RISCV_EXTABLE_H
>>   
>> -#ifdef __ASSEMBLER__
>> -
>> -#define ASM_EXTABLE(insn, fixup) \
>> -    .pushsection .ex_table, "a"; \
>> -    .balign     4;               \
>> -    .word       (insn) - .;      \
>> -    .word       (fixup) - .;     \
>> -    .popsection
>> -
>> -.macro asm_extable, insn, fixup
>> -    ASM_EXTABLE(\insn, \fixup)
>> -.endm
>> -
>> -#else /* __ASSEMBLER__ */
>> -
>>   #include <xen/stringify.h>
>>   #include <xen/types.h>
>>   
>> @@ -53,6 +38,4 @@ extern struct exception_table_entry __stop___ex_table[];
>>   void sort_exception_tables(void);
>>   bool fixup_exception(struct cpu_user_regs *regs);
>>   
>> -#endif /* __ASSEMBLY__ */
>> -
>>   #endif /* RISCV_EXTABLE_H */
> 
> I think this is short-sighted.  I think it's unrealistic to expect that
> you won't gain a user of it in due course.
> 
Thanks for the opinion. Lets then keep it for now if no one else has any 
objection.

~ Oleksii

