Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95873606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFVTXp+C
Received: from list by lists.xenproject.org with outflank-mailman.1537077.1716762 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAaB-0001kr-PQ; Thu, 17 Dec 2026 12:27:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537077.1716762; Thu, 17 Dec 2026 12:27:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAaB-0001kg-LX; Thu, 17 Dec 2026 12:27:39 +0000
Received: by outflank-mailman (input) for mailman id 1537077;
 Thu, 17 Dec 2026 12:27:37 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xeAa9-0001jE-Hx
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:27:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAa8-008fkJ-V3
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:27:36 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b23d530-2eae-0a2a0a5409dd-0a2a4505ca12-22
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:27:36 +0100
Received: from [209.85.208.43] (helo=mail-ed1-f43.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b23d537-4cb1-0a2a45050019-d155d02bb1eb-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:27:35 +0100
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6c7f70dd51aso944669a12.3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 04:27:35 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805f0f777sm2700410a12.25.2026.12.17.04.27.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 04:27:34 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797510455; x=1798115255; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9wscNFXOjK1WK58oSXOOOwaMd7ZM819uYYm4A91LwY=;
        b=qFVTXp+CpjcwvtY0AYmaJkF+oySAyRqbzSc/vwBdo3wwKLrO9mnRxvlRnPlGmuJxRw
         FEsdZZzsykqmi7vqC1XuYYm8IVie7VeCK0FWvr9pS7ur+EU5b8UzQ2ecMoVW8RjjQW7k
         eTWAPGwHaDaVG3u+bs+PiMicfI8nLJAxQPqsgh8qgd6MmCfo2Q14shYjxlzn9STCBcB3
         9p3pLstDkgIp7a54SKMOmUX2Y44+nMW3tXB6LdlmmVULJmOoF0/BbpeREXHN9F8ztY23
         RkIpWERq8gPOd2nazZu2skMJvYDTm9odK4okPaGG8XFEqXQ0DyFCQPpLihUeHpQIHQkM
         PlMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510455; x=1798115255;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9wscNFXOjK1WK58oSXOOOwaMd7ZM819uYYm4A91LwY=;
        b=BAfJrzBiTXZc+KbWHQgARzFYFi6w+TwCnUOw0t+ogY+VqzBcdAlnPESWyZtcBf5We4
         d0odighy21w1e8/4kDo1c/WhXYtbxkDjeES+nPgT5TflvUZIMnzLXv+ZC0wX13og+y7v
         cJH8IANjCRRkR4oKlq67awcmw9KeH6ZoKuJ2zy5MEC0g5vbwwhTAwurBedq5buNbUK+A
         ZyczQBryady8Vk7LPI2BQYA1kqF2MB7APYNE7eUzDw63u3CoWR2MCe7IQVJ/BXPT+7Jz
         xF1mq8Q/rjjF2304XkzmRNB1uOJUsgx672M+6QHsdK5mkXVgr04X4y4b3jmGDmhlkVbB
         syTg==
X-Gm-Message-State: AB4q+uGJlfeJJz5U6d76hdQAyKNcJL7jYaYi1rJTXFOxHKABR0KlGmR9
	J9tgtJOyokhsfnqJNybzbcBfp2iWJxjfMPOldHHCL6Ej0wnrnzr5vV7U
X-Gm-Gg: AZFdTZea2xcpU0eAUEaJinuhl0qUvd2xLBbgOP+vXfbm9Xh9yGJwQMVSYbFAQa/mjKa
	r0rkIsdeN94F7IreFen4yj6cTktbwQjEVzUNaCC2h6edN5P8PKes2YFDyttderNJnH6EckHHRXg
	PAYY573/kap6e3U1fEnIPLCyQfc1FSNyAUd2eKaFSGtIsh4zmwqVIsFoeYwlyxI8PyUa/orbHcf
	KIHQOM7k+n5MPEC9nex/WJ515O7ANDwY+TVdlKHyqQzggvjpMW/NiqrqqfpGoV3Jlen2mKdDao0
	phXIZejKqtYlqNmUmTBOTqIGtJFXqLgW2zqE+VucbIzeYoouhBEysVRxDtTZ9EA5hER1h6+gT6d
	wfdUrQyWM3mrSEszZDz+tPe170xh7++vLXAyeDGv3frD4K1yUEDzGKFejlZ422HB4IgImU9HoET
	nWWo8TNuydxtJslpnFybKSSlpD4sXe/EBodzUsS2nejZ0uPwZYSu3TOQGeR2+qlzFtINAN607Fp
	/NN6FmUhL745CwiU0G3iqFLJZDDuXpVZyv3CQjvUAN+Lny5iKYjr2I3mYDwOO09IntgFL33vKDA
	DX/gnC0LIJQ9neBA2D/sSL3etZT1XIWIwAeFl3j8mgpMkVh0mEO+oiayN0cKvGr8mg0RnCdracT
	IJp2aCF/x/9lz+19TH9NBXUI=
X-Received: by 2002:a05:6402:1f0b:b0:6ba:9132:8200 with SMTP id 4fb4d7f45d1cf-6cb3576d3ecmr1022357a12.29.1797510454482;
        Thu, 17 Dec 2026 04:27:34 -0800 (PST)
Message-ID: <d1e54318-ab14-4ed3-be01-d918cea7a4da@gmail.com>
Date: Thu, 17 Dec 2026 13:27:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 30/42] xen/riscv: implement APLIC-IMSIC-hart sync
 barrier for vCPU migration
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
 <2a550952791c51f2f895e954da6f280a42d13cbe.1794562488.git.oleksii.kurochko@gmail.com>
 <1797504425.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797504425.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1797510455-2491C2A1-EC676C51/0/0
X-purgate-type: clean
X-purgate-size: 6860
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 11:46 AM, Baptiste Le Duc wrote:
>> [ ... 88 lines skipped ... ]
>> @@ -185,6 +187,37 @@ void aplic_hw_write_reg(unsigned int offset, uint32_t value)
>>       spin_unlock_irqrestore(&aplic.lock, flags);
>>   }
>>   
>> +/*
>> + * As needed, synchronize with all IOMMUs and APLICs to ensure that no
>> + * straggler MSIs will arrive at the old interrupt file after this step.
>> + */
>> +void aplic_genmsi_barrier(void)
>> +{
>> +    const struct imsic_config *imsic = imsic_get_config();
>> +    unsigned int cpu = smp_processor_id();
>> +    unsigned long flags;
>> +    uint32_t val;
>> +
>> +    /*
>> +     * imsic_sync_id() is nr_ids, which imsic_parse_node() limits to
>> +     * IMSIC_MAX_ID, so it always fits into the EIID field.
>> +     */
>> +    BUILD_BUG_ON(IMSIC_MAX_ID > MASK_EXTR(~0U, APLIC_TARGET_EIID));
> 
> I'm not sure this BUILD_BUG_ON() check belongs in this function. Why
> didn't we put it directly in imsic_parse_node()?

I'd rather keep it here. It doesn't check what imsic_parse_node()
parses, but what this function assumes. imsic_parse_node() already
limits nr_ids to IMSIC_MAX_ID, which is an IMSIC limit, the assumption
that any such identity fits into the EIID field of genmsi is made only
here in aplic_genmsi_barrier().

> 
>> [ ... 30 lines skipped ... ]
>> +    /*
>> +     * Xen drives the APLIC in MSI delivery mode only, mapping each source 1:1
>> +     * to an interrupt identity of its own IMSIC interrupt file: source i is
>> +     * given EIID i (see aplic_set_irq_affinity()). Hence only the sources
>> +     * numbered up to imsic_nr_free_ids() can be used: the identities above
> 
> Nit: s/numbered up to imsic_nr_free_ids()/1..imsic_nr_free_ids()/

Will fix in v5.

> 
>> [ ... 53 lines skipped ... ]
>> +static bool imsic_local_is_pending(unsigned int id)
>> +{
>> +    unsigned int isel =
>> +        (id / BITS_PER_LONG) * (BITS_PER_LONG / IMSIC_EIPx_BITS) + IMSIC_EIP0;
> 
> I just saw you also use this computation in imsic_local_eix_update() to
> access the eix registers. Why don't we add a common helper giving the
> iselect value i.e. addr of the eix register based on the id? Something like:
> 
>      +/*
>      + * Get the *iselect value of the eip (@pend set) or eie register holding the
>      + * bit of interrupt identity @id.
>      + */
>      +static inline int imsic_get_isel(unsigned int id, bool pend)
>      +{
>      +    unsigned int isel;
>      +    isel = id / __riscv_xlen;
>      +    isel *= __riscv_xlen / IMSIC_EIPx_BITS;
>      +    isel += pend ? IMSIC_EIP0 : IMSIC_EIE0;
>      +
>      +    return isel;
>      +}
>      +
>       static void imsic_local_eix_update(unsigned long base_id, unsigned long num_id,
>                                          bool pend, bool val)
>       {
>      @@ -157,10 +171,7 @@ static void imsic_local_eix_update(unsigned long base_id, unsigned long num_id,
>               unsigned long start_id = id & (__riscv_xlen - 1);
>               unsigned long chunk = __riscv_xlen - start_id;
>               unsigned long count = min(last_id - id, chunk);
>      -
>      -        isel = id / __riscv_xlen;
>      -        isel *= __riscv_xlen / IMSIC_EIPx_BITS;
>      -        isel += pend ? IMSIC_EIP0 : IMSIC_EIE0;
>      +        isel = imsic_get_isel(id, pend);
> 
>               ireg = GENMASK(start_id + count - 1, start_id);
> 
>      @@ -228,8 +239,7 @@ void imsic_irq_disable(unsigned int irq)
> 
>       static bool imsic_local_is_pending(unsigned int id)
>       {
>      -    unsigned int isel =
>      -        (id / BITS_PER_LONG) * (BITS_PER_LONG / IMSIC_EIPx_BITS) + IMSIC_EIP0;
>      +    unsigned int isel = imsic_get_isel(id, true);
>           unsigned long bit = BIT(id % BITS_PER_LONG, UL);

Good point, the same computation is also in imsic_vsfile_local_sync().
I'll add a helper in a separate patch ahead of this one, converting
imsic_local_eix_update() to it, and use it in the other two places:

     static unsigned long imsic_eix_isel(unsigned long base, unsigned 
long id)
     {
         return base + (id / BITS_PER_LONG) * (BITS_PER_LONG / 
IMSIC_EIPx_BITS);
     }

with base being IMSIC_EIP0 or IMSIC_EIE0, as the other accessors take
the register number rather than a bool.

The suggested commit message will look like:

xen/riscv: introduce imsic_eix_isel()

imsic_local_eix_update() open-codes the computation of the *iselect
value of the eipX or eieX register holding the bit of an interrupt
identity. The same computation is about to be needed in more places, so
factor it out into imsic_eix_isel().

No functional change.

Suggested-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>


What do you think?

> 
>> [ ... 12 lines skipped ... ]
>> +/*
>> + * Ensure that all the MSIs the APLIC has already generated for the hart this
>> + * runs on have really reached the hart's IMSIC.
>> + *
>> + * The barrier is the one described by the AIA specification in
>> + * "Synchronizing interactions between a hart and the APLIC": ask the APLIC to
>> + * send an MSI to the hart itself and wait until it shows up as pending in the
>> + * hart's own interrupt file. As it says nothing about MSIs on their way to
>> + * any other hart, it has to be executed by the pCPU owning the interrupt file
>> + * the MSIs were being sent to.
> 
> Nit: maybe it would be worth adding that we are targeting HS-files, as
> you describe in the commit message.

Agreed, I'll make it:

  * send an MSI to the hart's supervisor-level interrupt file and wait 
until it
  * shows up as pending there; earlier MSIs to the hart's guest 
interrupt files
  * have then arrived too. [...]

> 
>> [ ... 1 lines skipped ... ]
>> +static void __maybe_unused imsic_aplic_sync(void *unused)
>> +{
>> +    imsic_local_eix_update(imsic_sync_id(&imsic_cfg), 1, true, false);
>> +
>> +    /*
>> +     * For FENCE, a CSR write counts as device output, which neither
>> +     * spin_lock() nor writel() in aplic_genmsi_barrier() orders before the
>> +     * write to genmsi: should the IMSIC see the clear after the extempore
>> +     * MSI, the loop below would never end.
> 
> Nit: it would be better to first explain what would break without the
> fence:
> 
>      /*
>       * The clear above must reach the IMSIC before the extempore MSI sets the
>       * bit again, otherwise the bit stays clear and the loop below never ends.
>       * FENCE treats a CSR write as device output (O), which neither
>       * spin_lock() nor the "fence w,o" of writel() in aplic_genmsi_barrier()
>       * orders before the write to genmsi.
>       */
> 

Acked. Will apply in v5.

Thanks!

~ Oleksii


