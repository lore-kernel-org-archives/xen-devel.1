Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF4B606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dNRnlOxa
Received: from list by lists.xenproject.org with outflank-mailman.1519514.1707873 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbINR-0003b9-1k; Wed, 09 Dec 2026 14:10:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519514.1707873; Wed, 09 Dec 2026 14:10:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbINQ-0003b2-Uo; Wed, 09 Dec 2026 14:10:36 +0000
Received: by outflank-mailman (input) for mailman id 1519514;
 Wed, 09 Dec 2026 14:10:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbINP-0003aw-6j
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:10:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbINO-00FlL7-Jr
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:10:34 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b196151-8faa-0a2a0a5109dd-0a2a4509b34c-32
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:10:34 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b19615a-be1a-0a2a45090019-d155dd29b87b-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 15:10:34 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so936667f8f.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:10:34 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e16a450786sm991552f8f.32.2026.12.09.06.10.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 06:10:33 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796825434; x=1797430234; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HM6JaL8vkU/9LPgBHZLdB266DgSm3cNcES+NKkKywPM=;
        b=dNRnlOxatZqgn4zdR/EkjRk4PHnRDcmxKh42GYuBLXBRhm4cCQLKy+3mDG9pqfe3QH
         WhcWFx10H0tUYubzqtzF1sZFsZTDPsnbjCG4fAaobtP85YKXiOh96q6kIhkwtAoTaQEE
         bi2pCYTeFzVPOm1vDSfYbATumaKmj/NaxM9YmHUZNyCKjwKlOyFNZykVG+L3cZ5RtxxN
         IyYulxBa5djd6+Imy0MFAlQBVwEnm9xNatFq9tXYtmAbuK3Rhyyz9s494ABisTmWZeDm
         zv7taGq9o/+rC/3LOaEj/p+OaZjYBVLRBFMtCNrU9v5NIezYW5hsgpMg5PPkbw2nMIMC
         nnLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825434; x=1797430234;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HM6JaL8vkU/9LPgBHZLdB266DgSm3cNcES+NKkKywPM=;
        b=yOq8n+obbeO2zlQgbK10sD22VHgT4B12uPb9wCgBFgqNzcUhraEjFIllzetNP9Xget
         DRuuhcSESmm23bmikcMQxf2x+EuHSXg+8FJhJWrGTXaydZyjFSPvmNBW1HpUX0nNazNn
         thXgoACaps907ZBwtyC8EAteiIOgb9uwmH2Z6sHbZ9ssSeM8yEqQIrnnTqXSsMeUooz0
         BFkAoXckxB4lLF6i2x2eilFV0Ywz2VY95Ri3e843y6dnCZwq3hbQP0fsmWYMN/8uHyoU
         /kzORwqzHuafJKtIiiBplDKrCtGPUoKSOVbH5vNs/+So4IF0OWCWwCwPAIAKglUBw3LK
         qstQ==
X-Forwarded-Encrypted: i=1; AL+hErE+FNTj0iDv4S7P+1Wq4k23xjSWGXZHFkKRLL6Vf2wwGdRb0/4rCpcVK4GqokVN9CyS/q7FfTR5IoQ=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGj78ZDh0kCA/hTa5fVTrB+NcEcU/8zNjukvv4TXC3gHW4GEDki
	uRd7kQwUezUH4qyxqFRAdScUR1PN6Z5WhgglzuBnk53i+knliIyNW5k518gDyym4Bg==
X-Gm-Gg: AZFdTZfwmc2aDZhqijIGg/5uJw34/My4Z+qFr99OAV5uTJTjqlThnfn+YHK8jG7+ioa
	h5n8oTWixnmn1XiWK0b07uPskp+8V9844M8HKIh5GXz3EE/iCv9VrCzj9Ua9ingyyTnTaPUgyyP
	imr+2ZTzTlc5H2VuZryFV2QmmRvwkeHejwVtvbrtmZJSPoEf6UbIGBH/YDrq+yhXlQj+6y8BBP2
	rC37wKPXXg/ML9rqrMem9iI6ZHD9ldZ6HBDLbhfLsg2hXy8CzxF28MTWWBJ0Qq09SeHnDmrqmqd
	c0p0OSHY8pAA/ZK8oyXplWidT1MDJvdCd3H/DOgHrTb2HwBfVyv4m34T1/GNT3FSkLpRGUyS1ul
	ILTtsrpEfysNBDd+LYPRH3N4XhrHygAHngzuflO95iohd2y75PxKsn+dcktcnh/Fvi0i6VEuyw5
	iRLjiIr+X8fvhhTKCKdpK//CwHMvO+OR1tGJFh4FMwmrGzRdxr5APcNyLDnje1c2bXKIjGuWaHr
	IHsMGKGgA8TPIodjleW2yk7NzF3SBgdx4rF57biFDmEdG+4wobVdhft/vfYzNKimAwJgw7qOI5C
	hELct+bf14i6Dexu13mMEGZsWE/WVAHfx7AyNhzcd6vLskduO3YoT8FQPeO399h7STbXSr0+43X
	yNwE/6PmZHVCrVZS91Jl7guTI2zg5SkZU3GCN1A==
X-Received: by 2002:a05:6000:2c04:b0:48d:ed0a:e064 with SMTP id ffacd0b85a97d-4e04b781d3amr5424766f8f.24.1796825433920;
        Wed, 09 Dec 2026 06:10:33 -0800 (PST)
Message-ID: <9fceecce-16a7-43e6-b51e-649e3a5b10d5@suse.com>
Date: Wed, 9 Dec 2026 15:10:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] xen/riscv: implement udelay()
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 "roger@xenproject.org" <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Doug Goldstein <cardoe@cardoe.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217BEF7A8E1E5A23E75DA76FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <MA0PR01MB9217BEF7A8E1E5A23E75DA76FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796825434-3ACDF034-03EDE56A/0/0
X-purgate-type: clean
X-purgate-size: 2979
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 04:03, Anandu Padinhare wrote:
> udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
> on RISC-V, for example to honour the delay in machine_restart().
> 
> Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
> __delay() does. Convert the delay to timer ticks once, multiplying
> before dividing and rounding up so that short delays aren't cut to zero
> ticks, then spin until that many ticks have passed.
> 
> cpu_khz is only set by preinit_xen_time(). Before that it is 0, and
> udelay() returns without waiting.
> 
> Assisted-by: Claude
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> ---
> Changes in v3:
> - Move udelay() into time.c (Baptiste).
> 
> Changes in v2:
> - Reword the commit message and return early when cpu_khz is
>   0 (Baptiste).
> 
>  xen/arch/riscv/stubs.c |  7 -------
>  xen/arch/riscv/time.c  | 16 ++++++++++++++++
>  2 files changed, 16 insertions(+), 7 deletions(-)
> 
> diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c
> index 3a7953593d..98231e39cc 100644
> --- a/xen/arch/riscv/stubs.c
> +++ b/xen/arch/riscv/stubs.c
> @@ -240,13 +240,6 @@ int guest_physmap_remove_page(struct domain *d, gfn_t gfn, mfn_t mfn,
>      BUG_ON("unimplemented");
>  }
>  
> -/* delay.c */
> -
> -void udelay(unsigned long usecs)
> -{
> -    BUG_ON("unimplemented");
> -}
> -
>  /* guest_access.h */
>  
>  static inline unsigned long raw_clear_guest(void *to, unsigned int len)
> diff --git a/xen/arch/riscv/time.c b/xen/arch/riscv/time.c
> index 97ebe402ae..252371ab8f 100644
> --- a/xen/arch/riscv/time.c
> +++ b/xen/arch/riscv/time.c
> @@ -1,5 +1,6 @@
>  /* SPDX-License-Identifier: GPL-2.0-only */
>  #include <xen/acpi.h>
> +#include <xen/delay.h>
>  #include <xen/device_tree.h>
>  #include <xen/init.h>
>  #include <xen/lib.h>
> @@ -9,6 +10,7 @@
>  
>  #include <asm/cpufeature.h>
>  #include <asm/csr.h>
> +#include <asm/processor.h>
>  
>  unsigned long __ro_after_init cpu_khz; /* CPU clock frequency in kHz. */
>  uint64_t __ro_after_init boot_clock_cycles;
> @@ -29,6 +31,20 @@ s_time_t get_s_time(void)
>      return ticks_to_ns(ticks);
>  }
>  
> +void udelay(unsigned long usecs)
> +{
> +    cycles_t ticks, start;
> +
> +    if ( !cpu_khz )
> +        return;
> +
> +    ticks = DIV_ROUND_UP((cycles_t)usecs * cpu_khz, 1000);

4 billion μs are just over an hour, and how far up cpu_khz can go (perhaps
in the future) isn't known. Hence the multiplication may not fit in a 64-bit
result. x86 does the same without risking overflow, at the expense of a bit
of a loss of precision. (Plus it may also be worthwhile to use DIV_ROUND_UP()
there.)

> +    start = get_cycles();
> +
> +    while ( get_cycles() - start < ticks )
> +        cpu_relax();
> +}

Imo this would better be do/while, again like x86 has it. That way you have
cpu_relax() between any two get_cycles().

Jan

