Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D21A606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUyR+EQg
Received: from list by lists.xenproject.org with outflank-mailman.1518068.1706901 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqYV-0007XO-6x; Tue, 08 Dec 2026 08:28:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518068.1706901; Tue, 08 Dec 2026 08:28:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqYV-0007XH-44; Tue, 08 Dec 2026 08:28:11 +0000
Received: by outflank-mailman (input) for mailman id 1518068;
 Tue, 08 Dec 2026 08:28:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xaqYT-0007XB-2P
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:28:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaqYS-004lbu-FL
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:28:08 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b17bf95-bab6-0a2a0a5309dd-0a2a450adafc-12
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:28:08 +0100
Received: from [209.85.218.50] (helo=mail-ej1-f50.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b17bf97-f2d2-0a2a450a0019-d155da32b864-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:28:07 +0100
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so620526766b.2
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 00:28:07 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c556503e637sm149992366b.14.2026.12.08.00.28.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 00:28:06 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796718487; x=1797323287; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3/9JCY5GB8IYIqIN3BaZc7+beoswNL22umav1EIIV0=;
        b=SUyR+EQgN/5VMoHSubmud2j+qZr8zOMc1uMeqIlYnEge3SUnLSqd9cuC2fJE3meMdl
         JIrDxE7pwBZN+17D2+BRWIVUWIm6O4JuPIXdTOppSnePNxoc0eWZeWKCSUyhHuD/CgjV
         LeK2WKIj/4zh5aUpOFfDdbcIjzaMHPFv6UotEY9GzupHqcqd3m2ZdRcnfVm5HiUls7Ru
         emqaQtIPrN1qOIsoZ0OvPGFKbyq0KaQDjoRmEG5FXCIuTdy8PyJcnDUhDuA1zvsS8lr5
         shOesLB9nxwE/UF7Z/LGlt8XTJRJoe2HUiG9Bc920V0Zwv3EP4c3ckY9r8YvqfsfeBlg
         IV9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718487; x=1797323287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3/9JCY5GB8IYIqIN3BaZc7+beoswNL22umav1EIIV0=;
        b=eIjOgopd1hdt/lwEzE+2I0ZnFWwOM7YUubGmcyzwCmnPytPg3NnhoLdeXwgbehynuN
         jGKFgwBDNknX0MUegSqRPSpplsxm1/CYSoN5FNki6flkRJpkLJQISVVP08j/jVWu8h13
         x2mUGRK4A8DqdymUwX30RRzUjKEnDsEomIhTEhjYaSeGs2eLpvA4DFW+RPMA+Ikhgwqg
         MP2AfvDytgUnmUQMrFafEd0PZXObJwZm4Qxq7ieMtoYdOqoqXQI9qDbz5w8Nt2nZcK8/
         x6qS4Bg6mZksV+FynbYFi7BK6QSoHzF/6PDNLc66p8lZm4ZYRYnSV22BYfLeRs/VFi3p
         dI3A==
X-Gm-Message-State: APuU4Z+PoQ5e6z9+M6m2bKEyOJ0Eze1YKwEN2Ymev7wMkQZp6TfHihqI
	RhfbgXgiboQ2W5le2qOc5zoMBypfznue4/HpjFOiWamGpvYEDDQ89s0D
X-Gm-Gg: AZFdTZdUlD4wvlud9mOwYl6AXSEUW+c6jR95HQZcmsCsl2Hr+lPSSsNLxAd9XdqXOdr
	5izgX7yD4XtFT9ujppTOoVRQDabDCZ8PerIzm/2RClgHOEPbJJD0CCH9z3QOxVBXgkH8NSH9zhK
	iIWcsrqAnbDv1OA/qSkOgheBlhbJzFS9X6fkL79MZDnPSHXxd8Yepzt9zTlFqeikzg3jfF4yEI9
	uFW03UsP8cpNUhRSF41Z3ebiFNzsKKVSN2FMQRaptP0UeFgc3PSe1wO1SWUWpEkapU5wUPpSpFw
	Qtds5hUOKi+C6KXcrls5LayrEINFWD1hJ819sX1V2u+5knMTEo5yKZYfk36PTr8JPirdP9f4rKf
	mVdqXvXQUDcecKJYqqdUGkuaq9bFWywIWqzMf06uksr1WW21yYi/kTCpuzGumDv8Y8XS86qHOWx
	Ydb/wL7zOrZwGomWysXHoAcP2QPUEMl1RVNLAKfxal9zTVutNd0n6e2uPXcZE5dIh710VS+mrDb
	7BJ6oVoRx9hS05U3awe7gMo6bAbwqEEkdvCgJ6KDaC+mZsNmNh99mzMH7GYzqPK8Hdqo4DjYU64
	l5U5eNaWcTcyvdmwX6iKqX4dvoDOZestaBJZzU/2haLq2W2fNEzOvohUjjQWQOlYz0mYmZ/0hP8
	J
X-Received: by 2002:a17:906:5cc:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c52732ec158mr551759866b.41.1796718487270;
        Tue, 08 Dec 2026 00:28:07 -0800 (PST)
Message-ID: <66ec9720-8959-44ec-98b7-4f1d644ff560@gmail.com>
Date: Tue, 8 Dec 2026 09:28:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: look up exception table entries by faulting
 address
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org, Bruno Verachten <gounthar@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261203165520.163545-1-oleksii.kurochko@gmail.com>
 <1796381323.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796381323.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796718487-593C4CFC-E17748CF/10/73395122804
X-purgate-type: spam
X-purgate-size: 2604
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 11:48 AM, Baptiste Le Duc wrote:
>> fixup_exception() searched the exception table with a key built on its
>> own stack: key.insn = pc - &key.insn, the distance from the key.insn
>> field to pc. key.insn is an int32_t, so this only works while the stack
>> is within 2 GiB of Xen's text. Today that holds, as Xen runs on
>> cpu0_boot_stack, which is part of the Xen image, and the existing users
>> (csr_read_safe() and the A/D update probe) run at boot.
>>
>> It stops holding once Xen runs on vCPU stacks: these are allocated with
>> vzalloc() in arch_vcpu_create() and sit in the VMAP area, far more than
>> 2 GiB away from Xen's text. The distance is then truncated, the address
>> the key decodes to lands next to the stack rather than in Xen's text,
>> and bsearch() misses the entry, so a fault that is meant to be recovered
>> from reaches the BUG_ON() or do_unexpected_trap() in do_trap() and stops
>> Xen.
>>
>> Pass the faulting address itself as the key, with a comparator that
>> takes it as such. The entries keep their relative encoding.
>>
>> Fixes: a651dabf873d ("xen/riscv: add exception table support")
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Bruno Verachten <gounthar@gmail.com>
>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> I think you are more like a Co-developer of this patches rather than a
> submitter based on our internal review. A Co-developer trailer + your
> Signed-off-by would fit better imo.

I will add:
  Co-authored-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

after Bruno's Signed-off-by then.

>> [ ... 12 lines skipped ... ]
>> --- a/xen/arch/riscv/extable.c
>> +++ b/xen/arch/riscv/extable.c
>> @@ -42,6 +42,20 @@ static int cf_check cmp_ex(const void *a, const void *b)
>>       return (insn_a > insn_b) - (insn_a < insn_b);
>>   }
>>   
>> +/*
>> + * bsearch() comparator looking up an exception table entry by address.
>> + *
>> + * pc_ptr - pointer to the faulting address
>> + * ex - exception table entry to compare it with
> 
> Arguments in Xen comments follow the kernel-doc form, "@name:
> description" (e.g. asm/bitops.h). The "name - description" form is only
> used for the function name on the first line. That first line is also
> over 80 columns. Something like:
> 
> /*
>   * cmp_ex_addr - bsearch() comparator finding an extable entry by address
>   * @pc_ptr: pointer to the faulting address
>   * @ex: exception table entry to compare it with
>   */
> 
> would fit better imo.
> 

I will apply this.

Thanks!

~ Oleksii


