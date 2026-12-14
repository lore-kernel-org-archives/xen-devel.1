Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31493606A33C
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0U7CL95B
Received: from list by lists.xenproject.org with outflank-mailman.1529716.1712482 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2bC-0004vh-MT; Mon, 14 Dec 2026 09:44:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529716.1712482; Mon, 14 Dec 2026 09:44:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2bC-0004va-Jo; Mon, 14 Dec 2026 09:44:02 +0000
Received: by outflank-mailman (input) for mailman id 1529716;
 Mon, 14 Dec 2026 09:44:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xd2bB-0004vU-Ir
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:44:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2bA-00DpbR-Vz
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:44:00 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1fba5c-e002-0a2a0a5209dd-0a2a45089a54-16
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:44:00 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1fba60-f659-0a2a45080019-d1558030a9f3-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:44:00 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so18919065e9.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 01:44:00 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd83bdd7e7sm53771365e9.7.2026.12.14.01.43.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 01:43:59 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Content-Language:References:Cc:To:From:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241440; x=1797846240; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U/HgVxlElLCC9Lw5DylFjJhCOjulClfj5ZtjRolFZRU=;
        b=0U7CL95BLrhKvtQw21S81c0p2lHHGQe8wPPfwf0QXzL3uzOZIvJgik1IDh3C8F0mtO
         Q4IUuL2CClojK/Z1MFmK4+Hk7WauSaxIv6XdJshQoLZW8MUPYPsJMa/eaAgL5gxvEjJo
         eM7PMwHrpweqrJ9r4ewf8FFm/MDE8jN6zb3E+eCSdM1+XQcvr2Ba9v4pxQnXmoSQRBgp
         JrpT+6h6efJbhkLFbUdst7502ZR1NYBucNGwAJaJBBwVEVV8PvFdH3fv1tD+smrN1sPS
         Ci1zI5uZVBq+F/Tw2pnXGBuS7FBhbjarBFVFV5kuATd8Fellug7SpXnigSiqO0cu+iTb
         zD0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241440; x=1797846240;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U/HgVxlElLCC9Lw5DylFjJhCOjulClfj5ZtjRolFZRU=;
        b=Ou7ZCTnTdCPHCWkeJJTHZwMruh9OAB8Sz5rVyw7H5eJthtsQxIslJEvTPIcy7/64M4
         F5mZZu6nsrIsO/15AOquCWGwKEJpwBC+vo5qJZ6jW8fBnnj0mNzqZYDDMR0F6s9hmAaL
         poG7PTJ2cwZrw62XQEpcvjA0Yg+kI7t/QhhIHqm1Qo+RBhQYPsolJXrNXQURo44uNt28
         8+ShlmKgn3Ac+sQhyBM11MHS8XKeTL6EDDHBXTiAhAzxU9Jo0vp4jMoOgwD7nc/IYQ33
         PBaZy2VmsDNSwmAqHSB8IR3w80hLqdUDWBGWwT2xOU9tRg4+WehGBPSShk43JJZSEj2K
         SVeQ==
X-Gm-Message-State: APuU4Z9VkeqJKrtmMYJYtcZCpxPT5EG3tsKWoR7v7BMiEhvcD8Zyd1cg
	o2QnUDil54ipRjf71yqrTDge5XpnOxjjRSihBdcCOCvx9j8CGSvJCSRG
X-Gm-Gg: AZFdTZenJm51YRyMuCfq4cqSp98jvhtpqBacUg3MLaet2fKK+nauJ4pl+mDg+GjprzU
	7/DQT0npYvSiusFJb3e8BhWJksG74KXpXne8/12cdx01Sf+IKjQ0gxlpnXH4TesGCydZVz9NYH4
	Hz9njJbu3qtZ14wS7vddNhPcsQj47rmN78jrfgVU/dxdQ6aoOP3AOUBx4rEgkC6mFcptRhFZ45O
	5P9p6LWx0+6T7HmfGcAnx/+2DEBkIazb/b9SzKKWIXap7RyBJWO0JWSLIj/RuE3NGilZQ15Ri5a
	iu+fApPsrReW8Eg1w1wXXpZDgr84v4gq9w/XY/xjs3mPm9xggQ/EMoAUsNGHfbhTwd17t5UuL5k
	XGOKqknxYIV89lyNVmmTyu+zGoJQhCDT0Eigz83pmOwcJho1oJiXb1i+3F+UL3ED793FrWPWmIh
	4oeLKVsT07N5L5KVOX80h8sUGVhPkDHsg8pWyc3sKQ1ZfteCyheSAaDCWdJ1MywKbrQr8TnYIIO
	OPVZXR0IeHTQY9Sx1HtvHup1VqpUGDYZIS6blPLiQLNjYoqoqRgrPxZo1Voe8vQMAHiYk+b8gWF
	hl9sTDIuVB5lENoXnqGXhv9Pb+pP+u6uUXZs0SDXVkXnRSie5VCqEULDKSOaoVZO+rGcAtn3XTS
	ktg==
X-Received: by 2002:a05:600c:8b04:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bc31c2b332mr137979235e9.12.1797241440203;
        Mon, 14 Dec 2026 01:44:00 -0800 (PST)
Message-ID: <889d0949-539e-4ffe-8699-542e84705cba@gmail.com>
Date: Mon, 14 Dec 2026 10:43:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 14/42] xen/riscv: extend exception tables with type and
 data fields
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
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
 <ba341803-726b-4168-b7cd-f13b9b43b9ed@gmail.com>
Content-Language: en-US
In-Reply-To: <ba341803-726b-4168-b7cd-f13b9b43b9ed@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797241440-CD74B87B-7F45C258/0/0
X-purgate-type: clean
X-purgate-size: 4598
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 12:49 PM, Oleksii Kurochko wrote:
> 
> 
> On 12/8/26 6:14 PM, Baptiste Le Duc wrote:
>>> [ ... 242 lines skipped ... ]
>>> diff --git a/xen/arch/riscv/include/asm/extable.h b/xen/arch/riscv/ 
>>> include/asm/extable.h
>>> index 0209b2f3bf..76dadb3b9b 100644
>>> --- a/xen/arch/riscv/include/asm/extable.h
>>> +++ b/xen/arch/riscv/include/asm/extable.h
>>> @@ -3,17 +3,24 @@
>>>   #ifndef RISCV_EXTABLE_H
>>>   #define RISCV_EXTABLE_H
>>> +#include <asm/gpr-num.h>
>>> +
>>> +#define EX_TYPE_FIXUP       0
>>> +#define EX_TYPE_TRAP_INFO   1
>>> +
>>>   #ifdef __ASSEMBLER__
>> I just realized: is this really needed at all? I don't see any .S file
>> which includes extable.h.
>>> [ ... 86 lines skipped ... ]
>>> diff --git a/xen/arch/riscv/include/asm/gpr-num.h b/xen/arch/riscv/ 
>>> include/asm/gpr-num.h
>>> new file mode 100644
>>> index 0000000000..6da5450c07
>>> --- /dev/null
>>> +++ b/xen/arch/riscv/include/asm/gpr-num.h
>>> @@ -0,0 +1,53 @@
>>> +/* SPDX-License-Identifier: GPL-2.0-only */
>>> +/*
>>> + * Based on Linux 6.16 arch/riscv/include/asm/gpr-num.h, with the
>>> + * register list turned into GPR_LIST() instead of being open-coded
>>> + * with .irp, so that it can also be used outside of assembly.
>>> + */
>>> +#ifndef RISCV_GPR_NUM_H
>>> +#define RISCV_GPR_NUM_H
>>> +
>>> +/*
>>> + * GPRs by ABI name, together with their register number (x0 .. x31).
>>> + *
>>> + * This is the single source of truth for the mapping; users expand 
>>> it with
>>> + * their own per-register macro. Among them, the layout of struct 
>>> cpu_user_regs
>>> + * is checked against this list at build time (see 
>>> build_assertions() in
>>> + * domain.c), so neither list can be changed without the other.
>>> + */
>>> +#define GPR_LIST(x)                                 \
>>> +    x(0,  zero) x(1,  ra)  x(2,  sp)  x(3,  gp)     \
>>> +    x(4,  tp)   x(5,  t0)  x(6,  t1)  x(7,  t2)     \
>>> +    x(8,  s0)   x(9,  s1)  x(10, a0)  x(11, a1)     \
>>> +    x(12, a2)   x(13, a3)  x(14, a4)  x(15, a5)     \
>>> +    x(16, a6)   x(17, a7)  x(18, s2)  x(19, s3)     \
>>> +    x(20, s4)   x(21, s5)  x(22, s6)  x(23, s7)     \
>>> +    x(24, s8)   x(25, s9)  x(26, s10) x(27, s11)    \
>>> +    x(28, t3)   x(29, t4)  x(30, t5)  x(31, t6)
>>> +
>>> +/* Number of GPRs described by GPR_LIST(). */
>>> +#define NR_GPRS 32
>>> +
>>> +#ifdef __ASSEMBLER__
>> Same here.
> 
> Lets then drop it for now.

Based on the response to the patch [1] lets keep __ASSEMBLER__ case.

[1] 
https://lore.kernel.org/xen-devel/2ac20b87-a7b2-4ab8-9509-6003f9bf3c9b@gmail.com/

> 
>>> [ ... 89 lines skipped ... ]
>>> diff --git a/xen/arch/riscv/include/asm/riscv_encoding.h b/xen/arch/ 
>>> riscv/include/asm/riscv_encoding.h
>>> index 481ee2813b..887edce6b6 100644
>>> --- a/xen/arch/riscv/include/asm/riscv_encoding.h
>>> +++ b/xen/arch/riscv/include/asm/riscv_encoding.h
>>> @@ -903,8 +903,13 @@
>>>   #define REG_OFFSET(insn, pos)        \
>>>       (SHIFT_RIGHT((insn), (pos) - LOG_REGBYTES) & REG_MASK)
>>> +/*
>>> + * The x0..x31 block of struct cpu_user_regs is not required to sit 
>>> at the
>>> + * start of the structure, so anchor the offset at ->zero (x0) 
>>> rather than
>>> + * at the structure itself.
>>> + */
>>>   #define REG_PTR(insn, pos, regs)    \
>>> -    (unsigned long *)((unsigned long)(regs) + REG_OFFSET(insn, pos))
>>> +    (unsigned long *)((unsigned long)&(regs)->zero + 
>>> REG_OFFSET(insn, pos))
>>
>> You already explained your choice on v3, thanks for that, but I'm not
>> quite sure we should keep it as is.
>>
>> I agree REG_PTR() must not keep relying on x0..x31 sitting at offset 0,
>> but we now have duplicated logic: regs_gpr_ptr() is also anchored at
>> ->zero in struct cpu_user_regs, so the next layout change has to touch
>> both.
>>
>> Looking at the series, the only user REG_PTR() ever had was guest_gpr()
>> in v2's "add helpers for decoding a trapped load or store", and that
>> became regs_gpr_ptr() in v3. Nothing in the tree or in the rest of the
>> series uses REG_PTR(), GET_RS*(), GET_SP() or SET_RD(). So how about
>> dropping these macros (here or in a separate patch)?
>>
> 
> Lets drop them.
> 
This drop was already acked in [2].

[2] 
https://lore.kernel.org/xen-devel/1796822211.8631fc262581453bbf619ec5b2062170.1a25af31d4d00079ba@vates.tech/

~ Oleksii

