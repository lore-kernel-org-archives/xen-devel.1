Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE8B606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LduUw6q5
Received: from list by lists.xenproject.org with outflank-mailman.1534661.1715919 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrLs-0002u1-Ik; Wed, 16 Dec 2026 15:55:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534661.1715919; Wed, 16 Dec 2026 15:55:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrLs-0002tu-GF; Wed, 16 Dec 2026 15:55:36 +0000
Received: by outflank-mailman (input) for mailman id 1534661;
 Wed, 16 Dec 2026 15:55:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xdrLr-0002to-CR
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:55:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdrLq-003DkP-ML
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:55:34 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b22b467-2eae-0a2a0a5409dd-0a2a4501b8f4-24
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:55:34 +0100
Received: from [209.85.208.41] (helo=mail-ed1-f41.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b22b476-5bcc-0a2a45010019-d155d029cd06-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:55:34 +0100
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6b88d143160so2496435a12.1
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 07:55:34 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805650e85sm1866926a12.6.2026.12.16.07.55.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 07:55:33 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797436534; x=1798041334; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wl6BNZ1f2CG2uQJAkp+1sN0jfw2+6cx/dmU222PQrWQ=;
        b=LduUw6q5Pd8II5R4dFntVEDdIh0LcV+J5zyVaCwL//pVu9vfFt4FjLeBKCSskBV6uy
         pjeG1sZ6kMYNZZXMLNikIHdaH1egTA/nlZwypdB7NP0lKMZ7Hht2rxBMUY9LIoTwBgHW
         Jb++Evd123i0bUiYImm8dnC3AD74fmMhGp0XMEdjUrtWCkC+sqZeiRaO+txiZDkpKuoH
         Odud7coe34vBgpiMDKnpOycGLhd9TDCgaT2xLItvm0mB+REDUxH1ybjEeVagUBMnwH0J
         oMK53vfd6YnUL6DFJqxCBCQ3w+LFlw0xJL2U3YjaUfLkjNUMcb9LOM8jhB7bx9P9nOqA
         J2WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436534; x=1798041334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wl6BNZ1f2CG2uQJAkp+1sN0jfw2+6cx/dmU222PQrWQ=;
        b=05LoGwyCappofUO9WIU0sPJu5Agfy3wPaIN7g2fPaHFS+s6DjBxoYnia/E5MdL/hlg
         qemK4/bDrI52lRnJ4REvZqNjmnxTw+c/lpiwRGjXRPr9ZVnAUfiIPuLt5ntGBHAgJEi7
         PI8gKjEGHBUful+N8LTJI5a1cHfD+sUbPpOhAf9ewNtKkIqDcZBxxYIqhR5y3sMoVwzg
         +wDDs9Lt4HVDGBqAcxsIztwGCBGquT11PkZYs8vbnRQA1phKPFoKQOLz9RYruFLA65q4
         OLFBykoAD4/oYx7PlRTkKw7MLS5R9GnAHw4IPt2nvdjNLoJpM3RyTdExGagmwsFknLpK
         ynZg==
X-Gm-Message-State: AB4q+uGwwjz3oYYHEq7AzGg+b/rLrFNW39RLnEN8ZdF0PATOR9/jWtv4
	jw/v2B0Q6AijFYXEZuFJBe9WrgFhUWTLnbWx26YkOIl7uvXcPHbROXa5
X-Gm-Gg: AZFdTZf35E9pstC5DjUyScvPTmjrQkc41J84RG9jc6rlHjO30TgUoMNgH25KcBTLOOh
	ZTLj3oPtGt6tbyfSERfmrjBG6GdC16V48snkpZg9lWp6DQHN3BYqVLsJiDQ5ZGSZXcrzKOcV/Hs
	Gpwpr80sZFB7YDGXRJv0ZF9BrXW5q4DaC16JklZQnyZntPDTbQzDRNuQZmHII7e0iSPuRjGeyqv
	dP/498a8x3867aY35gfYMApyVqWD+SVkNw37KMBlnx0eUlw+j3Yw1SLYY5XSYMZntIiQ07se27K
	51STeiLo+GAAUOzT7fLhA4uq1y+hDZ1wfUpBMlwJT91VdobKZzfQHUr7VE9zb6LX+Y46rDZ/wc0
	hYh5WZZ8BQ/qjGXQU/gasodAGrVffSyg901cDfNkf3t79H/nIMUiVi11tDRtGZtyrDQ1Wkjqukb
	Pxcm5LNTpAgFc+I/N3wXEkNgttJzchLNpfA2uLHc8bKYX2hw0oqWpgiFNoTMlv2jzjxGwVrxtIo
	QHF3knoYvJa74Rhrhxu3hjZFtt5HAskYvy62YysZK/UFvDBXsKiRbFNeLTOrImw/tYll4uMP9Wb
	W/YyKmW/EHCAZfa+Z5RrrAZcfdLF8Mw42g4ftPnTXHCBLWybUfhrfkHxPkP8ixAlbLoU9Hyo4KZ
	ARsg1rPyREzp3nfeJTD+kSsM=
X-Received: by 2002:a05:6402:46d5:b0:6c3:7008:282f with SMTP id 4fb4d7f45d1cf-6c960b5afc9mr1440032a12.11.1797436533984;
        Wed, 16 Dec 2026 07:55:33 -0800 (PST)
Message-ID: <1f0e647f-126a-4592-982c-37d785719b8f@gmail.com>
Date: Wed, 16 Dec 2026 16:55:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 28/42] xen/riscv: introduce IMSIC h/w interrupt file
 attaching to vcpu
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
 <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
 <1797432447.8631fc262581453bbf619ec5b2062170.1a27f5290aa00072f0@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797432447.8631fc262581453bbf619ec5b2062170.1a27f5290aa00072f0@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1797436534-BE0D55FD-0D81F0DE/0/0
X-purgate-type: clean
X-purgate-size: 4847
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 3:47 PM, Baptiste Le Duc wrote:
>> [ ... 204 lines skipped ... ]
>> @@ -318,6 +360,8 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>>           return -ENOENT;
>>       }
>>   
>> +    imsic_cfg.nr_eix = DIV_ROUND_UP(imsic_cfg.nr_ids + 1, 64);
> 
> Nit: do you think it is worth naming this 64 rather than hard-coding
> it? Something like IMSIC_EIX_GROUP_BITS 64. If so, we wouldn't have to
> specify, each time, that the EIx groups are 64-bit sized, like...
> 
>> [ ... 12 lines skipped ... ]
>> +struct imsic_vsfile_data {
>> +    /* Guest interrupt file to work on, i.e. the hstatus.VGEIN selecting it. */
>> +    unsigned int hgei;
>> +    /* Number of 64-bit EIx groups to cover, see imsic_cfg.nr_eix. */
> 
> ... here.

Make sense to me. I will introduce something like in asm/imsic.h:

/*
  * Number of interrupt identities an EIx group covers: a single eipX/eieX
  * register on RV64, an even/odd pair of them on RV32.
  */
#define IMSIC_EIX_GROUP_BITS    64

> 
>> [ ... 3 lines skipped ... ]
>> +/* The state of this hart imsic_vsfile_select() changes. */
>> +struct imsic_vsfile_ctx {
>> +    unsigned long hstatus;
>> +    unsigned long vsiselect;
>> +};
>> +
> 
> So if I understand correctly, this struct is used to save/restore the
> IMSIC state, right? For the moment, the only user of it is the caller of
> imsic_vsfile_deselect() and imsic_vsfile_select(), which is
> imsic_vsfile_local_clear(). Why don't we save the registers directly in
> it? Like:
> 
>       static void imsic_vsfile_select(unsigned int hgei,
>      -                                struct imsic_vsfile_ctx *ctx)
>      +                                const struct imsic_vsfile_ctx *ctx)
>       {
>           unsigned long hstatus;
> 
>      -    ctx->vsiselect = csr_read(CSR_VSISELECT);
>      -    ctx->hstatus = csr_read(CSR_HSTATUS);
>      -
>           hstatus = ctx->hstatus & ~HSTATUS_VGEIN;
>           hstatus |= MASK_INSR(hgei, HSTATUS_VGEIN);
>           csr_write(CSR_HSTATUS, hstatus);
>      @@ -531,6 +528,10 @@ static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
>           if ( !idata->hgei )
>               return;
> 
>      +    /* Save IMSIC state */
>      +    ctx.hstatus = csr_read(CSR_HSTATUS);
>      +    ctx.vsiselect = csr_read(CSR_VSISELECT);
>      +
>           /* Nothing on this pCPU is to run with the file selected meanwhile. */
>           local_irq_save(flags);
> 
>      @@ -547,6 +548,10 @@ static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
> 
>           imsic_vsfile_deselect(&ctx);
> 
>      +    /* Restore IMSIC state */
>      +    csr_write(CSR_HSTATUS, ctx.hstatus);
>      +    csr_write(CSR_VSISELECT, ctx.vsiselect);
>      +
>           local_irq_restore(flags);
>       }

Yes, it saves the hstatus/vsiselect of the vCPU running on this pCPU
across the accesses to another guest interrupt file.

imsic_vsfile_local_clear() is the only user in this patch, but the
following patches of the series add three more:
imsic_vsfile_local_read_clear() (save and clear on vCPU migration),
imsic_vsfile_local_update() (restore into the new VS-file) and
imsic_vsfile_local_sync() (sync with VS-file injections). With the save
and restore open-coded, each of them would have to repeat it.

Keeping it in the select/deselect pair also keeps it in one place:
imsic_vsfile_select() is what changes hstatus.VGEIN (and, through the
accesses which follow, vsiselect), so it is the one which knows what has
to be saved, and a caller can't forget to restore one of them.

I can mention this in the commit message, so that the helpers don't look
over-engineered for a single user. I missed to mention that, sorry. I 
think just for clearness I will add the following to post commit message:

The switch of hstatus.VGEIN to the file, and the restoring of hstatus
and vsiselect of the vCPU running on the pCPU afterwards, are done by
imsic_vsfile_select() and imsic_vsfile_deselect(). Their only user is
imsic_vsfile_local_clear() for now, but the vCPU migration patches
which follow need the same around their own accesses to an IMSIC
VS-file, so it is kept in one place rather than open-coded in each.

( I am not sure that it makes sense to keep in commit message, post 
commit message is a good place IMO)

I hope it makes sense now.

> 
>> [ ... 25 lines skipped ... ]
>> +static void imsic_vsfile_local_clear(const struct imsic_vsfile_data *idata)
>> +{
>> +    unsigned int i;
>> +    struct imsic_vsfile_ctx ctx;
>> +    unsigned long flags;
>> +
>> +    /* We can only zero-out if we have a IMSIC VS-file */
> 
> Nit: s/a IMSIC/an IMSIC/
> 

Will fix in v5.

Thanks for the comments.

~ Oleksii

