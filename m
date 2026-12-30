Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC35606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wmtpg5zg
Received: from list by lists.xenproject.org with outflank-mailman.1552670.1724178 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuoK-00054d-67; Wed, 30 Dec 2026 14:37:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552670.1724178; Wed, 30 Dec 2026 14:37:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiuoK-00054W-3L; Wed, 30 Dec 2026 14:37:52 +0000
Received: by outflank-mailman (input) for mailman id 1552670;
 Wed, 30 Dec 2026 14:37:50 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiuoI-00052R-2P
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:37:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiuoH-00Ch3r-FZ
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:37:49 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b35173a-e002-0a2a0a5209dd-0a2a45098b82-16
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:37:49 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b35173d-be1a-0a2a45090019-d155802abca7-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:37:49 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so50545605e9.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 06:37:49 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm931331685e9.13.2026.12.30.06.37.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 06:37:48 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798641469; x=1799246269; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zpt2C+p9pkBx6RZQSxj8HGyAShOcg8OOASzGYvsr7L4=;
        b=Wmtpg5zgE0HY1OAAxt920r14J+tK57PSCQky/zez4nV7blR+FWg1zLkI5A9NFJV4z8
         5Lsx537Mj3/8lbyQoh6jZ/irxcPZ3sRxwDWrUDPYwmLUOyadH2OT0ORlHYugNfk09d8s
         uksdOGSbiC5Enlqa+H8ot8nF8f9DlkAd1KMCl8T9QvkpvA0ohNjREU6sNdWK+HwuuOxt
         M1DgSKMsC+phbFFyZR87eqNp3HD9qhMQ260/nHFDPccBJzBQX5NM3LoWMNn0w7C/EStt
         RCLoJsToxrzZ9AG/UyS9uihUzO+ukh8iT1q2Jja0h2pgh0hBGhcCAHaVoLql9paobsq8
         VuSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641469; x=1799246269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zpt2C+p9pkBx6RZQSxj8HGyAShOcg8OOASzGYvsr7L4=;
        b=tQag7GvuGXrxaTKWnUXSJF9FuXOdm2NGMFKRwXTQZ6pcv+xbSlwyIFJYL3GNeD5oNJ
         EGWFnyJrY5HAaXcaS/+9yOKiVMXDDC2KMmQq8ZCssph22uqp7D1NcF6P3nCIW7PU49d9
         mgDFeU0kAi5HZbg+b9XnOXXMiGpJ+IOjUL4S8OEbCCyJbZJEyzl9btGwsE36FGzOjdqs
         ONhA9RNQp6XSMei4+krFWpEAOx76VXIFT2NnAhB0e8iRqyvE659k2AEAtSsMJM/+8rf9
         A3Q0d9SoVFdrZTFK8vRppmufUMEOW2UCrpz67MXy7uDmvfNMFmGU9XZvq1Nfzn/dIrYu
         aTyQ==
X-Gm-Message-State: AB4q+uGTPBRP4WPIAFx0qAXNBIQokUt9O5rwhUxL/BmLcALZhpgMXtBY
	uWNW/DMw9h1f6ezmie86SJpmGG4Xd+vRrACoNYvM5sqwPccXnrY/ku/G
X-Gm-Gg: AZFdTZfrgSwnI+UMpT4nHcYvLVk3BRQcT2JNvGrm4Nh/LeTfFEu5lbrOYwXMfi5CPIK
	ZaA80TEWgAQAIMP+b5YIhjkdQ8Pmb2OnuQWxIdSGSfSgBIaBENieOntfAsHPUpmayKplIZ1vUjb
	8X7DZ/YbOOIRRYrzdoHa+5ZYkXC4OtrIgsjrHZ0jOM5Cdrfgj5VkBC6KRZ1FdeKWp5W5wwYA057
	we22UGvLTekEKH4UvnpEeb7NM2ASDesQ0HPbhMeLsVBkVcvOT7ioVXaPyrsfO5L+wwIBPpng4NB
	Zm5h0kNDmdnRFw46XIGtqzUbNLlFwMLPtw1Ablv1UHTsHUqb7OBWuv14oy2kriNMCQzgYpk1oBq
	YIAGc/TIREJvhFRC1ThBOryZFsU+053YFZWsZ8iaVzeDLtmls5B/7PrCRTArhQHLnG7dkUYdhOo
	cy2sopffnGtktvmb0gMn/Uf+8WmSseRRw+NUFjvzyKfBHzMIws1+ekuG17sqGK3PlvlVZjPKag3
	Bg/5wKAHAEr7hcX+e6L4zv2t7Ml56hgy/c4mArFlZWUSGU+ZMKCZtH86vjso+BVDboXUo/CN0aa
	xO3/58L7LpWMV53gVovK0uoD46Ezz3DXOfiFAc04txEpUTooS27BvYmSJYIsRbgmkKWAK0+co4g
	mUNqOWUbrKvnw89nv4YH9DYM=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr440243595e9.20.1798641468885;
        Wed, 30 Dec 2026 06:37:48 -0800 (PST)
Message-ID: <cc6dfccc-6192-4047-b740-e820ac79c5b5@gmail.com>
Date: Wed, 30 Dec 2026 15:37:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 04/39] xen/riscv: implement virtual APLIC MMIO
 emulation
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Romain Caritey <Romain.Caritey@microchip.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <bac944d6ad9a6d545b6f01f64c8238e5381691e5.1798106449.git.oleksii.kurochko@gmail.com>
 <1798558415.8631fc262581453bbf619ec5b2062170.1a2c26f7851000ce5a@vates.tech>
 <7b5e25e1-02f9-41a2-886d-74e6b67a2170@gmail.com>
 <1798641256.8631fc262581453bbf619ec5b2062170.1a2c75f89210008dff@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798641256.8631fc262581453bbf619ec5b2062170.1a2c75f89210008dff@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1798641469-FC817034-BAD6B1E7/0/0
X-purgate-type: clean
X-purgate-size: 3697
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 3:34 PM, Baptiste Le Duc wrote:
> On 2026-12-30 11:33 +0100, Oleksii Kurochko wrote:
>> [ ... 6 lines skipped ... ]
>>> Just for my understanding, when you said "the ones a h/w IRQ is routed
>>> to", you are talking about the domain, right? The sentence confuses me,
>>> as it could also be interpreted as the h/w IRQ being routed to the h/w
>>> sources of a domain, which is nonsense.
>>
>> Both, in a way: route_irq_to_guest(d, virq, irq) passes the physical IRQ
>> through to the domain and connects it to source virq of the domain's
>> vAPLIC, with virq == irq. A source of the domain (a vIRQ) and the
>> physical IRQ are thus different things which happen to share a number,
>> and a source may also have no physical IRQ at all (a virtual source,
>> whose line an emulator in Xen drives).
>>
>> I'll reword it to make that explicit:
>>
>>     Only the h/w (passed-through) sources of a domain are emulated: those a
>>     physical IRQ passed through to the domain is connected to (see
>>     vintc->hw_irqs). As a vIRQ has the number of its physical IRQ, the
>>     accesses to their registers are passed through to the registers of the
>>     same sources in the physical APLIC.
>>
>> Is it clear now?
> Yes it is! IIUC, it would mean that a virtual source could doesn't have
> physical IRQ number at all (which seem logic though). Is my
> architectural understanding correct ?
> 
>               h/w source
> 
>    HW         device
>                 |
>                 v
>               physical APLIC         (no physical IRQ)
>                 |
>    -------------|---------------------------------------
>                 | pIRQ n             virtual source
>                 |
>    Xen          v                    emulator in Xen
>               route_irq_to_guest()     |
>                 |                      |
>                 v                      v
>               vAPLIC source n        vAPLIC source m
>                 |                      |
>    -------------|----------------------|----------------
>                 | vIRQ n (== pIRQ n)   | vIRQ m
>    Guest        v                      v
>               driver                 driver
> 

Yes.

>> [ ... 71 lines skipped ... ]
>> The ASSERT() above checks only that the lock of the source is held, not
>> that IRQs are off: spin_lock() would leave them on, and spin_is_locked()
>> doesn't even tell that this CPU is the holder.
>>
>>       /* IRQs are already off under the caller's lock of the source. */
>>       ASSERT(!local_irq_is_enabled());
>>       read_lock(&vimsic_state->vsfile_lock);
>>
>> read_lock() rather than read_lock_irqsave() is fine here only because
>> IRQs are off: vsfile_lock is taken with IRQs off elsewhere (e.g.
>> imsic_ctxt_switch_{from,to}()), and a lock has to be taken either always
>> with IRQs off or always with them on. The comment says why they are off
>> here, and the ASSERT() checks it, so that a caller taking the lock of
>> the source without disabling IRQs gets caught.
>>
>> So this ASSERT() is only needed to catch the case if this statement will
>> be changed. I am okay to drop it generally as this function is static
>> and is called from the place which guarantees IRQs are off.
>>
>> I will drop ASSERT() and keep only the comment.
>>
>> Are you okay with that?
>>
> Ah I see, I was mixing up the two locks. I'd be okay to keep the
> ASSERT() as it makes the precondition more clear but maybe name the lock
> explicitly in it, e.g.:
> 
> /* IRQs are already off: callers use spin_lock_irqsave() on the source. */
> 

I will update then.

Thanks.

~ Oleksii

