Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C943606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaPm4BaE
Received: from list by lists.xenproject.org with outflank-mailman.1540353.1718095 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZDM-00046N-EH; Fri, 18 Dec 2026 14:45:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540353.1718095; Fri, 18 Dec 2026 14:45:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZDM-00046G-BM; Fri, 18 Dec 2026 14:45:44 +0000
Received: by outflank-mailman (input) for mailman id 1540353;
 Fri, 18 Dec 2026 14:45:42 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xeZDK-00046A-Km
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:45:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeZDK-00D1TD-13
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 15:45:42 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b25470e-bab6-0a2a0a5309dd-0a2a450ada24-34
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:45:42 +0100
Received: from [209.85.218.44] (helo=mail-ej1-f44.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b254715-f2d2-0a2a450a0019-d155da2cb1d7-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:45:41 +0100
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c567aacc198so344477666b.3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 06:45:41 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90714sm266997566b.13.2026.12.18.06.45.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 06:45:40 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797605141; x=1798209941; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NquKyV5eYFlJ7UQaimyY2NZ1JJk/KfybImBTXkV7UDI=;
        b=FaPm4BaE9GccTOQI0laDqlx2VCeQECn52i9wpR6p6dkft+BnKKRvnltfYEicTnuTpV
         7qnz9e/HKf6MGMmQx7o/p9W4K8AUOVbUUAl1KKvmzoaJqqAllAhsCBnwqb3Jdd3pmSYM
         EqlZhJeAlGTCiu76B4ZbaxvPU2miVTEb5YWtvLWZVvZB1I+r0jpI9hshaN3nVRx3gZ6o
         vl7S8BXI0+ZFVI1ZIOWvEoU8rWxpJermkm0IWqxZsxfVGd4n4aQTSx2CQWn1jgUi2yVt
         HfHeGYOFRc1+7pZFhvslFsTwNSLkwHYkrNYWJfcNQVWJhYHP2lgzyqJul+e4HMJjDuOE
         zZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605141; x=1798209941;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NquKyV5eYFlJ7UQaimyY2NZ1JJk/KfybImBTXkV7UDI=;
        b=R6zdlzfwgDENo/hQSqDn7RoS7JxB+BA+aKjVtPmhzbR+9OLhUwetAiiaK6jOX7VS45
         iWKrvipP/R03jWnl8dBOKKVSdRf9LRR5eS6hdpnWCMj0w00AwQW3lRzgtx138C+6dmN0
         wyFnYP9sviMy6nw4WJUn8+uNlxXIYxgYn+8xnQTtmifCvkyiN9UEMoqZMahFl0YZSbmX
         HDwYTl/k0os5DXEl2PpgffhbgqVcfWpP5GvbFaKkmuYtseqgWaCJdP5NUBOQF1YKtE56
         4ZutAjMtSminbnnkDaMDh0LpbVvxnR9U/zAyogQtm/+ugqt9plqxio1Gce05ghJ+RlqB
         XwPw==
X-Gm-Message-State: AB4q+uHcQzn4kHSahCKbOKTrJUeLcy+c5/uuPmAj3r8r2HAbwKYIQG3o
	DfufHvStbMnFk6hSGoahKNdTWMfqpihOhK592DOtVYSsgndl4PYJyZBh
X-Gm-Gg: AZFdTZcEbPKA+37wPoTb9mCMHz7Uni6qddFLq+W3DPqZke+qx7cSdtYeNJ2vARpHgoS
	cLT8GK/z5p91P42ishljARJyfPIfaIOou6NBZ5YaGYfSMTu37Hjz2VKYyuIOzsxjsXCVVpnY8N2
	CK0RXn+CuFHs2gHvJXkVJf+x3hGsaP96xyn7FToFRsQP72mUxox5SzZpKRJjs730t1P0901y283
	GRZ6pwDbqnP4Myai7/EN7hl4z5MZzeC6lZrtTiR04KGgDTjmMNyYgGLLIPD2XDnQsJ3cTxLNpXN
	foJ+3GsEMzfL3KQD0JDSN6VOzVcjQHxpO1Md6A+k+h+7jb8mzhVBUwheNDZVP/V5KzDLGiG9X68
	HSUx4RJOzPVry9Zdq29QQ7IgYKq8JBupE4KQP7M1YYSFSCouMUY9JJauVtBhk1SBdWY9VEjfN31
	w8t95DnmbLEoYptRr/+uKcmsWPj4wckE5C5sRB6eNfJQBDcJNl8vkHueA2sZMw2rEq8ZtzgQW1B
	Fi+NvZkqWLCFbX12dRxtoFx1nXFJUalxtaUbxv5x9WnE0GtK0Iww0GjFso3qKEgnaHRkelBqzDY
	HiMh0FFqOHj+UXPks+GIrzox+k6k4c0eiG6jy9Xt674wdMFT4QQHvaZYF04tshVNwVwvGI/rNIj
	sTBjw0/OEySbDPxccg0bNZxQ=
X-Received: by 2002:a17:907:3d12:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c56a37606cdmr468323766b.38.1797605141272;
        Fri, 18 Dec 2026 06:45:41 -0800 (PST)
Message-ID: <d8b86a32-fe1f-49e2-8edf-4623d71b17bd@gmail.com>
Date: Fri, 18 Dec 2026 15:45:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 35/42] xen/riscv: move a vCPU's guest interrupt file on
 its way to the guest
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
 <ee4f883ece499ca810c1f0a339e2a6bbae751cea.1794562488.git.oleksii.kurochko@gmail.com>
 <1797603159.8631fc262581453bbf619ec5b2062170.1a2897f6e33000b203@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797603159.8631fc262581453bbf619ec5b2062170.1a2897f6e33000b203@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1797605141-52CDBCFC-5C955491/0/0
X-purgate-type: clean
X-purgate-size: 4623
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 3:12 PM, Baptiste Le Duc wrote:
> I think the commit naming could be confusing, as it gives the feeling it
> implements what we already introduced in previous patches. What about:
> 
>      xen/riscv: hook IMSIC VS-file migration into guest entry
> 
> ?

I will apply that in v5.

> 
>> [ ... 20 lines skipped ... ]
>> With a and b being the old and the new interrupt file of v:
>>
> 
> Nit: please use A/B or "1"/"2" instead of a/b, which doesn't read well.
> Like:
> 
>      With A and B being, respectively, the old and the new interrupt file
>      of v:
> 
>>
>>      pCPU migrating v                  new pCPU of v
>>      ----------------                  -------------
>>      sched_unit_migrate_finish():
>>        move v to the new pCPU,
>>        drop the scheduler locks
>>                                        vcpu_wake(v)
>>      arch_move_irqs(v):                v switched in, enters the guest
>>        take, clear and map file b      with hstatus.VGEIN still naming
>>        retarget the APLIC to file b    file a, i.e. a file of this
> 
> Nit: could you also add "-" to make clear where each sentence starts and ends?
> Like:

I will apply both Nits in v5.

> 
>      arch_move_irqs(v):
>          - take, clear and map file B
>          - retarget the APLIC to file B
>          - sync, save and clear file A
>          - [...]
>          - hstatus.VGEIN = B
> 
>>        sync, save and clear file a     pCPU's IMSIC
>>        fill file b
>>        hstatus.VGEIN = b  ---------->  lost: the next trap from the
>>                                        guest overwrites the frame
> 
> Btw, this type of schema fits very well to explain migration stuff.
> Wouldn't it be worth having a dedicated place in the doc to explain the
> migration? I could help do so if you want.

I think, we could do that separately, outside of this patch series. 
First, it would be nice to stabilize approach and then write a doc just 
not to update this doc each time while an approach isn't freezes fully 
with all its corner cases. I will add to TODO and return back to you 
with that when a better moment for such doc will be.

Does it sound okay to you?

> 
>> [ ... 8 lines skipped ... ]
>>      old pCPU of v                     new pCPU of v
>>      -------------                     -------------
>>      v switched out: HGEIE[a] = 1
>>      v moved to the new pCPU,
>>      arch_move_irqs(v): no .move_irqs
>>
> 
> Nothing in this patch series uses .move_irqs, so why couldn't we drop it
> and keep arch_move_irqs() an empty static inline, as PPC does, with a
> comment pointing to vintc_enter_guest()? It can come back with its first
> real user.

Right, arch_move_irqs() has to stop BUG()ing, as the scheduler calls it
through vcpu_move_irqs() once a vCPU has changed pCPU, but an empty
static inline is enough for that. No vINTC implements .move_irqs, so
I'll drop it together with the dispatcher in intc.c, make
arch_move_irqs() an empty static inline in asm/irq.h pointing at
vintc_enter_guest(), and keep the explanation in vaplic.c next to
.enter_guest.

> 
> Anyway, the approach itself looks fine to me, as x86 seems to also move
> posted-interrupt state from the new pCPU.
> 
>> [ ... 116 lines skipped ... ]
>> diff --git a/xen/arch/riscv/intc.c b/xen/arch/riscv/intc.c
>> index 70dfe6cd6f..449f6b2524 100644
>> --- a/xen/arch/riscv/intc.c
>> +++ b/xen/arch/riscv/intc.c
>> @@ -204,3 +204,23 @@ void vintc_ctxt_switch_to(struct vcpu *n)
>>   
>>       ops->ctxt_switch_to(n);
>>   }
>> +
>> +/* Move vCPU's IRQs from one pCPU to another */
>> +void arch_move_irqs(struct vcpu *v)
> 
> As I said above, couldn't we drop this ...
> 
>> [ ... 30 lines skipped ... ]
>> diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
>> index eb2a263cee..b849ea1c97 100644
>> --- a/xen/arch/riscv/vaplic.c
>> +++ b/xen/arch/riscv/vaplic.c
>> @@ -623,6 +623,13 @@ static const struct vintc_ops vintc_ops = {
>>        */
>>       .ctxt_switch_from = imsic_ctxt_switch_from,
>>       .ctxt_switch_to = imsic_ctxt_switch_to,
>> +    /*
>> +     * No .move_irqs: the scheduler calls arch_move_irqs() from any pCPU, and
>> +     * in sched_unit_migrate_finish() with the vCPU free to run on its new
>> +     * pCPU meanwhile, while a guest interrupt file can only be moved safely
>> +     * by the vCPU itself. It moves it on its way to the guest instead.
>> +     */
> 
> ... but keep this explanation instead?
> 

Lets do in the suggested way.

Thanks.

~ Oleksii


