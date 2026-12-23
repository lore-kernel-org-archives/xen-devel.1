Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCC2606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCh/JtVq
Received: from list by lists.xenproject.org with outflank-mailman.1546336.1721282 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgIbk-0000av-K8; Wed, 23 Dec 2026 09:26:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546336.1721282; Wed, 23 Dec 2026 09:26:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgIbk-0000al-Gq; Wed, 23 Dec 2026 09:26:04 +0000
Received: by outflank-mailman (input) for mailman id 1546336;
 Wed, 23 Dec 2026 09:26:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xgIbi-0000af-Ef
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:26:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgIbh-00A5kb-Ri
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:26:01 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2b9397-bab6-0a2a0a5309dd-0a2a4506b5cc-38
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:26:01 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2b93a9-195a-0a2a45060019-d1558030f0ae-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:26:01 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so16081935e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:26:01 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm365105585e9.3.2026.12.23.01.25.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 01:26:00 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798017961; x=1798622761; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2iK6idpIWy8TxjVKf2Q8+z812k4DvNdFTH2+6AZsGs8=;
        b=KCh/JtVq4PeS590g79+XymI1zkSIQ+UZMCplY2doS10nwwfm0waYhNFgQ8AHwj0TBQ
         ju0bwN5gk6DdsPE4joi7E8j9+JSU9XqsmxnleS37ByJQCFnraVpAhsfZo8eFmQOvP6MP
         zzvUE0ssprYJPKieOavyrdjzYSm9H2Juf7wfyI2cM7g/FlcAI/TIKi1G+dBWhuhYYKKF
         v3LwW843JecBqgkPSHuwXHLB0SiQoASHwfTofLD9ZvxoQm4nqPSCR+eiQdoxeS+PqOXF
         RAFEfDONZkC7PxEmC/DlpiK3SEfDgT4NQUqYkQbJ6NMJDf8D9/sIJHyE6DSxt6qrD/Q6
         lxSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017961; x=1798622761;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2iK6idpIWy8TxjVKf2Q8+z812k4DvNdFTH2+6AZsGs8=;
        b=V0m47E19pUe2lIAU8J0F3r5iMwZ54RQx4RCgooih+U/MjnAABHP/3esUrNkv+CBHxG
         ky6RaPxgGtKonZtL2+vfpZg+174bk0eaq6ob8yU8Peo23/5Kdf8eMCCoxLLiltqMv4iB
         5EYSTrIjrKRiE+Yu9tl6QUavv3ep+uMDgwZE9Xv6ajvHimFABTFj5cNH10Dfx1XFGGXS
         yXISqMJbvK/D4k0BJW2ngf1QGSdyAFCWL0Fy7i/3Td5+lVKRYdTco1Wm5lA3KrCxiDQX
         70ScWpAW0/T3jJM8JvNy6G8tNzjHmQq5NjNFDHWu4GqyCs1GmJq6pFMf2ZuPUOH8G0Ze
         /wNA==
X-Forwarded-Encrypted: i=1; AL+hErGC191ZjYbRX62rCNfoDweY+fS9lMyUQgsJWSltf+qAEwg2N/DWIPApQLVLQIe6RsNXjHvdM3X0BiQ=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGywvXKdRGiFA85jqKRyKlqz6X84oY0b35Q+u89/dCfS0CVe6aH
	rnYpoMh/FeQ92jBHUtHRxW6hVrdtz35L30SBS5jXcdMPx/UtJ+AfXM7H
X-Gm-Gg: AZFdTZc90jN9rmDt/u7HOWfsKsPSBuEJbUyLHMgWxFLGBtHTBUvVMsntQ3PKqQ2Yi53
	jUKKXx5OBA91CHSn5/urrbxPNrfCPIUns1CJjV/goiUOcxKZborpodEUWei5vIf2ET/bKohkqSi
	5DZdmS3M7BlXMoZ+dKtS9FMMHwT5nqF6FvbkwgL4BNfSEuMX4Nz0hWuW1zuyFrfX4mAzm+RKd7G
	e0+M0H3y9kUNcPLy6/Hqr0oBkfZiJhcpFPQOW4L4zvOboRwobF10DJNSvGdRYpbl5ybKZ2ueqC2
	eHs7qBMl8GwDOb1yP2GGvRXYsHfq4j4jJ4YbFedS6iiS98FGKoTGq+ROT9SniLcINygqAtmdeDk
	TQlVs4+Jygkr2K7/Pj+HytDOrFSS0awi/XGG7AAt6geOrex0HzJBlx1jWf06g65J4cAz8vL3b+Q
	+i5Eedk0PsGCNtLIUQmVQNoqJW6Qvw//BxQqXRLHEX2IhlWa5aMDzV938q2rN3qbOlxEHwoBhC9
	7ZNWuiPiueMB7FjqzaIllFVNEavEdvqqGh5Z7h8L2+psJ6gsdTL6bA/GDc7q4/jQ0HKZ16d43kv
	dl4VJnXqiN/c1rP23hPi0kINFGCYkTcWjXRAsD9rwPslurfkoQwGH/o0IrnwYWR15LrG9OcHY67
	ztsONl4cL/mYPzILL7yGPByo=
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr90405415e9.13.1798017960794;
        Wed, 23 Dec 2026 01:26:00 -0800 (PST)
Message-ID: <3d2ff7f3-6462-41cf-af07-ada4155141fb@gmail.com>
Date: Wed, 23 Dec 2026 10:25:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 32/42] xen/riscv: remap interrupts to new IMSIC VS-file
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
 <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
 <83b0f5ab-8a74-46a0-96af-bac2232a93df@aol.com>
 <a6d450f6-0195-4f12-aee7-ad332a4a0511@gmail.com>
 <863053c1-3af3-43a6-b5c0-d503883d1646@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <863053c1-3af3-43a6-b5c0-d503883d1646@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1798017961-F4A0477B-F5678D9F/0/0
X-purgate-type: clean
X-purgate-size: 2788
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/26 10:17 AM, Jan Beulich wrote:
> On 23.12.2026 09:54, Oleksii Kurochko wrote:
>>
>>
>> On 12/22/26 4:13 PM, Jan Beulich wrote:
>>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>>> @@ -1101,9 +1188,17 @@ static bool imsic_vsfile_needs_move(const struct vcpu *v)
>>>>    void imsic_migrate_vcpu(struct vcpu *v)
>>>>    {
>>>>        ASSERT(v == current);
>>>> +    ASSERT(!local_irq_is_enabled());
>>>>          if ( !imsic_vsfile_needs_move(v) )
>>>>            return;
>>>>    -    BUG_ON("unimplemented");
>>>> +    /*
>>>> +     * The move maps the new file into the guest's G-stage, which takes the
>>>> +     * p2m lock, and sends IPIs to the pCPU owning the old file: both need
>>>> +     * IRQs enabled.
>>>> +     */
>>>> +    local_irq_enable();
>>>> +    imsic_vsfile_move(v);
>>>> +    local_irq_disable();
>>>>    }
>>>
>>> The comment explains why IRQs need enabling, but neither it nor the description
>>> (afaict) make clear why that's safe to do: The caller may expect interrupts to
>>> be continuously disabled.
>>
>> I will extend the comment to:
>>
>>       /*
>>        * The move maps the new file into the guest's G-stage, which takes the
>>        * p2m lock, and sends IPIs to the pCPU owning the old file: both need
>> -     * IRQs enabled.
>> +     * IRQs enabled. That is safe, as they are disabled here only because
>> +     * traps from the guest are taken so.
> 
> Raises the question then why IRQs need to be disabled upon entry to / exit
> from this function. Where possible (and safe) we ought to aim at having
> IRQs enabled, to keep IRQ latency down.

IRQs are disabled on entry only because traps are taken with them
disabled on RISC-V, and do_trap() doesn't enable them again at the
moment. On exit they have to be disabled again anyway: from there on to 
sret nothing may be injected into the vCPU after vcpu_flush_interrupts() 
has written hvip, and hstatus, sepc and sstatus are written for the 
sret, which a trap in between would overwrite.

Handling traps from the guest with IRQs enabled where that is safe is
a change to the trap path of its own, not related to this patch, so
I'll add it to my TODO list. imsic_migrate_vcpu() would then be called
before IRQs are disabled for the way back to the guest, and the
local_irq_enable()/local_irq_disable() pair here could go.

> 
>> An interrupt taken meanwhile can't
>> +     * change the hstatus, sepc and sstatus which @curr enters the guest with,
>> +     * as they are restored from its saved registers, nor deschedule @curr, as
>> +     * softirqs aren't processed from interrupt context.
>>        */
>>
~ Oleksii

