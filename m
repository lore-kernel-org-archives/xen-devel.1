Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2F2606A680
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBNmPGQp
Received: from list by lists.xenproject.org with outflank-mailman.1529815.1712624 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3ce-0008Pq-9R; Mon, 14 Dec 2026 10:49:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529815.1712624; Mon, 14 Dec 2026 10:49:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3ce-0008Pj-6K; Mon, 14 Dec 2026 10:49:36 +0000
Received: by outflank-mailman (input) for mailman id 1529815;
 Mon, 14 Dec 2026 10:49:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xd3cd-0008Pd-31
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:49:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd3cc-00Gw27-G5
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:49:34 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1fc9bc-8faa-0a2a0a5109dd-0a2a4502a3e6-20
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:49:34 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1fc9be-4900-0a2a45020019-d155dd2cd423-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:49:34 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso2080693f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:49:34 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d261772sm9646024f8f.51.2026.12.14.02.49.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 02:49:33 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797245374; x=1797850174; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW/t31bgNJodd45II3zvM+q0KEKIOZPA8QwE8rD/sNY=;
        b=WBNmPGQp0L0QhTHW7OYcZk2iv4uUj3k+2R3VmRAffq/nUPD/aMvPM0R3dfw0mNuzq8
         pzm7KPSOlKBOU/4LaDPsuPGKwhKtVS2SMp1jCDwjIUurqziBtWfGfwUeQvbALoURQjni
         isONXs3XrPtvctAfiLfPwMN2yCXzrBU+4bbb5XUI0C3FMLTfVTnC8PMEJUrns9664fHS
         CWjIhSlvG08JJxtCSYtS3y8sp8gAIX72ricQGGh59Kp1v8OjxSSHxpUJCSCfx0Va8qbl
         QlEvKUxA0iLQD15GU2eKnBWvfZ/ZpU5eInuMbjV4DFnBDS0XFbjvYmQcaFOCqTRDR3CS
         zNBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245374; x=1797850174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW/t31bgNJodd45II3zvM+q0KEKIOZPA8QwE8rD/sNY=;
        b=TU9psBHMMIdKpZFGx3X/JWCqcBIYCfW8yVgIvtdqw1ko/hEpGjrYYW1MrwK0kzIfov
         1PoY9kJ22ybO4491IeQQw/x4nFhCKW6J37+3m6TsbEmkoSjZAY62MCFEhrIirgYJIPlb
         DC6oBADknM6xJqyBxrl0ailZQ0q/4yKfGm2+zWohiA90IdoSWkM4samqJ7ju3+/HBB+/
         2mJaLt3WaibauGCqUDAN9qG8NaNBULvXNaLS8mL4I9wx9Q6+FqpT7od1lUZ13mYUJAbA
         mZJNMqmmxO7svVpfpBtFfqq+G8V6yGnNfmXGDAGYYp1lOc/eM9hDcdU2Kwhapo4F4ucZ
         Y0mg==
X-Gm-Message-State: AB4q+uFeDeuqYT7Jb3iAgLg9AheLIcIQyz3MQVPb0aiCC4wZg6o/LKeE
	Jn9dEHtHJnRq0irEnAktG/5Jsn89bk9smhdD5TG3I0QDOTY0MFgIGoPN
X-Gm-Gg: AZFdTZceHf5qyclHAOgPtUlQ/Fz8szRLAnAIPyio6pjhNAFdEtr1OFjmBbnKxCebXJD
	bKRAARM1nVj2XqzLCF+HXf36qWvrjHqaSHHc4T+zRBNTV3oRQOUFA+x7AbypJuc/qYYhv6hedVp
	1xIV6ObsftyOWuFX03Dp2Ve2l4vYfzHDcjzHp9l1SIJXLTL8ues+MvMo3hNKmvciEV2mdp5ALdW
	+cmaHBTTsU1crVfhoXe2QjvuDdw6yv2npuNo4xBGQOyX4xO5wP7nEkqZJ2hSHwO4uMr9BC5zKq+
	E4XqowTPpn6d1EnhUtJXF/ZCFrh+P3qrXdL42eodH1kSc4a/8oOhzOzsXMi1Bt8Rwzeo++voJow
	fcrIuRWl6x0aa8Vy6CiUHMgUInnM7wCDzTRgPtmau6D4CSO7zRLYwmxuCPri2m63xBBPcShJimm
	E1rKcGDYsazVq+IJr+WVf7FPSLs0yaY0lVKNoSsauUGeSA1S/o5UbtqS6DeWogXIGH9Y6d57szu
	pPH/GN5IKhf8pMGdKZrHfIW2bgnm8x0ti32/rkdAt/Eo4PH+XwFAmQKKpUze9BkvJKxbYqt0OqV
	kIMxPN7hat0pc6r1jjkdVsm3PCyc+GAlxZ86No4q3moOIOvnkX4w/NL9Gqy4FZoC6oP0X1+1wny
	c/g==
X-Received: by 2002:a05:6000:2287:b0:4a6:8012:197 with SMTP id ffacd0b85a97d-4e55710033cmr10056026f8f.2.1797245373703;
        Mon, 14 Dec 2026 02:49:33 -0800 (PST)
Message-ID: <958cda23-4296-4f2b-aefb-290fba7e383b@gmail.com>
Date: Mon, 14 Dec 2026 11:49:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 15/42] xen/riscv: add guest page fault handling stub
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
 <7bbd0bce42dcbff08ec4bb12c3831ae498196bfd.1794562488.git.oleksii.kurochko@gmail.com>
 <1796828447.8631fc262581453bbf619ec5b2062170.1a25b5242c600079ba@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796828447.8631fc262581453bbf619ec5b2062170.1a25b5242c600079ba@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797245374-F33936C6-AB31EDE9/0/0
X-purgate-type: clean
X-purgate-size: 2760
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 4:00 PM, Baptiste Le Duc wrote:
>> [ ... 148 lines skipped ... ]
>> +/*
>> + * Is @htinst one of the special pseudoinstruction values, reported for a guest
>> + * page fault taken on an implicit memory access done for VS-stage address
>> + * translation?
>> + *
>> + * It is enough to check only bits[1:0] as according to the spec:
>> + *
>> + * The value is one of the special pseudoinstructions defined later, all of
>> + * which have bits 1:0 equal to 00.
>> + */
> Nit: the second paragraph is copied from the spec, so "defined later"
> refers to a later section of the spec, not to anything in this file,
> and reads as dangling here. It also doesn't say why checking bits 1:0
> is enough. What about:
> 
> /*
>   * Check whether @htinst holds a pseudoinstruction, which is reported when the
>   * guest page fault was taken on an implicit access for VS-stage address
>   * translation.
>   *
>   * Checking bits 1:0 is enough: per the spec, a transformed instruction or a
>   * custom value has bit 0 set, while every pseudoinstruction has bits 1:0 equal
>   * to 00. Zero means no information and is not a pseudoinstruction.
>   */
> 

Acked.

>> [ ... 121 lines skipped ... ]
>> + out:
>> +    if ( rc )
>> +        domain_crash(current->domain,
>> +                     "unable to handle guest page fault (cause=%#lx) at gpa %#"PRIpaddr"\n",
>> +                     cause, gf.gpa);
> 
> I assume emulate_load()/emulate_store() will call do_mmio(), which
> dispatches to the appropriate MMIO handler. In that case, what about a
> guest doing a single-byte access to the vAPLIC, or touching a hole in
> it? do_mmio() returns -EIO and, with the current code, we crash the
> domain. Don't we want to inject an access fault for -EIO too, as Arm
> does for IO_ABORT? Something like:
> 
>      if ( rc == -EIO )
>      {
>          inject_access_fault(&gf);
>          return;
>      }

Agree, it is what h/w will also do. I will add the following before 
'out:' label:

     /* The device rejected the access: inject an access fault, as h/w 
does. */
     if ( rc == -EIO )
     {
         inject_access_fault(&gf);
         return;
     }

> 
>> [ ... 31 lines skipped ... ]
>> diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
>> index efeba0a9ce..db8873d1e4 100644
>> --- a/xen/arch/riscv/traps.c
>> +++ b/xen/arch/riscv/traps.c
>> @@ -14,6 +14,7 @@
>>   
>>   #include <asm/extable.h>
>>   #include <asm/cpufeature.h>
>> +#include <asm/emulate.h>
> 
> Nit: <asm/extable.h>, already upstream, isn't in alphabetical order
> either; maybe you could fix it here too.
> 

I will take care of that and make it part of this patch.

Thanks.

~ Oleksii

