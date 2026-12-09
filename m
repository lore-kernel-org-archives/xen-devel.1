Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EAB606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXIW3JB5
Received: from list by lists.xenproject.org with outflank-mailman.1519337.1707766 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGBB-0004AM-AD; Wed, 09 Dec 2026 11:49:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519337.1707766; Wed, 09 Dec 2026 11:49:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGBB-0004AF-6e; Wed, 09 Dec 2026 11:49:49 +0000
Received: by outflank-mailman (input) for mailman id 1519337;
 Wed, 09 Dec 2026 11:49:48 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbGBA-00049u-1a
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:49:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbGB9-00EJ2e-E9
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 12:49:47 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b194059-e002-0a2a0a5209dd-0a2a45039926-6
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:49:47 +0100
Received: from [209.85.208.42] (helo=mail-ed1-f42.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b19405b-fae8-0a2a45030019-d155d02adce6-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:49:47 +0100
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6b8815693e2so919774a12.0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 03:49:47 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666410a3sm623303a12.17.2026.12.09.03.49.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 03:49:46 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796816987; x=1797421787; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9mtE9n+i8OgRwBnxQFNpEBDE5ZiQr1u4oAQ6IbFdqo=;
        b=QXIW3JB5yCPCnvXteSMic/ShrNtvpe1va0P/dVL8++QxwTxHZ6ocZbFPm0u3vvNNvF
         noBLSE1or8vMdlKJh5BG7BwOIexS1wH3y+v00PmLUk6O6Uixu1rUrrsDjqRJ3SAdwA5O
         7QPEgEtpAnIkl5PW2bUJ0VdJ11M/kztVA0exPj3o1LyA1j06wrqKodTAMnnmwcgZbHZ0
         kLcRS9cIJQuTzKzxWZQzkl6Au5hpuzXvH5U0Ezq0/b0NQL15ezb5SsKlalJtXXD7AvP5
         1+dmpLpzo5aQOZQEv3zUK0JQpY6npgHhC9MChG2klA6dbH7ZZ6D1R1/39NeYEdGJxxHA
         UgXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816987; x=1797421787;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9mtE9n+i8OgRwBnxQFNpEBDE5ZiQr1u4oAQ6IbFdqo=;
        b=uqyAjgRwUBim0cJnJlYiYyPRpzu1M+Eb+vgDCHfgpCxnzP5McJyle3WxoQIBsanO78
         xv8XHoZH0E8WE+68qVrUUiUFI7CI3+oXogEfP7goHBLg+487uS/FX64QDqkOUDTCsPMu
         nwQvOL3i38lfK7YkU/1pwEbHjRTogwJhU3E2vNHMlbzmK7EpnAO8kGTJMDfbVXZUY4Jm
         zn6yQ1WVc+HEQAfDMLEbf+gaXhk/pv/hPWBLOhArOB8KEF50XuqcbIPBqhO9zNTTgZ/B
         7/JbITHOd502RaeNyPLCLPs0YBolV5AbWP27Wu+j3tXWzGlOd6KcOYZDfvQKdPvVfQmh
         AHzg==
X-Gm-Message-State: AB4q+uGI9W4TTaBMFd/jazqtLuOI//R5zxLTmLYEld0iNg6mW/UPz6aJ
	4kktJYkXXoLvRFFhc7Njk7z2COt9uJK+O0EtE4Jij1DoahQvrCJiatcG
X-Gm-Gg: AZFdTZcyglfkC+dZUC6wt6G08dQI9hiQTWFSlTehJQRtWcc/LXEPdgmwIu6rn0rFOzV
	DC2qXyMieynq5WIpANYGw271k1cYkoUfoWC9mVKZtLciTPxkOjsmN0SnnA7OM/1vWo6qsQeIAfW
	uRrMRP+ZlM4HbDyz9bkQHlDSzAy+6GbBKGss01WtDv1jh0QNOt/b8dpuCTv3JUlji/BxY31lnON
	Tro1hwdrg7kUkcLTql6lxeoAkHC6JJ7kPxeaqZDLWO+N6ZPRL2yoSVT3gMy5Zl5kfoBdixgsT0i
	byIiFIunk27k2miwq7u87VCw+AmSYpOpptRFzOU8okculNMJ9JhTOZdNJpzM7HLjQB/aedSHDGp
	cLP99NBiKIR1wSpnkY/hgRAg0xLAjQ45EQMH9H5oWi/LDEtK9pLfSC6qI2zzsvN50BTx+HU3foA
	RT2bfMLKCSbo6inKvmAd6cnL7DUO88+4G+k4GMkXXTBDANaxrRBMckRgCc6FUfpsLYtic4OADAm
	TMuz5v82WU9XE6thZ2hGVQPlNPlKkrbSfwvJRXCQpm3WO83oSks7JL9EttpjxdtMPKHU60yK/0R
	YObJC2WT06qgzcGBO9vOjQg9adSJASbjTPrGamxHiZGzpLnAjHqNrybEp+Guu5lh9uNREv1tda0
	Baw==
X-Received: by 2002:a05:6402:c4d0:20b0:6b1:a509:875 with SMTP id 4fb4d7f45d1cf-6be65fa126cmr995053a12.20.1796816986629;
        Wed, 09 Dec 2026 03:49:46 -0800 (PST)
Message-ID: <ba341803-726b-4168-b7cd-f13b9b43b9ed@gmail.com>
Date: Wed, 9 Dec 2026 12:49:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 14/42] xen/riscv: extend exception tables with type and
 data fields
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
 <bd00ba03c1a8a0ba750c6e8402557c4fc5919161.1794562488.git.oleksii.kurochko@gmail.com>
 <1796750076.8631fc262581453bbf619ec5b2062170.1a256a668e6000ad91@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796750076.8631fc262581453bbf619ec5b2062170.1a256a668e6000ad91@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1796816987-750864E9-A898ED77/10/73395122804
X-purgate-type: spam
X-purgate-size: 3922
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 6:14 PM, Baptiste Le Duc wrote:
>> [ ... 242 lines skipped ... ]
>> diff --git a/xen/arch/riscv/include/asm/extable.h b/xen/arch/riscv/include/asm/extable.h
>> index 0209b2f3bf..76dadb3b9b 100644
>> --- a/xen/arch/riscv/include/asm/extable.h
>> +++ b/xen/arch/riscv/include/asm/extable.h
>> @@ -3,17 +3,24 @@
>>   #ifndef RISCV_EXTABLE_H
>>   #define RISCV_EXTABLE_H
>>   
>> +#include <asm/gpr-num.h>
>> +
>> +#define EX_TYPE_FIXUP       0
>> +#define EX_TYPE_TRAP_INFO   1
>> +
>>   #ifdef __ASSEMBLER__
> I just realized: is this really needed at all? I don't see any .S file
> which includes extable.h.
>> [ ... 86 lines skipped ... ]
>> diff --git a/xen/arch/riscv/include/asm/gpr-num.h b/xen/arch/riscv/include/asm/gpr-num.h
>> new file mode 100644
>> index 0000000000..6da5450c07
>> --- /dev/null
>> +++ b/xen/arch/riscv/include/asm/gpr-num.h
>> @@ -0,0 +1,53 @@
>> +/* SPDX-License-Identifier: GPL-2.0-only */
>> +/*
>> + * Based on Linux 6.16 arch/riscv/include/asm/gpr-num.h, with the
>> + * register list turned into GPR_LIST() instead of being open-coded
>> + * with .irp, so that it can also be used outside of assembly.
>> + */
>> +#ifndef RISCV_GPR_NUM_H
>> +#define RISCV_GPR_NUM_H
>> +
>> +/*
>> + * GPRs by ABI name, together with their register number (x0 .. x31).
>> + *
>> + * This is the single source of truth for the mapping; users expand it with
>> + * their own per-register macro. Among them, the layout of struct cpu_user_regs
>> + * is checked against this list at build time (see build_assertions() in
>> + * domain.c), so neither list can be changed without the other.
>> + */
>> +#define GPR_LIST(x)                                 \
>> +    x(0,  zero) x(1,  ra)  x(2,  sp)  x(3,  gp)     \
>> +    x(4,  tp)   x(5,  t0)  x(6,  t1)  x(7,  t2)     \
>> +    x(8,  s0)   x(9,  s1)  x(10, a0)  x(11, a1)     \
>> +    x(12, a2)   x(13, a3)  x(14, a4)  x(15, a5)     \
>> +    x(16, a6)   x(17, a7)  x(18, s2)  x(19, s3)     \
>> +    x(20, s4)   x(21, s5)  x(22, s6)  x(23, s7)     \
>> +    x(24, s8)   x(25, s9)  x(26, s10) x(27, s11)    \
>> +    x(28, t3)   x(29, t4)  x(30, t5)  x(31, t6)
>> +
>> +/* Number of GPRs described by GPR_LIST(). */
>> +#define NR_GPRS 32
>> +
>> +#ifdef __ASSEMBLER__
> Same here.

Lets then drop it for now.

>> [ ... 89 lines skipped ... ]
>> diff --git a/xen/arch/riscv/include/asm/riscv_encoding.h b/xen/arch/riscv/include/asm/riscv_encoding.h
>> index 481ee2813b..887edce6b6 100644
>> --- a/xen/arch/riscv/include/asm/riscv_encoding.h
>> +++ b/xen/arch/riscv/include/asm/riscv_encoding.h
>> @@ -903,8 +903,13 @@
>>   #define REG_OFFSET(insn, pos)		\
>>   	(SHIFT_RIGHT((insn), (pos) - LOG_REGBYTES) & REG_MASK)
>>   
>> +/*
>> + * The x0..x31 block of struct cpu_user_regs is not required to sit at the
>> + * start of the structure, so anchor the offset at ->zero (x0) rather than
>> + * at the structure itself.
>> + */
>>   #define REG_PTR(insn, pos, regs)	\
>> -	(unsigned long *)((unsigned long)(regs) + REG_OFFSET(insn, pos))
>> +	(unsigned long *)((unsigned long)&(regs)->zero + REG_OFFSET(insn, pos))
> 
> You already explained your choice on v3, thanks for that, but I'm not
> quite sure we should keep it as is.
> 
> I agree REG_PTR() must not keep relying on x0..x31 sitting at offset 0,
> but we now have duplicated logic: regs_gpr_ptr() is also anchored at
> ->zero in struct cpu_user_regs, so the next layout change has to touch
> both.
> 
> Looking at the series, the only user REG_PTR() ever had was guest_gpr()
> in v2's "add helpers for decoding a trapped load or store", and that
> became regs_gpr_ptr() in v3. Nothing in the tree or in the rest of the
> series uses REG_PTR(), GET_RS*(), GET_SP() or SET_RD(). So how about
> dropping these macros (here or in a separate patch)?
> 

Lets drop them.

Thanks.

~ Oleksii


