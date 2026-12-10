Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469E5606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ens8jxNX
Received: from list by lists.xenproject.org with outflank-mailman.1521506.1709021 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbdfC-00015Q-5p; Thu, 10 Dec 2026 12:54:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521506.1709021; Thu, 10 Dec 2026 12:54:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbdfC-00015J-3A; Thu, 10 Dec 2026 12:54:22 +0000
Received: by outflank-mailman (input) for mailman id 1521506;
 Thu, 10 Dec 2026 12:54:21 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbdfB-00015D-5U
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 12:54:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbdfA-005hgX-IH
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:54:20 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1aa0f0-8faa-0a2a0a5109dd-0a2a45029bf4-28
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:54:20 +0100
Received: from [209.85.218.44] (helo=mail-ej1-f44.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1aa0fc-4900-0a2a45020019-d155da2ce4e2-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 13:54:20 +0100
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so31811366b.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 04:54:20 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c93a3dsm189018366b.76.2026.12.10.04.54.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 04:54:19 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796907260; x=1797512060; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mD70ZLmYbgff0Yijfv0r8b5EGy9m2idHwOwYYDtgmCo=;
        b=ens8jxNXYfG1SO5FfyIrgVEK4TJFo7908gGbnuGZfA5NDAVuE0w2GLSqaC39GRSEnY
         LSiN3epYRUdp4+y69T8Etjlf5aNvDaQHIFkATYEk6otUjTy7R201d4n2pafIxER6waqG
         4Q4A7Tz7C/lPOL+n80TjsAutd+s+yCBYqE81Ctbsl3Xt5ODuKlkAvePS4TFLa9WKN/rD
         Jp04+b+0oDMixQU9YcTTzc57OMt82Kh6+t5JoxpjolnXIa9LPLHPkjcscQz3vPgoxswL
         yiosxCmSy6o+lUa/Y4ezCinsP9+lpjLLedj89vzmRHMib+FVpwF1Qyeaf+08mownYpcd
         wsUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907260; x=1797512060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mD70ZLmYbgff0Yijfv0r8b5EGy9m2idHwOwYYDtgmCo=;
        b=MaH6o58mzHy3mO9NoNqQJO3VMV6MWKBbdwKVDaQs7isOPcRoDTpeoRi8Ya1ZdEcxQy
         Ohn4wrT0NE/cfrDKvAHBc2cZVqrlz33FmzXlu/+qeJgWr4emg/XMn0bvXupjnS5NrEup
         Fpimwre98oza1aQCbG0SD1v2hN1k/o11rdANuLhZp3UWI3iwzRkX/8xHkjrBiKfXJagO
         By+A7oUi9AR6Vam7GP4rxCYVHTCtX0oyFhpZ1WdNONZCXFPjOWPQlsAMfJAodp73+bDM
         P5r6NYrnrx2xsJ5cFDYBeei4roJSavUklXSo5NNylmge1KwZknb+nwntZOXwYwnB/U2K
         lAyA==
X-Forwarded-Encrypted: i=1; AL+hErGI+laDMW+3Lfqh/01vs9SY7cwZ7x9p977P5s8Ke9rKuyTzOLd0X0K76Od/PseRTgknaWlrfJ1j8ww=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFcvc1uvQeHrNhyD9ziT4Ac0/h/FqcFApyN/GSAKoXFApiwRqX7
	e+8Rk+n+Oa8U/eskiIGC8CAStFMjdgqnOnLX/3LwDUnlQ3FTX4r4HgqG
X-Gm-Gg: AZFdTZcqqXYEbhy0f41mgF1HFq5yLyJ3OrGGLL5RJhauoIHl0Wc324viU4XDbytTylH
	b+Brhiu0HPPT1w5Oum2eBzaXEYkgkqnH0DQ5hagbUImI1HKNX+NDdsqE0d7f/dXN21GI8yCgJz7
	LM3Z47vlCsJVcimcIPiP6pkwgsJkzQWD2JO5KUliDYI2n8g7P4HjG2FPqddcUExrWO0GbPv05Gp
	f77joqeQiy70a2D+WPjl3rcZS1zSfLfsDy5apS4TErt1LX7iTfnMiwv3SZa3fPXOnwHVD1ZZGvn
	OA0A2CWKQbRg6ZihRzkBWz3ZvtFUTcxNju/avZD6XrFGyx0ovqUpQK6+XuwQ5OlBIJqFLMdcpZr
	+fHf6ZChfnEGSS84pY4Bzwyi7Ah5ViOcFJQl2mI01YSshMusO8Ci8Dh9eItw/ADC56irELHh8Vj
	0m2k3+xAOKgDqeAhtE0FbMBPnfYjIlIOxRQfxLMw0TIVEAvXif2QbXI4g2yQgq2ObZAwDgDznim
	zvpAQaYhN459pDoMM7jfJsOcJPvGtOOo86aF7mKbtQkEv/LaDva877m/48sTuZKqh61gz2/kRZW
	TXegJRPgFeISpnysD+AJxcYqwKQWoVOcRHwnGDgsfVNmpxwwdZTQldYmXSLqFImEOTN6xaUftb+
	xiw==
X-Received: by 2002:a17:907:2d87:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c559640dccbmr468573966b.49.1796907259793;
        Thu, 10 Dec 2026 04:54:19 -0800 (PST)
Message-ID: <1cb2036b-ff0b-4acc-aaed-24e2a10bc0cd@gmail.com>
Date: Thu, 10 Dec 2026 13:54:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xen/riscv: ignore Smstateen if hstateen0 isn't
 accessible
To: Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
 <20261210-riscv-guest-stateen-v1-1-dba5e7374985@baylibre.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261210-riscv-guest-stateen-v1-1-dba5e7374985@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796907260-F1F896C6-DE9DBA58/10/73395122804
X-purgate-type: spam
X-purgate-size: 3255
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 10:56 AM, Carlo Caione wrote:
> "riscv,isa" describes the hardware, not what M-mode has delegated. If
> firmware leaves bit 63 of mstateen0 clear, any access to hstateen0 from
> HS-mode raises an illegal instruction exception, and Xen crashes during
> boot in init_csr_masks(), the first place to touch the register.
> 
> Fixes: 8149f72c0cbf ("xen/riscv: detect and store supported hypervisor CSR bits at boot")
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   xen/arch/riscv/cpufeature.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
> index b1c614867c..e7791e108d 100644
> --- a/xen/arch/riscv/cpufeature.c
> +++ b/xen/arch/riscv/cpufeature.c
> @@ -716,6 +716,16 @@ void __init riscv_fill_hwcap(void)
>           __set_bit(RISCV_ISA_EXT_sstc, riscv_isa);
>       }
>   
> +    /* hstateen0 is accessible only if M-mode has set bit 63 of mstateen0 */

Nit: perhaps name it mstateen0.SE0, as the spec does.

> +    if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) &&
> +         !csr_read_safe(CSR_HSTATEEN0, &tmp) )
> +    {
> +        printk(XENLOG_WARNING
> +               "Smstateen: hstateen0 isn't accessible; ignoring the extension\n");

Nit: this is 82 columns. As the string can't be split, how about 
"Smstateen: hstateen0 inaccessible; ignoring the extension\n"?

> +
> +        __clear_bit(RISCV_ISA_EXT_smstateen, riscv_isa);
> +    }
> +

Can we really carry on, though? mstateen0.SE0 only gates access to
hstateen0/sstateen0 themselves: the other hstateen0 bits keep applying 
to VS/VU, just with a value Xen can neither see nor set (most likely 
zero, M-mode being responsible for initialising it). Guests would then 
take virtual instruction exceptions on senvcfg and the AIA CSRs, despite 
ssaia being in their "riscv,isa", without Xen being any the wiser.

And if the firmware is unaware of Smstateen altogether (mstateen0 == 0, 
the likeliest way to end up with SE0 clear), mstateen0.ENVCFG is clear 
as well, so even with this patch init_csr_masks() still faults, just on 
henvcfg instead.

Wouldn't it be better to panic() with a message pointing at the firmware
instead? riscv_fill_hwcap() runs before both init_csr_masks() and the
IMSIC setup, so that would catch either case. What about:

if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) &&
      !csr_read_safe(CSR_HSTATEEN0, &tmp) )
     panic("Smstateen: hstateen0 is not accessible from HS-mode\n"
           "Firmware (M-mode) left mstateen0.SE0 (bit 63) clear\n"
           "Please update OpenSBI / M-mode firmware\n");

?

Also, shouldn't Smstateen be NONE in riscv_isa_ext[] as well, just like
Smaia? Not so much because it's M-level, but because Xen neither sets
hstateen0.SE0 nor context-switches sstateen0, so a guest acting on
"smstateen" and touching sstateen0 would take a virtual instruction
exception. It could be exposed again once that's wired up.

>       /*
>        * Zihintpause isn't mandatory: the encoding used by cpu_relax() is a
>        * HINT which executes as a no-op on hardware without the extension.
> 

Thanks.

~ Oleksii

