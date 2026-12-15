Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B73606A68A
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJbe9Dt4
Received: from list by lists.xenproject.org with outflank-mailman.1531755.1714174 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdR3B-00062P-Fu; Tue, 15 Dec 2026 11:50:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531755.1714174; Tue, 15 Dec 2026 11:50:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdR3B-00062I-CW; Tue, 15 Dec 2026 11:50:33 +0000
Received: by outflank-mailman (input) for mailman id 1531755;
 Tue, 15 Dec 2026 11:50:32 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xdR3A-00062C-3K
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 11:50:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdR39-0066yH-Fp
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 12:50:31 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b212980-bab6-0a2a0a5309dd-0a2a4507925e-30
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 12:50:31 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b212987-b4ea-0a2a45070019-d155802eece6-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 12:50:31 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso6020365e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 03:50:31 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm41468485e9.5.2026.12.15.03.50.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:50:30 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797335431; x=1797940231; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RhfwAU18oTFzFn27p0UHx04M2iu/Of+eE3srqxe5ZPs=;
        b=FJbe9Dt4Oa/3EED4Ga2KbD5H/6wPfe7Z5K5ykemrvWNXOVsyqOOhttahNQ/BPqi1Yz
         1Meu4ydFeReVPI6VoTPJ4RrlWtBLsun3xTc2fBQKFJYgIwHn6U3j4wAOYq3U/yr9ZM6A
         TcfhwJOXRsq6YZXHQqaotMc4ab7+Brt9+Cden40aflWxMCPiuF9IA2ddio+joygLHxV5
         YQ38XEhflReACJ+fPny7leuTKf1TxyIkMRx3FMgUa3iAIbS+uj/ok5PG7F9SY/KRRICJ
         /iByKLIiYQEyjX6tWM/3MBd4Pid5Jm0I6hA7/x9rJcrU/Ug89XT1WjQDA/qBY0Xi7oGz
         5ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335431; x=1797940231;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RhfwAU18oTFzFn27p0UHx04M2iu/Of+eE3srqxe5ZPs=;
        b=ZLKVcuz+ehAW+FitwFedAcDv41d7Rd86rKitqe/bF92tiBv3nPNJOAgV7bXZLBoUr7
         0S2nH2OV+5IDUYbUdYwF93+QAsKiXgtBEQTx09oII/dWKhU66IlsLVOD/K8Cb+E3bHbc
         qW2J9ouSnq7AHp5yA3XNCo8rcQtwHQx61rLarYLV/YULaEjowU+K0HnshI9G8cqXV4L3
         4u2EZdSRtfjPBJ7yuatStyEo83VeJ2S7Jr9Z1KmAIP9W3aeuBRg2OoQOR2V4UE/64spZ
         LIUr9WgA8QRciqPX25eOPoSvVx6lz19y7TJwaGK3GuaVirYlZNwuB4rKaCcPoYzZSurM
         UvCg==
X-Gm-Message-State: AB4q+uEwgzM4nawI3em+33Y6lkg+tZVU5hLusdcTJyiEfLReCcLENXWW
	rCUrc13fOIXKK98WtE+rh9YLj3uax8HVnBWSFvMYW1t1DVhErT/AAXow
X-Gm-Gg: AZFdTZfDsTa8JrLLZHXZg4yIajmNuTosRDECXS941ONnJG7eUjru8qLhnh0mI9BJofv
	9QGFJCAVLFlfd1XYAwv8CBK144sg48Z4QVYhsvBbgvCqVIW0lSvZ8IINT8DtEvkOUCPHM/deDtb
	IgWU7SkASIRA99s5FYu+OLPuF0wPR032VysK4GFe7qEjRFhGRiKIMlOXvHJjD34NjqsddobmE1O
	rrGkmcNZV1vC5PGanAJUY0M9Iz+RXYClN+B94fgVHHkxRz6m37HQpgvl/v8Ole55OqCLbEmYSGk
	6bVeU+SrA+wuGRSPLQo+93g+ZviffsSE/I9ODIUaSq+z5NQH2lv9HTzLI2z7SBd4Za79A7tKlJD
	60GEkoHv5hcFkyFIxwZlLZIk6r9dN91Q3S0k/9LK+ML/mXSOR33WJgl+BnV77G1YTeZuSn2MJSi
	PGfhiAJsbagD8Ur6qCNuGIKc7Bp+cjw7rHqJtABt18wo7qIiEP2ldKctVfy9ijzbBjlXeFrS4e3
	0R/UcREpGo2OlIwewyitO75cqpdl8bOFHgUsSu+pBMa+tUjxq/TKsgGvSVb10mQN7U5nYOmUHLK
	5Nkiz9ghj1pEJQHp92+KDkPvnJy4A6NS/Z5FvMXVu4fkWIy+J5uoP/V2Ky0YXf/DFe9W4JOmhSv
	t6A==
X-Received: by 2002:a05:600c:468c:b0:4bd:896c:cad3 with SMTP id 5b1f17b1804b1-4bd896ccaf2mr57023285e9.10.1797335430709;
        Tue, 15 Dec 2026 03:50:30 -0800 (PST)
Message-ID: <67b1878c-c5c1-4f8a-b80d-95f71d59bdb2@gmail.com>
Date: Tue, 15 Dec 2026 12:50:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 27/42] xen/riscv: introduce vaplic_reconfigure_target()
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
 <568802d1085d3c0afe047d9a4b14a7d632557dd4.1794562488.git.oleksii.kurochko@gmail.com>
 <1797265515.8631fc262581453bbf619ec5b2062170.1a2755f63cd000a182@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797265515.8631fc262581453bbf619ec5b2062170.1a2755f63cd000a182@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ef75cf/1797335431-356C2AE4-44C01BC8/0/0
X-purgate-type: clean
X-purgate-size: 6280
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 5:25 PM, Baptiste Le Duc wrote:
>> [ ... 81 lines skipped ... ]
>> --- a/xen/arch/riscv/aplic.c
>> +++ b/xen/arch/riscv/aplic.c
>> @@ -129,7 +129,11 @@ static unsigned long aplic_hart_index(unsigned int cpu)
>>   /*
>>    * v->processor can't be used here: during a migration it names the new pCPU
>>    * before the interrupt file is moved there. The caller has to hold
>> - * vsfile_lock until the result is written to the h/w.
>> + * vsfile_lock, so that the guest file id and the pCPU owning it are read as
>> + * a consistent pair. A value may still be built from the old file just
>> + * before a migration publishes the new one, so whoever publishes a new file
>> + * has to call vaplic_reconfigure_target() afterwards, to rewrite every
>> + * source targeting the vCPU.
>>    */
> 
> Nit: I found this hard to follow, especially with the word "publishes"
> isn't defined anywhere. What about:
> 
>   * The caller has to hold vsfile_lock so that guest_file_id and
>   * vsfile_cpu are read as a consistent pair. The lock doesn't keep the
>   * result fresh because value built just before a migration updates the
>   * pair still targets the old file. Therefore, The migration code must
>   * call vaplic_reconfigure_target() after updating the pair, to rewrite
>   * every source targeting the vCPU.
> 

In v5 the part about the lock has moved to a paragraph of its own above 
(as a result of addressing one of the comment to one of prev. patch), so 
I'll take your wording for the rest:

   * v->processor can't be used instead: during a migration it names the new
- * pCPU before the interrupt file is moved there. A value may still be 
built
- * from the old file just before a migration publishes the new one, so
- * whoever publishes a new file has to call vaplic_reconfigure_target()
- * afterwards, to rewrite every source targeting the vCPU.
+ * pCPU before the interrupt file is moved there. The lock doesn't keep the
+ * result up to date, though: a value built just before a migration updates
+ * the pair still targets the old file. The migration code therefore has to
+ * call vaplic_reconfigure_target() once it has updated the pair, to 
rewrite
+ * every source targeting the vCPU.
   */


>> [ ... 43 lines skipped ... ]
>> +/* Decode the target vCPU from a TARGET snapshot (NULL if none). */
>> +static struct vcpu *vaplic_target_decode_vcpu(const struct domain *d,
>> +                                              uint32_t target)
>> +{
>> +    unsigned int hart_idx = MASK_EXTR(target, APLIC_TARGET_HART_IDX);
>> +
>> +    /*
>> +     * Skip a source whose EIID is 0: interrupt identity 0 is never valid at
>> +     * an IMSIC, so such a source delivers nothing and needs no retargeting.
>> +     * The AIA spec leaves target[] UNSPECIFIED after reset, but the vAPLIC
>> +     * state is zero-initialized, so this also covers every source the guest
>> +     * hasn't programmed yet, which would otherwise decode as targeting vCPU0
>> +     * (hart index 0) and have its h/w TARGET register needlessly rewritten
>> +     * on every vCPU0 migration.
>> +     * The hart index range check is only a guard: the write path refuses to
>> +     * record values with an out-of-range hart index.
>> +     */
>> +    if ( !(target & APLIC_TARGET_EIID) || hart_idx >= d->max_vcpus )
>> +        return NULL;
>> +
>> +    return d->vcpu[hart_idx];
> 
> hart_idx comes from a guest-written target[], might be better to use array_index_nospec(), as
> vaplic_target_write() does.
> 

Good point. The write path already refuses an out-of-range hart index, 
so this is defence in depth, but I'll use domain_vcpu() here, as
vaplic_hw_target_write() does: it does both the range check and
array_index_nospec() so it will look like:

@@ -264,13 +264,13 @@ static struct vcpu 
*vaplic_target_decode_vcpu(const struct domain *d,
       * hasn't programmed yet, which would otherwise decode as 
targeting vCPU0
       * (hart index 0) and have its h/w TARGET register needlessly 
rewritten
       * on every vCPU0 migration.
-     * The hart index range check is only a guard: the write path 
refuses to
-     * record values with an out-of-range hart index.
+     * The range check of domain_vcpu() is only a guard: the write path 
refuses
+     * to record values with an out-of-range hart index.
       */
-    if ( !(target & APLIC_TARGET_EIID) || hart_idx >= d->max_vcpus )
+    if ( !(target & APLIC_TARGET_EIID) )
          return NULL;

-    return d->vcpu[hart_idx];
+    return domain_vcpu(d, hart_idx);
  }

Does it still fit your expectations?

>> +}
>> +
>> +void vaplic_reconfigure_target(const struct vcpu *v)
>> +{
>> +    struct domain *d = v->domain;
>> +    struct vaplic *vaplic = to_vaplic(d);
>> +    struct vimsic_state *vimsic_state = v->arch.vimsic_state;
>> +    unsigned int irqn;
>> +
>> +    bitmap_for_each ( irqn, d->arch.vintc->hw_irqs, d->arch.vintc->nr_virqs )
>> +    {
>> +        struct vaplic_source *src = &vaplic->regs.sources[irqn];
>> +        unsigned long flags;
>> +        uint32_t target;
>> +
>> +        /* APLIC interrupt sources start from 1, there is no source 0. */
>> +        if ( !irqn )
>> +            continue;
>> +
>> +        spin_lock_irqsave(&src->lock, flags);
>> +
>> +        target = read_atomic(&src->target);
>> +
>> +        if ( vaplic_target_decode_vcpu(d, target) == v )
>> +        {
>> +            /*
>> +             * IRQs are already off under src->lock so no need for *_irqsave
>> +             * here.
>> +             */
>> +            read_lock(&vimsic_state->vsfile_lock);
>> +            aplic_hw_write_reg(offsetof(struct aplic_regs, target[irqn - 1]),
>> +                               aplic_msi_target_gen(v, target));
>> +            read_unlock(&vimsic_state->vsfile_lock);
>> +        }
>> +
>> +        spin_unlock_irqrestore(&src->lock, flags);
>> +    }
>> +}
>> +
>>   static uint32_t generate_auth_mask(const struct domain *currd,
>>                                      unsigned int word_idx)
>>   {
> With these fixed:
> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

Thanks a lot.

~ Oleksii

