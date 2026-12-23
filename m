Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114B8606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdTutmw6
Received: from list by lists.xenproject.org with outflank-mailman.1546350.1721290 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgIjs-0002Lo-Co; Wed, 23 Dec 2026 09:34:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546350.1721290; Wed, 23 Dec 2026 09:34:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgIjs-0002Lh-9x; Wed, 23 Dec 2026 09:34:28 +0000
Received: by outflank-mailman (input) for mailman id 1546350;
 Wed, 23 Dec 2026 09:34:26 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xgIjq-0002Lb-Dy
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:34:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgIjp-001dbb-Lk
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:34:25 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2b95a0-e002-0a2a0a5209dd-0a2a4505a274-6
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:34:25 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2b95a1-4cb1-0a2a45050019-d155dd2ae4a5-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:34:25 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso992718f8f.0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:34:25 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f135d086desm7913091f8f.32.2026.12.23.01.34.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 01:34:24 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798018465; x=1798623265; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K4sbOgUqCnvIL3HLkgQLzblmP9/7J5Kp+Fh/BkWXhsQ=;
        b=BdTutmw6zZKM23KuGn6W9RpKPdvoFJL2a6jsOuvLOo6VU2F1DxqUyyavjRzyiUcXGP
         eVbl2q1NAqcnTUA4n1bA19B8I4KMA/lq8aZhbyPIDadEh515NNStDbrDJHMaCnzH1Td3
         JU9+Q+dPnrc1Q45DKvN/ZXGHLz2x28nIgsB56a6scR6auK7le0LaooF2hxJwmk33rCAw
         3XauTjF7lZ4sgtJntBWLZkqnF2m5BABe7yJFQbxsUXzVLEgbYfSRhfTxE2VfPCBAf0dW
         8I+HoGu1NWiZSOV8lOUeE0Y052hBDLEzMjuMq/JRsVxAxPYuMPgoSzPfXNkt8F1qR+Te
         2hjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018465; x=1798623265;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K4sbOgUqCnvIL3HLkgQLzblmP9/7J5Kp+Fh/BkWXhsQ=;
        b=GNTW+RVoNp5z92c05k9DoDnosQSIugcNSsChDXflaPkPQc1EufmxsUxkR+Rbz+YL6X
         XRZgO70bgZm7MFiEIqe3dqIGfAsJpozbGSTnv1lHkyPWnRmtVCz5Sk3L+87IzS1RPaO8
         n2BR1J9me4wMyff2Ui9UOuL+YC7bGchhYkapSLNFq19k0uKOi5uU0v6uE3lfa4WJ7obe
         /0cTPd8vWPaogOALVTlFfXp+R6nCk0MXY75+W81LM5Y0ZZEawXBRRBZhJje9/5BAJKiE
         Wet+NyYewB8rlrZc0zkNcI1ozxHVNHJ2o5mFjjRgGOYn/huFFqIdGgiN3Xt72N3B8q2L
         X2sQ==
X-Forwarded-Encrypted: i=1; AL+hErH9TuTg/5t61OWY8jspdW/ESWgVhAcGfYRMZk9y61IH4OhODEu/CUX+CupGVd1kjQMncBAX+pIx66s=@lists.xenproject.org
X-Gm-Message-State: AB4q+uF9zwGTomHKUrRgWQL530SfHJYDVyoVYZUpZrW+SeOFO+qe5sLq
	PQ5d6D2Zv0rN+H0pNrjEwCPa/1wWIk5zcLjNRg5Q6Mp++3XxYvHAAY9H
X-Gm-Gg: AZFdTZfBQxwSs+PZOAetZqIvCD/QGxTKS3A+uwyccvq9FH1qsaQ63fpy3bqZpgktaYE
	3f9LIaEUmgTirozLSuhedlH0uGsSs8zkODQAGEH3HdFH5tFy4FnEWlQkhbcj2HBbMhHJgdTqIEt
	DBvrI0D/kvnRAMZpauyP3JuD2FvqkYJxOKagEyo5n7wkIvkBGw9KCfdyjR+61ZQj26K3e6Jsvvr
	MSQKScjb8NuDxAUu+bEgvxY+hdqOny+vtx9OvLZdadGXGS8kscucYnh+FcMH2gYxB7XbXDJUp4Y
	yS0Y3NLHJZEcKoi8epSUXddJMDdkrG2NbzopULY3hfBXShpQ6GDsPGRsG75jW1aaB1CAJ86e0kA
	ARwjzJywFpPe7RdghsSBKT8ms0+28cQPcVuGc8mHobpfVAtGpwFCLbqtdB4fOuIxLhRYCVmzFNM
	yC4uvDd98i1n04P9sHdKcePoD1y4vOv7F4cTdZqfexBXYvax5K7e+t5WjaBoNmNgq3RFBjg/znf
	05ctZX9S6A+fe05ml2VwtkUgWQysqOnP07El/5oEfCei7yTGi3ZysDstmDKdrchpgUZ0p5X15aS
	tMGtbFKs+qt191ascT6a37PIruBq7GrlHkx+XzIAC90buWmv5vBOj+B6xVNsnv/3U8adzLDPxzC
	1EsG/eNrB
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr9468648f8f.51.1798018465051;
        Wed, 23 Dec 2026 01:34:25 -0800 (PST)
Message-ID: <1a3f8914-7b9f-4203-96b0-a3f70211a0ed@gmail.com>
Date: Wed, 23 Dec 2026 10:34:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 35/42] xen/riscv: move a vCPU's guest interrupt file on
 its way to the guest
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
 <ee4f883ece499ca810c1f0a339e2a6bbae751cea.1794562488.git.oleksii.kurochko@gmail.com>
 <fece05f7-bf2e-4fe6-a0b1-0e46b9800393@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <fece05f7-bf2e-4fe6-a0b1-0e46b9800393@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1798018465-F64B42A1-3B6FF3F3/0/0
X-purgate-type: clean
X-purgate-size: 2647
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 4:25 PM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> --- a/xen/arch/riscv/include/asm/intc.h
>> +++ b/xen/arch/riscv/include/asm/intc.h
>> @@ -70,6 +70,15 @@ struct vintc_ops {
>>   
>>       /* Restore vINTC state of the vCPU being switched in */
>>       void (*ctxt_switch_to)(struct vcpu *n);
>> +
>> +    /* Move interrupts of vCPU to a different pCPU */
>> +    void (*move_irqs)(struct vcpu *v);
> 
> "to a different pCPU", to me at least, implies that a respective argument
> would need passing. I guess it's not so much "a different pCPU", but the
> pCPU the vCPU is about to run on?

Yes, it is about pCPU the vCPU is about to run on.

> 
>> --- a/xen/arch/riscv/intc.c
>> +++ b/xen/arch/riscv/intc.c
>> @@ -204,3 +204,23 @@ void vintc_ctxt_switch_to(struct vcpu *n)
>>   
>>       ops->ctxt_switch_to(n);
>>   }
>> +
>> +/* Move vCPU's IRQs from one pCPU to another */
>> +void arch_move_irqs(struct vcpu *v)
>> +{
>> +    const struct vintc_ops *ops = v->domain->arch.vintc->ops;
>> +
>> +    if ( ops->move_irqs )
>> +        ops->move_irqs(v);
>> +}
>> +
>> +/* Update vINTC state of @v, the vCPU about to enter the guest. */
>> +void vintc_enter_guest(struct vcpu *v)
>> +{
>> +    const struct vintc_ops *ops = v->domain->arch.vintc->ops;
>> +
>> +    ASSERT(v == current);
> 
> Same question as on an earlier patch regarding the parameter naming.

Renamed to curr here too, along with the parameter of the .enter_guest
hook.

> 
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
>> +    .enter_guest = imsic_migrate_vcpu,
> If the .move_irqs() hook isn't used, why is it being introduced?
The hook is gone in v5: no vINTC implemented it, so, as Baptiste
suggested, arch_move_irqs() is now an empty inline in asm/irq.h. The
state is instead updated by the vCPU itself through the new
.enter_guest hook, which is described as "Update vINTC state of the
current vCPU, which is about to enter the guest", i.e. on the pCPU it
is about to run on, as you suggest.

Thanks.

~ Oleksii

