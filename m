Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5DE606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9WCBhZR
Received: from list by lists.xenproject.org with outflank-mailman.1547843.1722281 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xggKF-0001aP-JF; Thu, 24 Dec 2026 10:45:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547843.1722281; Thu, 24 Dec 2026 10:45:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xggKF-0001aI-Fu; Thu, 24 Dec 2026 10:45:35 +0000
Received: by outflank-mailman (input) for mailman id 1547843;
 Thu, 24 Dec 2026 10:45:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xggKE-0001aC-5U
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 10:45:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xggKC-001NyO-TB
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 11:45:32 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2cf7a6-2eae-0a2a0a5409dd-0a2a4509b0c4-34
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 11:45:32 +0100
Received: from [209.85.208.48] (helo=mail-ed1-f48.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2cf7cc-be1a-0a2a45090019-d155d030c09c-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 11:45:32 +0100
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so3983247a12.2
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 02:45:32 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d02e5279d1sm3574373a12.25.2026.12.24.02.45.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 02:45:31 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798109132; x=1798713932; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Dqy/uUzWtY/phQX9G2btgjrfSKR3JqORMcU4ojXrnQ=;
        b=R9WCBhZRv1cABMI/FkHvrx0uCUIYWQLgNkicyt+Vd8eE4PWW2dEgk9zHzAT+iYUPBd
         4UhwZub2HoDLcBjApN8wkaAGKcDwkIyNMYQBjeUR5vYov1KIbwa4KxDAihXbU1wFjClf
         y67DDFCdR+ixxPlkzcxukOu9EfNivRkfOqKppw6lv3Nr03y/cyCiqRfCvZ2mcnktjvIJ
         LrwV+Tyoh+7uCBW4rTAArhC2LzdrlQ4HXPB0qTr0NfZKttPlX8j3ACd9Y50g3rVGhehy
         3G0oxpCo3eFiERZF/dXY5wKqjAzOQdvp0Q6Z5kEAfwX43fkIb48Sp7zPzP+DoMvDIn6b
         G+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109132; x=1798713932;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Dqy/uUzWtY/phQX9G2btgjrfSKR3JqORMcU4ojXrnQ=;
        b=b0mCYilM7zBvgFxzl7CjQbMK/2RASspP4q3gYc4ng0/oD/iozsfZPPDocZZ5jmcR7C
         gTeDYM+2KxNekKHySUgmvh15PkrRftOTNOz/MuwFGGv0nfR1oP+rLhWHIudMVSnaPBgF
         dLvaBE75IsHaJ0iCKbQts1ZvIHeaBmGsOKMn4Z/Y/VqUi2BmlYvPQSkwtMrwJPFU2uDT
         5+dZQZxKfizSV6CHoeiAUta2SNao0Ul9Ak09iJx+/8Yti4UY7rxltCBp/hAXUsfD+2/+
         PVJG1afgtbA1A4eRVWd2coh5uf9NmaCdbejO2QT19Pd9E9fgUOvRuH+a5a8Pm9qZKEMR
         pLuA==
X-Forwarded-Encrypted: i=1; AL+hErHC4ZGSTzMJULSHk/fYGuBo5xndwB8vqTtpuVt01Nd9P/d84midILKYNpwjameTPGSlRxVAC+AAHS4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uF9h1a0Z/4605rg1cNbcGA5Nytrvu8pUsCbLtKIq2G/7Jf0L+h8
	MbCmml5jbwO9q1l1AKrofI/UzcRMZOXLqYdQCVzc1DKpsVp8oPBY8reb
X-Gm-Gg: AZFdTZfHpvcPo/BwUHYK7xeWnOoU6OvBqGJCdFA78eUkJpohi7wIbtE95AjHDyp3yF3
	13Fi1FkUuEOQHHiFSHCV0QAV4vwU+aBtAdPnuYNBy/0UN1SulTyIMiIcHu5qge74vJqNYR+G+Zk
	eJdgwYdKJ9SqN0zah1TuqFiilET8DMVIzIfP43Izo1XpTYauRiIByezN4VmMR5Uz93761rKxCM2
	qtB3viDjY/gnvMhX/j1QmxaEp+cCX/1Slco2jlI5oBSe2m4aol2BUrKE9qdkFAijH90lyrHZROQ
	zFUEWS0W7DvqoZyRuhO5yHU5QchwzNVazsUiUksrzIbBnHIBx0eyP9MpjtwwthDtNCdZhpvFa40
	Yeo+yggbE9/xb2FaDX6jCZs36Q83zWAZmo8m45OzOyrakrDGgKu6C2+xhZtj8+P4F3htisfADV0
	k4w758zQD69Q1Zv3aSoLEta2Xg0vHiX41n+UtK80AZDASnga8a9s9ZSqhI44IPh83ebeCPnx2y8
	xUTJHFiFR6yzG0vpgoblQfMBF2KKs1N8yY0KJDcIKSGSTKCbfkM1tVxW5DLL8EzbQVisy+0XN+E
	exUbFGnhMcvD7Wbtn9i44koCtGW4iSUKRI/ND0GY/k8ZhH7IGaz4L3Q769NVplVBGi0ebZGZG2h
	W5Y434O64Ujd6yN4UyLggAuI=
X-Received: by 2002:a05:6402:1f06:b0:6d6:bf01:e293 with SMTP id 4fb4d7f45d1cf-6d6bf01e600mr310884a12.37.1798109132024;
        Thu, 24 Dec 2026 02:45:32 -0800 (PST)
Message-ID: <44c60576-aa5e-4c82-87eb-39629b059257@gmail.com>
Date: Thu, 24 Dec 2026 11:45:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: mask sub-word values before shifting in
 emulated xchg/cmpxchg
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, xen-devel@lists.xenproject.org
Cc: alistair.francis@wdc.com, baptiste.le-duc@vates.tech,
 connojdavis@gmail.com
References: <179785424019.688048.13876168958445440839@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <179785424019.688048.13876168958445440839@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1798109132-BEAD8034-2CDFD4FB/0/0
X-purgate-type: clean
X-purgate-size: 5394
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 12:57 PM, wangyang wrote:
> In xen/arch/riscv/include/asm/cmpxchg.h, emulate_xchg_1_2() (line 44) and
> emulate_cmpxchg_1_2() (lines 148-149) shift `new` / `old` left by
> `new_val_bit` without masking them to the width of `*ptr`.

Please drop the line numbers: they go stale as soon as the file
changes, and the function names are enough.

> 
> When a negative signed 8-bit or 16-bit value is passed (e.g. (int8_t)-1),
> integer promotion/sign-extension fills the upper bits with 1s. Shifting left
> leaves 1s outside `mask`, which corrupts adjacent bytes in the containing
> 32-bit word via `or %[scratch], %[scratch], %z[new_]` and can also cause
> emulate_cmpxchg_1_2() to fail the `bne %[old_val], %z[old_], 1f` comparison
> because `%[old_val]` is masked while `%z[old_]` is not.

The cmpxchg() case is worse than a failed comparison. When the bne is
taken nothing is stored, but the returned value is old_val, which after
the cast to the type of *ptr is equal to `old`. The caller therefore
believes the exchange succeeded while memory was left unchanged. Please
say so in the commit message.

It would also help to say where the sign extension happens: in the
conversion to unsigned long in xchg() and cmpxchg(), before __xchg()
and __cmpxchg() are called.

> 
> Separately, please note _generic_cmpxchg() (lines 110-114) zero-masks `ret`
> with `GENMASK(...)` while comparing against unmasked `old`, which can
> mismatch sign-extended negative 32-bit values on RV64.

This is a real bug as well: cmpxchg() on an int32_t with old == -1
doesn't store anything and returns -1, so again the caller sees success.
It is also reachable through atomic_cmpxchg(), which takes int. But
this patch doesn't touch _generic_cmpxchg(), so the paragraph doesn't
belong in its commit message. Could you send a separate patch for it?
Passing `(old) & mask` instead of `old` as the [old_] operand works;
another option is to sign-extend `old` for the .w case and drop the
`and` from the loop.

> 
> Note: full Xen hypervisor build was not run locally; patch verified by
> source inspection against staging.

This belongs below the "---" line, not in the commit message. And please
build-test changes before sending them.

> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

Please add, here and to the _generic_cmpxchg() patch:

Fixes: 51dabd6312ce ("xen/riscv: introduce cmpxchg.h")

> ---
> diff --git a/xen/arch/riscv/include/asm/cmpxchg.h b/xen/arch/riscv/include/asm/cmpxchg.h
> --- a/xen/arch/riscv/include/asm/cmpxchg.h
> +++ b/xen/arch/riscv/include/asm/cmpxchg.h
> @@ -41,7 +41,7 @@
>           ((unsigned long)(ptr) & alignment_mask) * BITS_PER_BYTE; \
>       unsigned long mask = \
>           GENMASK(((sizeof(*(ptr))) * BITS_PER_BYTE) - 1, 0) << new_val_bit; \
> -    unsigned int new_ = (new) << new_val_bit; \
> +    unsigned int new_ = ((unsigned int)(new) << new_val_bit) & mask; \
>       unsigned int old; \
>       unsigned int scratch; \
>       \

The "& mask" is what fixes the bug. The (unsigned int) cast isn't
needed: `new` is already unsigned long here, as it is a parameter of
__xchg(). In xchg() the cast is harmless, because sc.w stores only the
low 32 bits, but see below for cmpxchg().

> @@ -145,8 +145,8 @@
>           ((unsigned long)(ptr) & alignment_mask) * BITS_PER_BYTE; \
>       unsigned long mask = \
>           GENMASK(((sizeof(*(ptr))) * BITS_PER_BYTE) - 1, 0) << new_val_bit; \
> -    unsigned int old_ = (old) << new_val_bit; \
> -    unsigned int new_ = (new) << new_val_bit; \
> +    unsigned int old_ = ((unsigned int)(old) << new_val_bit) & mask; \
> +    unsigned int new_ = ((unsigned int)(new) << new_val_bit) & mask; \
>       unsigned int old_val; \
>       unsigned int scratch; \
>       \

This introduces a regression. bne compares the full 64-bit registers.
old_val is the result of `and` with `mask`, which is unsigned long, so
its upper 32 bits are always 0. old_ is unsigned int, and with the cast
GCC computes it with sllw (and sext.w for the mask), so on RV64 the
register holds it sign-extended. Whenever bit 31 of old_ is set, i.e.
for a uint8_t at offset 3 with a value >= 0x80, or a uint16_t at
offset 2 with a value >= 0x8000, the two never compare equal:

   old_    = 0xffffffff80000000
   old_val = 0x0000000080000000

cmpxchg() then stores nothing and returns `old`: a silent lost update
for unsigned types, which work correctly without this patch (there GCC
happens to compute old_ with a 64-bit sll).

I'd suggest using unsigned long throughout, so that both sides of the
comparison are zero-extended:

     unsigned long old_ = ((old) << new_val_bit) & mask; \
     unsigned long new_ = ((new) << new_val_bit) & mask; \
     unsigned long old_val; \
     unsigned long scratch; \

and likewise in emulate_xchg_1_2():

     unsigned long new_ = ((new) << new_val_bit) & mask; \

I checked this with a small test that uses the macros from staging
unchanged, built with GCC 16.2 (rv64gc_zbb; -O1, -O2, -Os, -O3) and run
in qemu-riscv64 user mode. With this patch, cmpxchg() of a uint8_t
0x80 at offset 3 and of a uint16_t 0x8000 at offset 2 no longer stores
the new value. With the change above, plus the _generic_cmpxchg() fix,
all cases pass, the signed ones included.

~ Oleksii

