Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE75606A330
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CHTVF8b
Received: from list by lists.xenproject.org with outflank-mailman.1521829.1709365 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgT1-0008Rd-AU; Thu, 10 Dec 2026 15:53:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521829.1709365; Thu, 10 Dec 2026 15:53:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgT1-0008RW-7k; Thu, 10 Dec 2026 15:53:59 +0000
Received: by outflank-mailman (input) for mailman id 1521829;
 Thu, 10 Dec 2026 15:53:58 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbgT0-0008RQ-Ck
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:53:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgSz-006NIV-Ls
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:53:57 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1acb15-e002-0a2a0a5209dd-0a2a4501cc18-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:53:57 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1acb15-5bcc-0a2a45010019-d155da2af178-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:53:57 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so134355666b.3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 07:53:57 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c7b55bsm206380566b.66.2026.12.10.07.53.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 07:53:56 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796918037; x=1797522837; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6p2B5VCrKzqLtw2nr/RknQBIp78YdcFbvUfkCtyKVDs=;
        b=0CHTVF8b2dycRucEkTsIWKqSEsKFB5u1FxC+6eJWkm2cJVDO2Wn3YXgnGaklGhRA6d
         1/ogiA4C3jzsfSf7kZiTyT2NwqDevUQU1+sY9PBxgoc+nlvE8O3FBx+I9iSmBPissAq7
         f3OPQCtkX9tJSmvtF67gDKfAyDYsofK/Pvsxqh94TTeFMPE+6L2tv9F+5V7cAH9u8IEJ
         vNTLG1bb9EOc+75lGi5Yu+ejos1Vp/7N6/XgHpJnv+7ATKu+plBXQtmmpj0VpB+otr7T
         Bice7/PHtAtIsXbcRkrPh0m2jbuHJeRX0K1Ti7TPed97ny1PzUuxbcbKIxL66FeCjhY2
         +n7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918037; x=1797522837;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6p2B5VCrKzqLtw2nr/RknQBIp78YdcFbvUfkCtyKVDs=;
        b=My8GNNpi1XVyGLSeJzoKH7rH3i1COaCwSUHv5pqyoF4Wzhqe+OWYhHxvRiUMupCS0M
         aXOEyKnoRRAugZOiL/7xOmYpfjKSeC0HY3hGD9dITg1Yyz3gMQxT10bJpynrLmY/nwwy
         W2d6BNXQjI3TS1/2aKz2smoUXuuLBXR3RQOHN7hzA1WQ0cLMRviNIk5PpCGuIxGa8/+E
         qeAwXYFDt0/TAxpb7Ezny/PO/fdrIRwHIZD2SeXH7fwIp57y4QsLrVYBLU0uGTJTQMXC
         LEfCX8RO7J97ZaIl1VGXbrTlHZYsFwika9dgNYrWQrz6PoKvhisQXAhiXwF22T8wuVAS
         sX3A==
X-Gm-Message-State: AB4q+uEtSeNWV8JGiwSOeNXrrGNi27MBuke/GiA1ykbtWXZNZq3rfw0t
	EYWM+1A99jImlYP1UvdMWvVYEUCOUNtoV97cxnEscTYEsZqi75/BPbij
X-Gm-Gg: AZFdTZcCmuIvk5lpgYBjes4Yyf1l++P9Z2GByiHhOWzn+YOOu62hd0VdNdk7H60zw9e
	zhyX5f6Ul74qfnheYylU/136qJuGLzW8hAZZUcb6cqXqiGL/ErUR1DS17KVdtkew2I4A5zKwLbF
	hmfwRI7zKwQxm3cXQqW3HhxsB07/VXAUFcDnZPerBsHJFjRLKKVnx6mj/GMnDHarfx5+ladYFmi
	H0lNOqVDsOksjYiw0JQpddQouLmNIt4zSRLEdchn4dF1YtcfdV84HD5ol6ClHNwlmD77QR30jGX
	1fdGX21eYlfBeJyoZhlMfLR5dZ5+7YYDFvm4ANc4R4kCxm10eIXDk0NK7ZbwIaX4wX1iBM4lY+M
	puzBW3F+CkCK1/RJuQ4Iix+op1zjLq/2QjztBaBwbt52uPQ0G4TShcl6tku6rgyIDK19KhRHTlg
	Rgy1CneA4gjp4M9lWq8xC0t+gYkl+xhA/dcAJdHmXYekkuTzNl61T4mOy4gnK6oQF3nAn+yglAE
	HaGl+EJVELvOLORyxw3wwUdy5DnWK9HKEll6Xl4CU8TvHP/UWSKWw/jlIRdXB6lB5l46H5CKmQr
	0+oyiBMLuDnA9B9R4OqMWn4nkYpfUTVOzXJvCEffaKHtYqffQpB2yu6IUQFLDzEcShR7NtZQQhc
	FMQ==
X-Received: by 2002:a17:906:b355:b0:c4d:18e2:e66c with SMTP id a640c23a62f3a-c5596459883mr345500366b.18.1796918036846;
        Thu, 10 Dec 2026 07:53:56 -0800 (PST)
Message-ID: <2c05b588-4c59-40df-8715-08459d2eca91@gmail.com>
Date: Thu, 10 Dec 2026 16:53:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 08/42] xen/riscv: distinguish h/w and virtual vINTC
 sources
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
 <9074e1ac1d1fcf89668681080bec771dce48209c.1794562488.git.oleksii.kurochko@gmail.com>
 <1796129707.8631fc262581453bbf619ec5b2062170.1a231ac55330004629@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796129707.8631fc262581453bbf619ec5b2062170.1a231ac55330004629@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796918037-BC6E65FD-61578E2F/10/73395122804
X-purgate-type: spam
X-purgate-size: 5516
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 1:54 PM, Baptiste Le Duc wrote:
>> A vIRQ of a domain's vINTC is either a h/w source, one a physical IRQ is
>> routed to by route_irq_to_guest(), or a virtual source, whose line is
>> driven by the emulator of a device in Xen and whose state exists in the
>> vINTC only. used_irqs only tells that a vIRQ is taken, not which of the
>> two it is, whereas they have to be told apart: only a h/w source has a
>> physical IRQ to release when the domain goes away, and h/w registers to
>> keep in line with the guest's view.
>>
>> Track the h/w sources in a new hw_irqs bitmap, the subset of used_irqs
>> a h/w IRQ is routed to. intc_route_irq_to_guest() sets the vIRQ's bit
>> there, so it now takes the domain and the vIRQ, and
>> domain_vintc_deinit() releases the h/w sources only.
>>
>> An IRQ shared between devices is routed to the domain once per device,
>> so vintc_reserve_virq() legitimately fails with -EEXIST for all but the
>> first of them. map_irq_to_domain() now accepts -EEXIST only for a vIRQ
>> which is a h/w source already, so that a vIRQ reserved for a virtual
>> source can't be taken over by a h/w IRQ.
>>
> 
> The commit message says what the patch adds, but not why used_irqs alone
> isn't enough, so I had to dig into the diff and the notes below the ---
> to understand why hw_irqs is needed.
> 
> It turns out that the two problems it fixes are latent: map_irq_to_domain()
> routing a h/w IRQ to a vIRQ reserved for a virtual source, and
> domain_vintc_deinit() calling release_guest_irq() on a virtual source.
> Neither can happen in this series, as no virtual source is ever reserved:
> map_irq_to_domain() is the only caller of vintc_reserve_virq(), up to the
> end of the series, and vintc_set_irq_level() has no caller at all.
> 
> So the message should state both problems, and that they only show up
> once a device emulator in Xen reserves a vIRQ. Alternatively, the
> map_irq_to_domain() hunk could come together with the first such
> emulator.
> 
> Suggested wording:
> 
> xen/riscv: distinguish h/w and virtual vINTC sources
> 
> A vIRQ of a domain's vINTC is either a h/w source, to which a physical
> IRQ is routed by route_irq_to_guest(), or a virtual source, whose line
> is driven by a device emulator in Xen and whose state lives in the vINTC
> only. used_irqs only tells that a vIRQ is taken, not which of the two it
> is, whereas they have to be told apart:
> 
>      - map_irq_to_domain() accepts -EEXIST from vintc_reserve_virq() and
>        goes on calling route_irq_to_guest(). That is expected for an IRQ
>        shared between h/w sources, but would be wrong for a vIRQ reserved for
>        a virtual source, as the h/w IRQ would then get routed to it.
> 
>      - domain_vintc_deinit() calls release_guest_irq() for every vIRQ in
>        used_irqs, which would include virtual sources, while they have no
>        physical IRQ routed to them.
> 
> No virtual source is reserved yet, so it can't happen currently.
> They will once a device emulator in Xen reserves a vIRQ.
> 
> Track the h/w sources in a new hw_irqs bitmap, the subset of used_irqs a
> physical IRQ is routed to. intc_route_irq_to_guest() sets the bit, which
> requires passing it the domain and the vIRQ, as hw_irqs is per-domain
> and indexed by vIRQ. On -EEXIST, map_irq_to_domain() now goes on only if
> the vIRQ is already a h/w source and fails if it is a virtual one, and
> domain_vintc_deinit() releases h/w sources only.
> 

It looks much better to me! I will take it.

> 
>> [ ... 29 lines skipped ... ]
>> @@ -25,14 +25,21 @@ int __overlay_init map_irq_to_domain(struct domain *d, unsigned int irq,
>>       {
>>           /*
>>            * -EEXIST merely means that the IRQ has already been reserved, which
>> -         * legitimately happens when the IRQ is shared between devices. Any
>> -         * other failure has to be fatal: the IRQ would otherwise be routed to
>> -         * the domain without domain_vintc_deinit() ever releasing it again.
>> +         * legitimately happens when the IRQ is shared between devices: the
>> +         * vIRQ is then a h/w source already, route_irq_to_guest() having
>> +         * connected it to the IRQ for the first of them. A vIRQ reserved for
>> +         * a virtual source, whose line an emulator in Xen drives, mustn't be
>> +         * taken over by a h/w IRQ, though. Any other failure has to be fatal
>> +         * too: the IRQ would otherwise be routed to the domain without
>> +         * domain_vintc_deinit() ever releasing it again.
>>            */
> The wording implicitly says "-EEXIST means the vIRQ is a h/w source",
> while what you mean (and what the check below does) is "-EEXIST on a vIRQ
> which is a h/w source already means the IRQ was mapped for an earlier
> device".
> 
> Suggested rewording:
> 
> /*
>   * An IRQ shared between devices is mapped once per device: for the first
>   * of them, vintc_reserve_virq() reserved the vIRQ and route_irq_to_guest()
>   * connected it to the IRQ, so for the next ones -EEXIST on a h/w source is
>   * expected and harmless. A vIRQ reserved for a virtual source, whose line
>   * an emulator in Xen drives, mustn't be taken over by a h/w IRQ, though.
>   * Any other failure has to be fatal too: the IRQ would otherwise be routed
>   * to the domain without domain_vintc_deinit() ever releasing it again.
>   */
> 

Acked.

Thanks!

~ Oleksii


